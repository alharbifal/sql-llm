Select
contract.amountinriyal AS 'المبلغ المتبقي من العقد',
contract.approvaldate AS 'تاريخ الموافقة على العملية',
contract.automationdataid AS 'contract_automationdataid',
contract.basicdata_currencyid AS 'contract_basicdata_currencyid',
contract.basicdata_iscapitalcontract AS 'هل العقد مصنف رأس مالية؟',
contract.brief AS 'وصف مختصر للعقد',
contract.creationtime AS 'تاريخ انشاء العقد',
contract.enddate AS 'تاريخ انتهاء العقد',
contract.govagencyid AS 'معرف الجهة',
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
contractbudgetitem.projectitemid AS 'معرف عنصر الميزانية',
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
ge.govagencyid AS 'معرف الجهة 2',
--govagency.govsectionid AS 'معرف القسم',
--govagency.govsectorid AS 'معرف القطاع',
ge.namearabic AS 'اسم الجهة',
--govsection.govsectionid AS 'معرف القسم',
--govsection.govsectorid AS 'govsection_govsectorid',
--govsection.namearabic AS 'اسم القسم',
step.namearabic AS 'المرحلة الحالية للعقد',
step.stepid AS 'step_معرف الخطوة'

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
       --Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[govagency]
       --ON [contract].[govagencyid] = [govagency].[govagencyid]
       --LEFT join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[govsection]
       --ON [govagency].[govsectionid] = [govsection].[govsectionid]
       Left join [EXPRO_CONNEC].[mashroatdbprd].[expro_econtract].[step]
       ON [contract].[stepid] = [step].[stepid]
	   INNER join [EXPRO_CONNEC].[mashroatdbprd].[expro_emarket].[govagency] ge
	   on ge.[govagencyid] = [contract].[govagencyid]
       where contract.enddate >= CURRENT_TIMESTAMP


       select * from EXPRO_CONNEC.mashroatdbprd.expro_econtract.step



           SELECT
        T.tendername AS 'اسم المنافسة',
        T.tenderid AS 'معرف المنافسة',
        Q.result_create_date AS 'تاريخ الانشاء',
        Q.isactive AS 'فعال؟',
        Q.qualificationlookupid AS 'معرف بحث التأهيل',
        Q.qualification_result_score AS 'نتيجة التأهيل',
        Q.qualification_final_result_id AS 'معرف نتيجة التأهيل النهائية',
        Q.supplier_failing_result AS 'سبب إلغاء التأهيل',
        L.qualification_result AS 'نوع التأهيل'
    FROM [EXPRO_CONNEC].[mashroatdbprd].[expro_monafasat].[qualificationfinalresult] Q
    INNER JOIN [EXPRO_CONNEC].[mashroatdbprd].[expro_monafasat].[Tender] T
        ON Q.tenderid = T.tenderid
    LEFT JOIN [EXPRO_CONNEC].[mashroatdbprd].[expro_monafasat].[qualificationlookup] L
        ON Q.qualificationlookupid = L.qualificationlookupid


        
SELECT *
  FROM [EXPRO_CONNEC].[mashroatdbprd].[expro_monafasat].[tenderactivity] a
  LEFT JOIN [EXPRO_CONNEC].[mashroatdbprd].[expro_monafasat].[activity]b on a.activityid=b.activityid 