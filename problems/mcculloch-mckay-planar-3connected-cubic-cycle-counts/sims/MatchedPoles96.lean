import Std

namespace MatchedPoles96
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
def T := tri V V V
def F : Pole := let p := tri V V T; ⟨p.y,p.z,p.x,p.d⟩
def S : Pole := let p := tri V T F; ⟨p.x,p.z,p.y,p.d⟩
def U₀ := tri V V S
def U₁ := tri V V (tri T T T)

theorem literal_units : U₀ = ⟨13,24,24,22⟩ ∧ U₁ = ⟨13,24,24,23⟩ := by decide

def macro₀ (p : Pole) := tri (tri p V F) V V
def macro₁ (p : Pole) := tri (tri p T T) V V

theorem macro_zero (a b d : Nat) : macro₀ ⟨a,a,b,d⟩ = ⟨12*a,12*a,4*b+5,d+7*b+7⟩ := by
  simp [macro₀,tri,V,F,T]; constructor <;> omega

theorem macro_one (a b d : Nat) : macro₁ ⟨a,a,b,d⟩ = ⟨12*a,12*a,4*b+5,d+8*b+6⟩ := by
  simp [macro₁,tri,V,T]; constructor <;> omega

def w : Nat → Nat | 0 => 1 | n+1 => 4*w n+8
def width : Nat → Nat | 0 => 7 | n+1 => width n+4*w n

theorem digit_difference (b d : Nat) (hb : 1 ≤ b) : d+8*b+6 = d+7*b+7+(b-1) := by omega

theorem next_weight (b : Nat) (hb : 1 ≤ b) : (4*b+5)-1 = 4*(b-1)+8 := by omega

theorem w_pos (n : Nat) : 1 ≤ w n := by
  cases n <;> simp [w] <;> omega

theorem w_large (n : Nat) : 8 ≤ w (n+1) := by
  simp [w]

theorem overlap (n : Nat) : w n ≤ width n+1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ k =>
      have h := w_large k
      change 4*w (k+1)+8 ≤ width (k+1)+4*w (k+1)+1
      omega

-- A digit of multiplicity at most four extends a complete interval.
theorem append_digit (L W X : Nat) (hW : W ≤ L+1) (hX : X ≤ L+4*W) :
    ∃ q s : Nat, q ≤ 4 ∧ s ≤ L ∧ X = s+q*W := by
  by_cases h0 : X ≤ L
  · exact ⟨0,X,by omega,h0,by simp⟩
  by_cases h1 : X ≤ L+W
  · exact ⟨1,X-W,by omega,by omega,by omega⟩
  by_cases h2 : X ≤ L+2*W
  · exact ⟨2,X-2*W,by omega,by omega,by omega⟩
  by_cases h3 : X ≤ L+3*W
  · exact ⟨3,X-3*W,by omega,by omega,by omega⟩
  exact ⟨4,X-4*W,by omega,by omega,by omega⟩

def Attain : Nat → Nat → Prop
  | 0,t => t ≤ 7
  | n+1,t => ∃ q s : Nat, q ≤ 4 ∧ Attain n s ∧ t = s+q*w n

theorem all_digits (n t : Nat) : t ≤ width n → Attain n t := by
  induction n generalizing t with
  | zero => exact fun h => h
  | succ n ih =>
    intro ht
    change t ≤ width n+4*w n at ht
    obtain ⟨q,s,hq,hs,he⟩ := append_digit (width n) (w n) t (overlap n) ht
    exact ⟨q,s,hq,ih s hs,he⟩

#print axioms literal_units
#print axioms macro_zero
#print axioms macro_one
#print axioms digit_difference
#print axioms next_weight
#print axioms overlap
#print axioms all_digits
end MatchedPoles96
