[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$client = New-Object System.Net.WebClient
$client.Encoding = [System.Text.Encoding]::UTF8
$html = $client.DownloadString("https://lumani-impactt.sbs/apps/pagefly?id=7acf0d2b-7d1c-400c-93fb-917c7b1e697b")

$html = $html -replace '(?s)<button class="donate-button">[\s\S]*?</button>', '<button data-givefy-donate></button>'
$html = $html -replace '(?s)<button style="width: 100%; margin-top: unset;" class="donate-button">[\s\S]*?</button>', '<button data-givefy-donate></button>'
$html = $html -replace '(?s)<button id="close-popup-btn".*?</button>', '<button id="close-popup-btn" class="close-btn">×</button>'
$html = $html -replace '</body>', "<script src=`"https://givefy.com.br/embed.js`" data-givefy-id=`"a6a894fa-3171-4e27-95de-226802a1997d`"></script>`n</body>"

[System.IO.File]::WriteAllText("d:\Downloads\lucas\index.html", $html, (New-Object System.Text.UTF8Encoding($false)))
