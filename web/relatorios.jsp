<%@page import="modelo.DAOAnalytics"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Integer usuarioId = (Integer) session.getAttribute("usuario_id");
    if (usuarioId == null) {
        response.sendRedirect("index.html");
        return;
    }

    double receitas     = (double) request.getAttribute("receitas");
    double despesas     = (double) request.getAttribute("despesas");
    double lucro        = (double) request.getAttribute("lucro");
    double km           = (double) request.getAttribute("km");
    double custoPorKm   = (double) request.getAttribute("custoPorKm");
    double receitaPorKm = (double) request.getAttribute("receitaPorKm");
    double gasolina     = (double) request.getAttribute("gasolina");
    double manutencao   = (double) request.getAttribute("manutencao");
    double seguro       = (double) request.getAttribute("seguro");
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Relatórios – Logistix</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }
        .kpi-card {
            background: #111827;
            border-radius: 16px;
            padding: 20px 24px;
            border-left: 4px solid #2563eb;
        }
        .kpi-card.verde  { border-left-color: #16a34a; }
        .kpi-card.roxo   { border-left-color: #7c3aed; }
        .kpi-card.laranja{ border-left-color: #ea580c; }
        .kpi-label { font-size: 13px; color: #94a3b8; margin-bottom: 8px; }
        .kpi-valor { font-size: 26px; font-weight: bold; color: #fff; }
        .kpi-sub   { font-size: 12px; color: #64748b; margin-top: 4px; }
        .section-title {
            font-size: 20px;
            font-weight: bold;
            margin: 30px 0 16px;
            color: #e2e8f0;
            border-bottom: 1px solid #1e293b;
            padding-bottom: 8px;
        }
        .graficos-rel {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }
        .grafico-box {
            background: #111827;
            padding: 20px;
            border-radius: 16px;
        }
        .grafico-box h3 {
            font-size: 14px;
            color: #94a3b8;
            margin-bottom: 14px;
        }
        canvas { width: 100% !important; height: 260px !important; }
        .tabela-desp {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
            margin-bottom: 30px;
        }
        .tabela-desp th {
            background: #1e293b;
            color: #94a3b8;
            padding: 10px 14px;
            text-align: left;
            font-weight: 600;
        }
        .tabela-desp td {
            padding: 10px 14px;
            border-bottom: 1px solid #1e293b;
            color: #e2e8f0;
        }
        .tabela-desp tr:hover td { background: #111827; }
        .badge-pct {
            display: inline-block;
            background: #1e40af;
            color: #93c5fd;
            padding: 2px 8px;
            border-radius: 99px;
            font-size: 12px;
        }
    </style>
</head>
<nav class="bottom-nav">
    <ul>
        <li>
            <a href="dashboard.jsp" class="active">
                <span class="nav-icon">⊞</span>
                Dashboard
            </a>
        </li>
        <li>
            <a href="cadVeiculo.html">
                <span class="nav-icon">🚗</span>
                Veículo
            </a>
        </li>
        <li>
            <a href="cadLancamento.html">
                <span class="nav-icon">＋</span>
                Lançar
            </a>
        </li>
        <li>
            <a href="ControleRelatorios">
                <span class="nav-icon">📊</span>
                Relatórios
            </a>
        </li>
    </ul>
</nav>
<script>
(function () {
    const hamburger = document.getElementById('hamburger');
    const sidebar   = document.querySelector('.sidebar');
    const overlay   = document.getElementById('overlay');
 
    function openMenu() {
        sidebar.classList.add('open');
        overlay.classList.add('active');
        hamburger.classList.add('open');
        document.body.style.overflow = 'hidden'; // trava scroll do fundo
    }
 
    function closeMenu() {
        sidebar.classList.remove('open');
        overlay.classList.remove('active');
        hamburger.classList.remove('open');
        document.body.style.overflow = '';
    }
 
    hamburger.addEventListener('click', function () {
        sidebar.classList.contains('open') ? closeMenu() : openMenu();
    });
 
    // Fecha ao clicar no overlay
    overlay.addEventListener('click', closeMenu);
 
    // Fecha ao apertar ESC
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') closeMenu();
    });
 
    // Marca o item ativo no bottom nav pelo URL atual
    const path = window.location.pathname;
    document.querySelectorAll('.bottom-nav a').forEach(function (a) {
        a.classList.remove('active');
        if (path.includes(a.getAttribute('href'))) {
            a.classList.add('active');
        }
    });
})();
</script>
<body>
<!-- SIDEBAR -->
<div class="sidebar-overlay" id="overlay"></div>
<div class="topbar">
    <div class="topbar-logo">LOGISTIX</div>
    <button class="hamburger" id="hamburger" aria-label="Abrir menu">
        <span></span>
        <span></span>
        <span></span>
    </button>
</div>
<div class="sidebar">
    <div>
        <div class="logo">LOGISTIX</div>
        <div class="menu">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="cadVeiculo.html">Cadastrar Veículo</a>
            <a href="cadLancamento.html">Novo Lançamento</a>
            <a href="ControleRelatorios" class="active">Relatórios</a>
            <a href="index.html">Sair</a>
        </div>
    </div>
</div>

<!-- MAIN -->
<div class="main">
    <div class="topo">
        <h1>Relatórios e Análise</h1>
    </div>

    <!-- KPIs PRINCIPAIS -->
    <p class="section-title">Indicadores do Mês</p>
    <div class="kpi-grid">
        <div class="kpi-card">
            <div class="kpi-label">Receita Total</div>
            <div class="kpi-valor">R$ <%= String.format("%.2f", receitas) %></div>
            <div class="kpi-sub">Entradas do mês atual</div>
        </div>
        <div class="kpi-card">
            <div class="kpi-label">Despesa Total</div>
            <div class="kpi-valor">R$ <%= String.format("%.2f", despesas) %></div>
            <div class="kpi-sub">Saídas do mês atual</div>
        </div>
        <div class="kpi-card <%= lucro >= 0 ? "verde" : "laranja" %>">
            <div class="kpi-label">Lucro Líquido</div>
            <div class="kpi-valor">R$ <%= String.format("%.2f", lucro) %></div>
            <div class="kpi-sub">Receita − Despesa</div>
        </div>
        <div class="kpi-card roxo">
            <div class="kpi-label">KM Rodados</div>
            <div class="kpi-valor"><%= String.format("%.0f", km) %> km</div>
            <div class="kpi-sub">Total registrado no mês</div>
        </div>
        <div class="kpi-card laranja">
            <div class="kpi-label">Custo por KM</div>
            <div class="kpi-valor">R$ <%= String.format("%.2f", custoPorKm) %></div>
            <div class="kpi-sub">Despesas ÷ KM rodados</div>
        </div>
        <div class="kpi-card verde">
            <div class="kpi-label">Receita por KM</div>
            <div class="kpi-valor">R$ <%= String.format("%.2f", receitaPorKm) %></div>
            <div class="kpi-sub">Receitas ÷ KM rodados</div>
        </div>
    </div>

    <!-- GRÁFICOS -->
    <p class="section-title">Análise Visual</p>
    <div class="graficos-rel">
        <div class="grafico-box">
            <h3>Comparativo Receita × Despesa × Lucro</h3>
            <canvas id="graficoKpi"></canvas>
        </div>
        <div class="grafico-box">
            <h3>Despesas por Categoria</h3>
            <canvas id="graficoCategoria"></canvas>
        </div>
    </div>

    <!-- TABELA DETALHADA DESPESAS -->
    <p class="section-title">Detalhamento de Despesas</p>
    <%
        double totalDesp = gasolina + manutencao + seguro;
        double pctGas = totalDesp > 0 ? (gasolina   / totalDesp) * 100 : 0;
        double pctMan = totalDesp > 0 ? (manutencao  / totalDesp) * 100 : 0;
        double pctSeg = totalDesp > 0 ? (seguro      / totalDesp) * 100 : 0;
    %>
   <div class="tabela-desp-wrap">
    <table class="tabela-desp">
        <thead>
            <tr>
                <th>Categoria</th>
                <th>Valor (R$)</th>
                <th>% do Total</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>⛽ Gasolina</td>
                <td>R$ <%= String.format("%.2f", gasolina) %></td>
                <td><span class="badge-pct"><%= String.format("%.1f", pctGas) %>%</span></td>
            </tr>
            <tr>
                <td>🔧 Manutenção</td>
                <td>R$ <%= String.format("%.2f", manutencao) %></td>
                <td><span class="badge-pct"><%= String.format("%.1f", pctMan) %>%</span></td>
            </tr>
            <tr>
                <td>🛡️ Seguro</td>
                <td>R$ <%= String.format("%.2f", seguro) %></td>
                <td><span class="badge-pct"><%= String.format("%.1f", pctSeg) %>%</span></td>
            </tr>
        </tbody>
    </table>
</div>

<script>
const cores = {
    azul:   'rgba(37,99,235,0.85)',
    rosa:   'rgba(239,68,68,0.85)',
    verde:  'rgba(22,163,74,0.85)',
    roxo:   'rgba(124,58,237,0.85)',
    laranja:'rgba(234,88,12,0.85)',
};

// Gráfico de barras — KPIs
new Chart(document.getElementById('graficoKpi'), {
    type: 'bar',
    data: {
        labels: ['Receita', 'Despesa', 'Lucro'],
        datasets: [{
            label: 'R$',
            data: [<%= receitas %>, <%= despesas %>, <%= lucro %>],
            backgroundColor: [cores.azul, cores.rosa, cores.verde],
            borderRadius: 8,
        }]
    },
    options: {
        responsive: true,
        plugins: { legend: { display: false } },
        scales: {
            y: { ticks: { color: '#94a3b8' }, grid: { color: '#1e293b' } },
            x: { ticks: { color: '#94a3b8' }, grid: { display: false } }
        }
    }
});

// Gráfico de rosca — categorias de despesa
new Chart(document.getElementById('graficoCategoria'), {
    type: 'doughnut',
    data: {
        labels: ['Gasolina', 'Manutenção', 'Seguro'],
        datasets: [{
            data: [<%= gasolina %>, <%= manutencao %>, <%= seguro %>],
            backgroundColor: [cores.laranja, cores.roxo, cores.azul],
            borderWidth: 0,
        }]
    },
    options: {
        responsive: true,
        cutout: '65%',
        plugins: {
            legend: {
                position: 'bottom',
                labels: { color: '#94a3b8', padding: 16 }
            }
        }
    }
});
</script>
</body>
</html>

