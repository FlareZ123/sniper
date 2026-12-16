import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Pair := Int × Int
abbrev Row := Int × Int × Int

def motifs82 : List Pair := [
  (1,1),(3,14),(4,20),(5,8),(6,3),(7,19),(8,7),(10,12),(11,10),(12,6),
  (14,16),(16,11),(19,4),(20,5),(28,63),(29,60),(31,82),(32,72),(33,54),(34,61),
  (35,53),(36,71),(37,79),(38,76),(39,59),(40,78),(41,80),(42,42),(43,43),(44,58),
  (45,74),(46,47),(47,73),(48,44),(49,45),(50,33),(51,49),(52,51),(53,52),(54,31),
  (55,68),(56,50),(57,40),(58,77),(59,56),(60,81),(61,29),(62,64),(63,38),(64,32),
  (65,66),(66,62),(67,55),(68,41),(69,69),(70,75),(71,28),(72,70),(73,35),(74,36),
  (75,37),(76,48),(77,34),(78,39),(79,67),(80,57),(81,46),(82,65)]
def singles82 : List Pair := [
  (125,152),(129,159),(130,154),(132,153),(133,155),(134,160),(136,161),(139,156),(140,163),(143,158),
  (144,162),(148,157),(149,151),(150,148),(151,164),(152,125),(153,129),(154,132),(155,130),(156,133),
  (157,140),(158,149),(159,144),(160,139),(161,143),(162,136),(163,150),(164,134)]
def rowPair82 (p : Pair) : List Row :=
  [(p.1+p.2,p.2,p.1),(p.1,p.1+p.2,-p.2)]
def coarse82 : List Row := [(0,0,0)] ++ motifs82.flatMap rowPair82 ++
  singles82.map (fun p => (p.1,p.2,p.1-p.2))
def interval82 (n : Nat) (a : Int) : List Int := (List.range n).map (fun i => a+Int.ofNat i)
def insert82 (a : Int) : List Int → List Int
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::insert82 a bs
def sorted82 : List Int → List Int
  | [] => []
  | a::as => insert82 a (sorted82 as)

theorem coarse82_count : motifs82.length = 68 ∧ coarse82.length = 165 := by decide

theorem coarse82_coordinates :
  sorted82 (coarse82.map Prod.fst) = interval82 165 0 ∧
  sorted82 (coarse82.map (fun x => x.2.1)) = interval82 165 0 ∧
  sorted82 (coarse82.map (fun x => x.2.2)) = interval82 165 (-82) := by decide

theorem coarse82_sums : coarse82.all (fun r => r.1-r.2.1==r.2.2) = true := by decide

theorem coarse82_inflation (T R t D : Int) (hT : T=2*R+1)
    (hD : D ≤ 164*T+4*R-68*(T-2*t)) : D ≤ 98*T+136*t-2 := by omega

-- Integer-scaled corner completion inequalities.
def F1 (r q l : Int) := 11*l*l+2*(q-3*r)*l+3*q*q-2*q*r
def F2 (r q l : Int) := 44*l*l+24*(q-r)*l+18*q*q-12*q*r-3*r*r
def P (r q : Int) := 5602*q*q-2556*q*r-1755*r*r

theorem corner_square (r q l : Int) :
    198*(14*F1 r q l + F2 r q l) =
      (198*l+2*(13*q-27*r))*(198*l+2*(13*q-27*r))+2*P r q := by
  unfold F1 F2 P
  grind

theorem corner_completion (r q l : Int) (hq : q ≤ r) (hl : 0 ≤ l)
    (h1 : F1 r q l ≤ q-l) (h2 : F2 r q l ≤ 6*q-4*l-3*r) :
    P r q ≤ 1683*r := by
  have h := corner_square r q l
  have hs : 0 ≤ (198*l+2*(13*q-27*r))*(198*l+2*(13*q-27*r)) := by
    simpa [Int.pow_succ] using Int.sq_nonneg (198*l+2*(13*q-27*r))
  omega

-- m=5000q-4163r; the positive r^2 term is exact.
theorem corner_threshold_expansion (r q : Int) :
    25000000*P r q = 5602*((5000*q-4163*r)*(5000*q-4163*r)) +
      33862252*(r*(5000*q-4163*r)) + 7707538*(r*r) := by
  unfold P
  grind

theorem corner_rational_bound (r q : Int) (hr : 0 < r)
    (hP : P r q ≤ 1683*r) : 5000*q < 4163*r+1250 := by
  by_cases hh : 5000*q < 4163*r+1250
  · exact hh
  exfalso
  have hm : 1250 ≤ 5000*q-4163*r := by omega
  have hs : 0 ≤ (5000*q-4163*r)*(5000*q-4163*r) :=
    Int.mul_nonneg (by omega) (by omega)
  have ht : 0 ≤ r*r := Int.mul_nonneg (by omega) (by omega)
  have hu : 0 ≤ r*(5000*q-4163*r-1250) := Int.mul_nonneg (by omega) (by omega)
  have he : r*(5000*q-4163*r) = r*(5000*q-4163*r-1250)+1250*r := by grind
  have hlow : 1250*r ≤ r*(5000*q-4163*r) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hlow (show 0 ≤ (33862252:Int) by decide)
  have hs' := Int.mul_nonneg (show 0 ≤ (5602:Int) by decide) hs
  have ht' := Int.mul_nonneg (show 0 ≤ (7707538:Int) by decide) ht
  have hlarge : 33862252*(1250*r) ≤ 25000000*P r q := by
    rw [corner_threshold_expansion]
    omega
  have hsmall := Int.mul_le_mul_of_nonneg_left hP (show 0 ≤ (25000000:Int) by decide)
  have hcontra := Int.le_trans hlarge hsmall
  omega

#print axioms coarse82_count
#print axioms coarse82_coordinates
#print axioms coarse82_sums
#print axioms coarse82_inflation
#print axioms corner_square
#print axioms corner_completion
#print axioms corner_threshold_expansion
#print axioms corner_rational_bound
