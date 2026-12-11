import Std

/-! Exact spectrum of the graph obtained by identifying a vertex of a triangle
and a square. Explicit abstract Abelian-group axioms (no Mathlib). All seven
edge labels and all six vertex equations occur in BouquetIndex. -/
namespace BouquetSpectrum44
structure Ops (A : Type) where
  zero : A
  add : A → A → A
  neg : A → A
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero

variable {A : Type} (G : Ops A)

theorem add_zero (a : A) : G.add a G.zero = a := by rw [G.comm,G.zero_add]

theorem cancel_left {a b c : A} (h : G.add a b = G.add a c) : b = c := by
  have hh := congrArg (fun t => G.add (G.neg a) t) h
  simp only [← G.assoc,G.neg_add,G.zero_add] at hh
  exact hh

theorem cancel_right {a b c : A} (h : G.add b a = G.add c a) : b = c := by
  rw [G.comm b a,G.comm c a] at h
  exact cancel_left G h

def subtract (h x : A) : A := G.add h (G.neg x)

theorem add_subtract (h x : A) : G.add x (subtract G h x) = h := by
  unfold subtract
  rw [← G.assoc,G.comm x h,G.assoc,G.comm x (G.neg x),G.neg_add,add_zero G]

theorem subtract_nonzero {h x : A} (hn : x ≠ h) : subtract G h x ≠ G.zero := by
  intro he
  have hs := add_subtract G h x
  rw [he,add_zero G] at hs
  exact hn hs

-- Triangle edges (01,12,20), square edges (03,34,45,50).
def BouquetIndex (h : A) : Prop :=
  ∃ x y z a b c d : A,
    x ≠ G.zero ∧ y ≠ G.zero ∧ z ≠ G.zero ∧ a ≠ G.zero ∧ b ≠ G.zero ∧ c ≠ G.zero ∧ d ≠ G.zero ∧
    G.add x y = h ∧ G.add y z = h ∧ G.add a b = h ∧ G.add b c = h ∧ G.add c d = h ∧
    G.add (G.add x z) (G.add a d) = h

-- At least three elements is represented by existence of an element avoiding
-- zero and a specified h. This follows at once from |A|>=3.
theorem exact_spectrum (h : A) (ha : ∃ a : A, a ≠ G.zero ∧ a ≠ h) :
    BouquetIndex G h ↔ ∃ x : A, x ≠ G.zero ∧ x ≠ h ∧ G.add x x = G.zero := by
  constructor
  · rintro ⟨x,y,z,a,b,c,d,hx,hy,hz,ha,hb,hc,hd,hxy,hyz,hab,hbc,hcd,hh⟩
    have hxz : x = z := by
      apply cancel_left G (a:=y)
      rw [G.comm y x,hxy,hyz]
    have hac : a = c := by
      apply cancel_left G (a:=b)
      rw [G.comm b a,hab,hbc]
    have hbd : b = d := by
      apply cancel_left G (a:=a)
      rw [hab,hac,hcd]
    have hxx : G.add x x = G.zero := by
      rw [← hxz,← hbd,hab] at hh
      apply cancel_right G (a:=h)
      rw [hh,G.zero_add]
    have hne : x ≠ h := by
      intro he
      have hy0 : y = G.zero := by
        apply cancel_left G (a:=x)
        rw [hxy,add_zero G,he]
      exact hy hy0
    exact ⟨x,hx,hne,hxx⟩
  · rintro ⟨x,hx,hxh,hxx⟩
    obtain ⟨a,ha0,hah⟩ := ha
    let y := subtract G h x
    let b := subtract G h a
    have hy : y ≠ G.zero := subtract_nonzero G hxh
    have hb : b ≠ G.zero := subtract_nonzero G hah
    have hxy : G.add x y = h := add_subtract G h x
    have hab : G.add a b = h := add_subtract G h a
    refine ⟨x,y,x,a,b,a,b,hx,hy,hx,ha0,hb,ha0,hb,hxy,?_,hab,?_,hab,?_⟩
    · rw [G.comm y x,hxy]
    · rw [G.comm b a,hab]
    · rw [hxx,hab,G.zero_add]

-- If the sole nonzero 2-torsion element is u, the spectrum is A\{u}.
theorem unique_two_torsion (u : A) (hu : u ≠ G.zero) (h2 : G.add u u = G.zero)
    (uniq : ∀ x : A, x ≠ G.zero → G.add x x = G.zero → x = u)
    (h : A) (ha : ∃ a : A, a ≠ G.zero ∧ a ≠ h) :
    BouquetIndex G h ↔ h ≠ u := by
  rw [exact_spectrum G h ha]
  constructor
  · rintro ⟨x,hx,hxh,hxx⟩ he
    exact hxh ((uniq x hx hxx).trans he.symm)
  · intro hn
    exact ⟨u,hu,Ne.symm hn,h2⟩

-- With two distinct nonzero 2-torsion elements, the spectrum is full.
theorem multiple_two_torsion (u v : A) (hu : u ≠ G.zero) (hv : v ≠ G.zero)
    (hd : u ≠ v) (hu2 : G.add u u = G.zero) (hv2 : G.add v v = G.zero)
    (h : A) (ha : ∃ a : A, a ≠ G.zero ∧ a ≠ h) : BouquetIndex G h := by
  rw [exact_spectrum G h ha]
  by_cases hh : u = h
  · exact ⟨v,hv,fun he => hd (hh.trans he.symm),hv2⟩
  · exact ⟨u,hu,hh,hu2⟩

-- Trivial 2-torsion implies empty spectrum.
theorem trivial_two_torsion (h : A) (ha : ∃ a : A, a ≠ G.zero ∧ a ≠ h)
    (ht : ∀ x : A, G.add x x = G.zero → x = G.zero) : ¬ BouquetIndex G h := by
  rw [exact_spectrum G h ha]
  rintro ⟨x,hx,_,h2⟩
  exact hx (ht x h2)

#print axioms BouquetSpectrum44.exact_spectrum
#print axioms BouquetSpectrum44.unique_two_torsion
#print axioms BouquetSpectrum44.multiple_two_torsion
#print axioms BouquetSpectrum44.trivial_two_torsion
end BouquetSpectrum44
