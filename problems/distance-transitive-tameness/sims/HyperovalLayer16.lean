import Std

/-! Finite certificate and linear-layer bridge for hyperoval deletion matching.
The field-specific existence of common centers is proved analytically. -/
namespace HyperovalLayer16

theorem bounded_zero_rectangle {α β : Type} (R : List α) (S : List β)
    (nr : R.Nodup) (ns : S.Nodup) (hr : R ≠ []) (hs : S ≠ [])
    (missRow : α → List β) (missCol : β → List α)
    (rmax cmax : Nat)
    (hrow : ∀ a, (missRow a).length ≤ rmax)
    (hcol : ∀ b, (missCol b).length ≤ cmax)
    (hzero : ∀ a ∈ R, ∀ b ∈ S, b ∈ missRow a ∧ a ∈ missCol b) :
    R.length + S.length ≤ rmax + cmax := by
  cases R with
  | nil => contradiction
  | cons a R =>
    cases S with
    | nil => contradiction
    | cons b S =>
      have ha : a ∈ a :: R := by simp
      have hb : b ∈ b :: S := by simp
      have hR : a :: R ⊆ missCol b := by
        intro x hx
        exact (hzero x hx b hb).2
      have hS : b :: S ⊆ missRow a := by
        intro y hy
        exact (hzero a ha y hy).1
      have er := Nat.le_trans (nr.length_le_of_subset hR) (hcol b)
      have es := Nat.le_trans (ns.length_le_of_subset hS) (hrow a)
      omega

/-- The zero relation supported on a single injective graph allows only a
    1-by-1 nonempty zero rectangle. This includes reciprocal labels. -/
theorem injective_zero_rectangle {α β : Type} (R : List α) (S : List β)
    (nr : R.Nodup) (ns : S.Nodup) (hr : R ≠ []) (hs : S ≠ [])
    (f : α → β) (hinj : ∀ x y, f x = f y → x = y)
    (hzero : ∀ a ∈ R, ∀ b ∈ S, f a = b) : R.length + S.length ≤ 2 := by
  cases R with
  | nil => contradiction
  | cons a R =>
    cases S with
    | nil => contradiction
    | cons b S =>
      have ha : a ∈ a :: R := by simp
      have hb : b ∈ b :: S := by simp
      have hR : a :: R ⊆ [a] := by
        intro x hx
        have e := hinj x a ((hzero x hx b hb).trans (hzero a ha b hb).symm)
        simpa using e
      have hS : b :: S ⊆ [b] := by
        intro y hy
        have e : y = b := (hzero a ha y hy).symm.trans (hzero a ha b hb)
        simpa using e
      have er := nr.length_le_of_subset hR
      have es := ns.length_le_of_subset hS
      simp only [List.length_cons, List.length_nil] at er es ⊢
      omega

structure LayerPoint (K : Type) where
  r : K
  u : K
  v : K

/-- Only the different-layer clause of the literal transformed graph. -/
def layerEdge {K : Type} [Add K] [Mul K] (τ : K → K)
    (z w : LayerPoint K) : Prop :=
  z.r ≠ w.r ∧ z.u + w.u = τ (z.r + w.r) * (z.v + w.v)

/-- For distinct layers a,b, centers adjacent to the opposite axis points
    in the swapped layers are adjacent to each other. -/
theorem swapped_layers_edge {K : Type} [Add K] [Mul K]
    (τ : K → K) (z w : LayerPoint K)
    (hc : ∀ x y : K, x+y=y+x)
    (hd : ∀ c x y : K, c*(x+y)=c*x+c*y)
    (hne : z.r ≠ w.r)
    (hz : z.u = τ (z.r+w.r)*z.v)
    (hw : w.u = τ (w.r+z.r)*w.v) : layerEdge τ z w := by
  refine ⟨hne, ?_⟩
  rw [hz, hw, hc w.r z.r, hd]

/-- Numerical check of the strongest observed q=64 partial-positive bound. -/
theorem q64_certificate (r c : Nat) (hrect : r+c=61) (hmiss : r+c≤14) : False := by
  omega

#print axioms bounded_zero_rectangle
#print axioms injective_zero_rectangle
#print axioms swapped_layers_edge
#print axioms q64_certificate
end HyperovalLayer16
