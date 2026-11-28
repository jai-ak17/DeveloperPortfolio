API Interaction Summary



1\. What is a REST API?



A REST API is a way for different software applications to communicate over the internet using HTTP methods. It allows applications to request and exchange data in formats such as JSON.



2\. HTTP Status Codes



\- 200 OK: The request was successful, and the server returned the requested data.

\- 404 Not Found: The requested resource could not be found on the server.



3\. jq Filter Used



../ShellScripts/jq.exe.exe '{name:.name, repos:.public\_repos, followers:.followers, joined:.created\_at}' github\_profile.json



Explanation:



\- ".name" – Extracts the GitHub user's name.

\- ".public\_repos" – Extracts the number of public repositories.

\- ".followers" – Extracts the number of followers.

\- ".created\_at" – Extracts the account creation date.



The "jq" tool processes JSON data and extracts selected fields.

