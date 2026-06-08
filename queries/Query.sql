select emp.name,dept.name from emp,dept where emp.dept_id = dept.id;

select e.*,d.name from emp e left join dept d on e.dept_id = d.id;

select a.name,b.name from emp a,emp b where a.managerid = b.id;

select a.name '员工',b.name '领导' from emp a left join emp b on a.managerid = b.id;

select id from dept where name = '销售部' or name = '市场部';

select * from emp where dept_id in (select id from dept where name = '销售部' or name = '市场部');

select id from dept where name = '财务部';

select emp.salary from emp where dept_id = (select id from dept where name = '研发部');

select * from emp where salary > any (select emp.salary from emp where dept_id = (select id from dept where name = '研发部'));

select job, salary from emp where name = '鹿杖客' or name = '宋远桥';

select a.name,b.name from emp a,dept b where a.entrydate > '2006-01-01' and a.dept_id = b.id;




