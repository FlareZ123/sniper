import Std

/- Arithmetic certificate for the acyclic port-matching proof.
   Lean 4.36.0-rc2, standard library only.
   This checks all numerical branch bounds, not the combinatorial reductions. -/
namespace Sniper.FibPort

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

@[simp] theorem fib_zero : fib 0 = 0 := rfl
@[simp] theorem fib_one : fib 1 = 1 := rfl
@[simp] theorem fib_two_step (n : Nat) : fib (n+2) = fib (n+1) + fib n := rfl

theorem fib_mono_step (n : Nat) : fib n ≤ fib (n+1) := by
  cases n with
  | zero => decide
  | succ n =>
    change fib (n+1) ≤ fib (n+2)
    rw [fib_two_step]
    exact Nat.le_add_right _ _

theorem fib_pos (n : Nat) : 1 ≤ fib (n+1) := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.le_trans ih (fib_mono_step (n+1))

theorem fib_pos_of_pos (n : Nat) (hn : 0 < n) : 1 ≤ fib n := by
  cases n with
  | zero => omega
  | succ n => exact fib_pos n

theorem fib_add (d n : Nat) :
    fib (d+n+1) = fib (d+1)*fib (n+1) + fib d*fib n := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    cases d with
    | zero => simp [Nat.zero_add]
    | succ d =>
      cases d with
      | zero =>
        have h : 1+n+1 = n+2 := by omega
        rw [h, fib_two_step]
        simp
      | succ d =>
        have h1 := ih (d+1) (by omega)
        have h0 := ih d (by omega)
        have hleft : d+1+1+n+1 = (d+n+1)+2 := by omega
        rw [hleft, fib_two_step]
        rw [show d+n+1+1 = d+1+n+1 by omega, h1, h0]
        rw [show d+1+1+1 = (d+1)+2 by omega, fib_two_step]
        rw [show d+1+2 = (d+1)+2 by rfl, fib_two_step]
        have hrec : fib (d+1+1) = fib (d+1)+fib d := rfl
        rw [hrec]
        simp only [Nat.add_mul, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem index_le_fib_succ (d : Nat) : d ≤ fib (d+1) := by
  induction d with
  | zero => decide
  | succ d ih =>
    cases d with
    | zero => decide
    | succ d =>
      have hp := fib_pos d
      have hr := fib_two_step (d+1)
      change d+1+1 ≤ fib (d+1+2)
      omega

theorem index_le_fib_from_five_aux (k : Nat) : k+5 ≤ fib (k+5) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hp : 1 ≤ fib (k+4) := fib_pos (k+3)
    have hr : fib (k+6) = fib (k+5)+fib (k+4) := rfl
    change k+6 ≤ fib (k+6)
    rw [hr]
    omega

theorem index_le_fib_from_five (d : Nat) (hd : 5 ≤ d) : d ≤ fib d := by
  have h := index_le_fib_from_five_aux (d-5)
  have heq : d-5+5=d := by omega
  rwa [heq] at h

theorem index_le_fib_plus_one_small (d : Nat) (hlo : 0<d) (hhi : d≤4) :
    d ≤ fib d+1 := by
  have hc : d=1 ∨ d=2 ∨ d=3 ∨ d=4 := by omega
  rcases hc with h|h|h|h <;> subst d <;> decide

theorem coeff_bound {a b c d X Y : Nat} (ha : a≤c) (hb : b≤d) :
    a*X+b*Y ≤ c*X+d*Y :=
  Nat.add_le_add (Nat.mul_le_mul_right X ha) (Nat.mul_le_mul_right Y hb)

theorem coeff_trade {a b c d X Y : Nat} (ha : a+1≤c) (hb : b≤d+1) (hYX : Y≤X) :
    a*X+b*Y ≤ c*X+d*Y := by
  calc
    a*X+b*Y ≤ a*X+(d+1)*Y := coeff_bound (Nat.le_refl _) hb
    _ = a*X+d*Y+Y := by simp [Nat.add_mul, Nat.add_assoc]
    _ ≤ a*X+d*Y+X := Nat.add_le_add_left hYX _
    _ = (a+1)*X+d*Y := by simp [Nat.add_mul, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]
    _ ≤ c*X+d*Y := coeff_bound ha (Nat.le_refl _)

theorem prod_plus_one_le_fib (a b : Nat) : a*b+1 ≤ fib (a+b+1) := by
  rw [fib_add]
  by_cases ha : a=0
  · subst a
    simp
    exact fib_pos b
  by_cases hb : b=0
  · subst b
    simp
    exact fib_pos a
  have hprod := Nat.mul_le_mul (index_le_fib_succ a) (index_le_fib_succ b)
  have hpos := Nat.mul_le_mul (fib_pos_of_pos a (by omega)) (fib_pos_of_pos b (by omega))
  change 1 ≤ fib a * fib b at hpos
  omega

-- One-port owner, with d sources and n=b-d ordinary ports left.
theorem one_port (d n : Nat) (hd : 0<d) :
    d*fib (n+1) + fib n ≤ fib (d+n+1) := by
  rw [fib_add]
  have h := coeff_bound (X:=fib (n+1)) (Y:=fib n)
    (index_le_fib_succ d) (fib_pos_of_pos d hd)
  simpa using h

-- Unowned ordinary anchor: one-port branch without omission.
theorem anchor_port (d n : Nat) (hd : 0<d) :
    d*fib (n+1) ≤ fib (d+n+1) :=
  Nat.le_trans (Nat.le_add_right _ _) (one_port d n hd)

-- A two-port owner, no source accessing both ports. d1/d2 split the sources.
-- Avoids the intermediate floor(d^2/4) estimate entirely.
theorem two_port_no_double (d1 d2 n : Nat) (hd : 0<d1+d2) :
    (d1*d2)*fib (n+1) + (d1+d2)*fib n ≤ fib (d1+d2+n+1) := by
  rw [fib_add]
  have hp := prod_plus_one_le_fib d1 d2
  by_cases h : 5≤d1+d2
  · exact coeff_bound (by omega) (index_le_fib_from_five _ h)
  · exact coeff_trade hp (index_le_fib_plus_one_small _ hd (by omega)) (fib_mono_step n)

-- One source accessing both ports.
theorem two_port_one_double (d n : Nat) (hd : 0<d) :
    (d-1)*fib (n+1) + 2*fib n ≤ fib (d+n+1) := by
  rw [fib_add]
  apply coeff_trade
  · have h := index_le_fib_succ d
    omega
  · have h := fib_pos_of_pos d hd
    omega
  · exact fib_mono_step n

-- Two sources accessing both ports.
theorem two_port_two_double (d n : Nat) (hd : 2≤d) :
    2*fib (n+1) ≤ fib (d+n+1) := by
  rw [fib_add]
  have h := Nat.mul_le_mul_right (fib (n+1)) (Nat.le_trans hd (index_le_fib_succ d))
  exact Nat.le_trans h (Nat.le_add_right _ _)

#print axioms one_port
#print axioms anchor_port
#print axioms two_port_no_double
#print axioms two_port_one_double
#print axioms two_port_two_double

end Sniper.FibPort
