<%@page import="modelo.DAOAnalytics"%>

<%
Integer usuarioId =
(Integer) session.getAttribute("usuario_id");

if(usuarioId == null){

response.sendRedirect("index.html");

return;
}

DAOAnalytics dao = new DAOAnalytics();

double receitas = dao.receitasMes(usuarioId);

double despesas = dao.despesasMes(usuarioId);

double lucro = receitas - despesas;
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Dashboard</title>

<link rel="stylesheet"
type="text/css"
href="${pageContext.request.contextPath}/style.css">

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

</head>
<nav class="bottom-nav">
    <ul>
        <li>
            <a href="dashboard.jsp" class="active">
                <span class="nav-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                        <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
                    </svg>
                </span>
                Dashboard
            </a>
        </li>
        <li>
            <a href="cadVeiculo.html">
                <span class="nav-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M5 17H3a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v9a2 2 0 0 1-2 2h-2"/>
                        <circle cx="7.5" cy="17.5" r="2.5"/><circle cx="17.5" cy="17.5" r="2.5"/>
                    </svg>
                </span>
                Veículo
            </a>
        </li>
        <li>
            <a href="cadLancamento.html">
                <span class="nav-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/>
                        <line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/>
                    </svg>
                </span>
                Lançar
            </a>
        </li>
        <li>
            <a href="ControleRelatorios">
                <span class="nav-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="18" y1="20" x2="18" y2="10"/>
                        <line x1="12" y1="20" x2="12" y2="4"/>
                        <line x1="6"  y1="20" x2="6"  y2="14"/>
                    </svg>
                </span>
                Relatórios
            </a>
        </li>
    </ul>
</nav>

<script>
(function () {
    var hamburger = document.getElementById('hamburger');
    var sidebar   = document.querySelector('.sidebar');
    var overlay   = document.getElementById('overlay');

    function openMenu() {
        sidebar.classList.add('open');
        overlay.classList.add('active');
        hamburger.classList.add('open');
        document.body.style.overflow = 'hidden';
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

    overlay.addEventListener('click', closeMenu);

    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') closeMenu();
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

<div class="logo">

LOGISTIX

</div>

<div class="menu">

<a href="dashboard.jsp">Dashboard</a>

<a href="cadVeiculo.html">Cadastrar Veículo</a>

<a href="cadLancamento.html">Novo Lançamento</a>

<a href="ControleRelatorios">Relatórios</a>

<a href="index.html">Sair</a>

</div>

</div>

</div>

<!-- MAIN -->

<div class="main">

<div class="topo">

<h1>Visão Geral</h1>

</div>

<!-- CARDS -->

<div class="cards">

<div class="card">

<h2>Receitas do Mês</h2>

<p>R$ <%= String.format("%.2f", receitas) %></p>

</div>

<div class="card">

<h2>Despesas do Mês</h2>

<p>R$ <%= String.format("%.2f", despesas) %></p>

</div>

<div class="card">

<h2>Lucro do Mês</h2>

<p>R$ <%= String.format("%.2f", lucro) %></p>

</div>

</div>

<!-- GRAFICOS -->

<div class="graficos">

<div class="grafico-box">

<canvas id="graficoBarra"></canvas>

</div>

<div class="grafico-box">

<canvas id="graficoPizza"></canvas>

</div>

</div>

</div>

<script>

new Chart(document.getElementById('graficoBarra'), {

type: 'bar',

data: {

labels: ['Receitas', 'Despesas', 'Lucro'],

datasets: [{

label: 'Financeiro',

data: [
<%= receitas %>,
<%= despesas %>,
<%= lucro %>
]

}]

}

});

new Chart(document.getElementById('graficoPizza'), {

type: 'doughnut',

data: {

labels: ['Receitas', 'Despesas'],

datasets: [{

data: [
<%= receitas %>,
<%= despesas %>
]

}]

}

});

</script>

</body>

</html>