library IEEE;	 

use IEEE.std_logic_1164.all;
--use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;  


entity ProyectoSyE is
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
	
end ProyectoSyE;	

architecture Tablero of ProyectoSyE is	  

signal N,P:std_logic_vector(3 downto 0);

begin
	combinacional:process(D,P)	
	begin
	--FUNCIONES	  
	--Combinacional 1
N(3)<=(P(3)and P(1))or(P(3)and not P(1) and P(0)) or (P(3)and not P(2)and not D(1))or(P(3)and not P(2) and D(1) and not D(0))or(P(2)and P(1) and not D(1) and D(0))or(P(2)and P(1)and P(0) and D(1) and not D(0)); 	
N(2)<=(P(2)and not P(1) and P(0))or(P(3)and P(2)and P(1))or(not P(3) and P(2) and not D(1) and not D(0)) or (not P(3) and P(2) and not P(1) and not D(1) ) or (not P(3) and P(2) and not P(0) and not D(0)) or (P(2)and P(1) and D(1) and D(0)) or (not P(2) and P(1)and not D(1) and D(0))or (not P(2) and P(1) and P(0)and D(1) and not D(0)) or (P(3) and not P(2) and not P(1) and not P(0) and D(1) and D(0)); 	
N(1)<=(not P(2) and D(1) and D(0)) or (not P(3) and not P(1) and D(0)) or (P(1) and not D(1) and not D(0)) or (not P(2) and not P(1) and D(0)) or (not P(3) and D(1) and D(0)) or (P(1) and not P(0)and not D(0)) or (not P(1) and P(0) and D(1) and not D(0)) or (not P(1) and P(0) and not D(1) and D(0))or (P(3) and P(2)and P(1) and not D(1))or(P(3)and P(2)and P(1) and P(0)); 
N(0)<=(P(0)and not D(1))or (not P(2) and not P(0) and D(1) and not D(0)) or (not P(3) and not P(0) and D(1) and not D(0)) or (P(1) and not P(0) and D(1) and not D(0)) or(P(3) and not P(2) and P(0) and D(0))or (P(3) and not P(2)and P(1) and not P(0) and D(1))or (P(3)and P(2)and P(1) and P(0));
	 --Combinacional 2
a<= not((not P(3)and P(1))or (P(2)and P(0))or(P(3) and not P(1))or (not P(2) and not P(0)));	 
b<=not((not P(2)) or (not P(1) and not P(0)) or (P(3) and not P(1)) or (P(3) and not P(0)) or (not P(3) and P(1) and P(0)));
c<=not((P(3)and not P(2))OR (P(2)AND P(1)) OR (NOT P(3) AND NOT P(1))OR (P(0)));
d1<=not((not P(3)or P(2)or not P(0)) and (not P(3) or not P(2) or not P(1) or P(0)) and (P(3) or not P(2) or not P(1) or not P(0))and (P(3) or not P(2) or P(1) or P(0)) and (P(2)or P(1) or not P(0)));
e<=not((not P(2) and not P(0)) or (P(3) and not P(1) and not P(0)) or (not P(3)and P(1) and not P(0)));
f<=not((P(3)and not P(2) and not P(1)) or (not P(3) and P(2) and not P(1)) or (not P(3) and not P(1) and not P(0)) or (P(3) and P(2)and P(1)) or(P(2)and P(1) and not P(0)) or (P(3)and P(1) and not P(0)));
g<=not((P(3)and P(2)) or (P(3) and not P(1)) or (P(2) and not P(1)) or (not P(3) and not P(2) and P(1)) or (P(2) and P(1) and not P(0)));
i<=not((P(3)and P(2))or (P(3) and P(1)));
j<=not((P(3)and P(2))or (P(3) and P(1)));	

T(1)<=(P(3) and P(2) and not P(1) and not P(0)) or (P(3) and P(2) and P(1) and P(0));
T(0)<=(P(3) and P(1) and P(0)) or (not P(3) and P(1) and not P(0));

end process;  
--------------------------
--------------------------
secuencial:process(RST,CLK,N)  
begin
--FLIP FLOP	
if(RST='0')then
	P<="0000";
elsif(CLK' event and CLK='1')then
	P<=N;
	end if;

	
	end process;
	
	end Tablero;

