<?php

if (isset($_POST['start'])) {
    include "../../config/connMysql.php";
    include "../../config/config.php";
    include "../../include/func.php";

    $start = dataAmerica($_POST['start']);
    $end = dataAmerica($_POST['end']);
    //ACOMODAÇÕES DISPONÍVEIS
    $sqlAcomodacao = "SELECT idacomodacao,
                             nome
                      FROM acomodacao
                      WHERE ativo = 's'
                      ";

    if ($start <= $end) {
        $resultAcomodacao = mysqli_query($con, $sqlAcomodacao);
        $option = '<option value=""> Selecione uma opção </option>';
        $linha = 0;
        //VERIFICA SE A ACOMODAÇÃO ESTÁ DISPONIVEL
        if (mysqli_num_rows($resultAcomodacao) > 0) {
            while ($rowAcomodacao = mysqli_fetch_array($resultAcomodacao)) {
                $sqlConfere = "SELECT 1 FROM reserva
                               WHERE (entradaprevista >= date('{$start}') and saidaprevista <= date('{$end}')
                               OR saidaprevista >= date('{$start}') and entradaprevista <= date('{$end}'))
                               AND idacomodacao = {$rowAcomodacao[0]}
                               AND (status != 'c')
                               AND (status != 'f')
                               ";

                $resultConfere = mysqli_query($con, $sqlConfere);
                if (mysqli_num_rows($resultConfere) == 0) {
                    $linha++;
                    $option .= "<option value='$rowAcomodacao[0]'> $rowAcomodacao[1] </option>";
                }

                //CRIANDO UM JSON PARA PODER FILTRAR AS INFORMAÇÔES DA REQUISIÇÂO
                $resposta = "$linha acomodações disponíveis";
                $dados = array('resposta' => $resposta, 'option' => $option, 'acomodacoes' => "$linha", 'tipo' => '0');
            }
        } else {
            $resposta = "Nenhuma acomodação cadastrada";
            $dados = array('resposta' => $resposta, 'tipo' => '1');
        }
    } else {
        $resposta = "Range inválido";
        $dados = array('resposta' => $resposta, 'tipo' => '1');
    }
    echo json_encode($dados);
} else {
    $text = "Sem acesso";
    header("Location: ../../../index.php?text=$text&type=1");
}