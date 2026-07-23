<div class="modal fade" id="modalCliente" tabindex="-1" aria-labelledby="" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <img style='height: 2rem; margin-right: 15px' src="img/cliente.png"> <h5 class="modal-title" id="exampleModalLabel"> Cadastro de Hóspede</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form class="row g-2" id="formulario-cliente" action="include/gCliente.php" method="POST">
                    <div class="col-md-12">
                        <label class="form-label" for="nome"> Nome completo</label>
                        <input class="form-control form-control-sm" required type="text" name="nome" autocomplete="off" placeholder="Ex.: ANDERSON LUCIO GOMES" title="Nome do Hóspede">
                    </div>

                    <div class="col-md-12">
                        <label class="form-label" for="nome"> Nome de Guerra</label>
                        <input class="form-control form-control-sm" required type="text" name="nomeg" autocomplete="off" placeholder="Ex.: nome de guerra ou civil" title="Nome de guerra">
                    </div>

                    <div class="inputBox">
                	<label>Posto/Graduação: </label>
				        <input list="pgs" name="pg" id="pg" required>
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
                        <input class="form-control form-control-sm" required type="text" name="om" autocomplete="off" placeholder="Ex.: Esqd Cmdo 4ª Bda C Mec" title="OM">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="cpf"> Cpf </label>
                        <input class="form-control form-control-sm cpf" required type="text" name="cpf" placeholder="Ex.: 000-000-000.00" title="Cpf do Hóspede">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="idtmil"> Idt Militar/Civil </label>
                        <input class="form-control form-control-sm idtmil" required type="text" name="idtmil" placeholder="Ex.: 000000000-0" title="Idt do Hóspede">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="dtnasc"> Data de Nascimento </label>
                        <input class="form-control form-control-sm date datepicker" required type="text" name="dtnasc" title="Data de Nascimento" autocomplete="off" placeholder="Ex.: 00/00/0000" title="Data de Nascimento do Hóspede">
                    </div>
                    
                    <div class="col-md-6">
                        <label class="form-label" for="email"> Email </label>
                        <input class="form-control form-control-sm" required type="email" name="email" placeholder="Ex.: finnCleyde@email.com" title="Email do Hóspede">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label" for="telefone"> Telefone </label>
                        <input class="form-control form-control-sm phone" required type="text" name="telefone" placeholder="Ex.: (00) 0000-0000" title="Telefone do Hóspede">
                    </div>
                    
                    <div class="col-md-6 ">
                        <label class="form-label" for="estado"> Estado </label>
                        <select  class="form-select form-select-sm" required name="estado" id="estado"  title="Estado onde o Hóspede reside"> 

                        </select>
                    </div>
                    <div class="col-md-6 ">
                        <label class="form-label" for="Cidade"> Cidade </label>
                        <select  class="form-select form-select-sm" required name="cidade" id="cidade" title="Cidade onde o Hóspede reside"> 
                            <option disabled selected> Selecione um estado</option> 
                        </select>
                    </div>
                    <div class="col-md-12 d-flex justify-content-end mt-3">
                        <button class="btn btn-sm btn-success" type="submit" name="cadastrar" form="formulario-cliente"><i class="fa-regular fa-floppy-disk"></i> Cadastrar </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>