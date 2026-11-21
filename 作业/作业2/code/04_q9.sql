-- 为三建工程项目建立供应情况的视图V_SPJ，包括供应商代码SNO、零件代码PNO、供应数量QTY
CREATE VIEW V_SPJ AS
SELECT SNO,PNO,QTY
FROM SPJ
WHERE JNO=
  (SELECT JNO
   FROM J
   WHERE JNAME='三建');

-- ① 找出三建工程项目使用的各种零件代码及其数量
SELECT PNO,QTY
FROM V_SPJ;

-- ② 找出供应商S1供应三建工程的情况
SELECT PNO,QTY
FROM V_SPJ
WHERE SNO='S1';
