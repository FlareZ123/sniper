import NoncentralSimple43
namespace NoncentralSimple43

/-- Balancing the two sides increases their falling-factor product. -/
theorem balance_factor (m r s i : Nat) (hi : i≤r) (hrs : r≤s) (hms : r+s≤m) :
    (r-i)*(m-r-i) ≤ (s-i)*(m-s-i) := by
  let R := r-i
  let a := s-r
  let b := m-s-r
  have h1 : s-i = R+a := by dsimp [R,a]; omega
  have h2 : m-s-i = R+b := by dsimp [R,b]; omega
  have h3 : m-r-i = R+a+b := by dsimp [R,a,b]; omega
  change R*(m-r-i) ≤ (s-i)*(m-s-i)
  rw [h1,h2,h3]
  calc
    R*(R+a+b) ≤ R*(R+a+b)+a*b := Nat.le_add_right _ _
    _ = (R+a)*(R+b) := by simp only [Nat.mul_add,Nat.add_mul]; ac_rfl

def alphaNum (m r D d : Nat) : Nat := (D-d)*falling r d*falling (m-r) d
def alphaDen (m s d : Nat) : Nat := falling s d*falling (m-s) d

/-- Exact cross multiplication of alpha_(d+1) <= alpha_d.
    For d+1<D the denominators are positive in the intended domain. -/
theorem alpha_step (m r s D d : Nat) (hi : d≤r) (hrs : r≤s) (hms : r+s≤m) :
    alphaNum m r D (d+1)*alphaDen m s d ≤
      alphaNum m r D d*alphaDen m s (d+1) := by
  have hc : D-(d+1) ≤ D-d := by omega
  have hf := balance_factor m r s d hi hrs hms
  have hp := Nat.mul_le_mul hc hf
  have h := Nat.mul_le_mul_right
    (falling r d*falling (m-r) d*falling s d*falling (m-s) d) hp
  calc
    _ = ((D-(d+1))*((r-d)*(m-r-d)))*
        (falling r d*falling (m-r) d*falling s d*falling (m-s) d) := by
      simp only [alphaNum,alphaDen,falling]; ac_rfl
    _ ≤ _ := by
      calc
        _ ≤ ((D-d)*((s-d)*(m-s-d)))*
          (falling r d*falling (m-r) d*falling s d*falling (m-s) d) := h
        _ = _ := by simp only [alphaNum,alphaDen,falling]; ac_rfl

/-- The falling product can also be peeled from its first factor. -/
theorem falling_head (n k : Nat) : falling (n+1) (k+1) = (n+1)*falling n k := by
  induction k with
  | zero => simp [falling]
  | succ k ih =>
    rw [falling,ih,falling]
    have he : n+1-(k+1)=n-k := by omega
    rw [he,Nat.mul_assoc]

/-- Prefix truncation of the exact first-matching inequality. -/
def matchingPrefix (m r t T k : Nat) : Prop :=
  (t+1)*falling (m-t) k ≤ (r+1)*T*falling (t+k) k

theorem prefix_step (m r t T k : Nat) (hm : 2*r+2≤m) (hk : k+1≤r-t)
    (h : matchingPrefix m r t T (k+1)) : matchingPrefix m r t T k := by
  have hfactor : t+k+1 ≤ m-t-k := by omega
  have hpos : 0 < t+k+1 := by omega
  unfold matchingPrefix at h ⊢
  rw [falling,show t+(k+1)=t+k+1 by omega, falling_head] at h
  have h' : (t+1)*falling (m-t) k*(t+k+1) ≤
      (t+1)*falling (m-t) k*(m-t-k) := Nat.mul_le_mul_left _ hfactor
  have h'' : (t+1)*falling (m-t) k*(t+k+1) ≤
      ((r+1)*T*falling (t+k) k)*(t+k+1) := by
    apply Nat.le_trans h'
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  exact Nat.le_of_mul_le_mul_right h'' hpos

/-- Any matchingPrefix of a valid full product inequality is valid. -/
theorem prefix_truncation (m r t T k j : Nat) (hm : 2*r+2≤m)
    (hk : k+j≤r-t) (h : matchingPrefix m r t T (k+j)) : matchingPrefix m r t T k := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
    have h' : matchingPrefix m r t T (k+j+1) := by simpa [Nat.add_assoc] using h
    apply ih (by omega)
    exact prefix_step m r t T (k+j) hm (by omega) h'

#print axioms balance_factor
#print axioms alpha_step
#print axioms prefix_step
#print axioms prefix_truncation
end NoncentralSimple43
