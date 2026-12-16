import Std

namespace DominationCentered60

-- The three local exponents for P3 with its omitted endpoint v=0, and
-- for two disjoint edges with their omitted endpoint v=0.  Explicit
-- closed-neighborhood union; bits are vertices, including closed self bits.
def closeMask (neighbors : List Nat) (t : Nat) : Nat :=
  ((neighbors.zipIdx).filter (fun (_, i) => t.testBit i)).foldl
    (fun s (m, _) => s ||| m) 0

def popBelow (n m : Nat) : Nat :=
  ((List.range n).filter (fun i => m.testBit i)).length

def localExponents (n : Nat) (neighbors : List Nat) : List Nat :=
  (((List.range (2^n)).filter (fun t => !(t.testBit 0))).map
    (fun t => n - popBelow n (closeMask neighbors t)))

theorem p3_leaf_exponents : localExponents 3 [3,7,6] = [3,0,1,0] := by decide

theorem matching2_exponents : localExponents 4 [3,3,12,12] = [4,2,2,0,2,0,2,0] := by decide

-- All exponents and coefficients are exact.  These rational polynomial
-- identities certify the local triangle-bound comparison, not the
-- complex-valued domination polynomial or the global theorem.
theorem p3_gap (s : Rat) :
    (s - 1) * (s + 1)^2 - (s^3 + s + 2) = (s - 3) * (s + 1) := by grind

theorem matching_gap (s : Rat) :
    (s - 1) * (s + 1)^3 - (s^2 + 1)*(s^2 + 3) =
    2*(s-3)^3 + 14*(s-3)^2 + 28*(s-3) + 8 := by grind

theorem p3_small3 (s : Rat) :
    (s-1)*(s+1)^2 - (s^3+s+2) + 4 = (s-1)^2 := by grind

theorem p3_small4 (t : Rat) :
    8 * (((5+t)/2-3)*(((5+t)/2)+1)^2 + 8) = t^3 + 13*t^2 + 35*t + 15 := by grind

theorem matching_small4 (t : Rat) :
    4 * (2*((5+t)/2)^3 - 4*((5+t)/2)^2 - 2*((5+t)/2) - 4 + 8)
    = t^3 + 11*t^2 + 31*t + 21 := by grind

-- Threshold values ensuring rho_4>3, rho_5>7/2, rho_6>4.
theorem small_thresholds : 2^3 < (3:Nat)^2 ∧
    5^4 < 2*(7:Nat)^3 ∧ 3^5 < (4:Nat)^4 := by decide

#print axioms p3_leaf_exponents
#print axioms matching2_exponents
#print axioms p3_gap
#print axioms matching_gap
#print axioms p3_small3
#print axioms p3_small4
#print axioms matching_small4
#print axioms small_thresholds

-- Five-edge star-forest paired-exponent bounds, with the omitted leaf
-- in a largest component.  Strict gap s-1 permits one additive error.
def starZ (r : Nat) (s : Rat) : Rat := s^(r+1) + (s+1)^r - s^r + 2^r
def starZm (r : Nat) (s : Rat) : Rat := s^(r+1) + s*(s+1)^(r-1) - s^r + 2^(r-1)

theorem forest_5_identity (t : Rat) :
    ((t+5)-1)^2*((t+5)+1)^4 - starZm 5 (t+5) - ((t+5)-1) =
    2*t^5 + 45*t^4 + 390*t^3 + 1595*t^2 + 2950*t + 1736 := by
  simp [starZm]
  grind

theorem forest_5_strict (t : Rat) (h : 0 ≤ t) :
    0 < ((t+5)-1)^2*((t+5)+1)^4 - starZm 5 (t+5) - ((t+5)-1) := by
  rw [forest_5_identity]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg h
  grind
#print axioms forest_5_strict

theorem forest_4_1_identity (t : Rat) :
    ((t+5)-1)^2*((t+5)+1)^5 - starZm 4 (t+5)*starZ 1 (t+5) - ((t+5)-1) =
    3*t^6 + 85*t^5 + 992*t^4 + 6075*t^3 + 20434*t^2 + 35339*t + 23948 := by
  simp [starZ, starZm]
  grind

theorem forest_4_1_strict (t : Rat) (h : 0 ≤ t) :
    0 < ((t+5)-1)^2*((t+5)+1)^5 - starZm 4 (t+5)*starZ 1 (t+5) - ((t+5)-1) := by
  rw [forest_4_1_identity]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg h
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg h
  grind
#print axioms forest_4_1_strict

theorem forest_3_2_identity (t : Rat) :
    ((t+5)-1)^2*((t+5)+1)^5 - starZm 3 (t+5)*starZ 2 (t+5) - ((t+5)-1) =
    3*t^6 + 87*t^5 + 1039*t^4 + 6517*t^3 + 22519*t^2 + 40279*t + 28652 := by
  simp [starZ, starZm]
  grind

theorem forest_3_2_strict (t : Rat) (h : 0 ≤ t) :
    0 < ((t+5)-1)^2*((t+5)+1)^5 - starZm 3 (t+5)*starZ 2 (t+5) - ((t+5)-1) := by
  rw [forest_3_2_identity]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg h
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg h
  grind
#print axioms forest_3_2_strict

theorem forest_3_1_1_identity (t : Rat) :
    ((t+5)-1)^2*((t+5)+1)^6 - starZm 3 (t+5)*starZ 1 (t+5)*starZ 1 (t+5) - ((t+5)-1) =
    4*t^7 + 136*t^6 + 1975*t^5 + 15840*t^4 + 75540*t^3 + 213312*t^2 + 328239*t + 210236 := by
  simp [starZ, starZm]
  grind

theorem forest_3_1_1_strict (t : Rat) (h : 0 ≤ t) :
    0 < ((t+5)-1)^2*((t+5)+1)^6 - starZm 3 (t+5)*starZ 1 (t+5)*starZ 1 (t+5) - ((t+5)-1) := by
  rw [forest_3_1_1_identity]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg h
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg h
  have h7 : 0 ≤ t^7 := Rat.pow_nonneg h
  grind
#print axioms forest_3_1_1_strict

theorem forest_2_2_1_identity (t : Rat) :
    ((t+5)-1)^2*((t+5)+1)^6 - starZm 2 (t+5)*starZ 2 (t+5)*starZ 1 (t+5) - ((t+5)-1) =
    4*t^7 + 138*t^6 + 2029*t^5 + 16454*t^4 + 79296*t^3 + 226328*t^2 + 352431*t + 229052 := by
  simp [starZ, starZm]
  grind

theorem forest_2_2_1_strict (t : Rat) (h : 0 ≤ t) :
    0 < ((t+5)-1)^2*((t+5)+1)^6 - starZm 2 (t+5)*starZ 2 (t+5)*starZ 1 (t+5) - ((t+5)-1) := by
  rw [forest_2_2_1_identity]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg h
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg h
  have h7 : 0 ≤ t^7 := Rat.pow_nonneg h
  grind
#print axioms forest_2_2_1_strict

theorem forest_2_1_1_1_identity (t : Rat) :
    ((t+5)-1)^2*((t+5)+1)^7 - starZm 2 (t+5)*starZ 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5) - ((t+5)-1) =
    5*t^8 + 198*t^7 + 3428*t^6 + 33840*t^5 + 207968*t^4 + 813056*t^3 + 1969344*t^2 + 2691967*t + 1581308 := by
  simp [starZ, starZm]
  grind

theorem forest_2_1_1_1_strict (t : Rat) (h : 0 ≤ t) :
    0 < ((t+5)-1)^2*((t+5)+1)^7 - starZm 2 (t+5)*starZ 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5) - ((t+5)-1) := by
  rw [forest_2_1_1_1_identity]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg h
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg h
  have h7 : 0 ≤ t^7 := Rat.pow_nonneg h
  have h8 : 0 ≤ t^8 := Rat.pow_nonneg h
  grind
#print axioms forest_2_1_1_1_strict

theorem forest_1_1_1_1_1_identity (t : Rat) :
    ((t+5)-1)^2*((t+5)+1)^8 - starZm 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5) - ((t+5)-1) =
    6*t^9 + 270*t^8 + 5408*t^7 + 63200*t^6 + 474272*t^5 + 2366624*t^4 + 7839488*t^3 + 16588544*t^2 + 20292095*t + 10892796 := by
  simp [starZ, starZm]
  grind

theorem forest_1_1_1_1_1_strict (t : Rat) (h : 0 ≤ t) :
    0 < ((t+5)-1)^2*((t+5)+1)^8 - starZm 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5)*starZ 1 (t+5) - ((t+5)-1) := by
  rw [forest_1_1_1_1_1_identity]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg h
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg h
  have h7 : 0 ≤ t^7 := Rat.pow_nonneg h
  have h8 : 0 ≤ t^8 := Rat.pow_nonneg h
  have h9 : 0 ≤ t^9 := Rat.pow_nonneg h
  grind
#print axioms forest_1_1_1_1_1_strict

-- Degree-capped external-boundary polynomial, expressed at p=1/8-t.
theorem degree_gap_expansion (t : Rat) :
    let p : Rat := 1/8-t
    1-10*p+18*p^2-12*p^3+2*p^4 =
      2*t^4+11*t^3+(219/16)*t^2+(387/64)*t+17/2048 := by
  dsimp
  grind

theorem degree_gap_lower (t : Rat) (h : 0 ≤ t) :
    let p : Rat := 1/8-t
    17/2048 ≤ 1-10*p+18*p^2-12*p^3+2*p^4 := by
  dsimp
  rw [degree_gap_expansion]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg h
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg h
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg h
  grind

theorem degree_tail : (1/8:Rat)^5*(1+7*(1/8:Rat)^2) < 17/2048 := by grind

theorem isolated_p3_gap (t : Rat) :
    let s := t+5
    (s^2-1)*(s+1)-(s^3+2*s+5) = t^2+7*t+4 := by
  dsimp
  grind

theorem isolated_matching_gap (t : Rat) :
    let s := t+5
    (s^2-1)*(s+1)^2-(s^2+3)^2 = 2*t^3+24*t^2+88*t+80 := by
  dsimp
  grind

-- Exact weighted Widom--Rowlinson partition-function comparisons for
-- medium orders. q^n Z(p/q) is integer, including all leaf weights.
def colorWeight (p q : Nat) (i : Nat) : Nat := if i=2 then p-q else q
def leafWeight (p q : Nat) (i : Nat) : Nat := if i=0 then p+q else if i=1 then 2*q else p
def allowed (i j : Nat) : Bool := !((i==1 && j==2) || (i==2 && j==1))
def branchWeight (p q i l : Nat) : Nat := colorWeight p q i * leafWeight p q i ^ l
def twoZ (p q a b : Nat) : Nat :=
  ((List.range 3).map fun i => ((List.range 3).map fun j =>
    if allowed i j then branchWeight p q i a * branchWeight p q j b else 0).sum).sum
def threeZ (p q a b c : Nat) : Nat :=
  ((List.range 3).map fun i => ((List.range 3).map fun j => ((List.range 3).map fun k =>
    if allowed i j && allowed j k then branchWeight p q i a * branchWeight p q j b * branchWeight p q k c else 0).sum).sum).sum

def mediumCheck (n p : Nat) : Bool :=
  decide (p^(n-3) < 100*(p+100)^(n-4)) &&
  decide (twoZ p 100 2 (n-4) < 2*p^n) &&
  decide (threeZ p 100 (n-4) 0 1 < 2*p^n) &&
  decide (threeZ p 100 1 (n-5) 1 < 2*p^n)

theorem medium_all :
    ([(13,506),(14,542),(15,578),(16,613),(17,647),(18,680)] : List (Nat × Nat)).all
      (fun (n,p) => mediumCheck n p) = true := by decide

#print axioms degree_gap_expansion
#print axioms degree_gap_lower
#print axioms degree_tail
#print axioms isolated_p3_gap
#print axioms isolated_matching_gap
#print axioms medium_all
end DominationCentered60
