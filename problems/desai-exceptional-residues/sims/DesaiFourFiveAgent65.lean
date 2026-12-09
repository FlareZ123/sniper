import DesaiParityAgent65
import TerminalMismatchAgent65

namespace DesaiFourFive65
open DesaiParity65
open TerminalMismatch65

/-! Finite-difference normalization follows A69's DesaiTerminalAgent69.lean.
    Here we connect the independently checked new quartic exclusions to the
    exact terminal coefficient. All arithmetic is over Int. -/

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

/-- Coefficient of t^(a+n-2) in (1+t)^p(1-t)^v(1-(-t)^a). -/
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

theorem Q4_identity (a n : Int) :
    2*Q a (a+2*n-2) n 4 (-1) = Q4 (a*a) (a+2*n) := by
  simp [Q,Q4,scaledK]; grind

theorem Q5_identity (a n : Int) :
    -2*Q a (a+2*n-2) n 5 1 = a*Q5 (a*a) (a+2*n) := by
  simp [Q,Q5,scaledK]; grind

theorem opposite4 (a p : Nat) (n : Int) (ha : 3≤a) (hn : 8≤n)
    (hpar : a%2=1) (hm : (p:Int)+4=(a:Int)+2*n-2) : terminal a p 4 n≠0 := by
  intro hz
  have h := (terminal_criterion a p 4 n ha (by omega) (by omega)).mp hz
  rw [negOne_pow_parity,if_neg (by omega : a%2≠0)] at h
  change Q (a:Int) ((p:Int)+4) n 4 (-1)=0 at h
  rw [hm] at h
  have he := Q4_identity (a:Int) n
  rw [h] at he
  have hz' : Q4 ((a:Int)*(a:Int)) ((a:Int)+2*n)=0 := by omega
  exact noOpposite4 (a:Int) ((a:Int)+2*n) (by omega) (by omega) (by omega) (by omega) hz'

theorem opposite5 (a p : Nat) (n : Int) (ha : 3≤a) (hn : 10≤n)
    (hpar : a%2=0) (hm : (p:Int)+5=(a:Int)+2*n-2) : terminal a p 5 n≠0 := by
  intro hz
  have h := (terminal_criterion a p 5 n ha (by omega) (by omega)).mp hz
  rw [negOne_pow_parity,if_pos hpar] at h
  change Q (a:Int) ((p:Int)+5) n 5 1=0 at h
  rw [hm] at h
  have he := Q5_identity (a:Int) n
  rw [h] at he
  have hz' : (a:Int)*Q5 ((a:Int)*(a:Int)) ((a:Int)+2*n)=0 := by omega
  exact noOpposite5 (a:Int) ((a:Int)+2*n) (by omega) (by omega) (by omega) (by omega) ((Int.mul_eq_zero.mp hz').resolve_left (by omega))

/-- A faithfully restricted form of Stroeker-de Weger's Theorem 7 (1999):
    polynomial in M and X=A^2, only M>=23.  The 1999 theorem is a proposition
    input, not a custom axiom. -/
def cubic6 (M X : Int) : Int := -15*M^3+45*M^2*X-15*M*X^2+X^3+90*M^2-210*M*X+40*X^2-120*M+184*X

def SDW6 : Prop := ∀ M X : Int, 23≤M → cubic6 M X=0 →
  (M=25 ∧ X=9) ∨ (M=67 ∧ X=25) ∨ (M=345 ∧ X=1225)

theorem K6 (M n : Int) : scaledK M 6 n = cubic6 M ((M-2*n)^2) := by
  simp [scaledK,cubic6]; grind

/-- A restricted form of the degree-five integral-zero classification attributed
    to Hanrot (1997). The actual list is an explicit hypothesis, not a custom axiom. -/
def quartic5 (M X : Int) : Int := X^2-10*M*X+20*X+15*M^2-50*M+24

def Hanrot5 : Prop := ∀ M A : Int, 4≤A → A%2=0 → A+16≤M →
  quartic5 M (A*A)=0 → (M=36 ∧ A=8) ∨ (M=10882 ∧ A=298) ∨ (M=48324 ∧ A=298)

theorem K5 (M n : Int) : scaledK M 5 n = (M-2*n)*quartic5 M ((M-2*n)^2) := by
  simp [scaledK,quartic5]; grind

/-- Source-composition terminal coefficient, with n=2v+u. -/
def compositionTerminal (a v u : Nat) : Int := terminal a (a+3*v+2*u-2) v (2*v+u)

theorem composition_four_odd (a u : Nat) (ha : 3≤a) (hpar : a%2=1) : compositionTerminal a 4 u≠0 := by
  unfold compositionTerminal
  apply opposite4 a _ _ ha (by omega) hpar
  omega

theorem composition_five_even (a u : Nat) (ha : 3≤a) (hpar : a%2=0) : compositionTerminal a 5 u≠0 := by
  unfold compositionTerminal
  apply opposite5 a _ _ ha (by omega) hpar
  omega

theorem classify_five (sdw : SDW6) (a u : Nat) (ha : 3≤a) : compositionTerminal a 5 u=0 ↔
    (a=3 ∧ u=1) ∨ (a=5 ∧ u=21) ∨ (a=35 ∧ u=145) := by
  by_cases hp : a%2=0
  · constructor
    · intro hz; exact False.elim (composition_five_even a u ha hp hz)
    · intro hh; omega
  · have hs : (-1:Int)^a=(-1:Int)^5 := by rw [negOne_pow_parity,if_neg hp]; decide
    unfold compositionTerminal
    rw [same_parity_criterion a _ 5 _ ha (by omega) (by omega) hs,K6]
    have hn : (↑(2*5+u):Int)=10+(u:Int) := by omega
    have hN : (↑a:Int)+2*(↑(2*5+u):Int)-2*(↑(2*5+u):Int)=a := by omega
    change cubic6 ((a:Int)+2*(10+(u:Int))) (((a:Int)+2*(10+(u:Int))-2*(10+(u:Int)))^2)=0 ↔ _
    have he : (a:Int)+2*(10+(u:Int))-2*(10+(u:Int))=a := by omega
    rw [he]
    constructor
    · intro hz
      have hh := sdw ((a:Int)+2*(10+(u:Int))) ((a:Int)^2) (by omega) hz
      have ha0 : (0:Int)≤a := by omega
      rcases hh with hh|hh|hh
      · have hb := Int.mul_nonneg (show 0≤(a:Int)+3 by omega) (show 0≤(a:Int)+3 by omega)
        have hprod : ((a:Int)-3)*((a:Int)+3)=0 := by grind
        have he := (Int.mul_eq_zero.mp hprod).resolve_right (by omega)
        omega
      · have hprod : ((a:Int)-5)*((a:Int)+5)=0 := by grind
        have he := (Int.mul_eq_zero.mp hprod).resolve_right (by omega)
        omega
      · have hprod : ((a:Int)-35)*((a:Int)+35)=0 := by grind
        have he := (Int.mul_eq_zero.mp hprod).resolve_right (by omega)
        omega
    · intro hh
      rcases hh with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide

theorem classify_four (han : Hanrot5) (a u : Nat) (ha : 3≤a) : compositionTerminal a 4 u=0 ↔
    (a=8 ∧ u=6) ∨ (a=298 ∧ u=5284) ∨ (a=298 ∧ u=24005) := by
  by_cases hp : a%2=1
  · constructor
    · intro hz; exact False.elim (composition_four_odd a u ha hp hz)
    · intro hh; omega
  · have hs : (-1:Int)^a=(-1:Int)^4 := by rw [negOne_pow_parity,if_pos (by omega : a%2=0)]; decide
    unfold compositionTerminal
    rw [same_parity_criterion a _ 4 _ ha (by omega) (by omega) hs,K5]
    have hn : (↑(2*4+u):Int)=8+(u:Int) := by omega
    have hN : (↑a:Int)+2*(↑(2*4+u):Int)-2*(↑(2*4+u):Int)=a := by omega
    change ((a:Int)+2*(8+(u:Int))-2*(8+(u:Int)))*quartic5 ((a:Int)+2*(8+(u:Int))) (((a:Int)+2*(8+(u:Int))-2*(8+(u:Int)))^2)=0 ↔ _
    have he : (a:Int)+2*(8+(u:Int))-2*(8+(u:Int))=a := by omega
    rw [he]
    constructor
    · intro hz
      have hh := (Int.mul_eq_zero.mp hz).resolve_left (by omega)
      have ht : quartic5 ((a:Int)+2*(8+(u:Int))) ((a:Int)*(a:Int))=0 := by simpa [Int.pow_succ] using hh
      have h := han ((a:Int)+2*(8+(u:Int))) (a:Int) (by omega) (by omega) (by omega) ht
      omega
    · intro hh
      rcases hh with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide

#print axioms composition_four_odd
#print axioms composition_five_even
#print axioms classify_four
#print axioms classify_five
end DesaiFourFive65
