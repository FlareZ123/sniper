import Std

/-! Literal witness for AU_(3,7)(2,X) over the polynomial field GF(2^9).
All determinant tests refer to the displayed generator columns; the RREF
normal form and passage from determinants to the rank function are described
in the accompanying manuscript. No native_decide is used. -/
namespace AURankSevenWidth9_87

-- Nine-bit packed tables, with independently checkable recurrence and inverse.
def powTable : Nat := 14115892667700129913177707476975096686789638738236496349950955415377390675994617514732359066125442231869087639299617507580695447401535916559255580876020755245474336539911695349468740164164904274887048337349111293370590255286041210662550571504966135387225899668130841253413906005485271403063214974574096106953277761543655125036619208977096566204572375322980113895369185703661302502964964304147416482645267027060398248854912401521097058331180024827375808734595305578358236841131844958125734413648747428345221760109381081826309657361509053238339314343066381815807826425542755959251109655508531841628520678285043486899468922472807914388375053475954383722276116820029676546768719022154849029276932318001301196426958459575940369647877032547355356035659729640885738609972170143189529647742478195160732557108565506900442629007468785378768997031862905918862868369107123180211007399113816834720643681291943693967100272765801826121793231536221273559751679875867377342284151189675451809137559553292442283916664245644418870870954289751604808896692971368052255243408579294077957474543944458657257173741387974345903273381548050242829034601246455355417487265303818558105794242766157627103867680508951395148789949881390093285331431713668652906316552712201861530169746230070260611661287972270464685044102147009261943740084226452584811808063810578786282208591075150208507846287054085846450897918572364801
def logTable : Nat := 10550951667145752303828499742568900411316670622440676226389605801504957615721576527190633750900253602417970310818360492053942182405605820960888238348881380041973321893710338402423840824269633456212673003162013295618409736559428478314304246777651044399798844319439098431714853134198437189475317736095702716180303433976146862576205597009136517147995961761522031988294157647044642219345701330622568196727691302437595102419693108720605545257760158162004093909380003344434674798567720730557532938851455370232584616246823174576810625048407775536512363318281970571738363188447092087516340260181564811079065262907776322275964544123883335287818144319933889998529600439073945807217866106722989756446796822434311573859604901760143487669309728506803836355135895915301984840874567479226789532960949042166332852023290596372767757853255460638797712140266236340540860219375005643160282246073288385161728318482762376722652394891049562958119342628889207416774525626061792057778174429342180565438933839043412618731368640370004203485213195025881414205023081907020485034208881495330289679986073652770551885884533740468693431308584932256116663232117697420986459544955386671939902415993590249537493211057914552437533008795399270949851654627875608585963646950765592248072675837639234204643499063958116985446325163809886652252265834825052101402651293362695876210655196672636231526128914276095116288229880977686528
def get9 (t i : Nat) : Nat := (t >>> (9*i)) &&& 511
def xtime (a : Nat) : Nat := if 2*a >= 512 then (2*a) ^^^ 529 else 2*a
def mul (a b : Nat) : Nat := if a == 0 || b == 0 then 0 else
  get9 powTable ((get9 logTable a + get9 logTable b) % 511)
abbrev V := Nat × Nat × Nat
def add (u v : V) : V := (u.1 ^^^ v.1, u.2.1 ^^^ v.2.1, u.2.2 ^^^ v.2.2)
def cols : Array V := #[(1,0,0),(0,1,0),(0,0,1),(27,79,28),(450,35,37),(493,91,321),(4,372,142)]
def colRaw (v : Nat) : V := (List.range 7).foldl (fun u i => if v.testBit i then add u cols[i]! else u) (0,0,0)
def colTable : Nat := 225167583530435087678718222841691702962312733260573864832541343774085662874866038000845918122925090941855488215669937852498925449808335565971623177771514521615741275612231998669807424606038704606721786855742634541467652925362513996539226977160102932817428270249286456381550336456057381855471461544375582926504604197076636608256724506817418807626433681833046252925174224659260503294410702740961894093278782764546226241989396008998735294744807928173181170639163612062833357094634070584730220100565710957075455655337787214404310465155483595296250218835206351478175669505151387386816212284104914683322160912035835577905560931963977520538345219902107647930962348572535716001703973548188643526928186389862614014544741872112367567823755992874403296162109399148746478904987287305595710282938558474225447491328753875616002986052200038028088392796955827038728396585927290326082507336561943774089705899510402858237093740431835808865873881440338222288605043530606809201371225386034975530332015652944732400115327666168316831136876346989977208308881162240
def col (v : Nat) : V := (get9 colTable (3*v),get9 colTable (3*v+1),get9 colTable (3*v+2))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem col_table_correct : (List.range 128).all (fun v => col v == colRaw v) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem power_recurrence : get9 powTable 0 = 1 ∧ (List.range 511).all (fun i => get9 powTable ((i+1)%511) == xtime (get9 powTable i)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem logarithm_inverse : (List.range 511).all (fun i => get9 logTable (get9 powTable i) == i && get9 powTable i != 0) = true ∧ (List.range 511).all (fun i => get9 powTable (get9 logTable (i+1)) == i+1) = true := by decide
def det (u v w : V) : Nat :=
  let (a,b,c) := u
  let (d,e,f) := v
  let (g,h,i) := w
  mul a (mul e i ^^^ mul f h) ^^^ mul b (mul d i ^^^ mul f g) ^^^ mul c (mul d h ^^^ mul e g)
def rows (i j k pivot : Nat) : List Nat :=
  (List.range 128).filter fun x =>
    x % (2^pivot) == 0 && x.testBit pivot &&
      (pivot == i || !x.testBit i) && (pivot == j || !x.testBit j) && (pivot == k || !x.testBit k)
def pivots : List (Nat × Nat × Nat) := (List.range 7).flatMap fun i =>
  (List.range 7).flatMap fun j => (List.range 7).filterMap fun k =>
    if i < j && j < k then some (i,j,k) else none
def bases : List (Nat × Nat × Nat) := pivots.flatMap fun (i,j,k) =>
  (rows i j k i).flatMap fun x => (rows i j k j).flatMap fun y =>
  (rows i j k k).map fun z => (x,y,z)
def check (x y z : Nat) : Bool :=
  (det (col x) (col y) (col z) == 0) == ((x,y,z) == (17,98,44))
def checkX (i j k x : Nat) : Bool :=
  (rows i j k j).all fun y => (rows i j k k).all fun z => check x y z
def checkPivot (i j k : Nat) : Bool := (rows i j k i).all fun x => checkX i j k x
def remAux (p d : Nat) : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => remAux p d k (if n.testBit (d+k) then Nat.xor n (p * 2^k) else n)
def irreducibleCheck : Bool :=
  (2^9 ≤ 529 && 529 < 2^10) &&
  (List.range 4).all fun i =>
    let d := i+1
    (List.range (2^d)).all fun a => remAux (2^d+a) d (9-d+1) 529 != 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem modulus_irreducible : irreducibleCheck = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basis_count : bases.length = 11811 := by decide

set_option maxRecDepth 100000
set_option maxHeartbeats 0
private theorem check_012 : checkPivot 0 1 2 = true := by decide
private theorem check_013 : checkPivot 0 1 3 = true := by decide
private theorem check_014 : checkPivot 0 1 4 = true := by decide
private theorem check_015 : checkPivot 0 1 5 = true := by decide
private theorem check_016 : checkPivot 0 1 6 = true := by decide
private theorem check_023 : checkPivot 0 2 3 = true := by decide
private theorem check_024 : checkPivot 0 2 4 = true := by decide
private theorem check_025 : checkPivot 0 2 5 = true := by decide
private theorem check_026 : checkPivot 0 2 6 = true := by decide
private theorem check_034 : checkPivot 0 3 4 = true := by decide
private theorem check_035 : checkPivot 0 3 5 = true := by decide
private theorem check_036 : checkPivot 0 3 6 = true := by decide
private theorem check_045 : checkPivot 0 4 5 = true := by decide
private theorem check_046 : checkPivot 0 4 6 = true := by decide
private theorem check_056 : checkPivot 0 5 6 = true := by decide
private theorem check_123 : checkPivot 1 2 3 = true := by decide
private theorem check_124 : checkPivot 1 2 4 = true := by decide
private theorem check_125 : checkPivot 1 2 5 = true := by decide
private theorem check_126 : checkPivot 1 2 6 = true := by decide
private theorem check_134 : checkPivot 1 3 4 = true := by decide
private theorem check_135 : checkPivot 1 3 5 = true := by decide
private theorem check_136 : checkPivot 1 3 6 = true := by decide
private theorem check_145 : checkPivot 1 4 5 = true := by decide
private theorem check_146 : checkPivot 1 4 6 = true := by decide
private theorem check_156 : checkPivot 1 5 6 = true := by decide
private theorem check_234 : checkPivot 2 3 4 = true := by decide
private theorem check_235 : checkPivot 2 3 5 = true := by decide
private theorem check_236 : checkPivot 2 3 6 = true := by decide
private theorem check_245 : checkPivot 2 4 5 = true := by decide
private theorem check_246 : checkPivot 2 4 6 = true := by decide
private theorem check_256 : checkPivot 2 5 6 = true := by decide
private theorem check_345 : checkPivot 3 4 5 = true := by decide
private theorem check_346 : checkPivot 3 4 6 = true := by decide
private theorem check_356 : checkPivot 3 5 6 = true := by decide
private theorem check_456 : checkPivot 4 5 6 = true := by decide
theorem pivots_eq : pivots = [(0,1,2),(0,1,3),(0,1,4),(0,1,5),(0,1,6),(0,2,3),(0,2,4),(0,2,5),(0,2,6),(0,3,4),(0,3,5),(0,3,6),(0,4,5),(0,4,6),(0,5,6),(1,2,3),(1,2,4),(1,2,5),(1,2,6),(1,3,4),(1,3,5),(1,3,6),(1,4,5),(1,4,6),(1,5,6),(2,3,4),(2,3,5),(2,3,6),(2,4,5),(2,4,6),(2,5,6),(3,4,5),(3,4,6),(3,5,6),(4,5,6)] := by decide
theorem all_pivots : pivots.all (fun (i,j,k) => checkPivot i j k) = true := by
  rw [pivots_eq]
  simp only [List.all_cons, List.all_nil, Bool.true_and, check_012, check_013, check_014, check_015, check_016, check_023, check_024, check_025, check_026, check_034, check_035, check_036, check_045, check_046, check_056, check_123, check_124, check_125, check_126, check_134, check_135, check_136, check_145, check_146, check_156, check_234, check_235, check_236, check_245, check_246, check_256, check_345, check_346, check_356, check_456]
theorem all_bases : bases.all (fun (x,y,z) => check x y z) = true := by
  simp only [bases, List.all_flatMap, List.all_map]
  exact all_pivots

theorem determinant_characterization (x y z : Nat) (h : (x,y,z) ∈ bases) :
  det (col x) (col y) (col z) = 0 ↔ (x,y,z) = (17,98,44) := by
  have hh := List.all_eq_true.mp all_bases (x,y,z) h
  simp [check] at hh
  exact Iff.of_eq (by simpa only [beq_iff_eq] using congrArg (· = true) hh)

theorem exceptional_in : (17,98,44) ∈ bases := by decide

-- All nonzero one-spaces and all RREF two-spaces have their full K-rank.
def nonzeroCheck : Bool := (List.range 127).all fun i => col (i+1) != (0,0,0)
def rows2 (i j pivot : Nat) : List Nat :=
  (List.range 128).filter fun x => x % (2^pivot) == 0 && x.testBit pivot &&
    (pivot == i || !x.testBit i) && (pivot == j || !x.testBit j)
def pivots2 : List (Nat × Nat) := (List.range 7).flatMap fun i =>
  (List.range 7).filterMap fun j => if i < j then some (i,j) else none
def bases2 : List (Nat × Nat) := pivots2.flatMap fun (i,j) =>
  (rows2 i j i).flatMap fun x => (rows2 i j j).map fun y => (x,y)
def independent2 (x y : Nat) : Bool :=
  let (a,b,c) := col x
  let (d,e,f) := col y
  (mul a e != mul b d) || (mul a f != mul c d) || (mul b f != mul c e)
def checkPivot2 (i j : Nat) : Bool :=
  (rows2 i j i).all fun x => (rows2 i j j).all fun y => independent2 x y
theorem nonzero_columns : nonzeroCheck = true := by decide
theorem basis2_count : bases2.length = 2667 := by decide
private theorem check2_01 : checkPivot2 0 1 = true := by decide
private theorem check2_02 : checkPivot2 0 2 = true := by decide
private theorem check2_03 : checkPivot2 0 3 = true := by decide
private theorem check2_04 : checkPivot2 0 4 = true := by decide
private theorem check2_05 : checkPivot2 0 5 = true := by decide
private theorem check2_06 : checkPivot2 0 6 = true := by decide
private theorem check2_12 : checkPivot2 1 2 = true := by decide
private theorem check2_13 : checkPivot2 1 3 = true := by decide
private theorem check2_14 : checkPivot2 1 4 = true := by decide
private theorem check2_15 : checkPivot2 1 5 = true := by decide
private theorem check2_16 : checkPivot2 1 6 = true := by decide
private theorem check2_23 : checkPivot2 2 3 = true := by decide
private theorem check2_24 : checkPivot2 2 4 = true := by decide
private theorem check2_25 : checkPivot2 2 5 = true := by decide
private theorem check2_26 : checkPivot2 2 6 = true := by decide
private theorem check2_34 : checkPivot2 3 4 = true := by decide
private theorem check2_35 : checkPivot2 3 5 = true := by decide
private theorem check2_36 : checkPivot2 3 6 = true := by decide
private theorem check2_45 : checkPivot2 4 5 = true := by decide
private theorem check2_46 : checkPivot2 4 6 = true := by decide
private theorem check2_56 : checkPivot2 5 6 = true := by decide
theorem pivots2_eq : pivots2 = [(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,2),(1,3),(1,4),(1,5),(1,6),(2,3),(2,4),(2,5),(2,6),(3,4),(3,5),(3,6),(4,5),(4,6),(5,6)] := by decide
theorem all_pivots2 : pivots2.all (fun (i,j) => checkPivot2 i j) = true := by
  rw [pivots2_eq]
  simp only [List.all_cons, List.all_nil, Bool.true_and, check2_01, check2_02, check2_03, check2_04, check2_05, check2_06, check2_12, check2_13, check2_14, check2_15, check2_16, check2_23, check2_24, check2_25, check2_26, check2_34, check2_35, check2_36, check2_45, check2_46, check2_56]
theorem all_bases2 : bases2.all (fun (x,y) => independent2 x y) = true := by
  simp only [bases2, List.all_flatMap, List.all_map]
  exact all_pivots2

#print axioms col_table_correct
#print axioms power_recurrence
#print axioms logarithm_inverse
#print axioms modulus_irreducible
#print axioms basis_count
#print axioms all_bases
#print axioms determinant_characterization
#print axioms exceptional_in
#print axioms nonzero_columns
#print axioms basis2_count
#print axioms all_bases2
end AURankSevenWidth9_87
