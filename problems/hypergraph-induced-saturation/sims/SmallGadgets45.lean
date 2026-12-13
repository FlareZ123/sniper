import Std

/-! Independent finite-label certificates for the arity-three exceptional gadgets
    of Bonamy et al., Conjecture 8.5. -/
namespace SmallGadgets45
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def allMaps (m : Nat) : (n : Nat) → List (Fin n → Fin m)
  | 0 => [Fin.elim0]
  | n+1 => (List.finRange m).flatMap fun a => (allMaps m n).map fun f => Fin.cases a f

theorem allMaps_complete (m n : Nat) (f : Fin n → Fin m) : f ∈ allMaps m n := by
  induction n with
  | zero =>
    have he : f = Fin.elim0 := by funext i; exact Fin.elim0 i
    simp [allMaps,he]
  | succ n ih =>
    unfold allMaps
    apply List.mem_flatMap.mpr
    refine ⟨f 0,List.mem_finRange _,?_⟩
    apply List.mem_map.mpr
    refine ⟨fun i => f i.succ,ih _,?_⟩
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · simp
    · simp

def pairs (n : Nat) : List (Fin n × Fin n) :=
  (List.finRange n).flatMap fun i => ((List.finRange n).filter fun j => i < j).map fun j => (i,j)

def triples (n : Nat) : List (Fin n × Fin n × Fin n) :=
  (List.finRange n).flatMap fun i => (List.finRange n).flatMap fun j =>
    ((List.finRange n).filter fun k => i < j && j < k).map fun k => (i,j,k)

theorem pairs_complete {n : Nat} (i j : Fin n) (h : i < j) : (i,j) ∈ pairs n := by
  unfold pairs
  apply List.mem_flatMap.mpr
  refine ⟨i,List.mem_finRange _,?_⟩
  apply List.mem_map.mpr
  refine ⟨j,?_,rfl⟩
  simp [h,List.mem_finRange]

theorem triples_complete {n : Nat} (i j k : Fin n) (hij : i < j) (hjk : j < k) : (i,j,k) ∈ triples n := by
  unfold triples
  apply List.mem_flatMap.mpr
  refine ⟨i,List.mem_finRange _,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨j,List.mem_finRange _,?_⟩
  apply List.mem_map.mpr
  refine ⟨k,?_,rfl⟩
  simp [hij,hjk,List.mem_finRange]

abbrev Color3 (n : Nat) := Fin n → Fin n → Fin n → Bool

def distinct3 {n : Nat} (i j k : Fin n) : Bool := i != j && j != k && i != k

def rootOK {n m : Nat} (R : Fin m → Bool) (f : Fin n → Fin m) : Bool :=
  (pairs n).all fun (i,j) => f i != f j || !(R (f i))

def colorOK {n m : Nat} (H : Color3 n) (G : Color3 m) (f : Fin n → Fin m) : Bool :=
  (triples n).all fun (i,j,k) => H i j k == G (f i) (f j) (f k)

def badMap {n m : Nat} (H : Color3 n) (G : Color3 m) (R : Fin m → Bool) (f : Fin n → Fin m) : Bool :=
  rootOK R f && colorOK H G f

def noMap {n m : Nat} (H : Color3 n) (G : Color3 m) (R : Fin m → Bool) : Bool :=
  (allMaps m n).all fun f => !(badMap H G R f)

-- A genuine induced embedding into infinite labeled bags yields such a map:
-- singleton root labels may not repeat, and every triple has the target color.
theorem noMap_sound {n m : Nat} (H : Color3 n) (G : Color3 m) (R : Fin m → Bool)
    (hc : noMap H G R = true) :
    ¬ ∃ f : Fin n → Fin m,
      (∀ i j, i < j → f i = f j → R (f i) = false) ∧
      (∀ i j k, i < j → j < k → H i j k = G (f i) (f j) (f k)) := by
  intro ⟨f,hr,hc'⟩
  have h := List.all_eq_true.mp hc f (allMaps_complete m n f)
  have hroot : rootOK R f = true := by
    apply List.all_eq_true.mpr
    intro p hp
    rcases p with ⟨i,j⟩
    have hij : i < j := by
      unfold pairs at hp
      obtain ⟨a,_,ha⟩ := List.mem_flatMap.mp hp
      obtain ⟨b,hb,he⟩ := List.mem_map.mp ha
      have hab : a < b := by simpa using (List.mem_filter.mp hb).2
      have h1 : a = i := congrArg Prod.fst he
      have h2 : b = j := congrArg Prod.snd he
      rwa [h1,h2] at hab
    by_cases he : f i = f j
    · have hfalse := hr i j hij he
      rw [he] at hfalse
      simp [he,hfalse]
    · simp [he]
  have hcolor : colorOK H G f = true := by
    apply List.all_eq_true.mpr
    intro p hp
    rcases p with ⟨i,j,k⟩
    have hh : i < j ∧ j < k := by
      unfold triples at hp
      obtain ⟨a,_,ha⟩ := List.mem_flatMap.mp hp
      obtain ⟨b,_,hb⟩ := List.mem_flatMap.mp ha
      obtain ⟨c,hc,he⟩ := List.mem_map.mp hb
      have habc : a < b ∧ b < c := by simpa using (List.mem_filter.mp hc).2
      have h1 : a = i := congrArg Prod.fst he
      have h2 : b = j := congrArg (fun p => p.2.1) he
      have h3 : c = k := congrArg (fun p => p.2.2) he
      rwa [h1,h2,h3] at habc
    simp [hc' i j k hh.1 hh.2]
  simp [badMap,hroot,hcolor] at h

-- Unordered triples: any order of the three arguments is allowed.
def has {n : Nat} (a i j k : Fin n) : Bool := a == i || a == j || a == k

def pairIn {n : Nat} (a b i j k : Fin n) : Bool := has a i j k && has b i j k

def inRoot {n : Nat} (rs : List (Fin n)) (x : Fin n) : Bool := rs.contains x

def toggle {n : Nat} (H rep : Color3 n) (rs : List (Fin n)) : Color3 n := fun i j k =>
  if distinct3 i j k then
    if inRoot rs i && inRoot rs j && inRoot rs k then !(H i j k) else H i j k
  else rep i j k

def zero {n : Nat} : Color3 n := fun _ _ _ => false

def one {n : Nat} : Color3 n := fun _ _ _ => true

-- Five-vertex cases.  Labels 0,1 are the zero pair; labels 2,3,4 the
-- universal-shadow set. Bits 0,1,2 correspond to pairs 23,24,34.
def H5 (a b : Nat) : Color3 5 := fun i j k =>
  if pairIn 0 1 i j k then false
  else if !has 0 i j k && !has 1 i j k then true
  else
    let row := if has 0 i j k then a else b
    let ix := if pairIn 2 3 i j k then 0 else if pairIn 2 4 i j k then 1 else 2
    row.testBit ix

-- Complemented pair-star repeat rule for roots 0,1,2: the old edge
-- rule has exactly two vertices in one new leaf bag and a center root.
def compStarRepeat : Color3 5 := fun i j k =>
  let leaf (x : Fin 5) := x == 3 || x == 4
  let center (x : Fin 5) := x == 0 || x == 1
  !((i == j && leaf i && center k) || (i == k && leaf i && center j) || (j == k && leaf j && center i))

-- Three-edge four-vertex guard, with absent triple 1,2,3.
def guard : Color3 4 := fun i j k => has 0 i j k

def checked (a b : Nat) (rs : List (Fin 5)) (rep : Color3 5) : Bool :=
  noMap (H5 a b) (toggle (H5 a b) rep rs) (inRoot rs)

theorem five_33_delete : checked 7 7 [2,3,4] zero = true := by decide

theorem five_33_insert : checked 7 7 [0,1,2] compStarRepeat = true := by decide

theorem five_22diff_delete : checked 3 5 [2,3,4] zero = true := by decide

theorem five_22diff_insert : checked 3 5 [0,1,4] zero = true := by decide

theorem five_22same_delete : checked 3 3 [2,3,4] zero = true := by decide

theorem five_22same_insert : checked 3 3 [0,3,4] one = true := by decide

theorem five_23_delete_guard : noMap guard (toggle (H5 3 7) zero [0,2,3]) (inRoot [0,2,3]) = true := by decide

theorem five_23_insert_guard : noMap guard (toggle (H5 3 7) zero [0,3,4]) (inRoot [0,3,4]) = true := by decide

-- Finite root-link tests for crossing-copy exclusion. The universal
-- shadow vertices must all occupy singleton roots by the gluing lemma.
def linkCount {n : Nat} (H : Color3 n) (rs : List (Fin n)) (x : Fin n) : Nat :=
  ((pairs n).filter fun (i,j) => inRoot rs i && inRoot rs j && H i j x).length

def shadowZero {n : Nat} (H : Color3 n) (x : Fin n) : Bool :=
  (List.finRange n).all fun y => x == y ||
    (List.finRange n).any fun z => distinct3 x y z && H x y z

def rootLinksExclude {n : Nat} (H G : Color3 n) (shadow rs : List (Fin n)) : Bool :=
  (shadow.all (shadowZero H)) &&
  ((List.finRange n).all fun x => inRoot rs x ||
    ((List.finRange n).all fun t => inRoot shadow t ||
      linkCount G rs x != linkCount H shadow t))

theorem five_33_cross_insert : rootLinksExclude (H5 7 7)
    (toggle (H5 7 7) compStarRepeat [0,1,2]) [2,3,4] [0,1,2] = true := by decide

theorem five_22diff_cross_insert : rootLinksExclude (H5 3 5)
    (toggle (H5 3 5) zero [0,1,4]) [2,3,4] [0,1,4] = true := by decide

theorem five_22same_cross_insert : rootLinksExclude (H5 3 3)
    (toggle (H5 3 3) one [0,3,4]) [2,3,4] [0,3,4] = true := by decide

def fiveDeleteCross (a b : Nat) : Bool :=
  ([2,3,4] : List (Fin 5)).all (shadowZero (H5 a b)) &&
    H5 a b 2 3 4 && !(toggle (H5 a b) zero [2,3,4] 2 3 4)

theorem five_cross_delete : (fiveDeleteCross 7 7 && fiveDeleteCross 3 5 && fiveDeleteCross 3 3) = true := by decide

theorem guard_shadow : (List.finRange 4).all (shadowZero guard) = true := by decide

-- Six-vertex residual: zero pairs 01,02; full pairs 34,35. Precisely
-- six remaining triples are unconstrained, hence 64 independent masks.
def H6 (mask : Nat) : Color3 6 := fun i j k =>
  if pairIn 0 1 i j k || pairIn 0 2 i j k then false
  else if pairIn 3 4 i j k || pairIn 3 5 i j k then true
  else
    let index := if has 0 i j k then 0
      else if pairIn 1 2 i j k then (if has 3 i j k then 1 else if has 4 i j k then 2 else 3)
      else if has 1 i j k then 4 else 5
    mask.testBit index

def sixCross (mask : Nat) : Bool :=
  let H := H6 mask
  let rs : List (Fin 6) := [0,1,2]
  let U : List (Fin 6) := [3,4,5]
  (U.all (shadowZero H)) && H 3 4 5 && !H 0 1 2 &&
    !(toggle H zero U 3 4 5) && rootLinksExclude H (toggle H one rs) U rs

theorem six_all_64_cross : (List.range 64).all sixCross = true := by decide

-- Ordered-bit construction for the remaining four-vertex two-edge type.
def bitNat (b : Bool) : Nat := if b then 1 else 0

theorem four_ordered_no_two (a b : Bool) : 3 * bitNat a + bitNat b ≠ 2 := by
  cases a <;> cases b <;> decide

theorem four_ordered_toggle (a : Bool) :
    3 * bitNat a + bitNat (!a) + bitNat (!a) - bitNat a = 2 := by
  cases a <;> decide

#print axioms allMaps_complete
#print axioms pairs_complete
#print axioms triples_complete
#print axioms noMap_sound
#print axioms five_33_delete
#print axioms five_33_insert
#print axioms five_22diff_delete
#print axioms five_22diff_insert
#print axioms five_22same_delete
#print axioms five_22same_insert
#print axioms five_23_delete_guard
#print axioms five_23_insert_guard
#print axioms five_33_cross_insert
#print axioms five_22diff_cross_insert
#print axioms five_22same_cross_insert
#print axioms five_cross_delete
#print axioms guard_shadow
#print axioms six_all_64_cross
#print axioms four_ordered_no_two
#print axioms four_ordered_toggle
end SmallGadgets45
