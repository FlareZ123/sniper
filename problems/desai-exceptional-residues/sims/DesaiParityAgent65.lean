import Lean
import Std

namespace DesaiParity65

/-- Integer coefficients of `(1+t)^p(1-t)^d`, allowing negative indices. -/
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

theorem choose_adj (m : Nat) (k : Int) : ((m:Int)-k+1)*choose m (k-1) = k*choose m k := by
  induction m generalizing k with
  | zero => simp [choose]; split <;> split <;> grind
  | succ m ih =>
    rw [choose_succ, choose_succ]
    have h1 := ih k
    have h2 := ih (k-1)
    push_cast
    grind

def signed (p : Nat) : Nat → Int → Int
  | 0, k => choose p k
  | d+1, k => signed p d k - signed p d (k-1)

@[simp] theorem signed_zero (p : Nat) (k : Int) : signed p 0 k = choose p k := rfl
@[simp] theorem signed_succ (p d : Nat) (k : Int) :
    signed p (d+1) k = signed p d k - signed p d (k-1) := rfl

theorem signed_symm (p d : Nat) (k : Int) :
    signed p d ((p:Int)+(d:Int)-k) = (-1:Int)^d * signed p d k := by
  induction d generalizing k with
  | zero => simp [choose_symm]
  | succ d ih =>
    rw [signed_succ,signed_succ,Int.pow_succ]
    have h1 : (p:Int)+(↑(d+1):Int)-k = (p:Int)+(d:Int)-(k-1) := by omega
    have h2 : (p:Int)+(↑(d+1):Int)-k-1 = (p:Int)+(d:Int)-k := by omega
    rw [h2,h1,ih,ih]
    grind

theorem signed_pascal (p d : Nat) (k : Int) :
    signed (p+1) d k = signed p d k + signed p d (k-1) := by
  induction d generalizing k with
  | zero => simp [signed,choose_succ]
  | succ d ih =>
    rw [signed_succ,ih,ih,signed_succ,signed_succ]
    omega

theorem negOne_pow_parity (d : Nat) : (-1:Int)^d = if d%2=0 then 1 else -1 := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [Int.pow_succ,ih]
    by_cases h : d%2=0
    · have h1 : (d+1)%2≠0 := by omega
      simp [h,h1]
    · have h1 : (d+1)%2=0 := by omega
      simp [h,h1]

/-- Coefficient recurrence obtained from the logarithmic derivative.  This proof uses only Pascal. -/
theorem signed_rec (p d : Nat) (k : Int) :
    (k+1)*signed p d (k+1) = ((p:Int)-(d:Int))*signed p d k -
      ((p:Int)+(d:Int)-k+1)*signed p d (k-1) := by
  induction d generalizing k with
  | zero =>
    simp only [signed_zero,Int.natCast_zero,Int.sub_zero,Int.add_zero]
    have h1 := choose_adj p (k+1)
    have h2 := choose_adj p k
    have he : k+1-1=k := by omega
    rw [he] at h1
    grind
  | succ d ih =>
    simp only [signed_succ,Int.natCast_succ]
    have h1 := ih k
    have h2 := ih (k-1)
    have he : k+1-1=k := by omega
    have he2 : k-1+1=k := by omega
    rw [he,he2] at *
    grind

/-- Even negative exponent: adjacent central coefficient. -/
theorem even_adj (p d : Nat) (J : Int) (h : (p:Int)+(d:Int)=2*J) (hd : d%2=0) :
    2*(J+1)*signed p d (J-1)=((p:Int)-(d:Int))*signed p d J := by
  have hr := signed_rec p d J
  have hs := signed_symm p d (J-1)
  rw [negOne_pow_parity,if_pos hd] at hs
  have he : (p:Int)+(d:Int)-(J-1)=J+1 := by omega
  rw [he,Int.one_mul] at hs
  rw [hs] at hr
  grind

theorem odd_central_zero (p d : Nat) (J : Int) (h : (p:Int)+(d:Int)=2*J) (hd : d%2=1) :
    signed p d J=0 := by
  have hs := signed_symm p d J
  rw [negOne_pow_parity,if_neg (by omega : d%2≠0)] at hs
  have he : (p:Int)+(d:Int)-J=J := by omega
  rw [he] at hs
  omega

/-- Convert odd negative exponent to even central coefficient. -/
theorem odd_adj (p q : Nat) (J : Int) (h : (p:Int)+(q:Int)+1=2*J) (hq : q%2=0) :
    (J+1)*signed p (q+1) (J-1) = ((q:Int)+1)*signed (p+1) q J := by
  have hzero := odd_central_zero p (q+1) J (by omega) (by omega)
  have heven := even_adj (p+1) q J (by omega) hq
  have hrel : signed p (q+1) J + signed p (q+1) (J-1) = signed (p+1) q J - signed (p+1) q (J-1) := by
    simp only [signed_succ,signed_pascal]
    omega
  push_cast at heven
  grind

/-- Central ratio without beta integrals, division, or an unproved nonzero assertion. -/
theorem even_central_shift (p q : Nat) (J : Int) (hJ : J>0)
    (h : (p:Int)+(q:Int)+2=2*J) (hq : q%2=0) :
    ((q:Int)+1)*signed (p+2) q J = -((p:Int)+1)*signed p (q+2) J := by
  have hadj := even_adj p q (J-1) (by omega) hq
  have hs := signed_symm p q (J-2)
  rw [negOne_pow_parity,if_pos hq] at hs
  have he : (p:Int)+(q:Int)-(J-2)=J := by omega
  rw [he,Int.one_mul] at hs
  have he' : J-1-1=J-2 := by omega
  rw [he'] at hadj
  have hminus : signed p (q+2) J = 2*signed p q (J-2)-2*signed p q (J-1) := by
    simp only [signed_succ]
    rw [he',hs]
    omega
  have hplus : signed (p+2) q J = 2*signed p q (J-2)+2*signed p q (J-1) := by
    simp only [signed_pascal]
    rw [he',hs]
    omega
  have hM : J*signed p (q+2) J = -2*((q:Int)+1)*signed p q (J-1) := by grind
  have hP : J*signed (p+2) q J = 2*((p:Int)+1)*signed p q (J-1) := by grind
  have hz : J*(((q:Int)+1)*signed (p+2) q J+((p:Int)+1)*signed p (q+2) J)=0 := by grind
  have heq := (Int.mul_eq_zero.mp hz).resolve_left (by omega)
  grind

/-- Nonvanishing of every even central coefficient (arbitrary positive/negative exponents). -/
theorem even_central_nonzero (p q : Nat) (J : Int) (h : (p:Int)+(q:Int)=2*J) (hq : q%2=0) :
    signed p q J ≠ 0 := by
  induction q using Nat.strongRecOn generalizing p with
  | ind q ih =>
    by_cases h0 : q=0
    · subst q
      rw [signed_zero]
      have hp := choose_pos p J (by omega) (by omega)
      omega
    · have h2 : q≥2 := by omega
      let r := q-2
      have he : q=r+2 := by omega
      have hJ : J>0 := by omega
      have hr : r%2=0 := by omega
      have ih' := ih r (by omega) (p+2) (by omega) hr
      have hratio := even_central_shift p r J hJ (by omega) hr
      rw [←he] at hratio
      intro hz
      rw [hz,Int.mul_zero] at hratio
      have hprod := Int.mul_eq_zero.mp hratio
      rcases hprod with hl|hr'
      · omega
      · exact ih' hr'

/-- Adjacent central coefficients are nonzero for p>d, including odd d. -/
theorem adj_nonzero (p d : Nat) (J : Int) (h : (p:Int)+(d:Int)=2*J) (hpd : p>d) :
    signed p d (J-1) ≠ 0 := by
  by_cases hd : d%2=0
  · have hc := even_central_nonzero p d J h hd
    have hr := even_adj p d J h hd
    intro hz
    rw [hz,Int.mul_zero] at hr
    have hprod := Int.mul_eq_zero.mp hr.symm
    rcases hprod with hz|hz
    · omega
    · exact hc hz
  · let q := d-1
    have he : d=q+1 := by omega
    have hq : q%2=0 := by omega
    have hc := even_central_nonzero (p+1) q J (by omega) hq
    have hr := odd_adj p q J (by omega) hq
    rw [←he] at hr
    intro hz
    rw [hz,Int.mul_zero] at hr
    have hprod := Int.mul_eq_zero.mp hr.symm
    rcases hprod with hz|hz
    · omega
    · exact hc hz

/-- The first ratio from A44's all-index parity polynomial theorem, cleared of denominators. -/
theorem even_adj_shift (p q : Nat) (J : Int) (hJ : J>0)
    (h : (p:Int)+(q:Int)+2=2*J) (hq : q%2=0) :
    ((q:Int)+1)*((p:Int)-(q:Int)-2)*signed (p+2) q (J-1) =
      -((p:Int)+1)*((p:Int)-(q:Int)+2)*signed p (q+2) (J-1) := by
  have hC := even_central_shift p q J hJ h hq
  have hOld := even_adj p (q+2) J (by omega) (by omega)
  have hNew := even_adj (p+2) q J (by omega) hq
  push_cast at hOld hNew
  have hz : 2*(J+1)*(((q:Int)+1)*((p:Int)-(q:Int)-2)*signed (p+2) q (J-1)+((p:Int)+1)*((p:Int)-(q:Int)+2)*signed p (q+2) (J-1))=0 := by grind
  have heq := (Int.mul_eq_zero.mp hz).resolve_left (by omega)
  grind

/-- The second ratio, again exactly over integers. -/
theorem odd_adj_shift (p q : Nat) (J : Int) (hJ : J>0)
    (h : (p:Int)+(q:Int)+3=2*J) (hq : q%2=0) :
    ((q:Int)+3)*signed (p+2) (q+1) (J-1) =
      -((p:Int)+2)*signed p (q+3) (J-1) := by
  have hC := even_central_shift (p+1) q J hJ (by omega) hq
  have hOld := odd_adj p (q+2) J (by omega) (by omega)
  have hNew := odd_adj (p+2) q J (by omega) hq
  push_cast at hOld hNew hC
  have hp : p+1+2=p+2+1 := by omega
  have hq' : q+2+1=q+3 := by omega
  rw [hp] at hC
  rw [hq'] at hOld
  have hz : (J+1)*(((q:Int)+3)*signed (p+2) (q+1) (J-1)+((p:Int)+2)*signed p (q+3) (J-1))=0 := by grind
  have heq := (Int.mul_eq_zero.mp hz).resolve_left (by omega)
  grind

#print axioms signed_rec
#print axioms adj_nonzero
#print axioms even_adj_shift
#print axioms odd_adj_shift

end DesaiParity65
