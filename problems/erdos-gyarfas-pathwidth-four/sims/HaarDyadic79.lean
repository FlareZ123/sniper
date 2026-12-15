import Std

namespace HaarDyadic79
abbrev Vec := Int × Int

def add (u v : Vec) : Vec := (u.1+v.1,u.2+v.2)
def sub (u v : Vec) : Vec := (u.1-v.1,u.2-v.2)
def neg (u : Vec) : Vec := (-u.1,-u.2)
def canon (u : Vec) : Vec := if u.1 < 0 || (u.1 == 0 && u.2 < 0) then neg u else u
def step (i : Nat) : Vec := if i=1 then (1,0) else if i=2 then (0,1) else (0,0)
def traceAux : List Nat → Bool → Vec → List (Bool × Vec)
  | [], b, v => [(b,v)]
  | i::is, b, v => (b,v)::traceAux is (!b) (if b then sub v (step i) else add v (step i))
def trace (w : List Nat) := traceAux w false (0,0)
def endpoint (w : List Nat) : Vec := ((trace w).getLast!).2
def pairs : List (Bool × Vec) → List Vec
  | [] => []
  | x::xs => (xs.filterMap fun y => if x.1 == y.1 then some (canon (sub x.2 y.2)) else none) ++ pairs xs

def collisions (w : List Nat) : List Vec := (pairs (trace w).dropLast).eraseDups

def Good (R : Vec → Prop) (w : List Nat) : Prop :=
  (w.length=4 ∨ w.length=8 ∨ w.length=16) ∧
  R (endpoint w) ∧ ∀ v ∈ collisions w, ¬ R v

/-- The finite word certificate works for an arbitrary subgroup predicate R of Z^2. -/
theorem dyadic_word (R : Vec → Prop) (h0 : R (0,0))
    (hs : ∀ u, R u → R (neg u))
    (hd : ∀ u v, R u → R v → R (sub u v))
    (h10 : ¬ R (1,0)) (h01 : ¬ R (0,1)) (h1m1 : ¬ R (1,-1)) :
    ∃ w, Good R w := by
  by_cases h20 : R (2,0)
  · refine ⟨[0,1,0,1], ?_⟩
    change (4=4 ∨ 4=8 ∨ 4=16) ∧ R (-2,0) ∧ ∀ v ∈ ([(1,0)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h20, by simp [h10]⟩
  by_cases h02 : R (0,2)
  · refine ⟨[0,2,0,2], ?_⟩
    change (4=4 ∨ 4=8 ∨ 4=16) ∧ R (0,-2) ∧ ∀ v ∈ ([(0,1)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h02, by simp [h01]⟩
  by_cases h11 : R (1,1)
  · refine ⟨[0,1,0,2], ?_⟩
    change (4=4 ∨ 4=8 ∨ 4=16) ∧ R (-1,-1) ∧ ∀ v ∈ ([(1,0)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h11, by simp [h10]⟩
  by_cases h1m2 : R (1,-2)
  · refine ⟨[0,2,1,2], ?_⟩
    change (4=4 ∨ 4=8 ∨ 4=16) ∧ R (1,-2) ∧ ∀ v ∈ ([(0,1),(1,-1)] : List Vec), ¬ R v
    exact ⟨by decide, h1m2, by simp [h01,h1m1]⟩
  by_cases h2m1 : R (2,-1)
  · refine ⟨[0,1,2,1], ?_⟩
    change (4=4 ∨ 4=8 ∨ 4=16) ∧ R (-2,1) ∧ ∀ v ∈ ([(1,0),(1,-1)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h2m1, by simp [h10,h1m1]⟩
  by_cases h2m2 : R (2,-2)
  · refine ⟨[1,2,1,2], ?_⟩
    change (4=4 ∨ 4=8 ∨ 4=16) ∧ R (2,-2) ∧ ∀ v ∈ ([(1,-1)] : List Vec), ¬ R v
    exact ⟨by decide, h2m2, by simp [h1m1]⟩
  by_cases h21 : R (2,1)
  · refine ⟨[0,1,2,1,0,2,0,2], ?_⟩
    change (8=4 ∨ 8=8 ∨ 8=16) ∧ R (-2,-1) ∧ ∀ v ∈ ([(1,0),(2,-1),(2,0),(1,-1),(1,1),(0,1)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h21, by simp [h10,h2m1,h20,h1m1,h11,h01]⟩
  by_cases h12 : R (1,2)
  · refine ⟨[0,1,0,1,0,2,1,2], ?_⟩
    change (8=4 ∨ 8=8 ∨ 8=16) ∧ R (-1,-2) ∧ ∀ v ∈ ([(1,0),(2,0),(2,1),(1,1),(0,1),(1,-1)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h12, by simp [h10,h20,h21,h11,h01,h1m1]⟩
  by_cases h3m1 : R (3,-1)
  · have h3m2 : ¬ R (3,-2) := fun h => h01 (hd (3,-1) (3,-2) h3m1 h)
    refine ⟨[0,1,2,1,2,1,0,2], ?_⟩
    change (8=4 ∨ 8=8 ∨ 8=16) ∧ R (-3,1) ∧ ∀ v ∈ ([(1,0),(2,-1),(3,-2),(1,-1),(2,-2)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h3m1, by simp [h10,h2m1,h3m2,h1m1,h2m2]⟩
  by_cases h30 : R (3,0)
  · refine ⟨[0,1,0,1,2,1,0,2], ?_⟩
    change (8=4 ∨ 8=8 ∨ 8=16) ∧ R (-3,0) ∧ ∀ v ∈ ([(1,0),(2,0),(3,-1),(2,-1),(1,-1)] : List Vec), ¬ R v
    exact ⟨by decide, hs _ h30, by simp [h10,h20,h3m1,h2m1,h1m1]⟩
  refine ⟨[0,1,0,1,0,1,2,0,1,0,2,0,1,2,1,2], ?_⟩
  change (16=4 ∨ 16=8 ∨ 16=16) ∧ R (0,0) ∧ ∀ v ∈ ([(1,0),(2,0),(3,0),(3,-1),(2,-1),(2,-2),(1,-1),(1,-2),(0,1),(0,2),(1,1),(1,2),(2,1)] : List Vec), ¬ R v
  exact ⟨by decide, h0, by simp [h10,h20,h30,h3m1,h2m1,h2m2,h1m1,h1m2,h01,h02,h11,h12,h21]⟩


def words : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => ([0,1,2] : List Nat).flatMap (fun x => (words n).map (fun w => x::w))
def cyclicNB (w : List Nat) : Bool :=
  (w.zip (w.drop 1 ++ w.take 1)).all (fun (x,y) => x != y)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_zero_voltage_short : ((words 4 ++ words 8).all
    (fun w => !(cyclicNB w && endpoint w == (0,0)))) = true := by decide

def hexNorm (u : Vec) : Nat := max (max u.1.natAbs u.2.natAbs) (u.1+u.2).natAbs
def ball (r : Nat) : List Vec :=
  ((List.range (2*r+1)).flatMap fun (i : Nat) => (List.range (2*r+1)).map fun (j : Nat) =>
    ((Int.ofNat i)-(Int.ofNat r),(Int.ofNat j)-(Int.ofNat r))).filter (fun u => hexNorm u ≤ r)
def shortRel (r : Nat) := (ball r).filter (fun u => u != (0,0))
def avoids19 (b : Int) : Bool := (shortRel 4).all (fun u => (u.1+b*u.2)%19 != 0)

theorem radius_two_count : (ball 2).length = 19 := by decide
theorem radius_four_count : (shortRel 4).length = 60 := by decide
theorem sharp19 : avoids19 8 = true := by decide
theorem classification19 : ((List.range 19).map Int.ofNat).filter avoids19 = [8,12] := by decide

#print axioms dyadic_word
#print axioms no_zero_voltage_short
#print axioms radius_two_count
#print axioms radius_four_count
#print axioms sharp19
#print axioms classification19
end HaarDyadic79
