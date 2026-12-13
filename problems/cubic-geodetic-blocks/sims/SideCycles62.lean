import Std

namespace SideCycles62

-- 0 = singleton; 1,2 = double with the two orientations.
def m (p : Fin 3) : Int := if p.val = 0 then 1 else 2
def a (p : Fin 3) : Int := if p.val = 2 then 1 else 0
def b (p : Fin 3) : Int := if p.val = 1 then 1 else 0
def allowed (p q : Fin 3) : Prop := p.val = 0 ∨ q.val = 0 ∨ p ≠ q
instance (p q : Fin 3) : Decidable (allowed p q) := inferInstanceAs (Decidable (_ ∨ _ ∨ _))

def u (p q : Fin 3) : Int := m p + a q - a p
def v (p q : Fin 3) : Int := m p + b q - b p
-- Length deficits of complementary old rim arcs, relative to s.
def w (p q : Fin 3) : Int := m p + a q - b p
def z (p q : Fin 3) : Int := m p + b q - a p
-- Cyclic distance deficits in the side cycle, relative to s.
def dw (p q : Fin 3) : Int := Int.ofNat (Int.natAbs (a q - a p))
def dz (p q : Fin 3) : Int := Int.ofNat (Int.natAbs (b q - b p))
def admissibleChord (lenDef distDef : Int) : Prop :=
  (lenDef = 1 ∧ distDef = 0) ∨ (lenDef = 2 ∧ distDef = 1)
instance (l d : Int) : Decidable (admissibleChord l d) := inferInstanceAs (Decidable ((_ ∧ _) ∨ (_ ∧ _)))

theorem block_offsets : ∀ p : Fin 3, a p + b p = m p - 1 := by decide

theorem connector_sums : ∀ p q : Fin 3,
  1 ≤ u p q ∧ u p q ≤ 3 ∧ 1 ≤ v p q ∧ v p q ≤ 3 ∧
  u p q + v p q = m p + m q ∧ w p q + z p q = m p + m q := by decide

theorem reciprocal_chords : ∀ p q : Fin 3, allowed p q →
  admissibleChord (w p q) (dw p q) ∧ admissibleChord (z p q) (dz p q) := by decide

theorem forbidden_aligned_doubles : ∀ p q : Fin 3, ¬ allowed p q →
  (w p q = 3 ∧ dw p q = 0) ∨ (z p q = 3 ∧ dz p q = 0) := by decide

-- At the upper endpoint of the first block, the side transition is
-- length 3 precisely in the double orientation whose antipode is
-- one step BEFORE the lower endpoint. Its new chord is double too.
theorem upper_transition : ∀ p q : Fin 3, allowed p q →
  (p.val = 0 → v p q ≥ 1) ∧
  (p.val = 1 → v p q = 1 ∧ z p q = 2 ∧ dz p q = 1) ∧
  (p.val = 2 → v p q ≥ 2) := by decide

theorem lower_transition : ∀ p q : Fin 3, allowed p q →
  (p.val = 0 → u p q ≥ 1) ∧
  (p.val = 2 → u p q = 1 ∧ w p q = 2 ∧ dw p q = 1) ∧
  (p.val = 1 → u p q ≥ 2) := by decide

-- Three-color endpoint cycles and unused pairs force b divisible by 6.
theorem endpoint_multiple_six (e b u : Nat)
    (he : e = b + 2*u) (heven : e % 2 = 0) (hb : b % 3 = 0) : b % 6 = 0 := by omega

theorem mapped_bound (g total delta : Nat)
    (hgo : g % 2 = 1) (hto : total % 2 = 0)
    (hmin : g ≤ total) (hnot : total ≠ g+1) (hle : total ≤ delta) :
    g+3 ≤ delta := by omega

theorem equality_rigidity (g delta t m b u total : Nat)
    (hd : delta = 2*t+b+2*u) (hl : total = b+2*m)
    (hm : m ≤ t) (hmin : g+3 ≤ total) (heq : delta = g+3) :
    t = m ∧ u = 0 ∧ total = delta := by omega

theorem equality_endpoint_uniform (delta t1 t2 b1 b2 : Nat)
    (ht1 : t1 ≤ 1) (ht2 : t2 ≤ 1)
    (h1 : delta = 2*t1+b1) (h2 : delta = 2*t2+b2)
    (hb1 : b1 % 6 = 0) (hb2 : b2 % 6 = 0) : t1 = t2 := by omega

theorem endpoint_edge_lower (b k : Nat)
    (hb : 0 < b) (h6 : b % 6 = 0) (hk : b = 3*k) : 4 ≤ 2*k := by omega

theorem boundary_positive_t (g delta t u : Nat)
    (hg : 7 ≤ g) (hd : delta = g+3) (he : delta = 2*t+2*u)
    (hu : u ≤ 3) : 0 < t := by omega

end SideCycles62
