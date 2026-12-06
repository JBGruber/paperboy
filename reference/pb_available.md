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
#>  [11] "az.online.de"                   "badische.zeitung.de"           
#>  [13] "bbc.co.uk"                      "bbc.com"                       
#>  [15] "berliner.kurier.de"             "berliner.zeitung.de"           
#>  [17] "bernama.com"                    "bild.de"                       
#>  [19] "blesk.cz"                       "blogs.faz.net"                 
#>  [21] "bnn.de"                         "boston.com"                    
#>  [23] "bostonglobe.com"                "br.de"                         
#>  [25] "breakingnews.ie"                "breitbart.com"                 
#>  [27] "brisbanetimes.com.au"           "businessinsider.de"            
#>  [29] "buzzfeed.com"                   "capetownetc.com"               
#>  [31] "cbsnews.com"                    "ceskatelevize.cz"              
#>  [33] "cnet.com"                       "cnn.com"                       
#>  [35] "cnnbrasil.com.br"               "courier.journal.com"           
#>  [37] "dailymail.co.uk"                "dailymail.com"                 
#>  [39] "decider.com"                    "democratandchronicle.com"      
#>  [41] "denikn.cz"                      "denverpost.com"                
#>  [43] "der.postillon.com"              "derstandard.at"                
#>  [45] "derwesten.de"                   "deutschlandfunk.de"            
#>  [47] "deutschlandfunkkultur.de"       "dnn.de"                        
#>  [49] "dw.com"                         "echo24.de"                     
#>  [51] "edition.cnn.com"                "epochtimes.de"                 
#>  [53] "eu.courier.journal.com"         "eu.democratandchronicle.com"   
#>  [55] "eu.tennessean.com"              "eu.usatoday.com"               
#>  [57] "evolvepolitics.com"             "express.de"                    
#>  [59] "faz.net"                        "finanzen.net"                  
#>  [61] "fnp.de"                         "focus.de"                      
#>  [63] "forbes.com"                     "fortune.com"                   
#>  [65] "foxbusiness.com"                "foxnews.com"                   
#>  [67] "fr.de"                          "frankenpost.de"                
#>  [69] "freiepresse.de"                 "ftw.usatoday.com"              
#>  [71] "geenstijl.nl"                   "golfweek.usatoday.com"         
#>  [73] "handelsblatt.com"               "haz.de"                        
#>  [75] "heidelberg24.de"                "heise.de"                      
#>  [77] "hn.cz"                          "hna.de"                        
#>  [79] "huffingtonpost.co.uk"           "huffingtonpost.com"            
#>  [81] "huffpost.com"                   "idnes.cz"                      
#>  [83] "independent.co.uk"              "independent.ie"                
#>  [85] "infranken.de"                   "irishexaminer.com"             
#>  [87] "irishmirror.ie"                 "irishtimes.com"                
#>  [89] "irozhlas.cz"                    "joe.ie"                        
#>  [91] "jungefreiheit.de"               "kabeleins.de"                  
#>  [93] "karlsruhe.insider.de"           "kreiszeitung.de"               
#>  [95] "ksta.de"                        "kurier.at"                     
#>  [97] "latimes.com"                    "lidovky.cz"                    
#>  [99] "lvz.de"                         "mainpost.de"                   
#> [101] "malaymail.com"                  "malaysiakini.com"              
#> [103] "manager.magazin.de"             "marketwatch.com"               
#> [105] "maz.online.de"                  "mdr.de"                        
#> [107] "mediacourant.nl"                "merkur.de"                     
#> [109] "metronieuws.nl"                 "mmajunkie.usatoday.com"        
#> [111] "mopo.de"                        "morgenpost.de"                 
#> [113] "n.tv.de"                        "ndr.de"                        
#> [115] "news.de"                        "news.und.nachrichten.de"       
#> [117] "newsflash24.de"                 "newstatesman.com"              
#> [119] "newsweek.com"                   "nordkurier.de"                 
#> [121] "nos.nl"                         "novinky.cz"                    
#> [123] "noz.de"                         "nrc.nl"                        
#> [125] "nu.nl"                          "nw.de"                         
#> [127] "nypost.com"                     "nytimes.com"                   
#> [129] "nzz.ch"                         "op.online.de"                  
#> [131] "orf.at"                         "ostsee.zeitung.de"             
#> [133] "pagesix.com"                    "parlamentnilisty.cz"           
#> [135] "presseportal.de"                "prosieben.de"                  
#> [137] "queer.de"                       "rbb24.de"                      
#> [139] "relevanzreporter.de"            "rnd.de"                        
#> [141] "rollingstone.de"                "rp.online.de"                  
#> [143] "rte.ie"                         "rtl.de"                        
#> [145] "rtl.nl"                         "rtlnieuws.nl"                  
#> [147] "ruhr24.de"                      "ruhrnachrichten.de"            
#> [149] "saechsische.de"                 "schwaebische.de"               
#> [151] "seznamzpravy.cz"                "sfgate.com"                    
#> [153] "shz.de"                         "skwawkbox.org"                 
#> [155] "sky.com"                        "spiegel.de"                    
#> [157] "srf.ch"                         "stern.de"                      
#> [159] "stuttgarter.zeitung.de"         "sueddeutsche.de"               
#> [161] "suedkurier.de"                  "swp.de"                        
#> [163] "swr3.de"                        "swr.de"                        
#> [165] "swrfernsehen.de"                "t3n.de"                        
#> [167] "t.online.de"                    "tag24.de"                      
#> [169] "tagesanzeiger.ch"               "tagesschau.de"                 
#> [171] "tagesspiegel.de"                "taz.de"                        
#> [173] "techrepublic.com"               "telegraaf.nl"                  
#> [175] "telegraph.co.uk"                "tennessean.com"                
#> [177] "thecanary.co"                   "theguardian.com"               
#> [179] "thejournal.ie"                  "thesun.ie"                     
#> [181] "thueringer.allgemeine.de"       "time.com"                      
#> [183] "tz.de"                          "us.cnn.com"                    
#> [185] "usatoday.com"                   "vice.com"                      
#> [187] "volkskrant.nl"                  "volksstimme.de"                
#> [189] "vox.de"                         "wa.de"                         
#> [191] "washingtonpost.com"             "watson.ch"                     
#> [193] "watson.de"                      "waz.de"                        
#> [195] "wdr.de"                         "welt.de"                       
#> [197] "wiwo.de"                        "wn.de"                         
#> [199] "wsj.com"                        "wz.de"                         
#> [201] "yahoo.com"                      "zdf.de"                        
#> [203] "zeit.de"                       
pb_available("https://edition.cnn.com/",
             "https://www.nytimes.com/",
             "https://www.google.com/")
#> https://edition.cnn.com/ https://www.nytimes.com/  https://www.google.com/ 
#>                     TRUE                     TRUE                    FALSE 
```
