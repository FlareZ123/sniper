import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace WeightedGap70

-- Literal source transform: L_a(P)(w) = sum (a)_k/k! * Delta^k P(0) * w^k.
-- At a = 1/2, (a)_k/k! = binom(2*k,k)/4^k.
-- Multiply by 4^33, a positive scale. P(x)=x^31(2x-5)^2.
def fac (n : Nat) : Nat := (List.range n).foldl (fun x i => x * (i+1)) 1
def binom (n k : Nat) : Nat := if k <= n then fac n / (fac k * fac (n-k)) else 0
def sampled (k : Nat) : Int := (Int.ofNat k)^31 * (2*(Int.ofNat k)-5)^2
def delta (k : Nat) : Int := (List.range (k+1)).foldl
  (fun s i => s + (-1 : Int)^i * Int.ofNat (binom k i) * sampled (k-i)) 0
def coef (k : Nat) : Int := 4^(33-k) * Int.ofNat (binom (2*k) k) * delta k
def coeffs : List Int := (List.range 34).map coef

-- (p+q)^33 * 4^33 L_(1/2)(P)(-p/(p+q)).
def scaledEval (p q : Int) : Int :=
  ((coeffs.reverse).foldl (fun (v, qp) c => (-p*v+c*qp, qp*(p+q))) (0,1)).1

-- All points w=-p/(p+q) are strictly in (-1,0) and strictly decrease.
def grid : List (Int × Int) := [
 (1,4611686018427387904),(193,34359738368),(235,33554432),(89,8388608),
 (131,262144),(185,65536),(37,4096),(87,4096),(85,2048),(37,512),
 (59,512),(89,512),(129,512),(181,512),(249,512),(169,256),(57,64),
 (153,128),(103,64),(35,16),(97,32),(137,32),(199,32),(19,2),(245,16),
 (27,1),(215,4),(130,1),(424,1),(2368,1),(37888,1),(8847360,1),
 (549755813888000,1)]

-- The exact source coefficients, not an independently supplied list.
theorem coefficient_endpoints : coef 0 = 0 ∧ coef 1 = 332041393326771929088 ∧ 0 < coef 33 := by decide

theorem grid_size : grid.length = 33 := by decide

theorem grid_positive : grid.all (fun x => 0 < x.1 && 0 < x.2) = true := by decide

theorem grid_order : (grid.zip (grid.drop 1)).all (fun (x,y) => x.1*y.2 < y.1*x.2) = true := by decide

theorem alternating_signs : grid.zipIdx.all (fun ((p,q),i) => 0 < (-1 : Int)^(i+1) * scaledEval p q) = true := by decide

-- The 33 sample values have 32 alternating-sign intervals inside (-1,0).
-- Combined with Q(0)=0 and degree 33, the ordinary IVT gives the exact source conclusion.
-- The real-variable IVT and degree bound are not formalized in this core-only file.
theorem source_grid_certificate : coef 0 = 0 ∧ 0 < coef 33 ∧ grid.length = 33 ∧
    grid.all (fun x => 0 < x.1 && 0 < x.2) = true ∧
    (grid.zip (grid.drop 1)).all (fun (x,y) => x.1*y.2 < y.1*x.2) = true ∧
    grid.zipIdx.all (fun ((p,q),i) => 0 < (-1 : Int)^(i+1) * scaledEval p q) = true := by
  exact ⟨coefficient_endpoints.1, coefficient_endpoints.2.2, grid_size, grid_positive, grid_order, alternating_signs⟩

#print axioms coefficient_endpoints
#print axioms grid_size
#print axioms grid_positive
#print axioms grid_order
#print axioms alternating_signs
#print axioms source_grid_certificate

-- Rational arithmetic for the middle error budget, and tail exp(4)>54.
theorem tail_taylor_bound : (List.range 10).foldl (fun s k => s + 4^k * (fac 9 / fac k)) 0 > 54 * fac 9 := by decide
theorem middle_budget : 65 + 16 + 1 < 100 := by decide

#print axioms tail_taylor_bound
#print axioms middle_budget
end WeightedGap70
