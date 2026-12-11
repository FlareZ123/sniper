import Std

namespace StrongWingDefect66

-- All arithmetic hypotheses are the rank/span facts proved in the manuscript.
-- No graph semantics or novelty statement is delegated to these scalar lemmas.
theorem normal_core_budget (r s c d : Nat)
    (hc : c = 2*r-1) (hr : 3 ≤ r) (hs : s = r+1)
    (hd : d ≤ 2) (hspan : 2*s ≤ c+d) : False := by omega

theorem single_block_needs_two_savings (r s c d : Nat)
    (hr : 3 ≤ r) (hc : c = 2*r-1) (hs : s = r+1)
    (hspan : 2*s ≤ c+1+d) : 2 ≤ d := by omega

theorem x_only_left_block (r a m q : Nat)
    (hr : 3 ≤ r) (ha : a = m+q) (hm : 2 ≤ m)
    (hmax : m ≤ 2) (hq : q = 0) : a < r+1 := by omega

theorem z_only_right_block (r a h q prev : Nat)
    (ha : a = h+q) (hh : h+1 ≤ r) (_hq : q ≤ 1)
    (hprev : prev+q ≤ 1) : a+prev ≤ r := by omega

theorem xz_forces_full_B (r a h m q : Nat)
    (hr : 3 ≤ r) (ha : a = r+1) (hs : a = h+m+q)
    (hh : h+1 ≤ r) (hm : 1 ≤ m) (hm2 : m ≤ 2)
    (hq : q ≤ 1) (htail : m = 2 → q = 0) : h = r-1 := by
  by_cases z : m = 2
  · have := htail z
    omega
  · omega

theorem y_rank (r i : Nat) (hr : 3 ≤ r) (hi : 1 ≤ i)
    (hleft : i-1 ≤ 1) (hright : r+1-i ≤ r-1) : i = 2 := by omega

theorem y_z_insufficient (r need available : Nat)
    (hr : 3 ≤ r) (hn : need = r-1) (ha : available ≤ r-2) :
    available < need := by omega

-- A strictly increasing finite integer list of length n contained in a
-- consecutive n-element interval is exactly that interval.  The bounds on
-- successive ranks are proved by induction, independently of the graph proof.
theorem inc_lower (f : Nat → Nat) (a i : Nat)
    (h0 : a ≤ f 0) (hstep : ∀ j, f j < f (j+1)) : a+i ≤ f i := by
  induction i with
  | zero => simpa using h0
  | succ i ih => have h := hstep i; omega

theorem inc_offset (f : Nat → Nat) (i d : Nat)
    (hstep : ∀ j, f j < f (j+1)) : f i+d ≤ f (i+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    change f i + (d+1) ≤ f (i+d+1)
    have h := hstep (i+d)
    omega

theorem inc_upper (f : Nat → Nat) (i d b : Nat)
    (hstep : ∀ j, f j < f (j+1)) (h : f (i+d) ≤ b) : f i+d ≤ b :=
  Nat.le_trans (inc_offset f i d hstep) h

theorem saturated_rank (f : Nat → Nat) (a n i : Nat)
    (hi : i ≤ n) (h0 : a ≤ f 0) (hstep : ∀ j, f j < f (j+1))
    (hlast : f n ≤ a+n) : f i = a+i := by
  have hlo := inc_lower f a i h0 hstep
  have hidx : i+(n-i)=n := by omega
  have hhi := inc_upper f i (n-i) (a+n) hstep (by rw [hidx]; exact hlast)
  omega

-- Doubled edge count, in a form avoiding any division truncation.
theorem doubled_edge_count (r n base extra removed total : Nat)
    (_hr : 3 ≤ r) (hb : 2*base = 2*r*n+(r-1)*(r-2))
    (he : extra = 3) (hd : removed = 2) (ht : total+removed=base+extra) :
    2*total = 2*r*n+(r-1)*(r-2)+2 := by omega

-- Literal SNN enumeration on concrete graphs.  The recursive patterns
-- choose the first crossing-block size, with a consecutive endpoint slice.
def hasEdge (r n i j : Nat) : Bool :=
  let token (a : Nat) := decide (r+1 ≤ a ∧ a ≤ 3*r-1 ∧ (a-(r+1))%2=0)
  let core (a : Nat) := decide (r+1 ≤ a ∧ a ≤ 3*r-1)
  let base := token i || token j || (core i && core j) || decide (n-r ≤ j-i)
  let add := decide ((i=1 ∧ j=3*r-2) ∨ (i=2 ∧ j=3*r) ∨ (i=r+2 ∧ j=3*r+1))
  let del := decide ((i=r+1 ∧ j=3*r) ∨ (i=r+3 ∧ j=3*r+2))
  (base && !del) || add

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

def block (r n a : Nat) (xs : List Nat) : Bool :=
  (List.range a).all fun i => hasEdge r n (xs[i]!) (xs[a+i]!)

def snn : Nat → Nat → Nat → List Nat → Bool
  | 0, _, _, _ => true
  | fuel+1, r, n, xs =>
    if xs.isEmpty then true else
      (List.range (xs.length/2)).any fun i =>
        let a := i+1
        block r n a xs && snn fuel r n (xs.drop (2*a))

def hasTarget (r : Nat) : Bool :=
  let n:=4*r-1
  (choose (2*(r+1)) ((List.range n).map (·+1))).any (snn (r+1) r n)

def edgeCount (r : Nat) : Nat :=
  let n:=4*r-1
  ((List.range n).map fun i => ((List.range n).filter fun j =>
    decide (i<j) && hasEdge r n (i+1) (j+1)).length).sum

-- Kernel-checked concrete checks, not an unbounded graph proof.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite3 : hasTarget 3 = false ∧ edgeCount 3 = 35 := by decide

#print axioms normal_core_budget
#print axioms single_block_needs_two_savings
#print axioms x_only_left_block
#print axioms z_only_right_block
#print axioms xz_forces_full_B
#print axioms y_rank
#print axioms y_z_insufficient
#print axioms saturated_rank
#print axioms doubled_edge_count
#print axioms finite3
end StrongWingDefect66
