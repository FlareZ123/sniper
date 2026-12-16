import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ThetaRootSpectrumCritic

-- Coefficients of f(y)=P_Theta(4,4,5)(-y), in increasing degree.
def f : List Int := [0,44,246,690,1279,1715,1716,1287,715,286,78,13,1]

def shifted : List Int := [300239973899760,-223928981092799,76550768620446,
  -15860637122430,2218252582654,-220624688480,16000703601,
  -852599937,33127825,-915361,17073,-193,1]

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def choose (n j : Nat) : Int := if j <= n then (fact n / (fact j * fact (n-j)) : Nat) else 0

def hCoeff (j : Nat) : Int := choose 12 j - 2*choose 4 j - choose 5 j + choose 1 j + (if j=0 then 1 else 0)

theorem polynomial_expansion : (List.range 13).map (fun j => hCoeff (j+1) + hCoeff j) = f := by decide

theorem shifted_expansion : (List.range 13).map (fun j =>
  (-1 : Int)^j * (List.range 13).foldl (fun a i =>
    a + f.getD i 0 * choose i j * (15 : Int)^(i-j)) 0) = shifted := by decide

def C : Int := shifted[0]!

def scaledSums (k : Nat) : List Int := (List.range k).foldl (fun ts i =>
  let j := i+1
  let rest := (List.range (min i 12)).foldl (fun acc h =>
    let l := h+1
    acc + shifted.getD l 0 * C^h * ts.getD (j-l) 0) 0
  ts ++ [-((j : Int) * shifted.getD j 0 * C^i) - rest]) [0]

-- T_k=C^k sum_j (15+rho_j)^(-k), so this is a strict counterexample.
theorem finite_sign : 100 * (15 : Int)^50 * (scaledSums 50).getD 50 0 < -(C^50) := by decide

-- Descending signed coefficients of the monic chromatic polynomial P(x).
def chromCoeff : List Int := [1,-13,78,-286,715,-1287,1716,-1715,1279,-690,246,-44,0]

theorem chromatic_expansion : (List.range 13).map (fun j => (-1 : Int)^j * f.getD (12-j) 0) = chromCoeff := by decide

def rootPowers (k : Nat) : List Int := (List.range k).foldl (fun ps i =>
  let j := i+1
  let rest := (List.range (min i 12)).foldl (fun acc h =>
    let l := h+1
    acc + chromCoeff.getD l 0 * ps.getD (j-l) 0) 0
  ps ++ [-((j : Int) * chromCoeff.getD j 0) - rest]) [12]


def TaylorDen : Int := (4 : Int)^50 * (fact 50 : Int)
def TaylorNum : Int := (List.range 51).foldl (fun a j =>
  a + (-13 : Int)^j * (rootPowers 50).getD j 0 * (4 : Int)^(50-j) *
    (fact 50 / fact j : Nat)) 0

-- 50-term exponential sum Taylor approximation at t=13/4.
theorem taylor_upper : 1000 * TaylorNum < -103 * TaylorDen := by decide

theorem taylor_lower : 1000 * TaylorNum > -105 * TaylorDen := by decide

-- Bound |1-rho|<5/4 from sparse polynomial; compare positive integers.
theorem radius_inequality : (4 : Nat)^7*5^5 + 2*4^8*5^4 + 4^11*5 + 4^12 < 5^12 := by decide

-- n B^51/51! /(1-B/52)<1/1000, with B=117/16.
theorem taylor_tail : 1000*12*(117 : Nat)^51*(16*52) < (16 : Nat)^51*fact 51*(16*52-117) := by decide

-- n B^2/(10000-B)<1/10.
theorem large_order_error : 10*12*(117 : Nat)^2 < 16*(16*10000-117) := by decide

#print axioms polynomial_expansion
#print axioms shifted_expansion
#print axioms chromatic_expansion
#print axioms finite_sign
#print axioms taylor_upper
#print axioms taylor_lower
#print axioms radius_inequality
#print axioms taylor_tail
#print axioms large_order_error

end ThetaRootSpectrumCritic
