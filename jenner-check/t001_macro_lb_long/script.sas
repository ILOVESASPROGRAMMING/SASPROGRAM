LIBNAME RAWDATA "."; *SAS数据集存放位置;
OPTIONS FMTSEARCH=(RAWDATA); 

**************************************************生成纵向数据集**************************************************;

%MACRO lb(N=,LBTEST=,NAM=,LBCAT=,DM=); *抽取横向结构数据集中的其中一个检测项目并转换成纵向结构数据集;
	DATA LB&N.;
		RETAIN siteid subjectid Studyevent VISIT ItemGroupRepeatKey LBCAT LBTEST LBORRESU LBORRES LBNRIND LBCLSIG; *RETAIN语句有两个作用：1. 声明变量顺序 2. 声明这些变量进入下次迭代时保留上一次迭代的值;
		LENGTH LBCAT LBTEST LBORRES $30. LBORRESU $10. ;
		SET RAWDATA.&DM.;

		*给新变量赋值;
		LBCAT="&LBCAT"; *检测项目的类别;
		LBTEST="&LBTEST"; *检测项目;
		LBORRESU=VVALUE(&NAM.ORRESU); *项目检测值的单位;
		LBORRES=&NAM.ORRES; *检测项目的检测值;
		LBNRIND=&NAM.NRIND; *检测项目的检测值是否异常;
		LBCLSIG=&NAM.CLSIG; *检测项目的检测值是否具有临床意义;

		LABEL
		siteid="中心编号"
		LBCAT="检测类型"
		LBTEST="检测项目"
		LBORRESU="单位"
		LBORRES="检测结果"
		LBNRIND="是否异常"
		LBCLSIG="临床意义";

		FORMAT
		LBNRIND NRIND.
		LBCLSIG NYC.;
		KEEP siteid subjectid Studyevent VISIT ItemGroupRepeatKey LBCAT LBTEST LBORRESU LBORRES LBNRIND LBCLSIG;
	RUN;
%MEND;
%lb(n=1,lbtest=红细胞,nam=RBC,lbcat=血常规,dm=LB1);
%lb(n=2,lbtest=血红蛋白,nam=HGB,lbcat=血常规,dm=LB1);
%lb(n=3,lbtest=白细胞,nam=WBC,lbcat=血常规,dm=LB1);

DATA LB; *合并所有检测项目数据集成为数据集LB;
SET LB1-LB3;
RUN;

PROC PRINT DATA=LB; RUN;
