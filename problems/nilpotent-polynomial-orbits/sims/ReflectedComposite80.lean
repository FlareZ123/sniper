import Std

set_option maxHeartbeats 1000000

namespace ReflectedComposite80

def iter (f : Int → Int) : Nat → Int → Int
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_add (f : Int → Int) (m n : Nat) (x : Int) :
    iter f (m+n) x = iter f n (iter f m x) := by
  induction n with
  | zero => simp [iter]
  | succ n ih => simp [iter, ih]

theorem return_mul (f : Int → Int) (n k : Nat) (x : Int)
    (h : iter f n x = x) : iter f (k*n) x = x := by
  induction k with
  | zero => simp [iter]
  | succ k ih => rw [Nat.succ_mul, iter_add, ih, h]

theorem return_shift (f : Int → Int) (u d : Nat) (x : Int)
    (hu : 1 ≤ u) (hd : 1 ≤ d) (h : iter f (u-1) x = x) :
    iter f (d*u-1) x = iter f (d-1) x := by
  have heq : d*u-1 = d*(u-1)+(d-1) := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
    have hp : d ≤ d*u := by
      calc d = d*1 := by simp
           _ ≤ d*u := Nat.mul_le_mul_left d hu
    omega
  rw [heq, iter_add, return_mul f (u-1) d x h]

theorem contraction_step (x y k : Int) (h : y = x * (2*k)) : ∃ t : Int, y = 2*x*t := by
  exact ⟨k, by grind⟩

theorem doubling_factor (P u a c : Int) (hP : P % 2 = 0) (hu : u % 2 = 1) :
    ∃ w : Int, P*u*(1+(1+4*a))+(P*u)^2*(2*c)=2*P*w ∧ w%2=1 := by
  refine ⟨u*(1+2*a)+P*u*u*c, ?_, ?_⟩
  · grind
  · rw [Int.add_emod, Int.mul_emod, hu, Int.add_emod]
    simp [Int.mul_emod, hP]

theorem odd_power_plus_dvd (x : Int) (n : Nat) : x+1 ∣ x^(2*n+1)+1 := by
  induction n with
  | zero => simp [Int.pow_one]
  | succ n ih =>
    obtain ⟨k,hk⟩ := ih
    refine ⟨x^2*k-(x-1), ?_⟩
    have hpow : 2*(n+1)+1 = (2*n+1)+2 := by omega
    rw [hpow, Int.pow_add]
    have heq : x^(2*n+1) = (x+1)*k-1 := by omega
    rw [heq]
    grind

theorem common_divisor (x : Int) (V S : Nat) :
    x+1 ∣ x^(2*V+1)+1 ∧ x+1 ∣ x^(2*V+1)-x^(2*S+1) := by
  have hV := odd_power_plus_dvd x V
  have hS := odd_power_plus_dvd x S
  refine ⟨hV, ?_⟩
  obtain ⟨b,hb⟩ := hV
  obtain ⟨c,hc⟩ := hS
  exact ⟨b-c, by grind⟩

theorem shifted_gcd (a b e L : Int) (ha : L ∣ a+e) (_hb : L ∣ b)
    (_hc : L ∣ b-(a+e)) (hd : L ∣ a-e) (he : e=1 ∨ e= -1) : L ∣ 2 := by
  obtain ⟨k,hk⟩ := ha
  obtain ⟨j,hj⟩ := hd
  rcases he with he | he
  · exact ⟨k-j, by grind⟩
  · exact ⟨j-k, by grind⟩

theorem five_nonresidue (e : Int) (h : e % 5 = 2 ∨ e % 5 = 3) :
    ∀ x : Int, x^2 % 5 ≠ e % 5 := by
  intro x hx
  have h0 : 0 ≤ x % 5 := Int.emod_nonneg _ (by decide)
  have h1 : x % 5 < 5 := Int.emod_lt_of_pos _ (by decide)
  rw [Int.pow_succ, Int.pow_one, Int.mul_emod] at hx
  have hc : x%5=0 ∨ x%5=1 ∨ x%5=2 ∨ x%5=3 ∨ x%5=4 := by omega
  rcases hc with h2|h2|h2|h2|h2 <;> rw [h2] at hx <;> omega

#print axioms return_shift
#print axioms doubling_factor
#print axioms common_divisor
#print axioms shifted_gcd
#print axioms five_nonresidue
end ReflectedComposite80
