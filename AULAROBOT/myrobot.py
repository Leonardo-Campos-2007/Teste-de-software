class myrobot(object):
    def cadastra_usuario(self, nome, senha):
        self._nome = nome
        self._senha = senha
        self._status = "offline"
        print(f"Cadastro: 'user':'{self._nome}','senha':'{self._senha}'")
    
    def o_nome_cadastrado_deve_ser(self, nome):
        if nome != self._nome:
            raise AssertionError(f"Cadastrado:{self._nome}.Esperado:{nome}")

    def a_senha_cadastrada_deve_ser(self, nome, senha):
        if nome != self._nome:
            raise AssertionError(f"{nome} nao encontrado")
        
        if senha != self._senha:
            raise AssertionError(f"Senha cadastrada:{self._senha}.Esperada:{senha}")

    def usuario_solicita_acesso(self, nome, senha):
        self._status = "offline"
        if nome == self._nome and senha == self._senha:
            self._status = "online"
    
    def o_estado_deve_ser(self, status):
        if (self._status != status):
            raise AssertionError(f"Estado:{self._status}.Esperado:{status}")


    def o_usuaria_encerra_o_acesso(self):
        self._status = "offline"
        
  
        
    





    