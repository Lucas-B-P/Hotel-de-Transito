<?php
include "../../config/connMysql.php";
include "../../config/config.php";
include "../../include/func.php";
if (!isset($_POST['id'])) {
    $text = "Sem acesso";
    header("Location: ../../../index.php?text=$text&type=1");
    return;
}
$idCliente = $_POST['id'];
$sqlSelectCliente = "SELECT idcliente,
                            nome,
                            nomeg,
                            pg,
                            om,
                            cpf,
                            idtmil,
                            dtnasc,
                            email,
                            telefone,
                            estado,
                            cidade,
                            datag
                     FROM cliente WHERE idcliente = {$idCliente}"; //NECESSÁRIO TODOS DADOS DA TABELA
$resultSelectCliente = mysqli_query($con, $sqlSelectCliente);
$rowSelectCli = mysqli_fetch_array($resultSelectCliente);
?>
<script>
    $('.cpf').mask('000.000.000-00', {reverse: true});
    $('.date').mask('00/00/0000');
    $('.phone').mask('(00) 00000-0000');
</script> 
<div class="modal-header">
    <h5 class="modal-title "><span> #<?= $idCliente ?>  </span> Editar Hóspede: <span class="border-bottom"><?= $rowSelectCli[1] ?></span></h5>
    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
</div>
<div class="modal-body col-12">
    <div id="resposta-acomodacao"> </div>
    <form class="row g-2" id="formulario-edtiarCli" action="include/aCliente.php" method="POST">
        <div class="col-md-12">
            <label class="form-label" for="nome"> Nome completo</label>
            <input class="form-control form-control-sm" hidden required type="text" name="idcliente" value='<?= $idCliente ?>'>
            <input class="form-control form-control-sm" required type="text" name="nome" value='<?= $rowSelectCli[1] ?>'  title="Nome do hóspede">
        </div>

        <div class="col-md-12">
            <label class="form-label" for="nome"> Nome de guerra</label>
            <input class="form-control form-control-sm" required type="text" name="nomeg" value='<?= $rowSelectCli[2] ?>'  title="Nome de guerra">
        </div>

        <div class="inputBox">
                	<label>Posto/Graduação: </label>
				        <input list="pgs" name="pg" id="pg" value='<?= $rowSelectCli[3] ?>'>
						  <datalist id="pgs">
                            <option value="civil">
						  	<option value="Sd">
						    <option value="Cb">
						    <option value="3º Sgt">
						    <option value="2º Sgt">
						    <option value="1º Sgt">
						    <option value="S Ten">
						  	<option value="Asp">
						    <option value="2º Ten">
						    <option value="1º Ten">
						    <option value="Cap">
						    <option value="Maj">
						    <option value="TC">
						    <option value="Cel">
						    <option value="Gen">
						  </datalist>
        </div>

        <div class="col-md-12">
                        <label class="form-label" for="om"> Organização Militar</label>
                        <input class="form-control form-control-sm" required type="text" name="om" value='<?= $rowSelectCli[4] ?>' placeholder="Ex.: Esqd Cmdo 4ª Bda C Mec" title="OM">
        </div>

        <div class="col-md-6">
            <label class="form-label" for="cpf"> Cpf </label>
            <input class="form-control form-control-sm cpf" required type="text" name="cpf" value='<?= $rowSelectCli[5] ?>' placeholder="Ex.: 000-000-000.00" title="Cpf do cliente">
        </div>

        <div class="col-md-6">
            <label class="form-label" for="idtmil"> Idt Militar/Civil </label>
            <input class="form-control form-control-sm idtmil" required type="text" name="idtmil" value='<?= $rowSelectCli[6] ?>' placeholder="Ex.: 000000000-0" title="Idt do Hóspede">
        </div>

        <div class="col-md-6">
            <label class="form-label" for="dtnasc"> Data de Nascimento </label>
            <input autocomplete="off" class="form-control form-control-sm date" id="datepicker" required type="text" name="dtnasc" value='<?= dataBrasil($rowSelectCli[7]) ?>' title="Data de Nascimento" placeholder="Ex.: 00/00/0000" title="Data de Nascimento do cliente">
        </div>
        
        <div class="col-md-6">
            <label class="form-label" for="telefone"> Telefone </label>
            <input class="form-control form-control-sm phone" required type="text" name="telefone" value='<?= $rowSelectCli[9] ?>' title="Telefone do cliente">
        </div>
        <div class="col-md-6">
            <label class="form-label" for="email"> Email </label>
            <input class="form-control form-control-sm" required type="email" name="email" value='<?= $rowSelectCli[8] ?>' placeholder="Ex.: finnCleyde@email.com" title="Email do cliente">
        </div>
        <div class="col-md-6 ">
            <label class="form-label" for="estado"> Estado </label>
            <select  class="form-select form-select-sm" required name="estado" id="estado-editar" title="Estado onde cliente reside"> 

            </select>
        </div>
        <div class="col-md-6 ">
            <label class="form-label" for="Cidade"> Cidade </label>
            <select  class="form-select form-select-sm" required name="cidade" id="cidade-editar" value='<?= $rowSelectCli[10] ?>' placeholder="Selecione um estado" title="Cidade onde cliente reside"> 
            </select>
        </div>
    </form>
</div>
<div class="modal-footer">
    <button class="btn btn-sm btn-success" type="submit" name="editar" form="formulario-edtiarCli"> Editar </button>
</div>

<script>
    //POPULANDO SELECT (EDITAR CLIENTE)

    //Links APIS
    var apiurl = 'https://servicodados.ibge.gov.br/api/v1/localidades/estados?orderBy=nome';
    var nomeurl = 'https://servicodados.ibge.gov.br/api/v1/localidades/estados/<?= $rowSelectCli[6] ?>';

    //SELECIONA O ESTADO CADASTRADO 
    var estado = '';
    $.getJSON(nomeurl, function (data) {
        estado += '<option value="' + data.sigla + '" selected>' + data.nome + '</option>';
    }).done(function () {
        //ADICIONA OS PROXIMOS ESTADOS
        $.getJSON(apiurl, function (data) {
            $.each(data, function (v, val) {
                let sigla = val.sigla;
                if (sigla !== '<?= $rowSelectCli[6] ?>') {
                    estado += '<option value="' + val.sigla + '">' + val.nome + '</option>';
                }
            });
            $("#estado-editar").html(estado);
        });
    });

    //SELECIONA PRIMEIRO A CIDADE CADASTRADA E DEPOIS AS DEMAIS DISPONIVEIS
    var cidadeCliente = 'https://servicodados.ibge.gov.br/api/v1/localidades/estados/<?= $rowSelectCli[6] ?>/municipios';
    var cidade = '<option value="<?= $rowSelectCli[7] ?>"><?= $rowSelectCli[7] ?></option>';
    $.getJSON(cidadeCliente, function (data) {
        $.each(data, function (v, val) {
            let nomeCidade = val.nome;
            if (nomeCidade !== '<?= $rowSelectCli[7] ?>')
                cidade += '<option value="' + val.nome + '">' + val.nome + '</option>';
        });
        $("#cidade-editar").html(cidade);
    });

    //SELECIONA AS DEMAIS CIDADES, CONFORME OS ESTADOS
    $("#estado-editar").on('change', function (e) {
        let uf = ($(this).val());
        let urlCidade = 'https://servicodados.ibge.gov.br/api/v1/localidades/estados/' + uf + '/municipios';
        $.getJSON(urlCidade, function (data) {
            let cidade = '';
            $.each(data, function (v, val) {
                cidade += '<option value="' + val.nome + '">' + val.nome + '</option>';
            });
            $("#cidade-editar").html(cidade);
        });
    });


</script>
