import Std

namespace ExactLowRadiusAgent19

/-- The sublists of exactly k entries. Every index choice occurs once in this
    recursive enumeration; when xs is nodup, choices also have distinct values. -/
def subsets : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => subsets (k+1) xs ++ (subsets k xs).map (List.cons x)

/-- The enumerator lists precisely the sublists of the indicated size. -/
theorem mem_subsets (xs ys : List α) (k : Nat) :
    ys ∈ subsets k xs ↔ ys.Sublist xs ∧ ys.length = k := by
  induction xs generalizing ys k with
  | nil =>
    cases k with
    | zero => simp [subsets, List.length_eq_zero_iff]
    | succ k =>
      simp [subsets]
      intro h
      simp [h]
  | cons x xs ih =>
    cases k with
    | zero =>
      simp [subsets, List.length_eq_zero_iff]
      intro h
      subst ys
      exact List.nil_sublist _
    | succ k =>
      constructor
      · intro h
        simp only [subsets, List.mem_append, List.mem_map] at h
        rcases h with h | ⟨zs, hz, rfl⟩
        · obtain ⟨hs,hl⟩ := (ih ys (k+1)).mp h
          exact ⟨hs.cons x,hl⟩
        · obtain ⟨hs,hl⟩ := (ih zs k).mp hz
          exact ⟨hs.cons_cons x, by simp [hl]⟩
      · rintro ⟨hs,hl⟩
        cases hs with
        | cons a hs =>
          exact List.mem_append.mpr (Or.inl ((ih ys (k+1)).mpr ⟨hs,hl⟩))
        | cons_cons a hs =>
          rename_i zs
          have hz : zs.length = k := by simpa using hl
          exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨zs,(ih zs k).mpr ⟨hs,hz⟩,rfl⟩))

-- Mapping a list by cons preserves nodup, since cons is injective.
theorem nodup_map_cons (x : α) (ls : List (List α)) (h : ls.Nodup) :
    (ls.map (List.cons x)).Nodup := by
  induction ls with
  | nil => simp
  | cons a as ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons, List.mem_map]
    refine ⟨?_,ih h.2⟩
    rintro ⟨b,hb,he⟩
    have heq := (List.cons.inj he).2
    subst b
    exact h.1 hb

/-- For distinct input members, the recursive index enumeration has no repeats. -/
theorem nodup_subsets (xs : List α) (k : Nat) (h : xs.Nodup) :
    (subsets k xs).Nodup := by
  induction xs generalizing k with
  | nil => cases k <;> simp [subsets]
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    cases k with
    | zero => simp [subsets]
    | succ k =>
      simp only [subsets, List.nodup_append]
      refine ⟨ih (k+1) h.2, nodup_map_cons x _ (ih k h.2), ?_⟩
      intro a ha b hb he
      rcases List.mem_map.mp hb with ⟨zs,hz,rfl⟩
      subst a
      have hs := ((mem_subsets xs (x::zs) (k+1)).mp ha).1
      exact h.1 (hs.subset (by simp))

/-- Exact s distinct sums in the cyclic group C_n.  The first nodup is the
    set condition; the second is uniqueness of the indexed subset sums;
    the last clause is coverage of the entire ambient group. -/
def perfectExact {n : Nat} [NeZero n] (s : Nat) (A : List (Fin n)) : Prop :=
  A.Nodup ∧ ((subsets s A).map List.sum).Nodup ∧
    ∀ x : Fin n, x ∈ (subsets s A).map List.sum

-- The actual existence examples, rather than a cardinality-only condition.
theorem c6_basis : perfectExact (n:=6) 2 [0,1,2,4] := by unfold perfectExact; decide
theorem c20_basis : perfectExact (n:=20) 3 [0,1,2,4,7,13] := by unfold perfectExact; decide

/-- Arithmetic coefficient of the kth power sum in e_3 once smaller moments
    have vanished, written without division (m(m-1) is even). -/
def momentCoeff2 (m k : Nat) : Int :=
  (Int.ofNat m) * (Int.ofNat m-1) - (Int.ofNat m)*2^k + 2*3^(k-1)

-- For p=7,11, every k in 2..p-2 is nonresonant at m=p+1.
def nonresonant (p : Nat) : Bool :=
  (List.range (p-1)).all (fun k => k<2 || momentCoeff2 (p+1) k % (Int.ofNat p) != 0)

example : nonresonant 7 = true := by decide
example : nonresonant 11 = true := by decide

-- These are the multiplicative cycles of 3/2 in F_7 and F_11.
def multCycle (p a : Nat) : List Nat :=
  (List.range (p-1)).map (fun k => a^k % p)

example : (List.range 6).all (fun k => (multCycle 7 5).contains (k+1)) = true := by decide
example : (List.range 10).all (fun k => (multCycle 11 7).contains (k+1)) = true := by decide

-- At order two, the only nonzero squared sums allowed by e_3=0 are 3m-2.
-- For m=8,10,12,14 they are nonsquares, so the sign populations balance.
def noNonzeroOrderTwo (m : Nat) : Bool :=
  (List.range (m+1)).all (fun x => x==0 || x*x != 3*m-2)
example : ([8,10,12,14] : List Nat).all noNonzeroOrderTwo = true := by decide
example : (List.range 10).filter (fun x => x*x==25) = [5] := by decide
example : (List.range 7).filter (fun x => x==0 || x*x==16) = [0,4] := by decide

-- A simple check of the prime/marginal choices in the nine surviving m cases.
example : ([6,7,8,9,10,11,12,13,14] : List Nat).all
    (fun m => m*(m-1)*(m-2) % 6 == 0) = true := by decide
example : (7*6*5/6) % (7*5) = 0 := by decide
example : (11*10*9/6) % (11*3) = 0 := by decide
example : (13*12*11/6) % (13*11) = 0 := by decide
example : (9*8*7/6) % (2*7*3) = 0 := by decide
example : (10*9*8/6) % (10*3) = 0 := by decide
example : (14*13*12/6) % (14*13) = 0 := by decide
example : Nat.gcd 3 10 = 1 ∧ Nat.gcd 3 14 = 1 ∧
          Nat.gcd 4 3 = 1 ∧ Nat.gcd 6 13 = 1 := by decide

/-- The power sums of an indexed list, and its elementary coefficients. -/
def ps (xs : List Int) (k : Nat) : Int := (xs.map (· ^ k)).sum

def es : List Int → Nat → Int
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, k+1 => es xs (k+1) + x * es xs k

theorem e1 (xs : List Int) : es xs 1 = ps xs 1 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [es,ps] at *; grind

theorem newton2 (xs : List Int) : 2*es xs 2 = ps xs 1 ^ 2 - ps xs 2 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have he := e1 xs
    simp only [es,ps,List.map_cons,List.sum_cons,Int.pow_one] at *
    grind

theorem newton3 (xs : List Int) : 6*es xs 3 =
    ps xs 1 ^ 3 - 3*ps xs 1*ps xs 2 + 2*ps xs 3 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have he := newton2 xs
    simp only [es,ps,List.map_cons,List.sum_cons,Int.pow_one] at *
    grind

-- Direct indexed incidence certificates in every quotient used by the proof.
-- The label list may contain repeated residues; its index list is nodup.
def incidence (n : Nat) (A : List Nat) (i y : Nat) : Nat :=
  ((subsets 2 ((List.range A.length).filter (· != i))).filter
    (fun js => ((js.map (fun j => A[j]!)).sum + A[i]!) % n == y)).length

def incidencesOK (n : Nat) (A : List Nat) (formula : Nat → Nat → Nat) : Bool :=
  (List.range A.length).all (fun i => (List.range n).all (fun y =>
    incidence n A i y == formula i y))

def primeFormula (p i y : Nat) : Nat :=
  (p-3)/2 + if (3*i)%p == y then 1 else 0

def extraFormula (p i y : Nat) : Nat :=
  let x := i%p
  (p-1)/2 + (if (3*x)%p == y then 1 else 0) - (if (2*x)%p == y then 1 else 0)

def evenFormula (p i y : Nat) : Nat :=
  p-1 + (if (3*i)%(2*p) == y then 1 else 0) - (if i%2==y%2 then 1 else 0)

set_option maxHeartbeats 10000000 in
example : incidencesOK 7 (List.range 7) (primeFormula 7) = true := by decide
set_option maxHeartbeats 10000000 in
example : incidencesOK 11 (List.range 11) (primeFormula 11) = true := by decide
set_option maxHeartbeats 10000000 in
example : incidencesOK 13 (List.range 13) (primeFormula 13) = true := by decide
set_option maxHeartbeats 10000000 in
example : incidencesOK 7 (List.range 7 ++ [0]) (extraFormula 7) = true := by decide
set_option maxHeartbeats 10000000 in
example : incidencesOK 11 (List.range 11 ++ [0]) (extraFormula 11) = true := by decide
set_option maxHeartbeats 10000000 in
example : incidencesOK 10 (List.range 10) (evenFormula 5) = true := by decide
set_option maxHeartbeats 10000000 in
example : incidencesOK 14 (List.range 14) (evenFormula 7) = true := by decide

#print axioms c6_basis
#print axioms c20_basis
#print axioms newton2
#print axioms newton3
#print axioms mem_subsets
#print axioms nodup_subsets
#print axioms perfectExact
end ExactLowRadiusAgent19
