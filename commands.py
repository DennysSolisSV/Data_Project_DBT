tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ sudo snap install astral-uv --classic
[sudo] password for tmxcode: 
snap "astral-uv" is already installed, see 'snap help refresh'
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ uv init
Initialized project `data-project-dbt`
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ uv sync
Using CPython 3.13.15
Creating virtual environment at: .venv
Resolved 1 package in 150ms
      Built data-project-dbt @ file:///home/tmxcode/Desktop/Data_Project_DBT                                             
Prepared 1 package in 40ms
Installed 1 package in 19ms
 + data-project-dbt==0.1.0 (from file:///home/tmxcode/Desktop/Data_Project_DBT)
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ .venv/Scripts/activate
bash: .venv/Scripts/activate: No such file or directory
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ .venv/scripts/activate
bash: .venv/scripts/activate: No such file or directory
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ ls
pyproject.toml  README.md  src  uv.lock
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ cd..
cd..: command not found
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ ls
pyproject.toml  README.md  src  uv.lock
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ cd ..
tmxcode@tmxcode:~/Desktop$ ls
 bankruptcy         Course+Resources.rar   Datasets           Python             Script.sql
'codigos linux'     Databricks            'Ecommerce Parts'   pythonScreen.jpg  'Sql Commands.jpeg'
 Course+Resources   Data_Project_DBT       images             ResumeDS.pdf       walmart_data
tmxcode@tmxcode:~/Desktop$ cd Data_Project_DBT
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ ls
pyproject.toml  README.md  src  uv.lock
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ uv sync
Resolved 1 package in 9ms
Checked 1 package in 0.15ms
tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ source .venv/bin/activate
(data-project-dbt) tmxcode@tmxcode:~/Desktop/Data_Project_DBT$ 

uv add dbt-core
uv add dbt-databricks


prueba