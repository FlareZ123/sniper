import Lean

/-! Agent 23. Arithmetic and integral cocycle core for compressing the rank
    of the binary cyclic-source construction. The finite-field restriction
    count and the interpretation as group roots are proved in the manuscript. -/
namespace BinaryCompression23

-- The binary-carry sum (twice the zero fibre, one of every positive weight).
def carrySum : Nat → Nat
  | 0 => 2
  | n+1 => carrySum n + 2^(n+1)

theorem carrySum_eq (n : Nat) : carrySum n = 2^(n+1) := by
  induction n with
  | zero => decide
  | succ n ih => simp only [carrySum, ih, Nat.pow_succ]; omega

-- Integer parity cocycles are additive modulo 2 in each argument.
def parity (x : Int) : Int := x % 2

theorem parity_sum (x y : Int) :
    parity (x+y) = parity (parity x + parity y) := by
  simp [parity, Int.add_emod]

theorem parity_prod (x y : Int) :
    parity (x*y) = parity (parity x * parity y) := by
  simp [parity, Int.mul_emod]

-- A bilinear coordinate over F_2, written over the integers before reduction.
theorem bilinear_cocycle (x y b c : Int) :
    parity (x*b + (x+y)*c) = parity (y*c + x*(b+c)) := by
  congr 1
  simp [Int.add_mul, Int.mul_add]
  omega

-- Order 2 central cocycle disappears from 2^e-th powers when e >= 2.
theorem extra_cocycle_killed (e c : Nat) (he : 2 ≤ e) :
    (2^(e-1)*c) % 2 = 0 := by
  have h : e-1 = (e-2)+1 := by omega
  rw [h, Nat.pow_succ]
  simp [Nat.mul_comm, Nat.mul_mod]

-- Integer sign/shear action, with x,y binary. The original source proof
-- uses this on each independent long coordinate and sums central shifts.
def sign (x : Int) : Int := 1-2*x

theorem action_compose (x y v : Int) (hx : x=0 ∨ x=1) (hy : y=0 ∨ y=1) :
    sign x * (sign y * v) = sign (parity (x+y)) * v ∧
    y*v + x*(sign y*v) = parity (x+y)*v := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> simp [sign, parity] <;> omega

-- Commuting long coordinates force the central shear difference to vanish.
-- n is e+2^i in the actual group and hence n >= e+1.
theorem shear_commute (e n : Nat) (a : Int) (hn : e+1 ≤ n)
    (h : (2:Int)^n ∣ 2*a) : (2:Int)^e ∣ a := by
  have he : n = e+1+(n-(e+1)) := by omega
  have hh : (2:Int)^(e+1) ∣ (2:Int)^n := by
    have hp : (2:Int)^n = (2:Int)^(e+1)*(2:Int)^(n-(e+1)) := by
      rw [← Int.pow_add]
      exact congrArg (fun k : Nat => (2:Int)^k) he
    rw [hp]
    exact Int.dvd_mul_right _ _
  have hd := Int.dvd_trans hh h
  rw [Int.pow_succ, Int.mul_comm ((2:Int)^e) 2] at hd
  exact (Int.mul_dvd_mul_iff_left (by decide : (2:Int) ≠ 0)).mp hd

-- Union-bound counting. Number of alternating forms is 2^C, and fixing
-- their restriction to a k-subspace gives 2^(C-binomial(k,2)) choices.
-- We formulate the count in terms of C and R; the manuscript proves the
-- finite-field basis change making R independent constraints.
theorem bad_count_lt (C R d k t : Nat) (hR : R ≤ C)
    (h : d*k < t*R) :
    2^(d*k) * 2^(t*(C-R)) < 2^(t*C) := by
  rw [← Nat.pow_add]
  apply Nat.pow_lt_pow_right (by decide)
  have hh : t*(C-R)+t*R = t*C := by
    rw [← Nat.mul_add]
    congr 1
    omega
  omega

-- With R=k(k-1)/2, t(k-1)>2d gives the strict union bound.
theorem restriction_budget (d k t R : Nat) (hk : 0 < k)
    (hR : 2*R = k*(k-1)) (h : 2*d < t*(k-1)) : d*k < t*R := by
  have h1 := Nat.mul_lt_mul_of_pos_right h hk
  have h2 : (2*d)*k = 2*(d*k) := by ac_rfl
  have h3 : (t*(k-1))*k = t*(2*R) := by rw [hR]; ac_rfl
  rw [h2, h3] at h1
  have h4 : t*(2*R) = 2*(t*R) := by ac_rfl
  omega

-- Taking k=t+2, and t^2 >= 2d, makes the union bound strict.
theorem square_budget (d t : Nat) (ht : 0 < t) (h : 2*d ≤ t*t) :
    2*d < t*((t+2)-1) := by
  have he : t+2-1=t+1 := by omega
  rw [he, Nat.mul_succ]
  omega

-- A numerical rank budget: kernel d+1+t, projection < t+2.
theorem rank_budget (d t ker im r : Nat)
    (hk : ker ≤ d+1+t) (hi : im < t+2) (hr : r = ker+im) :
    r ≤ d+2*t+2 := by omega

-- A convenient padding choice for all large ranks. For m^2 <= r and
-- r < (m+1)^2, choose d=r-4m-6 and t=2m+2. Then t^2 >= 2d and
-- d+2t+2 <= r. Thus r-d=O(sqrt r), with no continuity assumption.
theorem padding_budget (r m : Nat) (hlo : 4*m+6 ≤ r)
    (hhi : r < (m+1)*(m+1)) :
    let d := r-(4*m+6)
    let t := 2*m+2
    2*d ≤ t*t ∧ d+2*t+2 ≤ r ∧ r-d=4*m+6 := by
  dsimp
  have hh : (2*m+2)*(2*m+2) = 4*((m+1)*(m+1)) := by
    rw [show 2*m+2=2*(m+1) by omega]
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [hh]
  omega

#print axioms carrySum_eq
#print axioms parity_sum
#print axioms parity_prod
#print axioms bilinear_cocycle
#print axioms extra_cocycle_killed
#print axioms action_compose
#print axioms shear_commute
#print axioms bad_count_lt
#print axioms restriction_budget
#print axioms square_budget
#print axioms rank_budget
#print axioms padding_budget
end BinaryCompression23
