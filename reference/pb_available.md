# Show available parsers

Show available parsers

## Usage

``` r
pb_available(...)
```

## Arguments

- ...:

  optionally pass URLs to check if respective parser(s) is/are
  available.

## Value

A character vector of supported domains.

## Examples

``` r
pb_available()
#>   [1] "3sat.de"                        "abendblatt.de"                 
#>   [3] "abendzeitung.muenchen.de"       "abs.cbn.com"                   
#>   [5] "ac24.cz"                        "ad.nl"                         
#>   [7] "aftenposten.no"                 "aktualne.cz"                   
#>   [9] "anotherangryvoice.blogspot.com" "augsburger.allgemeine.de"      
#>  [11] "badische.zeitung.de"            "bbc.co.uk"                     
#>  [13] "bbc.com"                        "berliner.kurier.de"            
#>  [15] "berliner.zeitung.de"            "bernama.com"                   
#>  [17] "bild.de"                        "blesk.cz"                      
#>  [19] "blogs.faz.net"                  "bnn.de"                        
#>  [21] "boston.com"                     "bostonglobe.com"               
#>  [23] "br.de"                          "breakingnews.ie"               
#>  [25] "breitbart.com"                  "brisbanetimes.com.au"          
#>  [27] "businessinsider.de"             "buzzfeed.com"                  
#>  [29] "capetownetc.com"                "cbsnews.com"                   
#>  [31] "ceskatelevize.cz"               "cnet.com"                      
#>  [33] "cnn.com"                        "cnnbrasil.com.br"              
#>  [35] "courier.journal.com"            "dailymail.co.uk"               
#>  [37] "dailymail.com"                  "decider.com"                   
#>  [39] "democratandchronicle.com"       "denikn.cz"                     
#>  [41] "denverpost.com"                 "der.postillon.com"             
#>  [43] "derstandard.at"                 "derwesten.de"                  
#>  [45] "deutschlandfunk.de"             "deutschlandfunkkultur.de"      
#>  [47] "dnn.de"                         "dw.com"                        
#>  [49] "echo24.de"                      "edition.cnn.com"               
#>  [51] "epochtimes.de"                  "eu.courier.journal.com"        
#>  [53] "eu.democratandchronicle.com"    "eu.tennessean.com"             
#>  [55] "eu.usatoday.com"                "evolvepolitics.com"            
#>  [57] "express.de"                     "faz.net"                       
#>  [59] "finanzen.net"                   "fnp.de"                        
#>  [61] "focus.de"                       "forbes.com"                    
#>  [63] "fortune.com"                    "foxbusiness.com"               
#>  [65] "foxnews.com"                    "fr.de"                         
#>  [67] "frankenpost.de"                 "freiepresse.de"                
#>  [69] "ftw.usatoday.com"               "geenstijl.nl"                  
#>  [71] "golfweek.usatoday.com"          "handelsblatt.com"              
#>  [73] "haz.de"                         "heidelberg24.de"               
#>  [75] "heise.de"                       "hn.cz"                         
#>  [77] "hna.de"                         "huffingtonpost.co.uk"          
#>  [79] "huffingtonpost.com"             "huffpost.com"                  
#>  [81] "idnes.cz"                       "independent.co.uk"             
#>  [83] "independent.ie"                 "infranken.de"                  
#>  [85] "irishexaminer.com"              "irishmirror.ie"                
#>  [87] "irishtimes.com"                 "irozhlas.cz"                   
#>  [89] "joe.ie"                         "jungefreiheit.de"              
#>  [91] "kabeleins.de"                   "karlsruhe.insider.de"          
#>  [93] "kreiszeitung.de"                "ksta.de"                       
#>  [95] "kurier.at"                      "latimes.com"                   
#>  [97] "lidovky.cz"                     "lvz.de"                        
#>  [99] "mainpost.de"                    "malaymail.com"                 
#> [101] "malaysiakini.com"               "manager.magazin.de"            
#> [103] "marketwatch.com"                "maz.online.de"                 
#> [105] "mdr.de"                         "mediacourant.nl"               
#> [107] "merkur.de"                      "metronieuws.nl"                
#> [109] "mmajunkie.usatoday.com"         "mopo.de"                       
#> [111] "morgenpost.de"                  "n.tv.de"                       
#> [113] "ndr.de"                         "news.de"                       
#> [115] "news.und.nachrichten.de"        "newsflash24.de"                
#> [117] "newstatesman.com"               "newsweek.com"                  
#> [119] "nordkurier.de"                  "nos.nl"                        
#> [121] "novinky.cz"                     "noz.de"                        
#> [123] "nrc.nl"                         "nu.nl"                         
#> [125] "nw.de"                          "nypost.com"                    
#> [127] "nytimes.com"                    "nzz.ch"                        
#> [129] "op.online.de"                   "orf.at"                        
#> [131] "ostsee.zeitung.de"              "pagesix.com"                   
#> [133] "parlamentnilisty.cz"            "presseportal.de"               
#> [135] "prosieben.de"                   "queer.de"                      
#> [137] "rbb24.de"                       "relevanzreporter.de"           
#> [139] "rnd.de"                         "rollingstone.de"               
#> [141] "rp.online.de"                   "rte.ie"                        
#> [143] "rtl.de"                         "rtl.nl"                        
#> [145] "rtlnieuws.nl"                   "ruhr24.de"                     
#> [147] "ruhrnachrichten.de"             "saechsische.de"                
#> [149] "schwaebische.de"                "seznamzpravy.cz"               
#> [151] "sfgate.com"                     "shz.de"                        
#> [153] "skwawkbox.org"                  "sky.com"                       
#> [155] "spiegel.de"                     "srf.ch"                        
#> [157] "stern.de"                       "stuttgarter.zeitung.de"        
#> [159] "sueddeutsche.de"                "suedkurier.de"                 
#> [161] "swp.de"                         "swr3.de"                       
#> [163] "swr.de"                         "swrfernsehen.de"               
#> [165] "t3n.de"                         "t.online.de"                   
#> [167] "tag24.de"                       "tagesanzeiger.ch"              
#> [169] "tagesschau.de"                  "tagesspiegel.de"               
#> [171] "taz.de"                         "techrepublic.com"              
#> [173] "telegraaf.nl"                   "telegraph.co.uk"               
#> [175] "tennessean.com"                 "thecanary.co"                  
#> [177] "theguardian.com"                "thejournal.ie"                 
#> [179] "thesun.ie"                      "thueringer.allgemeine.de"      
#> [181] "time.com"                       "tz.de"                         
#> [183] "us.cnn.com"                     "usatoday.com"                  
#> [185] "vice.com"                       "volkskrant.nl"                 
#> [187] "volksstimme.de"                 "vox.de"                        
#> [189] "wa.de"                          "washingtonpost.com"            
#> [191] "watson.ch"                      "watson.de"                     
#> [193] "waz.de"                         "wdr.de"                        
#> [195] "welt.de"                        "wiwo.de"                       
#> [197] "wn.de"                          "wsj.com"                       
#> [199] "wz.de"                          "yahoo.com"                     
#> [201] "zdf.de"                         "zeit.de"                       
pb_available("https://edition.cnn.com/",
             "https://www.nytimes.com/",
             "https://www.google.com/")
#> https://edition.cnn.com/ https://www.nytimes.com/  https://www.google.com/ 
#>                     TRUE                     TRUE                    FALSE 
```
