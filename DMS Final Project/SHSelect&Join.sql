Use SmartHome;

SELECT ho.HomeownerID, ho.EmailAddress, ho.Street, ho.PhoneNumber, ho.EntryDate, ho.FirstName, ho.LastName, h.HomeID
FROM Homeowner ho, home h
WHERE ho.Homeownerid = h.HomeownerID; 

SELECT m.MaintenanceID, m.EntryDate, m.DeviceID, m.Cost, m.StatusID, 
d.DeviceTypeID, d.RoomID
FROM Device d, Maintenance m
WHERE m.DeviceID = d.DeviceID;

SELECT d.DeviceID, d.RoomID, d.DeviceTypeID, 
dt.DeviceName, dt.DeviceDescription
FROM Device d, DeviceType dt
WHERE d.DeviceTypeID = dt.DeviceTypeID; 

SELECT m.MaintenanceID, m.EntryDate, m.DeviceID, m.Cost, m.StatusID, 
s.StartDate, s.EndDate, s.Status, s.ServiceDescription, s.Status
FROM Maintenance m, Status s 
WHERE m.StatusID = s.StatusID; 

SELECT at.ActionTypeID, at.ActionName, a.ActionValue, a.ActionID
FROM ActionType at, Action a
WHERE at.ActionTypeID = a.ActionTypeID; 

SELECT c.ConditionID, c.ConditionTypeID, c.ConditionValue, c.ActionID, ct.ConditionTypeName
FROM `Condition` c, ConditionType ct
WHERE c.ConditionTypeID = ct.ConditionTypeID;

SELECT ar.RuleID, ar.DeviceID, ar.ConditionID, c.ConditionTypeID, c.ConditionValue, c.ActionID
FROM `Condition` c, AutomationRule ar
WHERE c.ConditionID = ar.ConditionID;  

SELECT ar.RuleID, ar.DeviceID, ar.ConditionID, d.RoomID, d.DeviceTypeID
FROM AutomationRule ar, Device d 
WHERE ar.DeviceID = d.DeviceID; 

SELECT *
FROM Homeowner;

SELECT *
FROM Home;

SELECT *
FROM DeviceType;

SELECT *
FROM Status;

SELECT *
FROM Room;

SELECT *
FROM Device;

SELECT * 
FROM Maintenance;

SELECT * 
FROM ActionType; 

SELECT * 
FROM Action; 

SELECT * 
FROM ConditionType; 

SELECT *
FROM `Condition`; 

SELECT * 
FROM AutomationRule; 

SELECT count(ho.HomeownerID) as Number_of_Homes, ho.HomeownerID
FROM Homeowner ho
INNER JOIN home h
ON ho.HomeownerID = h.HomeownerID
GROUP By ho.HomeownerID
ORDER By ho.HomeownerID; 