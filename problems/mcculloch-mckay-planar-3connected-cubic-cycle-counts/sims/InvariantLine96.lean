import Std

namespace InvariantLine96
structure Pole where
  x : Nat
  y : Nat
  z : Nat
  d : Nat
  deriving DecidableEq, Repr

def V : Pole := ⟨1,1,1,0⟩
def tri (P Q R : Pole) : Pole :=
  ⟨P.x*Q.x+P.y*R.z*Q.y,
   P.y*R.x+P.x*Q.z*R.y,
   Q.y*R.y+Q.x*R.x*P.z,
   P.d+Q.d+R.d+P.z*Q.z*R.z⟩
def p312 (p : Pole) : Pole := ⟨p.z,p.x,p.y,p.d⟩
def p231 (p : Pole) : Pole := ⟨p.y,p.z,p.x,p.d⟩
def p321 (p : Pole) : Pole := ⟨p.z,p.y,p.x,p.d⟩
def p132 (p : Pole) : Pole := ⟨p.x,p.z,p.y,p.d⟩
def T := tri V V V
def seed4 := tri (tri T V V) V V
def seed7 := p231 (tri V V (p132 (tri V T T)))
def seed12 := p231 (tri V V (p132 (tri V T (tri V V T))))

theorem seeds : seed4 = ⟨8,8,4,6⟩ ∧ seed7 = ⟨14,14,7,12⟩ ∧ seed12 = ⟨24,24,12,23⟩ := by decide

def G₀ (p : Pole) : Pole := tri (p321 (tri (p312 (tri (p312 p) V V)) V T)) V V
def G₁ (p : Pole) : Pole := tri (tri (p312 (tri p V T)) V V) V V

theorem macro_zero (t d : Nat) : G₀ ⟨2*t,2*t,t,d⟩ = ⟨2*(8*t+2),2*(8*t+2),8*t+2,d+16*t+2⟩ := by
  simp [G₀,tri,V,T,p312,p321]; constructor <;> omega

theorem macro_one (t d : Nat) : G₁ ⟨2*t,2*t,t,d⟩ = ⟨2*(8*t+2),2*(8*t+2),8*t+2,d+18*t+2⟩ := by
  simp [G₁,tri,V,T,p312]; constructor <;> omega

theorem diff (t d : Nat) : d+18*t+2 = (d+16*t+2)+2*t := by omega

def w (x : Nat) : Nat → Nat | 0 => x | n+1 => 8*w x n+4

def width : Nat → Nat
  | 0 => 7
  | n+1 => width n+w 8 n+2*w 14 n+w 24 n

theorem digit_bounds (n : Nat) :
  w 8 n ≤ w 14 n ∧ w 14 n ≤ 2*w 8 n ∧
  w 24 n ≤ 2*w 8 n+2*w 14 n ∧
  w 8 n+2*w 14 n+w 24 n ≥ 7*w 8 n+4 := by
  induction n with
  | zero => decide
  | succ n ih => simp only [w]; omega

theorem overlap (n : Nat) : w 8 n ≤ width n+1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := (digit_bounds n).2.2.2
    simp only [width,w]
    omega

theorem add_bit (L W X : Nat) (hw : W ≤ L+1) (hx : X ≤ L+W) :
    ∃ b s : Nat, b ≤ 1 ∧ s ≤ L ∧ X=s+b*W := by
  by_cases h : X ≤ L
  · exact ⟨0,X,by omega,h,by simp⟩
  · exact ⟨1,X-W,by omega,by omega,by omega⟩

def Attain : Nat → Nat → Prop
  | 0,t => t ≤ 7
  | n+1,t => ∃ a b c e s : Nat, a≤1 ∧ b≤1 ∧ c≤1 ∧ e≤1 ∧ Attain n s ∧
      t=s+a*w 8 n+b*w 14 n+c*w 14 n+e*w 24 n

theorem cover (n t : Nat) : t ≤ width n → Attain n t := by
  induction n generalizing t with
  | zero => exact fun h => h
  | succ n ih =>
    intro ht
    have ho := overlap n
    have hb := digit_bounds n
    change t ≤ width n+w 8 n+2*w 14 n+w 24 n at ht
    obtain ⟨e,s₃,he,hs₃,h₃⟩ := add_bit (width n+w 8 n+w 14 n+w 14 n) (w 24 n) t (by omega) (by omega)
    obtain ⟨c,s₂,hc,hs₂,h₂⟩ := add_bit (width n+w 8 n+w 14 n) (w 14 n) s₃ (by omega) hs₃
    obtain ⟨b,s₁,hb,hs₁,h₁⟩ := add_bit (width n+w 8 n) (w 14 n) s₂ (by omega) hs₂
    obtain ⟨a,s,ha,hs,h₀⟩ := add_bit (width n) (w 8 n) s₁ ho hs₁
    exact ⟨a,b,c,e,s,ha,hb,hc,he,ih s hs,by omega⟩

#print axioms seeds
#print axioms macro_zero
#print axioms macro_one
#print axioms diff
#print axioms digit_bounds
#print axioms overlap
#print axioms cover
end InvariantLine96
