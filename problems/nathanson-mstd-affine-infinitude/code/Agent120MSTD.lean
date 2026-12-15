import Std

def sumCount (a : List Int) : Nat :=
  ((a.flatMap fun x => a.map fun y => x+y).eraseDups).length

def diffCount (a : List Int) : Nat :=
  ((a.flatMap fun x => a.map fun y => x-y).eraseDups).length

def typI (m x : Int) : List Int := [0,1,2,3,x,m-1,m]
def typII (m x : Int) : List Int := [0,1,2,x,m-3,m-1,m]

def casesI : List (Int × Int) :=
  ([(6 : Int),7,8,9,10].flatMap fun m =>
    (List.range (m.toNat-5)).map fun i => (m, Int.ofNat i+4))
def casesII : List (Int × Int) :=
  ([(7 : Int),8,9].flatMap fun m =>
    (List.range (m.toNat-6)).map fun i => (m, Int.ofNat i+3))

theorem tableI_count : casesI.length = 15 := by decide
theorem tableII_count : casesII.length = 6 := by decide

def countPair (a : List Int) := (sumCount a,diffCount a)

theorem tableI_values : casesI.map (fun (m,x) => countPair (typI m x)) =
  [(13,13),(15,15),(15,15),(16,17),(17,17),(17,17),
   (17,19),(18,19),(18,19),(18,19),(18,21),(19,21),(19,21),(20,21),(18,19)] := by decide
theorem tableII_values : casesII.map (fun (m,x) => countPair (typII m x)) =
  [(15,15),(17,17),(17,17),(18,19),(19,19),(19,19)] := by decide
theorem half_integral_case : countPair [0,2,4,6,7,8,10] = (17,19) := by decide

-- The energy argument of P3 uses integer d,E and the following two contradictions.
theorem one_singleton_bound (d E : Int) (lo : E ≥ 43-3*d) (hi : E ≤ 52-4*d) : d ≤ 9 := by omega

theorem two_singletons_impossible (d E : Int) (lo1 : E ≥ 44-3*d) (lo2 : E ≥ 69-6*d) (hi : E ≤ 52-4*d) : False := by omega

-- Necessary six-point symmetric seed for a general ten-point MSTD set.
theorem ten_point_seed (p E : Int) (lo1 : E ≥ 91-3*p) (lo2 : E ≥ 138-6*p) (hi : E ≤ 106-4*p) : False := by omega

#print axioms tableI_values
#print axioms tableII_values
#print axioms half_integral_case
#print axioms one_singleton_bound
#print axioms two_singletons_impossible
#print axioms ten_point_seed
