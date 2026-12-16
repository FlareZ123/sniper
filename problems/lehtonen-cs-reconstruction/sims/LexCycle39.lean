import Std

namespace LexCycle39

variable {X Y : Type}

-- A directed path has a left-to-right equality at each arc.
def Path (f g : X → Y) : X → List X → Prop
  | _, [] => True
  | x, z::zs => f x = g z ∧ Path f g z zs

theorem bridge (f g : X → Y) (l : List X) (x y : X)
    (hw : Path f g x (l++[y])) (ha : ∀ z ∈ l, f z = g z) : f x = g y := by
  induction l generalizing x with
  | nil => exact hw.1
  | cons z zs ih =>
    have hp : f x = g z ∧ Path f g z (zs++[y]) := hw
    have hz : f z = g z := ha z (by simp)
    exact hp.1.trans (hz.symm.trans (ih z hp.2 (fun w h => ha w (by simp [h]))))

-- Every vertex has a directed return path whose internal ranks are smaller.
-- No global connectivity, symmetric edge relation, or periodicity assumed.
theorem ranked_cycle (rank : X → Nat) (f g : X → Y)
    (h : ∀ x, ∃ l, Path f g x (l++[x]) ∧ ∀ z ∈ l, rank z < rank x) : f = g := by
  funext x
  have all : ∀ n : Nat, ∀ y, rank y = n → f y = g y := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro y hy
      obtain ⟨l,hp,hr⟩ := h y
      apply bridge f g l y y hp
      intro z hz
      exact ih (rank z) (by simpa [hy] using hr z hz) z rfl
  exact all (rank x) x rfl

-- A greedy packing with exactly one unit below the uniform visibility reserve
-- can fail only at a largest item, and only at equality in the mass bound.
theorem one_unit_deficit (k B w : Int) (hk : 2 <= k) (hB : 2 <= B)
    (hw : w <= B) (hf : w+(k-1)*(B-1)-1 <= k*(w-1)) :
    w = B ∧ w+(k-1)*(B-1)-1 = k*(w-1) := by
  have hh := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= B-w by omega)
  have he : (k-1)*(B-w) <= 0 := by
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one] at *
    omega
  have hz : (k-1)*(B-w) = 0 := by omega
  have hw' : B-w = 0 := by
    rcases Int.mul_eq_zero.mp hz with h | h
    · omega
    · exact h
  have hwb : w = B := by omega
  subst w
  constructor
  · rfl
  · simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
    omega

-- Scalar congruence underlying the third-label relay, with g=beta-1.
theorem relay_donor (B beta q0 : Int) :
    (B*q0+beta-1)-(beta-1) = B*q0 := by omega

theorem relay_threshold (B beta r0 : Int) (hB : 2 <= B) (hr : 0 <= r0) :
    1 <= B*r0+B-1 ∧ beta <= B*r0+B-1+(beta-1) := by
  have h := Int.mul_nonneg (show 0 <= B by omega) hr
  omega

#print axioms bridge
#print axioms ranked_cycle
#print axioms one_unit_deficit
#print axioms relay_donor
#print axioms relay_threshold
end LexCycle39
