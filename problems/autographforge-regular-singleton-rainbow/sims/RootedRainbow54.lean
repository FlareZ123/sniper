import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RootedRainbow54

structure Profile where
  c : Nat
  d0 : Nat
  d1 : Nat
  r2 : Nat
  r1 : Nat
  r0 : Nat
  rx : Nat
  deriving Repr, DecidableEq

def mD (p : Profile) : Nat := min p.c p.d1
def mR (p : Profile) : Nat := min p.r2 (min p.r1 p.r0)

def Weak (p : Profile) : Prop :=
  p.c ≤ mR p ∧ mD p ≤ p.rx ∧ mD p + 1 ≤ p.r2 ∧
  p.d1 ≤ p.d0 ∧ p.r1 = p.rx + 1 ∧ p.rx ≤ p.r2 ∧ p.rx ≤ p.r0

instance (p : Profile) : Decidable (Weak p) := by unfold Weak; infer_instance

def join (p q : Profile) : Profile where
  c := 1 + mD p + mD q
  d0 := p.c + q.c
  d1 := min (p.c + q.c) (min (p.c + q.d0) (p.d0 + q.c))
  r2 := 2 + p.rx + q.rx
  r1 := 1 + mR p + mR q
  r0 := min (p.r2 + mR q) (mR p + q.r2)
  rx := mR p + mR q

theorem mR_le_r2 (p : Profile) : mR p ≤ p.r2 := Nat.min_le_left ..
theorem mR_le_r1 (p : Profile) : mR p ≤ p.r1 := Nat.le_trans (Nat.min_le_right ..) (Nat.min_le_left ..)
theorem mR_le_r0 (p : Profile) : mR p ≤ p.r0 := Nat.le_trans (Nat.min_le_right ..) (Nat.min_le_right ..)
theorem mD_le_c (p : Profile) : mD p ≤ p.c := Nat.min_le_left ..
theorem mD_le_d1 (p : Profile) : mD p ≤ p.d1 := Nat.min_le_right ..

theorem joinWeak (p q : Profile) (hp : Weak p) (hq : Weak q) : Weak (join p q) := by
  rcases hp with ⟨pc,pd,ps,pd0,pr1,pr2,pr0⟩
  rcases hq with ⟨qc,qd,qs,qd0,qr1,qr2,qr0⟩
  have dpR : mD p ≤ mR p := Nat.le_trans (mD_le_c p) pc
  have dqR : mD q ≤ mR q := Nat.le_trans (mD_le_c q) qc
  have dpx : mD p ≤ p.rx := pd
  have dqx : mD q ≤ q.rx := qd
  have pR1 := mR_le_r1 p; have qR1 := mR_le_r1 q
  have pR2 := mR_le_r2 p; have qR2 := mR_le_r2 q
  have hC2 : (join p q).c + 1 ≤ (join p q).r2 := by simp [join]; omega
  have hC1 : (join p q).c ≤ (join p q).r1 := by simp [join]; omega
  have hC0 : (join p q).c ≤ (join p q).r0 := by
    simp only [join, Nat.le_min]; constructor <;> omega
  have hD0 : (join p q).d0 ≤ (join p q).rx := by simp [join]; omega
  have hD1 : (join p q).d1 ≤ (join p q).d0 := Nat.min_le_left ..
  have hC : (join p q).c ≤ mR (join p q) := by
    unfold mR
    simp only [Nat.le_min]
    omega
  have hS : mD (join p q) + 1 ≤ (join p q).r2 := by
    have := mD_le_c (join p q); omega
  refine ⟨hC, Nat.le_trans (mD_le_d1 (join p q)) (Nat.le_trans hD1 hD0), hS, hD1, ?_, ?_, ?_⟩
  · simp [join]; omega
  · simp [join]; omega
  · simp only [join, Nat.le_min]; constructor <;> omega

-- A bridge can be closed against any other weak block.  If the Roman
-- endpoint labels are x,y, the singleton cost is at most that Roman cost.
def romanCost (p : Profile) (x y : Nat) : Nat :=
  if x = 2 then p.r2 else if x = 1 then p.r1 else if y = 2 then p.rx else p.r0

def closeCost (p q : Profile) : Nat :=
  min (p.c+q.c) (min (p.c+q.d1) (p.d1+q.c))

theorem bridgeWeak (p q : Profile) (hp : Weak p) (hq : Weak q) (x y : Nat)
  (hx : x ≤ 2) (hy : y ≤ 2) : closeCost p q ≤ romanCost p x y + romanCost q y x := by
  rcases hp with ⟨pc,pd,ps,pd0,pr1,pr2,pr0⟩
  rcases hq with ⟨qc,qd,qs,qd0,qr1,qr2,qr0⟩
  have pc2 := Nat.le_trans pc (mR_le_r2 p)
  have pc1 := Nat.le_trans pc (mR_le_r1 p)
  have pc0 := Nat.le_trans pc (mR_le_r0 p)
  have qc2 := Nat.le_trans qc (mR_le_r2 q)
  have qc1 := Nat.le_trans qc (mR_le_r1 q)
  have qc0 := Nat.le_trans qc (mR_le_r0 q)
  have hcc : closeCost p q ≤ p.c+q.c := Nat.min_le_left ..
  have hcd : closeCost p q ≤ p.c+q.d1 := Nat.le_trans (Nat.min_le_right ..) (Nat.min_le_left ..)
  have hdc : closeCost p q ≤ p.d1+q.c := Nat.le_trans (Nat.min_le_right ..) (Nat.min_le_right ..)
  have hcq : closeCost p q ≤ p.c + mD q := by
    unfold mD
    rw [Nat.min_def]
    split <;> omega
  have hpc : closeCost p q ≤ mD p + q.c := by
    unfold mD
    rw [Nat.min_def]
    split <;> omega
  have xx : x=0 ∨ x=1 ∨ x=2 := by omega
  have yy : y=0 ∨ y=1 ∨ y=2 := by omega
  rcases xx with rfl|rfl|rfl <;> rcases yy with rfl|rfl|rfl <;> simp [romanCost] <;> omega

-- Local normalized edge-subdivision charges used in the arbitrary-core lift.
theorem edgeTwoSaving (p : Profile) (h : Weak p) : 1 + mD p + 1 ≤ 2 + p.rx := by
  rcases h with ⟨_,h,_,_,_,_,_⟩
  omega

theorem edgeZeroWithoutTwo (p : Profile) (h : Weak p) : 1 + mD p ≤ p.r2 := by have := h.2.2.1; omega

theorem badEdgeEquality (p : Profile) (h : Weak p) (bad : mR p < 1 + mD p) :
  p.c = mR p ∧ mD p = mR p ∧ p.rx = mR p := by
  rcases h with ⟨hc,hd,hs,h0,h1,h2,h3⟩
  have hm := mD_le_c p
  have hx : p.rx ≤ mR p := by unfold mR; simp only [Nat.le_min]; omega
  omega

theorem doublePairSaving (p : Profile) (h : Weak p) : p.c + 1 ≤ 2 + p.rx := by
  have hr := mR_le_r1 p
  rcases h with ⟨hc,_,_,_,h1,_,_⟩
  omega

theorem pairHall (pairs neighbors : Nat) (h : 4*pairs ≤ 3*neighbors) : pairs ≤ neighbors := by omega

-- Finite graph certificate: Roman minima reduce to subsets of 2-vertices;
-- all uncovered nonport vertices must be assigned 1.  DS upper witnesses
-- are checked on the actual adjacency lists, not on a cost-only abstraction.
def digit (k i : Nat) : Nat := (k / (3^i)) % 3

def labelWeight (n k : Nat) : Nat :=
  (List.range n).foldl (fun w i => w + if digit k i=0 then 0 else 1) 0

def valid (adj : List (List Nat)) (p k e : Nat) : Bool :=
  (List.range adj.length).all (fun i =>
    let ns := ((adj[i]!).map (digit k)) ++ (if i=p then [e] else [])
    (digit k i != 0) || (ns.contains 1 && ns.contains 2))

def witness (adj : List (List Nat)) (p k l e w : Nat) : Bool :=
  k < 3^adj.length && digit k p == l && valid adj p k e && labelWeight adj.length k == w

def covered (adj : List (List Nat)) (mask i : Nat) : Bool :=
  mask.testBit i || (adj[i]!).any (fun j => mask.testBit j)

def rCost (adj : List (List Nat)) (p m : Nat) : Nat × Nat × Nat × Nat :=
  let vertices := List.range adj.length
  let w := 2 * (vertices.filter (fun i => m.testBit i)).length +
    (vertices.filter (fun i => !covered adj m i)).length
  let inf := 2*adj.length+1
  if m.testBit p then (w,inf,inf,inf)
  else if covered adj m p then (inf,w+1,w,w)
  else (inf,w,inf,w-1)

def rProfile (adj : List (List Nat)) (p : Nat) : Nat × Nat × Nat × Nat :=
  let inf := 2*adj.length+1
  (List.range (2^adj.length)).foldl (fun (a,b,c,d) m =>
    let (a',b',c',d') := rCost adj p m
    (min a a', min b b', min c c', min d d')) (inf,inf,inf,inf)

def g5 := [[2,3,4],[2,3,4],[0,1,4],[0,1],[0,1,2]]
def g7a := [[3,4],[2,3,4],[1,5,6],[0,1,6],[0,1,5],[2,4,6],[2,3,5]]
def g7b := [[1,5,6],[0,2,6],[1,3,4],[2,4],[2,3,5],[0,4,6],[0,1,5]]
def g7c := [[1,3,5],[0,2,5],[1,3,6],[0,2,6],[5,6],[0,1,4],[2,3,4]]
def g7d := [[1,5,6],[0,2,4],[1,3,5],[2,4,6],[1,3,5],[0,2,4],[0,3]]

def cert (adj : List (List Nat)) (p k0 k1 k2 : Nat) (P : Profile) : Bool :=
  witness adj p k0 1 0 P.c && witness adj p k1 0 0 P.d0 &&
  witness adj p k2 0 1 P.d1 &&
  decide (rProfile adj p = (P.r2,P.r1,P.r0,P.rx)) &&
  decide (Weak P)

theorem g5_cert : cert g5 3 198 7 7 ⟨3,2,2,4,3,3,2⟩ = true := by decide

theorem g7a_cert : cert g7a 0 1630 1890 225 ⟨4,4,3,4,5,4,4⟩ = true := by decide

theorem g7b_cert : cert g7b 3 1260 1872 651 ⟨4,4,3,4,5,4,4⟩ = true := by decide

theorem g7c_cert : cert g7c 4 396 1251 1251 ⟨4,4,4,5,5,4,4⟩ = true := by decide

theorem g7d_cert : cert g7d 6 1386 460 543 ⟨4,4,3,5,5,4,4⟩ = true := by decide

#print axioms joinWeak
#print axioms bridgeWeak
#print axioms edgeTwoSaving
#print axioms edgeZeroWithoutTwo
#print axioms badEdgeEquality
#print axioms doublePairSaving
#print axioms pairHall
#print axioms g5_cert
#print axioms g7a_cert
#print axioms g7b_cert
#print axioms g7c_cert
#print axioms g7d_cert
end RootedRainbow54
