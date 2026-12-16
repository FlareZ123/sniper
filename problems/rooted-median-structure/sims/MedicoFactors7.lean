import Std

/-! Simultaneous integral metric splitting: two factors with disjoint
unit-edge supports can be combined, and finite-support coordinate reset
constructs a point in the residual base fiber. The graph/lattice input
that supplies these hypotheses is analytic in the manuscript. -/
namespace MedicoFactors7

structure PMetric (V : Type) where
  d : V → V → Nat
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  tri : ∀ x y z, d x z ≤ d x y + d y z

variable {V : Type}

def Split (D A E : PMetric V) : Prop := ∀ x y, D.d x y = A.d x y + E.d x y

def Steps (D : PMetric V) : Prop := ∀ x y, 0 < D.d x y →
    ∃ z, D.d x z = 1 ∧ D.d z y + 1 = D.d x y

theorem zero_dist_same (D : PMetric V) (x y z : V) (h : D.d x y = 0) :
    D.d x z = D.d y z := by
  have t := D.tri x y z
  have u := D.tri y x z
  have s := D.symm y x
  omega

theorem split_add_between (D A E : PMetric V) (h : Split D A E)
    (x y z : V) (hb : D.d x z + D.d z y = D.d x y) :
    A.d x z + A.d z y = A.d x y ∧ E.d x z + E.d z y = E.d x y := by
  have t := A.tri x z y
  have u := E.tri x z y
  have h1 := h x y
  have h2 := h x z
  have h3 := h z y
  omega

def sumPM (A B : PMetric V) : PMetric V where
  d x y := A.d x y + B.d x y
  self x := by simp [A.self x, B.self x]
  symm x y := by rw [A.symm x y, B.symm x y]
  tri x y z := by
    have h := A.tri x y z
    have k := B.tri x y z
    omega

/-- Along a unit edge, disjoint supports bound the sum by the edge
length. Induction along a geodesic extends this to every pair. -/
theorem sum_le (D A B E F : PMetric V) (hA : Split D A E)
    (hB : Split D B F) (step : Steps D)
    (disj : ∀ x y, D.d x y = 1 → A.d x y = 1 → B.d x y = 0) :
    ∀ x y, A.d x y + B.d x y ≤ D.d x y := by
  have aux : ∀ n : Nat, ∀ x y, D.d x y = n →
      A.d x y + B.d x y ≤ D.d x y := by
    intro n
    induction n with
    | zero =>
      intro x y he
      have a := hA x y
      have b := hB x y
      omega
    | succ n ih =>
      intro x y he
      obtain ⟨z,hxz,hzy⟩ := step x y (by omega)
      have a := hA x z
      have b := hB x z
      have ab : A.d x z + B.d x z ≤ 1 := by
        by_cases k : A.d x z = 1
        · have e := disj x z hxz k
          omega
        · omega
      have rest := ih z y (by omega)
      have pa := (split_add_between D A E hA x y z (by omega)).1
      have pb := (split_add_between D B F hB x y z (by omega)).1
      omega
  intro x y
  exact aux (D.d x y) x y rfl

def residual (D A B : PMetric V) (x y : V) : Nat := D.d x y - (A.d x y + B.d x y)

/-- On a factor edge, the combined residual distance profile is constant.
On an uncolored edge it is 1-Lipschitz. -/
theorem residual_edge (D A B E F : PMetric V) (hA : Split D A E)
    (hB : Split D B F) (le : ∀ x y, A.d x y + B.d x y ≤ D.d x y)
    (x y z : V) (hedge : D.d x y = 1) :
    residual D A B x z ≤ residual D A B x y + residual D A B y z := by
  have ax := hA x y
  have bx := hB x y
  have lax := le x y
  have lx := le x z
  have ly := le y z
  by_cases a : A.d x y = 1
  · have ez : E.d x y = 0 := by omega
    have bz : B.d x y = 0 := by omega
    have ep := zero_dist_same E x y z ez
    have bp := zero_dist_same B x y z bz
    have hx := hA x z
    have hy := hA y z
    unfold residual
    omega
  · by_cases b : B.d x y = 1
    · have fz : F.d x y = 0 := by omega
      have az : A.d x y = 0 := by omega
      have fp := zero_dist_same F x y z fz
      have ap := zero_dist_same A x y z az
      have hx := hB x z
      have hy := hB y z
      unfold residual
      omega
    · have az : A.d x y = 0 := by omega
      have bz : B.d x y = 0 := by omega
      have ap := zero_dist_same A x y z az
      have bp := zero_dist_same B x y z bz
      have t := D.tri x y z
      unfold residual
      omega

/-- The combined residual is an actual pseudometric, not only a
nonnegative pointwise difference. -/
theorem residual_triangle (D A B E F : PMetric V) (hA : Split D A E)
    (hB : Split D B F) (step : Steps D)
    (disj : ∀ x y, D.d x y = 1 → A.d x y = 1 → B.d x y = 0) :
    ∀ x y z, residual D A B x z ≤ residual D A B x y + residual D A B y z := by
  have le := sum_le D A B E F hA hB step disj
  have aux : ∀ n : Nat, ∀ x y z, D.d x y = n →
      residual D A B x z ≤ residual D A B x y + residual D A B y z := by
    intro n
    induction n with
    | zero =>
      intro x y z hxy
      have ax := hA x y
      have bx := hB x y
      have az := zero_dist_same A x y z (by omega)
      have bz := zero_dist_same B x y z (by omega)
      have dz := zero_dist_same D x y z hxy
      unfold residual
      omega
    | succ n ih =>
      intro x y z hxy
      obtain ⟨v,hxv,hvy⟩ := step x y (by omega)
      have r1 := residual_edge D A B E F hA hB le x v z hxv
      have r2 := ih v y z (by omega)
      have pa := (split_add_between D A E hA x y v (by omega)).1
      have pb := (split_add_between D B F hB x y v (by omega)).1
      have l1 := le x v
      have l2 := le v y
      have l3 := le x y
      unfold residual at *
      omega
  intro x y z
  exact aux (D.d x y) x y z rfl

def combinedResidual (D A B E F : PMetric V) (hA : Split D A E)
    (hB : Split D B F) (step : Steps D)
    (disj : ∀ x y, D.d x y = 1 → A.d x y = 1 → B.d x y = 0) : PMetric V where
  d := residual D A B
  self x := by unfold residual; simp [D.self x]
  symm x y := by unfold residual; rw [D.symm x y, A.symm x y, B.symm x y]
  tri := residual_triangle D A B E F hA hB step disj

theorem combined_split (D A B E F : PMetric V) (hA : Split D A E)
    (hB : Split D B F) (step : Steps D)
    (disj : ∀ x y, D.d x y = 1 → A.d x y = 1 → B.d x y = 0) :
    Split D (sumPM A B) (combinedResidual D A B E F hA hB step disj) := by
  intro x y
  have h := sum_le D A B E F hA hB step disj x y
  change D.d x y = A.d x y + B.d x y + residual D A B x y
  unfold residual
  omega

/-- A common operation contracting D and both individual residuals also
contracts the combined residual, by the same edge decomposition. -/
theorem residual_contract (D A B E F : PMetric V) (hA : Split D A E)
    (hB : Split D B F) (step : Steps D)
    (disj : ∀ x y, D.d x y = 1 → A.d x y = 1 → B.d x y = 0)
    (f : V → V) (cD : ∀ x y, D.d (f x) (f y) ≤ D.d x y)
    (cE : ∀ x y, E.d (f x) (f y) ≤ E.d x y)
    (cF : ∀ x y, F.d (f x) (f y) ≤ F.d x y) :
    ∀ x y, residual D A B (f x) (f y) ≤ residual D A B x y := by
  have le := sum_le D A B E F hA hB step disj
  have aux : ∀ n : Nat, ∀ x y, D.d x y = n →
      residual D A B (f x) (f y) ≤ residual D A B x y := by
    intro n
    induction n with
    | zero =>
      intro x y hxy
      have c := cD x y
      unfold residual
      omega
    | succ n ih =>
      intro x y hxy
      obtain ⟨v,hxv,hvy⟩ := step x y (by omega)
      have ax := hA x v
      have bx := hB x v
      have lax := le x v
      have fa := hA (f x) (f v)
      have fb := hB (f x) (f v)
      have edge : residual D A B (f x) (f v) ≤ residual D A B x v := by
        by_cases a : A.d x v = 1
        · have c := cE x v
          unfold residual
          omega
        · by_cases b : B.d x v = 1
          · have c := cF x v
            unfold residual
            omega
          · have c := cD x v
            unfold residual
            omega
      have rest := ih v y (by omega)
      have rt := residual_triangle D A B E F hA hB step disj (f x) (f v) (f y)
      have pa := (split_add_between D A E hA x y v (by omega)).1
      have pb := (split_add_between D B F hB x y v (by omega)).1
      have l2 := le v y
      have l3 := le x y
      unfold residual at *
      omega
  intro x y
  exact aux (D.d x y) x y rfl

/-- Finite-support overwrite. The state starts at the base fiber, each
operation writes a desired coordinate while keeping already matched
coordinates, and no new coordinate value other than base/target appears.
A finite enumeration of the nonbase target coordinates suffices. -/
theorem finite_support_reset {I : Type} {P : I → Type} {Q : Type}
    (coord : V → (i : I) → P i) (res : V → Q)
    (a x : V) (indices : List I) (reset : I → V → V)
    (support : ∀ i, i ∉ indices → coord x i = coord a i)
    (valid : ∀ i z, (∀ j, coord z j = coord a j ∨ coord z j = coord x j) →
       (∀ j, coord (reset i z) j = coord a j ∨ coord (reset i z) j = coord x j))
    (write : ∀ i z, (∀ j, coord z j = coord a j ∨ coord z j = coord x j) →
       coord (reset i z) i = coord x i)
    (keep : ∀ i j z, (∀ k, coord z k = coord a k ∨ coord z k = coord x k) →
       coord z j = coord x j → coord (reset i z) j = coord x j)
    (pres : ∀ i z, res z = res a → res (reset i z) = res a) :
    ∃ y, res y = res a ∧ ∀ i, coord y i = coord x i := by
  have aux : ∀ l : List I, ∀ z,
      res z = res a →
      (∀ j, coord z j = coord a j ∨ coord z j = coord x j) →
      ∃ y, res y = res a ∧
        (∀ j, coord y j = coord a j ∨ coord y j = coord x j) ∧
        (∀ j, j ∈ l → coord y j = coord x j) ∧
        (∀ j, coord z j = coord x j → coord y j = coord x j) := by
    intro l
    induction l with
    | nil =>
      intro z hz hv
      refine ⟨z, hz, hv, ?_, ?_⟩
      · intro j hj
        simp at hj
      · intro j hj
        exact hj
    | cons i l ih =>
      intro z hz hv
      obtain ⟨y,hy,hyv,hyl,hykeep⟩ := ih (reset i z) (pres i z hz) (valid i z hv)
      refine ⟨y,hy,hyv,?_,?_⟩
      · intro j hj
        rcases List.mem_cons.mp hj with h | h
        · subst j
          exact hykeep i (write i z hv)
        · exact hyl j h
      · intro j hj
        exact hykeep j (keep i j z hv hj)
  obtain ⟨y,hy,_,hys,hyk⟩ := aux indices a rfl (fun j => Or.inl rfl)
  refine ⟨y,hy,?_⟩
  intro i
  classical
  by_cases h : i ∈ indices
  · exact hys i h
  · exact hyk i (support i h).symm

#print axioms zero_dist_same
#print axioms split_add_between
#print axioms sum_le
#print axioms residual_edge
#print axioms residual_triangle
#print axioms combined_split
#print axioms residual_contract
#print axioms finite_support_reset
end MedicoFactors7
