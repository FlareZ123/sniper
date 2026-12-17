import Std
namespace AbelianClosure81_10

def triples : List (Nat × Nat × Nat) := (List.range 4).flatMap (fun a => (List.range 4).flatMap (fun b => (List.range 4).map (fun c => (a,b,c))))
def valid (a b c rho : Nat) : Bool :=
  let r := 3*a+2*b+c
  let f := a+b+c
  0<f && f<=3 && f+3<=r && 0<rho && rho<=r-3 && rho<=2*b+c && rho%2==(r-3)%2
def possibilities : List (Nat × Nat × Nat × Nat) :=
  triples.flatMap (fun (a,b,c) => ((List.range 10).filter (valid a b c)).map (fun rho => (a,b,c,rho)))
theorem exact_shapes : possibilities = [(0,3,0,1),(0,3,0,3),(1,1,0,2),(1,1,1,1),(1,1,1,3),(1,2,0,2),(1,2,0,4),(2,1,0,1)] := by decide
theorem small_332 (s : Nat) (hs : 6<=s) : (2*s-8+3-1+1)+3<=2*s-2 := by omega
theorem small_322 (s : Nat) (hs : 6<=s) : (2*s-7+3-2+1)+3<=2*s-2 := by omega
theorem top_two_projection (s l d : Nat) (hl : s-1<=l) (hd : d<=2) : s-3<=l-d := by omega
theorem top_single_radical (s l d : Nat) (hs : 6<=s) (hl : s-1<=l) (hd : d<=3) : s-3 <= (2*l-d)-(s-2) := by omega
theorem top_three_radical (s l d b : Nat) (hs : 6<=s) (hl : s-1<=l) (hd : d<=3) (hb : b<=1) : s-3 <= (2*l-d-b)-(s-3) := by omega
theorem direct_remainder (t : Nat) : t^2+2*(t+2)+3=(t+1)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem band (t : Nat) (h : 5<=t) : t^2+6<t^2+9 ∧ t^2+9<(t+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
#print axioms exact_shapes
#print axioms small_332
#print axioms small_322
#print axioms top_two_projection
#print axioms top_single_radical
#print axioms top_three_radical
#print axioms direct_remainder
#print axioms band
end AbelianClosure81_10
