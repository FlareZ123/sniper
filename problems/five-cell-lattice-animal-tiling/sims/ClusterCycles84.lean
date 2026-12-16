import Std

/-! Finite pair-alignment and exact coverage components of complementary cluster cycles. -/
namespace ClusterCycles84

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def power (r : Fin 5) (j : Fin 4) : Fin 5 :=
  match j.val with
  | 0 => 1
  | 1 => r
  | 2 => r*r
  | _ => r*r*r

def center (a b : Fin 5) : Fin 5 := 3*(a+b)
-- Centering an unordered pair reduces it to a difference and its negative.
theorem centered_difference : ∀ a b : Fin 5,
    a-center a b = 3*(a-b) ∧ b-center a b = 3*(b-a) := by decide

-- Every two nonzero differences have one relative orientation parity.
-- The assertion includes both choices of Gaussian prime above five.
theorem pair_alignment : ∀ (r : Fin 5), (r=2 ∨ r=3) →
    ∀ a b : Fin 5, a ≠ 0 → b ≠ 0 →
    ∃ e : Fin 2, ∀ j k : Fin 4, (j.val+k.val)%2=e.val →
      (power r j * a = power r k * b ∨ power r j * a = 0 - power r k * b) := by
  decide

def Z2 := Int × Int
def plus (a b : Z2) : Z2 := (a.1+b.1,a.2+b.2)
def minus (a b : Z2) : Z2 := (a.1-b.1,a.2-b.2)
def rot : Nat → Z2 → Z2
  | 0, a => a
  | 1, a => (-a.2,a.1)
  | 2, a => (-a.1,-a.2)
  | _, a => (a.2,-a.1)
def advance (t d c s : Z2) (j k : Nat) : Z2 :=
  minus (plus t (rot j (plus d c))) (rot k s)

theorem two_cycle_closure (t d c s : Z2) :
    advance (advance t d c s 0 2) d c s 2 0 = t := by
  rcases t with ⟨tx,ty⟩; rcases d with ⟨dx,dy⟩
  rcases c with ⟨cx,cy⟩; rcases s with ⟨sx,sy⟩
  apply Prod.ext
  · change ((tx + (dx+cx) - (-sx)) + (-(dx+cx)) - sx) = tx
    omega
  · change ((ty + (dy+cy) - (-sy)) + (-(dy+cy)) - sy) = ty
    omega

theorem four_cycle_closure (t d c s : Z2) :
    advance (advance (advance (advance t d c s 0 1) d c s 1 2) d c s 2 3) d c s 3 0 = t := by
  rcases t with ⟨tx,ty⟩; rcases d with ⟨dx,dy⟩
  rcases c with ⟨cx,cy⟩; rcases s with ⟨sx,sy⟩
  apply Prod.ext
  · change (((tx + (dx+cx) - (-sy)) + (-(dy+cy)) - (-sx)) + (-(dx+cx)) - sy) + (dy+cy) - sx = tx
    omega
  · change (((ty + (dy+cy) - sx) + (dx+cx) - (-sy)) + (-(dy+cy)) - (-sx)) + (-(dx+cx)) - sy = ty
    omega

-- The complement condition along a permutation's arrows gives unique coverage.
def Tile {V X : Type} (succ : V → V) (B C : V → X → Prop) (j g : V) (x : X) : Prop :=
  (j=g ∧ B j x) ∨ (succ j=g ∧ C j x)

theorem unique_cover {V X : Type} (succ pred : V → V) (B C : V → X → Prop)
    (inv1 : ∀ j, pred (succ j)=j) (inv2 : ∀ j, succ (pred j)=j)
    (hc : ∀ g x, B g x ↔ ¬ C (pred g) x) (g : V) (x : X) :
    ∃ j, Tile succ B C j g x ∧ ∀ k, Tile succ B C k g x → k=j := by
  classical
  by_cases hb : B g x
  · refine ⟨g, Or.inl ⟨rfl,hb⟩, ?_⟩
    intro k hk
    rcases hk with h | h
    · exact h.1
    · have hkg : k=pred g := by rw [← h.1, inv1]
      have hn := (hc g x).mp hb
      exact False.elim (hn (hkg ▸ h.2))
  · have hC : C (pred g) x := by
      exact Classical.byContradiction (fun hn => hb ((hc g x).mpr hn))
    refine ⟨pred g, Or.inr ⟨inv2 g,hC⟩, ?_⟩
    intro k hk
    rcases hk with h | h
    · exact False.elim (hb (h.1 ▸ h.2))
    · rw [← h.1, inv1]

#print axioms centered_difference
#print axioms pair_alignment
#print axioms two_cycle_closure
#print axioms four_cycle_closure
#print axioms unique_cover
end ClusterCycles84
