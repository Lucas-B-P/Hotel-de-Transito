<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8"> <!-- Adicionando a meta tag de codificação -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="app/assets/bootstrap-5.1.3/css/bootstrap.min.css" type="text/css" rel="stylesheet">
    <title> HTO - 4a Bda C Mec</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            background-image: url('logo/HTR01.png'); /* Definindo a imagem de fundo */
            background-repeat: no-repeat; /* Impede a repetição da imagem */
            background-size: cover; /* Redimensiona a imagem para cobrir todo o fundo */
        }

        .login-container {
           
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            flex-direction: column;
        }

        #login-box {
            background-color: white;
            max-width: 300px;
            padding: 20px;
            text-align: center;
            border-radius: 10px; /* Arredondando o campo de login */
        }

        .mensagem {
            opacity: 0.8;
        }

        body,
        html {
            height: 100%;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .centered-image {
            max-width: 200px;
            max-height: 150px;
        }

        /* Estilos para o rodapé */
        .footer-container {
            text-align: center;
            margin-top: -70px; /* Valor ajustado para subir o rodapé */
            color: #fff;
        }

        .footer-link {
            color: #fff;
            text-decoration: none;
        }

        .footer-address {
            margin-top: -20px; /* Valor ajustado para subir o texto do endereço */
        }

        .footer-developed {
            font-size: 16px; /* Tamanho da fonte aumentado para 16px */
            margin-top: 10px; /* Espaço entre o endereço e o texto "Developed by Ten Moslaves" */
            color: yellow; /* Cor do texto "Developed by Ten Moslaves" em amarelo */
        }

    </style>
</head>

<body>



<!-- biblioteca JavaScript que permite a aplicação de máscaras em campos de entrada de texto, facilitando a formatação e validação de dados digitados pelo usuário. -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.inputmask/5.0.6/jquery.inputmask.min.js"></script>

<script>
  $(document).ready(function() {
    $('.phone').inputmask('(00) 00000-0000');
  });
</script>


<!-- Aqui está o código completo com a formatação automática do campo "CPF". -->

<script src="app/assets/bootstrap-5.1.3/js/bootstrap.js"></script>
<script src="app/assets/bootstrap-5.1.3/js/bootstrap.bundle.min.js"></script>



<!-- Script para formatação automática do campo "CPF" -->
<script src="app/assets/js/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function() {
        // Função para formatar o campo "CPF" automaticamente
        $("#login").on("input", function() {
            var value = $(this).val();
            value = value.replace(/\D/g, ''); // Remove caracteres não numéricos

            // Adiciona o ponto após os três primeiros dígitos do CPF
            value = value.replace(/^(\d{3})(\d)/g, '$1.$2');

            // Adiciona os pontos e o hífen no formato XXX.XXX.XXX-XX
            value = value.replace(/^(\d{3})\.(\d{3})(\d)/g, '$1.$2.$3');
            value = value.replace(/\.(\d{3})(\d)/g, '.$1-$2');

            // Limita o campo a 14 caracteres (XXX.XXX.XXX-XX)
            if (value.length > 14) {
                value = value.slice(0, 14);
            }

            // Atualiza o valor do campo
            $(this).val(value);
        });
    });
</script>

<!-- FIM... do código completo com a formatação automática do campo "CPF". -->





    <div class="content-container"> <!-- Div adicional para agrupar o conteúdo -->
        <div class="login-container">
            <h3 class="text-center text-white"> Acesso ao Sistema </h3>
            <div id="login-box">
                <!-- Informações adicionadas aqui -->
                <!-- Script criado e desenvolvido por: Herrison Trugilho -->
                <!-- Email para contato: herrison.sistemas@gmail.com -->

                <!-- Tornando a imagem "hto.png" clicável e redirecionando para o link -->
                <a href="http://intranet.4bdacmec.eb.mil.br/index.php/pt/" target="_blank">
                    <img class="centered-image" src="logo/hto.png" alt="HTO Logo">
                </a>
                
                <h3 class="text-center text-white"> HTO Dourados-MS </h3>

                <div id="login-form" class="col-md-12">
                    <form class="p-3" action="verLogin/verLogin.php" method="post">
                        <?php
                        if (isset($_GET['text'])) {
                            if (isset($_GET['type']) AND $_GET['type'] == '1') {
                                $text = 'text-danger';
                            } else {
                                $text = 'text-success';
                            }
                            echo "<h5 class='mensagem $text text-center'> " . $_GET['text'] . "</h5>";
                        }
                        ?>

                        <!-- Código do campo "CPF" com formatação automática -->
                        <div class="form-group">
                           <!--  <label class="form-label" for="login">CPF:</label><br> -->
                            <input type="text" name="login" id="login" class="form-control form-control-sm" placeholder="Informe seu CPF" maxlength="14">
                        </div>
                        <div class="form-group mt-2">
                            <!--   <label class="form-label" for="senha">Senha:</label><br> -->
                            <input type="password" name="senha" id="senha" class="form-control form-control-sm" placeholder="Senha">
                        </div>
                        <button style="background-color: #4CA2DE;" name="btn-login" class="btn btn-sm col-12  mt-3"> Login

                        </button>

  <!-- Adicione o link ou botão para "Esqueci minha senha" -->
        <a href="verLogin/recuperarSenha.php" class="btn btn-sm col-12 mt-2">Esqueci minha senha</a>
   

<!-- ... Código posterior ... -->
                    </form>
                </div>
            </div>
        </div>









        <!-- Rodapé -->
        <div class="footer-container">
            <p class="footer-address">Avenida Guaicurus, 7500 - Zona Rural Dourados/MS  CEP 79.812-050 Telefone: (67)3416-9452/<a href="https://api.whatsapp.com/send?phone=5567999028466" target="_blank">(67)99902-8466</a> E-mail: htr@4bdacmec.eb.mil.br</p>
            <a class="footer-link" href="http://intranet.4bdacmec.eb.mil.br/index.php/pt/divisao-de-pessoal?layout=edit&id=256" target="_blank">
                <p class="footer-developed">Developed by Ten Moslaves</p>
            </a>
            <a class="footer-link" href="https://4bdacmec.eb.mil.br/index.php/pt/hospedagem" target="_blank">Veja mais</a>
        </div>
    </div>

</body>
<!--bootstrap-->
<script src="app/assets/bootstrap-5.1.3/js/bootstrap.js"></script>
<script src="app/assets/bootstrap-5.1.3/js/bootstrap.bundle.min.js"></script>
<!-- Script para formatação automática do campo "CPF" -->
<script src="app/assets/js/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function() {
        // Função para formatar o campo "CPF" automaticamente
        $("#login").on("input", function() {
            var value = $(this).val();
            value = value.replace(/\D/g, ''); // Remove caracteres não numéricos

            // Adiciona os pontos e o hífen no formato XXX.XXX.XXX-XX
