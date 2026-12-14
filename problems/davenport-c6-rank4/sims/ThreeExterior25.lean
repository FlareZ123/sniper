import Std
namespace ThreeExterior25

def types : List Nat := (List.range 12).map (· + 4)
def chars : List Nat := (List.range 15).map (· + 1)
def on (w g : Nat) : Bool := ((List.range 4).countP (fun i => (w &&& g).testBit i)) % 2 == 1
def support (w : Nat) : List Nat := types.filter (on w)
def delta (d : List Int) (g : Nat) : Int := d[g-4]!
def gap (d : List Int) (w : Nat) : Int :=
  (support w).length - 2 * ((support w).map (delta d)).sum

def cert3 (d : List Int) (marked : List Nat) : Bool :=
  d.length == 12 && d.sum == 3 &&
  types.all (fun g => if marked.contains g then
    (-1 <= delta d g && delta d g <= 1)
    else (0 <= delta d g && delta d g <= 1)) &&
  chars.all (fun w => gap d w >= 0 &&
    (gap d w != 0 || marked.all (fun g => !on w g)))

def threeProfile : List Int := [-1,0,0,1, -1,0,0,1, 1,1,1,0]
def fourProfile : List Int := [-1,0,0,0, 0,0,0,0, 1,1,1,1]
def zeroGaps : List Nat := chars.filter (fun w => gap threeProfile w == 0)
def minusCapacity (m M : Int) : Int := max 0 (M-m-2)
def plusCapacity (m M : Int) : Int := max 0 (M-m)
def neutralCapacity (m M : Int) : Int := max 0 (M-m-1)
def fourZeroGaps : List Nat := chars.filter (fun w => gap fourProfile w == 0)

theorem three_exterior_minimum_orbit : cert3 threeProfile [4,8,12] = true := by decide
theorem exact_equality_characters : zeroGaps = [1,2] := by decide
theorem marked_avoid_equality :
    [4,8,12].all (fun g => zeroGaps.all (fun w => !on w g)) = true := by decide

theorem minus_capacity_bound (m M : Int) (hm : 1 <= m) (hM : M <= 2*m+1) :
    minusCapacity m M <= m-1 := by
  unfold minusCapacity
  omega

theorem plus_capacity_bound (m M : Int) (hm : 0 <= m) (hM : M <= 2*m+1) :
    plusCapacity m M <= m+1 := by
  unfold plusCapacity
  omega

theorem three_exterior_mass_bound
    (p m1 m2 m3 M1 M2 M3 : Int)
    (_hp : 5 <= p) (hm1 : 1 <= m1) (hm2 : 1 <= m2) (hm3 : 0 <= m3)
    (hM1 : M1 <= 2*m1+1) (hM2 : M2 <= 2*m2+1) (hM3 : M3 <= 2*m3+1)
    (hcap : p-1 <= minusCapacity m1 M1 + minusCapacity m2 M2 + plusCapacity m3 M3) :
    p <= m1+m2+m3 := by
  have h1 := minus_capacity_bound m1 M1 hm1 hM1
  have h2 := minus_capacity_bound m2 M2 hm2 hM2
  have h3 := plus_capacity_bound m3 M3 hm3 hM3
  unfold minusCapacity plusCapacity at hcap
  omega

theorem two_active_third_singleton_inside
    (p m1 m2 : Int) (_hp : 5 <= p) (hm1 : 1 <= m1) (hm2 : 1 <= m2)
    (hcap : p-1 <= minusCapacity m1 (2*m1+1) +
      minusCapacity m2 (2*m2+1) + plusCapacity 0 0) :
    p+1 <= m1+m2 := by
  have h1 := minus_capacity_bound m1 (2*m1+1) hm1 (by omega)
  have h2 := minus_capacity_bound m2 (2*m2+1) hm2 (by omega)
  unfold minusCapacity plusCapacity at hcap
  omega

theorem two_active_third_singleton_outside
    (p m1 m2 : Int) (_hp : 5 <= p) (hm1 : 1 <= m1) (hm2 : 1 <= m2)
    (hcap : p-1 <= minusCapacity m1 (2*m1+1) +
      minusCapacity m2 (2*m2+1) + plusCapacity 0 1) :
    p <= m1+m2 := by
  have h1 := minus_capacity_bound m1 (2*m1+1) hm1 (by omega)
  have h2 := minus_capacity_bound m2 (2*m2+1) hm2 (by omega)
  unfold minusCapacity plusCapacity at hcap
  omega

theorem three_cyclic_saturation
    (p m1 m2 m3 M1 M2 M3 : Int)
    (hm1 : 1 <= m1) (hm2 : 1 <= m2) (hm3 : 1 <= m3)
    (hM1 : M1 <= 2*m1+1) (hM2 : M2 <= 2*m2+1) (hM3 : M3 <= 2*m3+1)
    (h1 : p-1 <= minusCapacity m1 M1 + minusCapacity m2 M2 + plusCapacity m3 M3)
    (h2 : p-1 <= minusCapacity m1 M1 + minusCapacity m3 M3 + plusCapacity m2 M2)
    (h3 : p-1 <= minusCapacity m2 M2 + minusCapacity m3 M3 + plusCapacity m1 M1)
    (hS : m1+m2+m3 = p) :
    M1 = 2*m1+1 ∧ M2 = 2*m2+1 ∧ M3 = 2*m3+1 := by
  unfold minusCapacity plusCapacity at *
  omega

#print axioms three_cyclic_saturation
theorem four_exterior_minimum_orbit : cert3 fourProfile [4,5,6,7] = true := by decide
theorem four_exact_equality_character : fourZeroGaps = [8] := by decide
theorem four_marked_avoid_equality :
    [4,5,6,7].all (fun g => fourZeroGaps.all (fun w => !on w g)) = true := by decide

theorem neutral_capacity_bound (m M : Int) (hm : 0 <= m) (hM : M <= 2*m+1) :
    neutralCapacity m M <= m := by
  unfold neutralCapacity
  omega

theorem four_exterior_mass_bound
    (p m1 m2 m3 m4 M1 M2 M3 M4 : Int)
    (hm1 : 1 <= m1) (hm2 : 0 <= m2) (hm3 : 0 <= m3) (hm4 : 0 <= m4)
    (hM1 : M1 <= 2*m1+1) (hM2 : M2 <= 2*m2+1)
    (hM3 : M3 <= 2*m3+1) (hM4 : M4 <= 2*m4+1)
    (hcap : p-1 <= minusCapacity m1 M1 + neutralCapacity m2 M2 +
      neutralCapacity m3 M3 + neutralCapacity m4 M4) :
    p <= m1+m2+m3+m4 := by
  have h1 := minus_capacity_bound m1 M1 hm1 hM1
  have h2 := neutral_capacity_bound m2 M2 hm2 hM2
  have h3 := neutral_capacity_bound m3 M3 hm3 hM3
  have h4 := neutral_capacity_bound m4 M4 hm4 hM4
  unfold minusCapacity neutralCapacity at hcap
  omega

theorem four_cyclic_saturation
    (p m1 m2 m3 m4 M1 M2 M3 M4 : Int)
    (hm1 : 1 <= m1) (hm2 : 1 <= m2) (hm3 : 1 <= m3) (hm4 : 1 <= m4)
    (hM1 : M1 <= 2*m1+1) (hM2 : M2 <= 2*m2+1)
    (hM3 : M3 <= 2*m3+1) (hM4 : M4 <= 2*m4+1)
    (h1 : p-1 <= minusCapacity m1 M1 + neutralCapacity m2 M2 + neutralCapacity m3 M3 + neutralCapacity m4 M4)
    (h2 : p-1 <= neutralCapacity m1 M1 + minusCapacity m2 M2 + neutralCapacity m3 M3 + neutralCapacity m4 M4)
    (h3 : p-1 <= neutralCapacity m1 M1 + neutralCapacity m2 M2 + minusCapacity m3 M3 + neutralCapacity m4 M4)
    (h4 : p-1 <= neutralCapacity m1 M1 + neutralCapacity m2 M2 + neutralCapacity m3 M3 + minusCapacity m4 M4)
    (hS : m1+m2+m3+m4 = p) :
    M1 = 2*m1+1 ∧ M2 = 2*m2+1 ∧ M3 = 2*m3+1 ∧ M4 = 2*m4+1 := by
  have hsum : 4*(p-1) <=
      (minusCapacity m1 M1 + minusCapacity m2 M2 + minusCapacity m3 M3 + minusCapacity m4 M4) +
      3*(neutralCapacity m1 M1 + neutralCapacity m2 M2 + neutralCapacity m3 M3 + neutralCapacity m4 M4) := by
    omega
  unfold minusCapacity neutralCapacity at *
  omega

#print axioms four_exterior_minimum_orbit
#print axioms four_exterior_mass_bound
#print axioms four_cyclic_saturation
#print axioms three_exterior_minimum_orbit
#print axioms exact_equality_characters
#print axioms marked_avoid_equality
#print axioms three_exterior_mass_bound
#print axioms two_active_third_singleton_inside
#print axioms two_active_third_singleton_outside
end ThreeExterior25
