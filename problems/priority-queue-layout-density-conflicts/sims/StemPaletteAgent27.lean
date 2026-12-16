import Lean

namespace StemPalette

structure Tooth where
  l : Nat
  r : Nat
  y : Nat

structure Obj where
  x : Nat
  h : Nat
  has : Tooth → Prop
  valid : ∀ t, has t → t.l ≤ x ∧ x ≤ t.r ∧ t.y ≤ h

def Hit (t : Tooth) (v : Obj) : Prop := t.l ≤ v.x ∧ v.x ≤ t.r ∧ t.y ≤ v.h

def Edge (a b : Obj) : Prop :=
  (∃ t, a.has t ∧ Hit t b) ∨ (∃ t, b.has t ∧ Hit t a)

def RightReach (b c : Obj) : Prop := ∃ t, b.has t ∧ c.x ≤ t.r

def LeftReach (d c : Obj) (z : Nat) : Prop :=
  ∃ t, d.has t ∧ t.l ≤ c.x ∧ t.y ≤ z

theorem edge_symm {a b : Obj} : Edge a b → Edge b a := by
  intro h; exact h.symm

theorem spanning_tooth_hits {a b c : Obj} {t : Tooth}
    (hab : a.x < b.x) (hbc : b.x < c.x) (ht : a.has t)
    (hc : Hit t c) (hy : t.y ≤ b.h) : Edge a b := by
  obtain ⟨hl, hr, hh⟩ := a.valid t ht
  obtain ⟨hcl, hcr, hch⟩ := hc
  exact Or.inl ⟨t, ht, by unfold Hit; omega⟩

theorem spanning_left_tooth_hits {a b c : Obj} {t : Tooth}
    (hab : a.x < b.x) (hbc : b.x < c.x) (ht : c.has t)
    (ha : Hit t a) (hy : t.y ≤ b.h) : Edge c b := by
  obtain ⟨hl, hr, hh⟩ := c.valid t ht
  obtain ⟨hal, har, hah⟩ := ha
  exact Or.inl ⟨t, ht, by unfold Hit; omega⟩

theorem right_reach_hits {b c : Obj} (hbc : b.x < c.x)
    (r : RightReach b c) (hh : b.h ≤ c.h) : Edge c b := by
  obtain ⟨t, ht, hr⟩ := r
  obtain ⟨hl, hbr, hy⟩ := b.valid t ht
  exact Or.inr ⟨t, ht, by unfold Hit; omega⟩

theorem left_reach_hits {c d : Obj} {z : Nat} (hcd : c.x < d.x)
    (r : LeftReach d c z) (hz : z ≤ c.h) : Edge c d := by
  obtain ⟨t, ht, hl, hy⟩ := r
  obtain ⟨hdl, hdr, hdh⟩ := d.valid t ht
  exact Or.inr ⟨t, ht, by unfold Hit; omega⟩

-- A right-reaching intervening stem meets the left-going crossing object.
theorem left_cross_right_reacher {a b c : Obj} {t : Tooth}
    (hab : a.x < b.x) (hbc : b.x < c.x) (ht : c.has t)
    (ha : Hit t a) (r : RightReach b c) : Edge c b := by
  by_cases hy : t.y ≤ b.h
  · exact spanning_left_tooth_hits hab hbc ht ha hy
  · have hh := (c.valid t ht).2.2
    exact right_reach_hits hbc r (by omega)

-- A height-ordered triple of right-reaching stems: one endpoint of every
-- crossing edge meets two consecutive members, hence two distinct colors.
theorem right_triple {a c b1 b2 b3 : Obj}
    (a1 : a.x < b1.x) (b1c : b1.x < c.x)
    (a2 : a.x < b2.x) (b2c : b2.x < c.x)
    (a3 : a.x < b3.x) (b3c : b3.x < c.x)
    (h12 : b1.h ≤ b2.h) (h23 : b2.h ≤ b3.h)
    (r1 : RightReach b1 c) (r2 : RightReach b2 c) (_r3 : RightReach b3 c)
    (e : Edge a c) :
    (Edge a b2 ∧ Edge a b3) ∨ (Edge c b1 ∧ Edge c b2) := by
  rcases e with ⟨t, ht, hc⟩ | ⟨t, ht, ha⟩
  · by_cases hy : t.y ≤ b2.h
    · exact Or.inl ⟨spanning_tooth_hits a2 b2c ht hc hy,
        spanning_tooth_hits a3 b3c ht hc (by omega)⟩
    · have hch := hc.2.2
      exact Or.inr ⟨right_reach_hits b1c r1 (by omega),
        right_reach_hits b2c r2 (by omega)⟩
  · exact Or.inr ⟨left_cross_right_reacher a1 b1c ht ha r1,
      left_cross_right_reacher a2 b2c ht ha r2⟩

-- Two high stems on the inside and two low teeth coming back from the right:
-- this is the second (left-reaching) certificate. Either endpoint meets a pair.
theorem left_pairs {a c b1 b2 d1 d2 : Obj} {z : Nat}
    (a1 : a.x < b1.x) (b1c : b1.x < c.x)
    (a2 : a.x < b2.x) (b2c : b2.x < c.x)
    (cd1 : c.x < d1.x) (cd2 : c.x < d2.x)
    (h1 : z ≤ b1.h) (h2 : z ≤ b2.h)
    (r1 : LeftReach d1 c z) (r2 : LeftReach d2 c z)
    (e : Edge a c) :
    (Edge a b1 ∧ Edge a b2) ∨
    (Edge c b1 ∧ Edge c b2) ∨ (Edge c d1 ∧ Edge c d2) := by
  rcases e with ⟨t, ht, hc⟩ | ⟨t, ht, ha⟩
  · by_cases hy : t.y ≤ z
    · exact Or.inl ⟨spanning_tooth_hits a1 b1c ht hc (by omega),
        spanning_tooth_hits a2 b2c ht hc (by omega)⟩
    · have hch := hc.2.2
      exact Or.inr (Or.inr ⟨left_reach_hits cd1 r1 (by omega),
        left_reach_hits cd2 r2 (by omega)⟩)
  · by_cases hy : t.y ≤ z
    · exact Or.inr (Or.inl ⟨spanning_left_tooth_hits a1 b1c ht ha (by omega),
        spanning_left_tooth_hits a2 b2c ht ha (by omega)⟩)
    · have hch := (c.valid t ht).2.2
      exact Or.inr (Or.inr ⟨left_reach_hits cd1 r1 (by omega),
        left_reach_hits cd2 r2 (by omega)⟩)

-- Fin 3 leaves at most one possible color after avoiding distinct colors.
theorem two_forbidden_unique (p q u v : Fin 3) (hpq : p ≠ q)
    (hup : u ≠ p) (huq : u ≠ q) (hvp : v ≠ p) (hvq : v ≠ q) : u = v := by
  omega

-- The high-stem / low-tooth threshold covers every left-oriented edge.
-- z is allowed to be a real number in the paper (scale finite rational
-- ranks to integers if desired).
theorem threshold_cover (h l z : Nat) (hle : l ≤ h) : z ≤ h ∨ l ≤ z := by omega

#print axioms right_triple
#print axioms left_pairs
#print axioms two_forbidden_unique
#print axioms threshold_cover
end StemPalette
