-- 		Select 
-- 		contract.amountinriyal AS 'المبلغ المتبقي من العقد',
-- 		contract.approvaldate AS 'تاريخ الموافقة على العملية',
-- 		contract.automationdataid AS 'contract_automationdataid',
-- 		contract.basicdata_currencyid AS 'contract_basicdata_currencyid',
-- 		contract.basicdata_iscapitalcontract AS 'هل العقد مصنف رأس مالية؟',
-- 		contract.brief AS 'وصف مختصر للعقد',
-- 		contract.creationtime AS 'تاريخ انشاء العقد',
-- 		contract.enddate AS 'تاريخ انتهاء العقد',
-- 		contract.govagencyid AS 'معرف الجهة',
-- 		contract.id AS 'معرف العقد',
-- 		contract.issecret AS 'هل العقد ذو طابع سري',
-- 		contract.isvisionachievement AS 'هل العقد من برامج تحقيق الرؤية؟',
-- 		contract.name AS 'اسم العقد',
-- 		contract.originalamount AS 'قيمة العقد على المنصة',
-- 		contract.referencenumber AS 'الرقم المرجعي للعقد',
-- 		contract.stepid AS 'معرف الخطوة',
-- 		contract.tendername AS 'اسم المنافسة المرتبطة بالعقد',
-- 		contract.tenderreferencenumber AS 'الرقم المرجعي للمنافسة المرتبطة بالعقد',
-- 		contractbudgetitem.cash AS 'القيمة على السيولة',
-- 		contractbudgetitem.contractbaseid AS 'contractbudgetitem_contractbaseid',
-- 		contractbudgetitem.cost AS 'القيمة على التكاليف',
-- 		contractbudgetitem.id AS 'معرف العقد_contractbudgetitem',
-- 		contractbudgetitem.projectitemid AS 'معرف عنصرالميزانية',
-- 		contractcurrency.code AS 'رمز العملة',
-- 		contractcurrency.id AS 'معرف العقد_contractcurrency',
-- 		contractcurrency.shortdescription AS 'وصف قصير للعملة',
-- 		contractorsdata.automationdataid AS 'contractorsdata_automationdataid',
-- 		contractorsdata.contractorsigndate AS 'تاريخ توقيع العقد من المقاول',
-- 		contractorsdata.govagencysigndate AS 'تاريخ توقيع الجهة',
-- 		contractorsdata.id AS 'معرف العقد_contractorsdata',
-- 		contractpaymentitem.amount AS 'المبلغ المرتبط بعنصر الدفع',
-- 		contractpaymentitem.contractbaseid AS 'contractpaymentitem_contractbaseid',
-- 		contractpaymentitem.id AS 'معرف العقد_contractpaymentitem',
-- 		contractpaymentitem.remainamount AS 'المبلغ المتبقي',
-- 		contractvendor.commercialregistrationnumber AS 'رقم السجل التجاري للمورد',
-- 		contractvendor.contractbaseid AS 'contractvendor_contractbaseid',
-- 		contractvendor.id AS 'معرف العقد_contractvendor',
-- 		contractvendor.nationalitycode AS 'رمز جنسية المورد',
-- 		contractvendor.nationalityname AS 'اسم جنسية المورد',
-- 		contractvendor.vendorname AS 'اسم المورد',
-- 		govagency.govagencyid AS 'معرف الجهة 2',
-- 		govagency.govsectionid AS 'معرف القسم_govagency',
-- 		govagency.govsectorid AS 'معرف القطاع',
-- 		govagency.namearabic AS 'اسم الجهة',
-- 		govsection.govsectionid AS 'معرف القسم',
-- 		govsection.govsectorid AS 'govsection_govsectorid',
-- 		govsection.namearabic AS 'اسم القسم',
-- 		step.namearabic AS 'المرحلة الحالية للعقد',
-- 		step.stepid AS 'step_معرف الخطوة'
-- 		INTO dbo.chatwithContracts 
-- 			  FROM [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contract]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractpaymentitem]
-- 			  ON [contract].[ID] = [contractpaymentitem].[contractbaseid]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractbudgetItem]
-- 			  ON [contract].[ID] = [contractbudgetItem].[contractbaseid]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractcurrency]
-- 			  ON [contract].[basicdata_currencyid] = [contractcurrency].[ID]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractorsdata]
-- 			  ON [contract].[automationdataid] = [contractorsdata].[automationdataid]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractvendor]
-- 			  ON [contract].[id] = [contractvendor].[contractbaseid]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[govagency]
-- 			  ON [contract].[govagencyid] = [govagency].[govagencyid]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[govsection]
-- 			  ON [govagency].[govsectionid] = [govsection].[govsectionid]
-- 			  Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[step]
-- 			  ON [contract].[stepid] = [step].[stepid]

-- Select
DROP TABLE  IF EXISTS expro_report.dbo.chatwithContracts;
		Select 
		contract.amountinriyal AS 'المبلغ المتبقي من العقد',
		contract.approvaldate AS 'تاريخ الموافقة على العملية',
		contract.automationdataid AS 'contract_automationdataid',
		contract.basicdata_currencyid AS 'contract_basicdata_currencyid',
		contract.basicdata_iscapitalcontract AS 'هل العقد مصنف رأس مالية؟',
		contract.brief AS 'وصف مختصر للعقد',
		contract.creationtime AS 'تاريخ انشاء العقد',
		contract.enddate AS 'تاريخ انتهاء العقد',
		contract.id AS 'معرف العقد',
		contract.issecret AS 'هل العقد ذو طابع سري',
		contract.isvisionachievement AS 'هل العقد من برامج تحقيق الرؤية؟',
		contract.name AS 'اسم العقد',
		contract.originalamount AS 'قيمة العقد على المنصة',
		contract.referencenumber AS 'الرقم المرجعي للعقد',
		contract.stepid AS 'معرف الخطوة',
		contract.tendername AS 'اسم المنافسة المرتبطة بالعقد',
		contract.tenderreferencenumber AS 'الرقم المرجعي للمنافسة المرتبطة بالعقد',
		contractbudgetitem.cash AS 'القيمة على السيولة',
		contractbudgetitem.contractbaseid AS 'contractbudgetitem_contractbaseid',
		contractbudgetitem.cost AS 'القيمة على التكاليف',
		contractbudgetitem.id AS 'معرف العقد_contractbudgetitem',
		contractbudgetitem.projectitemid AS 'معرف عنصرالميزانية',
		contractcurrency.code AS 'رمز العملة',
		contractcurrency.id AS 'معرف العقد_contractcurrency',
		contractcurrency.shortdescription AS 'وصف قصير للعملة',
		contractorsdata.automationdataid AS 'contractorsdata_automationdataid',
		contractorsdata.contractorsigndate AS 'تاريخ توقيع العقد من المقاول',
		contractorsdata.govagencysigndate AS 'تاريخ توقيع الجهة',
		contractorsdata.id AS 'معرف العقد_contractorsdata',
		contractpaymentitem.amount AS 'المبلغ المرتبط بعنصر الدفع',
		contractpaymentitem.contractbaseid AS 'contractpaymentitem_contractbaseid',
		contractpaymentitem.id AS 'معرف العقد_contractpaymentitem',
		contractpaymentitem.remainamount AS 'المبلغ المتبقي',
		contractvendor.commercialregistrationnumber AS 'رقم السجل التجاري للمورد',
		contractvendor.contractbaseid AS 'contractvendor_contractbaseid',
		contractvendor.id AS 'معرف العقد_contractvendor',
		contractvendor.nationalitycode AS 'رمز جنسية المورد',
		contractvendor.nationalityname AS 'اسم جنسية المورد',
		contractvendor.vendorname AS 'اسم المورد',
		govagency.govagencyid AS 'معرف الجهة',
		govagency.namearabic AS 'اسم الجهة',
		step.namearabic AS 'المرحلة الحالية للعقد',
		step.stepid AS 'step_معرف الخطوة'
		INTO expro_report.dbo.chatwithContracts 
      FROM [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contract]
      Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractpaymentitem]
      ON [contract].[ID] = [contractpaymentitem].[contractbaseid]
      Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractbudgetItem]
      ON [contract].[ID] = [contractbudgetItem].[contractbaseid]
      Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractcurrency]
      ON [contract].[basicdata_currencyid] = [contractcurrency].[ID]
      Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractorsdata]
      ON [contract].[automationdataid] = [contractorsdata].[automationdataid]
      Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[contractvendor]
      ON [contract].[id] = [contractvendor].[contractbaseid]
      Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_emarket].[govagency]
      ON [contract].[govagencyid] = [govagency].[govagencyid]
      Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[step]
      ON [contract].[stepid] = [step].[stepid]




 SELECT SUM(قيمة_العقد) AS TotalValue FROM ( SELECT DISTINCT [معرف العقد], [قيمة العقد على المنصة] AS قيمة_العقد FROM [expro_report].[dbo].[chatwithContracts] WHERE YEAR([تاريخ انشاء العقد]) = 2025 AND [step_معرف الخطوة] NOT IN (912,132,133) ) a;

 SELECT TOP 10 [معرف العقد] AS ContractID, [اسم العقد], [اسم الجهة], [قيمة العقد على المنصة] AS ContractValue FROM ( SELECT DISTINCT [معرف العقد], [اسم العقد], [اسم الجهة], [قيمة العقد على المنصة] FROM [expro_report].[dbo].[chatwithContracts] WHERE YEAR([تاريخ انشاء العقد]) = 2025 AND [step_معرف الخطوة] NOT IN (912,132,133) ) b ORDER BY ContractValue DESC;


  SELECT TOP 10 c.[اسم العقد], DATEDIFF(day, c.[تاريخ انشاء العقد], c.[تاريخ انتهاء العقد]) AS مدة_اليوم FROM (SELECT DISTINCT [معرف العقد], [اسم العقد], [تاريخ انشاء العقد], [تاريخ انتهاء العقد] FROM [expro_report].[dbo].[chatwithContracts] WHERE [step_معرف الخطوة] NOT IN (912,132,133)) c ORDER BY مدة_اليوم DESC