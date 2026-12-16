import Lean

/-! Third exceptional residue (D=4): exact arithmetic certificates.
The source-to-moment bridge and unbounded small-s positivity are mathematical
in the accompanying manuscript. All declarations below are kernel checked. -/
namespace DesaiThird9
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def eq3 (s n m h : Int) : Int :=
  let d := (s+3)*(2*s+3)*(2*s+5)
  45*(s-1)*n*(n-1)*(n-2)*(n-3) -
  60*(s+1)*(2*s+3)*(n-2)*(n-3)*m +
  20*d*m*(m-1) - 24*d*h

def famS (j : Int) := 96*j*j + 206*j + 109
def famN (j : Int) := 576*j*j + 1284*j + 717
def famM (j : Int) := 2592*j*j + 5898*j + 3378
def famH (j : Int) := 102720*j*j + 233780*j + 133430

theorem infinite_family_polynomial (j : Int) :
  eq3 (famS j) (famN j) (famM j) (famH j) = 0 := by
  unfold eq3 famS famN famM famH
  grind

-- Each (excess, multiplicity) represents that many parts 1+excess.
def profileA : List (Nat × Nat) := [(2,1),(3,67),(5,1),(6,1),(9,1),(11,2),(14,14),(15,9)]
def profileB : List (Nat × Nat) := [(2,1),(3,128),(4,17),(5,1),(8,1),(9,1),(10,1),(14,42),(15,14)]
def profileC : List (Nat × Nat) := [(1,2),(3,60),(4,9),(6,2),(9,1),(11,9),(12,1),(13,4),(15,21)]

def mVal (x : Nat) := x*(x-1)/2
def hVal (x : Nat) := 5*(x*(x-1)*(x-2)/6) + 2*(x*(x-1)*(x-2)*(x-3)/24)
def stats (xs : List (Nat × Nat)) : Nat × Nat × Nat × Nat :=
  ((xs.map Prod.snd).sum, (xs.map fun (x,c) => x*c).sum,
    (xs.map fun (x,c) => mVal x*c).sum, (xs.map fun (x,c) => hVal x*c).sum)

theorem profileA_stats : stats profileA = (96,576,2592,102720) := by decide
theorem profileB_stats : stats profileB = (206,1284,5898,233780) := by decide
theorem profileC_stats : stats profileC = (109,717,3378,133430) := by decide

def combine (j : Nat) : List (Nat × Nat) :=
  (profileA.map fun (x,c) => (x,c*j*j)) ++
  (profileB.map fun (x,c) => (x,c*j)) ++ profileC

def weighted (f : Nat → Nat) (xs : List (Nat × Nat)) : Nat :=
  (xs.map fun (x,c) => f x*c).sum

def scale (j : Nat) (xs : List (Nat × Nat)) := xs.map fun (x,c) => (x,c*j)

theorem weighted_scale (f : Nat → Nat) (j : Nat) (xs : List (Nat × Nat)) :
    weighted f (scale j xs) = weighted f xs * j := by
  induction xs with
  | nil => simp [weighted, scale]
  | cons p ps ih =>
    rcases p with ⟨x,c⟩
    simp [weighted, scale] at ih ⊢
    rw [ih, Nat.add_mul, Nat.mul_assoc]

theorem weighted_append (f : Nat → Nat) (xs ys : List (Nat × Nat)) :
    weighted f (xs ++ ys) = weighted f xs + weighted f ys := by
  simp [weighted, List.map_append, List.sum_append]

theorem combine_scale (j : Nat) : combine j = scale (j*j) profileA ++ scale j profileB ++ profileC := by
  unfold combine scale
  simp [Nat.mul_assoc]

theorem stat_scalars (j : Nat) (f : Nat → Nat) :
    weighted f (combine j) = weighted f profileA * (j*j) + weighted f profileB * j + weighted f profileC := by
  rw [combine_scale, weighted_append, weighted_append, weighted_scale, weighted_scale]

theorem weighted_counts (j : Nat) : weighted (fun _ => 1) (combine j) = 96*j*j+206*j+109 := by
  rw [stat_scalars]
  have a : weighted (fun _ => 1) profileA = 96 := by decide
  have b : weighted (fun _ => 1) profileB = 206 := by decide
  have c : weighted (fun _ => 1) profileC = 109 := by decide
  rw [a,b,c, ← Nat.mul_assoc]

theorem weighted_N (j : Nat) : weighted id (combine j) = 576*j*j+1284*j+717 := by
  rw [stat_scalars]
  have a : weighted id profileA = 576 := by decide
  have b : weighted id profileB = 1284 := by decide
  have c : weighted id profileC = 717 := by decide
  rw [a,b,c, ← Nat.mul_assoc]

theorem weighted_M (j : Nat) : weighted mVal (combine j) = 2592*j*j+5898*j+3378 := by
  rw [stat_scalars]
  have a : weighted mVal profileA = 2592 := by decide
  have b : weighted mVal profileB = 5898 := by decide
  have c : weighted mVal profileC = 3378 := by decide
  rw [a,b,c, ← Nat.mul_assoc]

theorem weighted_H (j : Nat) : weighted hVal (combine j) = 102720*j*j+233780*j+133430 := by
  rw [stat_scalars]
  have a : weighted hVal profileA = 102720 := by decide
  have b : weighted hVal profileB = 233780 := by decide
  have c : weighted hVal profileC = 133430 := by decide
  rw [a,b,c, ← Nat.mul_assoc]

-- Exact scalar congruence, all orders, not a finite numerical check.
theorem lattice_eq (s n m h : Int) :
    eq3 s n m h = 45*(s-1)*n*(n-1)*(n-2)*(n-3) -
      60*(s+1)*(2*s+3)*(n-2)*(n-3)*m +
      4*(s+3)*(2*s+3)*(2*s+5)*(5*m*(m-1)-6*h) := by
  unfold eq3
  grind

#print axioms infinite_family_polynomial
#print axioms profileA_stats
#print axioms profileB_stats
#print axioms profileC_stats
#print axioms weighted_counts
#print axioms weighted_N
#print axioms weighted_M
#print axioms weighted_H
#print axioms lattice_eq
end DesaiThird9
