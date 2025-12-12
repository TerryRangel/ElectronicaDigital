library IEEE;	 

use IEEE.std_logic_1164.all;
--use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;  


entity Prueba is
					
	
end Prueba;	

architecture intento of Prueba is  

component ProyectoSyE 
	port(
	--Entradas y Salidas  	  
	RST: in std_logic;
	CLK: in std_logic;
	
	D:in std_logic_vector(1 downto 0);
	
	
	--Salidas
	a: out std_logic;	   
	b: out std_logic;
	c: out std_logic;
	d1: out std_logic;
	e: out std_logic;
	f: out std_logic;
	g: out std_logic;
	i:out std_logic;
	j: out std_logic;
	T:out std_logic_vector(1 downto 0)
	
	
	);					
	
end component;	

signal RST,CLK,a,b,c,d1,e,f,g,i,j:std_logic;
signal D,T :std_logic_vector(1 downto 0);


begin	
	--Llamar modulo
	
	Tablero: ProyectoSyE 
	port map(RST,CLK,D,a,b,c,d1,e,f,g,i,j,T);					
	
	RESET:Process
	begin
		RST<='0';
		wait for 50 ns;		
		RST<='1';
		wait;
	end process;
	
	CLOCK:process
	begin
		CLK<='0';
		wait for 10 ns;
		CLK<='1';
		wait for 10	ns;
		end process;
	ENTRADA:process
	begin
		D(0)<='0'; 
		D(1)<='0'; 
		wait for 10 ns;		  
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;	
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;	
		D(0)<='1'; 
		D(1)<='1'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;
		D(0)<='0'; 
		D(1)<='1'; 
		wait for 10 ns;	
		D(0)<='0'; 
		D(1)<='1'; 
		wait for 10 ns;	
		D(0)<='1'; 
		D(1)<='1'; 
		wait for 10 ns;
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;	 
		D(0)<='0'; 
		D(1)<='1'; 
		wait for 10 ns;	
		D(0)<='1'; 
		D(1)<='0'; 
		wait for 10 ns;	 
		D(0)<='0'; 
		D(1)<='1'; 
		wait for 10 ns;	
		
		
		
		
		
		
		
		
		
		end process;
		
	end intento;
