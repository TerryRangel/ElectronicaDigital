	library IEEE;	 

use IEEE.std_logic_1164.all;
--use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;  
use IEEE.std_logic_arith.all; 


entity Reloj is
	port(
	--Entradas y Salidas  	  
	
	CLK: in std_logic;	 
	RST: in std_logic;
	
	CLK2: out std_logic
	
	
	);					
	
end Reloj;	

architecture relojes of Reloj is	  

signal N,P:std_logic_vector(25 downto 0);

begin
	combinacional:process(P)	
	begin
	  if(P="10111110101111000001111111") then 
		  CLK2<='1';
		  N<="00000000000000000000000000"   ;
		  
	  else	
		  CLK2<='0';
		  N<=P+1;
		  
		  end if;

end process;  
--------------------------
--------------------------
secuencial:process(RST,CLK,N)  
begin
--FLIP FLOP	
if(RST='0')then
	P<="00000000000000000000000000";
elsif(CLK' event and CLK='1')then
	P<=N;
	end if;

	
	end process;
	
	end relojes;

