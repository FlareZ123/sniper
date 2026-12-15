import Std

/-! Independent algebraic core of the two-coordinate CRT classification.
    Integer coefficients; the manuscript's field-level extension follows from
    the absence of zero divisors and elementary field algebra. The finite-group
    matrix rank calculation is analytic, not claimed formalized here. -/
namespace AdditiveCRT29

def Axis {A : Type} (z : A) (inv : A → A) (g : A → Int) : Prop :=
  ∀ x, x ≠ z → (1 + g x) * (1 + g (inv x)) = 0

def Mixed {A B : Type} (za : A) (zb : B) (ia : A → A) (ib : B → B)
    (g : A → Int) (h : B → Int) : Prop :=
  ∀ x, x ≠ za → ∀ y, y ≠ zb →
    (1 + g x + h y) * (1 + g (ia x) + h (ib y)) = 0

def DPair {A : Type} (inv : A → A) (g : A → Int) (x : A) : Prop :=
  g x = -1 ∧ g (inv x) = -1

def SPair {A : Type} (inv : A → A) (g : A → Int) (x : A) : Prop :=
  (g x = -1 ∧ g (inv x) = 0) ∨ (g x = 0 ∧ g (inv x) = -1)

def Delta {A : Type} (z : A) (inv : A → A) (g : A → Int) : Prop :=
  ∀ x, x ≠ z → DPair inv g x

def Skew {A : Type} (z : A) (inv : A → A) (g : A → Int) : Prop :=
  ∀ x, x ≠ z → SPair inv g x

theorem axis_orient {A : Type} {z : A} {inv : A → A} {g : A → Int}
    (axis : Axis z inv g) {x : A} (hx : x ≠ z) :
    g x = -1 ∨ g (inv x) = -1 := by
  rcases Int.mul_eq_zero.mp (axis x hx) with ha | hb <;> omega

theorem pair_disjoint {A : Type} {inv : A → A} {g : A → Int} {x : A} :
    ¬ (DPair inv g x ∧ SPair inv g x) := by
  intro h
  rcases h with ⟨⟨a,b⟩, c⟩
  rcases c with ⟨c,d⟩ | ⟨c,d⟩ <;> omega

theorem d_flip {A : Type} {inv : A → A} {g : A → Int} {x : A}
    (hinv : inv (inv x) = x) : DPair inv g (inv x) ↔ DPair inv g x := by
  simp [DPair, hinv, and_comm]

theorem s_flip {A : Type} {inv : A → A} {g : A → Int} {x : A}
    (hinv : inv (inv x) = x) : SPair inv g (inv x) ↔ SPair inv g x := by
  simp [SPair, hinv, and_comm, or_comm]

theorem oriented_pair {A B : Type} {za : A} {zb : B}
    {ia : A → A} {ib : B → B} {g : A → Int} {h : B → Int}
    (mix : Mixed za zb ia ib g h) {x : A} {y : B}
    (hx : x ≠ za) (hy : y ≠ zb) (hiy : ib y ≠ zb)
    (iv : ib (ib y) = y) (gx : g x = -1) (hyv : h y = -1) :
    (DPair ia g x ∧ SPair ib h y) ∨ (SPair ia g x ∧ DPair ib h y) := by
  have h1 := mix x hx y hy
  have h2 := mix x hx (ib y) hiy
  have ha : g (ia x) + h (ib y) = -1 := by
    rw [gx, hyv] at h1
    rcases Int.mul_eq_zero.mp h1 with h0 | h0 <;> omega
  have hb : h (ib y) * g (ia x) = 0 := by
    rw [gx, iv, hyv] at h2
    have eq1 : 1 + (-1 : Int) + h (ib y) = h (ib y) := by omega
    have eq2 : 1 + g (ia x) + (-1 : Int) = g (ia x) := by omega
    rwa [eq1, eq2] at h2
  rcases Int.mul_eq_zero.mp hb with hh | hg
  · left
    exact ⟨⟨gx, by omega⟩, Or.inl ⟨hyv, hh⟩⟩
  · right
    exact ⟨Or.inl ⟨gx,hg⟩, ⟨hyv, by omega⟩⟩

theorem arbitrary_pair {A B : Type} {za : A} {zb : B}
    {ia : A → A} {ib : B → B} {g : A → Int} {h : B → Int}
    (axa : Axis za ia g) (axb : Axis zb ib h)
    (mix : Mixed za zb ia ib g h)
    (iva : ∀ x, ia (ia x) = x) (ivb : ∀ y, ib (ib y) = y)
    (nza : ∀ x, x ≠ za → ia x ≠ za) (nzb : ∀ y, y ≠ zb → ib y ≠ zb)
    {x : A} {y : B} (hx : x ≠ za) (hy : y ≠ zb) :
    (DPair ia g x ∧ SPair ib h y) ∨ (SPair ia g x ∧ DPair ib h y) := by
  rcases axis_orient axa hx with gx | gx <;>
    rcases axis_orient axb hy with hyv | hyv
  · exact oriented_pair mix hx hy (nzb y hy) (ivb y) gx hyv
  · have hh := oriented_pair mix hx (nzb y hy) (nzb (ib y) (nzb y hy)) (ivb (ib y)) gx hyv
    exact (by simpa only [d_flip (ivb y), s_flip (ivb y)] using hh)
  · have hh := oriented_pair mix (nza x hx) hy (nzb y hy) (ivb y) gx hyv
    exact (by simpa only [d_flip (iva x), s_flip (iva x)] using hh)
  · have hh := oriented_pair mix (nza x hx) (nzb y hy) (nzb (ib y) (nzb y hy)) (ivb (ib y)) gx hyv
    exact (by simpa only [d_flip (iva x), s_flip (iva x), d_flip (ivb y), s_flip (ivb y)] using hh)

theorem classification {A B : Type} {za : A} {zb : B}
    {ia : A → A} {ib : B → B} {g : A → Int} {h : B → Int}
    (axa : Axis za ia g) (axb : Axis zb ib h) (mix : Mixed za zb ia ib g h)
    (iva : ∀ x, ia (ia x) = x) (ivb : ∀ y, ib (ib y) = y)
    (nza : ∀ x, x ≠ za → ia x ≠ za) (nzb : ∀ y, y ≠ zb → ib y ≠ zb)
    {x0 : A} {y0 : B} (hx0 : x0 ≠ za) (hy0 : y0 ≠ zb) :
    (Delta za ia g ∧ Skew zb ib h) ∨ (Skew za ia g ∧ Delta zb ib h) := by
  have pair : ∀ {x : A} {y : B}, x ≠ za → y ≠ zb →
      (DPair ia g x ∧ SPair ib h y) ∨ (SPair ia g x ∧ DPair ib h y) :=
    fun hx hy => arbitrary_pair axa axb mix iva ivb nza nzb hx hy
  rcases pair hx0 hy0 with ⟨dx,sy⟩ | ⟨sx,dy⟩
  · left
    constructor
    · intro x hx
      rcases pair hx hy0 with ⟨d,_⟩ | ⟨_,d⟩
      · exact d
      · exact False.elim (pair_disjoint ⟨d,sy⟩)
    · intro y hy
      rcases pair hx0 hy with ⟨_,s⟩ | ⟨s,_⟩
      · exact s
      · exact False.elim (pair_disjoint ⟨dx,s⟩)
  · right
    constructor
    · intro x hx
      rcases pair hx hy0 with ⟨_,s⟩ | ⟨s,_⟩
      · exact False.elim (pair_disjoint ⟨dy,s⟩)
      · exact s
    · intro y hy
      rcases pair hx0 hy with ⟨d,_⟩ | ⟨_,d⟩
      · exact False.elim (pair_disjoint ⟨d,sx⟩)
      · exact d

theorem skew_has_no_fixed_nonzero {A : Type} {z : A} {inv : A → A} {g : A → Int}
    (s : Skew z inv g) {x : A} (hx : x ≠ z) : inv x ≠ x := by
  intro hfix
  have hh := s x hx
  simp only [SPair, hfix] at hh
  rcases hh with ⟨a,b⟩ | ⟨a,b⟩ <;> omega

theorem types_no_three (D1 S1 D2 S2 D3 S3 : Prop)
    (h1 : ¬ (D1 ∧ S1)) (h2 : ¬ (D2 ∧ S2)) (h3 : ¬ (D3 ∧ S3))
    (p12 : (D1 ∧ S2) ∨ (S1 ∧ D2))
    (p13 : (D1 ∧ S3) ∨ (S1 ∧ D3))
    (p23 : (D2 ∧ S3) ∨ (S2 ∧ D3)) : False := by
  rcases p12 with ⟨d1,s2⟩ | ⟨s1,d2⟩ <;>
    rcases p13 with ⟨d1',s3⟩ | ⟨s1',d3⟩ <;>
      rcases p23 with ⟨d2',s3'⟩ | ⟨s2',d3'⟩
  · exact h2 ⟨d2',s2⟩
  · exact h3 ⟨d3',s3⟩
  · exact h1 ⟨d1,s1'⟩
  · exact h1 ⟨d1,s1'⟩
  · exact h1 ⟨d1',s1⟩
  · exact h1 ⟨d1',s1⟩
  · exact h3 ⟨d3,s3'⟩
  · exact h2 ⟨d2,s2'⟩

#print axioms axis_orient
#print axioms pair_disjoint
#print axioms oriented_pair
#print axioms arbitrary_pair
#print axioms classification
#print axioms skew_has_no_fixed_nonzero
#print axioms types_no_three
end AdditiveCRT29
