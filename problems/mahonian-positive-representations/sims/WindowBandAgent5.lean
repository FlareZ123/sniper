import Std

namespace WindowBandAgent5

/-- A positive pair has no good bridge of B+1 equally spaced intermediates.
    We formalize precisely the finite condition used in the long-distance induction. -/
def NoSpacedBridge (bad : Nat → Nat → Prop) (B L : Nat) : Prop :=
  ∀ i j, i < j → bad i j → i + (B+2)*L ≤ j →
    (∀ a, 1 ≤ a → a ≤ B+1 → ¬ bad i (i+a*L)) →
    (∀ a, 1 ≤ a → a ≤ B+1 → ¬ bad (i+a*L) j) →
    (∀ a b, 1 ≤ a → a < b → b ≤ B+1 →
      ¬ bad (i+a*L) (i+b*L)) → False

/-- Absence in a finite band extends to the entire interval, assuming the bridge obstruction. -/
theorem band_propagates (bad : Nat → Nat → Prop) (B L lo hi : Nat)
    (hL : 0 < L) (bridge : NoSpacedBridge bad B L)
    (base : ∀ i j, lo ≤ i → j ≤ hi → L ≤ j-i → j-i ≤ (B+2)*L → ¬ bad i j) :
    ∀ i j, lo ≤ i → j ≤ hi → L ≤ j-i → ¬ bad i j := by
  intro i j hlo hhi hd
  let P : Nat → Prop := fun d => ∀ x y, lo ≤ x → y ≤ hi → y-x=d → L≤d → ¬ bad x y
  have all : ∀ d, P d := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro x y hx hy he hld
      by_cases small : d ≤ (B+2)*L
      · exact base x y hx hy (by omega) (by omega)
      · intro hb
        have hxy : x < y := by omega
        have hroom : x+(B+2)*L ≤ y := by omega
        apply bridge x y hxy hb hroom
        · intro a ha hab
          have h1 : L ≤ a*L := by
            calc L = 1*L := by simp
                 _ ≤ a*L := Nat.mul_le_mul_right L ha
          have h2 : a*L < (B+2)*L := Nat.mul_lt_mul_of_pos_right (by omega) hL
          exact ih (a*L) (by omega) x (x+a*L) hx (by omega) (by omega) h1
        · intro a ha hab
          have h1 : L ≤ a*L := by
            calc L = 1*L := by simp
                 _ ≤ a*L := Nat.mul_le_mul_right L ha
          have h2 : (a+1)*L ≤ (B+2)*L := Nat.mul_le_mul_right L (by omega)
          rw [Nat.add_mul, Nat.one_mul] at h2
          exact ih (y-(x+a*L)) (by omega) (x+a*L) y (by omega) hy rfl (by omega)
        · intro a b ha hab hbc
          have h1 : (a+1)*L ≤ b*L := Nat.mul_le_mul_right L (by omega)
          rw [Nat.add_mul, Nat.one_mul] at h1
          have h2 : b*L < (B+2)*L := Nat.mul_lt_mul_of_pos_right (by omega) hL
          exact ih ((x+b*L)-(x+a*L)) (by omega) (x+a*L) (x+b*L) (by omega) (by omega) rfl (by omega)
  exact all (j-i) i j hlo hhi rfl hd

/-- One high-window cost allocation: with integer positive weights, D incidences
    per selected vertex and at most double counting, the residual pays C each. -/
theorem high_window_budget (D C q incid mass : Nat)
    (hD : 2*C ≤ D) (hinc : D*q ≤ incid) (hcount : incid ≤ 2*mass) : C*q ≤ mass := by
  have h := Nat.mul_le_mul_right q hD
  rw [Nat.mul_assoc] at h
  omega

/-- If every bad pair in a low interval at distance d≤R requires at least one
    of two endpoint incidences except for the mediators, then the mediator
    lower bound used in the greedy independent-set step is exact. -/
theorem mediator_budget (B D d badM goodM : Nat)
    (hD : 0 < D) (hd : (B+2)*D ≤ d)
    (htotal : d-1 ≤ badM+goodM) (hbad : badM ≤ 2*(D-1)) : B*D < goodM := by
  rw [Nat.add_mul] at hd
  omega

/-- Counting bound for the greedy independent-set proof: each selected mediator
    consumes at most D vertices, so more than BD vertices forces >B selections. -/
theorem greedy_budget (B D m s : Nat) (hm : B*D < m) (hs : m ≤ s*D) : B < s := by
  apply Nat.lt_of_not_ge
  intro h
  have hle : s ≤ B := by omega
  have := Nat.mul_le_mul_right D hle
  omega

#print axioms band_propagates
#print axioms high_window_budget
#print axioms mediator_budget
#print axioms greedy_budget

end WindowBandAgent5
