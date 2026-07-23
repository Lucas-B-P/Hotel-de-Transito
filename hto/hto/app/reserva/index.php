<?php
include "../config/config.php";
include "../config/connMysql.php";
include "../include/func.php";
include "../include/components.php";
?>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <?= $iconeSite ?>
        <link href="<?= BASED ?>/assets/bootstrap-5.1.3/css/bootstrap.min.css" type="text/css" rel="stylesheet">
        <link href="<?= BASED ?>/assets/css/sidebar.css" type="text/css" rel="stylesheet">
        <link href="<?= BASED ?>/assets/css/style.css" type="text/css" rel="stylesheet">
        <link href="<?= BASED ?>/assets/vendor/date-picker/bootstrap-datepicker.min.css" type="text/css" rel="stylesheet">
        <link href="<?= BASED ?>/assets/vendor/select2/select2.min.css" type="text/css" rel="stylesheet">
        <link href="<?= BASED ?>/assets/vendor/select2/select2-bootstrap-5-theme.min.css" type="text/css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/boxicons@latest/css/boxicons.min.css" type="text/css" rel="stylesheet">
        <title>Reservas</title>
        <style>
            .badge-card{
                margin-right: 15px;
                height:20px;
            }
            input[type=number]::-webkit-inner-spin-button {
                -webkit-appearance: none;

            }
            input[type=number] {
                -moz-appearance: textfield;
                appearance: textfield;

            }
            .modal-open {
                padding-right: 16px !important;
            }

            body {
                overflow-y: scroll !important;
            }
        </style>
    </head>

    <body id="body-pd" class="body-pd">
        <?php include "../include/sidebar.php" ?>
        <div class="d-flex justify-content-md-between mb-3 " >
            <button style='margin-right: 20px' class="btn btn-dark-blue btn-sm mt-4" onclick="modalReserva()"> <i class="fa fa-calendar-plus-o" aria-hidden="true"></i> Nova Reserva </button>
            <a class="btn btn-secondary btn-sm mt-4" href="relatorioReserva.php"> <i class="fa-regular fa-file-lines"></i> Relatório de reservas </a>
        </div>
        <div data-bs-toggle="collapse" class="mensagem mt-3"> 
            <?php
            if (isset($_GET['text']) and isset($_GET['type'])) {
                echo alerta($_GET['text'], $_GET['type']);
            }
            ?>
        </div>
        <div class="card text-center shadow-lg bg-white rounded">
            <div class="card-header">
                RESERVAS
            </div>
            <div class="card-body">
                <h5 class="card-title">Todas reservas registradas</h5>
                <div class="row d-flex justify-content-between mt-3"> 
                    <form  id="form-badge" action="index.php" method="GET" class="col-md-6">
                        <button form='form-badge' value="" name="busca" class="border-0 badge bg-secondary badge-card float-start mt-2"> Todas </button>
                        <button form='form-badge' value="p" name="busca" class="border-0 badge bg-warning text-black badge-card float-start mt-2"> Pendente </button>
                        <button form='form-badge' value="i" name="busca" class="border-0 badge bg-blue1 badge-card float-start mt-2"> Iniciado </button>
                        <button form='form-badge' value="f" name="busca" class="border-0 badge bg-success badge-card float-start mt-2"> Finalizado </button>
                        <button form='form-badge' value="c" name="busca" class="border-0 badge bg-danger badge-card float-start mt-2" > Cancelado </button>
                    </form>
                    <div class="col-md-5"> 
                        <form method="GET" class="row d-flex justify-content-md-end justify-content-sm-start"> 
                            <div class="col-md-4 mt-2" >
                                <select name="busca" class="form-select form-select-sm"> 
                                    <option value="todas" selected> Todas </option>
                                    <option <?= isset($_GET['busca']) AND  $_GET['busca'] == 'p' ? 'selected' : ''; ?> value="p"> Pendente </option>
                                    <option <?= isset($_GET['busca']) AND  $_GET['busca']  == 'i' ? 'selected' : ''; ?> value="i"> Iniciado </option>
                                    <option <?= isset($_GET['busca']) AND  $_GET['busca']  == 'f' ? 'selected' : ''; ?> value="f"> Finalizado </option>
                                    <option <?= isset($_GET['busca']) AND  $_GET['busca']  == 'c' ? 'selected' : ''; ?> value="c"> Cancelado </option>
                                </select>
                            </div>
                            <div class="col-md-8 mt-2" >
                                <div class="input-group">
                                    <input class="form-control form-control-sm" type="number" placeholder="Pesquisar Nº da reserva" name="id"> 
                                    <button class="btn btn-dark-blue btn-sm"> Buscar </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mt-2"> 
            <?php
            //CONFIÇÃO PARA BUSCA POR MEIO DO GET
            $condicao = '';
            if (!empty($_GET['busca']) and!empty($_GET['id'])) {
                $idbusca = $_GET['id'];
                $busca = $_GET['busca'];
                if ($busca == 'todas') {
                    $condicaoBusca = '';
                } else {
                    $condicaoBusca = "AND status = '$busca'";
                }
                $condicao = "WHERE r.idreserva LIKE '$idbusca%' $condicaoBusca";
            } elseif (!empty($_GET['busca']) and empty($_GET['id'])) {
                $busca = $_GET['busca'];
                if ($busca == 'todas') {
                    $condicao = '';
                } else {
                    $condicao = "WHERE status = '$busca'";
                }
            }
            $sqlReservas = "SELECT r.idreserva,
                                        r.idacomodacao,
                                        r.idcliente,
                                        r.quantidadehospedes,
                                        r.entradaprevista,
                                        r.saidaprevista,
                                        r.status,
                                        r.obs,
                                        a.nome,
                                        c.nome,
                                        t.nome
                                FROM reserva r        
                                INNER JOIN cliente c ON (r.idcliente = c.idcliente)
                                INNER JOIN acomodacao a ON (r.idacomodacao = a.idacomodacao)
                                INNER JOIN tipoacomodacao t ON (a.idtipoacomodacao = t.idtipoac)
                                $condicao
                                ORDER BY r.idreserva DESC";
            $resultReservas = mysqli_query($con, $sqlReservas);
            if (mysqli_num_rows($resultReservas) > 0) {
                while ($rowReservas = mysqli_fetch_array($resultReservas)) {
                    if ($rowReservas[6] == 'c') {
                        $class = 'bg-danger text-white';
                    } elseif ($rowReservas[6] == 'i') {
                        $class = 'bg-blue1 text-white';
                    } elseif ($rowReservas[6] == 'f') {
                        $class = 'bg-success text-white';
                    } else {
                        $class = 'bg-warning';
                    }
                    ?> 
                    <div class="col-lg-3 col-md-6 col-sm-12 p-3"> 
                        <div class="card shadow border-0" style="border-radius:0.2em; height: 100%;">
                            <div class="card-body p-0">
                                <div class="<?= $class ?>" style="font-weight:bolder; padding:5px 10px;"">
                                    <span>Nº<?= $rowReservas[0] ?> </span>
                                </div>
                                <div class="row p-3">
                                    <div class="col-12 " style="height:80%;"> 
                                        <h6><i class="fa-solid fa-house-chimney"></i> <?= $rowReservas[10] ?> : <br> <?= $rowReservas[8] ?> </h6>
                                        <i class="fa-solid fa-calendar-day"></i>
                                        <span> 
                                            <?= dataBrasil($rowReservas[4]) ?>
                                            -
                                            <?= dataBrasil($rowReservas[5]) ?>
                                        </span>
                                    </div>
                                    <div class="col-12 mt-2" style="height:20%;"> 
                                        <a style="border-radius: 2px" href="visualizarReserva.php?id=<?= $rowReservas[0] ?>" class="col-12 btn btn-dark-blue btn-sm">Visualizar</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <?php
                }
            } else {
                ?> 
                <div class="row text-center mt-5"> 
                    <h5>Nenhum registro encontrado</h5>
                </div>
                <?php
            }
            ?> 
        </div>
        <!--modais-->
        <!--Adicionar Reserva-->
        <?php include "include/mCadastrarReserva.php" ?>
        <!-- Visualizar Agendamento -->
        <div class="modal fade" id="modalVisualizar" tabindex = "-1" aria-labelledby = "" aria-hidden = "true">
            <div class="modal-dialog modal-fullscreen">
                <div class="modal-content" id="cModalVisualizar">
                    <div class="modal-header"> 
                        <h2> Carregando... </h2>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-footer"> 

                    </div> 
                </div>
            </div>
        </div>

        <script src="<?= BASED ?>/assets/js/sidebar.js"></script>
        <!--jquery-->
        <script src="<?= BASED ?>/assets/js/jquery-3.6.0.min.js"></script>
        <!--bootstrap js-->
        <script src="<?= BASED ?>/assets/bootstrap-5.1.3/js/bootstrap.min.js"></script>
        <script src="<?= BASED ?>/assets/bootstrap-5.1.3/js/bootstrap.bundle.min.js"></script>
        <!--Mask input-->
        <script src="<?= BASED ?>/assets/vendor/jquery.mask/jquery.mask.min.js"></script>
        <!--font awesome-->
        <script src="<?= BASED ?>/assets/vendor/fontawesome-6.0.0/js/kit.js"></script>
        <!--Select 2-->
        <script src="<?= BASED ?>/assets/vendor/select2/select2.min.js"></script>
        <!--date picker-->
        <script src="<?= BASED ?>/assets/vendor/date-picker/bootstrap-datepicker.min.js"></script>
        <script src="<?= BASED ?>/assets/vendor/date-picker/datepicker.pt-BR.min.js"></script>
        <!--js-->
        <script src="js/reserva.js"></script>
        <!--<script src="<?= BASED ?>/assets/js/main.js"></script>-->
    </body>

</html>