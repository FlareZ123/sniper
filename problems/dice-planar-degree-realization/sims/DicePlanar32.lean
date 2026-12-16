import Lean

namespace DicePlanar32

-- Degree profile of the interior of a 2-by-2 block after 0,1,2,3 face insertions.
-- Coordinates are degrees 2,...,9. The first four entries in each raw degree
-- list are the original grid vertices A,B,C,D; the remainder are insertions.
def raw : Nat → List Nat
  | 0 => [6,6,6,6]
  | 1 => [7,7,7,6,3]
  | 2 => [8,8,7,6,4,3]
  | _ => [9,8,7,6,5,4,3]

def profile (s : Nat) : List Nat :=
  (List.range 8).map (fun i => (raw s).count (i+2))

theorem profile0 : profile 0 = [0,0,0,0,4,0,0,0] := by decide
theorem profile1 : profile 1 = [0,1,0,0,1,3,0,0] := by decide
theorem profile2 : profile 2 = [0,1,1,0,1,1,2,0] := by decide
theorem profile3 : profile 3 = [0,1,1,1,1,1,1,1] := by decide

-- Four patch multipliers, then counts of individual vertices in regular
-- degree-2,3,4,5 components, all in units of L^2.
def mix (d : Nat) : List Nat × List Nat :=
  match d with
  | 2 => ([0,0,0,0],[12,0,0,0])
  | 3 => ([0,0,0,0],[12,12,0,0])
  | 4 => ([0,0,0,0],[12,12,12,0])
  | 5 => ([0,0,0,0],[12,12,12,12])
  | 6 => ([3,0,0,0],[12,12,12,12])
  | 7 => ([2,4,0,0],[12,8,12,12])
  | 8 => ([1,2,6,0],[12,4,6,12])
  | _ => ([0,0,0,12],[12,0,0,0])

def combined (d k : Nat) : Nat :=
  let (p,r) := mix d
  (List.range 4).foldl (fun s i => s + p[i]! * (raw i).count k) 0 +
  r[k-2]?.getD 0

theorem all_mixtures : (List.range 8).all (fun i =>
    let d := i+2
    (List.range 8).all (fun j => combined d (j+2) = if j+2 ≤ d then 12 else 0)) = true := by decide

theorem mixture_patch_cap : (List.range 8).all (fun i => (mix (i+2)).1.sum ≤ 12) = true := by decide

theorem regular_divisibility : (List.range 8).all (fun i =>
  let r := (mix (i+2)).2
  r[0]! % 3 = 0 && r[1]! % 4 = 0 && r[2]! % 6 = 0 && r[3]! % 12 = 0) = true := by decide

-- Boundary budget and nominal count for L=4000.
def M : Nat := 12 * 4000^2
def E : Nat := 96 * 4000
def B : Nat := M+E

theorem boundary_slack : 250*(2*E) ≤ B := by decide

-- With a common block count t, target histogram coordinates v in [m,1.01m],
-- and a block coordinate c in [M-E,M+E], the residual is at most 0.019m.
-- This arithmetic lemma is independent of the graph construction.
theorem residual_bound (m v c t : Nat)
    (hm : 200*B ≤ m) (hvlow : m ≤ v) (hvhigh : 100*v ≤ 101*m)
    (hc1 : c ≤ B) (hc2 : B ≤ c + 2*E)
    (ht1 : t*B ≤ m) (ht2 : m < t*B + B) :
    t*c ≤ v ∧ 1000*(v-t*c) ≤ 19*m := by
  have htc : t*c ≤ t*B := Nat.mul_le_mul_left t hc1
  have h1 : t*B ≤ t*(c+2*E) := Nat.mul_le_mul_left t hc2
  rw [Nat.mul_add] at h1
  have h2 : 250*(t*(2*E)) ≤ t*B := by
    have h := Nat.mul_le_mul_left t boundary_slack
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have h3 : 250*(t*B) ≤ 250*m := Nat.mul_le_mul_left 250 ht1
  omega

-- Sum of the star-center degrees 2,...,9 is 44.
theorem star_budget (m r2 r3 r4 r5 r6 r7 r8 r9 : Nat)
    (h2 : 1000*r2 ≤ 19*m) (h3 : 1000*r3 ≤ 19*m)
    (h4 : 1000*r4 ≤ 19*m) (h5 : 1000*r5 ≤ 19*m)
    (h6 : 1000*r6 ≤ 19*m) (h7 : 1000*r7 ≤ 19*m)
    (h8 : 1000*r8 ≤ 19*m) (h9 : 1000*r9 ≤ 19*m) :
    2*r2+3*r3+4*r4+5*r5+6*r6+7*r7+8*r8+9*r9 ≤ m := by omega

theorem leftover_even (leaves centers : Nat) (h : centers ≤ leaves)
    (hp : (leaves+centers)%2 = 0) : (leaves-centers)%2 = 0 := by omega

-- Mean of X+4*1_(X=1)+2*1_(X=2) exceeds six for every d>=10.
-- Twice d times the excess is d^2-11d+12, avoiding subtraction.
theorem obstruction_all_d (d : Nat) (hd : 10 ≤ d) :
    12*d < d*(d+1)+12 := by
  have h : 0 ≤ (d-10) := Nat.zero_le _
  have he : d = (d-10)+10 := by omega
  calc
    12*d = 12*((d-10)+10) := by rw [← he]
    _ < ((d-10)+10)*(((d-10)+10)+1)+12 := by
      let k := d-10
      change 12*(k+10) < (k+10)*(k+10+1)+12
      rw [show (k+10)*(k+10+1)+12 = k*k+21*k+122 by
        simp [Nat.add_mul, Nat.mul_add]; omega]
      omega
    _ = d*(d+1)+12 := by rw [← he]

#print axioms profile0
#print axioms profile1
#print axioms profile2
#print axioms profile3
#print axioms all_mixtures
#print axioms mixture_patch_cap
#print axioms regular_divisibility
#print axioms boundary_slack
#print axioms residual_bound
#print axioms star_budget
#print axioms leftover_even
#print axioms obstruction_all_d

end DicePlanar32
