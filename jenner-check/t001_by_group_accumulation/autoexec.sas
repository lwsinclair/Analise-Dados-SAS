options obs=100;

/* Mock data for cgdexcel.produtos and cgdexcel.vendas */
data work.produtos;
  length CodProduto $6 Descricao $30 CodGrupo $4 CodDepto $4;
  input CodProduto $ Descricao $ CodGrupo $ CodDepto $ PrecoUnitario;
  datalines;
P001 Notebook_15pol G001 D001 3500.00
P002 Mouse_Wireless G001 D001 89.90
P003 Teclado_USB G001 D001 120.00
P004 Monitor_24pol G002 D001 1200.00
P005 Impressora_Laser G002 D001 890.00
P006 Cadeira_Escritorio G003 D002 750.00
P007 Mesa_Escritorio G003 D002 1100.00
P008 Armario_Escritorio G003 D002 950.00
P009 Caneta_Esferografica G004 D002 3.50
P010 Resma_Papel_A4 G004 D002 25.00
;
run;

data work.vendas;
  length CodProduto $6 DataVenda $10;
  input CodProduto $ DataVenda $ QtdeVendida;
  datalines;
P001 01/03/2021 2
P001 05/03/2021 1
P002 02/03/2021 10
P002 08/03/2021 5
P003 03/03/2021 4
P003 10/03/2021 3
P004 04/03/2021 1
P005 06/03/2021 2
P006 07/03/2021 3
P007 09/03/2021 1
P008 11/03/2021 2
P009 12/03/2021 50
P010 13/03/2021 20
P010 14/03/2021 15
;
run;
