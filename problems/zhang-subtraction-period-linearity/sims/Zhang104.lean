import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Zhang104

structure Front where
  l : Nat
  lb : Nat
  m : Nat
  rb : Nat
  r : Nat

/-- Base-8 packed words, first symbol in the lowest three bits. -/
def front : Nat → Front
  | 0 => ⟨1353051047123, 466820916160447919000796284929863246323907192726178464240458675801309010794599563439954180555800132465560746590175855646987862842168051554589167289893868487652563, 8913176200, 96025815440737453256119226836064613153207593919349719952732285585339245374422514024829780706605106588880555238946119996337473713141816550662272907129813648190411112198781855714708867635638480573862368946277673660670038787720, 71310104641⟩
  | 1 => ⟨69833697121, 1469290505980747053116791285196703905681257512849943815161086697412450013895746282935104681619414113929937137763243823073120719164072768452310539279915531280963649, 28053681220, 4083391562097389235685095185757605352467016342464954002001042243113606429800211035819846719461917345019107560527575539336390191203378497130850195150604928200684790180867749406781367965720072066775800915970643805627993852818500, 3032383304915⟩
  | 2 => ⟨1353051047123, 959892671244852809344825007714763294876525551772803787717768836653103945431764538524071681910609240527343194863441825844889504843056999266074162231489104156112083, 18327568915, 94037692765212393647155261460674755406816033638542331703087156432779677142251104421758206923626333395322131168588429047111101168098686649035308911648524238659239411768601320533078027629061002568280145943113950322951077790227, 69833697121⟩
  | 3 => ⟨2268833883805, 466820916160447919000796284929863246323907192726178464240458675801576006963987990761166948442980493002587638629243682550902059319084167796759813187516483985057633, 8913176200, 1786125333394730145838504086888124071378139615128180543440164410793212897867141984619724015465188231210509519219682005831820455654638187377542743329067445948789978152281750835221086721482468845754587112965938562797729676019336, 1326401487368⟩
  | 4 => ⟨570480837128, 1469290505980747053116791285196703905681257558241055289909642153114963147070060735598284672054591990933509704214431315223503989809239299209119157423468440305304072, 28053681220, 2448646382042050684394197688381999128069118354920609579700536641140487617176557867573502688110434467796565568508721335145631617885386919247699008262176516172668938762976965873780699116593581500933962067544640662947816299115588, 1818398822554⟩
  | _ => ⟨0,0,0,0,0⟩

structure Start where
  cut : Int
  pref : Nat
  tail : Nat

def startup : Nat → Start
  | 0 => ⟨0, 0, 3052017320456⟩
  | 1 => ⟨84, 2186059576355602700408001157550468508247185375539582334626776500829850538149, 1328504115427⟩
  | 2 => ⟨84, 919000487391075818345860289203413806515535664207172797428323463243182983745, 558491608730⟩
  | 3 => ⟨126, 185969381718121497386561393809276443227190420036524574861804462180101951800618335536090133191090658349983378476314, 1328504115427⟩
  | 4 => ⟨210, 1818890738900082994665480979856392101366405895576122017033039523382599672369292804192408341348327891808848397928518487022325428606488383801057886027751704521937047319965734943411446111080513, 1795432826522⟩
  | 5 => ⟨196, 16425882289141076858752556237552514114420765981783792423637448985996274805797871153621648537868781107527829549814218472448005871785386635480175494631636301444728387490306621996, 71310104641⟩
  | 6 => ⟨252, 114312021337263402959860795671859069059576429758784422316460529448780815719731995763166937743220232535788422914351197346504657242260642559156165805722376474693929635216998507479737369334466407139877130653298982652342629315487389, 1326401487368⟩
  | 7 => ⟨266, 768797921187717820536361652834772976374406376718216426570556727597422259384504069169616033243963015198237022360683426724158193729242246382560320050408326526232197267093666691000043185166747052091029799997577234838257586708398214872027708168, 2028315354778⟩
  | 8 => ⟨308, 42769204825859745816110394796581821103956468729773289917140026576624882600294083181684681896226663475716519647594374400790054627825324540152989820278160991688835546562103611488482898151351430478119096026230953484575073639201636464249996457251262223554854988430268774781435514946, 1326401487368⟩
  | 9 => ⟨378, 96481579917999804294984087460581602111929372715171053892870091803484254028972006172940925359212944934599249825759242014774537965508313327703008210145014696205201990772406015796053699746066963938376139410023584611903945504160110892789354974868165795772868604019783637323528040858300417405364615104265292022167367396530372320256083419493907208, 1818398822554⟩
  | 10 => ⟨378, 29632398021488783335509295563559740337565395529686012267187329748573983461443404150866280950476220807825482002394137163718168383687941944451980903948569881647504308349378531256754679481414354110075429370424746039419564981062553299309765346045329828384358023147645277351395365835901844033682027504767210591175406854419323966096916663424651329, 558485026028⟩
  | 11 => ⟨434, 1415616481586685169095071174130467453101143202549732661970961259687067453201747340764894664414986378328212800464517485811948661301223818038396368331119677258283387931776768447306063800051835266154418707588386375199342960392803046795587982591215418064301542734222313625785266431533699764158666191822789492539535383607538474906801813403462470884200319016317102305209614685878485067225951667411, 71310104641⟩
  | 12 => ⟨434, 26339271402622655625933341165212137695508466520237558805699774441760023085859525448125753284536929676797206223623386525694446546591244737650738311463703841895938099600229618748041059395348709823246380255711791192000960647119966683487252428879319129750151878243547209890008247237564609046855134203026642221365040084568784109505522114461610830729910740811440477512581274167997467950629507409565, 1326811480595⟩
  | 13 => ⟨490, 529645006251917294875518438484893145001653128767069449051804305092065736620933992350803584699710698581087459146095889868254848992861796790743169631118826498217578518164452587617002737116580776384922753082956392424994425451428943530289426507517305049974769401093687687402725946820650395984344068334696495689158046519141651313531428408965108580316596372788962954361836825554231589069706401296679621442081276729715691547012318929328618790109704, 71310104641⟩
  | 14 => ⟨546, 3685938459200423024041591333950311534901432637320922818660998551889902524413778459234695323048112166698899803400856008100083221666446994541294953880739117213313928907519460588257647915756941204088360937084132261377139008047171524763098168440962216027051818326884344027386566282951638225565357786758991288885267802644319335659034023142338713735966062301692981175175010170778348638466673526542331743147655498034450421079428593196790956980442097002865192638892851334381706538058255127300891322013, 1326401487368⟩
  | 15 => ⟨560, 24789534748043182881695421547652387187379530674568587703279519326132897702050577535868170870824365408104843105533545617792154797414786548320610261834703178766910357652187775071054885021143490975588418669331077362251168371906446760009505029771262039222095189793363264211951393770409884903897419294016093856509728253281817125456777574612756644349245850557917747025809410322627418738069846952094395673526282843555945500767316991084205082818820837680879725341444644769159953323716311355386067493930062981184264, 2028315354778⟩
  | 16 => ⟨616, 2553781300130679041739604322946814110739510824544585515377724517492053368857064673234947742836302446876576235345095940213657549268645249057765408834079301261297307107328273570431492664960761299625772961003120913283694336266868105386777297619800086963952777261116314492220280077387000923724555266092577960776256517371700546912381248843634920642380779745409166905789412200213276635541850994620205209940599461336133192835301199045859808941192498456141317809685397187135954487713063847819911829566258642110956945618228352903546048352070892065027218600962035778, 558485026028⟩
  | _ => ⟨0,0,0⟩
def digit (w i : Nat) : Nat := (w >>> (3*i)) % 8
def pv (w : Nat) (p x : Int) : Nat := digit w (x % p).toNat

def leftVal (j : Nat) (x : Int) : Nat :=
  if x < 250 then pv (front j).l 14 x
  else if x < 430 then digit (front j).lb (x-250).toNat
  else pv (front j).m 12 (x-430)

def rightVal (j : Nat) (x : Int) : Nat :=
  if x < 550 then pv (front j).m 12 (x-430)
  else if x < 800 then digit (front j).rb (x-550).toNat
  else pv (front j).r 14 (x-800)

def startVal (r : Nat) (x : Int) : Nat :=
  if x < (startup r).cut then digit (startup r).pref x.toNat
  else pv (startup r).tail 14 (x-(startup r).cut)

def mex6 (xs : List Nat) : Nat :=
  if !xs.contains 0 then 0 else if !xs.contains 1 then 1
  else if !xs.contains 2 then 2 else if !xs.contains 3 then 3
  else if !xs.contains 4 then 4 else if !xs.contains 5 then 5 else 6

def IsMex (xs : List Nat) (v : Nat) : Prop := (∀ w < v, w ∈ xs) ∧ v ∉ xs

theorem mex6_fidelity {xs : List Nat} {v : Nat} (hlen : xs.length ≤ 6)
    (hv : IsMex xs v) : v = mex6 xs := by
  have hbound : v ≤ 6 := by
    by_cases h : v ≤ 6
    · exact h
    have hsub : List.range 7 ⊆ xs := by
      intro x hx
      exact hv.1 x (by have := List.mem_range.mp hx; omega)
    have hnd : (List.range 7).Nodup := by decide
    have hh := hnd.length_le_of_subset hsub
    simp at hh
    omega
  have hvnot := hv.2
  unfold mex6
  have hc : ∀ w < v, xs.contains w = true := by
    intro w hw
    simpa using hv.1 w hw
  have hn : xs.contains v = false := by simpa using hvnot
  have hcases : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp_all

-- A finite interval certificate, checked by ordinary kernel reduction.
def checkRange (lo : Int) (n : Nat) (P : Int → Bool) : Bool :=
  (List.range n).all (fun i => P (lo + (i : Int)))

theorem checkRange_sound {lo x : Int} {n : Nat} {P : Int → Bool}
    (h : checkRange lo n P = true) (hlo : lo ≤ x) (hhi : x < lo + (n:Int)) : P x = true := by
  have hm : (x-lo).toNat < n := by omega
  have hmem : (x-lo).toNat ∈ List.range n := List.mem_range.mpr hm
  have hh := List.all_eq_true.mp h (x-lo).toNat hmem
  have he : lo + ((x-lo).toNat : Int) = x := by omega
  change P (lo + ((x-lo).toNat : Int)) = true at hh
  rw [he] at hh
  exact hh

def relAt (old new : Int → Nat) (x : Int) : Prop :=
  new x = mex6 [old x, new (x-1), new (x-3), new (x-6), new (x-8), new (x-9)]

def relBool (old new : Int → Nat) (x : Int) : Bool :=
  decide (new x = mex6 [old x, new (x-1), new (x-3), new (x-6), new (x-8), new (x-9)])

def prevJ (j : Nat) : Nat := if j = 0 then 4 else j-1
def lshift (j : Nat) : Int := if j = 0 then 95 else 0
def rshift (j : Nat) : Int := if j = 0 then 179 else 0

def lnew (j : Nat) (x : Int) : Nat := leftVal j (x-lshift j)
def rnew (j : Nat) (x : Int) : Nat := rightVal j (x-rshift j)

def frontCheck (j : Nat) : Bool :=
  checkRange (-14) 1028 (relBool (leftVal (prevJ j)) (lnew j)) &&
  checkRange (-14) 1028 (relBool (rightVal (prevJ j)) (rnew j))

theorem frontCheck0 : frontCheck 0 = true := by decide +kernel
theorem frontCheck1 : frontCheck 1 = true := by decide +kernel
theorem frontCheck2 : frontCheck 2 = true := by decide +kernel
theorem frontCheck3 : frontCheck 3 = true := by decide +kernel
theorem frontCheck4 : frontCheck 4 = true := by decide +kernel

theorem frontCheck_all (j : Nat) (hj : j < 5) : frontCheck j = true := by
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl
  · exact frontCheck0
  · exact frontCheck1
  · exact frontCheck2
  · exact frontCheck3
  · exact frontCheck4

theorem finiteLeft (j : Nat) (hj : j < 5) (x : Int) (hlo : -14 ≤ x) (hhi : x < 1014) :
    relAt (leftVal (prevJ j)) (lnew j) x := by
  have h := frontCheck_all j hj
  unfold frontCheck at h
  have hh := (Bool.and_eq_true_iff.mp h).1
  unfold relAt
  exact of_decide_eq_true (checkRange_sound hh hlo (by omega))

theorem finiteRight (j : Nat) (hj : j < 5) (x : Int) (hlo : -14 ≤ x) (hhi : x < 1014) :
    relAt (rightVal (prevJ j)) (rnew j) x := by
  have h := frontCheck_all j hj
  unfold frontCheck at h
  have hh := (Bool.and_eq_true_iff.mp h).2
  unfold relAt
  exact of_decide_eq_true (checkRange_sound hh hlo (by omega))

theorem leftLowEq (j : Nat) (x y : Int) (hx : x < 250) (hy : y < 250)
    (hm : x % 14 = y % 14) : leftVal j x = leftVal j y := by
  simp [leftVal, hx, hy, pv, hm]

theorem leftHighEq (j : Nat) (x y : Int) (hx : 430 ≤ x) (hy : 430 ≤ y)
    (hm : x % 12 = y % 12) : leftVal j x = leftVal j y := by
  have h : (x-430)%12 = (y-430)%12 := by omega
  simp [leftVal, show ¬x < 250 by omega, show ¬y < 250 by omega,
    show ¬x < 430 by omega, show ¬y < 430 by omega, pv, h]

theorem rightLowEq (j : Nat) (x y : Int) (hx : x < 550) (hy : y < 550)
    (hm : x % 12 = y % 12) : rightVal j x = rightVal j y := by
  have h : (x-430)%12 = (y-430)%12 := by omega
  simp [rightVal, hx, hy, pv, h]

theorem rightHighEq (j : Nat) (x y : Int) (hx : 800 ≤ x) (hy : 800 ≤ y)
    (hm : x % 14 = y % 14) : rightVal j x = rightVal j y := by
  have h : (x-800)%14 = (y-800)%14 := by omega
  simp [rightVal, show ¬x < 550 by omega, show ¬y < 550 by omega,
    show ¬x < 800 by omega, show ¬y < 800 by omega, pv, h]

theorem lshift_bounds (j : Nat) : 0 ≤ lshift j ∧ lshift j ≤ 95 := by
  unfold lshift; split <;> omega
theorem rshift_bounds (j : Nat) : 0 ≤ rshift j ∧ rshift j ≤ 179 := by
  unfold rshift; split <;> omega

theorem rel_transport {a b : Int → Nat} {x y : Int} (h : relAt a b y)
    (ha : a x = a y)
    (hb : ∀ d : Int, 0 ≤ d → d ≤ 9 → b (x-d) = b (y-d)) : relAt a b x := by
  unfold relAt at *
  have h0 := hb 0 (by omega) (by omega)
  simp only [Int.sub_zero] at h0
  rw [h0, ha, hb 1 (by omega) (by omega), hb 3 (by omega) (by omega),
    hb 6 (by omega) (by omega), hb 8 (by omega) (by omega), hb 9 (by omega) (by omega)]
  exact h

theorem frontLeftRel (j : Nat) (hj : j < 5) (x : Int) :
    relAt (leftVal (prevJ j)) (lnew j) x := by
  have hs := lshift_bounds j
  by_cases hlo : x < -14
  · let y := x % 14 - 14
    have hy : -14 ≤ y ∧ y < 0 := by dsimp [y]; omega
    have hm : x%14 = y%14 := by dsimp [y]; omega
    apply rel_transport (finiteLeft j hj y hy.1 (by omega))
    · exact leftLowEq _ _ _ (by omega) (by omega) hm
    · intro d hd hd9
      unfold lnew
      apply leftLowEq <;> omega
  by_cases hhi : 1014 ≤ x
  · let y := 1000 + (x-1000)%12
    have hy : 1000 ≤ y ∧ y < 1012 := by dsimp [y]; omega
    have hm : x%12 = y%12 := by dsimp [y]; omega
    apply rel_transport (finiteLeft j hj y (by omega) (by omega))
    · exact leftHighEq _ _ _ (by omega) (by omega) hm
    · intro d hd hd9
      unfold lnew
      apply leftHighEq <;> omega
  · exact finiteLeft j hj x (by omega) (by omega)

theorem frontRightRel (j : Nat) (hj : j < 5) (x : Int) :
    relAt (rightVal (prevJ j)) (rnew j) x := by
  have hs := rshift_bounds j
  by_cases hlo : x < -14
  · let y := x % 12 - 12
    have hy : -12 ≤ y ∧ y < 0 := by dsimp [y]; omega
    have hm : x%12 = y%12 := by dsimp [y]; omega
    apply rel_transport (finiteRight j hj y (by omega) (by omega))
    · exact rightLowEq _ _ _ (by omega) (by omega) hm
    · intro d hd hd9
      unfold rnew
      apply rightLowEq <;> omega
  by_cases hhi : 1014 ≤ x
  · let y := 1000 + (x-1000)%14
    have hy : 1000 ≤ y ∧ y < 1014 := by dsimp [y]; omega
    have hm : x%14 = y%14 := by dsimp [y]; omega
    apply rel_transport (finiteRight j hj y (by omega) (by omega))
    · exact rightHighEq _ _ _ (by omega) (by omega) hm
    · intro d hd hd9
      unfold rnew
      apply rightHighEq <;> omega
  · exact finiteRight j hj x (by omega) (by omega)

def lf (t j : Nat) (x : Int) : Nat := leftVal j (x-95*(t:Int))
def rf (t j : Nat) (x : Int) : Nat := rightVal j (x-179*(t:Int))
def cut (t : Nat) : Int := 450+95*(t:Int)
def glue (t j : Nat) (x : Int) : Nat := if x < cut t then lf t j x else rf t j x

theorem overlap (t j : Nat) (x : Int) (hlo : 430+95*(t:Int) ≤ x)
    (hhi : x < 550+179*(t:Int)) : lf t j x = rf t j x := by
  have h : (x-95*(t:Int)-430)%12 = (x-179*(t:Int)-430)%12 := by omega
  simp [lf, rf, leftVal, rightVal, show ¬x-95*(t:Int)<250 by omega,
    show ¬x-95*(t:Int)<430 by omega, show x-179*(t:Int)<550 by omega, pv, h]

theorem glue_left (t j : Nat) (x : Int) (h : x < 550+179*(t:Int)) : glue t j x = lf t j x := by
  unfold glue
  split
  · rfl
  · symm; exact overlap t j x (by unfold cut at *; omega) h

theorem glue_right (t j : Nat) (x : Int) (h : 430+95*(t:Int) ≤ x) : glue t j x = rf t j x := by
  unfold glue
  split
  · exact overlap t j x h (by unfold cut at *; omega)
  · rfl

theorem rel_transfer {a b a' b' : Int → Nat} {x y : Int} (h : relAt a b y)
    (ha : a' x = a y)
    (hb : ∀ d : Int, 0 ≤ d → d ≤ 9 → b' (x-d) = b (y-d)) : relAt a' b' x := by
  unfold relAt at *
  have h0 := hb 0 (by omega) (by omega)
  simp only [Int.sub_zero] at h0
  rw [h0, ha, hb 1 (by omega) (by omega), hb 3 (by omega) (by omega),
    hb 6 (by omega) (by omega), hb 8 (by omega) (by omega), hb 9 (by omega) (by omega)]
  exact h

theorem sameCycle (t j : Nat) (hj0 : 0 < j) (hj5 : j < 5) (x : Int) :
    relAt (glue t (j-1)) (glue t j) x := by
  have hn : j ≠ 0 := by omega
  by_cases hx : x < cut t
  · have h := frontLeftRel j hj5 (x-95*(t:Int))
    have hp : prevJ j = j-1 := by simp [prevJ, hn]
    have he : lnew j = leftVal j := by funext z; simp [lnew, lshift, hn]
    rw [hp, he] at h
    apply rel_transfer h
    · rw [glue_left _ _ _ (by unfold cut at hx; omega)]; rfl
    · intro d hd hd9
      rw [glue_left _ _ _ (by unfold cut at hx; omega)]
      unfold lf
      congr 1
      omega
  · have h := frontRightRel j hj5 (x-179*(t:Int))
    have hp : prevJ j = j-1 := by simp [prevJ, hn]
    have he : rnew j = rightVal j := by funext z; simp [rnew, rshift, hn]
    rw [hp, he] at h
    apply rel_transfer h
    · rw [glue_right _ _ _ (by unfold cut at hx; omega)]; rfl
    · intro d hd hd9
      rw [glue_right _ _ _ (by unfold cut at hx; omega)]
      unfold rf
      congr 1
      omega

theorem nextCycle (t : Nat) (x : Int) : relAt (glue t 4) (glue (t+1) 0) x := by
  by_cases hx : x < cut (t+1)
  · have h := frontLeftRel 0 (by decide) (x-95*(t:Int))
    change relAt (leftVal 4) (fun y => leftVal 0 (y-95)) (x-95*(t:Int)) at h
    apply rel_transfer h
    · rw [glue_left _ _ _ (by unfold cut at hx; omega)]; rfl
    · intro d hd hd9
      rw [glue_left _ _ _ (by unfold cut at hx; omega)]
      unfold lf
      dsimp
      congr 1
      omega
  · have h := frontRightRel 0 (by decide) (x-179*(t:Int))
    change relAt (rightVal 4) (fun y => rightVal 0 (y-179)) (x-179*(t:Int)) at h
    apply rel_transfer h
    · rw [glue_right _ _ _ (by unfold cut at hx; omega)]; rfl
    · intro d hd hd9
      rw [glue_right _ _ _ (by unfold cut at hx; omega)]
      unfold rf
      dsimp
      congr 1
      omega

def earlyRow (r : Nat) (x : Int) : Nat := if r < 17 then startVal r x else glue 0 0 x

theorem startup_cut_bound (r : Nat) (hr : r < 17) : (startup r).cut ≤ 616 := by
  have h : ∀ i : Fin 17, (startup i.val).cut ≤ 616 := by decide
  exact h ⟨r, hr⟩

theorem earlyTail (r : Nat) (x y : Int) (hx : 800 ≤ x) (hy : 800 ≤ y)
    (hm : x%14 = y%14) : earlyRow r x = earlyRow r y := by
  unfold earlyRow
  split
  · rename_i h
    have hb := startup_cut_bound r h
    have he : (x-(startup r).cut)%14 = (y-(startup r).cut)%14 := by omega
    simp [startVal, show ¬x < (startup r).cut by omega,
      show ¬y < (startup r).cut by omega, pv, he]
  · rw [glue_right _ _ _ (by omega), glue_right _ _ _ (by omega)]
    unfold rf
    apply rightHighEq <;> omega

def initOpts (cur : Int → Nat) (x : Int) : List Nat :=
  ([1,3,6,8,9] : List Int).filterMap (fun s => if s ≤ x then some (cur (x-s)) else none)

def localOpt (c : Int) (old cur : Int → Nat) (x s : Int) : Nat :=
  if x < s then old (c+x-s) else cur (x-s)

def rowOpts (c : Int) (old cur : Int → Nat) (x : Int) : List Nat :=
  [old x, localOpt c old cur x 1, localOpt c old cur x 3,
    localOpt c old cur x 6, localOpt c old cur x 8, localOpt c old cur x 9]

def earlyAt (r : Nat) (c x : Int) : Prop :=
  earlyRow r x = mex6 (if r=0 then initOpts (earlyRow r) x
    else rowOpts c (earlyRow (r-1)) (earlyRow r) x)

def earlyBool (r : Nat) (x : Int) : Bool :=
  decide (earlyRow r x = mex6 (if r=0 then initOpts (earlyRow r) x
    else rowOpts 1404 (earlyRow (r-1)) (earlyRow r) x))

def earlyCheck (r : Nat) : Bool := checkRange 0 1014 (earlyBool r)
theorem earlyCheck0 : earlyCheck 0 = true := by decide +kernel
theorem earlyCheck1 : earlyCheck 1 = true := by decide +kernel
theorem earlyCheck2 : earlyCheck 2 = true := by decide +kernel
theorem earlyCheck3 : earlyCheck 3 = true := by decide +kernel
theorem earlyCheck4 : earlyCheck 4 = true := by decide +kernel
theorem earlyCheck5 : earlyCheck 5 = true := by decide +kernel
theorem earlyCheck6 : earlyCheck 6 = true := by decide +kernel
theorem earlyCheck7 : earlyCheck 7 = true := by decide +kernel
theorem earlyCheck8 : earlyCheck 8 = true := by decide +kernel
theorem earlyCheck9 : earlyCheck 9 = true := by decide +kernel
theorem earlyCheck10 : earlyCheck 10 = true := by decide +kernel
theorem earlyCheck11 : earlyCheck 11 = true := by decide +kernel
theorem earlyCheck12 : earlyCheck 12 = true := by decide +kernel
theorem earlyCheck13 : earlyCheck 13 = true := by decide +kernel
theorem earlyCheck14 : earlyCheck 14 = true := by decide +kernel
theorem earlyCheck15 : earlyCheck 15 = true := by decide +kernel
theorem earlyCheck16 : earlyCheck 16 = true := by decide +kernel
theorem earlyCheck17 : earlyCheck 17 = true := by decide +kernel

theorem earlyCheck_all (r : Nat) (hr : r ≤ 17) : earlyCheck r = true := by
  have h : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 ∨ r=9 ∨ r=10 ∨ r=11 ∨ r=12 ∨ r=13 ∨ r=14 ∨ r=15 ∨ r=16 ∨ r=17 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact earlyCheck0
  · exact earlyCheck1
  · exact earlyCheck2
  · exact earlyCheck3
  · exact earlyCheck4
  · exact earlyCheck5
  · exact earlyCheck6
  · exact earlyCheck7
  · exact earlyCheck8
  · exact earlyCheck9
  · exact earlyCheck10
  · exact earlyCheck11
  · exact earlyCheck12
  · exact earlyCheck13
  · exact earlyCheck14
  · exact earlyCheck15
  · exact earlyCheck16
  · exact earlyCheck17

theorem earlyFinite (r : Nat) (hr : r ≤ 17) (x : Int) (hx0 : 0 ≤ x) (hx1 : x < 1014) :
    earlyAt r 1404 x := by
  have h := earlyCheck_all r hr
  unfold earlyCheck at h
  unfold earlyAt
  exact of_decide_eq_true (checkRange_sound h hx0 (by omega))

theorem initOptsFull (f : Int → Nat) (x : Int) (hx : 9 ≤ x) :
    initOpts f x = [f (x-1), f (x-3), f (x-6), f (x-8), f (x-9)] := by
  simp [initOpts, show (1:Int) ≤ x by omega, show (3:Int) ≤ x by omega,
    show (6:Int) ≤ x by omega, show (8:Int) ≤ x by omega, show (9:Int) ≤ x by omega]

theorem rowOptsFull (c : Int) (old cur : Int → Nat) (x : Int) (hx : 9 ≤ x) :
    rowOpts c old cur x = [old x, cur (x-1), cur (x-3), cur (x-6), cur (x-8), cur (x-9)] := by
  simp [rowOpts, localOpt, show ¬x < 1 by omega, show ¬x < 3 by omega,
    show ¬x < 6 by omega, show ¬x < 8 by omega, show ¬x < 9 by omega]

theorem earlyRef (r : Nat) (hr : r ≤ 17) (x : Int) (hx : 0 ≤ x) : earlyAt r 1404 x := by
  by_cases h : x < 1014
  · exact earlyFinite r hr x hx h
  let y := 1000+(x-1000)%14
  have hy : 1000 ≤ y ∧ y < 1014 := by dsimp [y]; omega
  have hm : x%14 = y%14 := by dsimp [y]; omega
  have hrel := earlyFinite r hr y (by omega) hy.2
  have he (d : Int) (hd : 0 ≤ d) (hd9 : d ≤ 9) :
      earlyRow r (x-d) = earlyRow r (y-d) := earlyTail r _ _ (by omega) (by omega) (by omega)
  have he0 := earlyTail r x y (by omega) (by omega) hm
  unfold earlyAt at *
  by_cases h0 : r=0
  · subst r
    simp only [ite_true] at hrel ⊢
    rw [initOptsFull _ _ (by omega), he0, he 1 (by omega) (by omega), he 3 (by omega) (by omega),
      he 6 (by omega) (by omega), he 8 (by omega) (by omega), he 9 (by omega) (by omega)]
    rw [initOptsFull _ _ (by omega)] at hrel
    exact hrel
  · simp only [ite_eq_right h0] at hrel ⊢
    rw [rowOptsFull _ _ _ _ (by omega), he0, earlyTail (r-1) x y (by omega) (by omega) hm,
      he 1 (by omega) (by omega), he 3 (by omega) (by omega), he 6 (by omega) (by omega),
      he 8 (by omega) (by omega), he 9 (by omega) (by omega)]
    rw [rowOptsFull _ _ _ _ (by omega)] at hrel
    exact hrel

theorem earlyAny (r : Nat) (hr : r ≤ 17) (c x : Int) (hc : 1000 ≤ c)
    (hm : c%14 = 4) (hx : 0 ≤ x) : earlyAt r c x := by
  have h := earlyRef r hr x hx
  unfold earlyAt at *
  by_cases h0 : r=0
  · simp only [h0, ite_true] at h ⊢
    exact h
  · simp only [ite_eq_right h0] at h ⊢
    have he (s : Int) (hs : 1 ≤ s) (hs9 : s ≤ 9) :
        localOpt c (earlyRow (r-1)) (earlyRow r) x s =
        localOpt 1404 (earlyRow (r-1)) (earlyRow r) x s := by
      unfold localOpt
      split
      · apply earlyTail <;> omega
      · rfl
    unfold rowOpts at h ⊢
    rw [he 1 (by omega) (by omega), he 3 (by omega) (by omega), he 6 (by omega) (by omega),
      he 8 (by omega) (by omega), he 9 (by omega) (by omega)]
    exact h

def wrapOff (j : Nat) : Int := if j = 0 then 1 else 4
def wrapBool (j : Nat) (x : Int) : Bool :=
  decide (pv (front j).l 14 x = pv (front (prevJ j)).r 14 (x+wrapOff j-800))
def wrapCheck (j : Nat) : Bool := checkRange 0 14 (wrapBool j)
theorem wrapCheck_all (j : Nat) (hj : j < 5) : wrapCheck j = true := by
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl <;> decide +kernel

theorem wrapBase (j : Nat) (hj : j < 5) (x : Int) :
    pv (front j).l 14 x = pv (front (prevJ j)).r 14 (x+wrapOff j-800) := by
  have h := wrapCheck_all j hj
  unfold wrapCheck at h
  have hh := of_decide_eq_true (checkRange_sound h (x := x%14) (by omega) (by omega))
  change pv (front j).l 14 (x%14) = pv (front (prevJ j)).r 14 (x%14+wrapOff j-800) at hh
  have hm : (x%14+wrapOff j-800)%14 = (x+wrapOff j-800)%14 := by omega
  simpa only [pv, Int.emod_emod, hm] using hh

theorem sameWrap (c : Int) (t j : Nat) (hj0 : 0 < j) (hj5 : j < 5)
    (hc : 800+179*(t:Int)+9 ≤ c) (hm : c%14=4) (z : Int) (hz : -9 ≤ z) (hz0 : z < 0) :
    glue t j z = glue t (j-1) (c+z) := by
  rw [glue_left _ _ _ (by omega), glue_right _ _ _ (by omega)]
  unfold lf rf leftVal rightVal
  simp only [show z-95*(t:Int)<250 by omega, ite_true,
    show ¬c+z-179*(t:Int)<550 by omega, show ¬c+z-179*(t:Int)<800 by omega, ite_false]
  have h := wrapBase j hj5 (z-95*(t:Int))
  have hn : j ≠ 0 := by omega
  simp only [prevJ, wrapOff, hn, ite_false] at h
  have he : (z-95*(t:Int)+4-800)%14 = (c+z-179*(t:Int)-800)%14 := by omega
  unfold pv at h ⊢
  rw [he] at h
  exact h

theorem nextWrap (c : Int) (t : Nat)
    (hc : 800+179*(t:Int)+9 ≤ c) (hm : c%14=4) (z : Int) (hz : -9 ≤ z) (hz0 : z < 0) :
    glue (t+1) 0 z = glue t 4 (c+z) := by
  rw [glue_left _ _ _ (by omega), glue_right _ _ _ (by omega)]
  unfold lf rf leftVal rightVal
  simp only [show z-95*((t+1:Nat):Int)<250 by omega, ite_true,
    show ¬c+z-179*(t:Int)<550 by omega, show ¬c+z-179*(t:Int)<800 by omega, ite_false]
  have h := wrapBase 0 (by decide) (z-95*((t+1:Nat):Int))
  change pv (front 0).l 14 (z-95*((t+1:Nat):Int)) =
    pv (front 4).r 14 (z-95*((t+1:Nat):Int)+1-800) at h
  have he : (z-95*((t+1:Nat):Int)+1-800)%14 = (c+z-179*(t:Int)-800)%14 := by omega
  unfold pv at h ⊢
  rw [he] at h
  exact h

theorem wrappedRel (c x : Int) (old cur : Int → Nat) (hx : 0 ≤ x)
    (hrel : relAt old cur x) (hwrap : ∀ z : Int, -9 ≤ z → z < 0 → cur z = old (c+z)) :
    cur x = mex6 (rowOpts c old cur x) := by
  have he (s : Int) (hs : 1 ≤ s) (hs9 : s ≤ 9) : localOpt c old cur x s = cur (x-s) := by
    unfold localOpt
    split
    · rename_i h; symm; have hh := hwrap (x-s) (by omega) (by omega)
      rw [show c+(x-s)=c+x-s by omega] at hh
      exact hh
    · rfl
  unfold rowOpts
  rw [he 1 (by omega) (by omega), he 3 (by omega) (by omega), he 6 (by omega) (by omega),
    he 8 (by omega) (by omega), he 9 (by omega) (by omega)]
  exact hrel

def row (r : Nat) (x : Int) : Nat :=
  if r < 17 then startVal r x else glue ((r-17)/5) ((r-17)%5) x

theorem row_early (r : Nat) (hr : r ≤ 17) : row r = earlyRow r := by
  funext x
  by_cases h : r < 17
  · simp [row, earlyRow, h]
  · have he : r=17 := by omega
    subst r
    rfl

theorem row_eq_glue (t j : Nat) (hj : j < 5) : row (17+5*t+j) = glue t j := by
  funext x
  unfold row
  simp only [show ¬17+5*t+j<17 by omega, ite_false]
  rw [show (17+5*t+j-17)/5=t by omega, show (17+5*t+j-17)%5=j by omega]

theorem rowAt (c : Int) (T r : Nat) (hc : 1000 ≤ c) (hm : c%14=4)
    (htail : 800+179*(T:Int)+9 ≤ c) (hr : r ≤ 17+5*T+4) (x : Int) (hx : 0 ≤ x) :
    row r x = mex6 (if r=0 then initOpts (row r) x else rowOpts c (row (r-1)) (row r) x) := by
  by_cases he : r≤17
  · rw [row_early _ he, row_early _ (by omega)]
    exact earlyAny r he c x hc hm hx
  let t := (r-17)/5
  let j := (r-17)%5
  have hre : r=17+5*t+j := by dsimp [t,j]; omega
  have hj : j<5 := by dsimp [j]; omega
  have ht : t≤T := by omega
  simp only [show r≠0 by omega, ite_false]
  by_cases hj0 : j=0
  · let q := t-1
    have hq : t=q+1 := by dsimp [q]; omega
    have h1 : r=17+5*(q+1)+0 := by omega
    have h2 : r-1=17+5*q+4 := by omega
    rw [h1, row_eq_glue _ _ (by decide)]
    rw [show 17+5*(q+1)+0-1=17+5*q+4 by omega, row_eq_glue _ _ (by decide)]
    exact wrappedRel c x _ _ hx (nextCycle q x) (nextWrap c q (by omega) hm)
  · have h2 : r-1=17+5*t+(j-1) := by omega
    have hcur : row r = glue t j := by rw [hre, row_eq_glue _ _ hj]
    have hold : row (r-1) = glue t (j-1) := by rw [h2, row_eq_glue _ _ (by omega)]
    rw [hcur, hold]
    exact wrappedRel c x _ _ hx (sameCycle t j (by omega) hj x) (sameWrap c t j (by omega) hj (by omega) hm)

/-- The legal subtraction moves of the actual game, including the variable move. -/
def moves (c : Nat) : List Nat := [c,1,3,6,8,9]
def sgOpts (c : Nat) (g : Nat → Nat) (n : Nat) : List Nat :=
  (moves c).filterMap (fun s => if s≤n then some (g (n-s)) else none)
def SG (c : Nat) (g : Nat → Nat) : Prop := ∀ n, IsMex (sgOpts c g n) (g n)

theorem sgRec {c : Nat} {g : Nat → Nat} (hg : SG c g) (n : Nat) : g n = mex6 (sgOpts c g n) := by
  apply mex6_fidelity _ (hg n)
  exact Nat.le_trans (List.length_filterMap_le _ _) (by simp [moves])

theorem initTransfer (c : Nat) (g : Nat → Nat) (x : Nat) (hx : x<c)
    (hi : ∀ y<x, g y = row 0 (y:Int)) : sgOpts c g x = initOpts (row 0) (x:Int) := by
  unfold sgOpts moves initOpts
  simp only [List.filterMap_cons, List.filterMap_nil, show ¬c≤x by omega, ite_false]
  have he (s : Nat) (hs : 0<s) :
      (if s≤x then some (g (x-s)) else none) =
      (if (s:Int)≤(x:Int) then some (row 0 ((x:Int)-(s:Int))) else none) := by
    by_cases h : s≤x
    · simp [h, show (s:Int)≤(x:Int) by omega, hi (x-s) (by omega), show ((x-s:Nat):Int)=(x:Int)-(s:Int) by omega]
    · simp [h, show ¬(s:Int)≤(x:Int) by omega]
  rw [he 1 (by decide),he 3 (by decide),he 6 (by decide),he 8 (by decide),he 9 (by decide)]
  rfl

theorem rowTransfer (c r x : Nat) (g : Nat → Nat) (hc : 1000≤c) (hx : x<c)
    (ho : ∀ y<c, g (r*c+y) = row r (y:Int))
    (hi : ∀ y<x, g ((r+1)*c+y) = row (r+1) (y:Int)) :
    sgOpts c g ((r+1)*c+x) = rowOpts (c:Int) (row r) (row (r+1)) (x:Int) := by
  have hn : (r+1)*c+x = r*c+c+x := by rw [Nat.succ_mul]
  have hc' : c≤(r+1)*c+x := by omega
  have hlong : g ((r+1)*c+x-c) = row r (x:Int) := by rw [show (r+1)*c+x-c=r*c+x by omega]; exact ho x hx
  have he (s : Nat) (hs : 0<s) (hs9 : s≤9) :
      g ((r+1)*c+x-s) = localOpt (c:Int) (row r) (row (r+1)) (x:Int) (s:Int) := by
    unfold localOpt
    by_cases h : x<s
    · simp only [show (x:Int)<(s:Int) by omega, ite_true]
      rw [show (r+1)*c+x-s = r*c+(c+x-s) by omega, ho (c+x-s) (by omega)]
      congr 1; omega
    · simp only [show ¬(x:Int)<(s:Int) by omega, ite_false]
      rw [show (r+1)*c+x-s = (r+1)*c+(x-s) by omega, hi (x-s) (by omega)]
      congr 1; omega
  unfold sgOpts moves rowOpts
  simp only [List.filterMap_cons,List.filterMap_nil, hc', show 1≤(r+1)*c+x by omega,
    show 3≤(r+1)*c+x by omega, show 6≤(r+1)*c+x by omega, show 8≤(r+1)*c+x by omega,
    show 9≤(r+1)*c+x by omega, ite_true, hlong, he 1 (by decide) (by decide), he 3 (by decide) (by decide),
    he 6 (by decide) (by decide),he 8 (by decide) (by decide),he 9 (by decide) (by decide)]
  rfl

theorem rowCorrect (c T : Nat) (hc : 1000≤c) (hm : (c:Int)%14=4)
    (htail : 800+179*T+9≤c) (g : Nat → Nat) (hg : SG c g) :
    ∀ r≤17+5*T+4, ∀ x<c, g (r*c+x) = row r (x:Int) := by
  intro r
  induction r with
  | zero =>
    intro hr x
    induction x using Nat.strongRecOn with
    | ind x ih =>
      intro hx
      have he := initTransfer c g x hx (fun y hy => by simpa using ih y hy (by omega))
      have h := rowAt (c:Int) T 0 (by omega) hm (by omega) (by omega) (x:Int) (by omega)
      simp only [ite_true] at h
      simp only [Nat.zero_mul, Nat.zero_add]
      rw [sgRec hg x, he, ←h]
  | succ r ih =>
    intro hr x
    induction x using Nat.strongRecOn with
    | ind x ix =>
      intro hx
      have he := rowTransfer c r x g hc hx (ih (by omega)) (fun y hy => ix y hy (by omega))
      have h := rowAt (c:Int) T (r+1) (by omega) hm (by omega) hr (x:Int) (by omega)
      simp only [Nat.add_one_ne_zero, ite_false, Nat.add_sub_cancel] at h
      rw [sgRec hg, he, ←h]

theorem rowTail (K r : Nat) (hr : r≤K) (x : Int) (hx : (1000+200*(K:Int))≤x) :
    row r x = row r (x+14) := by
  by_cases h : r≤17
  · rw [row_early _ h]
    exact earlyTail r x (x+14) (by omega) (by omega) (by omega)
  let t := (r-17)/5
  let j := (r-17)%5
  have hre : r=17+5*t+j := by dsimp [t,j]; omega
  have hj : j<5 := by dsimp [j]; omega
  have ht : t≤K := by omega
  rw [hre, row_eq_glue _ _ hj, glue_right _ _ _ (by omega), glue_right _ _ _ (by omega)]
  unfold rf
  apply rightHighEq <;> omega

theorem midValues (t : Nat) (d : Int) (hd : 0≤d) (hdhi : d+14 < 120+84*(t:Int))
    (hm : d%12=0) :
    row (17+5*t) (430+95*(t:Int)+d) = 0 ∧
    row (17+5*t) (430+95*(t:Int)+d+14) = 2 := by
  rw [show 17+5*t=17+5*t+0 by omega, row_eq_glue _ _ (by decide),
    glue_left _ _ _ (by omega),glue_left _ _ _ (by omega)]
  unfold lf leftVal
  simp only [show ¬430+95*(t:Int)+d-95*(t:Int)<250 by omega, ite_false,
    show ¬430+95*(t:Int)+d-95*(t:Int)<430 by omega,
    show ¬430+95*(t:Int)+d+14-95*(t:Int)<250 by omega,
    show ¬430+95*(t:Int)+d+14-95*(t:Int)<430 by omega]
  unfold pv
  rw [show (430+95*(t:Int)+d-95*(t:Int)-430)%12=0 by omega,
    show (430+95*(t:Int)+d+14-95*(t:Int)-430)%12=2 by omega]
  decide +kernel

def PeriodicFrom (f : Nat → Nat) (l p : Nat) : Prop := ∀ n≥l, f (n+p)=f n

theorem periodMul {f : Nat→Nat} {l p : Nat} (h : PeriodicFrom f l p) (u : Nat) (hu : l≤u) (q : Nat) :
    f (u+q*p)=f u := by
  induction q with
  | zero => simp
  | succ q ih => rw [Nat.succ_mul, ←Nat.add_assoc, h _ (by omega), ih]

theorem modDist (c B D u : Nat) (hc : 0<c) (hD : D<c) (h1 : B+14<D)
    (h2 : D+B+14<c) (hu : u%c<B ∨ c-14≤u%c)
    (hv : (u+D)%c<B ∨ c-14≤(u+D)%c) : False := by
  let x := u%c
  let y := (u+D)%c
  have hx : x<c := Nat.mod_lt _ hc
  have hy : y<c := Nat.mod_lt _ hc
  have he : y = (x+D)%c := by
    dsimp [x,y]
    rw [Nat.add_mod u D c, Nat.mod_eq_of_lt hD]
  change x<B ∨ c-14≤x at hu
  change y<B ∨ c-14≤y at hv
  by_cases h : x+D<c
  · rw [Nat.mod_eq_of_lt h] at he
    rcases hu with hu|hu <;> rcases hv with hv|hv <;> omega
  · have hh : x+D-c<c := by omega
    rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt hh] at he
    rcases hu with hu|hu <;> rcases hv with hv|hv <;> omega

theorem mismatchResidue {c T K : Nat} (hc : 1000≤c) (hm : (c:Int)%14=4)
    (htail : 800+179*T+9≤c) (hK : K≤17+5*T+4)
    (g pi : Nat→Nat) (hg : SG c g) (m : Nat) (hsmall : m<(K+1)*c)
    (hbad : pi (g m) ≠ pi (g (m+14))) :
    m%c<1000+200*K ∨ c-14≤m%c := by
  let r := m/c
  let x := m%c
  have hcx : 0<c := by omega
  have hx : x<c := Nat.mod_lt _ hcx
  have hr : r≤K := by
    have hh := (Nat.div_lt_iff_lt_mul hcx).mpr hsmall
    dsimp [r]; omega
  have he : r*c+x=m := by
    dsimp [r,x]
    rw [Nat.mul_comm, Nat.add_comm]
    exact Nat.mod_add_div _ _
  change x<1000+200*K ∨ c-14≤x
  by_cases hb : x<1000+200*K
  · exact Or.inl hb
  by_cases he14 : c-14≤x
  · exact Or.inr he14
  exfalso
  have hx14 : x+14<c := by omega
  have h0 := rowCorrect c T hc hm htail g hg r (by omega) x hx
  have h14 := rowCorrect c T hc hm htail g hg r (by omega) (x+14) hx14
  have hrow := rowTail K r hr (x:Int) (by omega)
  rw [he] at h0
  rw [←Nat.add_assoc, he] at h14
  have hcast : ((x+14:Nat):Int) = (x:Int)+14 := by omega
  rw [hcast] at h14
  exact hbad (congrArg pi (h0.trans (hrow.trans h14.symm)))

/-- An explicit infinite family: even the outcome projection is not O(c)-periodic
    with O(c) preperiod. `pi` can be identity or the zero/nonzero indicator. -/
def parameter (K : Nat) : Nat := 1400*(1000+200*K)+1404

theorem parameter_bound (K : Nat) : K < parameter K := by unfold parameter; omega

theorem Zhang_counterexample (K : Nat) (g pi : Nat→Nat) (hg : SG (parameter K) g)
    (hpi : pi 0 ≠ pi 2) (l p : Nat) (hp : 0<p)
    (hper : PeriodicFrom (fun n => pi (g n)) l p) : K*parameter K < l+p := by
  let T := 1000+200*K
  let B := T
  let D := 12*(T+1)
  let c := parameter K
  let r := 17+5*T
  let x := 430+95*T
  let n := r*c+x
  have hc : 1000≤c := by dsimp [c,parameter]; omega
  have hm : (c:Int)%14=4 := by dsimp [c,parameter]; omega
  have htail : 800+179*T+9≤c := by dsimp [c,parameter,T]; omega
  have hD : D<c := by dsimp [D,T,c,parameter]; omega
  have hd1 : B+14<D := by dsimp [B,D,T]; omega
  have hd2 : D+B+14<c := by dsimp [D,B,T,c,parameter]; omega
  have hx : x+D+14<c := by dsimp [x,D,T,c,parameter]; omega
  have hr : r≤17+5*T+4 := by dsimp [r]; omega
  have hrK : K≤r := by dsimp [r,T]; omega
  change SG c g at hg
  change K*c<l+p
  by_cases h : K*c<l+p
  · exact h
  exfalso
  have hnl : l≤n := by
    have hh := Nat.mul_le_mul_right c hrK
    dsimp [n]; omega
  have hmid (d : Nat) (hd : d=0 ∨ d=D) :
      pi (g (n+d)) ≠ pi (g (n+d+14)) := by
    have hd' : d≤D := by rcases hd with hd|hd <;> omega
    have hd12 : (d:Int)%12=0 := by rcases hd with rfl|rfl <;> dsimp [D] <;> omega
    have hdhi : (d:Int)+14<120+84*(T:Int) := by dsimp [D,T] at *; omega
    have hvals := midValues T (d:Int) (by omega) hdhi hd12
    have h0 := rowCorrect c T hc hm htail g hg r hr (x+d) (by omega)
    have h14 := rowCorrect c T hc hm htail g hg r hr (x+d+14) (by omega)
    have he0 : ((x+d:Nat):Int)=430+95*(T:Int)+(d:Int) := by dsimp [x]
    have he14 : ((x+d+14:Nat):Int)=430+95*(T:Int)+(d:Int)+14 := by dsimp [x]
    rw [he0, hvals.1] at h0
    rw [he14, hvals.2] at h14
    rw [show r*c+(x+d)=n+d by dsimp [n]; omega] at h0
    rw [show r*c+(x+d+14)=n+d+14 by dsimp [n]; omega] at h14
    rw [h0,h14]
    exact hpi
  let u := l+(n-l)%p
  let q := (n-l)/p
  have hu : l≤u := by dsimp [u]; omega
  have hul : u<l+p := by have hh := Nat.mod_lt (n-l) hp; dsimp [u]; omega
  have huq : n=u+q*p := by
    have hh := Nat.mod_add_div (n-l) p
    rw [Nat.mul_comm p] at hh
    dsimp [u,q]; omega
  have htrans (a : Nat) : pi (g (n+a)) = pi (g (u+a)) := by
    have hh := periodMul hper (u+a) (by omega) q
    have he : n+a = (u+a)+q*p := by omega
    rw [he]
    exact hh
  have hbad0 := hmid 0 (Or.inl rfl)
  have hbadD := hmid D (Or.inr rfl)
  rw [htrans 0,show n+0+14=n+14 by omega,htrans 14] at hbad0
  rw [htrans D,show n+D+14=n+(D+14) by omega,htrans (D+14)] at hbadD
  simp only [Nat.add_zero] at hbad0
  have huSmall : u<(K+1)*c := by rw [Nat.succ_mul]; omega
  have hvSmall : u+D<(K+1)*c := by rw [Nat.succ_mul]; omega
  have huBad := mismatchResidue hc hm htail (show K≤17+5*T+4 by omega) g pi hg u huSmall hbad0
  have hvBad := mismatchResidue hc hm htail (show K≤17+5*T+4 by omega) g pi hg (u+D) hvSmall (by simpa only [Nat.add_assoc] using hbadD)
  exact modDist c B D u (by omega) hD hd1 hd2 huBad hvBad

/-- The actual nim sequence, without any assumptions about how it was computed. -/
theorem nim_disproof (K : Nat) (g : Nat→Nat) (hg : SG (parameter K) g) (l p : Nat) (hp : 0<p)
    (hper : PeriodicFrom g l p) : K*parameter K<l+p :=
  Zhang_counterexample K g id hg (by decide) l p hp hper

def outcome (v : Nat) : Nat := if v=0 then 0 else 1

theorem outcome_disproof (K : Nat) (g : Nat→Nat) (hg : SG (parameter K) g) (l p : Nat) (hp : 0<p)
    (hper : PeriodicFrom (fun n => outcome (g n)) l p) : K*parameter K<l+p :=
  Zhang_counterexample K g outcome hg (by decide) l p hp hper

#print axioms nim_disproof
#print axioms outcome_disproof
end Zhang104
