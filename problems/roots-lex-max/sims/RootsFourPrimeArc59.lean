import Std

namespace RootsFourPrimeArc59
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Z2 := Int × Int

def add (a b : Z2) : Z2 := (a.1+b.1,a.2+b.2)
def sub (a b : Z2) : Z2 := (a.1-b.1,a.2-b.2)
def rot (a : Z2) (j : Nat) : Z2 :=
  match j%6 with
  | 0 => a | 1 => (-a.2,a.1+a.2) | 2 => (-a.1-a.2,a.1)
  | 3 => (-a.1,-a.2) | 4 => (a.2,-a.1-a.2) | _ => (a.1+a.2,-a.1)
def pow (j : Nat) : Z2 := rot (1,0) j
def value (b : Nat) : Z2 := ((List.range 6).filter (fun j => b.testBit j)).foldl (fun x j => add x (pow j)) (0,0)
def D : List Z2 := [(-1,1),(-1,2),(0,0),(0,1),(0,2),(1,-1),(1,0),(1,1),(2,-1),(2,0)]
def phase (j : Nat) : List Z2 := D.map (fun v => rot v j)
def diff (k j : Nat) : List Z2 := ((phase k).flatMap (fun x => (phase j).map (fun y => sub x y))).eraseDups
def intersection (sets : List (List Z2)) : List Z2 :=
  match sets with
  | [] => []
  | A::As => A.filter (fun v => As.all (fun s => s.contains v))
def phases (j s : Nat) : List Nat := (List.range 5).map (fun t => (j+s*t)%6)

theorem forced_residual : ∀ b : Fin 64, b.val.testBit 0=true → b.val.testBit 1=true → value b.val∈D := by decide

theorem forced_zero_mask : ∀ b : Fin 64, b.val.testBit 0=true → b.val.testBit 1=true → value b.val=(0,0) → b.val=27 ∨ b.val=63 := by decide

theorem five_phases : ∀ j : Fin 6, ∀ s : Fin 6, (s.val=1 ∨ s.val=5) → intersection ((phases j.val s.val).map phase) = [(0,0)] := by decide +kernel

theorem halfplane : ∀ v : Fin 64, v.val.testBit 0=true → v.val.testBit 1=true → 0 ≤ (value v.val).1+(value v.val).2 := by decide

theorem opposite_cones_zero (x y : Int) (h0 : x+y≤0) (h1 : x≤0) (h3 : -x-y≤0) (h4 : -x≤0) : x=0 ∧ y=0 := by omega

def idx (a b : Nat) : Nat := (11*a+45*b)%55

def edgeDiff (a : Nat) : List Z2 := intersection ((List.range 11).map (fun b => diff (idx ((a+3)%5) b) (idx a b)))

theorem exceptional0 : (edgeDiff 0).all (fun v => decide (0≤v.1 ∧ v.2≤0)) = true := by decide +kernel
theorem exceptional1 : (edgeDiff 1).all (fun v => decide (0≤v.1 ∧ v.2≤0)) = true := by decide +kernel
theorem exceptional2 : (edgeDiff 2).all (fun v => decide (0≤v.1 ∧ v.2≤0)) = true := by decide +kernel
theorem exceptional3 : (edgeDiff 3).all (fun v => decide (0≤v.1 ∧ v.2≤0)) = true := by decide +kernel
theorem exceptional4 : (edgeDiff 4).all (fun v => decide (0≤v.1 ∧ v.2≤0)) = true := by decide +kernel

theorem cone_cycle_sum (v0 v1 v2 v3 v4 : Z2)
    (h0 : 0≤v0.1 ∧ v0.2≤0) (h1 : 0≤v1.1 ∧ v1.2≤0) (h2 : 0≤v2.1 ∧ v2.2≤0)
    (h3 : 0≤v3.1 ∧ v3.2≤0) (h4 : 0≤v4.1 ∧ v4.2≤0)
    (hx : v0.1+v1.1+v2.1+v3.1+v4.1=0) (hy : v0.2+v1.2+v2.2+v3.2+v4.2=0) :
    v0=(0,0) ∧ v1=(0,0) ∧ v2=(0,0) ∧ v3=(0,0) ∧ v4=(0,0) := by
  have a0 : v0.1=0 := by omega
  have b0 : v0.2=0 := by omega
  have a1 : v1.1=0 := by omega
  have b1 : v1.2=0 := by omega
  have a2 : v2.1=0 := by omega
  have b2 : v2.2=0 := by omega
  have a3 : v3.1=0 := by omega
  have b3 : v3.2=0 := by omega
  have a4 : v4.1=0 := by omega
  have b4 : v4.2=0 := by omega
  exact ⟨Prod.ext a0 b0,Prod.ext a1 b1,Prod.ext a2 b2,Prod.ext a3 b3,Prod.ext a4 b4⟩

#print axioms forced_residual
#print axioms forced_zero_mask
#print axioms five_phases
#print axioms halfplane
#print axioms opposite_cones_zero
#print axioms exceptional0
#print axioms exceptional1
#print axioms exceptional2
#print axioms exceptional3
#print axioms exceptional4
#print axioms cone_cycle_sum
end RootsFourPrimeArc59
