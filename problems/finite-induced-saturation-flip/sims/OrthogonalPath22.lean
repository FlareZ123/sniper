import Std

namespace OrthogonalPath22
abbrev F := Fin 3
abbrev Mat := F × F × F × F

def mul (A B : Mat) : Mat :=
  (A.1*B.1 + A.2.1*B.2.2.1,
   A.1*B.2.1 + A.2.1*B.2.2.2,
   A.2.2.1*B.1 + A.2.2.2*B.2.2.1,
   A.2.2.1*B.2.1 + A.2.2.2*B.2.2.2)
def one : Mat := (1,0,0,1)
def det (A : Mat) : F := A.1*A.2.2.2 - A.2.1*A.2.2.1
def transfer (a : F) : Mat := (-a,2,1,0)
def vals : List F := [0,1,2]
def mats : List Mat := vals.flatMap fun a => vals.flatMap fun b => vals.flatMap fun c => vals.map fun d => (a,b,c,d)
def group : List Mat := mats.filter fun A => det A == 1
def reach (n : Nat) : List Mat := match n with
  | 0 => [one]
  | n+1 => (vals.flatMap fun a => (reach n).map fun M => mul (transfer a) M).eraseDups

def cont (n : Nat) : List (F × F) := match n with
  | 0 => [(1,0)]
  | n+1 => (vals.flatMap fun a => (cont n).map fun p => (a*p.1-p.2,p.1)).eraseDups

def pairs : List (F × F) := vals.flatMap fun a => vals.map fun b => (a,b)

theorem transfer_four : group.length = 24 ∧
    group.all (fun A => (reach 4).contains A) = true ∧
    (reach 4).all (fun A => group.contains A) = true := by decide

theorem continuant_three : (pairs.filter (· != (0,0))).length = 8 ∧
    (pairs.filter (· != (0,0))).all (fun p => (cont 3).contains p) = true ∧
    (cont 3).all (fun p => p != (0,0)) = true := by decide

theorem transfer_fixed_ends : vals.all (fun a => vals.all (fun b =>
    (reach 4).any (fun M => mul (transfer b) (mul M (transfer a)) == one))) = true := by decide

theorem continuant_singular_fixed_end : vals.all (fun a => [1,2].all (fun s : F =>
    (cont 3).contains (s,a*s))) = true := by decide

theorem continuant_invertible_fixed_end : vals.all (fun a => [1,2].all (fun s : F =>
    (cont 3).any (fun p => a*p.1-p.2 == s))) = true := by decide

#print axioms transfer_four
#print axioms continuant_three
#print axioms transfer_fixed_ends
#print axioms continuant_singular_fixed_end
#print axioms continuant_invertible_fixed_end
end OrthogonalPath22
