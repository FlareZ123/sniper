import Std
namespace Overlap47
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A finite collection of indexed transports may overlap in source coordinates.
-- At one fixed target each index contributes at most D if that index is lucky,
-- and contributes zero otherwise. The proof does not assume disjoint windows.
def incoming : List (Bool × Nat) → Nat
  | [] => 0
  | (_,w)::xs => w + incoming xs

def lucky : List (Bool × Nat) → Nat
  | [] => 0
  | (a,_)::xs => (if a then 1 else 0) + lucky xs

def capped (D : Nat) : List (Bool × Nat) → Prop
  | [] => True
  | (a,w)::xs => w ≤ (if a then D else 0) ∧ capped D xs

theorem overlapCapacity (D : Nat) (xs : List (Bool × Nat)) (h : capped D xs) :
    incoming xs ≤ D * lucky xs := by
  induction xs with
  | nil => simp [incoming,lucky]
  | cons p xs ih =>
    rcases p with ⟨a,w⟩
    cases a <;> simp [capped] at h <;> simp [incoming,lucky,Nat.mul_add]
    · have hh := ih h.2
      omega
    · have hh := ih h.2
      omega

-- Atomic blocks have physical length two, with one forbidden internal gap.
-- Original zero markers have length one. With the final marker fixed, every
-- block or marker contributes exactly one allowed preceding gap.
def physical : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 2 else 1) + physical bs

def forbidden : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + forbidden bs

theorem atomicGaps (bs : List Bool) : physical bs = bs.length + forbidden bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih => cases b <;> simp [physical,forbidden,ih] <;> omega

-- Discretization: if the first C=1 ratio is below its midcell comparison,
-- it is at least 1/4. The analogous right-endpoint condition is also exact.
theorem firstQuarter (Q g : Nat) (h : Q ≤ 4*g+2) : Q+2 ≤ 4*(g+1) := by omega
theorem secondQuarter (Q g : Nat) (h : Q ≤ 4*g+4) : Q+4 ≤ 4*(g+2) := by omega

-- Directed rational scalar margins; analytic probability and potential bounds
-- are established in the manuscript, not assumed to be kernel checked here.
def fac (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1
def elo (x : Rat) : Rat := ((List.range 33).map (fun i => x^i / (fac i : Rat))).sum
def ehi (x : Rat) : Rat := elo x + x^33 / (fac 33 : Rat) / (1-x/34)
theorem logBounds : ehi (130/1000)*2*(439/1000) < 1 ∧ elo (3102/1000) > 200/9 ∧ ehi (162/1000)*2*(425/1000) < 1 ∧ elo (369/100) > 40 ∧ elo (694/1000) > 2 := by decide +kernel

def gate (lam beta s0 alpha L : Rat) (J : Nat) (d N log2N : Nat) : Prop :=
  let delta := beta-(J*lam+s0-alpha)/L
  let C := alpha*(2+d)+5+6*lam+4-s0
  let H := 5/2+lam
  delta > 0 ∧ C ≥ H ∧ delta*N > C+H*log2N*(694/1000)

-- log2N is ceil(log_2 N), explicitly checked below.
theorem gates0 : gate (29/20) (130/1000) (3102/1000) (223/50) 12 2 0 65536 16 ∧ gate (29/20) (130/1000) (3102/1000) (223/50) 12 2 415 2000000 21 := by unfold gate; decide +kernel
theorem gates1 : gate (29/20) (130/1000) (3102/1000) (177/40) (25/2) 2 0 16384 14 ∧ gate (29/20) (130/1000) (3102/1000) (177/40) (25/2) 2 38 100000 17 := by unfold gate; decide +kernel
theorem gates2 : gate (29/20) (130/1000) (3102/1000) (441/100) 13 2 0 8192 13 ∧ gate (29/20) (130/1000) (3102/1000) (441/100) 13 2 14 32768 15 := by unfold gate; decide +kernel
theorem gates3 : gate (7/5) (162/1000) (369/100) (251/50) 18 3 0 32768 15 ∧ gate (7/5) (162/1000) (369/100) (251/50) 18 3 276 1000000 20 := by unfold gate; decide +kernel
theorem gates4 : gate (7/5) (162/1000) (369/100) (123/25) 19 3 0 16384 14 ∧ gate (7/5) (162/1000) (369/100) (123/25) 19 3 9 32768 15 := by unfold gate; decide +kernel
theorem gates5 : gate (7/5) (162/1000) (369/100) (197/40) 20 3 0 4096 12 ∧ gate (7/5) (162/1000) (369/100) (197/40) 20 3 3 16384 14 := by unfold gate; decide +kernel

theorem log2Bounds : ([(65536,16),(2000000,21),(16384,14),(100000,17),(8192,13),(32768,15),(1000000,20),(4096,12)] : List (Nat × Nat)).all (fun (n,l) => decide (n≤2^l ∧ 2^(l-1)<n)) = true := by decide +kernel
#print axioms overlapCapacity
#print axioms atomicGaps
#print axioms firstQuarter
#print axioms secondQuarter
#print axioms logBounds
#print axioms gates0
#print axioms gates1
#print axioms gates2
#print axioms gates3
#print axioms gates4
#print axioms gates5
#print axioms log2Bounds
end Overlap47
