import Std

namespace DecoupledRankFiber23

-- All certificates use ordinary kernel reduction, not native_decide.
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 20000

def gridCheck (N D pn pd bn bd Pn Pd : Nat) (us : List Nat) : Bool :=
  us.length == N / 2 &&
  ((List.range (N / 2)).zip us).all (fun (j,u) =>
    0 < u && u < D &&
    (D*bn <= u*bd ||
      D^2*(pn^2*Pd*(N-j) + 2*Pn*pd^2*(N-2*j)) <= u^2*pd^2*Pd*(N-j)))

def integralCheck (N D Pn Pd Bn Bd : Nat) (us : List Nat) : Bool :=
  (Pd*Bd)^N * D^(N/2) <= (Pn*Bn)^N * (us.map (fun u => D-u)).prod

-- The correction for a selected internal close in a competing excursion.
-- This is the exact integer cross-multiplication underlying the rank bound.
theorem closeRankBound (W R e n : Nat) (h1 : 2*W+e <= 2*R)
    (h2 : 2*W+2*e <= n) : W*(n-e) <= R*(n-2*e) := by
  let t := n-2*W-2*e
  have ht : n = 2*W+2*e+t := by omega
  have ha : n-e = 2*W+e+t := by omega
  have hb : n-2*e = 2*W+t := by omega
  rw [ha,hb]
  have hc := Nat.mul_le_mul_right (2*W+t) h1
  have hd : 2*(W*(2*W+e+t)) <= (2*W+e)*(2*W+t) := by
    calc
      2*(W*(2*W+e+t)) = (2*W)*(2*W+t) + e*(2*W) := by
        simp only [Nat.mul_add, Nat.mul_assoc]
        rw [Nat.mul_comm e (2*W)]
        simp only [Nat.mul_assoc]
        omega
      _ <= (2*W+e)*(2*W+t) := by
        simp only [Nat.add_mul, Nat.mul_add]
        omega
  have he := Nat.le_trans hd hc
  rw [Nat.mul_assoc] at he
  exact Nat.le_of_mul_le_mul_left he (by decide)

-- Shifting the virtual carries by u = M-i yields exactly u zero factors.
theorem virtualCarry (M i s eps : Nat) (hi : i <= M) (he : eps <= 1) :
    2*(s+(M-i))-(2*M+eps-2*i) = 2*s-eps := by omega

theorem virtualZero (M i s eps : Nat) (hi : i <= M) (hs : s <= M-i) :
    2*s-(2*M+eps-2*i) = 0 := by omega

-- Local smoothing of capped group weights. No assumption on global group sizes.
def phi (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => phi a n * min (n+1) a

theorem capSmooth (a x y : Nat) (h : y+1 <= x) :
    phi a x * phi a (y+1) <= phi a (x+1) * phi a y := by
  simp only [phi]
  have hm : min (y+1) a <= min (x+1) a := by omega
  have hmul := Nat.mul_le_mul_left (phi a x * phi a y) hm
  simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hmul

-- Raising a rational block certificate to an arbitrary number of blocks.
theorem blockPower (sn sd v u k : Nat) (h : 2^u*sd^v <= sn^v) :
    2^(u*k)*sd^(v*k) <= sn^(v*k) := by
  have h' := Nat.pow_le_pow_left h k
  simpa only [Nat.mul_pow, ← Nat.pow_mul] using h'

def upper1 : List Nat := List.replicate 78 5500 ++ [5453, 5357, 5258, 5156, 5049, 4939, 4824, 4704, 4579, 4448, 4310, 4166, 4013, 3851, 3680, 3496, 3298, 3084, 2848, 2587, 2289, 1939]
theorem grid1 : gridCheck 200 10000 3 20 11 20 3809 10000 upper1 = true := by decide
theorem integral1 : integralCheck 200 10000 3809 10000 383 100 upper1 = true := by decide
theorem params1 :
  (2*3809*20^2*20^2*250 = 2*11*20*20*(20*250-3*250-3*20)*10000 - (11*20-3*20)^2*250*10000) ∧
  (0 < 3 ∧ 3*20 < 11*20 ∧ 11 < 20) ∧
  (0 < 3 ∧ 2*3*20 < (20-11)*250) ∧
  (0 < 3809) ∧
  (3*(11^2*20^2-3^2*20^2)*10000 <= 4*3809*20^2*20^2) ∧
  (2*20^2*250*3809 <= 3^2*3*10000*4500) ∧
  (3*8*20^2*250*3809*1 <= 3^2*3*10000*(8*4500-1)) ∧
  (3809*8*20^2 <= 2*68*10000*3^2) ∧
  (2*3809*8*20*20 <= 91*10000*3*(20-11)) ∧
  ((20-11)*250 <= 38*20*3) ∧
  (3809*20*20 <= 6*10000*3*(20-11)) ∧
  (20 <= 6*(20-11)) ∧
  (8*91 <= 71999) ∧
  (46 <= 18000) := by decide
theorem basePoly1 : 6*(36000+1)*38^46*18000^46*(36000+68)^68 <= 2^1939 := by decide
theorem baseBlock1 : 2^4*5^9 <= 7^9 ∧ 1939 <= (4500/9)*4 := by decide
theorem factorial1 : 40320*100^8*100 >= 383^8*77 := by decide
theorem growthL1 : (36000+1+8)^69*(18000+4)^46*5 <= (36000+1)^69*18000^46*7 := by decide
theorem growthH1 : (36000+2)^69*(18000+1)^46*383 <= (36000+1)^69*18000^46*8*100 := by decide
def upper2 : List Nat := List.replicate 78 5400 ++ [5393, 5297, 5196, 5093, 4985, 4873, 4756, 4634, 4507, 4373, 4233, 4085, 3929, 3764, 3588, 3398, 3194, 2972, 2727, 2452, 2135, 1754]
theorem grid2 : gridCheck 200 10000 1 8 27 50 152611 400000 upper2 = true := by decide
theorem integral2 : integralCheck 200 10000 152611 400000 377 100 upper2 = true := by decide
theorem params2 :
  (2*152611*50^2*8^2*1000 = 2*27*50*8*(8*1000-1*1000-9*8)*400000 - (27*8-1*50)^2*1000*400000) ∧
  (0 < 1 ∧ 1*50 < 27*8 ∧ 27 < 50) ∧
  (0 < 9 ∧ 2*9*50 < (50-27)*1000) ∧
  (0 < 152611) ∧
  (3*(27^2*8^2-1^2*50^2)*400000 <= 4*152611*50^2*8^2) ∧
  (2*8^2*1000*152611 <= 1^2*9*400000*10000) ∧
  (3*8*8^2*1000*152611*2 <= 1^2*9*400000*(15*10000-2)) ∧
  (152611*8*8^2 <= 2*98*400000*1^2) ∧
  (2*152611*8*8*50 <= 107*400000*1*(50-27)) ∧
  ((50-27)*1000 <= 52*50*9) ∧
  (152611*8*50 <= 7*400000*1*(50-27)) ∧
  (50 <= 7*(50-27)) ∧
  (8*107 <= 149999) ∧
  (54 <= 37500) := by decide
theorem basePoly2 : 7*(75000+1)*52^54*37500^54*(75000+98)^98 <= 2^2735 := by decide
theorem baseBlock2 : 2^2*4^7 <= 5^7 ∧ 2735 <= (10000/7)*2 := by decide
theorem factorial2 : 40320*100^8*40 >= 377^8*27 ∧ 203212800*100^15*40^2 >= 377^15*27^2 := by decide
theorem growthL2 : (75000+1+8)^99*(37500+4)^54*4 <= (75000+1)^99*37500^54*5 := by decide
theorem growthH2 : (75000+2)^99*(37500+1)^54*377 <= (75000+1)^99*37500^54*8*100 := by decide
def upper3 : List Nat := List.replicate 78 5400 ++ [5343, 5243, 5139, 5031, 4919, 4803, 4681, 4554, 4421, 4281, 4134, 3978, 3814, 3638, 3451, 3248, 3028, 2786, 2516, 2206, 1837, 1362]
theorem grid3 : gridCheck 200 10000 11 200 27 50 783107 2000000 upper3 = true := by decide
theorem integral3 : integralCheck 200 10000 783107 2000000 183 50 upper3 = true := by decide
theorem params3 :
  (2*783107*50^2*200^2*10000 = 2*27*50*200*(200*10000-11*10000-21*200)*2000000 - (27*200-11*50)^2*10000*2000000) ∧
  (0 < 11 ∧ 11*50 < 27*200 ∧ 27 < 50) ∧
  (0 < 21 ∧ 2*21*50 < (50-27)*10000) ∧
  (0 < 783107) ∧
  (3*(27^2*200^2-11^2*50^2)*2000000 <= 4*783107*50^2*200^2) ∧
  (2*200^2*10000*783107 <= 11^2*21*2000000*200000) ∧
  (3*7*200^2*10000*783107*1 <= 11^2*21*2000000*(7*200000-1)) ∧
  (783107*7*200^2 <= 2*454*2000000*11^2) ∧
  (2*783107*7*200*50 <= 217*2000000*11*(50-27)) ∧
  ((50-27)*10000 <= 220*50*21) ∧
  (783107*200*50 <= 16*2000000*11*(50-27)) ∧
  (50 <= 16*(50-27)) ∧
  (8*217 <= 2799999) ∧
  (109 <= 700000) := by decide
theorem basePoly3 : 16*(1400000+1)*220^109*700000^109*(1400000+454)^454 <= 2^12259 := by decide
theorem baseBlock3 : 2^1*20^15 <= 21^15 ∧ 12259 <= (200000/15)*1 := by decide
theorem factorial3 : 5040*50^7*1000 >= 183^7*567 := by decide
theorem growthL3 : (1400000+1+7)^455*(700000+4)^109*20 <= (1400000+1)^455*700000^109*21 := by decide
theorem growthH3 : (1400000+2)^455*(700000+1)^109*183 <= (1400000+1)^455*700000^109*7*50 := by decide
#print axioms closeRankBound
#print axioms virtualCarry
#print axioms virtualZero
#print axioms capSmooth
#print axioms blockPower
#print axioms grid1
#print axioms integral1
#print axioms params1
#print axioms basePoly1
#print axioms baseBlock1
#print axioms factorial1
#print axioms growthL1
#print axioms growthH1
#print axioms grid2
#print axioms integral2
#print axioms params2
#print axioms basePoly2
#print axioms baseBlock2
#print axioms factorial2
#print axioms growthL2
#print axioms growthH2
#print axioms grid3
#print axioms integral3
#print axioms params3
#print axioms basePoly3
#print axioms baseBlock3
#print axioms factorial3
#print axioms growthL3
#print axioms growthH3
end DecoupledRankFiber23
