import Std

/-! Finite semantic sublemmas for the mass-221 direction-excess-eight reduction.
The geometric projection and moment-interpolation bridge is analytic. -/
namespace DirectionGap8

def pPos : List (Int × Int) :=
  [(2,1),(3,6),(4,4),(8,0),(16,9),(16,10),(1,8),(1,7),(0,8),(0,9),
   (5,3),(6,2),(7,12),(9,0),(10,5),(11,15),(12,14),(13,13),(14,11),(15,16)]
def pNeg : List (Int × Int) := [(16,8),(0,0),(1,9)]
def proj (s : Nat) (q : Int × Int) : Int :=
  if s = 17 then q.1 else (q.2 - (Int.ofNat s)*q.1) % 17

def cnt (xs : List (Int × Int)) (s i : Nat) : Int :=
  Int.ofNat ((xs.filter (fun q => proj s q == Int.ofNat i)).length)
def lc (s i : Nat) : Int := cnt pPos s i - cnt pNeg s i
def all17 := List.range 17
def all18 := List.range 18

def balance (s : Nat) : Bool := all17.all (fun i => lc s i == 1)

theorem signed_balanced_mask : all18.filter balance = [0,1,2,4,6,7,8,17] := by decide

def moment (s e : Nat) : Int :=
  ((pPos.map (fun q => proj s q ^ e)).sum -
    (pNeg.map (fun q => proj s q ^ e)).sum) % 17

theorem signed_moment8 : moment 3 8 = 2 := by decide

theorem signed_moment10 : (List.range 18).any (fun s => moment s 10 != 0) = true := by decide

theorem signed_central : pPos.all (fun q => pPos.contains ((-q.1)%17,(-q.2)%17)) = true := by decide

-- All possible offset / negative-correction counts for line sums congruent to lambda*S+offset.
def residue (lam : Int) (s a i : Nat) : Int := (lam * lc s i + Int.ofNat a) % 17

def possible (lam : Int) (s a : Nat) : Bool :=
  let mass := (all17.map (residue lam s a)).sum
  let eligible := (all17.filter (fun i => decide (cnt pNeg s i > 0) &&
      decide (residue lam s a i - 17 >= -cnt pNeg s i))).length
  decide (mass >= 34) && decide ((mass-34)%17 = 0) &&
      decide ((mass-34)/17 <= Int.ofNat eligible)

def offsets (lam : Int) (s : Nat) : List Nat := all17.filter (possible lam s)

def specialDirs := [3,5,10,11,12,13,14,15,16]

theorem plus_offsets : all18.all (fun s => offsets 1 s ==
    (if specialDirs.contains s then [0,1] else [1])) = true := by decide

theorem minus_offsets : all18.all (fun s => offsets 16 s ==
    (if s = 16 then [1] else [3])) = true := by decide

theorem halfscale_offsets : offsets 8 16 = [] ∧ offsets 9 16 = [] := by decide

theorem plus_special_negative : specialDirs.all (fun s =>
    ((all17.filter (fun i => lc s i == -1)).length == 3) &&
    all17.all (fun i => if lc s i < 0 then lc s i == -1 && cnt pNeg s i == 1 else true)) = true := by decide

theorem minus_exception : (all17.filter (fun i => lc 16 i == 8)).length = 2 ∧
    all17.all (fun i => ([-1,0,1,8] : List Int).contains (lc 16 i)) = true := by decide

-- No sum of size-eight orbits and an origin weight in [-3,1] has mass 34.
theorem orbit_mass_impossible (w k : Int) (hw₁ : -3 ≤ w) (hw₂ : w ≤ 1) :
    8*k+w ≠ 34 := by omega

theorem radon_plus_one (r k : Int) (hr₁ : 0 ≤ r) (hr₂ : r ≤ 9)
    (h : 17*k = 1-r) : r = 1 := by omega

theorem radon_minus_impossible (k : Int) : 17*k ≠ 1 := by omega

-- The degree-zero-plus-eighth-power heavy profiles (b=3), checked in the kernel.
def res8 (a d s : Nat) : Nat := (a+d*s^8)%17

def possible3 (a d : Nat) : Bool :=
  let rs := all17.map (res8 a d)
  let mass := rs.sum
  let k := (mass-34)/17
  decide (mass ≥ 34) && decide ((mass-34)%17=0) && decide (k≤3) &&
    (k == 0 || (k == 1 && rs.any (fun r => r >= 14)) ||
     (k == 2 && (rs.filter (· == 16)).length >= 1 &&
       (rs.filter (fun r => r >= 15)).length >= 2) ||
     (k == 3 && (rs.filter (· == 16)).length >= 3))

theorem residue_b3 :
    (all17.flatMap (fun a => (all17.filter (possible3 a)).map (fun d => (a,d)))) =
    [(2,0),(2,1),(2,2),(2,15),(2,16),(10,7),(10,8),(10,9),(10,10)] := by decide

#print axioms signed_balanced_mask
#print axioms signed_moment8
#print axioms signed_moment10
#print axioms signed_central
#print axioms plus_offsets
#print axioms minus_offsets
#print axioms halfscale_offsets
#print axioms plus_special_negative
#print axioms minus_exception
#print axioms orbit_mass_impossible
#print axioms radon_plus_one
#print axioms radon_minus_impossible
#print axioms residue_b3
end DirectionGap8
