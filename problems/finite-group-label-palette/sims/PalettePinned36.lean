import Std

namespace PalettePinned36

theorem prescribed_middle (d r c : Int) (hc : 0 ≤ c ∧ c ≤ 1)
    (hp : r % 2 = (c - d / 2) % 2) :
    (d + 2*r) % 4 = d % 2 + 2*c := by omega

theorem opposite_low_bits (d e r s : Int) (h : d % 2 ≠ e % 2) :
    (d+2*r)%8 ≠ (e+2*s)%8 := by omega

theorem distinct_middle (d e r s c k : Int)
    (hc : 0 ≤ c ∧ c ≤ 1) (hk : 0 ≤ k ∧ k ≤ 1) (hck : c ≠ k)
    (hde : d%2=e%2) (hr : r%2=(c-d/2)%2) (hs : s%2=(k-e/2)%2) :
    (d+2*r)%8 ≠ (e+2*s)%8 := by omega

theorem pinned_odd_parity (d a r c : Int)
    (hd : d%2=1) (hc : 0 ≤ c ∧ c ≤ 1)
    (hs : 2*r-a=2*c-1) :
    (d-a)%2=0 ∧ ((d-a)/2)%2=(c-d/2-r)%2 := by omega

theorem pinned_even_parity (d a r c eps : Int)
    (hd : d%2=0) (hc : 0 ≤ c ∧ c ≤ 1)
    (he : eps=2*c ∨ eps= -2*c) (hs : 2*r-a=eps) :
    (d-a)%2=0 ∧ ((d-a)/2)%2=(c-d/2-r)%2 := by omega

theorem assembled_weight (d a r t eps : Int)
    (h : 2*r-a=eps) (ht : 2*t=d-a) :
    d+2*(r+t)=2*d+eps := by omega

theorem mixed_same_spin (d e eps : Int) (h : (d-e)%4=2) :
    (2*d+eps)%8 ≠ (2*e+eps)%8 := by omega

theorem residual_parity (p red : Int) (h : p%2=0) :
    (p-2*red)%2=0 := by omega

def pairRows : List (List Nat) := [[0,4,5,7],[1,2,6],[6,7],[2,3,4,5],[0,6],[1,3],[2,3,4,6]]
def E : List (Nat × Nat) :=
    ((List.range 7).flatMap fun i =>
      ((pairRows[i]!).flatMap fun j =>
        [(2*i,16+2*j),(2*i,17+2*j),(2*i+1,16+2*j),(2*i+1,17+2*j)]) ++
      [(2*i,32+i%2),(2*i+1,32+i%2)]) ++
    ((List.range 8).flatMap fun j => [(14+j%2,16+2*j),(14+j%2,17+2*j)]) ++
    [(14,32),(15,33)]
def support : List (Nat × Nat) := [(6,20),(7,20),(10,18),(11,18),(12,21),(13,23),(15,22)]
def red : List (Nat × Nat) := [
 (0,16),(0,17),(0,24),(0,25),(0,30),(1,24),(1,25),(1,31),
 (2,18),(2,20),(2,28),(2,33),(3,18),(3,21),(3,29),(3,33),
 (4,30),(5,32),(6,20),(6,21),(6,22),(6,23),(6,33),
 (7,20),(7,21),(7,26),(7,27),(7,33),(8,16),(9,17),(9,29),(9,32),
 (10,18),(10,19),(10,22),(11,18),(11,19),(11,33),
 (12,21),(12,22),(12,25),(12,28),(12,32),(13,21),(13,23),(13,24),(13,28),(13,29),
 (14,28),(14,29),(14,32),(15,22),(15,23),(15,26),(15,27),(15,31)]
def degree (edges : List (Nat × Nat)) (v : Nat) : Nat :=
    (edges.filter fun e => e.1 == v || e.2 == v).length
def weight (v : Nat) : Nat := (degree E v + 2*degree red v)%8
def pins : List Nat := [6,7,10,11,12,13,15,22]
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_weights_proper : E.all (fun e => weight e.1 != weight e.2) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_edges_and_support : E.length=116 ∧
    red.all (fun e => E.contains e)=true ∧ support.all (fun e => red.contains e)=true ∧
    pins.all (fun v => degree support v == 1)=true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_parity_bad : (List.range 34).all (fun v => degree E v % 2 == 1)=true ∧
    ((List.range 34).map (fun v => degree E v / 2)).sum % 2=1 ∧
    E.all (fun e => e.1 < 16 && e.2 >= 16)=true := by decide

#print axioms prescribed_middle
#print axioms opposite_low_bits
#print axioms distinct_middle
#print axioms pinned_odd_parity
#print axioms pinned_even_parity
#print axioms assembled_weight
#print axioms mixed_same_spin
#print axioms residual_parity
#print axioms literal_weights_proper
#print axioms literal_edges_and_support
#print axioms literal_parity_bad
end PalettePinned36
