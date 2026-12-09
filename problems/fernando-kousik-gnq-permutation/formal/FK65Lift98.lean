import Std
open Lean.Grind
namespace FK65Lift98
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
variable {F : Type} [Field F] [IsCharP F 2]

def B : Nat → F → F
  | 0, x => x
  | n+1, x => (B n x)^2

theorem B_eq_pow (k : Nat) (x : F) : B k x=x^(2^k) := by
  induction k with
  | zero => simp [B, Semiring.pow_one]
  | succ k ih =>
    rw [B, ih, Nat.pow_succ, Nat.mul_two, Semiring.pow_add]
    grind

theorem B_add (k : Nat) (x y : F) : B k (x+y)=B k x+B k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_mul (k : Nat) (x y : F) : B k (x*y)=B k x*B k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_one (k : Nat) : B k (1:F)=1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_pow (k n : Nat) (x : F) : B k (x^n)=(B k x)^n := by
  induction n with
  | zero => simp [Semiring.pow_zero, B_one]
  | succ n ih => rw [Semiring.pow_succ, B_mul, ih, Semiring.pow_succ]

theorem B_comp (a b : Nat) (x : F) : B (a+b) x=B a (B b x) := by
  induction a with
  | zero => simp [B]
  | succ a ih => rw [Nat.succ_add]; simp only [B, ih]

theorem B_period_multiple (d n : Nat) (x : F) (h : B d x=x) : B (n*d) x=x := by
  induction n with
  | zero => simp [B]
  | succ n ih => rw [Nat.succ_mul, B_comp, h, ih]

theorem B_period (d k : Nat) (x : F) (h : B d x=x) : B k x=B (k%d) x := by
  calc
    B k x = B (k%d+(k/d)*d) x := by rw [Nat.mul_comm (k/d) d, Nat.mod_add_div]
    _ = B (k%d) (B ((k/d)*d) x) := B_comp _ _ _
    _ = B (k%d) x := by rw [B_period_multiple d _ x h]

def S (k : Nat) : Nat → F → F
  | 0, _ => 0
  | e+1, x => x+S k e (B k x)

theorem S_period (d k e : Nat) (x : F) (h : ∀ a : F, B d a=a) : S k e x=S (k%d) e x := by
  induction e generalizing x with
  | zero => rfl
  | succ e ih => simp only [S, B_period d k _ (h _)]; rw [ih]

-- Literal Q6.5 source after S_(e-1)(x)=t+w, w=x^(q^(e-1)).
def source (k n : Nat) (x t w : F) : F :=
  w+x*(x+B k x)^n*(t+w)+(x+B k x)^n*(t+w)*t

def transformed (k n : Nat) (x t : F) : F :=
  let v:=x+t
  t+v+v*B k v*(B k v+B k (B k v))^n

theorem source_frobenius (k n : Nat) (x t w : F) (ht:B k t=t) (hw:B k w=x) :
  B k (source k n x t w)=transformed k n x t := by
  simp only [source, transformed, B_add, B_mul, B_pow, ht, hw]
  have he : B k x+t+(B k (B k x)+t)=B k x+B k (B k x) := by grind
  rw [he]
  grind

theorem power_period (x : F) (n m : Nat) (hm:x^m=1) : x^n=x^(n%m) := by
  have hmul : ∀ j : Nat, x^(j*m)=1 := by
    intro j
    induction j with
    | zero => simp [Semiring.pow_zero]
    | succ j ih => rw [Nat.succ_mul, Semiring.pow_add, ih, hm]; grind
  calc
    x^n = x^(n%m+(n/m)*m) := by rw [Nat.mul_comm (n/m) m, Nat.mod_add_div]
    _ = x^(n%m)*x^((n/m)*m) := Semiring.pow_add _ _ _
    _ = x^(n%m) := by rw [hmul]; grind

-- Only the nonzero base is reduced modulo the multiplicative group order.
theorem transformed_period [DecidableEq F] (d k n m : Nat) (x t : F)
    (h : ∀ a : F, B d a=a)
    (hg : ∀ a : F, a ≠ 0 → a^m=1) (hn:0<n) :
    transformed k n x t =
      let v:=x+t
      let u:=B (k%d) v
      let w:=u+B (k%d) u
      t+v+v*u*(if w=0 then 0 else w^(n%m)) := by
  simp only [transformed, B_period d k _ (h _)]
  split
  next hz =>
    have he : (B (k%d) (x+t)+B (k%d) (B (k%d) (x+t)))^n=0 := by
      rw [hz]
      obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
      rw [Semiring.pow_succ]
      grind
    rw [he]
  next hz => rw [power_period _ n m (hg _ hz)]

-- Natural exponent residue, including r=0 or r=1 where subtraction
-- of two from the representative 2^r alone would be incorrect.
theorem exponent_residue (d k : Nat) (hd : 2 ≤ d) (hk : 2 ≤ k) :
    (2^k-2) % (2^d-1) = (2^(k%d)+(2^d-1)-2) % (2^d-1) := by
  let M := 2^d-1
  have hd4 : 4 ≤ 2^d := Nat.pow_le_pow_right (by decide : 0 < 2) hd
  have hk4 : 4 ≤ 2^k := Nat.pow_le_pow_right (by decide : 0 < 2) hk
  have hm : 2 < M := by omega
  have hD : 2^d % M=1 := by
    rw [show 2^d=1+M by omega, Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod]
    exact Nat.mod_eq_of_lt (by omega)
  have he : 2^k % M=2^(k%d)%M := by
    calc
      2^k % M = 2^(k%d+d*(k/d)) % M := congrArg (fun z : Nat => 2^z % M) (Nat.mod_add_div k d).symm
      _ = 2^(k%d)%M := by rw [Nat.pow_add, Nat.pow_mul, Nat.mul_mod, Nat.pow_mod (2^d), hD, Nat.one_pow, Nat.mod_eq_of_lt (by omega : 1<M), Nat.mul_one, Nat.mod_mod]
  have h1 : (2^k-2+2)%M=(2^k)%M := by rw [Nat.sub_add_cancel (by omega)]
  have h2 : (2^(k%d)+M-2+2)%M=(2^(k%d))%M := by
    rw [Nat.sub_add_cancel (show 2 ≤ 2^(k%d)+M by exact Nat.le_trans (by omega : 2≤M) (Nat.le_add_left _ _)), Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod]
  rw [Nat.add_mod] at h1 h2
  rw [Nat.mod_eq_of_lt hm] at h1 h2
  have h3 := Nat.mod_lt (2^k-2) (by omega : 0<M)
  have h4 := Nat.mod_lt (2^(k%d)+M-2) (by omega : 0<M)
  have hh : ((2^k-2)%M+2)%M=((2^(k%d)+M-2)%M+2)%M := h1.trans (he.trans h2.symm)
  change (2^k-2)%M=(2^(k%d)+M-2)%M
  generalize (2^k-2)%M = a at h3 hh ⊢
  generalize (2^(k%d)+M-2)%M = b at h4 hh ⊢
  change a=b
  by_cases ha : a+2<M <;> by_cases hb : b+2<M
  · rw [Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] at hh; omega
  · rw [Nat.mod_eq_of_lt ha,Nat.mod_eq_sub_mod (by omega : b+2≥M),Nat.mod_eq_of_lt (by omega : b+2-M<M)] at hh; omega
  · rw [Nat.mod_eq_sub_mod (by omega : a+2≥M),Nat.mod_eq_of_lt (by omega : a+2-M<M),Nat.mod_eq_of_lt hb] at hh; omega
  · rw [Nat.mod_eq_sub_mod (by omega : a+2≥M),Nat.mod_eq_of_lt (by omega : a+2-M<M),Nat.mod_eq_sub_mod (by omega : b+2≥M),Nat.mod_eq_of_lt (by omega : b+2-M<M)] at hh; omega

-- Coverage of the residue conditions by the explicit collision table.
theorem cover4 (k : Nat) (h : k%16 ≠ 0) :
  k%4=1 ∨ k%4=3 ∨ k%8=2 ∨ k%8=6 ∨ k%16=4 ∨ k%16=12 ∨ k%32=8 ∨ k%32=24 := by omega

theorem cover5 (k : Nat) (h : ¬ (k%25=0 ∨ (k%5=2 ∧ k%3≠0 ∧ k%4≠0))) :
  k%5=1 ∨ k%5=3 ∨ k%5=4 ∨ k%15=12 ∨ k%20=12 ∨ k%25=5 ∨ k%25=10 ∨ k%25=15 ∨ k%25=20 := by omega

theorem cover6 (k : Nat) (h : k%27 ≠ 0) :
  k%3=1 ∨ k%3=2 ∨ k%9=3 ∨ k%9=6 ∨ k%27=9 ∨ k%27=18 := by omega

theorem cover7 (k : Nat) (h : k%7 ≠ 0) : 1≤k%7 ∧ k%7≤6 := by omega

theorem cover8 (k : Nat) (h : k%16 ≠ 0) :
  k%8=1 ∨ k%8=2 ∨ k%8=3 ∨ k%8=5 ∨ k%8=6 ∨ k%8=7 ∨ k%16=4 ∨ k%16=12 ∨ k%32=8 ∨ k%32=24 := by omega

theorem cover9 (k : Nat) (h : k%9 ≠ 0) :
  k%9=1 ∨ k%9=2 ∨ k%9=4 ∨ k%9=5 ∨ k%9=7 ∨ k%9=8 ∨ k%27=3 ∨ k%27=6 ∨ k%27=12 ∨ k%27=15 ∨ k%27=21 ∨ k%27=24 := by omega

theorem cover10 (k : Nat) (h : k%25 ≠ 0) :
  k%5=1 ∨ k%5=2 ∨ k%5=3 ∨ k%5=4 ∨ k%25=5 ∨ k%25=10 ∨ k%25=15 ∨ k%25=20 := by omega

theorem cover11 (k : Nat) (h : k%11 ≠ 0) : 1≤k%11 ∧ k%11≤10 := by omega

theorem cover13 (k : Nat) (h : k%13 ≠ 0) : 1≤k%13 ∧ k%13≤12 := by omega

#print axioms B_eq_pow
#print axioms exponent_residue
#print axioms B_period
#print axioms S_period
#print axioms source_frobenius
#print axioms transformed_period
#print axioms cover4
#print axioms cover5
#print axioms cover6
#print axioms cover7
#print axioms cover8
#print axioms cover9
#print axioms cover10
#print axioms cover11
#print axioms cover13
end FK65Lift98
