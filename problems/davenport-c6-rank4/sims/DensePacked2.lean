import UniversalCenter2
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-! Dense carry-free universal affine-center certificate. Every radix-4096
digit of a weighted sum is bounded by 16*255. The four solved-coordinate
constraints omit a full coefficient-cover check and a second elimination. -/
namespace DavenportDensePacked2
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportUniversalCenter2

theorem gap_origin (r : LinRow 4) : gap r (zero 4) = -r.rhs := by
  unfold gap
  rw [dot_comm,dot_zero]
  grind

theorem gap_unit (r : LinRow 4) (i : Fin 4) : gap r (unit i) = r.coeff i-r.rhs := by
  unfold gap unit
  rw [dot_comm,dot_delta]
  grind

def reflectionRows (x : V) : List (LinRow 35) :=
  (zero 4::curvProbes).map (fun v=>⟨add (basisEval (add x v)) (basisEval (sub x v)),0⟩)

theorem reflectionRows_sound (a : Coeff) (x : V)
    (hr : ∀ v∈zero 4::curvProbes,polyAt a (add x v)+polyAt a (sub x v)=0) :
    ∀ r∈reflectionRows x,Satisfies r a := by
  intro r hm
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hm
  change dot (add (basisEval (add x v)) (basisEval (sub x v))) a=0
  rw [dot_add,dot_comm (basisEval (add x v)),dot_comm (basisEval (sub x v))]
  exact hr v hv

def radix : Nat := 4096

def pack : (n : Nat) → (Fin n → Nat) → Nat
  | 0,_ => 0
  | n+1,f => f 0 + radix * pack n (fun i=>f i.succ)

def digit (p : Nat) (i : Nat) : Nat := p / radix^i % radix

theorem pack_add (n : Nat) (f g : Fin n→Nat) :
    pack n (fun i=>f i+g i)=pack n f+pack n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pack,ih,Nat.mul_add]
    omega

theorem pack_mul (n : Nat) (a : Nat) (f : Fin n→Nat) :
    pack n (fun i=>a*f i)=a*pack n f := by
  induction n with
  | zero => simp [pack]
  | succ n ih =>
    simp only [pack,ih,Nat.mul_add]
    rw [←Nat.mul_assoc, Nat.mul_comm radix a, Nat.mul_assoc]

theorem pack_zero (n : Nat) : pack n (fun _=>0)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pack,ih]

theorem digit_pack (n : Nat) (f : Fin n→Nat) (h : ∀ i,f i<radix) (i : Fin n) :
    digit (pack n f) i.val=f i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j=>?_) i
    · simp only [digit,pack,Fin.val_zero,Nat.pow_zero,Nat.div_one]
      rw [Nat.add_comm,Nat.mul_add_mod,Nat.mod_eq_of_lt (h 0)]
    · simp only [digit,pack,Fin.val_succ,Nat.pow_succ]
      have hd : (f 0+radix*pack n (fun k=>f k.succ))/radix=pack n (fun k=>f k.succ) := by
        rw [Nat.add_mul_div_left _ _ (by decide : 0<radix),Nat.div_eq_of_lt (h 0),Nat.zero_add]
      rw [Nat.mul_comm (radix^j.val) radix,←Nat.div_div_eq_div_mul,hd]
      exact ih (fun k=>f k.succ) (fun k=>h k.succ) j

def packRow {n : Nat} (r : LinRow n) : Nat := pack n (fun i=>(r.coeff i).val)

def curvFuncRows (x : V) : List (LinRow 35) := curvProbes.map (fun v=>⟨curvFunc x v,0⟩)

def zeroCodes : List Nat := [2305843009213693952, 649037107316853453566312041152512, 44601490397061246283071436545296723011960832, 748288838313422294120286634350736906063837462003712, 649037107326300492375060545273856, 44601490397061246321757065078807865816252416, 748288838313422294120445090675767740582033763598336, 44601493056166274960220035806477155613802496, 748288838324311330510793772498418347067966085922816, 748471570619579054046308378026262986738017465532416]
def unitCodes (i : Fin 4) : List Nat := ([[1532495540865888858358347027150309185924582131397296128, 862718293348820473429344482784628182205425728838151772961627569127424, 59285549689505892056868344324448208865475722545869215071273719557348245387608064, 994646472819573284310764496293641680949201139908117729001214588137055900088904213069824, 862718293373930412866432071728829698245283544821191852287354394902528, 59285549689505892159712380689519127366050154814050648821689523311697251834789888, 994646472819573284311185745460317442191533677907710769077675775152872549791239942176768, 59285553224062739906985823964472554834097385041498426121181533381136396102664192, 994646472834047296328147314070408527504631611185293695031315418310967858489337506168832, 994889365716651189950521485900338945260922993943388155175361596566082355850257243308032], [12554203470773361527671578846415332832207016731937282719744, 2037035976334486086268445688409378161051468393665936250636789486461698153216903018224549888, 279968092772225526319680285071055534765205687154331191862543239110871045143803189609154983381962850304, 4697085165547666455778961193578674054751365097816639741415330231902731472523337173561748733675601243525873664, 2037035976334486086270171124996088356201797855993033178578748679037582401605391325853646848, 279968092772225526319680285074589228894762468367701257637390603814104859352925945358642595855421407232, 4697085165547666455778961193578688528762519762341080241991927091252740802850266952421410901419009357037699072, 279968126149059998560234808579538139352866855982640822078908705786691412844017934830688094629530697728, 4697085165684369628114935415186441530214662121560590991897624402845289275096490192504238710081411651897131008, 4698232194823754263760292923706610169277298145516911036308391071553368711195291335229577441642517145323569152], [51422017416287688817342786954917203280710498106892379943337984, 16687398718132110018711107079449625895333629080911349765211263210148198924514707863366432456704, 9619630419041620901435312524449124464130795720328478190417063819395972768359833245673594168820557904341817622528, 322781234760863573706989896500376484291213224103652939103832419567581701040943462750999789446651579666393960334055440384, 16687398718132110018714640773579234086010211963601652945029873095145230882373790933888251461632, 9619630419041620901435312524449243035230174732112643349123129003502431859611085778814489969510916567900102852608, 322781234760863573706989896500376484534046835631869072968816579937937852060061660419472146964865166410392563551737741312, 9619630419601557103667162295220595052984013869308515460059355284032319808814702879608403161426292755146712547328, 322781234760864720456297908223531007833770893858230416835952899041772650746712932312736785307285370018365816579913940992, 322938852405279570665459914096089583195558007191530521218982403158262503506689924619641556960725892239050468644825858048], [210624583337114373395836055367340864637790190803404065517835649024, 68351585149469122636640694597425667667286544715412888638305331450960068332297351054301098823122944, 78804012392788958424558080200287227610159478540930893335896586808491443587595911619889778792841267826909978992574464, 661055968790248598951915308032771039828404682964281219284648795274405791984600184138611504560001919198328118088860820307968, 68351585149469122636655168608580542816297828202912370462842357539907911193002531389333345090404352, 78804012392788958424558080200287470443771006757064968893218276862728169724506160478194573098268914821679281069883392, 661055968790248598951915308032771041817697628603427787906388412445026266759820623383369715186654073286798038879699245989888, 78804012393935707800904701105561760694451216608754843497767272085773126645594707167350081099005373965380261219663872, 661055968790257993122246471717267747219914476953085319440512095840433336561374951290932449695314137122500698902588353937408, 661701610063782718888287712383851993084214719571967066093749796010127762381730669737846898652876207101544456169289991323648]] : List (List Nat))[i.val]!

theorem zeroCodes_eq : zeroCodes=(curvFuncRows (zero 4)).map packRow := by decide
theorem unitCodes_eq (i : Fin 4) : unitCodes i=(curvFuncRows (unit i)).map packRow := by
  revert i
  decide

def low (w : Nat) : F := ⟨w%5,by omega⟩

def denseLin {n : Nat} (rs : List (LinRow n)) (w : Nat) : LinRow n :=
  match rs with
  | []=>zeroLin n
  | r::rs=>addLin (scaleLin (low w) r) (denseLin rs (w/5))

def densePack (ps : List Nat) (w : Nat) : Nat :=
  match ps with
  | []=>0
  | p::ps=>(w%5)*p+densePack ps (w/5)

def denseRaw {n : Nat} (rs : List (LinRow n)) (w : Nat) (i : Fin n) : Nat :=
  match rs with
  | []=>0
  | r::rs=>(w%5)*(r.coeff i).val+denseRaw rs (w/5) i

theorem denseLin_holds {n : Nat} (rs : List (LinRow n)) (w : Nat) (a : Vec n)
    (h : ∀ r∈rs,Satisfies r a) : Satisfies (denseLin rs w) a := by
  induction rs generalizing w with
  | nil => exact zeroLin_holds _
  | cons r rs ih =>
    exact addLin_holds _ _ _ (scaleLin_holds _ _ _ (h r List.mem_cons_self))
      (ih (w/5) (fun s hs=>h s (List.mem_cons_of_mem _ hs)))

theorem denseRaw_bound {n : Nat} (rs : List (LinRow n)) (w : Nat) (i : Fin n) :
    denseRaw rs w i≤16*rs.length := by
  induction rs generalizing w with
  | nil => simp [denseRaw]
  | cons r rs ih =>
    have hp := Nat.mul_le_mul (show w%5≤4 by omega) (show (r.coeff i).val≤4 by omega)
    have h := ih (w/5)
    simp only [denseRaw,List.length_cons]
    omega

theorem densePack_eq {n : Nat} (rs : List (LinRow n)) (w : Nat) :
    densePack (rs.map packRow) w=pack n (denseRaw rs w) := by
  induction rs generalizing w with
  | nil => simp [densePack,denseRaw,pack_zero]
  | cons r rs ih =>
    simp only [List.map_cons,densePack,denseRaw,ih,packRow,←pack_mul,←pack_add]

theorem dense_mod {n : Nat} (rs : List (LinRow n)) (w : Nat) (i : Fin n) :
    ((denseLin rs w).coeff i).val=denseRaw rs w i%5 := by
  induction rs generalizing w with
  | nil => rfl
  | cons r rs ih =>
    simp only [denseLin,addLin,scaleLin,add,scale,low,denseRaw,Fin.val_add,Fin.val_mul,ih]
    rw [Nat.mod_add_mod,Nat.add_mod_mod]

theorem dense_digit {n : Nat} (rs : List (LinRow n)) (w : Nat) (h : rs.length≤255) (i : Fin n) :
    digit (densePack (rs.map packRow) w) i.val%5=((denseLin rs w).coeff i).val := by
  rw [densePack_eq,digit_pack n _ (fun j=>by have H:=denseRaw_bound rs w j; unfold radix; omega),dense_mod]

def equalDigits : Nat → Nat → Nat → Bool
  | 0,_,_=>true
  | n+1,p,q=>(p%radix%5==q%radix%5) && equalDigits n (p/radix) (q/radix)

theorem equalDigits_sound (n p q : Nat) (h : equalDigits n p q=true) (i : Fin n) :
    digit p i.val%5=digit q i.val%5 := by
  induction n generalizing p q with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    simp only [equalDigits,Bool.and_eq_true,beq_iff_eq] at h
    refine Fin.cases ?_ (fun j=>?_) i
    · simpa [digit] using h.1
    · simp only [digit,Fin.val_succ,Nat.pow_succ]
      rw [Nat.mul_comm (radix^j.val) radix,←Nat.div_div_eq_div_mul,←Nat.div_div_eq_div_mul]
      exact ih (p/radix) (q/radix) h.2 j

def denseEq (n : Nat) (ps qs : List Nat) (w v : Nat) : Bool :=
  decide (ps.length≤255) && decide (qs.length≤255) &&
  equalDigits n (densePack ps w) (densePack qs v)

theorem denseEq_sound {n : Nat} (rs ss : List (LinRow n)) (w v : Nat)
    (h : denseEq n (rs.map packRow) (ss.map packRow) w v=true) :
    (denseLin rs w).coeff=(denseLin ss v).coeff := by
  simp only [denseEq,Bool.and_eq_true,decide_eq_true_eq,List.length_map] at h
  funext i
  apply Fin.ext
  have he := equalDigits_sound n _ _ h.2 i
  rw [dense_digit rs w h.1.1,dense_digit ss v h.1.2] at he
  exact he

def rhsValues {n : Nat} (rs : List (LinRow n)) : List Nat := rs.map (fun r=>r.rhs.val)

theorem dense_rhs {n : Nat} (rs : List (LinRow n)) (w : Nat) :
    (denseLin rs w).rhs.val=densePack (rhsValues rs) w%5 := by
  induction rs generalizing w with
  | nil => rfl
  | cons r rs ih =>
    simp only [denseLin,addLin,scaleLin,low,rhsValues,List.map_cons,densePack,Fin.val_add,Fin.val_mul,ih]
    rw [Nat.mod_add_mod,Nat.add_mod_mod]

theorem gap_denseCurv_on (a : Coeff) (vs : List V) (w : Nat) (x : V) :
    gap (denseLin (vs.map (curvRow a)) w) x=
      dot a (denseLin (vs.map (fun v=>⟨curvFunc x v,0⟩)) w).coeff := by
  induction vs generalizing w with
  | nil =>
    change gap (zeroLin 4) x=dot a (zero 35)
    rw [gap_zero,dot_comm,dot_zero]
  | cons v vs ih =>
    simp only [List.map_cons,denseLin]
    rw [gap_add,gap_scale,gap_curv,ih]
    simp only [addLin,scaleLin,dot_add_right,dot_scale_right]

theorem gap_denseCurv (a : Coeff) (w : Nat) (x : V) :
    gap (denseLin (centerRows a) w) x=dot a (denseLin (curvFuncRows x) w).coeff :=
  gap_denseCurv_on a curvProbes w x

structure DenseRowCert where
  probes : Nat
  atZero : Nat
  atUnit : Fin 4→Nat

def checkDensePoint (ps bs qs : List Nat) (dual w : Nat) (val : F) : Bool :=
  denseEq 35 ps qs dual w && (densePack bs dual%5==val.val)

theorem checkDensePoint_sound (base : List (LinRow 35)) (a : Coeff) (x : V) (dual w : Nat) (val : F)
    (h : checkDensePoint (base.map packRow) (rhsValues base) ((curvFuncRows x).map packRow) dual w val=true)
    (hb : ∀ r∈base,Satisfies r a) : gap (denseLin (centerRows a) w) x=val := by
  simp only [checkDensePoint,Bool.and_eq_true,beq_iff_eq] at h
  have he := denseEq_sound base (curvFuncRows x) dual w h.1
  have hh := denseLin_holds base dual a hb
  unfold Satisfies at hh
  rw [he,dot_comm] at hh
  have hv : (denseLin base dual).rhs=val := Fin.ext ((dense_rhs base dual).trans h.2)
  exact (gap_denseCurv a w x).trans (hh.trans hv)

def checkDenseRow (ps bs : List Nat) (c : DenseRowCert) (r : LinRow 4) : Bool :=
  checkDensePoint ps bs zeroCodes c.atZero c.probes (-r.rhs) &&
  (List.finRange 4).all (fun i=>checkDensePoint ps bs (unitCodes i) (c.atUnit i) c.probes (r.coeff i-r.rhs))

theorem checkDenseRow_sound (base : List (LinRow 35)) (a : Coeff) (x : V) (c : DenseRowCert) (r : LinRow 4)
    (h : checkDenseRow (base.map packRow) (rhsValues base) c r=true)
    (hb : ∀ s∈base,Satisfies s a) (hc : ∀ s∈centerRows a,Satisfies s x) : Satisfies r x := by
  simp only [checkDenseRow,Bool.and_eq_true] at h
  rw [zeroCodes_eq] at h
  have h0 := checkDensePoint_sound base a (zero 4) c.atZero c.probes (-r.rhs) h.1 hb
  rw [gap_origin] at h0
  let s := denseLin (centerRows a) c.probes
  change -s.rhs= -r.rhs at h0
  have hrhs : s.rhs=r.rhs := by grind
  have hcoeff : s.coeff=r.coeff := by
    funext i
    have H := List.all_eq_true.mp h.2 i (List.mem_finRange i)
    rw [unitCodes_eq] at H
    have H := checkDensePoint_sound base a (unit i) c.atUnit i c.probes (r.coeff i-r.rhs) H hb
    change gap s (unit i)=r.coeff i-r.rhs at H
    rw [gap_unit,hrhs] at H
    grind
  have he : s=r := LinRow.mk.injEq _ _ _ _ |>.mpr ⟨hcoeff,hrhs⟩
  rw [←he]
  exact denseLin_holds _ _ _ hc

def checkDenseDomain {j : Nat} (base : List (LinRow 35)) (ps bs : List Nat) (cs : Fin 4→DenseRowCert)
    (center : AffineCert 4 j) (U : V) (allowed : List V) (duals : Vec j→List Entry) : Bool :=
  (List.finRange 4).all (fun i=>checkDenseRow ps bs (cs i) (target center i)) &&
  (allVecs j).all (fun v=>let x:=affine center v;
    containsVec allowed (labelOfCenter U x) || residualCheck (base++reflectionRows x) (duals v))

theorem checkDenseDomain_sound {j : Nat} (base : List (LinRow 35)) (ps bs : List Nat) (cs : Fin 4→DenseRowCert)
    (center : AffineCert 4 j) (U x : V) (allowed : List V) (duals : Vec j→List Entry) (a : Coeff)
    (hp : ps=base.map packRow) (hs : bs=rhsValues base)
    (h : checkDenseDomain base ps bs cs center U allowed duals=true)
    (hb : ∀ r∈base,Satisfies r a) (hc : polyAt a x=0)
    (hr : ∀ v∈zero 4::curvProbes,polyAt a (add x v)+polyAt a (sub x v)=0) : labelOfCenter U x∈allowed := by
  rw [hp,hs] at h
  simp only [checkDenseDomain,Bool.and_eq_true] at h
  have hrows := centerRows_holds a x hc (fun v hv=>hr v (List.mem_cons_of_mem _ hv))
  let u : Vec j := fun i=>x (center.free i)
  have hx : x=affine center u := by
    funext i
    exact target_holds_eq center i x (checkDenseRow_sound base a x (cs i) (target center i)
      (List.all_eq_true.mp h.1 i (List.mem_finRange i)) hb hrows)
  have hh := List.all_eq_true.mp h.2 u (allVecs_contains j u)
  change (containsVec allowed (labelOfCenter U (affine center u)) || residualCheck (base++reflectionRows (affine center u)) (duals u))=true at hh
  rw [←hx] at hh
  rcases Bool.or_eq_true_iff.mp hh with hmem|hdual
  · exact containsVec_mem _ _ hmem
  · exfalso
    apply residualCheck_sound _ _ a hdual
    intro r hm
    rcases List.mem_append.mp hm with hm|hm
    · exact hb r hm
    · exact reflectionRows_sound a x hr r hm

#print axioms dense_digit
#print axioms equalDigits_sound
#print axioms denseEq_sound
#print axioms checkDenseDomain_sound
end DavenportDensePacked2
