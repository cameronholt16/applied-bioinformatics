### Question 1

#a
library(DBI)
library(RSQLite)

#b (closed at the end of script)
#I had ChatGPT look at this sheet and write a file that will work as intended for this exercise
conn <- dbConnect(SQLite(), dbname = "%C3%9Cbung4.sqlite")

#c
dbListTables(conn)

### Question 2

#a
dbGetQuery(conn, "SELECT * FROM Gene")

#b
dbGetQuery(conn, "SELECT GenestableID FROM Gene")

#c
dbGetQuery(conn, "SELECT * FROM Gene WHERE GenestableID = \"ENSG00000281614\"")

### Question 3

#a
dbGetQuery(conn, "SELECT GenestableID, \"Genestart(bp)\" FROM Gene")

#b
dbGetQuery(conn, "SELECT TranscriptstableID, GenestableID FROM Transcript")

#c
dbGetQuery(conn, "SELECT Gene.GenestableID, \"Genestart(bp)\", TranscriptstableID FROM Gene JOIN Transcript ON Gene.GenestableID = Transcript.GenestableID")

#d (delete "DESC" for ascending order. Should maybe replace it with ASC, but I think the data is sorted for me anyway)
dbGetQuery(conn, "SELECT Gene.GenestableID, \"Genestart(bp)\", TranscriptstableID FROM Gene JOIN Transcript ON Gene.GenestableID = Transcript.GenestableID ORDER BY Gene.GenestableID DESC")

### Question 4

dbGetQuery(conn,"SELECT COUNT(DISTINCT GenestableID) FROM Transcript")
dbGetQuery(conn,"SELECT COUNT(*)FROM Transcript")
#Not all gene IDs are distinct. There are several transcripts mapping to one gene, so this looks like alternative splicing.

### Question 5

dbGetQuery(conn, "SELECT Gene.GenestableID, \"Genestart(bp)\", count(TranscriptstableID) AS NumberOfTranscripts 
           FROM Gene 
           JOIN Transcript 
           ON Gene.GenestableID = Transcript.GenestableID
           GROUP BY Gene.GenestableID")

### Question 6

dbGetQuery(conn, "SELECT max(\"Geneend(bp)\" - \"Genestart(bp)\") FROM Gene")

### Question 7

dbGetQuery(conn, "SELECT avg(\"Transcriptend(bp)\" - \"Transcriptstart(bp)\") FROM Transcript")


# 1b close the connection
dbDisconnect(conn)
