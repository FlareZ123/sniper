import Std

namespace CompositePathRank67

/-- The scalar lower-width recurrence for proper paths. -/
def nextWidth (q r a : Nat) : Nat :=
  if r = 0 then 0 else q - 1 - min (q - 1) (q*a/r)

/-- 32 vertices: leaf 9, 14 vertices with budget 6, the switch
    with budget 10, 15 vertices with budget 7, and leaf 14. -/
def budgets : List Nat := [9] ++ List.replicate 14 6 ++ [10] ++ List.replicate 15 7 ++ [14]
def widthTrace : List Nat := [20] ++ List.replicate 14 20 ++ List.replicate 16 14

def traceWidths (q : Nat) (r : Nat) : List Nat → List Nat
  | [] => [r]
  | a::as => r :: traceWidths q (nextWidth q r a) as

theorem recurrence_passes :
    budgets.length = 32 ∧
    traceWidths 30 (30-1-9) (List.replicate 14 6 ++ [10] ++ List.replicate 15 7) = widthTrace ∧
    widthTrace.length = 31 ∧
    nextWidth 30 20 6 = 20 ∧ nextWidth 30 20 10 = 14 ∧ nextWidth 30 14 7 = 14 ∧
    20*9 = 30*6 ∧ 20*15 = 30*10 ∧ 14*15 = 30*7 := by decide +kernel

/-- Consequence of nested row spaces: dimension never decreases, and
    equality at a step is possible only if the new trace equals the dimension. -/
theorem dimension_progress (u v t : Nat) (hm : u ≤ v)
    (hs : u = v → v = t) (hk : k ≤ u) (ht : t ≠ k) : k+1 ≤ v := by
  by_cases h : k+1 ≤ v
  · exact h
  · have huv : u = v := by omega
    have hv := hs huv
    omega

/-- The rank obstruction uses the full dimension 30; no claim about
    actual game-to-matrix or linear algebra is needed by this scalar lemma. -/
theorem rank_chain_impossible (D : Nat → Nat)
    (base : 1 ≤ D 0)
    (upper : ∀ i, i ≤ 30 → D i ≤ 30)
    (mono : ∀ i, i < 30 → D i ≤ D (i+1))
    (stable : ∀ i, i < 30 → D i = D (i+1) →
       D (i+1) = if i+1 < 15 then 20 else 14) : False := by
  have h : ∀ i, i ≤ 30 → i+1 ≤ D i := by
    intro i hi
    induction i with
    | zero => exact base
    | succ i ih =>
      have hi' : i < 30 := by omega
      have hk := ih (by omega)
      apply dimension_progress (D i) (D (i+1)) (if i+1 < 15 then 20 else 14) (mono i hi') (stable i hi') hk
      split <;> omega
  have h31 := h 30 (by omega)
  have h30 := upper 30 (by omega)
  omega

/-- An infinite family of tight descending-width examples, q=36k+30.
    These identities prove all three exact transition equalities. -/
theorem infinite_family_tight (k : Nat) :
    let q := 36*k+30
    let r := 24*k+20
    let t := 18*k+14
    let d := 12*k+9
    let e := 18*k+15
    let a := 8*k+6
    let b := 12*k+10
    let c := 9*k+7
    r*d=q*a ∧ r*e=q*b ∧ t*e=q*c ∧
      r+d=q-1 ∧ t+e=q-1 ∧ 0<t ∧ t<r ∧ r<q-1 := by
  dsimp
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  omega

#print axioms recurrence_passes
#print axioms dimension_progress
#print axioms rank_chain_impossible
#print axioms infinite_family_tight
end CompositePathRank67
