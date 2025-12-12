library IEEE;
use IEEE.std_logic_1164.all;
-- para comentar se usan dos guiones
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;

-- ENTIDADES
entity Maquina_Monedas is 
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
end Maquina_Monedas; 

-- ARQUITECTURA 
architecture pepe of Maquina_Monedas is  -- se pone el nombre de la arquitectura seguido del nombre de la entidad

	signal Qn, Qp : std_logic_vector(2 downto 0); -- para que sean Qn2 Qn1 Qn0 y Qp2 Qp1 Qp0
begin
	
	comb: process(Qp, U, D) -- aquí van las funciones que afectan a otras variables como tal
	begin
		-- Funciones
		-- r <= (A and B) or (not(A) and not(B)); -- <= significa que la variable A tomará los valores que están después del signo	
		-- r = (A*B)+(A'*B')	
		
		-- Combinacional 1
	 	Qn(2) <= Qp(1) and not(Qp(0)) and D;
	  	Qn(1) <= (not(Qp(2)) and not(Qp(1)) and D) or (not(Qp(1)) and Qp(0) and U) or (Qp(1) and not(Qp(0)) and not(D));
	  	Qn(0) <= (not(Qp(1)) and Qp(0) and not(U)) or (not(Qp(2)) and not(Qp(0)) and U);  
	  
	  	-- Combinacional 2
	  	P <= (Qp(0) and Qp(1)) or Qp(2);
	  	C <= Qp(2);
	end process comb; 

	sec: process(RST, CLK) -- aquí se crea el flip flop y van variables que afectan a otras variables
	begin
		-- Flip-Flop
		if (RST = '0') then 
			Qp <= "000";
		elsif (CLK' event and CLK='1') then
			Qp <= Qn;
		end if;
	end process sec;
	
end pepe;
