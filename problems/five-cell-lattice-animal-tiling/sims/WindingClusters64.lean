import Std

namespace WindingClusters64

-- Five available even windings cover all possible phases in F5.
def windings : List Int := [-4,-2,0,2,4]
theorem winding_residues : (windings.map (fun x => x % 5)) = [1,3,0,2,4] := by decide

def phase (u v : Nat) : Bool :=
  windings.any (fun b => ((Int.ofNat u + b * Int.ofNat v) % 5 == 0))
theorem all_nonzero_second : (List.range 5).all (fun u => ([1,2,3,4] : List Nat).all (phase u)) = true := by decide

-- For eigenprojections of quarter-turns, the small g=3 case only needs +/-2.
theorem eigenphases : (List.range 5).all (fun u => ([2,3] : List Nat).all (fun r =>
  ([-2,2] : List Int).any (fun b => ((Int.ofNat u + b * Int.ofNat r * Int.ofNat u) % 5 == 0)))) = true := by decide

-- Main staircase uses k+1 consecutive vertices in each column.
-- Remaining rows form consecutive pairs when g is odd and k even.
theorem remainder_even (g k : Nat) (hg : g % 2 = 1) (hk : k % 2 = 0) (hle : k < g) : (g-k-1)%2=0 := by omega

theorem column_partition (g k : Nat) (h : k < g) : k+1+(g-k-1)=g := by omega

-- Sum the winding contributions with a compensating phase at every vertex.
theorem monodromy (g b u v c e : Int) :
  g*u + g*b*v + g*g*c + g*g*b*e = g * ((u+g*c)+b*(v+g*e)) := by
  simp only [Int.mul_add]
  rw [← Int.mul_assoc, ← Int.mul_assoc, ← Int.mul_assoc, ← Int.mul_assoc]
  -- rearrange the products and sums without division
  ac_rfl

theorem phase_multiple (u v b h : Int) (H : u+b*v=5*h) (g : Int) : g*(u+b*v)=5*(g*h) := by
  rw [H]; ac_rfl

-- Centered pairs have identical signed differences iff their centered residues coincide.
def eqPair (a b c d : Nat) : Bool := ((a==c && b==d) || (a==d && b==c))
def centered (a b : Nat) : Nat × Nat := ((a+5-(3*(a+b)%5))%5,(b+5-(3*(a+b)%5))%5)
def diff (a b : Nat) := (a+5-b)%5
theorem pair_center_check : (List.range 5).all (fun a => (List.range 5).all (fun b => (List.range 5).all (fun c => (List.range 5).all (fun d =>
  let p:=centered a b; let q:=centered c d
  eqPair p.1 p.2 q.1 q.2 == (diff a b==diff c d || diff a b==diff d c))))) = true := by decide

#print axioms winding_residues
#print axioms all_nonzero_second
#print axioms eigenphases
#print axioms remainder_even
#print axioms column_partition
#print axioms monodromy
#print axioms phase_multiple
#print axioms pair_center_check
end WindingClusters64
