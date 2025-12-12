library IEEE;
use IEEE.std_logic_1164.all;
-- para comentar se usan dos guiones
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;

-- ENTIDADES
entity Banco is 
end Banco; 

-- ARQUITECTURA 
architecture pruebas of Banco is
   
	component Maquina_Monedas 
		port(
			-- Se declaran entradas y salidas;
			-- Entradas
			RST: in std_logic;
			CLK: in std_logic;
			U : in std_logic; -- Entrada lógica
			-- X : in std_logic_vector(2 downto 0); --ya que se quiere en el orden x2 x1 x0
			D : in std_logic;
			
			-- Salidas
			P : out std_logic; -- Salida lógica
			C : out std_logic -- esta ultima linea no lleva ;
		);
	end component;

	signal U,D,RST,CLK,P,C : std_logic;	

begin	 
	-- llamar al modulo
	Lalo : Maquina_Monedas port map(RST, CLK, U, D, P, C);
	
	RESET: process	
	begin
		RST <= '0';
		wait for 50 ns;	 
		
		RST <= '1';
		wait;
	end process;	 
	
	CLOCK: process
	begin 
		CLK <= '0';
		wait for 10 ns;
		
		CLK <= '1';
		wait for 10 ns;
	end process;	 
	
	Entrada: process	   
	begin
		-- Espera
		U <= '0';
		D <= '0'; 
		wait for 60 ns;
		-- Ingreso un peso
		U <= '1';
		D <= '0';
		wait for 20 ns;	 
		-- Espera
		U <= '0';
		D <= '0';
		wait for 20 ns;
	end process;
end pruebas;
