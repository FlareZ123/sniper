import Std

/-! Independent integer certificate for the all-parity X-ray entropy witness.
No native_decide, external axioms, or untrusted numerical acceptance.
The analytic argument interpreting the Bernstein and integral bounds is in
all-parity-xray-agent99.md; this file proves the exact finite algebraic hypotheses. -/
namespace XRay99
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def A : Array Int := #[6933940,5901570,7757645,-1999072,15135786,-32604815,14598516]
def ad : Int := 10000000
def cd : Int := 2553977776069424459602252407562560000000000000000000000

def fac (n : Nat) : Nat := (List.range n).foldl (fun z k => z*(k+1)) 1
def binom (n k : Nat) : Nat := if k≤n then fac n / (fac k * fac (n-k)) else 0
def multinom (n i j : Nat) : Int :=
  if i+j≤n then Int.ofNat (fac n / (fac i * fac j * fac (n-i-j))) else 0

def inds (n : Nat) : List (Nat × Nat) :=
  (List.range (n+1)).flatMap (fun i => (List.range (n+1-i)).map (fun j => (i,j)))
def idx (n i j : Nat) : Nat := i*(n+1)+j

-- Only symmetric raw homogeneous coefficients and 20 dual numerators are data.
def symIdx (n i j : Nat) : Nat :=
  let a := min i j
  let b := max i j
  a*(n+2-a)+(b-a)
def h2Data : Array Int := #[
  48079523923600, 617875419369000, 3677172079072700, 13352206543320320, 32952145817291220, 58152395192322340, 74920085372846740, 70530257633592900, 47805043998841220, 22608992070521220, 7054815603956640, 1304641827772140, 109026290965800,
  7281590596667700, 39416450636097650, 128889372399641190, 282943669462366860, 437234552512571050, 483118222777375740, 379082832646126650, 205476150231273140, 72813820536765810, 15127235742067050, 1397435576777040,
  192168130811285725, 559004571650912160, 1074781365721344050, 1425026968251164965, 1313134249406126845, 824428743246335130, 334937751288132180, 79016333533754655, 8194398012303060,
  1424115667678747544, 2349452140429356912, 2598809059650270575, 1917397548096942348, 902997688540293114, 244385394067403708, 28780072518983025,
  3234230431264542396, 2865796035921430564, 1587156244815483426, 498285079407886224, 67356737602379468,
  1907295759194023717, 705014867002352413, 110650895010404940,
  130549599070435610]
def h3Data : Array Int := #[
  333380534114806984000, 6568338966070125816000, 61642007387027170870000, 365459209019024673971600, 1532882437400209471946500, 4828307425082295606007400, 11827578045673212409644460, 23009639108216880675749960, 35968346189921149672652140, 45397927902695719024071840, 46226854751216089605489640, 37745265996780956336829600, 24435419140836117735248460, 12327453349134349981025640, 4726804162553325216462540, 1327374004907373642802440, 257162495864342484314340, 30741559100759631243600, 1714282517841123906000,
  122779545943981658602000, 1088482560447519413356400, 6070598524162677870870800, 23841712991951880663111450, 69935402704502475886983730, 158497146293936017235233000, 283012273380708272707283340, 402159678300698247676332650, 456036467217754364381204330, 411239164614320495818180930, 292113668972232171009013590, 160839296366047760770198440, 66993732405388553327115900, 20344490341246434415069230, 4242529941133701229093350, 543171255430762859137740, 32258371218990906268800,
  9077468516705703835891500, 47404040041574258956860400, 173380199866665483080565055, 470533646969815728640988640, 978814887471183927751936280, 1588916306574040150483646510, 2028846920007991421421374265, 2037989050068065305310593190, 1599317148917859733773825345, 966543400827370855562440260, 439487941652872632543141480, 144983517053472322530570270, 32689575739836621052091955, 4503735570909999591951210, 286395485193589860711000,
  230539077554914741191743730, 780117819296133227610117060, 1943301340334508633754774450, 3675198615318761437931009047, 5361373195743027721025309201, 6065349324030185881773104874, 5303547219137105201957081421, 3542141721741513530697543862, 1768285650568183198618005267, 636883209630096098806228134, 155985633245337660462128793, 23231998261375513424835135, 1589472421419138993756450,
  2423063015257671646556878180, 5487572366123001619743802341, 9326877691817968297904413819, 12056334390062068255183464428, 11875339584755372618754312536, 8839873038194345371892591600, 4878261532766445416468770408, 1929346565078764402172161140, 515918215724669942240372874, 83459317789056458970176613, 6172086909127601758165260,
  11169087914276889612773886006, 16822260166653643255558396444, 18935466278597289210420205400, 15881576056617701542513151856, 9770695088420214903212255951, 4272619028694530986995473919, 1254703847091341484995946573, 221599318230937477703032620, 17799019289966585716801110,
  22064071505523314861324796780, 21150449914265548056361945542, 14663989497151998765717631664, 7150210662789943580600625183, 2321910858075270542641730133, 450366893705306123792174700, 39494731896598376959604700,
  16760982608680166969577257948, 9211264837003264237855990308, 3335758588194171286542001524, 715530881838504589219753695, 68918161715625916087720950,
  3759829572872685369621321876, 899447925284086544021772063, 95815502975066986794338160,
  106863039500547529584355620]
def bData : Array Int := #[
  -103628453071939803922390915215185662417165665689146,
  388528766534248603239407099989335147847623608341220,
  -151362098420971885945986428262784475744366125986154,
  -371866462216387575212030646307275613795455096794904,
  -125651801752897860527263050436731961941390238317055,
  287182694657203657691510640894356904144733466069168,
  437283568876201901025484722140562616995390921781783,
  160348714499904829822226576620748977916608851528688,
  -216917539855437742232773963058584510743171223291857,
  -487265281525224439374531297837176484703973071851418,
  -337017133928765333304144882665426715432704208993529,
  27234353452704477048325429970554790802443069341224,
  383246408126281537576429475440047022465550476401137,
  516348781860585362862102494663609855719317762988482,
  185523602636716800649821570259827133770330073677045,
  -349098668373040689775428301646989017376156207523152,
  -624217768744210544135943027324977462819201948770048,
  -135632134658081117167119229623424482971096856418178,
  881955483604546490501962947151936470024903472109502,
  -382196434393846420930261765878923643197619605750404]
def h2 (i j : Nat) : Int := h2Data[symIdx 12 i j]!
def h3 (i j : Nat) : Int := h3Data[symIdx 18 i j]!
def q (i j : Nat) : Int := cd*h3 i j / (ad^3*multinom 18 i j)
def c (i j : Nat) : Int :=
  if i=j then bData[i+j+1]! + 2*bData[i]!
  else 2*(bData[i+j+1]! + bData[i]! + bData[j]!)
def f (i j : Nat) : Int := q i j + c i j

-- Coefficients of a(l/G + (u-l)/G t), in the degree-six Bernstein basis.
-- Numerators share denominator 60*ad*G^6. 60 is lcm of binom(6,j).
def bernNum (G l u i : Nat) : Int :=
  ((List.range (i+1)).map fun j =>
    let powerNum := ((List.range 7).map fun m =>
      if j≤m then A[m]! * Int.ofNat (binom m j * l^(m-j) * (u-l)^j * G^(6-m)) else 0).sum
    powerNum * Int.ofNat (binom i j * (60 / binom 6 j))).sum

def bernDen (G : Nat) : Int := 60*ad*Int.ofNat (G^6)

def low (G l u : Nat) (v scale : Int) : Bool :=
  (List.range 7).all fun i => decide (v * bernDen G ≤ scale * bernNum G l u i)
def high (G l u : Nat) (v scale : Int) : Bool :=
  (List.range 7).all fun i => decide (scale * bernNum G l u i ≤ v * bernDen G)

-- Homogenized degree-six factors in s,t,k=1-s-t.
def hs (i j : Nat) : Int := multinom 6 i j * bernNum 1 0 1 i
def ht (i j : Nat) : Int := multinom 6 i j * bernNum 1 0 1 j
def hu (i j : Nat) : Int := multinom 6 i j * bernNum 1 0 1 (i+j)

def convolveAt (n m : Nat) (a b : Nat → Nat → Int) (i j : Nat) : Int :=
  ((inds n).map fun (r,s) =>
    if r≤i ∧ s≤j ∧ i-r+(j-s)≤m then a r s * b (i-r) (j-s) else 0).sum

-- Check both polynomial products and exact common-denominator division.
def checkH2 : Bool := (inds 12).all fun (i,j) => decide (3600*h2 i j = convolveAt 6 6 hs ht i j)
def checkQRow (i : Nat) : Bool := (List.range (19-i)).all fun j =>
  decide (60*h3 i j = convolveAt 12 6 h2 hu i j ∧ q i j * ad^3 * multinom 18 i j = cd * h3 i j)

theorem factorMultiply : checkH2 = true := by decide
theorem productRow0 : checkQRow 0 = true := by decide
theorem productRow1 : checkQRow 1 = true := by decide
theorem productRow2 : checkQRow 2 = true := by decide
theorem productRow3 : checkQRow 3 = true := by decide
theorem productRow4 : checkQRow 4 = true := by decide
theorem productRow5 : checkQRow 5 = true := by decide
theorem productRow6 : checkQRow 6 = true := by decide
theorem productRow7 : checkQRow 7 = true := by decide
theorem productRow8 : checkQRow 8 = true := by decide
theorem productRow9 : checkQRow 9 = true := by decide
theorem productRow10 : checkQRow 10 = true := by decide
theorem productRow11 : checkQRow 11 = true := by decide
theorem productRow12 : checkQRow 12 = true := by decide
theorem productRow13 : checkQRow 13 = true := by decide
theorem productRow14 : checkQRow 14 = true := by decide
theorem productRow15 : checkQRow 15 = true := by decide
theorem productRow16 : checkQRow 16 = true := by decide
theorem productRow17 : checkQRow 17 = true := by decide
theorem productRow18 : checkQRow 18 = true := by decide

theorem intervalGlobal : low 1 0 1 2 3 = true := by decide

def checkBounds : Bool := (inds 18).all fun (i,j) =>
  decide (cd < 3*q i j ∧ 800 * c i j < cd ∧ -cd < 800*c i j ∧ q i j = q j i ∧ c i j = c j i)

theorem coefficientBounds : checkBounds = true := by decide

def coeffMarginal (ell : Nat) : Int :=
  ((inds 18).map fun (i,j) =>
    f i j * ((if i+j+1=ell then 1 else 0)+(if i=ell then 2 else 0))).sum

theorem exactMarginals : (List.range 20).all (fun ell => decide (coeffMarginal ell = 38*cd)) = true := by decide

def sumCorrectionSquares : Int := ((inds 18).map fun (i,j) => (c i j)^2).sum

-- (9/4)*(sum c^2)/(190*cd^2) < 1/2000000.
theorem correctionL2 : 2000000*9*sumCorrectionSquares < 4*190*cd^2 := by decide

structure Tile where
  i : Nat
  j : Nat
  e : Int
  s : Int
  t : Int
  p : Int
  d : Int
  v : Int
  l : Int
  r : Int
  deriving Repr

def tiles : List Tile := [
  ⟨11,11,4,1013524,1013524,1437814,693394,713923,6932,2081014⟩,
  ⟨12,12,103,1052124,1052124,1493914,693394,713923,44224,1907526⟩,
  ⟨12,13,67,1052124,1091750,1516744,693394,736153,29298,1829519⟩,
  ⟨12,14,16,1052124,1132128,1535747,713922,760088,10139,1722606⟩,
  ⟨13,12,67,1091750,1052124,1516744,693394,736153,29298,1829519⟩,
  ⟨13,13,187,1091750,1091750,1535747,693394,713923,70259,1756271⟩,
  ⟨13,14,137,1091750,1132128,1550774,693394,736153,50599,1688528⟩,
  ⟨13,15,71,1091750,1172944,1561790,713922,760088,26645,1593836⟩,
  ⟨14,12,16,1132128,1052124,1535747,713922,760088,10139,1722606⟩,
  ⟨14,13,137,1132128,1091750,1550774,693394,736153,50599,1688528⟩,
  ⟨14,14,251,1132128,1132128,1561790,693394,713923,85763,1624757⟩,
  ⟨15,13,71,1172944,1091750,1561790,713922,760088,26645,1593836⟩]

def G : Nat := 30
def S : Int := 1000000

def d0 (t : Tile) : Nat := max (t.i-(t.j+1)) (t.j-(t.i+1))
def d1 (t : Tile) : Nat := max (t.i+1-t.j) (t.j+1-t.i)

def checkTile (t : Tile) : Bool :=
  decide (t.i+t.j+2≤G ∧ 0<t.e ∧ t.e≤300 ∧ 0<t.s ∧ 0<t.t ∧ 0<t.p ∧ 0<t.d ∧ 0<t.l ∧ 0<t.r) &&
  low G t.i (t.i+1) t.s S && low G t.j (t.j+1) t.t S &&
  low G (t.i+t.j) (t.i+t.j+2) t.p S &&
  low G (d0 t) (d1 t) t.d S && high G (d0 t) (d1 t) t.v S &&
  decide (t.l*t.p ≤ S*(t.p-2*t.v) ∧ t.r*(t.s*t.t*t.p*t.d) ≥ S^4*(t.p+t.d))

def tileGain (t : Tile) : Int := 10000*t.e*t.l - (t.e^2+25*t.e)*t.r

theorem allTilesChecked : tiles.all checkTile = true := by decide

theorem disjointTiles : ((tiles.map fun t => (t.i,t.j)).eraseDups.length = tiles.length) := by decide

theorem positiveTileGains : tiles.all (fun t => decide (0<tileGain t)) = true := by decide

def gainNumerator : Int := (tiles.map tileGain).sum
def gainDenominator : Int := 2*30^2*10^14

theorem exactGainNumerator : gainNumerator = 282394003616 := by decide

theorem gainBound : 2000000*gainNumerator > 3*gainDenominator := by decide

-- The rational difference between the two certified bounds exceeds 10^-6.
-- Express it after cross multiplication; no Rat reduction or numerical logs.
theorem strictGap :
  1000000*(4*190*cd^2*gainNumerator - 9*sumCorrectionSquares*gainDenominator) >
      4*190*cd^2*gainDenominator := by decide

#print axioms factorMultiply
#print axioms productRow0
#print axioms productRow1
#print axioms productRow2
#print axioms productRow3
#print axioms productRow4
#print axioms productRow5
#print axioms productRow6
#print axioms productRow7
#print axioms productRow8
#print axioms productRow9
#print axioms productRow10
#print axioms productRow11
#print axioms productRow12
#print axioms productRow13
#print axioms productRow14
#print axioms productRow15
#print axioms productRow16
#print axioms productRow17
#print axioms productRow18
#print axioms intervalGlobal
#print axioms coefficientBounds
#print axioms exactMarginals
#print axioms correctionL2
#print axioms allTilesChecked
#print axioms disjointTiles
#print axioms positiveTileGains
#print axioms exactGainNumerator
#print axioms gainBound
#print axioms strictGap
end XRay99
