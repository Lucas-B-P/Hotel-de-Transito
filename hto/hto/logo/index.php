<!--    
    Script criado e desenvolvido por: Herrison Trugilho 
    Email para contato: herrison.sistemas@gmail.com
-->
<!DOCTYPE html>
<html lang="pt-br">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="app/assets/bootstrap-5.1.3/css/bootstrap.min.css" type="text/css" rel="stylesheet">
        <title>Login - Pousada do Sossego</title>
        <style>
            body {
                margin: 0;
                padding: 0;
                background-color: #274259;
            }
            .login {
                height: 100vh;
            }

            #login-box{
                background-color: white;
            }
            .mensagem {
                opacity: 0.8;
            }
           
            #login-colum{
                max-width: 300px;
            }
            
        </style>
    </head>

    <body>
        <div class="login d-flex justify-content-center align-items-center">
            <div id="login-colum" class="col-sm-12">
                <h3 class="text-center text-white"> Acesso ao sistema </h3>
                <div id="login-box" class="col-md-12">
                    <form id="login-form" class="p-3" action="verLogin/verLogin.php" method="post">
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
                        <div class="form-group">
                            <label class="form-label" for="username">Login:</label><br>
                            <input type="text" name="login" id="login" class="form-control form-control-sm">
                        </div>
                        <div class="form-group mt-2">
                            <label class="form-label" for="password">Senha:</label><br>
                            <input type="password" name="senha" id="senha" class="form-control form-control-sm">
                        </div>
                        <button style="background-color: #4CA2DE;" name="btn-login" class="btn btn-sm col-12  mt-3"> Login </button>
                    </form>
                </div>
            </div>
        </div>
    </body>
    <!--bootstrap-->
    <script src="app/assets/bootstrap-5.1.3/js/bootstrap.js"></script>
    <script src="app/assets/bootstrap-5.1.3/js/bootstrap.bundle.min.js"></script>
    <!--jquery-->
    <script src="app/assets/js/jquery-3.6.0.min.js"></script>
    <script>
        setTimeout(function () {
            $('.mensagem').fadeOut(300, function () {
                $('.mensagem').remove();
            });
        }, 3000);

    </script>

</html>
<!--    
    Script criado e desenvolvido por: Herrison Trugilho 
    Email para contato: herrison.sistemas@gmail.com
-->