import Std

namespace BinaryMahlerDensity141

abbrev G := Nat × Nat

def add (a b : G) : G := ((a.1+b.1)%8,(a.2+b.2)%8)
def mul (a b : G) : G := ((a.1*b.1+64-a.2*b.2)%8,(a.1*b.2+a.2*b.1)%8)
def one : G := (1,0)
def zero : G := (0,0)
def pow (a : G) : Nat → G
  | 0 => one
  | n+1 => mul (pow a n) a

def ecoeff : List Nat := [1,1,1,6,6,1,0,1,0,3,6,0]

def trans (b c d : Nat) : G :=
  if c ≤ b+2*d then
    let l := b+2*d-c
    mul (pow (1,1) d) (mul (pow (0,1) l) (ecoeff[l]!,0))
  else zero

def start : List G := [one,zero,zero,zero,zero,zero]
def step (r : List G) (b : Nat) : List G :=
  (List.range 6).map (fun d =>
    (List.range 6).foldl (fun x c => add x (mul r[c]! (trans b c d))) zero)

def word (r : List G) (bs : List Nat) : List G := bs.foldl step r
def reset : List G := word start (List.replicate 6 0)
def motif (bs : List Nat) : G := (word reset bs).head!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem motif_residues :
  [motif [1,1,0,0,0,0], motif [1,0,1,0,0,0],
   motif [1,0,0,1,0,0], motif [1,0,0,0,1,0],
   motif [1,0,0,0,0,1]] = [(6,5),(5,6),(7,6),(1,4),(1,0)] := by decide

def generated : List G :=
  (List.range 4).flatMap (fun a => (List.range 2).flatMap (fun b =>
    (List.range 4).map (fun c => mul (mul (pow (0,1) a) (pow (5,0) b)) (pow (7,6) c))))

theorem generators :
  mul (5,6) (7,6) = (7,0) ∧
  mul (pow (7,6) 2) (1,4) = (5,0) ∧
  mul (mul (6,5) (5,6)) (mul (pow (7,6) 2) (1,4)) = (0,1) := by decide

def allPairs : List G := (List.range 8).flatMap (fun a => (List.range 8).map (fun b => (a,b)))

theorem generates_all_mod8 :
  allPairs.all (fun a => ((a.1+a.2)%2==1) == generated.contains a) = true := by decide

theorem zero_bit_no_return (c d l : Nat) (h : l+c=2*d) (hc : 0<c) : 0<d := by omega

def ZeroPath (c : Nat) : List Nat → Prop
  | [] => True
  | d::ds => c≤2*d ∧ ZeroPath d ds

theorem positive_zero_run (ds : List Nat) (c : Nat) (h : ZeroPath c ds)
    (hc : 0<c) : ds.length ≤ ds.sum := by
  induction ds generalizing c with
  | nil => simp
  | cons d ds ih =>
    simp [ZeroPath] at h
    have hd : 0<d := by omega
    have hr := ih d h.2 hd
    simp
    omega

theorem carry_count_reset (ds : List Nat) (c M : Nat) (h : ZeroPath c ds)
    (hc : 0<c) (hM : M≤ds.length) : M≤ds.sum := by
  exact Nat.le_trans hM (positive_zero_run ds c h hc)

#print axioms motif_residues
#print axioms generators
#print axioms generates_all_mod8
#print axioms zero_bit_no_return
#print axioms positive_zero_run
#print axioms carry_count_reset

end BinaryMahlerDensity141
