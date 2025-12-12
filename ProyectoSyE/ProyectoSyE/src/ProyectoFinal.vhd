library IEEE;	 

use IEEE.std_logic_1164.all;
--use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;  


entity ProyectoFinal is 
	port (
	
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
	i:	out std_logic;
	j: out std_logic;
	T:out std_logic_vector(1 downto 0)
	
	);
					
	
end ProyectoFinal;	

architecture proyecto_mero of ProyectoFinal is  

component Reloj 
	port(
	--Entradas y Salidas  	  
	RST: in std_logic;
	CLK: in std_logic;	 
	
	
	CLK2: out std_logic
	
	
	);					
	
end component;	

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
	i:	out std_logic;
	j: out std_logic;
	T:out std_logic_vector(1 downto 0)
	
	
	);	
	
	end component;
	


	

signal CLK2:std_logic;


begin	 
	
	PR1: Reloj port map (CLK, RST,CLK2);--contador
	PR2: ProyectoSyE port map(RST,CLK2,D,a,b,c,d1,e,f,g,i,j,T);
	
		
	end  proyecto_mero;
