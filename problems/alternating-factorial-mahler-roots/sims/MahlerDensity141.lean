import Mahler141

namespace MahlerDensity141
open Mahler141

-- All forward differences computed once as a literal integer triangle.
def diffRow : List Int → List Int
  | [] => []
  | [_] => []
  | a::b::xs => (b-a)::diffRow (b::xs)

def triangle : Nat → List Int → List Int
  | 0, _ => []
  | t+1, row => row.headD 0 :: triangle t (diffRow row)

def diffRowM (M : Int) : List Int → List Int
  | [] => []
  | [_] => []
  | a::b::xs => ((b-a)%M)::diffRowM M (b::xs)

def triangleM (M : Int) : Nat → List Int → List Int
  | 0, _ => []
  | t+1, row => row.headD 0 :: triangleM M t (diffRowM M row)

theorem diffRowM_eq (M : Int) (row : List Int) :
    diffRowM M (row.map fun x => x%M) = (diffRow row).map fun x => x%M := by
  match row with
  | [] => rfl
  | [a] => rfl
  | a::b::xs =>
    simp only [List.map_cons, diffRowM, diffRow]
    have ih := diffRowM_eq M (b::xs)
    simp only [List.map_cons] at ih
    rw [← Int.sub_emod, ih]

-- Literal modular reduction commutes with the entire difference triangle.
theorem triangleM_eq (M : Int) (t : Nat) (row : List Int) :
    triangleM M t (row.map fun x => x%M) = (triangle t row).map fun x => x%M := by
  induction t generalizing row with
  | zero => rfl
  | succ t ih =>
    rw [triangleM,triangle,List.map_cons,diffRowM_eq,ih]
    cases row <;> simp

def coeffTable (p H : Nat) : List Int :=
  let N := (p-1)*(H+1)+1
  let M := (p:Int)^(H+3)
  triangleM M N ((List.range N).map fun i => term p (i+1)%M)

def sample (p r h : Nat) (cs : List Int) : Int :=
  (cs[(p-1)*h+r]! / (- (p:Int))^h) % (p:Int)^3

def branch (p r a : Nat) (cs : List Int) : Nat × Nat × Bool :=
  let b0 := sample p r (a+p) cs
  let b1 := sample p r (a+2*p) cs
  let b2 := sample p r (a+3*p) cs
  let g0 := b0
  let g1 := b1-b0
  let g2 := b2-2*b1+b0
  let d := if g0 % (p:Int) != 0 || g1 % (p:Int) != 0 || g2 % (p:Int) != 0 then 0 else
           if g0 % (p:Int)^2 != 0 || g1 % (p:Int)^2 != 0 || g2 % (p:Int)^2 != 0 then 1 else 2
  let c0 := g0/(p:Int)^d % (p:Int)
  let c1 := g1/(p:Int)^d % (p:Int)
  let c2 := g2/(p:Int)^d % (p:Int)
  let roots := (List.range p).filter fun (x : Nat) =>
    (c0+c1*(x:Int)+c2*(x:Int)*((x:Int)-1)*(((p:Int)+1)/2)) % (p:Int) == 0
  let good := (c0 != 0 || c1 != 0 || c2 != 0) &&
    (d != 0 || (c1 == 0 && c2 == 0)) && (d == 2 || c2 == 0) &&
    roots.all (fun (x:Nat) => (c1+c2*(2*(x:Int)-1)*(((p:Int)+1)/2)) % (p:Int) != 0)
  (d,roots.length,good)

def tags (p : Nat) : List (Nat × Nat × Bool) :=
  let cs := coeffTable p (4*p-1)
  ((List.range (p-1)).flatMap fun r => (List.range p).map fun a => branch p (r+1) a cs)

def summary (p : Nat) : List Nat × Bool :=
  let ts := tags p
  ([ts.count (0,0,true),ts.count (1,0,true),ts.count (1,1,true),ts.count (2,0,true),ts.count (2,1,true),ts.count (2,2,true)], ts.all fun t => t.2.2)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem five_summary : summary 5 = ([17,1,1,1,0,0],true) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seven_summary : summary 7 = ([36,2,4,0,0,0],true) := by decide

#print axioms triangleM_eq
#print axioms five_summary
#print axioms seven_summary
end MahlerDensity141
