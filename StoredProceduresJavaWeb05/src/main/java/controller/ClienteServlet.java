package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Cliente;
import persistence.GenericDao;
import persistence.ClienteDao;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;


@WebServlet("/cliente")
public class ClienteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

    public ClienteServlet() {
        super();
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String acao = request.getParameter("acao");
		String cpf = request.getParameter("cpf");
		
		Cliente p = new Cliente();
		String erro = "";
		List<Cliente> clientes = new ArrayList<>();
		
		try {
			if (acao != null) {
				p.setCpf(cpf);
				
				GenericDao gDao = new GenericDao();
				ClienteDao pDao = new ClienteDao(gDao);
				
				if (acao.equalsIgnoreCase("excluir")) {
					pDao.excluir(p);
					clientes = pDao.listar();
					p = null;
				} else {
					p = pDao.buscar(p);
					clientes = null;
				}
			}
		} catch (SQLException | ClassNotFoundException e) {
			erro = e.getMessage();
		} finally {
			request.setAttribute("erro", erro);
			request.setAttribute("cliente", p);
			request.setAttribute("clientes", clientes);

			RequestDispatcher dispatcher = 
					request.getRequestDispatcher("cliente.jsp");
			dispatcher.forward(request, response);

		}
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String saida = "";
		String erro = "";
		List<Cliente> clientes = new ArrayList<Cliente>();
		Cliente p = new Cliente();
		String cmd = "";
		try {
			String cpf = request.getParameter("cpf");
			String nome = request.getParameter("nome");
			String email = request.getParameter("email");
			String limite = request.getParameter("limiteCredito");
			String nascimento = request.getParameter("nascimento");

			cmd = request.getParameter("botao");
			
			if (!cmd.equalsIgnoreCase("Listar")) {
				p.setCpf(cpf);
			}
			if (cmd.equalsIgnoreCase("Inserir") || cmd.equalsIgnoreCase("Atualizar")) {
				p.setNome(nome);
				p.setEmail(email);
				p.setLimiteCredito(Float.parseFloat(limite));
				p.setNascimento(LocalDate.parse(nascimento));
				
			}
			
			GenericDao gDao = new GenericDao();
			ClienteDao pDao = new ClienteDao(gDao);
			
		
			if (cmd.equalsIgnoreCase("Inserir")) {
				saida = pDao.inserir(p);
			}
			if (cmd.equalsIgnoreCase("Atualizar")) {
				saida = pDao.atualizar(p);
			}
			if (cmd.equalsIgnoreCase("Buscar")) {
				p = pDao.buscar(p);
			}
			if (cmd.equalsIgnoreCase("Listar")) {
				clientes = pDao.listar();
			}

		} catch (SQLException | ClassNotFoundException | NumberFormatException e) {
			saida = "";
			erro = e.getMessage();
			if (erro.contains("input string")) {
				erro = "Preencha os campos corretamente";
			}
		} finally {
			if (!cmd.equalsIgnoreCase("Buscar")) {
				p = null;
			}
			if (!cmd.equalsIgnoreCase("Listar")) {
				clientes = null;
			}
			request.setAttribute("erro", erro);
			request.setAttribute("saida", saida);
			request.setAttribute("cliente", p);
			request.setAttribute("clientes", clientes);

			RequestDispatcher dispatcher = 
					request.getRequestDispatcher("cliente.jsp");
			dispatcher.forward(request, response);
		}
	}

}
