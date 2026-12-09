import Std

set_option warningAsError true

namespace ScheduleObstruction91

/-- `hist` stores (parked site, lifetime, arrival index) in chronological order.
    A lifetime `l` retains the car at attempts with index difference 1..l. -/
def succeeds (n : Nat) (ls prefs : List Nat) : Bool :=
  let rec go (i : Nat) (hist : List (Nat × Nat × Nat)) (ls prefs : List Nat) : Bool :=
    match ls, prefs with
    | [], [] => true
    | l :: lt, a :: rest =>
      let occ := hist.filter fun e => i - e.2.2 ≤ e.2.1
      match (List.range n).find? (fun p => a ≤ p + 1 && !(occ.any fun e => e.1 == p + 1)) with
      | none => false
      | some p => go (i+1) (hist ++ [(p+1,l,i)]) lt rest
    | _, _ => false
  go 0 [] ls prefs

def words (n : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (List.range n).flatMap fun a => (words n m).map fun w => (a+1) :: w

def count (n : Nat) (ls : List Nat) : Nat :=
  ((words n ls.length).filter (succeeds n ls)).length

def A : List Nat := [2,0,0,1,2,0,0]
def B : List Nat := [3,0,0,1,2,0,0]

theorem literal_counter : count 2 A = 30 ∧ count 2 B = 34 := by decide

def A5 : List Nat := [0,1,2,0,0]
def B5 : List Nat := [1,1,2,0,0]
def weightedCount (n : Nat) (ls : List Nat) (w : Nat → Nat) : Nat :=
  (((words n ls.length).filter (succeeds n ls)).map fun a => (a.map w).prod).sum

theorem literal_weighted_counter :
    weightedCount 2 A5 (fun p => if p == 1 then 2 else 1) = 126 ∧
    weightedCount 2 B5 (fun p => if p == 1 then 2 else 1) = 132 := by decide

/-- General two-hole weighted decomposition: the two independent roots in A
    become one connected component in B. -/
def oldCount (x y : Int) : Int :=
  let z := x+y
  let h1 := x*z^2
  let h2 := y*x^2
  let g1 := z*x^2
  let g2 := x*z^2
  (h1+h2)*(x*g1+y*g2)

def newCount (x y : Int) : Int :=
  let z := x+y
  let h1 := x*z^2
  let h2 := y*x^2
  let g1 := z*x^2
  let g2 := x*z^2
  h1*z*g2+h2*x*g1

theorem difference (x y : Int) : newCount x y = oldCount x y + x^4*y*(x+y)^2 := by
  simp only [newCount, oldCount]
  grind

#print axioms literal_counter
#print axioms literal_weighted_counter
#print axioms difference

end ScheduleObstruction91

namespace ScheduleObstruction91

def A3 : List Nat := [3,1,1,3,1,3,1,1,1]
def B3 : List Nat := [4,1,1,3,1,3,1,1,1]

/-- Branch on all valid preferences and reject immediately when there is no hole.
    Equivalent to counting the successful leaves of the literal simulation above;
    pruning avoids constructing the large list of all words. -/
def directCount (n : Nat) (ls : List Nat) : Nat :=
  let rec go (i : Nat) (hist : List (Nat × Nat × Nat)) (ls : List Nat) : Nat :=
    match ls with
    | [] => 1
    | l :: lt =>
      let occ := hist.filter fun e => i - e.2.2 ≤ e.2.1
      ((List.range n).map fun a =>
        match (List.range n).find? (fun p => a ≤ p && !(occ.any fun e => e.1 == p+1)) with
        | none => 0
        | some p => go (i+1) (hist ++ [(p+1,l,i)]) lt).sum
  go 0 [] ls

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem literal_positive_counter : directCount 3 A3 = 1014 ∧ directCount 3 B3 = 1050 := by decide

/-- The factor after summing the three pairs of permutations of parking sites. -/
def pairFactor (x y z : Int) : Int :=
  y*(x*z-y*(y+z)) + (y+z)*(x*(x+y)-z*y) + z*x*(y-z)

def gain (x y z : Int) : Int := x^2*(x+y)^2*(x+y+z)^2*pairFactor x y z

def symGain (x y z : Int) : Int :=
  gain x y z + gain x z y + gain y x z + gain y z x + gain z x y + gain z y x

/-- Three monomial-symmetric sums used in the elementary positivity argument. -/
def m61 (x y z : Int) : Int := x^6*(y+z)+y^6*(x+z)+z^6*(x+y)
def m52 (x y z : Int) : Int := x^5*(y^2+z^2)+y^5*(x^2+z^2)+z^5*(x^2+y^2)
def m43 (x y z : Int) : Int := x^4*(y^3+z^3)+y^4*(x^3+z^3)+z^4*(x^3+y^3)

theorem sym_gain_identity (x y z : Int) :
  symGain x y z = (x+y+z)^2 *
    (2*m61 x y z + m52 x y z + m43 x y z +
      x*y*z*(5*((x^2-y^2)^2+(x^2-z^2)^2+(y^2-z^2)^2) +
               4*((x*y-x*z)^2+(x*y-y*z)^2+(x*z-y*z)^2))) := by
  simp only [symGain, gain, pairFactor, m61, m52, m43]
  grind

#print axioms literal_positive_counter
#print axioms sym_gain_identity

end ScheduleObstruction91

namespace ScheduleObstruction91

def total (n : Nat) (u : Nat → Int) : Int := ((List.range n).map u).sum

def transfer (n : Nat) (u : Nat → Int) (i : Nat) : Int :=
  total n u - u i + if i+1<n then u (i+1) else 0

def maskedStep (n : Nat) (u : Nat → Int) (i : Nat) : Int :=
  if i+1<n then transfer n u i else 0

def wave (n : Nat) : Nat → Nat → Int
  | 0 => fun i => if i+1<n then 1 else 0
  | k+1 => maskedStep n (wave n k)

/-- A depression at the final coordinate propagates one coordinate to the left
    per step, with its first nonzero difference exactly one. -/
theorem wave_front (n k : Nat) (hn : 2 ≤ n) (hk : k ≤ n-2) :
  (∀ i, i < n-2-k → wave n k i = wave n k (i+1)) ∧
  wave n k (n-2-k) - wave n k (n-1-k) = 1 := by
  induction k with
  | zero =>
    constructor
    · intro i hi
      have h1 : i+1<n := by omega
      have h2 : i+1+1<n := by omega
      simp [wave,h1,h2]
    · have h1 : n-2+1<n := by omega
      have h2 : ¬ n-1+1<n := by omega
      simp [wave,h1,h2]
  | succ k ih =>
    have hprev : k ≤ n-2 := by omega
    obtain ⟨hflat,hfront⟩ := ih hprev
    have stepDiff (i : Nat) (hi : i+2<n) :
        wave n (k+1) i - wave n (k+1) (i+1) =
        -(wave n k i) + 2*wave n k (i+1) - wave n k (i+2) := by
      have h1 : i+1<n := by omega
      have h2 : i+1+1<n := by omega
      simp only [wave,maskedStep,transfer,h1,h2,ite_true,Nat.add_assoc,Nat.reduceAdd]
      omega
    constructor
    · intro i hi
      have h1 := hflat i (by omega)
      have h2 := hflat (i+1) (by omega)
      have h3 := stepDiff i (by omega)
      have h4 : wave n k (i+1) = wave n k (i+2) := by simpa [Nat.add_assoc] using h2
      omega
    · let j := n-2-(k+1)
      have hj : j+2<n := by dsimp [j]; omega
      have h1 : j < n-2-k := by dsimp [j]; omega
      have h2 : j+1 = n-2-k := by dsimp [j]; omega
      have h3 : j+2 = n-1-k := by dsimp [j]; omega
      have h4 : j+1 = n-1-(k+1) := by dsimp [j]; omega
      have eq := stepDiff j hj
      have hh := hflat j h1
      have hf : wave n k (j+1) - wave n k (j+2) = 1 := by rw [h2,h3]; exact hfront
      have h5 : wave n (k+1) j - wave n (k+1) (j+1) = 1 := by omega
      simpa only [j,h4] using h5

#print axioms wave_front

end ScheduleObstruction91
