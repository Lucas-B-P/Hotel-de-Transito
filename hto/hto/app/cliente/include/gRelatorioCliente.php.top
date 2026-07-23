<?php
include "../../../vendor/autoload.php";
use Mpdf\Mpdf;

if (isset($_POST['gerar'])) {
    include "../../config/connMysql.php";
    include "../../config/config.php";
    include "../../include/func.php";

   // Definindo o fuso hor�rio para Cuiab�
    date_default_timezone_set('America/Cuiaba');

    // Obtendo a data e hora atual e subtraindo 1 hora
    $dataHoraAtual = date('d/m/Y H:i:s', strtotime('-1 hour -10 minutes'));

    $clientes = $_POST['clientes'];
    if (isset($_POST['start'])) {
        //CONDIÇÃO PARA CONSULTA COM RANGED DE DATAS
        $start = dataAmerica($_POST['start']); //INICIO DO RANGE
        $end = dataAmerica($_POST['end']); //FIM DO RANGE
        $periodo = "WHERE datag BETWEEN date('$start') and date('$end')";
        $ranged = "entre " . dataBrasil($start) . " e " . dataBrasil($end);
    } else {
        //CONDIÇÃO PARA CONSULTA SEM RANGED DE DATAS
        $periodo = "WHERE 1 > 0";
        $ranged = "(Todos os clientes cadastrados)";
    }

    $status = ""; //ativo = 's' / 'n'
    $condicaoCliente = ''; //'Ativos' ou 'Inativo' (usado na tabela)
    //CONDIÇAO PARA CONSULTA DE CLIENTES INATIVOS OU ATIVOS
    if ($clientes == 'ativos') {
        $status = "Ativos";
        $condicaoCliente = "AND ativo = 's'";
    } elseif ($clientes == 'inativos') {
        $status = "Inativos";
        $condicaoCliente = "AND ativo = 'n'";
    }
    //Dados do cliente
    $sqlCliente = "SELECT idcliente,
                            pg,
                            nomeg,
                            om,
                            telefone,
                            ativo,
                            datag
                    FROM cliente
                    $periodo
                    $condicaoCliente";

    $resultCliente = mysqli_query($con, $sqlCliente);
    //PDF
    $html = "
            <style>
                table {
                    width:100%;
                    border-collapse:collapse;
                }
                td {
                    border: 1px solid black;
                }
                td {
                     padding:3px 10px;
                }

                .colunas td {
                      font-size:13px;
                }

                .corpo td{
                      font-size:12px;
                }

                /* Inserir logo */
                .logo-container {
                    text-align: center;
                }
                .logo img {
                    max-width: 200px;
                    margin-bottom: 20px;
                }

                /* Estilos adicionais para o posicionamento da imagem 'fim.jpg' */
                .footer {
                    position: fixed;
                    bottom: 0;
                    left: 0;
                    right: 0;
                    text-align: center;
                }

            </style>
            <div class='logo-container'>
                <div class='logo'>
                    <img src='" . __DIR__ . "/cabecalho.jpg' alt='Logo da empresa'>
                </div>
            </div>
            <div style='border-bottom:1px solid dark-gray; margin-bottom:10px;'>
                 <h3> Clientes $status $ranged</h3>
            </div>
            <div>
                <p>Data e Hora Atuais: $dataHoraAtual</p>
            </div>
            <table>
                 <tbody>
                    <tr class='colunas'>
                        <td> Id </td>
                        <td> P/G </td>
                        <td> Nome Guerra</td>
                        <td> OM </td>
                        <td> Contato </td>
                        <td> status </td>
                        <td> Data do cadastro </td>
                    </tr>
            ";
    while ($rowCliente = mysqli_fetch_array($resultCliente)) {

        if ($rowCliente[5] == 's') {
            $status = "Ativo";
        } else {
            $status = "Inativo";
        }
        $html .= "
                <tr class='corpo'>
                    <td> Nº " . $rowCliente[0] . " </td>
                    <td> " . $rowCliente[1] . " </td>
                    <td> " . $rowCliente[2] . " </td>
                    <td> " . $rowCliente[3] . " </td>
                    <td> " . $rowCliente[4] . " </td>
                    <td> " . $status . " </td>
                    <td> " . dataBrasil($rowCliente[6]) . " </td>
                </tr> ";
    }
    
    $html .= "  </tbody>
            </table> ";
    
    // Aqui adicionamos a div com a imagem "fim.jpg" no final da p�gina
    $html .= "
            <div class='footer'>
                <div class='logo'> 
                    <img src='" . __DIR__ . "/fim.jpg' alt='Logo da empresa'>
                </div>
            </div>
    ";
    
    //FIM PDF

    $mpdf = new mPDF();
    $mpdf->SetDisplayMode('fullpage');
    $mpdf->WriteHTML($html);
    $mpdf->Output();
} else {
    $text = "Sem acesso";
    header("Location: ../../../index.php?text=$text&type=1");
}
?>
