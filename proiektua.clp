(deftemplate egoera
   (multislot kasilak (type SYMBOL))
   (slot tamaina (type INTEGER))
)

(defglobal ?*taula* = (create$))
(defglobal ?*hasiera* = 0)
(defglobal ?*txanda* = 2)
(defglobal ?*kol* = nil)
(defglobal ?*kolmak* = nil)
(defglobal ?*fitxakop* = 4); ez dio axola tamainak, beti 4 piezakin hasten da.
(defglobal ?*partidamartxan* = 1)

(deffunction gameOver (?tamaina ?hurrengoTxanda);txandapasa egiteko ere berrerabiltzen da
    (bind ?beteta (* ?tamaina ?tamaina))
    (if (or (>= ?*fitxakop* ?beteta) (>= ?*fitxakop* 64)) then
        (assert (partidamartxan 0))
    else
        (assert (txanda ?hurrengoTxanda))
    )
    (return 1)
)

(deffunction getindex (?fila ?zutol ?tamaina)
   (return (+ (* (- ?fila 1) ?tamaina) ?zutol))
)
(deffunction posizioBalidoa (?erren ?zut ?azterErren ?azterZut ?tamaina ?nireKolorea ?aurkakoKolorea ?taula ?lehena)
   (bind ?hurrengoErren (+ ?erren ?azterErren))
   (bind ?hurrengoZut (+ ?zut ?azterZut))
   
   (if (or (< ?hurrengoErren 1) (> ?hurrengoErren ?tamaina) (< ?hurrengoZut 1) (> ?hurrengoZut ?tamaina)) then
      (return 0)
   )
   
   (bind ?ind (+ (* (- ?hurrengoErren 1) ?tamaina) ?hurrengoZut))
   (bind ?edukia (nth$ ?ind ?taula))
   
   (if (= ?lehena 1) then
      (if (eq ?edukia ?aurkakoKolorea) then
         (return (posizioBalidoa ?hurrengoErren ?hurrengoZut ?azterErren ?azterZut ?tamaina ?nireKolorea ?aurkakoKolorea ?taula 0))
      else
         (return 0)
      )
   else
      (if (eq ?edukia ?aurkakoKolorea) then
         (return (posizioBalidoa ?hurrengoErren ?hurrengoZut ?azterErren ?azterZut ?tamaina ?nireKolorea ?aurkakoKolorea ?taula 0))
      else
         (if (eq ?edukia ?nireKolorea) then
            (return 1)
         else
            (return 0)
         )
      )
   )
)
(deffunction zortziNorabideak(?errenkada ?zutabe ?tamaina ?taula) 
    (bind ?ind (+ (* (- ?errenkada 1) ?tamaina) ?zutabe))
    (bind ?ni (nth$ ?ind ?taula))
    (bind ?aurkaria b)
    
    (if (eq ?ni z) then
        (bind ?aurkaria b)
    else
        (bind ?aurkaria z)
    )
    (if (or (= (posizioBalidoa ?errenkada ?zutabe -1 -1 ?tamaina ?ni ?aurkaria ?taula 1) 1)
            (= (posizioBalidoa ?errenkada ?zutabe 0 -1 ?tamaina ?ni ?aurkaria ?taula 1) 1)
            (= (posizioBalidoa ?errenkada ?zutabe 1 -1 ?tamaina ?ni ?aurkaria ?taula 1) 1)
            (= (posizioBalidoa ?errenkada ?zutabe -1 0 ?tamaina ?ni ?aurkaria ?taula 1) 1)
            (= (posizioBalidoa ?errenkada ?zutabe 1 0 ?tamaina ?ni ?aurkaria ?taula 1) 1)
            (= (posizioBalidoa ?errenkada ?zutabe -1 1 ?tamaina ?ni ?aurkaria ?taula 1) 1)
            (= (posizioBalidoa ?errenkada ?zutabe 0 1 ?tamaina ?ni ?aurkaria ?taula 1) 1)
            (= (posizioBalidoa ?errenkada ?zutabe 1 1 ?tamaina ?ni ?aurkaria ?taula 1) 1)) then
        (return 1)
     else
        (return 0)
     )
)

(deffunction posizioBalidoakBilatu(?tablero ?tamaina ?kolorea)
    (bind ?i 1)
    (bind ?posizioenLista (create$))
    
    (progn$ (?kasilla ?tablero)
        (if (eq ?kasilla -) then
            (bind ?tableroBerria (replace$ ?tablero ?i ?i ?kolorea))
            (bind ?col (mod ?i ?tamaina))
        (if (= ?col 0) then (bind ?col ?tamaina)) 
        (bind ?erren (+ (div (- ?i 1) ?tamaina) 1))
        
        (if (= (zortziNorabideak ?erren ?col ?tamaina ?tableroBerria) 1) then 
            (bind ?listaBerria (create$ ?i ?posizioenLista))
            (bind ?posizioenLista ?listaBerria)
        )
        (bind ?tableroBerria (replace$ ?tablero ?i ?i -))
        
        )
        (bind ?i (+ ?i 1))
    )

    (return ?posizioenLista)
)
(deffunction mugimenduPosibleak (?kolorea ?tamaina ?tablero)
    (bind ?i 0)
    (bind ?mugikop 0)
    
    (bind ?aurkaria z)
    (bind ?ni b)
    (if (eq ?kolorea "Zuria") then
        (bind ?aurkaria b)
        (bind ?ni z)
    )
    (progn$ (?kasilla ?tablero)
        (bind ?i (+ ?i 1))
        
        (bind ?errenkada 1) 
        (bind ?ikopia ?i)
        (while (> ?ikopia ?tamaina) do
            (bind ?ikopia (- ?ikopia ?tamaina))
            (bind ?errenkada (+ ?errenkada 1))
        )
        (bind ?zutabe ?ikopia)
        
        (if (eq ?kasilla -) then
            (if (or (= (posizioBalidoa ?errenkada ?zutabe 0 1 ?tamaina ?ni ?aurkaria ?tablero 1) 1)
                    (= (posizioBalidoa ?errenkada ?zutabe 1 0 ?tamaina ?ni ?aurkaria ?tablero 1) 1)
                    (= (posizioBalidoa ?errenkada ?zutabe 1 1 ?tamaina ?ni ?aurkaria ?tablero 1) 1)
                    (= (posizioBalidoa ?errenkada ?zutabe -1 0 ?tamaina ?ni ?aurkaria ?tablero 1) 1)
                    (= (posizioBalidoa ?errenkada ?zutabe -1 1 ?tamaina ?ni ?aurkaria ?tablero 1) 1)
                    (= (posizioBalidoa ?errenkada ?zutabe -1 -1 ?tamaina ?ni ?aurkaria ?tablero 1) 1)
                    (= (posizioBalidoa ?errenkada ?zutabe 0 -1 ?tamaina ?ni ?aurkaria ?tablero 1) 1)
                    (= (posizioBalidoa ?errenkada ?zutabe 1 -1 ?tamaina ?ni ?aurkaria ?tablero 1) 1)) then
                (bind ?mugikop (+ ?mugikop 1))
            )
        )
    )
    (return ?mugikop)
)

(deffunction ebalFun (?tablero ?tamaina);kolorea?
    
    (bind ?i 0)
    (bind ?score 0)
    ;eskinen indizeak: 1, tamaina, (tamaina*(tamaina-1))+1, tamaina*tamaina
    ;puntuazioa kudeatzeko xakean erabiltzen den antzeko sistema bat erabiltzen da. non score==0-k esan nahi du partida berdinduta dagoela, score geroz eta handiagoa izan (positiboagoa )zuria hobeto doa eta geroz eta txikiagoa izan (negatiboagoa) beltza hobeto doa.    
    (progn$ (?kasilla ?tablero)
        (bind ?i (+ ?i 1))
        (bind ?eskina (+ (* ?tamaina (- ?tamaina 1)) 1))
        (bind ?besteeskina (* ?tamaina ?tamaina))
        (if (or (= ?i 1)(= ?i ?tamaina)(= ?i ?eskina)(= ?i ?besteeskina)) then; eskina da, dagokion jokalariari puntuazio hobea eman
            (if (eq ?kasilla z) then
                (bind ?score (+ ?score 100))
            )
            (if (eq ?kasilla b) then
                (bind ?score (- ?score 100))
            )
    else
    ; ez da eskina bat
        (bind ?txar 2)
        (bind ?txar2 (+ ?eskina 1))
        (bind ?txar3 (- ?tamaina 1))
        (bind ?txar4 (- ?besteeskina 1))
        (bind ?txar5 (+ 1 ?tamaina))
        (bind ?txar6 (+ ?tamaina ?tamaina))
        (bind ?txar7 (- ?eskina ?tamaina))
        (bind ?txar8 (- ?besteeskina ?tamaina))
        (bind ?txar9 (+ ?txar5 1))
        (bind ?txar10 (- ?txar6 1))
        (bind ?txar11 (+ ?txar7 1))
        (bind ?txar12 (- ?txar8 1))
        (if (and(or (= ?i ?txar)(= ?i ?txar5)(= ?i ?txar9))(eq (nth$ 1 ?tablero) -)) then ;lehenengo eskinaren albokoak, eta eskina harrapatu daiteke
            (if (eq ?kasilla z) then
                (bind ?score (- ?score 100))
            )
            (if (eq ?kasilla b) then
                (bind ?score (+ ?score 100))
            )
        )
        (if (and(or (= ?i ?txar3)(= ?i ?txar6)(= ?i ?txar10))(eq (nth$ ?tamaina ?tablero) -)) then; bigarren eskinaren albokoak, eta eskina harrapatu daiteke
            (if (eq ?kasilla z) then
                (bind ?score (- ?score 100))
            )
            (if (eq ?kasilla b) then
                (bind ?score (+ ?score 100))
            )
        )
        (if (and(or (= ?i ?txar2)(= ?i ?txar7)(= ?i ?txar11))(eq (nth$ ?eskina ?tablero) -)) then; hirugarren eskinaren albokoak, eta eskina harrapatu daiteke
            (if (eq ?kasilla z) then
                (bind ?score (- ?score 100))
            )
            (if (eq ?kasilla b) then
                (bind ?score (+ ?score 100))
            )
        )
        (if (and(or (= ?i ?txar4)(= ?i ?txar8)(= ?i ?txar12))(eq (nth$ ?besteeskina ?tablero) -)) then; laugarren eskinaren albokoak, eta eskina harrapatu daiteke
            (if (eq ?kasilla z) then
                (bind ?score (- ?score 100))
            )
            (if (eq ?kasilla b) then
                (bind ?score (+ ?score 100))
            )
        )    
 ; fitxa kopurua gehitu puntuazioari
            (if (eq ?kasilla z) then
            (bind ?score (+ ?score 1))
            )
            (if (eq ?kasilla b) then
            (bind ?score (- ?score 1))
            )
        
        )
    
   
    )
;atal honetan uneko posiziorako bi koloreen mugimendu kopurua hartzen da kontuan, txanda begiratu gabe. esango nuke optimoa ez den arren puntuazioaren estimazio dezente bat eman beharko lukeela
(bind $?zuriMugiKop (mugimenduPosibleak "Zuria" ?tamaina ?tablero))
(bind $?beltzMugiKop (mugimenduPosibleak "Beltza" ?tamaina ?tablero))
(if (= ?zuriMugiKop 0) then ;txandapasa
   (bind ?score -1000)
)
(if (= ?beltzMugiKop 0) then;txandapasa
    (bind ?score 1000)
)
(if (and(<> ?zuriMugiKop 0)(<> ?beltzMugiKop 0)) then; ez da txandapasa, mugimendu kopuru diferentzia kalkulatu
   (bind ?mugimenduKopDiff (- ?zuriMugiKop ?beltzMugiKop))        
   (bind ?mugiKopEguneratzeko (* ?mugimenduKopDiff 10))
   (bind ?score (+ ?score ?mugiKopEguneratzeko))
)    

(return ?score)
)

(deffunction irauliNorabidea (?tablero ?erren ?zut ?azterErren ?azterZut ?tamaina ?nireKolorea ?aurkakoKolorea)
   (bind ?hurrengoErren (+ ?erren ?azterErren))
   (bind ?hurrengoZut (+ ?zut ?azterZut))

   (if (or (< ?hurrengoErren 1) (> ?hurrengoErren ?tamaina) (< ?hurrengoZut 1) (> ?hurrengoZut ?tamaina)) then
      (return ?tablero)
   )

   (bind ?ind (+ (* (- ?hurrengoErren 1) ?tamaina) ?hurrengoZut))
   (bind ?edukia (nth$ ?ind ?tablero))

   (if (eq ?edukia ?aurkakoKolorea) then
      (bind ?tableroBerria (replace$ ?tablero ?ind ?ind ?nireKolorea))
      (return (irauliNorabidea ?tableroBerria ?hurrengoErren ?hurrengoZut ?azterErren ?azterZut ?tamaina ?nireKolorea ?aurkakoKolorea))
   else
      ; gure fitxa bada edo hutsik badago gelditu
      (return ?tablero)
   )
)

(deffunction aplikatuJokaldia (?tablero ?indizea ?kolorea ?tamaina)
   (bind ?nireKolorea ?kolorea)
   (bind ?aurkakoKolorea z)
   (if (eq ?kolorea z) then
      (bind ?aurkakoKolorea b)
   )

   (bind ?zutabe (mod ?indizea ?tamaina))
   (if (= ?zutabe 0) then (bind ?zutabe ?tamaina))
   (bind ?errenkada (+ (div (- ?indizea 1) ?tamaina) 1))

   (bind ?taulaEguneratua (replace$ ?tablero ?indizea ?indizea ?nireKolorea))

   (if (= (posizioBalidoa ?errenkada ?zutabe -1 -1 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe -1 -1 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )
   (if (= (posizioBalidoa ?errenkada ?zutabe -1 0 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe -1 0 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )
   (if (= (posizioBalidoa ?errenkada ?zutabe -1 1 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe -1 1 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )
   (if (= (posizioBalidoa ?errenkada ?zutabe 0 -1 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe 0 -1 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )
   (if (= (posizioBalidoa ?errenkada ?zutabe 0 1 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe 0 1 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )
   (if (= (posizioBalidoa ?errenkada ?zutabe 1 -1 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe 1 -1 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )
   (if (= (posizioBalidoa ?errenkada ?zutabe 1 0 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe 1 0 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )
   (if (= (posizioBalidoa ?errenkada ?zutabe 1 1 ?tamaina ?nireKolorea ?aurkakoKolorea ?tablero 1) 1) then
      (bind ?taulaEguneratua (irauliNorabidea ?taulaEguneratua ?errenkada ?zutabe 1 1 ?tamaina ?nireKolorea ?aurkakoKolorea))
   )

   (return ?taulaEguneratua)
)
(defrule checkGame
    (declare (salience 1000))
    (partidamartxan 0)
    (egoera (kasilak $?k) (tamaina ?t))
    =>
    ;defrule batekin egin dugunez tableroa inprimatzea, ezin dugu rule hori deitu tableroaren bukaera egoeran. eskuz inprimatuko da hamen
    
    (bind ?kontador 0)
  (printout t "Uneko egoera:" crlf)
  (bind ?zuria 0)
(bind ?beltza 0)
  (progn$ (?a $?k)
  (if (eq ?a z) then
            (bind ?zuria (+ ?zuria 1))
            )
            (if (eq ?a b) then
            (bind ?beltza (+ ?beltza 1))
            )
    (if (= ?kontador ?t) then
      (printout t crlf)
      (bind ?kontador 0)
    )
    (printout t ?a " ")
    (bind ?kontador (+ ?kontador 1))
  )
  (printout t crlf)
    (if (> ?zuria ?beltza) then
        (printout t "Zuriak irabazi dute." crlf)
    else
    (if (> ?beltza ?zuria) then
       (printout t "Beltzak irabazi dute." crlf)
        
    else
    (printout t "Fitxa kopuru berdina. Empate." crlf)
    )
    )
    (printout t "Zurien fitxa kopurua: " ?zuria crlf)
    (printout t "Beltzen fitxa kopurua: " ?beltza crlf)
    (printout t "Partida bukatu da." crlf)
    (halt)
)

(defrule mahai-tamaina
  =>
  (printout t "Nolako tamaina nahiko zenuke :" crlf)
  (printout t "Bikoitia eta gutxienez 4 izan behar du kantitatea." crlf)
  (bind ?n (read))
  (while (neq (mod ?n 2) 0) do
      (printout t "Ez da bikoitia." crlf)
      (printout t "Sartu beste zenbaki bat :" crlf)
      (bind ?n (read))
  )
  (bind ?total (* ?n ?n))
  (bind ?*taula* (create$))
  (bind ?i 0)

  (bind ?erdia (- (+ (/ ?n 2) (* ?n (- (/ ?n 2) 1))) 1))

  (while (< ?i ?total) do
    (if (= ?i ?erdia) then
        (bind ?*taula* (create$ ?*taula* z))
    else
        (if (= ?i (+ ?erdia 1)) then
            (bind ?*taula* (create$ ?*taula* b))
        else
            (if (= ?i (+ ?erdia ?n)) then
                (bind ?*taula* (create$ ?*taula* b))
            else
                (if (= ?i (+ 1 (+ ?erdia ?n))) then
                    (bind ?*taula* (create$ ?*taula* z))
                else
                    (bind ?*taula* (create$ ?*taula* -))
                )
            )
        )
    ) 
    (bind ?i (+ ?i 1))
  )

  (assert (egoera (tamaina ?n) (kasilak ?*taula*)))
  (assert (hasiera 1))
)

(defrule inprimatu-egoera
    (declare (salience 100))
  (egoera (kasilak $?k) (tamaina ?t))
  =>
  (bind ?kontador 0)
  (printout t "Uneko egoera:" crlf)
  (progn$ (?a $?k)
    (if (= ?kontador ?t) then
      (printout t crlf)
      (bind ?kontador 0)
    )
    (printout t ?a " ")
    (bind ?kontador (+ ?kontador 1))
  )
  (printout t crlf) 
  (printout t "Score: " (ebalFun ?k ?t) crlf)
)

(defrule hasiera
  (hasiera 1)
  =>
  (printout t "Hasiko gara jolasten:" crlf)
  (printout t "Zein kolore nahi duzu? Zuria (z) ala Beltza (b)?" crlf)
  (bind ?kolorea (read))
  
  (while (not (or (eq ?kolorea z) (eq ?kolorea b))) do
      (printout t "Ez da kolore onargarri bat." crlf)
      (printout t "Sartu beste kolore bat :" crlf)
      (bind ?kolorea (read))
  )
   
  (printout t "Kolore hau aukeratu duzu: "  ?kolorea crlf)
  (bind ?*kol* ?kolorea) 
   (if (eq ?*kol* z) then
        (bind ?*kolmak* b)
        else (bind ?*kolmak* z)
        )
    (if (eq ?kolorea z) then
    (printout t "Makina hasiko da jolasten." crlf)
    (assert (txanda 0))
  else 
    (printout t "Zu hasiko zara jolasten." crlf)
    (assert (txanda 1))
  )
  )


(defrule jokalaritxanda
   ?e <- (egoera (kasilak $?tableroa) (tamaina ?t)) 
   ?tx <- (txanda 1)
   =>
   (bind ?bidezkoak (posizioBalidoakBilatu ?tableroa ?t ?*kol*))
   
   (if (= (length$ ?bidezkoak) 0) then
       (printout t "Ez daukazu mugimendu balidorik. Txanda pasatzen duzu." crlf)
       (retract ?tx)
       (bind ?bat (gameOver ?t 0)) 
   else
       (printout t "Zein errenkadatan txertatu nahi duzu pieza? (Lehenengo indizea 1 da)" crlf)
       (bind ?errenkada (read))
       (printout t "Zein zutabetan txertatu nahi duzu pieza? (Lehenengo indizea 1 da)" crlf)
       (bind ?zutabe (read))
      
       (bind ?indizea (getindex ?errenkada ?zutabe ?t))
      
       (while (eq (member$ ?indizea ?bidezkoak) FALSE) do
           (printout t "Jokaldia ez da baliozkoa, sartu beste bat." crlf)
           (printout t "Errenkada: ")
           (bind ?errenkada (read))
           (printout t "Zutabea: ")
           (bind ?zutabe (read))
           (bind ?indizea (getindex ?errenkada ?zutabe ?t))
       )
      
       (bind ?taulaBerria (aplikatuJokaldia ?tableroa ?indizea ?*kol* ?t))
       (retract ?e)

       (assert (egoera (kasilak ?taulaBerria) (tamaina ?t)))
       (retract ?tx)
       (bind ?*fitxakop* (+ ?*fitxakop* 1)) 
       (printout t "Fitxa kopurua: " ?*fitxakop* crlf)
       (bind ?bat (gameOver ?t 0)) 
   )
)

(defrule makinatxanda
   ?e <- (egoera (kasilak $?taula) (tamaina ?t))
   ?tx <- (txanda 0)
   =>
   (bind ?jugadas (posizioBalidoakBilatu ?taula ?t ?*kolmak*))
   
   (if (= (length$ ?jugadas) 0) then
       (printout t "Makinak ez du mugimendu balidorik. Txanda pasatzen du." crlf)
       (retract ?tx)
       (bind ?bat (gameOver ?t 1))
   else
        (if (eq ?*kolmak* z) then
        (bind ?mejorScore -9999) 
        else
        (bind ?mejorScore 9999)
        )
       (bind ?mejorJugada -1)
       (progn$ (?j ?jugadas)
          (bind ?nuevoTablero (aplikatuJokaldia ?taula ?j ?*kolmak* ?t))
          (bind ?score (ebalFun ?nuevoTablero ?t))
          (if (eq ?*kolmak* z) then
            (if (> ?score ?mejorScore) then
             (bind ?mejorScore ?score)
             (bind ?mejorJugada ?j)
          )
         else
          (if (< ?score ?mejorScore) then
             (bind ?mejorScore ?score)
             (bind ?mejorJugada ?j)
          )
          )
       )
       (bind ?errenkada 1) 
       (bind ?ikopia ?mejorJugada)
       (while (> ?ikopia ?t) do
           (bind ?ikopia (- ?ikopia ?t))
           (bind ?errenkada (+ ?errenkada 1))
       )
       (bind ?zutabe ?ikopia)
       (printout t "Makinak hartutako erabakia: ("?errenkada","?zutabe") makinak ebaluatutako score-a: " ?mejorScore crlf)
       (bind ?taulaBerria (aplikatuJokaldia ?taula ?mejorJugada ?*kolmak* ?t))
      
       (retract ?e)
       (assert (egoera (kasilak ?taulaBerria) (tamaina ?t)))
       (retract ?tx)

       (bind ?*fitxakop* (+ ?*fitxakop* 1)) 
       (printout t "Fitxa kopurua: " ?*fitxakop* crlf)
       (bind ?bat (gameOver ?t 1)) 
   )
)

