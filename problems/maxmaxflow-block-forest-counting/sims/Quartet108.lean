import Std

namespace Quartet108

/-- Rooted binary decomposition at critical normalization. -/
structure St where
  c : Nat
  p : Nat
  u : Nat
  deriving Repr, DecidableEq

def join (some : Bool) (a b : St) : St :=
  let t := if some then a.u*b.u else 0
  ⟨a.c*b.c+a.p*b.u+a.u*b.p+t,
   a.p*b.c+a.c*b.p+a.p*b.p,
   a.u*b.c+a.c*b.u+a.u*b.p+a.p*b.u+t⟩

def mark : St := ⟨0,1,0⟩
def arm (a : Nat) : St := ⟨1,a,1⟩
def marks (some : Bool) (e : Nat) (s : St) : St :=
  match e with
  | 0 => s
  | n+1 => join some mark (marks some n s)

theorem mark_formula (some : Bool) (e : Nat) (s : St) :
    marks some (e+1) s = ⟨s.u,s.p+s.c+e*s.u,s.u⟩ := by
  induction e with
  | zero => cases some <;> simp [marks, join, mark, Nat.add_comm]
  | succ e ih =>
    rw [marks, ih]
    cases some <;> simp [join,mark,Nat.add_mul,Nat.add_assoc] <;> grind

def quartet (some : Bool) (a b c d e : Nat) : Nat :=
  (join some (join some (arm a) (arm b)) (marks some e (join some (arm c) (arm d)))).c

theorem quartet_one_zero (a b c d : Nat) :
    quartet false a b c d 0 =
       3*(a+b)*(c+d)+3*(a+b+c+d)+1+a*b*(c+d+2)+c*d*(a+b+2) := by
  simp [quartet,join,arm,marks]
  grind

theorem quartet_some_zero (a b c d : Nat) :
    quartet true a b c d 0 =
       4*(a+b)*(c+d)+8*(a+b+c+d)+13+a*b*(c+d+3)+c*d*(a+b+3) := by
  simp [quartet,join,arm,marks]
  grind

theorem quartet_one_pos (a b c d e : Nat) :
    quartet false a b c d (e+1) + 1 =
       3*(a+b)*(c+d)+3*(a+b+c+d)+1+a*b*(c+d+2)+c*d*(a+b+2)+(e+1)*(a+b+2)*(c+d+2) := by
  simp [quartet,mark_formula,join,arm]
  grind

theorem quartet_some_pos (a b c d e : Nat) :
    quartet true a b c d (e+1) + 1 =
       4*(a+b)*(c+d)+8*(a+b+c+d)+13+a*b*(c+d+3)+c*d*(a+b+3)+(e+1)*(a+b+3)*(c+d+3) := by
  simp [quartet,mark_formula,join,arm]
  grind

theorem pair_upper (a b : Nat) : a*b ≤ (a+b)*(a+b)/4 := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    have H : 4*(a*(a+k)) ≤ (a+(a+k))*(a+(a+k)) := by grind
    omega
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    have H : 4*((b+k)*b) ≤ (b+k+b)*(b+k+b) := by grind
    omega

theorem pair_attain (n : Nat) : (n/2)*(n-n/2)=n*n/4 := by
  let k := n/2
  let r := n%2
  have hn : n=2*k+r := by dsimp [k,r]; omega
  have hr : r=0 ∨ r=1 := by dsimp [r]; omega
  have hm : n/2=k := rfl
  rw [hm, hn]
  rcases hr with h | h <;> rw [h] <;> have he : 2*k+r-k=k+r := by omega
  · have H : 2*k+0-k=k := by omega
    rw [H]
    have h1 : 4*(k*k) ≤ (2*k+0)*(2*k+0) := by grind
    have h2 : (2*k+0)*(2*k+0)<4*(k*k+1) := by grind
    omega
  · have H : 2*k+1-k=k+1 := by omega
    rw [H]
    have h1 : 4*(k*(k+1)) ≤ (2*k+1)*(2*k+1) := by grind
    have h2 : (2*k+1)*(2*k+1)<4*(k*(k+1)+1) := by grind
    omega

/-- Removing the floors leaves an affine expression in the product uv.
    Four times the expression is used to avoid rational arithmetic. -/
theorem smooth_one (u v e : Nat) :
    12*u*v+u*u*(v+2)+v*v*(u+2)+4*e*(u+2)*(v+2) =
      (8+u+v+4*e)*u*v+2*(u+v)*(u+v)+8*e*(u+v)+16*e := by grind

theorem smooth_some (u v e : Nat) :
    16*u*v+u*u*(v+3)+v*v*(u+3)+4*e*(u+3)*(v+3) =
      (10+u+v+4*e)*u*v+3*(u+v)*(u+v)+12*e*(u+v)+36*e := by grind

#print axioms mark_formula
#print axioms quartet_one_zero
#print axioms quartet_some_zero
#print axioms quartet_one_pos
#print axioms quartet_some_pos
#print axioms pair_upper
#print axioms pair_attain
#print axioms smooth_one
#print axioms smooth_some
end Quartet108
