import Std
namespace GohCliqueDefect97
def check (p c : Nat) : Bool :=
  let m := (p+1)/2
  let b := m-1-2*c
  let t := (p+6)/7
  let b0 := m+1-2*t
  let s0 := p+1-2*t
  let s := 2*b+c
  b<2 || min b c>3 || (t≤b0 && b0*t*s>b*c*s0 && b0*(t-1)*s>b*(c-1)*s0)
def checkP (p : Nat) : Bool := p==35 || (List.range ((p+1)/2)).all (fun i => check p (i+2))
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem caps : (List.range 24).all (fun i => checkP (29+2*i)) = true := by decide
#print axioms caps
end GohCliqueDefect97
