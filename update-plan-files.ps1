$planFiles = @(
    "ajanta_plan.html",
    "alibaug_plan.html",
    "aurangabad_plan.html",
    "ellora_plan.html",
    "konkan_plan.html",
    "lonavla_plan.html",
    "mahabaleshwar_plan.html",
    "matheran_plan.html",
    "nashik_plan.html",
    "pune_plan.html",
    "shirdi_plan.html"
)

foreach ($file in $planFiles) {
    $content = Get-Content ".\dest_plan\$file" -Raw
    
    # Get the destination name without _plan.html
    $destName = $file -replace '_plan\.html$',''
    $destName = (Get-Culture).TextInfo.ToTitleCase($destName)
    
    # Add the script references before the closing body tag
    $newContent = $content -replace '</body>',@"
    <script src="route-optimization.js"></script>
    <script>
      // Initialize route optimization for $destName
      document.addEventListener('DOMContentLoaded', () => {
        initializeRouteOptimization('$destName');
      });
    </script>
  </body>
"@
    
    # Save the modified content back to the file
    $newContent | Set-Content ".\dest_plan\$file" -NoNewline
}