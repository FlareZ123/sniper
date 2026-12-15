import Std

/-! Arithmetic capacity checks for the exact universal width construction
of the seven-vertex cactus. The binary linear algebra in the manuscript
is not assumed to be formalized by these numerical lemmas. -/
namespace SevenVertexExact5

def slack (t : Nat) : Nat := (t / 2 + 1) / 2

theorem slack_lower (t : Nat) : t / 2 ≤ 2 * slack t := by
  unfold slack
  omega

theorem slack_minimal (t s : Nat) (hs : t / 2 ≤ 2 * s) : slack t ≤ s := by
  unfold slack
  omega

theorem chosen_gram_rank (t r c a b q s : Nat)
    (hr : r ≤ t) (ha : a ≤ t) (_hb : b ≤ t)
    (hqa : q ≤ a) (hqb : q ≤ b) (_hc : c ≤ r)
    (hq : q + c ≤ a + b) :
    let g := min r (s + a + b - q)
    g ≤ r ∧ min r (c+s) ≤ g ∧ q ≤ t-r+g ∧ g ≤ s+a+b-q := by
  dsimp
  omega

theorem central_capacity (t r a b q s g : Nat)
    (hr : r ≤ t) (_ha : a ≤ t) (_hb : b ≤ t)
    (hqa : q ≤ a) (hqb : q ≤ b)
    (hg : g ≤ r) (hql : q ≤ t-r+g)
    (hgu : g ≤ s+a+b-q) :
    let h := r-g
    q + (t-a-h) + (t-b-h) ≤ 2*t+s-2*r+g := by
  dsimp
  omega

theorem outer_capacity (t r c s g : Nat)
    (hr : r ≤ t) (hc : c ≤ r) (hg : g ≤ r)
    (hs : t/2 ≤ 2*s) (hga : g = r ∨ c+s ≤ g) :
    let h := r-g
    let k := (r-c+1)/2
    t ≤ (2*t+s-2*r+g) + min h k := by
  dsimp
  omega

theorem exact_gram_capacities (t r c a b q : Nat)
    (hr : r ≤ t) (hc : c ≤ r) (ha : a ≤ t) (hb : b ≤ t)
    (hqa : q ≤ a) (hqb : q ≤ b) (hq : q+c ≤ a+b) :
    let s := slack t
    let g := min r (s+a+b-q)
    let h := r-g
    let m := 2*t+s-2*r+g
    h ≤ r-c ∧ q+(t-a-h)+(t-b-h) ≤ m ∧
      t ≤ m+min h ((r-c+1)/2) ∧ g+2*h+m = 2*t+s := by
  dsimp
  have ⟨hg, hgl, hql, hgu⟩ := chosen_gram_rank t r c a b q (slack t) hr ha hb hqa hqb hc hq
  have hcen := central_capacity t r a b q (slack t) (min r (slack t+a+b-q)) hr ha hb hqa hqb hg hql hgu
  have houter := outer_capacity t r c (slack t) (min r (slack t+a+b-q)) hr hc hg (slack_lower t) (by omega)
  dsimp at hcen houter
  omega

-- The exact old witness proves k <= 2*s once d = 2*t+s.
-- This is the numerical conclusion, not a rank-oracle proof of the witness.
theorem witness_width (t d s : Nat) (hd : d = 2*t+s) (hk : t/2 ≤ 2*s) :
    2*t+slack t ≤ d := by
  have := slack_minimal t s hk
  omega

#print axioms slack_lower
#print axioms slack_minimal
#print axioms chosen_gram_rank
#print axioms central_capacity
#print axioms outer_capacity
#print axioms exact_gram_capacities
#print axioms witness_width
end SevenVertexExact5
