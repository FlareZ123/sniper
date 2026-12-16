import Std

namespace OrbitCondensation69

/-- b-scaled rising factorial: V_j = product_{i=1}^j (a+b*i).
    For positive a,b, V_j/b^j = (a/b+1)_j. -/
def V (a b : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => V a b n * (a + b * (n+1))

theorem factor_mono (a b u v : Nat) (h : u ≤ v) :
    a + b * u ≤ a + b * v := by
  exact Nat.add_le_add_left (Nat.mul_le_mul_left b h) a

/-- Transfer any mass t from the smaller base to the larger base. -/
theorem transfer (a b u v t : Nat) (h : u ≤ v) :
    V a b (u+t) * V a b v ≤ V a b u * V a b (v+t) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hf : a + b * (u+t+1) ≤ a + b * (v+t+1) :=
      factor_mono a b _ _ (by omega)
    calc
      V a b (u+(t+1)) * V a b v =
          (V a b (u+t) * V a b v) * (a+b*(u+t+1)) := by
            rw [show u+(t+1)=u+t+1 by omega, V]; ac_rfl
      _ ≤ (V a b u * V a b (v+t)) * (a+b*(v+t+1)) :=
          Nat.mul_le_mul ih hf
      _ = V a b u * V a b (v+(t+1)) := by
            rw [show v+(t+1)=v+t+1 by omega, V]; ac_rfl

/-- Exact symmetric product bound, for every h not exceeding either index. -/
theorem extremal_pair (a b i j h : Nat) (hi : h ≤ i) (hj : h ≤ j) :
    V a b i * V a b j ≤ V a b h * V a b (i+j-h) := by
  have e := transfer a b h j (i-h) hj
  simpa only [show h+(i-h)=i by omega, show j+(i-h)=i+j-h by omega] using e

/-- Endpoint domination for positive indices. -/
theorem endpoints (a b i j : Nat) (hi : 1 ≤ i) (hj : 1 ≤ j) :
    V a b i * V a b j ≤ V a b 1 * V a b (i+j-1) :=
  extremal_pair a b i j 1 hi hj

/-- Interior terms are down by the final rising-factor after moving a unit. -/
theorem inner_one (a b i j : Nat) (hi : 2 ≤ i) (hj : 2 ≤ j) :
    (V a b i * V a b j) * (a+b*(i+j-1)) ≤
      V a b 2 * V a b (i+j-1) := by
  have e := Nat.mul_le_mul_right (a+b*(i+j-1)) (extremal_pair a b i j 2 hi hj)
  calc
    (V a b i * V a b j) * (a+b*(i+j-1)) ≤
      (V a b 2 * V a b (i+j-2)) * (a+b*(i+j-1)) := e
    _ = V a b 2 * V a b (i+j-1) := by
      have hstep : V a b (i+j-1) = V a b (i+j-2) * (a+b*(i+j-1)) := by
        conv => lhs; rw [show i+j-1=(i+j-2)+1 by omega]
        rw [V, show i+j-2+1=i+j-1 by omega]
      rw [hstep]; ac_rfl

/-- Deep interior terms are down by two final rising factors. -/
theorem inner_two (a b i j : Nat) (hi : 3 ≤ i) (hj : 3 ≤ j) :
    (V a b i * V a b j) * (a+b*(i+j-2)) * (a+b*(i+j-1)) ≤
      V a b 3 * V a b (i+j-1) := by
  have e := extremal_pair a b i j 3 hi hj
  calc
    _ ≤ ((V a b 3 * V a b (i+j-3)) * (a+b*(i+j-2))) *
        (a+b*(i+j-1)) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ e)
    _ = _ := by
      have hstep : V a b (i+j-1) = V a b (i+j-2) * (a+b*(i+j-1)) := by
        conv => lhs; rw [show i+j-1=(i+j-2)+1 by omega]
        rw [V, show i+j-2+1=i+j-1 by omega]
      have hstep2 : V a b (i+j-2) = V a b (i+j-3) * (a+b*(i+j-2)) := by
        conv => lhs; rw [show i+j-2=(i+j-3)+1 by omega]
        rw [V, show i+j-3+1=i+j-2 by omega]
      rw [hstep, hstep2]; ac_rfl

/-- Count for two labels: connected weight 2*t_2 = a*(a+2b). -/
theorem two_label_count (a b : Nat) :
    2 * a * (a+b) = a*a + a*(a+2*b) := by grind

#print axioms transfer
#print axioms extremal_pair
#print axioms endpoints
#print axioms inner_one
#print axioms inner_two
#print axioms two_label_count
end OrbitCondensation69
