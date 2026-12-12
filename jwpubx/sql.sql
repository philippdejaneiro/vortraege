SELECT 
    l.BlockIdentifier AS Absatz_oder_Feld,
    n.Title AS Notiz_Titel,
    n.Content AS Notiz_Text,
    um.ColorIndex AS Farbe,
    br.StartToken,
    br.EndToken
FROM Location l
LEFT JOIN Note n ON l.LocationId = n.LocationId
LEFT JOIN UserMark um ON l.LocationId = um.LocationId
LEFT JOIN BlockRange br ON um.UserMarkId = br.UserMarkId
WHERE l.MepsDocumentId = 2026601;