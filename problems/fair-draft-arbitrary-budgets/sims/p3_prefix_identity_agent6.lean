import Lean

/-! Kernel-checked polynomial certificate for Agent 47's full-prefix potential.
All variables are rational and arbitrary; inequalities are handled analytically.
No Mathlib dependency. -/
set_option linter.unusedSimpArgs false
namespace P3Prefix

def p (al : Rat) : Rat := 2*(1-al)
def q (al ka : Rat) : Rat := p al + ka
def r (ka : Rat) : Rat := 2*(1-ka)
def s (al ka : Rat) : Rat := 3*(1-ka)-al^2
def e (al ka : Rat) : Rat := s al ka-r ka
def u (al ka : Rat) : Rat := p al-2*ka
def delta (al : Rat) : Rat := al*(1-al)
def a0 (al ka : Rat) : Rat := 3-2*ka-2*al-al^2

def F (al ka x y U V S Q : Rat) : Rat :=
  a0 al ka/2*x^2 - e al ka*x*y + e al ka/2*y^2
  -u al ka*x*U-2*e al ka*x*Q+u al ka*y*U+p al*y*V
  +(V-al*S)^2+delta al*(S-Q)^2

def ca (al ka x P Q : Rat) : Rat := ka*x+s al ka*P+r ka*Q
def cb (al ka x y : Rat) : Rat := (ka-e al ka)*x+e al ka*y
def cc (al ka x y U V : Rat) : Rat := -e al ka*x+e al ka*y+q al ka*U+p al*V

def corrA (al ka v w : Rat) : Rat :=
  (p al-ka)/2-p al*v+(v-al*w)^2+delta al*w

def corrB (al ka v w : Rat) : Rat :=
  a0 al ka/2-u al ka*v-(2*e al ka-delta al)*w

-- Exact residual = stated linear residual minus finite correction.
theorem A00 (al ka x y U V S P Q : Rat) :
  ca al ka x P Q - (F al ka (x-1) (y-1) U V S Q-F al ka x y U V S Q) =
  p al*(x+V)+s al ka*P+2*al^2*Q-corrA al ka 0 0 := by
  simp only [ca, F, p, q, r, s, e, u, delta, a0, corrA]
  grind

theorem A10 (al ka x y U V S P Q : Rat) :
  ca al ka x P Q - (F al ka (x-1) (y-1) U (V+1) S Q-F al ka x y U V S Q) =
  p al*(P+x-y)+2*al*(S+P-V)+(s al ka-2)*P+2*al^2*Q-corrA al ka 1 0 := by
  simp only [ca, F, p, q, r, s, e, u, delta, a0, corrA]
  grind

theorem A01 (al ka x y U V S P Q : Rat) :
  ca al ka x P Q - (F al ka (x-1) (y-1) U V (S+1) Q-F al ka x y U V S Q) =
  p al*(V+x)+s al ka*P+2*al*(V+Q-S)-corrA al ka 0 1 := by
  simp only [ca, F, p, q, r, s, e, u, delta, a0, corrA]
  grind

theorem A11 (al ka x y U V S P Q : Rat) :
  ca al ka x P Q - (F al ka (x-1) (y-1) U (V+1) (S+1) Q-F al ka x y U V S Q) =
  p al*(P+x-y)+(s al ka-p al)*P+2*al*Q-corrA al ka 1 1 := by
  simp only [ca, F, p, q, r, s, e, u, delta, a0, corrA]
  grind

theorem B00 (al ka x y U V S Q : Rat) :
  cb al ka x y - (F al ka (x+1) y U V S Q-F al ka x y U V S Q) =
  u al ka*(U-x)+2*e al ka*(Q-x+y)-corrB al ka 0 0 := by
  simp only [cb, F, p, q, r, s, e, u, delta, a0, corrB]
  grind

theorem B10 (al ka x y U V S Q : Rat) :
  cb al ka x y - (F al ka (x+1) y (U+1) V S Q-F al ka x y U V S Q) =
  u al ka*Q+2*delta al*(Q-x+y)+u al ka*(U-x)-corrB al ka 1 0 := by
  simp only [cb, F, p, q, r, s, e, u, delta, a0, corrB]
  grind

theorem B01 (al ka x y U V S Q : Rat) :
  cb al ka x y - (F al ka (x+1) y U V S (Q+1)-F al ka x y U V S Q) =
  u al ka*U+2*delta al*(S+y)+u al ka*(Q-x+y)-corrB al ka 0 1 := by
  simp only [cb, F, p, q, r, s, e, u, delta, a0, corrB]
  grind

theorem B11 (al ka x y U V S Q : Rat) :
  cb al ka x y - (F al ka (x+1) y (U+1) V S (Q+1)-F al ka x y U V S Q) =
  u al ka*U+u al ka*Q+2*delta al*(S+y)-corrB al ka 1 1 := by
  simp only [cb, F, p, q, r, s, e, u, delta, a0, corrB]
  grind

theorem C (al ka x y U V S Q : Rat) :
  cc al ka x y U V - (F al ka x (y+1) U V S Q-F al ka x y U V S Q) =
  3*ka*U-e al ka/2 := by
  simp only [cc, F, p, q, r, s, e, u, delta, a0]
  grind

def KA (al ka : Rat) := 1-al+ka/2+2*al^2
def KB (al ka : Rat) := 5/2-al-3*ka-3*al^2/2
def KC (al ka : Rat) := -1/2+7*ka/2+al^2/2

theorem ordinary_A (al ka x y U V S P Q : Rat) :
  ca al ka x P Q - (F al ka (x-1) (y-1) U V S Q-F al ka x y U V S Q) - KA al ka =
  p al*(x+V-1)+s al ka*P+2*al^2*(Q-1) := by
  rw [A00]
  simp only [p, s, KA, corrA, delta]
  grind

theorem ordinary_B (al ka x y U V S Q : Rat) :
  cb al ka x y - (F al ka (x+1) y U V S Q-F al ka x y U V S Q) - KB al ka =
  u al ka*(U-x-1)+2*e al ka*(Q-x+y-1) := by
  rw [B00]
  simp only [p, r, s, e, u, KB, corrB, a0, delta]
  grind

theorem all_C (al ka x y U V S Q : Rat) :
  cc al ka x y U V - (F al ka x (y+1) U V S Q-F al ka x y U V S Q) - KC al ka =
  3*ka*(U-1) := by
  rw [C]
  simp only [r, s, e, KC]
  grind

theorem bulk (al ka : Rat) : KA al ka + KB al ka + KC al ka = 3-2*al+ka+al^2 := by
  simp only [KA, KB, KC]
  grind

#print axioms A00
#print axioms A10
#print axioms A01
#print axioms A11
#print axioms B00
#print axioms B10
#print axioms B01
#print axioms B11
#print axioms C
#print axioms ordinary_A
#print axioms ordinary_B
#print axioms all_C
#print axioms bulk
end P3Prefix
