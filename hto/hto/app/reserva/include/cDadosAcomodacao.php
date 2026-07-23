<?php

if (isset($_POST['idacomodacao'])) {
    include "../../config/connMysql.php";
    include "../../config/config.php";
    include "../../include/func.php";
    $idacomodacao = $_POST['idacomodacao'];
    $start = dataAmerica($_POST['start']); //DATA DE ENTRADA (FORMATO AMERICANO)
    $end = dataAmerica($_POST['end']); //DATA DE SAIDA (FORMATO AMERICA)
    $start = new DateTime($start);
    $end = new DateTime($end);
    $dias = $start->diff($end);
    $dias = $dias->days; //CALCULANDO DIAS DE ESTADIA
    
    if ($dias == 0) {
        $dias = 1;
    } 

    $sql = "SELECT capacidade,
                   valor
            FROM acomodacao WHERE idacomodacao = $idacomodacao";
    $result = mysqli_query($con, $sql);
    $row = mysqli_fetch_array($result);

    $valor = $dias * $row[1];
    $valor = converteReal($valor);

    //CRIANDO JSON PARA PODER FILTRAR AS INFORMAÇÔES DA REQUISIÇÂO
    $dados = array('valor' => $valor, 'capacidade' => $row[0]);
    echo json_encode($dados);
} else {
    $text = "Sem acesso";
    header("Location: ../../../index.php?text=$text&type=1");
}    