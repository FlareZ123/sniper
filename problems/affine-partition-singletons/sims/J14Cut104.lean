import Std
namespace J14Cut104
set_option maxHeartbeats 0
set_option maxRecDepth 10000
structure P where
  p1 : Nat
  p2 : Nat
  p3 : Nat
  p4 : Nat
  p5 : Nat
  p6 : Nat
  deriving DecidableEq, Repr
def count (p : P) := p.p1+p.p2+p.p3+p.p4+p.p5+p.p6
def weight (p : P) := p.p1+2*p.p2+3*p.p3+4*p.p4+5*p.p5+6*p.p6
def choose2 (n : Int) := n*(n-1)/2
def localCut (t : Nat) (p : P) : Int :=
  let a : Int := p.p1
  let b : Int := p.p2
  let c : Int := p.p3
  let d : Int := p.p4
  let e : Int := p.p5
  let f : Int := p.p6
  (-15+100*(a+b+c-d-e-f)+61*choose2 a+choose2 b+92*choose2 c+75*choose2 d+6*choose2 e+37*choose2 f
    + 18*a*b-100*a*c+4*a*d-14*a*e+100*a*f-14*b*c-24*b*d+10*b*e+37*b*f
    + 100*c*d-7*c*e-100*c*f-67*d*e+13*d*f-60*e*f
    + (if t=1 then -100 else 100)+(t:Int)*(12*a-44*b+46*c+100*(d+e+f)))
def excluded : List P := [
  ⟨8,0,7,0,0,0⟩,
  ⟨0,8,0,2,1,0⟩,
  ⟨0,6,0,3,1,0⟩,
  ⟨0,4,0,4,1,0⟩,
  ⟨1,3,0,3,2,0⟩,
  ⟨1,1,0,4,2,0⟩,
  ⟨2,2,0,2,3,0⟩,
  ⟨0,3,0,2,3,0⟩,
  ⟨1,1,1,2,3,0⟩,
  ⟨2,0,0,3,3,0⟩,
  ⟨0,1,0,3,3,0⟩,
  ⟨1,2,0,1,4,0⟩,
  ⟨2,0,1,1,4,0⟩,
  ⟨0,1,1,1,4,0⟩,
  ⟨1,0,0,2,4,0⟩,
  ⟨1,0,1,0,5,0⟩,
  ⟨0,0,0,1,5,0⟩,
  ⟨0,3,0,3,1,1⟩,
  ⟨1,2,0,2,2,1⟩,
  ⟨0,1,1,2,2,1⟩,
  ⟨1,0,0,3,2,1⟩,
  ⟨2,0,2,0,3,1⟩,
  ⟨0,1,2,0,3,1⟩,
  ⟨0,2,0,1,3,1⟩,
  ⟨1,0,1,1,3,1⟩,
  ⟨0,0,0,2,3,1⟩,
  ⟨1,1,0,0,4,1⟩,
  ⟨0,0,1,0,4,1⟩,
  ⟨0,2,0,2,1,2⟩,
  ⟨0,0,0,3,1,2⟩,
  ⟨0,2,1,0,2,2⟩,
  ⟨1,0,2,0,2,2⟩,
  ⟨0,0,1,1,2,2⟩,
  ⟨0,1,0,0,3,2⟩,
  ⟨0,1,3,0,0,3⟩,
  ⟨0,0,2,0,1,3⟩,
  ⟨0,1,0,1,1,3⟩,
  ⟨0,0,0,0,1,4⟩
]
def valid (t : Nat) (p : P) : Prop := weight p=12+17*t ∧ count p<=18 ∧ (t≠0 ∨ count p>=3) ∧
  p.p1+p.p2+p.p3+p.p4+p.p5>0 ∧ (t≠1 ∨ p∉excluded)
instance (t : Nat) (p : P) : Decidable (valid t p) := by unfold valid; infer_instance
def part (t p6 p5 : Nat) : List P :=
  let T:=12+17*t
  (List.range (min (18-p6-p5) ((T-6*p6-5*p5)/4)+1)).flatMap fun p4 =>
  (List.range (min (18-p6-p5-p4) ((T-6*p6-5*p5-4*p4)/3)+1)).flatMap fun p3 =>
  (List.range (min (18-p6-p5-p4-p3) ((T-6*p6-5*p5-4*p4-3*p3)/2)+1)).map fun p2 =>
  let p1:=T-6*p6-5*p5-4*p4-3*p3-2*p2
  {p1,p2,p3,p4,p5,p6}
def goodPart (t p6 p5 : Nat) : Bool := (part t p6 p5).all fun p => !(decide (valid t p)) || decide (0<=localCut t p)
theorem partMem (t : Nat) (p : P) (h : valid t p) : p ∈ part t p.p6 p.p5 := by
  have hw : p.p1+2*p.p2+3*p.p3+4*p.p4+5*p.p5+6*p.p6=12+17*t := h.1
  have hc : p.p1+p.p2+p.p3+p.p4+p.p5+p.p6<=18 := h.2.1
  have hp1 : 12+17*t-6*p.p6-5*p.p5-4*p.p4-3*p.p3-2*p.p2=p.p1 := by omega
  unfold part
  apply List.mem_flatMap.mpr
  refine ⟨p.p4,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨p.p3,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨p.p2,List.mem_range.mpr (by omega),?_⟩
  simp only [hp1]
theorem allParts (t p6 p5 : Nat) (ht : t<=2) (hw : 6*p6+5*p5<=12+17*t) : goodPart t p6 p5=true := by
  have ht' : t=0 ∨ t=1 ∨ t=2 := by omega
  rcases ht' with rfl | rfl | rfl
  · have h6 : p6=0 ∨ p6=1 ∨ p6=2 := by omega
    rcases h6 with rfl | rfl | rfl
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 := by omega
      rcases h5 with rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 := by omega
      rcases h5 with rfl | rfl <;> decide +kernel
    · have h5 : p5=0 := by omega
      rw [h5]
      decide +kernel
  · have h6 : p6=0 ∨ p6=1 ∨ p6=2 ∨ p6=3 ∨ p6=4 := by omega
    rcases h6 with rfl | rfl | rfl | rfl | rfl
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 ∨ p5=4 ∨ p5=5 := by omega
      rcases h5 with rfl | rfl | rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 ∨ p5=4 := by omega
      rcases h5 with rfl | rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 := by omega
      rcases h5 with rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 := by omega
      rcases h5 with rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 := by omega
      rcases h5 with rfl | rfl <;> decide +kernel
  · have h6 : p6=0 ∨ p6=1 ∨ p6=2 ∨ p6=3 ∨ p6=4 ∨ p6=5 ∨ p6=6 ∨ p6=7 := by omega
    rcases h6 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 ∨ p5=4 ∨ p5=5 ∨ p5=6 ∨ p5=7 ∨ p5=8 ∨ p5=9 := by omega
      rcases h5 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 ∨ p5=4 ∨ p5=5 ∨ p5=6 ∨ p5=7 ∨ p5=8 := by omega
      rcases h5 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 ∨ p5=4 ∨ p5=5 ∨ p5=6 := by omega
      rcases h5 with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 ∨ p5=4 ∨ p5=5 := by omega
      rcases h5 with rfl | rfl | rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 ∨ p5=4 := by omega
      rcases h5 with rfl | rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 ∨ p5=3 := by omega
      rcases h5 with rfl | rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 ∨ p5=1 ∨ p5=2 := by omega
      rcases h5 with rfl | rfl | rfl <;> decide +kernel
    · have h5 : p5=0 := by omega
      rw [h5]
      decide +kernel

theorem local_cut_universal (t : Nat) (p : P) (ht : t<=2) (h : valid t p) : 0<=localCut t p := by
  have hw : p.p1+2*p.p2+3*p.p3+4*p.p4+5*p.p5+6*p.p6=12+17*t := h.1
  have hb : 6*p.p6+5*p.p5<=12+17*t := by omega
  have hc := allParts t p.p6 p.p5 ht hb
  have hm := partMem t p h
  have hgood := List.all_eq_true.mp hc p hm
  simp [h] at hgood
  exact hgood
#print axioms allParts
#print axioms partMem
#print axioms local_cut_universal
end J14Cut104
