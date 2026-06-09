$port = 8765
$file = "C:\Users\reham_upsibq0\Documents\RoyalPrincessChallenge.html"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()
Write-Host "Server started on http://localhost:$port"
while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $content = [System.IO.File]::ReadAllBytes($file)
    $ctx.Response.ContentType = "text/html; charset=utf-8"
    $ctx.Response.ContentLength64 = $content.Length
    $ctx.Response.OutputStream.Write($content, 0, $content.Length)
    $ctx.Response.OutputStream.Close()
}
