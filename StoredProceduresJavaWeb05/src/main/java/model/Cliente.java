package model;

import java.time.LocalDate;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Cliente {
	
	private String cpf;
	private String nome;
	private String email;
	private Float limiteCredito;
	private LocalDate nascimento;
	private String dtNasc;
}
