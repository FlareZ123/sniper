import Std

/- Exact finite path checks for the two exceptional ternary mixed-block cases.
   No native evaluator, external solver, or unverified component assertion. -/
namespace MixedTernary69
abbrev Content := Nat × Nat × Nat
abbrev Vertex := Bool × Content
abbrev Pairing := List (Nat × Nat)

def count (p : Pairing) (w i : Nat) (right : Bool) : Nat :=
  (p.zipIdx).foldl (fun s (uv,j) =>
    if w / 3^j % 3 = i then s + (if right then uv.2 else uv.1) else s) 0

def content (p : Pairing) (w : Nat) (right : Bool) : Content :=
  (count p w 0 right, count p w 1 right, count p w 2 right)

def edge (p : Pairing) (w : Nat) : Vertex × Vertex :=
  ((false, content p w false), (true, content p w true))

def good (c : Content) : Bool :=
  decide (0 < c.1 ∧ 0 < c.2.1 ∧ 0 < c.2.2 ∧
    ((c.1 ≠ 1 ∧ c.2.1 ≠ 1) ∨ (c.1 ≠ 1 ∧ c.2.2 ≠ 1) ∨
      (c.2.1 ≠ 1 ∧ c.2.2 ≠ 1)))

def valid (p : Pairing) (w : Nat) : Bool :=
  decide (w < 3^p.length) && good (edge p w).1.2 && good (edge p w).2.2

def walk (p : Pairing) (x y : Vertex) : List Nat → Bool
  | [] => decide (x = y)
  | w :: ws => if valid p w then
      if x = (edge p w).1 then walk p (edge p w).2 y ws
      else if x = (edge p w).2 then walk p (edge p w).1 y ws
      else false
    else false

theorem walk_sound {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {p : Pairing} (hEdge : ∀ w, valid p w = true → R (edge p w).1 (edge p w).2)
    (ws : List Nat) (x y : Vertex) (h : walk p x y ws = true) : R x y := by
  induction ws generalizing x y with
  | nil =>
    simp [walk] at h
    subst y
    exact hR.refl _
  | cons w ws ih =>
    by_cases hv : valid p w = true
    · by_cases ha : x = (edge p w).1
      · have ht : walk p (edge p w).2 y ws = true := by simpa [walk, hv, ha] using h
        rw [ha]
        exact hR.trans (hEdge w hv) (ih _ _ ht)
      · by_cases hb : x = (edge p w).2
        · have ht : walk p (edge p w).1 y ws = true := by
            simp only [walk, if_pos hv, if_neg ha, if_pos hb] at h
            exact h
          rw [hb]
          exact hR.trans (hR.symm (hEdge w hv)) (ih _ _ ht)
        · simp [walk, hv, ha, hb] at h
    · simp [walk, hv] at h

def checkPaths (p : Pairing) : List (Vertex × Vertex) → List (List Nat) → Bool
  | [], [] => true
  | (x,y) :: qs, w :: ws => walk p x y w && checkPaths p qs ws
  | _, _ => false

theorem checkPaths_sound {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {p : Pairing} (hEdge : ∀ w, valid p w = true → R (edge p w).1 (edge p w).2)
    {qs : List (Vertex × Vertex)} {ws : List (List Nat)}
    (h : checkPaths p qs ws = true) {x y : Vertex} (hm : (x,y) ∈ qs) : R x y := by
  induction qs generalizing ws with
  | nil => simp at hm
  | cons q qs ih =>
    cases ws with
    | nil => simp [checkPaths] at h
    | cons w ws =>
      rcases q with ⟨a,b⟩
      have hh : walk p a b w = true ∧ checkPaths p qs ws = true := by
        simpa [checkPaths] using h
      simp only [List.mem_cons] at hm
      rcases hm with he | hm
      · cases he
        exact walk_sound hR hEdge w _ _ hh.1
      · exact ih hh.2 hm

def alignPairs (cs : List Content) : List (Vertex × Vertex) :=
  cs.map fun c => ((false,c),(true,c))

def checkCases (cs : List Content) : List Pairing → List (List (List Nat)) → Bool
  | [], [] => true
  | p :: ps, w :: ws => checkPaths p (alignPairs cs) w && checkCases cs ps ws
  | _, _ => false

theorem checkCases_sound {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {p : Pairing} (hEdge : ∀ w, valid p w = true → R (edge p w).1 (edge p w).2)
    {cs : List Content} {ps : List Pairing} {ws : List (List (List Nat))}
    (h : checkCases cs ps ws = true) (hp : p ∈ ps) {c : Content} (hc : c ∈ cs) :
    R (false,c) (true,c) := by
  induction ps generalizing ws with
  | nil => simp at hp
  | cons p' ps ih =>
    cases ws with
    | nil => simp [checkCases] at h
    | cons w ws =>
      have hh : checkPaths p' (alignPairs cs) w = true ∧ checkCases cs ps ws = true := by
        simpa [checkCases] using h
      simp only [List.mem_cons] at hp
      rcases hp with he | hp
      · subst p'
        apply checkPaths_sound hR hEdge hh.1
        exact List.mem_map.mpr ⟨c,hc,rfl⟩
      · exact ih hh.2 hp

def pairings (a b m : Nat) : List Pairing := [
  [(a,a),(b,b)] ++ List.replicate m (1,1),
  [(a,b),(b,a)] ++ List.replicate m (1,1),
  [(a,1),(1,a),(b,b)] ++ List.replicate (m-1) (1,1),
  [(b,1),(1,b),(a,a)] ++ List.replicate (m-1) (1,1),
  [(a,b),(b,1),(1,a)] ++ List.replicate (m-1) (1,1),
  [(a,1),(b,a),(1,b)] ++ List.replicate (m-1) (1,1),
  [(a,1),(b,1),(1,a),(1,b)] ++ List.replicate (m-2) (1,1)]

def profiles8 : List Content := [(1,2,5),(1,3,4),(2,2,4),(2,3,3)]
def profiles13 : List Content := [(1,2,10),(1,3,9),(1,4,8),(1,5,7),(1,6,6),
  (2,2,9),(2,3,8),(2,4,7),(2,5,6),(3,3,7),(3,4,6),(3,5,5),(4,4,5)]

def cert8 : List (List (List Nat)) := [
 [[44],[50],[23],[14]],
 [[44],[79,44,77],[23,237,132],[14,156,123]],
 [[71],[44],[17],[14,66,42]],
 [[50,71,52],[71],[25,51,75],[17]],
 [[44,68,50],[50,128,59,35,227],[23,237,132],[14,38,237,47,65]],
 [[44,70,52],[50,43,115,221,44],[23,221,116],[14,66,48,220,115]],
 [[116,17,209],[50],[23,101,47],[14,172,46]]]

def cert13 : List (List (List Nat)) := [
 [[404],[377],[368],[401],[374],[134],[125],[158],[131],[77],[50],[41],[14]],
 [[404],[377],[368],[727,377,725],[374,724,376],[134],[125],[158,124,238,122,160],[241,125,239],[77,2181,1131],[50,1452,1104],[41,1209,1095],[14,480,366]],
 [[404],[377],[476],[395],[368],[134],[233],[152],[125],[71],[44],[41,67,43],[14,66,42]],
 [[404],[377],[724],[481],[400],[134],[131,157,133],[238],[157],[79,53,77],[76],[49],[22]],
 [[404],[377],[368,392,374],[401,1127,77,53,2171],[374,724,376],[134],[125,149,131],[230,130,148,124,238],[131,371,59,35,713],[77,2181,1131],[50,1452,1104],[41,119,2181,53,71],[14,714,366,64,46]],
 [[404],[377],[368,394,376],[401,367,1087,2165,395],[374,716,368],[134],[125,151,133],[230,130,148,122,232],[241,161,233,133,151],[77,2165,1115],[50,1436,1088],[41,67,49,1435,1087],[14,66,48,706,358]],
 [[404],[377,455,401],[698],[455],[374],[134,212,158],[125,685,397],[212],[131],[77,155,209],[50],[41,199,127],[14,172,46]]]

def specialPairing : Pairing := [(3,1),(2,1),(1,3),(1,2),(1,1)]
def specialTargets : List Vertex := [
 (false,(1,2,5)),(false,(1,3,4)),(false,(2,1,5)),(false,(2,3,3)),(false,(3,1,4)),(false,(3,2,3)),
 (true,(1,2,5)),(true,(1,3,4)),(true,(2,1,5)),(true,(2,3,3)),(true,(3,1,4)),(true,(3,2,3))]
def specialPaths : List (List Nat) := [[],[98,176],[116,17],[221,25],[116,173],[44,204],
 [116,17,209],[44,200,128],[185],[44,147,46],[221],[44,145,22]]
def specialAnchor : Vertex := (false,(1,2,5))

theorem cert8_ok : checkCases profiles8 (pairings 3 2 3) cert8 = true := by decide
theorem cert13_ok : checkCases profiles13 (pairings 5 3 5) cert13 = true := by decide
theorem special_ok : checkPaths specialPairing (specialTargets.map (fun v => (specialAnchor,v))) specialPaths = true := by decide

-- All positive, nonspecial sorted triples of the exceptional arities, not a sampled list.
theorem profiles8_cover (x y z : Fin 9) :
    x.val ≤ y.val → y.val ≤ z.val → x.val+y.val+z.val=8 →
    good (x.val,y.val,z.val) = true → (x.val,y.val,z.val) ∈ profiles8 := by
  intro hxy hyz hsum hg
  simp [good] at hg
  simp [profiles8]
  omega

theorem profiles13_cover (x y z : Fin 14) :
    x.val ≤ y.val → y.val ≤ z.val → x.val+y.val+z.val=13 →
    good (x.val,y.val,z.val) = true → (x.val,y.val,z.val) ∈ profiles13 := by
  intro hxy hyz hsum hg
  simp [good] at hg
  have hx : x.val = 1 ∨ x.val = 2 ∨ x.val = 3 ∨ x.val = 4 := by omega
  rcases hx with hx | hx | hx | hx
  all_goals simp [profiles13, hx]
  all_goals omega

theorem exceptional8 {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {p : Pairing} (hp : p ∈ pairings 3 2 3)
    (hEdge : ∀ w, valid p w = true → R (edge p w).1 (edge p w).2)
    {c : Content} (hc : c ∈ profiles8) : R (false,c) (true,c) :=
  checkCases_sound hR hEdge cert8_ok hp hc

theorem exceptional13 {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {p : Pairing} (hp : p ∈ pairings 5 3 5)
    (hEdge : ∀ w, valid p w = true → R (edge p w).1 (edge p w).2)
    {c : Content} (hc : c ∈ profiles13) : R (false,c) (true,c) :=
  checkCases_sound hR hEdge cert13_ok hp hc

theorem exceptionalSpecial {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    (hEdge : ∀ w, valid specialPairing w = true → R (edge specialPairing w).1 (edge specialPairing w).2)
    {v : Vertex} (hv : v ∈ specialTargets) : R specialAnchor v :=
  checkPaths_sound hR hEdge special_ok (List.mem_map.mpr ⟨v,hv,rfl⟩)

#print axioms walk_sound
#print axioms checkPaths_sound
#print axioms checkCases_sound
#print axioms cert8_ok
#print axioms cert13_ok
#print axioms special_ok
#print axioms profiles8_cover
#print axioms profiles13_cover
#print axioms exceptional8
#print axioms exceptional13
#print axioms exceptionalSpecial
end MixedTernary69
