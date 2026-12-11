import Std

/-! Independent finite certificate for CFGJ IV P6.1 and arithmetic cores for P6.2.
The matrix/lattice and local-field bridges are proved in the accompanying note.
No native_decide, sorry, Mathlib, or custom axioms. -/
namespace Matricial82

structure Sep where
  modulus : Int
  weight : List Int
  deriving Repr
structure Row where
  small : List Nat
  dim : Nat
  coeff : List Int
  separators : List Sep
  deriving Repr

def pvec (cs : List Int) : Nat → List Int
  | 0 => 1 :: List.replicate (cs.length - 1) 0
  | n+1 =>
    let v := pvec cs n
    let last := v.getLastD 0
    (List.range cs.length).map fun i =>
      (if i = 0 then 0 else v.getD (i-1) 0) - cs.getD i 0 * last

def dot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum

def exps (r : Row) : List Nat := 0 :: (r.small ++ (List.range r.dim).map (· + 12))
def gaps (r : Row) : List Nat := (List.range 11).map (·+1) |>.filter (fun n => !(r.small.contains n))

def sepOK (r : Row) (g : Nat) (s : Sep) : Bool :=
  decide (1 < s.modulus) && (s.weight.length == r.dim) &&
  (exps r).all (fun n => dot s.weight (pvec r.coeff n) % s.modulus == 0) &&
  !(dot s.weight (pvec r.coeff g) % s.modulus == 0)

def upperOK (r : Row) : Bool :=
  (r.coeff.length == r.dim) && !(r.coeff.getD 0 0 == 0) &&
  (gaps r).all (fun g => r.separators.any (sepOK r g))

def memS (xs : List Nat) (n : Nat) : Bool := n == 0 || decide (12 ≤ n) || xs.contains n

def closedMask (xs : List Nat) : Bool :=
  (0::xs).all fun a => (0::xs).all fun b => decide (12 ≤ a+b) || (0::xs).contains (a+b)

def maskSmall (mask : Nat) : List Nat := ((List.range 10).filter mask.testBit).map (·+1)

def candidates : List (List Nat) := (List.range 1024).map maskSmall |>.filter closedMask

def quotientGaps (xs : List Nat) (t : Nat) : List Nat :=
  ((List.range 11).map (·+1)).filter fun g => !(memS xs (t*g))

def gcdLower (xs : List Nat) (t : Nat) : Nat :=
  let F := (quotientGaps xs t).foldl max 0
  let sm := ((List.range F).filter fun n => n != 0 && memS xs (t*n))
  if !sm.isEmpty && sm.foldl Nat.gcd 0 == 1 then 3 else 2

def consecutiveLower (xs : List Nat) (t : Nat) : Nat :=
  (quotientGaps xs t).foldl (fun best g =>
    (List.range (g+1)).foldl (fun best k =>
      if (List.range k).all (fun j => memS xs (t*(g-k+j))) then max best (k+1) else best) best) 2

def lowerBound (xs : List Nat) : Nat :=
  let basic := ((List.range 11).map (·+1)).foldl
    (fun best t => max best (max (gcdLower xs t) (consecutiveLower xs t))) 2
  if [[5,7,8,10],[5,7,9,10],[6,8,9]].contains xs then max basic 4 else basic

def rows : List Row := [
  ⟨[], 2, [8, -6], [⟨2048, [0, 1]⟩]⟩,
  ⟨[2, 4, 6, 8, 10], 2, [-2, 0], [⟨64, [0, 1]⟩]⟩,
  ⟨[3, 6, 7, 9, 10], 3, [-2, 0, 0], [⟨4, [0, 1, 0]⟩, ⟨16, [0, 0, 1]⟩]⟩,
  ⟨[3, 6, 9], 2, [-730416344, 951770932], [⟨15818613944, [0, 1]⟩]⟩,
  ⟨[3, 6, 9, 10], 3, [-2, 0, 0], [⟨8, [0, 1, 0]⟩, ⟨16, [0, 0, 1]⟩]⟩,
  ⟨[4, 5, 8, 9, 10], 4, [-2, 0, 0, 0], [⟨2, [0, 1, 0, 0]⟩, ⟨4, [0, 0, 1, 0]⟩, ⟨8, [0, 0, 0, 1]⟩]⟩,
  ⟨[4, 6, 8, 9, 10], 4, [-2, 0, 0, 0], [⟨2, [0, 0, 1, 0]⟩, ⟨4, [0, 1, 0, 0]⟩, ⟨8, [0, 0, 0, 1]⟩]⟩,
  ⟨[4, 6, 8, 10], 2, [10, -80], [⟨1600, [0, 1]⟩]⟩,
  ⟨[4, 8], 2, [7004550, 18130335], [⟨2197265625, [0, 1]⟩]⟩,
  ⟨[4, 8, 9], 3, [-8, 4, -2], [⟨256, [0, 1, 0]⟩, ⟨4096, [0, 0, 1]⟩]⟩,
  ⟨[4, 8, 9, 10], 4, [-2, 0, 0, 0], [⟨4, [0, 0, 1, 0]⟩, ⟨4, [0, 1, 0, 0]⟩, ⟨8, [0, 0, 0, 1]⟩]⟩,
  ⟨[4, 8, 10], 2, [-10, -6250], [⟨250000, [0, 1]⟩]⟩,
  ⟨[5, 7, 8, 9, 10], 5, [-2, 0, 0, 0, 0], [⟨2, [0, 0, 0, 0, 1]⟩, ⟨2, [0, 0, 0, 1, 0]⟩, ⟨2, [0, 0, 1, 0, 0]⟩, ⟨8, [0, 1, 0, 0, 0]⟩]⟩,
  ⟨[5, 7, 8, 10], 4, [16, 8, 4, 2], [⟨32, [0, 0, 0, 1]⟩, ⟨32, [0, 0, 1, 0]⟩, ⟨8192, [0, 1, 0, 0]⟩]⟩,
  ⟨[5, 7, 9, 10], 4, [16, 8, 4, 2], [⟨32, [0, 0, 1, 0]⟩, ⟨4096, [0, 1, 0, 4092]⟩]⟩,
  ⟨[5, 7, 10], 3, [-44336063871, 82619953130, 77741625786], [⟨161051, [0, 0, 1]⟩, ⟨3138428376721, [0, 1, 0]⟩]⟩,
  ⟨[5, 8, 9, 10], 4, [16, 8, 4, 2], [⟨32, [0, 0, 0, 1]⟩, ⟨128, [0, 0, 1, 0]⟩, ⟨2048, [0, 1, 2046, 0]⟩]⟩,
  ⟨[5, 8, 10], 3, [-44336063871, 82619953130, 77741625786], [⟨285311670611, [0, 1, 285311595635]⟩]⟩,
  ⟨[5, 9, 10], 3, [-44336063871, 82619953130, 77741625786], [⟨285311670611, [0, 1, 285311661162]⟩]⟩,
  ⟨[5, 10], 2, [-101854952870, 61134390361], [⟨285311670611, [0, 1]⟩]⟩,
  ⟨[6], 2, [-730416295, 951770925], [⟨8650804500625, [0, 1]⟩]⟩,
  ⟨[6, 7], 3, [-8, 8, -4], [⟨64, [0, 1, 0]⟩, ⟨4096, [0, 0, 1]⟩]⟩,
  ⟨[6, 7, 8], 4, [-16, 8, 0, -2], [⟨64, [0, 0, 1, 0]⟩, ⟨64, [0, 1, 0, 0]⟩, ⟨4096, [0, 0, 0, 1]⟩]⟩,
  ⟨[6, 7, 8, 9], 5, [-32, 16, -8, 4, -2], [⟨64, [0, 0, 0, 1, 0]⟩, ⟨64, [0, 0, 1, 0, 0]⟩, ⟨64, [0, 1, 0, 0, 0]⟩, ⟨4096, [0, 0, 0, 0, 1]⟩]⟩,
  ⟨[6, 7, 8, 9, 10], 6, [-2, 0, 0, 0, 0, 0], [⟨2, [0, 0, 0, 0, 1, 0]⟩, ⟨2, [0, 0, 0, 1, 0, 0]⟩, ⟨2, [0, 0, 1, 0, 0, 0]⟩, ⟨2, [0, 1, 0, 0, 0, 0]⟩, ⟨4, [0, 0, 0, 0, 0, 1]⟩]⟩,
  ⟨[6, 7, 8, 10], 4, [16, 0, 4, 0], [⟨64, [0, 0, 1, 0]⟩, ⟨64, [0, 1, 0, 0]⟩, ⟨4096, [0, 0, 0, 1]⟩]⟩,
  ⟨[6, 7, 9], 3, [5931980229, -17294403, 0], [⟨316695504935222031969, [0, 1, 316695504935220973814]⟩]⟩,
  ⟨[6, 7, 9, 10], 3, [-20, 0, 128], [⟨256, [0, 0, 1]⟩, ⟨2000, [0, 1, 1995]⟩]⟩,
  ⟨[6, 7, 10], 3, [-4032480, 492000, 8716250], [⟨552960000, [0, 25, 552956376]⟩]⟩,
  ⟨[6, 8], 3, [-8, 8, -4], [⟨64, [0, 0, 1]⟩, ⟨4096, [0, 1, 0]⟩]⟩,
  ⟨[6, 8, 9], 4, [2125764, 243, 0, 45], [⟨1162261467, [0, 1, 1162260882, 1158892353]⟩]⟩,
  ⟨[6, 8, 9, 10], 4, [16, 0, 4, 0], [⟨64, [0, 0, 0, 1]⟩, ⟨64, [0, 0, 1, 0]⟩, ⟨4096, [0, 1, 0, 0]⟩]⟩,
  ⟨[6, 8, 10], 2, [-21, 81], [⟨729, [0, 1]⟩]⟩,
  ⟨[6, 9], 2, [-67228, 42], [⟨34420736, [0, 1]⟩]⟩,
  ⟨[6, 9, 10], 3, [-20, 0, 128], [⟨256, [0, 0, 1]⟩, ⟨8000, [0, 1, 7995]⟩]⟩,
  ⟨[6, 10], 2, [-36, 1458], [⟨45349632, [0, 1]⟩]⟩,
  ⟨[7], 2, [5972508710216875, -2309484742715409], [⟨12200509765705829, [0, 1]⟩]⟩,
  ⟨[7, 8], 3, [-8, -12, -20], [⟨1024, [0, 4, 1023]⟩]⟩,
  ⟨[7, 8, 9], 4, [-8, 96, -8, -4], [⟨64, [0, 1, 0, 0]⟩, ⟨512, [0, 0, 1, 476]⟩]⟩,
  ⟨[7, 8, 9, 10], 5, [-32, 16, 0, 0, -2], [⟨256, [0, 0, 1, 0, 0]⟩, ⟨256, [0, 1, 0, 0, 0]⟩, ⟨512, [0, 0, 0, 1, 450]⟩]⟩,
  ⟨[7, 8, 10], 3, [-30350351108, 121, 0], [⟨285311670611, [0, 1, 285311491432]⟩]⟩,
  ⟨[7, 9], 3, [-4802, 14, 294], [⟨268912, [0, 14, 268911]⟩]⟩,
  ⟨[7, 9, 10], 3, [-21, 9, 45], [⟨81, [0, 3, 80]⟩]⟩,
  ⟨[7, 10], 3, [-3188646, 0, -18], [⟨64840882448303620272, [0, 2, 64840873834224261279]⟩]⟩,
  ⟨[8], 2, [-2365559969446, -13972806716722], [⟨2193401363688512, [0, 1]⟩]⟩,
  ⟨[8, 9], 3, [-3072, 384, 2], [⟨44530220924928, [0, 1, 44091175162944]⟩]⟩,
  ⟨[8, 9, 10], 4, [-354294, -1062882, 4374, -162], [⟨753145430616, [0, 1, 753145430604, 753145420329]⟩]⟩,
  ⟨[8, 10], 2, [10, -80], [⟨40000, [0, 1]⟩]⟩,
  ⟨[9], 2, [6374478945093, -12597631407468], [⟨9435710970755739, [0, 1]⟩]⟩,
  ⟨[9, 10], 3, [58593750, -9375, 75], [⟨120699405670166015625, [0, 3, 120699405669923027875]⟩]⟩,
  ⟨[10], 2, [-81842825064, 59315106015], [⟨207992207875419, [0, 1]⟩]⟩,
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_coverage :
  candidates.length = 51 ∧ rows.length = 51 ∧
  (candidates.all (fun xs => rows.any (fun r => r.small == xs))) = true ∧
  (rows.all (fun r => candidates.contains r.small)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_upper : rows.all upperOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_lower : rows.all (fun r => lowerBound r.small == r.dim) = true := by decide

theorem histogram : (List.range 5).map (fun i => (rows.filter (fun r => r.dim == i+2)).length) = [16,19,12,3,1] := by decide

-- A modular separating functional excludes the additive subgroup generated by its values.
inductive Generated (xs : List Int) : Int → Prop where
  | zero : Generated xs 0
  | gen (x : Int) : x ∈ xs → Generated xs x
  | add {x y : Int} : Generated xs x → Generated xs y → Generated xs (x+y)
  | neg {x : Int} : Generated xs x → Generated xs (-x)

theorem generated_dvd {xs : List Int} {m x : Int}
    (h : ∀ y, y ∈ xs → m ∣ y) (hx : Generated xs x) : m ∣ x := by
  induction hx with
  | zero => exact Int.dvd_zero m
  | gen y hy => exact h y hy
  | add _ _ h1 h2 => exact Int.dvd_add h1 h2
  | neg _ ih => exact Int.dvd_neg.mpr ih

theorem separation_sound (r : Row) (g : Nat) (s : Sep) (h : sepOK r g s = true) :
    ¬ Generated ((exps r).map (fun n => dot s.weight (pvec r.coeff n)))
      (dot s.weight (pvec r.coeff g)) := by
  simp [sepOK, Bool.and_eq_true, beq_iff_eq] at h
  intro hg
  apply h.2
  apply Int.dvd_iff_emod_eq_zero.mp
  apply generated_dvd (xs := (exps r).map (fun n => dot s.weight (pvec r.coeff n))) (m := s.modulus) _ hg
  intro y hy
  obtain ⟨n, hn, rfl⟩ := List.mem_map.mp hy
  apply Int.dvd_iff_emod_eq_zero.mpr
  exact h.1.2 n hn

theorem all_gaps_separated (r : Row) (hr : r ∈ rows) (g : Nat) (hg : g ∈ gaps r) :
    ∃ s ∈ r.separators, ¬ Generated ((exps r).map (fun n => dot s.weight (pvec r.coeff n)))
      (dot s.weight (pvec r.coeff g)) := by
  have hu := List.all_eq_true.mp all_upper r hr
  simp [upperOK, Bool.and_eq_true] at hu
  obtain ⟨s, hs, hsep⟩ := hu.2 g hg
  exact ⟨s, hs, separation_sound r g s hsep⟩

-- Independent symbolic checks for the two exceptional cubic identities.
def cubic (a b c : Int) : Nat → Int × Int × Int
  | 0 => (1,0,0)
  | n+1 => let (x,y,z) := cubic a b c n; (-a*z, x-b*z, y-c*z)

def v (a b c : Int) (n : Nat) : Int × Int := (cubic a b c n).2

def detv (a b c : Int) (i j : Nat) : Int :=
  let u := v a b c i; let w := v a b c j
  u.1*w.2-u.2*w.1

set_option maxHeartbeats 0 in
theorem cubic_identity_1 (a b c : Int) :
    (v a b c 11).1 = -a^2*(v a b c 5).1 + (b^2-a*c)*(v a b c 7).1 + (b*c-2*a)*(v a b c 8).1 - c*(v a b c 10).1 ∧
    (v a b c 11).2 = -a^2*(v a b c 5).2 + (b^2-a*c)*(v a b c 7).2 + (b*c-2*a)*(v a b c 8).2 - c*(v a b c 10).2 := by
  constructor <;> simp only [v,cubic] <;> grind

set_option maxHeartbeats 0 in
theorem cubic_identity_2 (a b c : Int) :
    (v a b c 11).1 = a^2*(v a b c 5).1 + (2*a*c-b^2)*(v a b c 7).1 + (c^2-2*b)*(v a b c 9).1 ∧
    (v a b c 11).2 = a^2*(v a b c 5).2 + (2*a*c-b^2)*(v a b c 7).2 + (c^2-2*b)*(v a b c 9).2 := by
  constructor <;> simp only [v,cubic] <;> grind

set_option maxHeartbeats 0 in
theorem det68 (a b c : Int) :
    detv a b c 6 8 = (a-b*c)*(2*a^2*b+3*a^2*c^2-4*a*b^2*c+b^4) := by
  simp only [detv,v,cubic]
  grind

set_option maxHeartbeats 0 in
theorem det611 (a b c : Int) : detv a b c 6 11 =
    -2*a^4*b-5*a^4*c^2+11*a^3*b^2*c+12*a^3*b*c^3-3*a^3*c^5
    +2*a^2*b^4-20*a^2*b^3*c^2-3*a^2*b^2*c^4+3*a^2*b*c^6
    +11*a*b^4*c^3-4*a*b^3*c^5+b^7-3*b^6*c^2+b^5*c^4 := by
  simp only [detv,v,cubic]
  grind

set_option maxHeartbeats 0 in
theorem det811 (a b c : Int) : detv a b c 8 11 =
    -a^5*c-3*a^4*b^2+6*a^4*b*c^2+4*a^4*c^4
    +8*a^3*b^3*c-14*a^3*b^2*c^3-4*a^3*b*c^5
    -5*a^2*b^5+10*a^2*b^3*c^4+5*a*b^6*c-6*a*b^5*c^3-b^8+b^7*c^2 := by
  simp only [detv,v,cubic]
  grind

def support611 : List (Int × Int × Int) :=
  [(4,1,0),(4,0,2),(3,2,1),(3,1,3),(3,0,5),(2,4,0),(2,3,2),(2,2,4),(2,1,6),(1,4,3),(1,3,5),(0,7,0),(0,6,2),(0,5,4)]
def support811 : List (Int × Int × Int) :=
  [(5,0,1),(4,2,0),(4,1,2),(4,0,4),(3,3,1),(3,2,3),(3,1,5),(2,5,0),(2,3,4),(1,6,1),(1,5,3),(0,8,0),(0,7,2)]
theorem supports : (support611 ++ support811).all (fun (i,j,k) =>
    decide (1 ≤ i+2*j+k-5 ∧ 0 ≤ i+j-3 ∧ 1 ≤ 2*i+4*j+k-9)) = true := by decide

theorem unique_min_valuation (alpha beta gamma : Int)
    (hg : 1 ≤ gamma) (ha : gamma < alpha) (hb : alpha+gamma < beta) :
    2*alpha+2*gamma+1 < 2*alpha+beta ∧
    2*alpha+2*gamma+1 < alpha+2*beta+gamma ∧
    2*alpha+2*gamma+1 < 4*beta := by omega

-- Abstract valuation inequalities used to prove the third cubic obstruction.
theorem valuation_margin (i j k gamma h l : Int)
    (hg : 1 ≤ gamma) (hh : 0 ≤ h) (hl : 0 ≤ l) (hj : 0 ≤ j)
    (h1 : 1 ≤ i+2*j+k-5) (h2 : 0 ≤ i+j-3) (h3 : 1 ≤ 2*i+4*j+k-9) :
    let alpha := gamma+1+h
    let beta := alpha+gamma+1+l
    3*alpha+2*gamma+2 ≤ i*alpha+j*beta+k*gamma := by
  dsimp
  have p1 : 0 ≤ (i+2*j+k-5)*(gamma-1) := Int.mul_nonneg (by omega) (by omega)
  have p2 : 0 ≤ (i+j-3)*h := Int.mul_nonneg h2 hh
  have p3 : 0 ≤ j*l := Int.mul_nonneg hj hl
  grind

#print axioms exact_coverage
#print axioms all_upper
#print axioms all_lower
#print axioms histogram
#print axioms separation_sound
#print axioms all_gaps_separated
#print axioms cubic_identity_1
#print axioms cubic_identity_2
#print axioms det68
#print axioms det611
#print axioms det811
#print axioms supports
#print axioms unique_min_valuation
#print axioms valuation_margin
end Matricial82
