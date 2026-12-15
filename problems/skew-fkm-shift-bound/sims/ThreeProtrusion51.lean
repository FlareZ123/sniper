import Std

namespace ThreeProtrusion51

-- Clearing the common denominator D of the cubic quotient.
theorem group_cubic (D U V W L t : Int) :
    (t+L-1)*(D*t*t*t+U*t*t+V*t+W) -
      (t-1)*(D*(t-1)*(t-1)*(t-1)+U*(t-1)*(t-1)+V*(t-1)+W) =
      (L+3)*D*t*t*t + ((L+2)*U-6*D)*t*t +
      ((L+1)*V-3*U+4*D)*t + L*W+U-V-D := by grind

-- Cubic endpoint basis, with no division and arbitrary integer coefficients.
theorem cubic_endpoints (D U V W K t : Int) :
    K*K*K*(D*t*t*t+U*t*t+V*t+W) =
      W*(t+K)*(t+K)*(t+K) + (K*V-3*W)*t*(t+K)*(t+K) +
      (K*K*U-2*K*V+3*W)*t*t*(t+K) +
      (K*K*K*D-K*K*U+K*V-W)*t*t*t := by grind

theorem thin_growth_constants :
    (12:Nat)^7 < 2*11^7 ∧ 8*9^8 < 27*8^8 := by decide

theorem thick_reserve_constant : (2:Nat)*5^4 < 5*16*2^4 := by decide

theorem thin_reserve_constant : (2:Nat)*5^4 < 20*4*2^4 := by decide

-- The exact cubic patch coefficient vector (constant through leading).
abbrev Word := Nat × Nat × Nat × Nat
-- (coefficient, shift1, shift2, shift3)
def coeffs (w : Word) : Nat × Nat × Nat × Nat :=
  let (m,a,b,c) := w
  (m*a*b*c, m*(a*b+a*c+b*c), m*(a+b+c),m)

def add4 (x y : Nat × Nat × Nat × Nat) : Nat × Nat × Nat × Nat :=
  let (a,b,c,d) := x
  let (e,f,g,h) := y
  (a+e,b+f,c+g,d+h)

def patch (K : Nat) (ws : List Word) (target : Nat × Nat × Nat × Nat) : Bool :=
  ws.all (fun (_,a,b,c) => a<=K && b<=K && c<=K) &&
    decide (ws.foldl (fun x w => add4 x (coeffs w)) (0,0,0,0) = target)

theorem p022 : patch 3 [(3,0,0,3),(7,0,1,1),(1,0,1,3),(2,1,1,2),(1,1,2,2)] (8,28,40,14) = true := by decide

theorem p023 : patch 4 [(1,0,0,3),(12,0,0,4),(5,0,2,3),(4,0,2,4),(16,1,1,1),(2,1,1,4),(8,1,3,4)] (120,280,224,48) = true := by decide

theorem p024 : patch 5 [(36,1,1,1),(1,1,1,2),(110,1,1,5),(6,1,5,5),(1,2,2,3),(11,2,3,5)] (1080,1890,1065,165) = true := by decide

theorem p032 : patch 3 [(38,0,1,1),(16,0,2,2),(2,0,3,3),(64,1,1,1)] (64,312,344,120) = true := by decide

theorem p122 : patch 2 [(2,0,0,0),(8,0,1,2),(2,1,1,1),(2,2,2,2)] (18,46,42,14) = true := by decide

theorem p123_p232 : patch 3 [(1,0,2,3),(12,1,1,1),(11,1,1,3),(1,1,2,2),(14,2,2,2),(2,2,3,3),(1,3,3,3)] (224,364,210,42) = true := by decide

theorem p322 : patch 2 [(12,0,0,0),(4,0,0,1),(13,0,1,1),(6,1,1,1)] (6,31,48,35) = true := by decide

theorem p323 : patch 3 [(82,0,0,1),(59,0,1,1),(13,0,3,3),(1,1,1,1),(7,1,3,3)] (64,284,330,162) = true := by decide

theorem p324 : patch 4 [(1,0,0,3),(32,0,0,4),(580,0,1,1),(1,0,1,2),(54,0,4,4),(25,2,3,3)] (450,1971,1926,693) = true := by decide

theorem p422 : patch 2 [(1,0,0,0),(8,0,0,1),(8,0,1,2),(2,1,1,1),(1,1,1,2),(1,2,2,2)] (12,39,48,21) = true := by decide

theorem p423 : patch 3 [(28,0,1,2),(28,1,1,1),(28,1,1,3)] (112,336,308,84) = true := by decide

#print axioms group_cubic
#print axioms cubic_endpoints
#print axioms thin_growth_constants
#print axioms thick_reserve_constant
#print axioms thin_reserve_constant
#print axioms p022
#print axioms p023
#print axioms p024
#print axioms p032
#print axioms p122
#print axioms p123_p232
#print axioms p322
#print axioms p323
#print axioms p324
#print axioms p422
#print axioms p423

end ThreeProtrusion51
