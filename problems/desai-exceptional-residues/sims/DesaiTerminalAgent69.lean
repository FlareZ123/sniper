import Lean
import Std

/-! Independent formalization of top-index signed binomial coefficients and
    low-multiplicity exceptional-residue arithmetic. No custom axioms. -/
namespace DesaiTerminal69

def choose : Nat → Int → Int
  | 0, k => if k = 0 then 1 else 0
  | m + 1, k => choose m k + choose m (k - 1)

@[simp] theorem choose_zero (k : Int) : choose 0 k = if k = 0 then 1 else 0 := rfl
@[simp] theorem choose_succ (m : Nat) (k : Int) :
    choose (m+1) k = choose m k + choose m (k-1) := rfl

theorem choose_symm (m : Nat) (k : Int) : choose m ((m:Int)-k) = choose m k := by
  induction m generalizing k with
  | zero => simp [choose]
  | succ m ih =>
    rw [choose_succ, choose_succ]
    have h1 : (↑(m+1):Int)-k = (m:Int)-(k-1) := by omega
    have h2 : (↑(m+1):Int)-k-1 = (m:Int)-k := by omega
    rw [h2,h1,ih,ih]
    omega

theorem choose_nonneg (m : Nat) (k : Int) : 0 ≤ choose m k := by
  induction m generalizing k with
  | zero => simp [choose]; split <;> omega
  | succ m ih => rw [choose_succ]; have h1 := ih k; have h2 := ih (k-1); omega

theorem choose_pos (m : Nat) (k : Int) (hk : 0 ≤ k) (hm : k ≤ m) : 0 < choose m k := by
  induction m generalizing k with
  | zero =>
    have he : k = 0 := by omega
    simp [he,choose]
  | succ m ih =>
    rw [choose_succ]
    by_cases h : k ≤ m
    · have h1 := ih k hk h
      have h2 := choose_nonneg m (k-1)
      omega
    · have h1 := choose_nonneg m k
      have h2 := ih (k-1) (by omega) (by omega)
      omega

/- Adjacent Pascal relation, including indices outside [0,m]. -/
theorem choose_adj (m : Nat) (k : Int) : ((m:Int)-k+1)*choose m (k-1) = k*choose m k := by
  induction m generalizing k with
  | zero => simp [choose]; split <;> split <;> grind
  | succ m ih =>
    rw [choose_succ, choose_succ]
    have h1 := ih k
    have h2 := ih (k-1)
    push_cast
    grind

theorem choose_extend_left (m : Nat) (k : Int) :
    ((m:Int)+1-k) * choose (m+1) k = ((m:Int)+1)*choose m k := by
  rw [choose_succ]
  have h := choose_adj m k
  grind

theorem choose_extend_right (m : Nat) (k : Int) :
    ((m:Int)+1)*choose m (k-1) = k*choose (m+1) k := by
  rw [choose_succ]
  have h := choose_adj m k
  grind

def signed (p : Nat) : Nat → Int → Int
  | 0, k => choose p k
  | v+1, k => signed p v k - signed p v (k-1)

@[simp] theorem signed_zero (p : Nat) (k : Int) : signed p 0 k = choose p k := rfl
@[simp] theorem signed_succ (p v : Nat) (k : Int) :
    signed p (v+1) k = signed p v k - signed p v (k-1) := rfl

theorem signed_symm (p v : Nat) (k : Int) :
    signed p v ((p:Int)+(v:Int)-k) = (-1:Int)^v * signed p v k := by
  induction v generalizing k with
  | zero => simp [choose_symm]
  | succ v ih =>
    rw [signed_succ,signed_succ,Int.pow_succ]
    have h1 : (p:Int)+(↑(v+1):Int)-k = (p:Int)+(v:Int)-(k-1) := by omega
    have h2 : (p:Int)+(↑(v+1):Int)-k-1 = (p:Int)+(v:Int)-k := by omega
    rw [h2,h1,ih,ih]
    grind

/- Falling factorial and factorial-scaled Krawtchouk polynomial via finite differences. -/
def fall (m : Int) : Nat → Int
  | 0 => 1
  | v+1 => m * fall (m-1) v

def scaledK (m : Int) : Nat → Int → Int
  | 0, _ => 1
  | v+1, k => (m-k)*scaledK (m-1) v k - k*scaledK (m-1) v (k-1)

theorem signed_scaled (p v : Nat) (k : Int) :
    fall ((p:Int)+(v:Int)) v * signed p v k =
      choose (p+v) k * scaledK ((p:Int)+(v:Int)) v k := by
  induction v generalizing k with
  | zero => simp [fall,scaledK]
  | succ v ih =>
    rw [signed_succ]
    have h1 := ih k
    have h2 := ih (k-1)
    have hl := choose_extend_left (p+v) k
    have hr := choose_extend_right (p+v) k
    have hcast : ((p:Int)+(↑(v+1):Int)) = ((p:Int)+(v:Int))+1 := by omega
    rw [hcast]
    simp only [fall,scaledK,Nat.add_succ,Int.add_sub_cancel]
    push_cast at hl hr
    grind

theorem fall_pos (m : Int) (v : Nat) (h : (v:Int) ≤ m) : 0 < fall m v := by
  induction v generalizing m with
  | zero => simp [fall]
  | succ v ih =>
    rw [fall]
    exact Int.mul_pos (by omega) (ih (m-1) (by omega))

theorem choose_adj2 (m : Nat) (k : Int) :
    ((m:Int)-k+1)*((m:Int)-k+2)*choose m (k-2) = k*(k-1)*choose m k := by
  have h1 := choose_adj m k
  have h2 := choose_adj m (k-1)
  have he : k-1-1 = k-2 := by omega
  rw [he] at h2
  grind

/- The terminal numerator for a single high part a, v twos, and u ones,
   with n=2v+u and p=a+2n-2-v. This definition is exactly the coefficient
   of t^(a+n-2) in (1+t)^p(1-t)^v(1-(-t)^a). -/
def terminal (a p v : Nat) (n : Int) : Int :=
  signed p v ((a:Int)+n-2) - (-1:Int)^a * signed p v (n-2)

def Q (a m n : Int) (v : Nat) (eps : Int) : Int :=
  (-1:Int)^v * (a+n-1)*(a+n)*scaledK m v n
    - eps*n*(n-1)*scaledK m v (n-2)

theorem terminal_criterion (a p v : Nat) (n : Int)
    (ha : 3 ≤ a) (hn : 2 ≤ n)
    (hm : (p:Int)+(v:Int)=(a:Int)+2*n-2) :
    terminal a p v n = 0 ↔ Q a ((p:Int)+(v:Int)) n v ((-1:Int)^a) = 0 := by
  have hs := signed_symm p v n
  have hindex : (p:Int)+(v:Int)-n=(a:Int)+n-2 := by omega
  rw [hindex] at hs
  have h1 := signed_scaled p v n
  have h2 := signed_scaled p v (n-2)
  have hc := choose_adj2 (p+v) n
  push_cast at hc
  have hcoeff : (p:Int)+(v:Int)-n+1=(a:Int)+n-1 := by omega
  have hcoeff2 : (p:Int)+(v:Int)-n+2=(a:Int)+n := by omega
  rw [hcoeff,hcoeff2] at hc
  have hf := fall_pos ((p:Int)+(v:Int)) v (by omega)
  have hchoose := choose_pos (p+v) n (by omega) (by omega)
  have hprod : 0 < ((a:Int)+n-1)*((a:Int)+n) := Int.mul_pos (by omega) (by omega)
  have hmult : 0 < ((a:Int)+n-1)*((a:Int)+n)*fall ((p:Int)+(v:Int)) v := Int.mul_pos hprod hf
  have heq : (((a:Int)+n-1)*((a:Int)+n)*fall ((p:Int)+(v:Int)) v) * terminal a p v n =
      choose (p+v) n * Q a ((p:Int)+(v:Int)) n v ((-1:Int)^a) := by
    unfold terminal Q
    rw [hs]
    grind
  constructor
  · intro ht
    rw [ht,Int.mul_zero] at heq
    have hh := Int.mul_eq_zero.mp (Eq.symm heq)
    exact hh.resolve_left (by omega)
  · intro hq
    rw [hq,Int.mul_zero] at heq
    have hh := Int.mul_eq_zero.mp heq
    exact hh.resolve_left (by omega)

theorem K1 (m k : Int) : scaledK m 1 k = m-2*k := by simp [scaledK]; grind

theorem K2 (m k : Int) : scaledK m 2 k = (m-2*k)^2-m := by
  simp [scaledK]; grind

theorem K3 (m k : Int) : scaledK m 3 k = (m-2*k)*((m-2*k)^2-3*m+2) := by
  simp [scaledK]; grind

theorem signed_pascal (p v : Nat) (k : Int) :
    signed (p+1) v k = signed p v k + signed p v (k-1) := by
  induction v generalizing k with
  | zero => simp [signed,choose_succ]
  | succ v ih =>
    rw [signed_succ,ih,ih,signed_succ,signed_succ]
    omega

theorem signed_difference (p v : Nat) (k : Int) :
    signed (p+1) (v+1) k = signed p v k - signed p v (k-2) := by
  rw [signed_succ,signed_pascal,signed_pascal]
  have he : k-1-1 = k-2 := by omega
  rw [he]
  omega

theorem negOne_pow_ne_zero (v : Nat) : (-1:Int)^v ≠ 0 := by
  induction v with
  | zero => decide
  | succ v ih => rw [Int.pow_succ]; simp [ih]

theorem same_parity_criterion (a p v : Nat) (n : Int)
    (ha : 3 ≤ a) (hn : 1 ≤ n)
    (hm : (p:Int)+(v:Int)=(a:Int)+2*n-2)
    (hp : (-1:Int)^a = (-1:Int)^v) :
    terminal a p v n = 0 ↔ scaledK ((a:Int)+2*n) (v+1) n = 0 := by
  have hs := signed_symm p v n
  have hindex : (p:Int)+(v:Int)-n=(a:Int)+n-2 := by omega
  rw [hindex] at hs
  have he : terminal a p v n = (-1:Int)^v * signed (p+1) (v+1) n := by
    unfold terminal
    rw [hs,hp,signed_difference]
    grind
  have hpow := negOne_pow_ne_zero v
  have hsc := signed_scaled (p+1) (v+1) n
  have hm' : (↑(p+1):Int)+(↑(v+1):Int)=(a:Int)+2*n := by omega
  rw [hm'] at hsc
  have hf := fall_pos ((a:Int)+2*n) (v+1) (by omega)
  have hc := choose_pos (p+1+(v+1)) n (by omega) (by omega)
  rw [he]
  constructor
  · intro h
    have h0 := (Int.mul_eq_zero.mp h).resolve_left hpow
    rw [h0,Int.mul_zero] at hsc
    exact (Int.mul_eq_zero.mp (Eq.symm hsc)).resolve_left (by omega)
  · intro h
    rw [h,Int.mul_zero] at hsc
    have h0 := (Int.mul_eq_zero.mp hsc).resolve_left (by omega)
    rw [h0,Int.mul_zero]

theorem K4 (m k : Int) : scaledK m 4 k =
    (m-2*k)^4-(6*m-8)*(m-2*k)^2+3*m*(m-2) := by
  simp [scaledK]; grind

/- The following identities are valid over all integers, irrespective of the
   eventual parity/domain constraints. -/
def P2 (a n : Int) : Int :=
    a*(a-1)*(a-2)*(a-3)+2*(a^3-7*a^2+8*a-6)*n+
      2*(a^2-3*a+8)*n^2-4*n^3

def P3 (a n : Int) : Int :=
    a^4+2*a^3*n-10*a^3+2*a^2*n^2-26*a^2*n+35*a^2-
    18*a*n^2+76*a*n-50*a-12*n^3+76*n^2-100*n+24

theorem Q1_even (a n : Int) : Q a (a+2*n-2) n 1 1 =
    -(a-2)*(a+n-1)*(a+n)-n*(n-1)*(a+2) := by
  simp [Q,K1]; grind

theorem Q2_odd (a n : Int) : Q a (a+2*n-2) n 2 (-1) = P2 a n := by
  simp [Q,K2,P2]; grind

theorem Q3_even (a n : Int) : Q a (a+2*n-2) n 3 1 = -a*P3 a n := by
  simp [Q,K3,P3]; grind

/- A sign-order lemma avoids calculus and rational arithmetic in the root exclusions. -/
def cubic (A B C D x : Int) : Int := -A*x^3+B*x^2+C*x+D

theorem cubic_order (A B C D x y : Int)
    (hA : 0 < A) (hC : 0 ≤ C) (hD : 0 < D) (hx : 0 < x) (hxy : x < y) :
    x^2*cubic A B C D y < y^2*cubic A B C D x := by
  have hy : 0 < y := by omega
  have h1 : 0 < A*x^2*y^2 := Int.mul_pos (Int.mul_pos hA (Int.pow_pos hx)) (Int.pow_pos hy)
  have h2 : 0 ≤ C*x*y := Int.mul_nonneg (Int.mul_nonneg hC (by omega)) (by omega)
  have h3 : 0 < D*(x+y) := Int.mul_pos hD (by omega)
  have hp : 0 < (y-x)*(A*x^2*y^2+C*x*y+D*(x+y)) := Int.mul_pos (by omega) (by omega)
  have hid : y^2*cubic A B C D x - x^2*cubic A B C D y =
      (y-x)*(A*x^2*y^2+C*x*y+D*(x+y)) := by unfold cubic; grind
  omega

theorem cubic_between (A B C D l r x : Int)
    (hA : 0 < A) (hC : 0 ≤ C) (hD : 0 < D)
    (hl : 0 < l) (hlr : l < r) (hx : 0 ≤ x)
    (hpl : 0 < cubic A B C D l) (hpr : cubic A B C D r < 0)
    (hz : cubic A B C D x = 0) : l < x ∧ x < r := by
  have hxp : 0 < x := by
    by_cases h : 0 < x
    · exact h
    · have he : x=0 := by omega
      rw [he] at hz
      simp [cubic] at hz
      omega
  constructor
  · by_cases h : l < x
    · exact h
    · have hxl : x < l := by
        by_cases he : x=l
        · rw [he] at hz; omega
        · omega
      have ho := cubic_order A B C D x l hA hC hD hxp hxl
      rw [hz,Int.mul_zero] at ho
      have hp := Int.mul_pos (Int.pow_pos (m:=2) hxp) hpl
      omega
  · by_cases h : x < r
    · exact h
    · have hrx : r < x := by
        by_cases he : x=r
        · rw [he] at hz; omega
        · omega
      have hr : 0 < r := by omega
      have ho := cubic_order A B C D r x hA hC hD hr hrx
      rw [hz,Int.mul_zero] at ho
      have hp := Int.mul_lt_mul_of_pos_left hpr (Int.pow_pos (m:=2) hxp)
      rw [Int.mul_zero] at hp
      omega

/- Explicit positive polynomial certificates. -/
theorem P2_shift (a h : Int) : P2 a (h+4) =
    cubic 4 (2*a^2-6*a-32) (2*a^3+2*a^2-32*a-76)
      (a^4+2*a^3-13*a^2-38*a-48) h := by
  unfold P2 cubic; grind

theorem P2_Cpos (a : Int) (ha : 5 ≤ a) : 0 < 2*a^3+2*a^2-32*a-76 := by
  have hx : 0 ≤ a-5 := by omega
  have h2 := Int.pow_nonneg (m:=2) hx
  have h3 := Int.pow_nonneg (m:=3) hx
  have he : 2*a^3+2*a^2-32*a-76 = 2*(a-5)^3+32*(a-5)^2+138*(a-5)+64 := by grind
  omega

theorem P2_Dpos (a : Int) (ha : 5 ≤ a) : 0 < a^4+2*a^3-13*a^2-38*a-48 := by
  have hx : 0 ≤ a-5 := by omega
  have h2 := Int.pow_nonneg (m:=2) hx
  have h3 := Int.pow_nonneg (m:=3) hx
  have h4 := Int.pow_nonneg (m:=4) hx
  have he : a^4+2*a^3-13*a^2-38*a-48 =
      (a-5)^4+22*(a-5)^3+167*(a-5)^2+482*(a-5)+312 := by grind
  omega

theorem P2_left (a x : Int) (he : 2*x=a*(a-1)) : P2 a (x-2)=a^4-25*a^2+120 := by
  unfold P2; grind

theorem P2_right (a x : Int) (he : 2*x=a*(a-1)) : P2 a (x-1)=-8*(a^2-4) := by
  unfold P2; grind

theorem P2_no_odd (a n : Int) (ha : 3 ≤ a) (hn : 4 ≤ n)
    (hodd : a % 2 = 1) : P2 a n ≠ 0 := by
  intro hz
  by_cases h3 : a=3
  · rw [h3] at hz
    have he : P2 3 n = -4*n*((n-2)^2+5) := by unfold P2; grind
    have h1 : 0 < (n-2)^2+5 := by
      have hp := Int.pow_nonneg (m:=2) (show 0 ≤ n-2 by omega)
      omega
    have hp := Int.mul_pos (show 0 < 4*n by omega) h1
    have he2 : -4*n*((n-2)^2+5) = -(4*n*((n-2)^2+5)) := by grind
    omega
  · have h5 : 5 ≤ a := by omega
    let x := a*(a/2)
    have he0 : a-1=2*(a/2) := by omega
    have hex : 2*x=a*(a-1) := by unfold x; grind
    have hx10 : 10 ≤ x := by
      have hp := Int.mul_nonneg (show 0 ≤ a-5 by omega) (show 0 ≤ a-1 by omega)
      have he : (a-5)*(a-1)=a*(a-1)-5*(a-1) := by grind
      omega
    have hleft := P2_left a x hex
    have hright := P2_right a x hex
    have hx : 0 ≤ a-5 := by omega
    have h2 := Int.pow_nonneg (m:=2) hx
    have h3 := Int.pow_nonneg (m:=3) hx
    have h4 := Int.pow_nonneg (m:=4) hx
    have hle : a^4-25*a^2+120 = (a-5)^4+20*(a-5)^3+125*(a-5)^2+250*(a-5)+120 := by grind
    have hre : -8*(a^2-4) = -8*(a-5)^2-80*(a-5)-168 := by grind
    have hpl : 0 < P2 a (x-2) := by omega
    have hpr : P2 a (x-1) < 0 := by omega
    have hshiftl := P2_shift a (x-6)
    have hshiftr := P2_shift a (x-5)
    have hshiftx := P2_shift a (n-4)
    have hl : x-6+4=x-2 := by omega
    have hr : x-5+4=x-1 := by omega
    have hs : n-4+4=n := by omega
    rw [hl] at hshiftl
    rw [hr] at hshiftr
    rw [hs] at hshiftx
    have hb := cubic_between 4 (2*a^2-6*a-32) (2*a^3+2*a^2-32*a-76)
      (a^4+2*a^3-13*a^2-38*a-48) (x-6) (x-5) (n-4)
      (by omega) (Int.le_of_lt (P2_Cpos a h5)) (P2_Dpos a h5)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    omega

def P3scaled (a H : Int) : Int :=
    cubic 12 (12*a^2-108*a-840) (72*a^3-72*a^2-5040*a-17424)
      (216*a^4+432*a^3-10584*a^2-52272*a-93312) H

theorem P3_scale (a n : Int) : P3scaled a (6*(n-6)) = 216*P3 a n := by
  unfold P3scaled cubic P3; grind

theorem P3_Cpos (a : Int) (ha : 12 ≤ a) : 0 < 72*a^3-72*a^2-5040*a-17424 := by
  have hx : 0 ≤ a-12 := by omega
  have h2 := Int.pow_nonneg (m:=2) hx
  have h3 := Int.pow_nonneg (m:=3) hx
  have he : 72*a^3-72*a^2-5040*a-17424 =
      72*(a-12)^3+2520*(a-12)^2+24336*(a-12)+36144 := by grind
  omega

theorem P3_Dpos (a : Int) (ha : 12 ≤ a) : 0 < 216*a^4+432*a^3-10584*a^2-52272*a-93312 := by
  have hx : 0 ≤ a-12 := by omega
  have h2 := Int.pow_nonneg (m:=2) hx
  have h3 := Int.pow_nonneg (m:=3) hx
  have h4 := Int.pow_nonneg (m:=4) hx
  have he : 216*a^4+432*a^3-10584*a^2-52272*a-93312 =
      216*(a-12)^4+10800*(a-12)^3+191592*(a-12)^2+1373328*(a-12)+2980800 := by grind
  omega

theorem P3_no_even (a n : Int) (ha : 4 ≤ a) (hn : 6 ≤ n)
    (heven : a % 2 = 0) : P3 a n ≠ 0 := by
  intro hz
  by_cases hlarge : 12 ≤ a
  · let r := a^2-3*a-40
    have hr : 2 < r := by
      have hx : 0 ≤ a-12 := by omega
      have h2 := Int.pow_nonneg (m:=2) hx
      have he : r = (a-12)^2+21*(a-12)+68 := by unfold r; grind
      omega
    have hxl : P3scaled a (r-2) = 24*(a^4-117*a^2+1908) := by
      unfold P3scaled cubic r; grind
    have hxr : P3scaled a r = -1728*(a-4)*(a+4) := by
      unfold P3scaled cubic r; grind
    have hx : 0 ≤ a-12 := by omega
    have h2 := Int.pow_nonneg (m:=2) hx
    have h3 := Int.pow_nonneg (m:=3) hx
    have h4 := Int.pow_nonneg (m:=4) hx
    have he : 24*(a^4-117*a^2+1908) =
      24*(a-12)^4+1152*(a-12)^3+17928*(a-12)^2+98496*(a-12)+139104 := by grind
    have hpl : 0 < P3scaled a (r-2) := by omega
    have hpr : P3scaled a r < 0 := by
      have hp := Int.mul_pos (show 0 < 1728*(a-4) by omega) (show 0 < a+4 by omega)
      have hn : -1728*(a-4)*(a+4)=-(1728*(a-4)*(a+4)) := by grind
      omega
    have hscale := P3_scale a n
    have hzs : P3scaled a (6*(n-6)) = 0 := by omega
    unfold P3scaled at hpl hpr hzs
    have hb := cubic_between 12 (12*a^2-108*a-840) (72*a^3-72*a^2-5040*a-17424)
      (216*a^4+432*a^3-10584*a^2-52272*a-93312) (r-2) r (6*(n-6))
      (by omega) (Int.le_of_lt (P3_Cpos a hlarge)) (P3_Dpos a hlarge)
      (by omega) (by omega) (by omega) hpl hpr hzs
    have h : a=2*(a/2) := by omega
    have hpar : r=2*(2*(a/2)^2-3*(a/2)-20) := by unfold r; grind
    omega
  · have hs : a=4 ∨ a=6 ∨ a=8 ∨ a=10 := by omega
    have hx : 0 ≤ n-6 := by omega
    have h2 := Int.pow_nonneg (m:=2) hx
    have h3 := Int.pow_nonneg (m:=3) hx
    rcases hs with h4|h6|h8|h10
    · rw [h4] at hz
      have he : P3 4 n = -12*(n-6)^3-180*(n-6)^2-948*(n-6)-1800 := by unfold P3; grind
      omega
    · rw [h6] at hz
      have he : P3 6 n = -12*(n-6)^3-176*(n-6)^2-964*(n-6)-1920 := by unfold P3; grind
      omega
    · rw [h8] at hz
      have he : P3 8 n = -12*(n-6)^3-156*(n-6)^2-708*(n-6)-384 := by unfold P3; grind
      omega
    · rw [h10] at hz
      by_cases hn11 : 11 ≤ n
      · have hx : 0 ≤ n-11 := by omega
        have h2 := Int.pow_nonneg (m:=2) hx
        have h3 := Int.pow_nonneg (m:=3) hx
        have he : P3 10 n = -12*(n-11)^3-300*(n-11)^2-2184*(n-11)-672 := by unfold P3; grind
        omega
      · have hs : n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 := by omega
        rcases hs with h|h|h|h|h <;> rw [h] at hz <;> contradiction

theorem negOne_pow_parity (a : Nat) : (-1:Int)^a = if a%2=0 then 1 else -1 := by
  induction a with
  | zero => decide
  | succ a ih =>
    rw [Int.pow_succ,ih]
    by_cases h : a%2=0
    · have h1 : (a+1)%2≠0 := by omega
      simp [h,h1]
    · have h1 : (a+1)%2=0 := by omega
      simp [h,h1]

theorem terminal_one_odd (a p : Nat) (n : Int) (ha : 3≤a) (hn : 2≤n)
    (hm : (p:Int)+1=(a:Int)+2*n-2) (ho : a%2=1) :
    terminal a p 1 n=0 ↔ 2*n=(a:Int)*((a:Int)-1) := by
  have hp : (-1:Int)^a=(-1:Int)^1 := by rw [negOne_pow_parity]; simp [show a%2≠0 by omega]
  rw [same_parity_criterion a p 1 n ha (by omega) hm hp,K2]
  constructor <;> intro h <;> grind

theorem terminal_two_even (a p : Nat) (n : Int) (ha : 4≤a) (hn : 4≤n)
    (hm : (p:Int)+2=(a:Int)+2*n-2) (he : a%2=0) :
    terminal a p 2 n=0 ↔ 6*n=((a:Int)-1)*((a:Int)-2) := by
  have hp : (-1:Int)^a=(-1:Int)^2 := by rw [negOne_pow_parity]; simp [he]
  rw [same_parity_criterion a p 2 n (by omega) (by omega) hm hp,K3]
  have heq : ((a:Int)+2*n-2*n)*(((a:Int)+2*n-2*n)^2-3*((a:Int)+2*n)+2) =
      (a:Int)*(((a:Int)-1)*((a:Int)-2)-6*n) := by grind
  rw [heq]
  constructor
  · intro h
    have hz := (Int.mul_eq_zero.mp h).resolve_left (by omega)
    omega
  · intro h
    rw [←h,Int.sub_self,Int.mul_zero]

theorem terminal_one_even_nonzero (a p : Nat) (n : Int) (ha : 4≤a) (hn : 2≤n)
    (hm : (p:Int)+1=(a:Int)+2*n-2) (he : a%2=0) : terminal a p 1 n ≠ 0 := by
  intro h
  have hq := (terminal_criterion a p 1 n (by omega) hn hm).mp h
  change Q (a:Int) ((p:Int)+1) n 1 ((-1:Int)^a)=0 at hq
  rw [hm,negOne_pow_parity] at hq
  simp only [he,ite_true] at hq
  rw [Q1_even] at hq
  have h1 : 0 < ((a:Int)-2)*((a:Int)+n-1)*((a:Int)+n) :=
    Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have h2 : 0 < n*(n-1)*((a:Int)+2) := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have h3 : -((a:Int)-2)*((a:Int)+n-1)*((a:Int)+n) = -(((a:Int)-2)*((a:Int)+n-1)*((a:Int)+n)) := by grind
  omega

theorem terminal_two_odd_nonzero (a p : Nat) (n : Int) (ha : 3≤a) (hn : 4≤n)
    (hm : (p:Int)+2=(a:Int)+2*n-2) (ho : a%2=1) : terminal a p 2 n ≠ 0 := by
  intro h
  have hq := (terminal_criterion a p 2 n ha (by omega) hm).mp h
  change Q (a:Int) ((p:Int)+2) n 2 ((-1:Int)^a)=0 at hq
  rw [hm,negOne_pow_parity] at hq
  simp only [show a%2≠0 by omega,ite_false] at hq
  rw [Q2_odd] at hq
  exact P2_no_odd a n (by omega) hn (by omega) hq

theorem terminal_three_even_nonzero (a p : Nat) (n : Int) (ha : 4≤a) (hn : 6≤n)
    (hm : (p:Int)+3=(a:Int)+2*n-2) (he : a%2=0) : terminal a p 3 n ≠ 0 := by
  intro h
  have hq := (terminal_criterion a p 3 n (by omega) (by omega) hm).mp h
  change Q (a:Int) ((p:Int)+3) n 3 ((-1:Int)^a)=0 at hq
  rw [hm,negOne_pow_parity] at hq
  simp only [he,ite_true] at hq
  rw [Q3_even] at hq
  have hz := (Int.mul_eq_zero.mp hq).resolve_left (by omega)
  exact P3_no_even a n (by omega) hn (by omega) hz

theorem terminal_three_odd_pell (a p : Nat) (n : Int) (ha : 3≤a) (hn : 6≤n)
    (hm : (p:Int)+3=(a:Int)+2*n-2) (ho : a%2=1) :
    terminal a p 3 n=0 ↔ (2*(a:Int)^2-1)^2-6*(2*n-((a:Int)*((a:Int)-1)+1))^2 = -5 := by
  have hp : (-1:Int)^a=(-1:Int)^3 := by rw [negOne_pow_parity]; simp [show a%2≠0 by omega]
  rw [same_parity_criterion a p 3 n ha (by omega) hm hp,K4]
  constructor <;> intro h <;> grind

/- The only number-theoretic input not formalized is the classical Mignotte--Pethő
   quartic theorem, explicitly supplied as a hypothesis (not a Lean axiom).
   Their Theorem 1 asserts the exact list for x^2-6y^2=-5, x=2z^2-1. -/
def MPStatement : Prop := ∀ a z : Int, 0≤a → (2*a^2-1)^2-6*z^2 = -5 →
    a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=6 ∨ a=91

theorem terminal_three_odd_list (mp : MPStatement) (a p : Nat) (n : Int)
    (ha : 3≤a) (hn : 6≤n) (hm : (p:Int)+3=(a:Int)+2*n-2) (ho : a%2=1) :
    terminal a p 3 n=0 ↔ (a=3 ∧ n=7) ∨ (a=91 ∧ (n=715 ∨ n=7476)) := by
  rw [terminal_three_odd_pell a p n ha hn hm ho]
  constructor
  · intro hp
    have hlist := mp a (2*n-((a:Int)*((a:Int)-1)+1)) (by omega) hp
    have hl : a=3 ∨ a=91 := by omega
    rcases hl with h|h
    · left
      constructor
      · exact h
      · rw [h] at hp
        have he : (2*n-7-7)*(2*n-7+7)=0 := by grind
        have hz := Int.mul_eq_zero.mp he
        omega
    · right
      constructor
      · exact h
      · rw [h] at hp
        have he : (2*n-8191-6761)*(2*n-8191+6761)=0 := by grind
        have hz := Int.mul_eq_zero.mp he
        omega
  · intro hl
    rcases hl with ⟨h1,h2⟩|⟨h1,h2|h2⟩ <;> rw [h1,h2] <;> decide

theorem terminal_zero_twos (a p : Nat) (n : Int) (ha : 3≤a) (hn : 1≤n)
    (hm : (p:Int)=(a:Int)+2*n-2) : terminal a p 0 n ≠ 0 := by
  intro hz
  have hpar : a%2=0 ∨ a%2=1 := by omega
  rcases hpar with he|ho
  · have hp : (-1:Int)^a=(-1:Int)^0 := by rw [negOne_pow_parity]; simp [he]
    have heq : (p:Int)+(0:Int)=(a:Int)+2*n-2 := by omega
    have hk := (same_parity_criterion a p 0 n ha hn heq hp).mp hz
    rw [K1] at hk
    omega
  · have hp : (-1:Int)^a=-1 := by rw [negOne_pow_parity]; simp [show a%2≠0 by omega]
    have hs := choose_symm p n
    have hi : (p:Int)-n=(a:Int)+n-2 := by omega
    rw [hi] at hs
    unfold terminal at hz
    rw [hp,signed_zero,signed_zero,hs] at hz
    have h1 := choose_pos p n (by omega) (by omega)
    have h2 := choose_nonneg p (n-2)
    omega

/- The parameters of the composition are literally [a, 2 repeated v, 1 repeated u].
   Its sum is k=a+2*v+u, length s=1+v+u; the top index is J=k-1.
   The positive factor (product of parts)^(-1) does not affect zeros. -/
def compositionTerminal (a v u : Nat) : Int :=
  terminal a (a+3*v+2*u-2) v (2*(v:Int)+(u:Int))

theorem classify_low_twos (mp : MPStatement) (a v u : Nat)
    (ha : 3≤a) (hv : v≤3) (hu : 1≤v+u) :
    compositionTerminal a v u=0 ↔
      (v=1 ∧ a%2=1 ∧ 2*((u:Int)+2)=(a:Int)*((a:Int)-1)) ∨
      (v=2 ∧ a%2=0 ∧ 6*((u:Int)+4)=((a:Int)-1)*((a:Int)-2)) ∨
      (v=3 ∧ ((a=3 ∧ u=1) ∨ (a=91 ∧ (u=709 ∨ u=7470)))) := by
  let p := a+3*v+2*u-2
  let n : Int := 2*(v:Int)+(u:Int)
  have hm : (p:Int)+(v:Int)=(a:Int)+2*n-2 := by unfold p n; omega
  have hpar : a%2=0 ∨ a%2=1 := by omega
  have hvl : v=0 ∨ v=1 ∨ v=2 ∨ v=3 := by omega
  change terminal a p v n=0 ↔ _
  rcases hvl with h|h|h|h
  · have hz := terminal_zero_twos a p n ha (by unfold n; omega) (by omega)
    rw [h] at *
    simp [hz]
  · have hn : n=2+(u:Int) := by unfold n; omega
    rw [h] at *
    have hm' : (p:Int)+1=(a:Int)+2*n-2 := by omega
    rcases hpar with he|ho
    · have hz := terminal_one_even_nonzero a p n (by omega) (by omega) hm' he
      simp [hz,he]
    · rw [terminal_one_odd a p n ha (by omega) hm' ho]
      simp [ho,hn,Int.add_comm]
  · have hn : n=4+(u:Int) := by unfold n; omega
    rw [h] at *
    have hm' : (p:Int)+2=(a:Int)+2*n-2 := by omega
    rcases hpar with he|ho
    · rw [terminal_two_even a p n (by omega) (by omega) hm' he]
      simp [he,hn,Int.add_comm]
    · have hz := terminal_two_odd_nonzero a p n ha (by omega) hm' ho
      simp [hz,ho]
  · have hn : n=6+(u:Int) := by unfold n; omega
    rw [h] at *
    have hm' : (p:Int)+3=(a:Int)+2*n-2 := by omega
    rcases hpar with he|ho
    · have hz := terminal_three_even_nonzero a p n (by omega) (by omega) hm' he
      have h3 : a≠3 := by omega
      have h91 : a≠91 := by omega
      simp [hz,h3,h91]
    · rw [terminal_three_odd_list mp a p n ha (by omega) hm' ho]
      omega

#print axioms terminal_criterion
#print axioms same_parity_criterion
#print axioms terminal_one_odd
#print axioms terminal_two_even
#print axioms terminal_one_even_nonzero
#print axioms terminal_two_odd_nonzero
#print axioms terminal_three_even_nonzero
#print axioms terminal_three_odd_list
#print axioms terminal_zero_twos
#print axioms classify_low_twos

end DesaiTerminal69
