import Std

namespace FanReview13
abbrev C := Fin 7
-- Five-vertex fan: hub x, path a-b-c-d.  Use the literal A9 tables,
-- but decode the hub by the first missed allowed color without normalization.
def B : Array Nat := #[6,5,5,2,6,3, 4,5,5,3,6,3, 4,1,4,2,6,1,
  6,1,5,3,6,3, 4,1,4,2,2,3, 4,1,5,2,2,1]
def D : Array Nat := #[4,3,4,3,3,3, 6,1,6,6,6,1, 2,5,1,2,2,2,
  5,5,5,6,2,5, 6,1,1,1,6,1, 4,4,4,3,4,3]
def get (T : Array Nat) (u v : C) : C :=
  ⟨T[((u.val-1)*6+(v.val-1))]! % 7, Nat.mod_lt _ (by decide)⟩
def aRule (x b : C) : C := x + 2*(b-x)
def bRule (x a c : C) : C := x + get B (a-x) (c-x)
def cRule (x b d : C) : C := x + get D (b-x) (d-x)
def dRule (x c : C) : C := x + 5*(c-x)
def allowed (x a b c d : C) : Bool := x != a && x != b && x != c && x != d
def rimProper (a b c d : C) : Bool := a != b && b != c && c != d
def rimMiss (x a b c d : C) : Bool := aRule x b != a && bRule x a c != b &&
  cRule x b d != c && dRule x c != d
def bad (x a b c d : C) : Bool := allowed x a b c d && rimMiss x a b c d
def hubRule (a b c d : C) : C :=
  ((List.finRange 7).find? fun x => bad x a b c d).getD 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_winning : ∀ x a b c d : C,
    rimProper a b c d = true → allowed x a b c d = true →
    rimMiss x a b c d = false ∨ hubRule a b c d = x := by decide
#print axioms all_winning
end FanReview13

namespace FanGame13
-- A strategy's domain is exactly the ordered colors of the neighbors.
structure Strategy (q : Nat) where
  a : Fin q → Fin q → Fin q
  b : Fin q → Fin q → Fin q → Fin q
  c : Fin q → Fin q → Fin q → Fin q
  d : Fin q → Fin q → Fin q
  hub : Fin q → Fin q → Fin q → Fin q → Fin q

def Proper {q : Nat} (x a b c d : Fin q) : Prop :=
  x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d ∧ a ≠ b ∧ b ≠ c ∧ c ≠ d

def Wins {q : Nat} (s : Strategy q) : Prop := ∀ x a b c d : Fin q,
  Proper x a b c d →
  s.a x b = a ∨ s.b x a c = b ∨ s.c x b d = c ∨ s.d x c = d ∨ s.hub a b c d = x

def HasWin (q : Nat) : Prop := ∃ s : Strategy q, Wins s

def s7 : Strategy 7 := ⟨FanReview13.aRule,FanReview13.bRule,FanReview13.cRule,
  FanReview13.dRule,FanReview13.hubRule⟩
theorem seven : HasWin 7 := by
  refine ⟨s7, ?_⟩
  intro x a b c d hp
  rcases hp with ⟨ha,hb,hc,hd,hab,hbc,hcd⟩
  have h1 : FanReview13.rimProper a b c d = true := by simp [FanReview13.rimProper,hab,hbc,hcd]
  have h2 : FanReview13.allowed x a b c d = true := by simp [FanReview13.allowed,ha,hb,hc,hd]
  have h := FanReview13.all_winning x a b c d h1 h2
  simp [FanReview13.rimMiss] at h
  simp [s7]
  rcases h with h | h
  · by_cases hA : FanReview13.aRule x b = a
    · exact Or.inl hA
    by_cases hB : FanReview13.bRule x a c = b
    · exact Or.inr (Or.inl hB)
    by_cases hC : FanReview13.cRule x b d = c
    · exact Or.inr (Or.inr (Or.inl hC))
    exact Or.inr (Or.inr (Or.inr (Or.inl (h hA hB hC))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))

abbrev C8 := Fin 8
abbrev Tr := C8 × C8 × C8

def pairs : List (C8 × C8) := (List.finRange 8).flatMap fun x =>
  ((List.finRange 8).filter (· != x)).map fun y => (x,y)
def triples : List Tr := pairs.flatMap fun (x,a) =>
  ((List.finRange 8).filter fun b => b != x && b != a).map fun b => (x,a,b)

theorem memPairs (x y : C8) : (x,y) ∈ pairs ↔ x ≠ y := by
  simp [pairs,List.mem_flatMap,List.mem_map,List.mem_filter,List.mem_finRange,ne_comm]
theorem memTriples (x a b : C8) : (x,a,b) ∈ triples ↔ x ≠ a ∧ x ≠ b ∧ a ≠ b := by
  simp [triples,List.mem_flatMap,List.mem_map,List.mem_filter,List.mem_finRange,memPairs]
  constructor
  · rintro ⟨u,v,huv,w,⟨hwu,hwv⟩,rfl,rfl,rfl⟩
    exact ⟨huv,Ne.symm hwu,Ne.symm hwv⟩
  · rintro ⟨hxa,hxb,hab⟩
    exact ⟨x,a,hxa,b,⟨Ne.symm hxb,Ne.symm hab⟩,rfl,rfl,rfl⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tripNodup : triples.Nodup := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tripLen : triples.length = 336 := by decide
theorem pairLen : pairs.length = 56 := by decide

def covered (s : Strategy 8) : List Tr :=
  (pairs.map fun (x,b) => (x,s.a x b,b)) ++
  (pairs.map fun (x,a) => (x,a,s.b x a a)) ++
  (pairs.map fun (x,b) => (x,s.c x b b,b)) ++
  (pairs.map fun (x,a) => (x,a,s.d x a)) ++
  (pairs.map fun (a,b) => (s.hub a b a b,a,b))

theorem cover_of_win (s : Strategy 8) (hw : Wins s) : triples ⊆ covered s := by
  intro t ht
  obtain ⟨x,a,b⟩ := t
  obtain ⟨hxa,hxb,hab⟩ := (memTriples x a b).mp ht
  have h := hw x a b a b ⟨hxa,hxb,hxa,hxb,hab,Ne.symm hab,hab⟩
  simp only [covered,List.mem_append]
  rcases h with h | h | h | h | h
  · exact Or.inl (Or.inl (Or.inl (Or.inl (List.mem_map.mpr ⟨(x,b),(memPairs x b).mpr hxb,by simp [h]⟩))))
  · exact Or.inl (Or.inl (Or.inl (Or.inr (List.mem_map.mpr ⟨(x,a),(memPairs x a).mpr hxa,by simp [h]⟩))))
  · exact Or.inl (Or.inl (Or.inr (List.mem_map.mpr ⟨(x,b),(memPairs x b).mpr hxb,by simp [h]⟩)))
  · exact Or.inl (Or.inr (List.mem_map.mpr ⟨(x,a),(memPairs x a).mpr hxa,by simp [h]⟩))
  · exact Or.inr (List.mem_map.mpr ⟨(a,b),(memPairs a b).mpr hab,by simp [h]⟩)

theorem notEight : ¬ HasWin 8 := by
  rintro ⟨s,hs⟩
  have h := tripNodup.length_le_of_subset (cover_of_win s hs)
  simp [covered,tripLen,pairLen] at h

def inc (q : Nat) (hq : 8 ≤ q) (c : C8) : Fin q := ⟨c.val,by omega⟩
def ret {q : Nat} (c : Fin q) : C8 := ⟨c.val % 8,by omega⟩
theorem retInc (q : Nat) (hq : 8 ≤ q) (c : C8) : ret (inc q hq c) = c := by
  apply Fin.ext
  exact Nat.mod_eq_of_lt c.isLt
theorem incNe (q : Nat) (hq : 8 ≤ q) (a b : C8) (h : a ≠ b) : inc q hq a ≠ inc q hq b := by
  intro e
  apply h
  have he := congrArg (ret (q := q)) e
  simpa only [retInc] using he

def restrict8 {q : Nat} (hq : 8 ≤ q) (s : Strategy q) : Strategy 8 where
  a x b := ret (s.a (inc q hq x) (inc q hq b))
  b x a c := ret (s.b (inc q hq x) (inc q hq a) (inc q hq c))
  c x b d := ret (s.c (inc q hq x) (inc q hq b) (inc q hq d))
  d x c := ret (s.d (inc q hq x) (inc q hq c))
  hub a b c d := ret (s.hub (inc q hq a) (inc q hq b) (inc q hq c) (inc q hq d))

theorem restrictWins {q : Nat} (hq : 8 ≤ q) (s : Strategy q) (hs : Wins s) : Wins (restrict8 hq s) := by
  intro x a b c d hp
  rcases hp with ⟨ha,hb,hc,hd,hab,hbc,hcd⟩
  let i := inc q hq
  have h := hs (i x) (i a) (i b) (i c) (i d) ⟨incNe q hq _ _ ha,incNe q hq _ _ hb,
    incNe q hq _ _ hc,incNe q hq _ _ hd,incNe q hq _ _ hab,incNe q hq _ _ hbc,incNe q hq _ _ hcd⟩
  dsimp [i] at h
  simp only [restrict8]
  rcases h with h|h|h|h|h
  · left; rw [h,retInc]
  · right; left; rw [h,retInc]
  · right; right; left; rw [h,retInc]
  · right; right; right; left; rw [h,retInc]
  · right; right; right; right; rw [h,retInc]

theorem exactSeven : HasWin 7 ∧ ∀ q : Nat, 7 < q → ¬ HasWin q := by
  refine ⟨seven, ?_⟩
  intro q hq h
  obtain ⟨s,hs⟩ := h
  exact notEight ⟨restrict8 (by omega) s, restrictWins (by omega) s hs⟩
#print axioms seven
#print axioms notEight
#print axioms exactSeven
end FanGame13
