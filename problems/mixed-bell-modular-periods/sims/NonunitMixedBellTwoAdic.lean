import Std

/-! Universal arithmetic certificates for the two-adic cancellations in
nonunit-weight mixed Bell periods. The normalized powers c3,c5 encode
(3^(2^(s+1))-1)/2^(s+3), (5^(2^(s+1))-1)/2^(s+3).
The d3,d5,d6 residues are the normalized tail differences of the literal
Stirling sequences S(n,3), S(n,5), S(n,6), after clearing the odd denominators.
The manuscript proves that inclusion-exclusion identifies those differences. -/
namespace NonunitMixedBellTwoAdic

def c (base : Nat) : Nat → Nat
  | 0 => base
  | s+1 => c base s * (1+2^(s+2)*c base s)

theorem pow_normalized (r b : Nat) (h : r^2=1+8*b) (s : Nat) :
    r^(2^(s+1)) = 1+2^(s+3)*c b s := by
  induction s with
  | zero => simpa [c] using h
  | succ s ih =>
    rw [show 2^(s+1+1)=2^(s+1)*2 by rw [Nat.pow_succ], Nat.pow_mul, ih, c]
    rw [show 2^(s+1+3)=2^(s+3)*2 by rw [show s+1+3=s+3+1 by omega, Nat.pow_succ]]
    rw [show 2^(s+3)=2^(s+2)*2 by rw [show s+3=s+2+1 by omega, Nat.pow_succ]]
    generalize 2^(s+2) = z
    generalize c b s = w
    grind

theorem pow4_dvd (s : Nat) : 2^(s+2)%4=0 := by
  rw [Nat.pow_add, Nat.mul_mod]
  simp

theorem mul4 {a b c d : Nat} (h : a%4=b%4) (h' : c%4=d%4) : (a*c)%4=(b*d)%4 := by
  calc
    _ = (a%4*(c%4))%4 := Nat.mul_mod ..
    _ = (b%4*(d%4))%4 := by rw [h,h']
    _ = _ := (Nat.mul_mod ..).symm

theorem add4 {a b c d : Nat} (h : a%4=b%4) (h' : c%4=d%4) : (a+c)%4=(b+d)%4 := by
  calc
    _ = (a%4+c%4)%4 := Nat.add_mod ..
    _ = (b%4+d%4)%4 := by rw [h,h']
    _ = _ := (Nat.add_mod ..).symm

theorem pow4 {a b : Nat} (h : a%4=b%4) (n : Nat) : a^n%4=b^n%4 := by
  rw [Nat.pow_mod a n 4, Nat.pow_mod b n 4, h]

theorem c_residue (b s : Nat) : c b s %4=b%4 := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [c]
    calc
      _ = (b*(1+0*c b s))%4 := mul4 ih (add4 rfl (mul4 (pow4_dvd s) rfl))
      _ = _ := by simp

theorem pow3_residue (n : Nat) : 3^n %4 = if n%2=0 then 1 else 3 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod, ih]
    split <;> split <;> omega

theorem pow5_residue (n : Nat) : 5^n %4=1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

def d3 (s n : Nat) : Nat := (3*3^n*c 1 s)%4
def d5 (s n : Nat) : Nat := (3*(5^n*c 3 s+10*3^n*c 1 s))%4
def d6 (s n : Nat) : Nat := (3*5^n*c 3 s+10*3^n*c 1 s)%2

theorem d3_residue (s n : Nat) : d3 s n = if n%2=0 then 3 else 1 := by
  unfold d3
  calc
    _ = (3*(if n%2=0 then 1 else 3)*1)%4 := mul4 (mul4 rfl (by rw [pow3_residue]; split <;> decide)) (c_residue 1 s)
    _ = _ := by split <;> decide

theorem d5_residue (s n : Nat) : d5 s n = 3 := by
  unfold d5
  calc
    _ = (3*(1*3+10*(if n%2=0 then 1 else 3)*1))%4 := by
      apply mul4 rfl (add4 (mul4 (pow5_residue n) (c_residue 3 s)) (mul4 (mul4 rfl ?_) (c_residue 1 s)))
      rw [pow3_residue]; split <;> decide
    _ = _ := by split <;> decide

theorem mod2_of_mod4 (x : Nat) : x%2=(x%4)%2 := by omega

theorem d6_residue (s n : Nat) : d6 s n = 1 := by
  unfold d6
  rw [mod2_of_mod4]
  have he : (3*5^n*c 3 s+10*3^n*c 1 s)%4=(3*1*3+10*(if n%2=0 then 1 else 3)*1)%4 := by
    apply add4 (mul4 (mul4 rfl (pow5_residue n)) (c_residue 3 s)) (mul4 (mul4 rfl ?_) (c_residue 1 s))
    rw [pow3_residue]; split <;> decide
  rw [he]
  split <;> decide

-- All quantities below are residues of the corresponding normalized
-- difference; -2 equals +2 modulo 4, and d6 needs only its residue modulo 2.
def cancel0 (u s n : Nat) : Nat :=
  (u^3*d3 s n + 2*u^4*d3 s n + u^5*d5 s n + 2*u^6*d6 s n)%4

def cancel1 (u s n : Nat) : Nat := (3*u^2*d3 s n+5*u^4*d5 s n)%4

def cancel4 (u s n : Nat) : Nat := (3*d3 s n+5*u*d5 s n)%4

theorem odd_mod4 (u : Nat) (h : u%2=1) : u%4=1 ∨ u%4=3 := by omega

theorem odd4_reduction (u : Nat) : u%4=(u%4)%4 := (Nat.mod_mod ..).symm

theorem cancel0_exact (u s n : Nat) (hu : u%2=1) :
    cancel0 u s n = if n%2=0 then 2 else 0 := by
  unfold cancel0
  rw [d3_residue, d5_residue, d6_residue]
  let t := if n%2=0 then 3 else 1
  change (u^3*t+2*u^4*t+u^5*3+2*u^6*1)%4 = _
  have he : (u^3*t+2*u^4*t+u^5*3+2*u^6*1)%4 = ((u%4)^3*t+2*(u%4)^4*t+(u%4)^5*3+2*(u%4)^6*1)%4 :=
    add4 (add4 (add4 (mul4 (pow4 (odd4_reduction u) 3) rfl) (mul4 (mul4 rfl (pow4 (odd4_reduction u) 4)) rfl)) (mul4 (pow4 (odd4_reduction u) 5) rfl)) (mul4 (mul4 rfl (pow4 (odd4_reduction u) 6)) rfl)
  rw [he]
  rcases odd_mod4 u hu with h|h <;> rw [h] <;> dsimp only [t] <;> split <;> decide

theorem cancel1_exact (u s n : Nat) (hu : u%2=1) :
    cancel1 u s n = if n%2=0 then 0 else 2 := by
  unfold cancel1
  rw [d3_residue, d5_residue]
  let t := if n%2=0 then 3 else 1
  change (3*u^2*t+5*u^4*3)%4 = _
  have he : (3*u^2*t+5*u^4*3)%4=(3*(u%4)^2*t+5*(u%4)^4*3)%4 :=
    add4 (mul4 (mul4 rfl (pow4 (odd4_reduction u) 2)) rfl) (mul4 (mul4 rfl (pow4 (odd4_reduction u) 4)) rfl)
  rw [he]
  rcases odd_mod4 u hu with h|h <;> rw [h] <;> dsimp only [t] <;> split <;> decide

theorem cancel4_exact (u s n : Nat) (hu : u%2=1) :
    cancel4 u s n = if u%4=(if n%2=0 then 3 else 1) then 2 else 0 := by
  unfold cancel4
  rw [d3_residue, d5_residue]
  let t := if n%2=0 then 3 else 1
  change (3*t+5*u*3)%4 = _
  have he : (3*t+5*u*3)%4=(3*t+5*(u%4)*3)%4 := add4 rfl (mul4 (mul4 rfl (odd4_reduction u)) rfl)
  rw [he]
  rcases odd_mod4 u hu with h|h <;> rw [h] <;> dsimp only [t] <;> split <;> decide

#print axioms pow_normalized
#print axioms c_residue
#print axioms cancel0_exact
#print axioms cancel1_exact
#print axioms cancel4_exact
end NonunitMixedBellTwoAdic
