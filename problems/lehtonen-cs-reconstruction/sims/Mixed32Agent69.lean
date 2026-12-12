import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 10000000
namespace Mixed32
abbrev State := List Nat × List Nat
abbrev Vertex := Bool × State
abbrev Pairing := List (Nat × Nat)
def cores : List (Nat × Nat × Bool) := [(2,8,false),(3,8,false),(4,10,false),(5,12,false),(6,14,false),(4,9,true),(5,11,true)]
def pairings : List Pairing := [[(3,3),(2,2)],[(3,2),(2,3)],[(3,1),(1,3),(2,2)],[(2,1),(1,2),(3,3)],[(3,2),(2,1),(1,3)],[(3,1),(2,3),(1,2)],[(3,1),(2,1),(1,3),(1,2)]]
def pCore (typ : Nat) : Pairing := pairings[typ]?.getD []
def r (typ : Nat) : Nat := (pCore typ).length-2
def pairing (T typ : Nat) : Pairing := pCore typ ++ List.replicate (T-5-r typ) (1,1)
def exclusive (typ : Nat) (right : Bool) : List Nat :=
 if right && typ == 6 then [0,1] else
 ((pCore typ).zipIdx.filter (fun (uv,_) => (if right then uv.2 else uv.1) == 1)).map Prod.snd
def count (p : Pairing) (q w i : Nat) (right : Bool) : Nat :=
 (p.zipIdx).foldl (fun s (uv,j) => if w/q^j%q == i then s+(if right then uv.2 else uv.1) else s) 0
def state (q T typ w : Nat) (right : Bool) : State :=
 let c := (List.range q).map (fun i => count (pairing T typ) q w i right)
 let s := (exclusive typ right).map (fun j => let i := w/q^j%q; if c[i]?.getD 0 == 1 then i else q)
 (c,s)
def edge (q T typ w : Nat) : Vertex × Vertex := ((false,state q T typ w false),(true,state q T typ w true))
def good (q : Nat) (s : State) : Bool :=
 s.1.all (· > 0) && s.2.all (fun i => i == q || (i < q && s.1[i]?.getD 0 == 1)) &&
 (List.range q).all (fun i => s.2.count i == (if s.1[i]?.getD 0 == 1 then 1 else 0))
def valid (q T typ w : Nat) : Bool :=
 w < q^(pairing T typ).length && good q (edge q T typ w).1.2 && good q (edge q T typ w).2.2
def walk (q T typ : Nat) (x y : Vertex) : List Nat → Bool
 | [] => x == y
 | w::ws => if valid q T typ w then
     if x == (edge q T typ w).1 then walk q T typ (edge q T typ w).2 y ws
     else if x == (edge q T typ w).2 then walk q T typ (edge q T typ w).1 y ws
     else false
   else false
theorem walk_sound {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {q T typ : Nat} (hEdge : ∀ w, valid q T typ w = true → R (edge q T typ w).1 (edge q T typ w).2)
    (ws : List Nat) (x y : Vertex) (h : walk q T typ x y ws = true) : R x y := by
  induction ws generalizing x y with
  | nil =>
    simp [walk] at h
    subst y
    exact hR.refl _
  | cons w ws ih =>
    by_cases hv : valid q T typ w = true
    · by_cases ha : x = (edge q T typ w).1
      · have ht : walk q T typ (edge q T typ w).2 y ws = true := by simpa [walk, hv, ha] using h
        rw [ha]
        exact hR.trans (hEdge w hv) (ih _ _ ht)
      · by_cases hb : x = (edge q T typ w).2
        · have ht : walk q T typ (edge q T typ w).1 y ws = true := by
            simp only [walk, hv, if_true, beq_iff_eq, if_neg ha, if_pos hb] at h
            exact h
          rw [hb]
          exact hR.trans (hR.symm (hEdge w hv)) (ih _ _ ht)
        · simp [walk,hv,ha,hb] at h
    · simp [walk,hv] at h
def sortedComps : Nat → Nat → Nat → List (List Nat)
 | 0,n,_ => if n == 0 then [[]] else []
 | q+1,n,lo => (List.range (n/(q+1)+1)).flatMap (fun i =>
   if lo ≤ i then (sortedComps q (n-i) i).map (fun xs => i::xs) else [])
theorem lower_sum (x : Nat) (xs : List Nat) (h : ∀ y ∈ xs, x≤y) : xs.length*x≤xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp [Nat.add_mul]
    omega
theorem sortedComps_cover (xs : List Nat) (lo : Nat)
    (hlo : ∀ x ∈ xs, lo ≤ x) (hord : xs.Pairwise (· ≤ ·)) : xs ∈ sortedComps xs.length xs.sum lo := by
 induction xs generalizing lo with
 | nil => simp [sortedComps]
 | cons x xs ih =>
   have hx : lo ≤ x := hlo x (by simp)
   have horder := List.pairwise_cons.mp hord
   have htail := ih x horder.1 horder.2
   have hsum := lower_sum x xs horder.1
   simp only [List.length_cons,List.sum_cons,sortedComps,List.mem_flatMap,List.mem_range]
   refine ⟨x,?_,?_⟩
   · have hmul : x*(xs.length+1) ≤ x+xs.sum := by rw [Nat.mul_add,Nat.mul_one,Nat.mul_comm x xs.length]; omega
     have hd := (Nat.le_div_iff_mul_le (by omega : 0 < xs.length+1)).mpr hmul
     omega
   · rw [if_pos hx]
     apply List.mem_map.mpr
     exact ⟨xs,by simpa using htail,rfl⟩
def placements (q : Nat) : Nat → List (List Nat)
 | 0 => [[]]
 | n+1 => (List.range (q+1)).flatMap (fun i => (placements q n).map (fun xs => i::xs))
theorem placements_cover (q : Nat) (xs : List Nat) (h : ∀ x ∈ xs, x ≤ q) : xs ∈ placements q xs.length := by
 induction xs with
 | nil => simp [placements]
 | cons x xs ih =>
   simp only [List.length_cons,placements,List.mem_flatMap,List.mem_range,List.mem_map]
   exact ⟨x,by have := h x (by simp); omega,xs,ih (fun y hy => h y (by simp [hy])),rfl⟩
def bad (q typ : Nat) (boundary : Bool) (c : List Nat) : Bool :=
 boundary && ([2,4,5] : List Nat).contains typ &&
 (c == List.replicate (q-1) 2 ++ [3] || c == [1] ++ List.replicate (q-2) 2 ++ [4])
def states (q T typ : Nat) (boundary : Bool) : List State :=
 ((sortedComps q T 1).filter (fun c => !bad q typ boundary c)).flatMap
  (fun c => ((placements q (r typ)).map (fun s => (c,s))).filter (good q))
theorem states_cover {q T typ : Nat} {boundary : Bool} (c s : List Nat)
    (hc : c.length=q) (hs : c.sum=T) (hp : ∀ x ∈ c, 0<x) (ho : c.Pairwise (· ≤ ·))
    (hb : bad q typ boundary c = false) (hsl : s.length=r typ) (hsp : ∀ i ∈ s,i≤q)
    (hg : good q (c,s) = true) : (c,s) ∈ states q T typ boundary := by
  have h1 := sortedComps_cover c 1 (fun x hx => hp x hx) ho
  rw [hc,hs] at h1
  have h2 := placements_cover q s hsp
  rw [hsl] at h2
  simp only [states,List.mem_flatMap,List.mem_filter,List.mem_map,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true]
  have hb' : (!bad q typ boundary c) = true := by simp [hb]
  exact ⟨c,⟨h1,hb'⟩,⟨s,h2,rfl⟩,hg⟩
def checkPaths (q T typ : Nat) : List State → List (List Nat) → Bool
 | [],[] => true
 | s::ss,w::ws => walk q T typ (false,s) (true,s) w && checkPaths q T typ ss ws
 | _,_ => false
theorem checkPaths_sound {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {q T typ : Nat} (hEdge : ∀ w, valid q T typ w = true → R (edge q T typ w).1 (edge q T typ w).2)
    {ss : List State} {ws : List (List Nat)} (h : checkPaths q T typ ss ws = true)
    {s : State} (hm : s ∈ ss) : R (false,s) (true,s) := by
  induction ss generalizing ws with
  | nil => simp at hm
  | cons s' ss ih =>
    cases ws with
    | nil => simp [checkPaths] at h
    | cons w ws =>
      have hh : walk q T typ (false,s') (true,s') w = true ∧ checkPaths q T typ ss ws = true := by simpa [checkPaths] using h
      simp only [List.mem_cons] at hm
      rcases hm with he | hm
      · subst s'
        exact walk_sound hR hEdge w _ _ hh.1
      · exact ih hh.2 hm
def coreData : List (List (List (List Nat))) := [[[[29], [30], [26]], [[19], [3], [26, 3, 25]], [[29, 19, 30], [27], [19], [28]], [[29, 7, 30], [7], [28], [20]], [[27, 28, 6, 19, 29], [7], [25, 6, 28], [26, 3, 25]], [[27, 22, 5, 25, 30], [7], [25, 5, 26], [26, 6, 28]], [[27, 21, 30], [23, 28, 10, 19, 29], [19, 10, 28], [21], [26]]], [[[200], [235]], [[200, 235, 169], [235, 7, 123]], [[227, 208, 119, 86, 231], [235, 169, 204], [116], [181, 7, 96]], [[235, 25, 132], [227, 22, 231], [132, 237, 23], [22]], [[116, 126, 21, 167, 128], [223, 126, 21, 167, 200, 127, 22, 17, 227], [128, 235, 25], [235, 128, 200, 127, 22]], [[116, 177, 11, 110, 132], [223, 25, 14, 113, 196, 177, 11, 110, 237], [128, 227, 17], [25, 223, 194, 220, 115]], [[197, 100, 129, 150, 237], [179, 48, 19, 61, 235], [116, 173, 231, 210, 156], [185, 75, 114, 34, 154], [223, 181, 210], [176, 144, 57, 167, 128], [200, 145, 58, 195, 51], [61, 19, 48]]], [[[14931], [16210]], [[14931, 16289, 14861], [16210, 16289, 16137]], [[16019, 16225, 10579, 10503, 16028], [16338, 13582, 15004], [16289, 16137, 16216], [10575], [16146, 5134, 10780]], [[16049, 15417, 15736], [16353, 14393, 14712], [16225, 9273, 16280], [14964, 16344, 13369], [5178]], [[16007, 12342, 16036, 10279, 15730], [16326, 12342, 16036, 15398, 14706], [16265, 8249, 10868, 10297, 9586], [14931, 16210, 5182], [16210, 10609, 10293, 9592, 10868]], [[16007, 16164, 5155, 10563, 10620], [16326, 15414, 15730, 12318, 15004], [16265, 14393, 15025, 12345, 13688], [10611, 16225, 13357], [16210, 13682, 15382, 15686, 10829]], [[16203, 13624, 14900, 183, 16308], [16155, 15576, 10259, 10311, 15089], [16206, 13618, 10996], [16158, 12406, 10993], [15950, 9528, 5170, 13762, 15028], [15902, 16272, 147, 10311, 16097], [15047, 183, 13756], [15911, 12518, 9714], [16326, 246, 13752], [13630, 12414, 10867], [16265, 16161, 16228], [16169, 8377, 5554], [14931, 15761, 12469], [16210, 5490, 4281]]], [[[1851404], [1945153]], [[1851404, 1949051, 1851271], [1945153, 1949051, 1945016]], [[1932779, 1948926, 1444529, 1444384, 1932795], [1951528, 1753773, 1854670], [1949152, 1941267, 1945290], [1444524], [1945028, 956273, 1460670]], [[1932851, 1931361, 1932110], [1951576, 1950086, 1950835], [1949176, 1943836, 1944585], [1851480, 1952285, 1846986], [956368]], [[1932759, 1843857, 1932805, 1443809, 1932102], [1951508, 1843857, 1932805, 1912558, 1853977], [1949132, 1937582, 1945330, 1943832, 1944577], [1851404, 1948902, 1425122], [1945153, 1444601, 1443856, 1363365, 1460855]], [[1932759, 1948805, 1425054, 1444504, 1444620], [1951508, 1950058, 1950803, 1750048, 1854670], [1949132, 1946957, 1948902, 1843857, 1757115], [1444604, 1948926, 1846946], [1945153, 1941428, 1940683, 957023, 1460771]], [[1948889, 469239, 1945480], [1948789, 484864, 1945476], [1952638, 469363, 1461230], [1952538, 484988, 1461226], [1952013, 1847610, 1929455, 1875333, 1855355], [1951913, 1931785, 1913040, 484744, 1952201], [1952017, 1847602, 1836105], [1951917, 1843982, 1836101], [1851759, 1406609, 1847870], [1932559, 1937932, 1910477], [1951508, 1719108, 1754240], [1945108, 1937858, 1457229], [1949132, 1406732, 1457235], [1948832, 1453607, 972978], [1851404, 1932151, 1844106], [1945153, 957103, 953616]]], [[[350358305], [362115616]], [[350358305, 362451529, 350358079], [362115616, 362451529, 362115385]], [[360723929, 362451313, 288164561, 288164315, 360723954], [362683480, 338265106, 350646258], [362457975, 361779723, 362123628], [288164555], [362115400, 215605186, 289891938]], [[360724069, 360721057, 360722568], [362683585, 362680573, 362682084], [362458045, 362455033, 362456544], [350358450, 362739432, 350347873], [215605360]], [[360723899, 350340092, 360723966, 288163091, 360722558], [362683450, 350340092, 360723966, 358706962, 350644862], [362457945, 362097368, 362115942, 361786329, 362122202], [350358305, 362451278, 288108788], [362115616, 288164701, 288163195, 277799316, 289892274]], [[360723899, 362451102, 288108653, 288164525, 288164730], [362683450, 362680498, 362682004, 338256070, 350646258], [362457945, 362454993, 362456499, 361770687, 362123628], [288164705, 362451313, 350347783], [362115616, 362106580, 362105074, 215606698, 289892119]], [[362451257, 284135885, 362442786], [362451077, 284182541, 362442781], [362777848, 354679756, 360763170], [362777668, 354726412, 360763165], [362731192, 344602060, 350685474], [362731012, 344648716, 350685469], [362740263, 354680151, 358757358], [362740083, 354726807, 358757353], [362459036, 362106434, 362069502], [362458856, 362097584, 362069497], [350359139, 288054767, 350349618], [360723539, 362424536, 360660782], [362683450, 338163310, 338266140], [362683090, 362611162, 289557041], [362457945, 361677897, 361780506], [362457585, 326499921, 338546234], [350358305, 360722629, 350340523], [362115616, 215606848, 215598445]]], [[[2643]], [[2643, 4001, 2573]], [[4050, 1294, 2716]], [[3761, 3129, 3448], [4065, 2105, 2424], [2676, 4056, 1081]], [[4038, 54, 2740, 2102, 2418]], [[4038, 3126, 3442, 30, 2716]], [[2639, 2505, 1478, 3858, 2716, 2412, 2804], [2591, 2264, 210, 3910, 2701, 2093, 2801], [3918, 1330, 2740, 3812, 3764], [3870, 118, 2737, 3809, 3761], [3719, 228, 1504, 1252, 225, 3873, 1388, 2460, 2804, 4020, 1468], [2615, 183, 1459], [1486, 1330, 1464], [3894, 246, 3538, 1394, 2105, 177, 1204, 122, 2674], [2451, 1379, 237, 2617, 2358]]], [[[288904]], [[288904, 386551, 288771]], [[389028, 191273, 292170]], [[370351, 368861, 369610], [389076, 387586, 388335], [288980, 389785, 284486]], [[389008, 281357, 289105, 193858, 291477]], [[389008, 387558, 388303, 187548, 292170]], [[386389, 388511, 97889, 78539, 382980], [386289, 387910, 414, 97264, 382976], [390138, 379263, 383008, 312858, 370980], [390038, 375538, 383028, 332228, 370976], [389517, 285102, 273605], [389417, 281482, 273601], [370259, 351634, 390382, 312982, 347985], [370059, 375432, 347977], [389008, 156608, 191740], [388808, 344308, 351153, 97853, 291601], [288904, 285279, 389701, 292851, 250358]]]]
def coreCheck (i typ : Nat) : Bool :=
 let (q,T,boundary) := cores[i]?.getD (0,0,false)
 checkPaths q T typ (states q T typ boundary) ((coreData[i]?.getD [])[typ]?.getD [])
theorem c00 : coreCheck 0 0 = true := by decide
theorem c01 : coreCheck 0 1 = true := by decide
theorem c02 : coreCheck 0 2 = true := by decide
theorem c03 : coreCheck 0 3 = true := by decide
theorem c04 : coreCheck 0 4 = true := by decide
theorem c05 : coreCheck 0 5 = true := by decide
theorem c06 : coreCheck 0 6 = true := by decide
theorem c10 : coreCheck 1 0 = true := by decide
theorem c11 : coreCheck 1 1 = true := by decide
theorem c12 : coreCheck 1 2 = true := by decide
theorem c13 : coreCheck 1 3 = true := by decide
theorem c14 : coreCheck 1 4 = true := by decide
theorem c15 : coreCheck 1 5 = true := by decide
theorem c16 : coreCheck 1 6 = true := by decide
theorem c20 : coreCheck 2 0 = true := by decide
theorem c21 : coreCheck 2 1 = true := by decide
theorem c22 : coreCheck 2 2 = true := by decide
theorem c23 : coreCheck 2 3 = true := by decide
theorem c24 : coreCheck 2 4 = true := by decide
theorem c25 : coreCheck 2 5 = true := by decide
theorem c26 : coreCheck 2 6 = true := by decide
theorem c30 : coreCheck 3 0 = true := by decide
theorem c31 : coreCheck 3 1 = true := by decide
theorem c32 : coreCheck 3 2 = true := by decide
theorem c33 : coreCheck 3 3 = true := by decide
theorem c34 : coreCheck 3 4 = true := by decide
theorem c35 : coreCheck 3 5 = true := by decide
theorem c36 : coreCheck 3 6 = true := by decide
theorem c40 : coreCheck 4 0 = true := by decide
theorem c41 : coreCheck 4 1 = true := by decide
theorem c42 : coreCheck 4 2 = true := by decide
theorem c43 : coreCheck 4 3 = true := by decide
theorem c44 : coreCheck 4 4 = true := by decide
theorem c45 : coreCheck 4 5 = true := by decide
theorem c46 : coreCheck 4 6 = true := by decide
theorem c50 : coreCheck 5 0 = true := by decide
theorem c51 : coreCheck 5 1 = true := by decide
theorem c52 : coreCheck 5 2 = true := by decide
theorem c53 : coreCheck 5 3 = true := by decide
theorem c54 : coreCheck 5 4 = true := by decide
theorem c55 : coreCheck 5 5 = true := by decide
theorem c56 : coreCheck 5 6 = true := by decide
theorem c60 : coreCheck 6 0 = true := by decide
theorem c61 : coreCheck 6 1 = true := by decide
theorem c62 : coreCheck 6 2 = true := by decide
theorem c63 : coreCheck 6 3 = true := by decide
theorem c64 : coreCheck 6 4 = true := by decide
theorem c65 : coreCheck 6 5 = true := by decide
theorem c66 : coreCheck 6 6 = true := by decide
theorem all_cores (i typ : Nat) (hi : i < 7) (ht : typ < 7) : coreCheck i typ = true := by
  have hi' : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 := by omega
  have ht' : typ = 0 ∨ typ = 1 ∨ typ = 2 ∨ typ = 3 ∨ typ = 4 ∨ typ = 5 ∨ typ = 6 := by omega
  rcases hi' with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rcases ht' with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact c00
  · exact c01
  · exact c02
  · exact c03
  · exact c04
  · exact c05
  · exact c06
  · exact c10
  · exact c11
  · exact c12
  · exact c13
  · exact c14
  · exact c15
  · exact c16
  · exact c20
  · exact c21
  · exact c22
  · exact c23
  · exact c24
  · exact c25
  · exact c26
  · exact c30
  · exact c31
  · exact c32
  · exact c33
  · exact c34
  · exact c35
  · exact c36
  · exact c40
  · exact c41
  · exact c42
  · exact c43
  · exact c44
  · exact c45
  · exact c46
  · exact c50
  · exact c51
  · exact c52
  · exact c53
  · exact c54
  · exact c55
  · exact c56
  · exact c60
  · exact c61
  · exact c62
  · exact c63
  · exact c64
  · exact c65
  · exact c66
theorem finite_alignment {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    (i typ : Nat) (hi : i < 7) (ht : typ < 7)
    (q T : Nat) (boundary : Bool) (hcore : cores[i]?.getD (0,0,false) = (q,T,boundary))
    (hEdge : ∀ w, valid q T typ w = true → R (edge q T typ w).1 (edge q T typ w).2)
    (s : State) (hm : s ∈ states q T typ boundary) : R (false,s) (true,s) := by
  have h := all_cores i typ hi ht
  unfold coreCheck at h
  rw [hcore] at h
  exact checkPaths_sound hR hEdge h hm
#print axioms walk_sound
#print axioms states_cover
#print axioms all_cores
#print axioms finite_alignment
end Mixed32
