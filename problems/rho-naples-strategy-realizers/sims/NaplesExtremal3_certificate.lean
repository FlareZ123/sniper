import Std

namespace NaplesExtremal3

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-- Literal finite street. The ordered search scans a,a-1,...,max(1,a-r),
    and only then a+1,...,n. No canonical-trace assumptions in this definition. -/
def order (n a r : Nat) : List Nat :=
  ((List.range (min r (a-1)+1)).map (fun d => a-d)) ++
  ((List.range (n-a)).map (fun d => a+d+1))

def occupied (H p : Nat) : Bool := H.testBit p

def erase (H p : Nat) : Nat := H - 2^p

def spot (n H a r : Nat) : Option Nat := (order n a r).find? (occupied H)

def run (n H : Nat) : List Nat → List Nat → Bool
  | [], [] => true
  | a::as, r::rs => match spot n H a r with
    | none => false
    | some p => run n (erase H p) as rs
  | _, _ => false

def initial (n : Nat) : Nat := 2^(n+1)-2

def valid : Nat → List Nat → Bool
  | _, [] => true
  | i, r::rs => (r < i) && valid (i+1) rs

def decrease (i : Nat) : List Nat → List Nat
  | [] => []
  | r::rs => if i=0 then (r-1)::rs else r::decrease (i-1) rs

def immediateFailures (n : Nat) (as rs : List Nat) : Bool :=
  (List.range rs.length).all (fun i => rs[i]! == 0 || !run n (initial n) as (decrease i rs))

/-- Branch on the two actual canonical budgets: zero (forward), and the
    least positive budget reaching the closest free predecessor. -/
def branches (n H a : Nat) : List (Nat × Nat) :=
  let right := (spot n H a 0).toList.map (fun p => (0,p))
  let left := ((List.range (a-1)).map (fun d => a-d-1)).find? (occupied H)
  if occupied H a then right else right ++ left.toList.map (fun p => (a-p,p))

def enumerate (n H : Nat) : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (branches n H a).flatMap (fun (r,p) =>
      (enumerate n (erase H p) as).map (fun rs => r::rs))

def a12 : List Nat := [6,6,6,6,6,6,6,6,10,10,10,12]
def words12 : List (List Nat) := enumerate 12 (initial 12) a12

def check (n : Nat) (as rs : List Nat) : Bool :=
  (rs.length == n) && valid 1 rs && run n (initial n) as rs && immediateFailures n as rs

theorem literal_word_length : a12.length = 12 := by decide

theorem literal_preferences_legal : a12.all (fun a => 0<a && a≤12) = true := by decide

theorem exact_count : words12.length = 469 := by decide

theorem strictly_exceeds_proposed_bound : 462 < words12.length := by rw [exact_count]; decide

#print axioms literal_word_length
#print axioms literal_preferences_legal
#print axioms exact_count
#print axioms strictly_exceeds_proposed_bound

/-- Encode literal budget vectors little-endian in radix 13. -/
def decode : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, z => (z % 13) :: decode n (z / 13)

def encode : List Nat → Nat
  | [] => 0
  | x::xs => x + 13 * encode xs

def verifiedCode (z : Nat) : Bool :=
  let rs := decode 12 z
  (encode rs == z) && check 12 a12 rs

def group0 : List Nat := [10606477024, 10628754604, 10630125532, 10630204624, 10630208680, 10630208836, 10918363144, 10919734072, 10919813164, 10919817220, 10919817376, 10937556136]
theorem group0_ok : group0.all verifiedCode = true := by decide
def group1 : List Nat := [10937635228, 10937639284, 10937639440, 10938663424, 10938667480, 10938667636, 10938720208, 10938720364, 10938722392, 95440615543, 95441986471, 95442065563]
theorem group1_ok : group1.all verifiedCode = true := by decide
def group2 : List Nat := [95442069619, 95442069775, 95459808535, 95459887627, 95459891683, 95459891839, 95460915823, 95460919879, 95460920035, 95460972607, 95460972763, 95460974791]
theorem group2_ok : group2.all verifiedCode = true := by decide
def group3 : List Nat := [95691495367, 95691574459, 95691578515, 95691578671, 95692602655, 95692606711, 95692606867, 95692659439, 95692659595, 95692661623, 95705969203, 95705973259]
theorem group3_ok : group3.all verifiedCode = true := by decide
def group4 : List Nat := [95705973415, 95706025987, 95706026143, 95706028171, 95706711451, 95706711607, 95706713635, 95706739999, 101966347067, 101966426159, 101966430215, 101966430371]
theorem group4_ok : group4.all verifiedCode = true := by decide
def group5 : List Nat := [101967454355, 101967458411, 101967458567, 101967511139, 101967511295, 101967513323, 101980820903, 101980824959, 101980825115, 101980877687, 101980877843, 101980879871]
theorem group5_ok : group5.all verifiedCode = true := by decide
def group6 : List Nat := [101981563151, 101981563307, 101981565335, 101981591699, 102154586027, 102154590083, 102154590239, 102154642811, 102154642967, 102154644995, 102155328275, 102155328431]
theorem group6_ok : group6.all verifiedCode = true := by decide
def group7 : List Nat := [102155330459, 102155356823, 102164239307, 102164239463, 102164241491, 102164267855, 102164610587, 137860469500, 137882747080, 137884118008, 137884197100, 137884201156]
theorem group7_ok : group7.all verifiedCode = true := by decide
def group8 : List Nat := [137884201312, 138172355620, 138173726548, 138173805640, 138173809696, 138173809852, 138191548612, 138191627704, 138191631760, 138191631916, 138192655900, 138192659956]
theorem group8_ok : group8.all verifiedCode = true := by decide
def group9 : List Nat := [138192660112, 138192712684, 138192712840, 138192714868, 1240726547827, 1240727918755, 1240727997847, 1240728001903, 1240728002059, 1240745740819, 1240745819911, 1240745823967]
theorem group9_ok : group9.all verifiedCode = true := by decide
def group10 : List Nat := [1240745824123, 1240746848107, 1240746852163, 1240746852319, 1240746904891, 1240746905047, 1240746907075, 1240977427651, 1240977506743, 1240977510799, 1240977510955, 1240978534939]
theorem group10_ok : group10.all verifiedCode = true := by decide
def group11 : List Nat := [1240978538995, 1240978539151, 1240978591723, 1240978591879, 1240978593907, 1240991901487, 1240991905543, 1240991905699, 1240991958271, 1240991958427, 1240991960455, 1240992643735]
theorem group11_ok : group11.all verifiedCode = true := by decide
def group12 : List Nat := [1240992643891, 1240992645919, 1240992672283, 1247252279351, 1247252358443, 1247252362499, 1247252362655, 1247253386639, 1247253390695, 1247253390851, 1247253443423, 1247253443579]
theorem group12_ok : group12.all verifiedCode = true := by decide
def group13 : List Nat := [1247253445607, 1247266753187, 1247266757243, 1247266757399, 1247266809971, 1247266810127, 1247266812155, 1247267495435, 1247267495591, 1247267497619, 1247267523983, 1247440518311]
theorem group13_ok : group13.all verifiedCode = true := by decide
def group14 : List Nat := [1247440522367, 1247440522523, 1247440575095, 1247440575251, 1247440577279, 1247441260559, 1247441260715, 1247441262743, 1247441289107, 1247450171591, 1247450171747, 1247450173775]
theorem group14_ok : group14.all verifiedCode = true := by decide
def group15 : List Nat := [1247450200139, 1247450542871, 1325562428567, 1325562507659, 1325562511715, 1325562511871, 1325563535855, 1325563539911, 1325563540067, 1325563592639, 1325563592795, 1325563594823]
theorem group15_ok : group15.all verifiedCode = true := by decide
def group16 : List Nat := [1325576902403, 1325576906459, 1325576906615, 1325576959187, 1325576959343, 1325576961371, 1325577644651, 1325577644807, 1325577646835, 1325577673199, 1325750667527, 1325750671583]
theorem group16_ok : group16.all verifiedCode = true := by decide
def group17 : List Nat := [1325750671739, 1325750724311, 1325750724467, 1325750726495, 1325751409775, 1325751409931, 1325751411959, 1325751438323, 1325760320807, 1325760320963, 1325760322991, 1325760349355]
theorem group17_ok : group17.all verifiedCode = true := by decide
def group18 : List Nat := [1325760692087, 1331272537023, 1331272541079, 1331272541235, 1331272593807, 1331272593963, 1331272595991, 1331273279271, 1331273279427, 1331273281455, 1331273307819, 1331282190303]
theorem group18_ok : group18.all verifiedCode = true := by decide
def group19 : List Nat := [1331282190459, 1331282192487, 1331282218851, 1331282561583, 1331398033719, 1331398033875, 1331398035903, 1331398062267, 1331398404999, 1331402860515, 5376483159762, 5376505437342]
theorem group19_ok : group19.all verifiedCode = true := by decide
def group20 : List Nat := [5376506808270, 5376506887362, 5376506891418, 5376506891574, 5376795045882, 5376796416810, 5376796495902, 5376796499958, 5376796500114, 5376814238874, 5376814317966, 5376814322022]
theorem group20_ok : group20.all verifiedCode = true := by decide
def group21 : List Nat := [5376814322178, 5376815346162, 5376815350218, 5376815350374, 5376815402946, 5376815403102, 5376815405130, 19713764455593, 19713765826521, 19713765905613, 19713765909669, 19713765909825]
theorem group21_ok : group21.all verifiedCode = true := by decide
def group22 : List Nat := [19713783648585, 19713783727677, 19713783731733, 19713783731889, 19713784755873, 19713784759929, 19713784760085, 19713784812657, 19713784812813, 19713784814841, 19714015335417, 19714015414509]
theorem group22_ok : group22.all verifiedCode = true := by decide
def group23 : List Nat := [19714015418565, 19714015418721, 19714016442705, 19714016446761, 19714016446917, 19714016499489, 19714016499645, 19714016501673, 19714029809253, 19714029813309, 19714029813465, 19714029866037]
theorem group23_ok : group23.all verifiedCode = true := by decide
def group24 : List Nat := [19714029866193, 19714029868221, 19714030551501, 19714030551657, 19714030553685, 19714030580049, 19720290187117, 19720290266209, 19720290270265, 19720290270421, 19720291294405, 19720291298461]
theorem group24_ok : group24.all verifiedCode = true := by decide
def group25 : List Nat := [19720291298617, 19720291351189, 19720291351345, 19720291353373, 19720304660953, 19720304665009, 19720304665165, 19720304717737, 19720304717893, 19720304719921, 19720305403201, 19720305403357]
theorem group25_ok : group25.all verifiedCode = true := by decide
def group26 : List Nat := [19720305405385, 19720305431749, 19720478426077, 19720478430133, 19720478430289, 19720478482861, 19720478483017, 19720478485045, 19720479168325, 19720479168481, 19720479170509, 19720479196873]
theorem group26_ok : group26.all verifiedCode = true := by decide
def group27 : List Nat := [19720488079357, 19720488079513, 19720488081541, 19720488107905, 19720488450637, 19798600336333, 19798600415425, 19798600419481, 19798600419637, 19798601443621, 19798601447677, 19798601447833]
theorem group27_ok : group27.all verifiedCode = true := by decide
def group28 : List Nat := [19798601500405, 19798601500561, 19798601502589, 19798614810169, 19798614814225, 19798614814381, 19798614866953, 19798614867109, 19798614869137, 19798615552417, 19798615552573, 19798615554601]
theorem group28_ok : group28.all verifiedCode = true := by decide
def group29 : List Nat := [19798615580965, 19798788575293, 19798788579349, 19798788579505, 19798788632077, 19798788632233, 19798788634261, 19798789317541, 19798789317697, 19798789319725, 19798789346089, 19798798228573]
theorem group29_ok : group29.all verifiedCode = true := by decide
def group30 : List Nat := [19798798228729, 19798798230757, 19798798257121, 19798798599853, 19804310444789, 19804310448845, 19804310449001, 19804310501573, 19804310501729, 19804310503757, 19804311187037, 19804311187193]
theorem group30_ok : group30.all verifiedCode = true := by decide
def group31 : List Nat := [19804311189221, 19804311215585, 19804320098069, 19804320098225, 19804320100253, 19804320126617, 19804320469349, 19804435941485, 19804435941641, 19804435943669, 19804435970033, 19804436312765]
theorem group31_ok : group31.all verifiedCode = true := by decide
def group32 : List Nat := [19804440768281, 20816632276141, 20816632355233, 20816632359289, 20816632359445, 20816633383429, 20816633387485, 20816633387641, 20816633440213, 20816633440369, 20816633442397, 20816646749977]
theorem group32_ok : group32.all verifiedCode = true := by decide
def group33 : List Nat := [20816646754033, 20816646754189, 20816646806761, 20816646806917, 20816646808945, 20816647492225, 20816647492381, 20816647494409, 20816647520773, 20816820515101, 20816820519157, 20816820519313]
theorem group33_ok : group33.all verifiedCode = true := by decide
def group34 : List Nat := [20816820571885, 20816820572041, 20816820574069, 20816821257349, 20816821257505, 20816821259533, 20816821285897, 20816830168381, 20816830168537, 20816830170565, 20816830196929, 20816830539661]
theorem group34_ok : group34.all verifiedCode = true := by decide
def group35 : List Nat := [20822342384597, 20822342388653, 20822342388809, 20822342441381, 20822342441537, 20822342443565, 20822343126845, 20822343127001, 20822343129029, 20822343155393, 20822352037877, 20822352038033]
theorem group35_ok : group35.all verifiedCode = true := by decide
def group36 : List Nat := [20822352040061, 20822352066425, 20822352409157, 20822467881293, 20822467881449, 20822467883477, 20822467909841, 20822468252573, 20822472708089, 20890863765161, 20890863769217, 20890863769373]
theorem group36_ok : group36.all verifiedCode = true := by decide
def group37 : List Nat := [20890863821945, 20890863822101, 20890863824129, 20890864507409, 20890864507565, 20890864509593, 20890864535957, 20890873418441, 20890873418597, 20890873420625, 20890873446989, 20890873789721]
theorem group37_ok : group37.all verifiedCode = true := by decide
def group38 : List Nat := [20890989261857, 20890989262013, 20890989264041, 20890989290405, 20890989633137, 20890994088653, 20895758149149, 20895758149305, 20895758151333, 20895758177697, 20895758520429, 20895762975945]
theorem group38_ok : group38.all verifiedCode = true := by decide
def group39 : List Nat := [20895820897653]
theorem group39_ok : group39.all verifiedCode = true := by decide

def codes : List Nat := group0 ++ group1 ++ group2 ++ group3 ++ group4 ++ group5 ++ group6 ++ group7 ++ group8 ++ group9 ++ group10 ++ group11 ++ group12 ++ group13 ++ group14 ++ group15 ++ group16 ++ group17 ++ group18 ++ group19 ++ group20 ++ group21 ++ group22 ++ group23 ++ group24 ++ group25 ++ group26 ++ group27 ++ group28 ++ group29 ++ group30 ++ group31 ++ group32 ++ group33 ++ group34 ++ group35 ++ group36 ++ group37 ++ group38 ++ group39
theorem codes_count : codes.length = 469 := by decide
theorem codes_nodup : codes.Nodup := by decide
theorem codes_ok : codes.all verifiedCode = true := by
  simp only [codes, List.all_append, group0_ok, group1_ok, group2_ok, group3_ok, group4_ok, group5_ok, group6_ok, group7_ok, group8_ok, group9_ok, group10_ok, group11_ok, group12_ok, group13_ok, group14_ok, group15_ok, group16_ok, group17_ok, group18_ok, group19_ok, group20_ok, group21_ok, group22_ok, group23_ok, group24_ok, group25_ok, group26_ok, group27_ok, group28_ok, group29_ok, group30_ok, group31_ok, group32_ok, group33_ok, group34_ok, group35_ok, group36_ok, group37_ok, group38_ok, group39_ok, Bool.true_and]

#print axioms codes_count
#print axioms codes_nodup
#print axioms codes_ok
end NaplesExtremal3
