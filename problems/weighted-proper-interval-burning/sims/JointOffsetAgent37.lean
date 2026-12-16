import Std

namespace JointOffsetAgent37

-- All masses have been scaled by one positive common denominator.
theorem positive_credit (F M P D m : Int)
    (h : 2*(m+1)*D <= F-M-P) (hMP : P <= M) :
    2*(m+1)*D+2*P <= F := by omega

-- A raw number of cuts within one of the uniform-offset expectation
-- is sufficient for the zero-rank bound when the residual contracts.
theorem raw_cut_bound (F C m : Int) (hm : 0 <= m)
    (hF : 2*m*(m+1) <= F) (hC : 2*(m+1)*C <= F+2*(m+1)) :
    2*m*C <= F := by
  have h := Int.mul_nonneg hm (show 0 <= F+2*(m+1)-2*(m+1)*C by omega)
  have he : (m+1)*(F-2*m*C) =
      m*(F+2*(m+1)-2*(m+1)*C)+(F-2*m*(m+1)) := by grind
  have hprod : 0 <= (m+1)*(F-2*m*C) := by rw [he]; omega
  by_cases hn : 2*m*C <= F
  · exact hn
  · have hneg : (m+1)*(F-2*m*C) < 0 :=
      Int.mul_neg_of_pos_of_neg (by omega) (by omega)
    omega

theorem contraction (m : Int) (hm : 2 <= m) :
    m*(m+1) < (2*m-1)^2 := by
  let n := m-2
  have hn : 0 <= n := by omega
  have hsq := Int.mul_nonneg hn hn
  have he : (2*m-1)^2-m*(m+1) = 3*(n*n)+7*n+3 := by dsimp [n]; grind
  omega

theorem half_contraction (m : Int) (hm : 4 <= m) :
    2*m*(m+1) <= (2*m-1)^2 := by
  let n := m-4
  have hn : 0 <= n := by omega
  have hsq := Int.mul_nonneg hn hn
  have he : (2*m-1)^2-2*m*(m+1) = 2*(n*n)+10*n+9 := by dsimp [n]; grind
  omega

-- For the exact constant a=25/6 in u=sqrt(F/2) units,
-- (m-1)/6 >= 1/m+25/12, as soon as m>=14.
theorem large_credit (m : Int) (hm : 14 <= m) :
    12+25*m <= 2*m*(m-1) := by
  let n := m-14
  have hn : 0 <= n := by omega
  have hsq := Int.mul_nonneg hn hn
  have he : 2*m*(m-1)-25*m-12 = 2*(n*n)+29*n+2 := by dsimp [n]; grind
  omega

theorem square_child (m : Int) : (2*m+1)^2 = 4*m*(m+1)+1 := by grind

theorem overshoot (u m : Int) : u*u+4*m*m-4*u*m = (u-2*m)^2 := by grind

-- A row consists of inclusive endpoints, m, and numerator/denominator
-- of the already-certified residual cost at H=2m(m+1). m=0 is terminal.
def rows : List (Nat × Nat × Nat × Nat × Nat) := [
  (1,24,0,0,1), (25,72,2,6,1), (73,96,3,12,1),
  (97,200,4,16,1), (201,300,5,21,1), (301,336,6,26,1),
  (337,448,7,30,1), (449,648,8,34,1), (649,810,9,77,2),
  (811,968,10,43,1), (969,1214,11,237,5),
  (1215,1248,12,52,1), (1249,1456,13,56,1), (1457,1457,14,60,1)]

def costPair (F m p q : Nat) : Nat × Nat :=
  if m = 0 then (F,2) else (F*q+2*m*p,2*m*q)

def finiteCost (F : Nat) : Nat × Nat :=
  match rows.find? (fun (l,h,_,_,_) => l <= F && F <= h) with
  | some (_,_,m,p,q) => costPair F m p q
  | none => (0,1)

def endpointOK (F m p q : Nat) : Bool :=
  let (a,b) := costPair F m p q
  decide (72*a*a <= 625*F*b*b)

def rowOK (row : Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (l,h,m,p,q) := row
  let H := 2*m*(m+1)
  let (u,v) := finiteCost H
  decide (l <= h ∧ q > 0) && endpointOK l m p q && endpointOK h m p q &&
    (m == 0 || (H < l && u*q <= p*v))

-- Only fourteen rows are needed; the residual check is exact, not floating point.
theorem finite_rows : rows.all rowOK = true := by decide

-- Adjacent rows cover consecutive integers and the envelope is monotone.
def junctions : List (Nat × Nat × Nat × Nat × Nat) → Bool
  | (_,h,m,p,q) :: (l2,h2,m2,p2,q2) :: tail =>
    let (a,b) := costPair h m p q
    let (c,d) := costPair l2 m2 p2 q2
    (h+1 == l2) && (a*d <= c*b) && junctions ((l2,h2,m2,p2,q2)::tail)
  | _ => true

theorem finite_junctions : junctions rows = true := by decide

-- The quadratic bound is convex, so the two endpoints certify every
-- intervening integer, with no numerical approximation.
theorem convex_endpoint (a b C l x h : Int) (hl : l <= x)
    (hh : x <= h) (hle : (a*l+b)^2 <= C*l) (hhe : (a*h+b)^2 <= C*h) :
    (a*x+b)^2 <= C*x := by
  by_cases heq : l = h
  · have hx : x = l := by omega
    simpa [hx] using hle
  · have hpos : 0 < h-l := by omega
    have h1 := Int.mul_nonneg (show 0 <= h-x by omega) (show 0 <= C*l-(a*l+b)^2 by omega)
    have h2 := Int.mul_nonneg (show 0 <= x-l by omega) (show 0 <= C*h-(a*h+b)^2 by omega)
    have h3 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show 0 <= h-l by omega) (Int.mul_nonneg (show 0 <= h-x by omega) (show 0 <= x-l by omega))) (show 0 <= a*a by
      by_cases ha : 0 <= a
      · exact Int.mul_nonneg ha ha
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega))) (show 0 <= 1 by decide)
    have hid : (h-l)*(C*x-(a*x+b)^2) =
      (h-x)*(C*l-(a*l+b)^2)+(x-l)*(C*h-(a*h+b)^2)+(h-l)*((h-x)*(x-l))*(a*a) := by grind
    have hp : 0 <= (h-l)*(C*x-(a*x+b)^2) := by rw [hid]; simpa using Int.add_nonneg (Int.add_nonneg h1 h2) (by simpa using h3)
    by_cases hn : (a*x+b)^2 <= C*x
    · exact hn
    · have hneg : (h-l)*(C*x-(a*x+b)^2) < 0 := Int.mul_neg_of_pos_of_neg hpos (by omega)
      omega

#print axioms positive_credit
#print axioms raw_cut_bound
#print axioms contraction
#print axioms half_contraction
#print axioms large_credit
#print axioms square_child
#print axioms overshoot
#print axioms finite_rows
#print axioms finite_junctions
#print axioms convex_endpoint
end JointOffsetAgent37
