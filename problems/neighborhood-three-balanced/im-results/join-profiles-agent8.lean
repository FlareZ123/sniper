import Std

structure Profile where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def Profile.total (x : Profile) : Nat := x.a + x.b + x.c

def Profile.equal (x : Profile) : Bool := x.a == x.b && x.b == x.c

def triples (n : Nat) : List Profile :=
  (List.range (n+1)).flatMap fun a =>
    (List.range (n-a+1)).map fun b => ⟨a,b,n-a-b⟩

theorem mem_triples (x : Profile) : x ∈ triples x.total := by
  rcases x with ⟨a,b,c⟩
  simp only [triples, Profile.total, List.mem_flatMap, List.mem_range, List.mem_map]
  refine ⟨a, by omega, b, by omega, ?_⟩
  congr 1 <;> omega

def feasible (x y : Profile) : Bool :=
  let za : Int := (x.a : Int) + y.a
  let zb : Int := (x.b : Int) + y.b
  let zc : Int := (x.c : Int) + y.c
  let l : Int := max (max y.a y.b) y.c
  let ha := min (min (za-1) zb) zc
  let hb := min (min za (zb-1)) zc
  let hc := min (min za zb) (zc-1)
  let d1 : Int := (x.b : Int)*y.a - (x.a : Int)*y.b
  let d2 : Int := (x.c : Int)*y.a - (x.a : Int)*y.c
  (d1-d2 == (x.b : Int)*y.c - (x.c : Int)*y.b) &&
  (List.range (x.a*(x.total+y.total)+1)).any fun a =>
    let t0 : Int := a
    let t1 := t0+d1
    let t2 := t0+d2
    decide ((x.a : Int)*l ≤ t0 ∧ t0 ≤ (x.a : Int)*ha ∧
            (x.b : Int)*l ≤ t1 ∧ t1 ≤ (x.b : Int)*hb ∧
            (x.c : Int)*l ≤ t2 ∧ t2 ≤ (x.c : Int)*hc ∧
            (t0-(x.a : Int)*y.a)%2 = 0 ∧
            (t1-(x.b : Int)*y.b)%2 = 0 ∧
            (t2-(x.c : Int)*y.c)%2 = 0)

def goodPair (x y : Profile) : Bool :=
  x.equal || y.equal || !(feasible x y && feasible y x)

def check (N : Nat) : Bool :=
  (List.range (N+1)).all fun n =>
    (List.range (n+1)).all fun m =>
      (triples m).all fun x =>
        (triples (n-m)).all fun y =>
          (m==0) || (n==m) || goodPair x y

-- All natural count triples with positive total and total order <= 15.
-- No sorting or symmetry assumptions in this formal census.
theorem small_check : check 15 = true := by native_decide

-- Exact coverage of the computed list; no dropped count profiles.
theorem small_pairs (x y : Profile) (hx : 0 < x.total) (hy : 0 < y.total)
    (h : x.total+y.total ≤ 15) : goodPair x y = true := by
  have h0 := List.all_eq_true.mp small_check (x.total+y.total) (List.mem_range.mpr (by omega))
  have h1 := List.all_eq_true.mp h0 x.total (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 x (mem_triples x)
  have hm : x.total+y.total-x.total = y.total := by omega
  rw [hm] at h2
  have h3 := List.all_eq_true.mp h2 y (mem_triples y)
  have hn : x.total+y.total ≠ x.total := by omega
  simp [Nat.ne_of_gt hx, Nat.ne_of_gt hy] at h3
  exact h3

#print axioms small_check
#print axioms small_pairs
