CREATE DATABASE cadastroCliente
GO
USE cadastroCliente
GO
CREATE TABLE Cliente(
CPF				CHAR(11)		NOT NULL,
nome			VARCHAR(100)	NOT NULL,
email			VARCHAR(200)	NOT NULL,
limiteCredito	DECIMAL(7,2)	NOT NULL,
dtNascimento	DATE			NOT NULL

PRIMARY KEY(CPF)
)
GO
CREATE PROCEDURE sp_calculodigito(@cpf CHAR(11), @qtdeCaract INT, @multip INT, @digito INT OUTPUT)
AS
BEGIN
	DECLARE @ctd INT = 1,
			@soma INT = 0

	WHILE(@ctd <= @qtdeCaract)
	BEGIN
		SET @soma = @soma + (CAST(SUBSTRING(@cpf, @ctd, 1) AS INT)*@multip)
		SET @ctd = @ctd + 1
		SET @multip = @multip - 1
	END

	SET @soma = @soma % 11
	IF(@soma < 2)
		SET @digito = 0
	ELSE
		SET @digito = 11 - @soma
END
GO
CREATE PROCEDURE sp_validacpf(@cpf CHAR(11), @valida BIT OUTPUT)
AS
IF(@cpf NOT LIKE '%[^0-9]%' OR @cpf NOT IN ('00000000000', '11111111111', '22222222222', '33333333333',
								   '44444444444', '55555555555', '66666666666', '77777777777',
								   '88888888888', '99999999999'))
BEGIN
	DECLARE @digito1 INT = 0,
			@digito2 INT = 0
	
	EXEC sp_calculodigito @cpf, 9, 10, @digito1 OUTPUT
	EXEC sp_calculodigito @cpf, 10, 11, @digito2 OUTPUT

	IF (@digito1 = (CAST(SUBSTRING(@cpf, 10,1) AS INT)) AND
		@digito2 = RIGHT(@cpf, 1))
		SET @valida = 1
	ELSE
		SET @valida = 0
END
ELSE
BEGIN 
	SET @valida = 0
END
GO
CREATE PROCEDURE sp_cadastracliente(@op CHAR(1), @cpf CHAR(11), @nome VARCHAR(100), @email VARCHAR(200), 
									@limiteCredito DECIMAL(7,2), @dtNascimento DATE, @msg VARCHAR(100) OUTPUT)
AS
	DECLARE @validoCPF BIT
	EXEC sp_validacpf @cpf, @validoCPF OUTPUT

	IF (@validoCPF = 1)
	BEGIN
		IF(UPPER(@op) = 'D')
		BEGIN
			DELETE Cliente WHERE cpf = @cpf
			SET @msg = 'Cliente CPF '+CAST(@cpf AS VARCHAR(11)) + ' excluído com sucesso!'
		END
		ELSE IF (UPPER(@op) = 'A')
		BEGIN
			UPDATE Cliente
			SET nome = @nome, email = @email, limiteCredito = @limiteCredito, dtNascimento = @dtNascimento
			WHERE cpf = @cpf
			SET @msg = @nome + ' modificado(a) com sucesso!'
		END
		ELSE IF (UPPER(@op) = 'I')
		BEGIN
			INSERT INTO Cliente VALUES
			(@cpf, @nome, @email, @limiteCredito, @dtNascimento)
			SET @msg = @nome + ' inserido(a) com sucesso!'
		END
	END
	ELSE
	BEGIN
		RAISERROR('CPF inválido.', 16, 1)
	END
GO
