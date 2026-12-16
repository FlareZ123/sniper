import Std
open Lean.Grind
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MareG2Screen141

-- The G2 seven-weight trace identity.
theorem weightQuartic {K : Type} [CommRing K] (a b : K) :
    4*(2*(a^4+b^4+(a+b)^4)) = (2*(a^2+b^2+(a+b)^2))^2 := by grind

-- Scalar inequalities used after the incidence-matrix degree estimates.
theorem excludeEight (r u : Nat) (hr : r ≥ 22) (hu : u ≥ 6) :
    2*(r+2*u) ≠ 64 := by omega
theorem excludeTen (r u : Nat) (hr : r ≥ 34) (hu : u ≥ 22) :
    2*(r+2*u) ≠ 100 := by omega
theorem excludeTwelve (r u : Nat) (hr : r ≥ 48) (hu : u ≥ 48) :
    2*(r+2*u) ≠ 144 := by omega

-- The rest is exact integer arithmetic: every one of the 64 orientations
-- per tree shape fails at least one of the three quartic trace identities.
-- Each expression below is literal matrix arithmetic with zero terms omitted.

-- Shape 0: leg lengths 1, 1, 4; edges (0,1), (0,2), (0,3), (3,4), (4,5), (5,6).
def rH0 (bits : Fin 64) : Int :=
  let e0 : Int := if bits.val.testBit 0 then 1 else 0
  let e1 : Int := if bits.val.testBit 1 then 1 else 0
  let e2 : Int := if bits.val.testBit 2 then 1 else 0
  let e3 : Int := if bits.val.testBit 3 then 1 else 0
  let e4 : Int := if bits.val.testBit 4 then 1 else 0
  let e5 : Int := if bits.val.testBit 5 then 1 else 0
  let h00 : Int := (((e0 * e0) + (e1 * e1) + (e2 * e2)) - (((1-e0) * (1-e0)) + ((1-e1) * (1-e1)) + ((1-e2) * (1-e2))))
  let h04 : Int := (((e2 * (1-e3))) - (((1-e2) * e3)))
  let h11 : Int := ((((1-e0) * (1-e0))) - ((e0 * e0)))
  let h12 : Int := ((((1-e0) * (1-e1))) - ((e0 * e1)))
  let h13 : Int := ((((1-e0) * (1-e2))) - ((e0 * e2)))
  let h22 : Int := ((((1-e1) * (1-e1))) - ((e1 * e1)))
  let h23 : Int := ((((1-e1) * (1-e2))) - ((e1 * e2)))
  let h33 : Int := ((((1-e2) * (1-e2)) + (e3 * e3)) - ((e2 * e2) + ((1-e3) * (1-e3))))
  let h35 : Int := (((e3 * (1-e4))) - (((1-e3) * e4)))
  let h44 : Int := ((((1-e3) * (1-e3)) + (e4 * e4)) - ((e3 * e3) + ((1-e4) * (1-e4))))
  let h46 : Int := (((e4 * (1-e5))) - (((1-e4) * e5)))
  let h55 : Int := ((((1-e4) * (1-e4)) + (e5 * e5)) - ((e4 * e4) + ((1-e5) * (1-e5))))
  let h66 : Int := ((((1-e5) * (1-e5))) - ((e5 * e5)))
  let q00 : Int := (h00 * h00) + (h04 * h04)
  let q04 : Int := (h00 * h04) + (h04 * h44)
  let q06 : Int := (h04 * h46)
  let q11 : Int := (h11 * h11) + (h12 * h12) + (h13 * h13)
  let q12 : Int := (h11 * h12) + (h12 * h22) + (h13 * h23)
  let q13 : Int := (h11 * h13) + (h12 * h23) + (h13 * h33)
  let q15 : Int := (h13 * h35)
  let q22 : Int := (h12 * h12) + (h22 * h22) + (h23 * h23)
  let q23 : Int := (h12 * h13) + (h22 * h23) + (h23 * h33)
  let q25 : Int := (h23 * h35)
  let q33 : Int := (h13 * h13) + (h23 * h23) + (h33 * h33) + (h35 * h35)
  let q35 : Int := (h33 * h35) + (h35 * h55)
  let q44 : Int := (h04 * h04) + (h44 * h44) + (h46 * h46)
  let q46 : Int := (h44 * h46) + (h46 * h66)
  let q55 : Int := (h35 * h35) + (h55 * h55)
  let q66 : Int := (h46 * h46) + (h66 * h66)
  let t : Int := q00 + q11 + q22 + q33 + q44 + q55 + q66
  4 * ((q00 * q00) + (q11 * q11) + (q22 * q22) + (q33 * q33) + (q44 * q44) + (q55 * q55) + (q66 * q66) + (2 * (q04 * q04)) + (2 * (q06 * q06)) + (2 * (q12 * q12)) + (2 * (q13 * q13)) + (2 * (q15 * q15)) + (2 * (q23 * q23)) + (2 * (q25 * q25)) + (2 * (q35 * q35)) + (2 * (q46 * q46))) - t*t

def rSH0 (bits : Fin 64) : Int :=
  let e0 : Int := if bits.val.testBit 0 then 1 else 0
  let e1 : Int := if bits.val.testBit 1 then 1 else 0
  let e2 : Int := if bits.val.testBit 2 then 1 else 0
  let e3 : Int := if bits.val.testBit 3 then 1 else 0
  let e4 : Int := if bits.val.testBit 4 then 1 else 0
  let e5 : Int := if bits.val.testBit 5 then 1 else 0
  let h00 : Int := (((e0 * e0) + (e1 * e1) + (e2 * e2)) - (((1-e0) * (1-e0)) + ((1-e1) * (1-e1)) + ((1-e2) * (1-e2))))
  let h04 : Int := (((e2 * (1-e3))) - (((1-e2) * e3)))
  let h11 : Int := ((((1-e0) * (1-e0))) - ((e0 * e0)))
  let h12 : Int := ((((1-e0) * (1-e1))) - ((e0 * e1)))
  let h13 : Int := ((((1-e0) * (1-e2))) - ((e0 * e2)))
  let h22 : Int := ((((1-e1) * (1-e1))) - ((e1 * e1)))
  let h23 : Int := ((((1-e1) * (1-e2))) - ((e1 * e2)))
  let h33 : Int := ((((1-e2) * (1-e2)) + (e3 * e3)) - ((e2 * e2) + ((1-e3) * (1-e3))))
  let h35 : Int := (((e3 * (1-e4))) - (((1-e3) * e4)))
  let h44 : Int := ((((1-e3) * (1-e3)) + (e4 * e4)) - ((e3 * e3) + ((1-e4) * (1-e4))))
  let h46 : Int := (((e4 * (1-e5))) - (((1-e4) * e5)))
  let h55 : Int := ((((1-e4) * (1-e4)) + (e5 * e5)) - ((e4 * e4) + ((1-e5) * (1-e5))))
  let h66 : Int := ((((1-e5) * (1-e5))) - ((e5 * e5)))
  let q00 : Int := (h00 * h00) + 1 + 1 + 1 + (h04 * h04)
  let q01 : Int := h00 + h11 + h12 + h13
  let q02 : Int := h00 + h12 + h22 + h23
  let q03 : Int := h00 + h13 + h23 + h33 + h04
  let q04 : Int := (h00 * h04) + 1 + (h04 * h44)
  let q05 : Int := h35 + h04
  let q06 : Int := (h04 * h46)
  let q11 : Int := 1 + (h11 * h11) + (h12 * h12) + (h13 * h13)
  let q12 : Int := 1 + (h11 * h12) + (h12 * h22) + (h13 * h23)
  let q13 : Int := 1 + (h11 * h13) + (h12 * h23) + (h13 * h33)
  let q14 : Int := h04 + h13
  let q15 : Int := (h13 * h35)
  let q22 : Int := 1 + (h12 * h12) + (h22 * h22) + (h23 * h23)
  let q23 : Int := 1 + (h12 * h13) + (h22 * h23) + (h23 * h33)
  let q24 : Int := h04 + h23
  let q25 : Int := (h23 * h35)
  let q33 : Int := 1 + (h13 * h13) + (h23 * h23) + (h33 * h33) + 1 + (h35 * h35)
  let q34 : Int := h04 + h33 + h44 + h35
  let q35 : Int := (h33 * h35) + 1 + (h35 * h55)
  let q36 : Int := h46 + h35
  let q44 : Int := (h04 * h04) + 1 + (h44 * h44) + 1 + (h46 * h46)
  let q45 : Int := h35 + h44 + h55 + h46
  let q46 : Int := (h44 * h46) + 1 + (h46 * h66)
  let q55 : Int := (h35 * h35) + 1 + (h55 * h55) + 1
  let q56 : Int := h46 + h55 + h66
  let q66 : Int := (h46 * h46) + 1 + (h66 * h66)
  let t : Int := q00 + q11 + q22 + q33 + q44 + q55 + q66
  4 * ((q00 * q00) + (q11 * q11) + (q22 * q22) + (q33 * q33) + (q44 * q44) + (q55 * q55) + (q66 * q66) + (2 * (q01 * q01)) + (2 * (q02 * q02)) + (2 * (q03 * q03)) + (2 * (q04 * q04)) + (2 * (q05 * q05)) + (2 * (q06 * q06)) + (2 * (q12 * q12)) + (2 * (q13 * q13)) + (2 * (q14 * q14)) + (2 * (q15 * q15)) + (2 * (q23 * q23)) + (2 * (q24 * q24)) + (2 * (q25 * q25)) + (2 * (q34 * q34)) + (2 * (q35 * q35)) + (2 * (q36 * q36)) + (2 * (q45 * q45)) + (2 * (q46 * q46)) + (2 * (q56 * q56))) - t*t

theorem noOrientation0 : ∀ b : Fin 64, rH0 b ≠ 0 ∨ rSH0 b ≠ 0 := by decide

-- Shape 1: leg lengths 1, 2, 3; edges (0,1), (0,2), (2,3), (0,4), (4,5), (5,6).
def rH1 (bits : Fin 64) : Int :=
  let e0 : Int := if bits.val.testBit 0 then 1 else 0
  let e1 : Int := if bits.val.testBit 1 then 1 else 0
  let e2 : Int := if bits.val.testBit 2 then 1 else 0
  let e3 : Int := if bits.val.testBit 3 then 1 else 0
  let e4 : Int := if bits.val.testBit 4 then 1 else 0
  let e5 : Int := if bits.val.testBit 5 then 1 else 0
  let h00 : Int := (((e0 * e0) + (e1 * e1) + (e3 * e3)) - (((1-e0) * (1-e0)) + ((1-e1) * (1-e1)) + ((1-e3) * (1-e3))))
  let h03 : Int := (((e1 * (1-e2))) - (((1-e1) * e2)))
  let h05 : Int := (((e3 * (1-e4))) - (((1-e3) * e4)))
  let h11 : Int := ((((1-e0) * (1-e0))) - ((e0 * e0)))
  let h12 : Int := ((((1-e0) * (1-e1))) - ((e0 * e1)))
  let h14 : Int := ((((1-e0) * (1-e3))) - ((e0 * e3)))
  let h22 : Int := ((((1-e1) * (1-e1)) + (e2 * e2)) - ((e1 * e1) + ((1-e2) * (1-e2))))
  let h24 : Int := ((((1-e1) * (1-e3))) - ((e1 * e3)))
  let h33 : Int := ((((1-e2) * (1-e2))) - ((e2 * e2)))
  let h44 : Int := ((((1-e3) * (1-e3)) + (e4 * e4)) - ((e3 * e3) + ((1-e4) * (1-e4))))
  let h46 : Int := (((e4 * (1-e5))) - (((1-e4) * e5)))
  let h55 : Int := ((((1-e4) * (1-e4)) + (e5 * e5)) - ((e4 * e4) + ((1-e5) * (1-e5))))
  let h66 : Int := ((((1-e5) * (1-e5))) - ((e5 * e5)))
  let q00 : Int := (h00 * h00) + (h03 * h03) + (h05 * h05)
  let q03 : Int := (h00 * h03) + (h03 * h33)
  let q05 : Int := (h00 * h05) + (h05 * h55)
  let q11 : Int := (h11 * h11) + (h12 * h12) + (h14 * h14)
  let q12 : Int := (h11 * h12) + (h12 * h22) + (h14 * h24)
  let q14 : Int := (h11 * h14) + (h12 * h24) + (h14 * h44)
  let q16 : Int := (h14 * h46)
  let q22 : Int := (h12 * h12) + (h22 * h22) + (h24 * h24)
  let q24 : Int := (h12 * h14) + (h22 * h24) + (h24 * h44)
  let q26 : Int := (h24 * h46)
  let q33 : Int := (h03 * h03) + (h33 * h33)
  let q35 : Int := (h03 * h05)
  let q44 : Int := (h14 * h14) + (h24 * h24) + (h44 * h44) + (h46 * h46)
  let q46 : Int := (h44 * h46) + (h46 * h66)
  let q55 : Int := (h05 * h05) + (h55 * h55)
  let q66 : Int := (h46 * h46) + (h66 * h66)
  let t : Int := q00 + q11 + q22 + q33 + q44 + q55 + q66
  4 * ((q00 * q00) + (q11 * q11) + (q22 * q22) + (q33 * q33) + (q44 * q44) + (q55 * q55) + (q66 * q66) + (2 * (q03 * q03)) + (2 * (q05 * q05)) + (2 * (q12 * q12)) + (2 * (q14 * q14)) + (2 * (q16 * q16)) + (2 * (q24 * q24)) + (2 * (q26 * q26)) + (2 * (q35 * q35)) + (2 * (q46 * q46))) - t*t

def rSH1 (bits : Fin 64) : Int :=
  let e0 : Int := if bits.val.testBit 0 then 1 else 0
  let e1 : Int := if bits.val.testBit 1 then 1 else 0
  let e2 : Int := if bits.val.testBit 2 then 1 else 0
  let e3 : Int := if bits.val.testBit 3 then 1 else 0
  let e4 : Int := if bits.val.testBit 4 then 1 else 0
  let e5 : Int := if bits.val.testBit 5 then 1 else 0
  let h00 : Int := (((e0 * e0) + (e1 * e1) + (e3 * e3)) - (((1-e0) * (1-e0)) + ((1-e1) * (1-e1)) + ((1-e3) * (1-e3))))
  let h03 : Int := (((e1 * (1-e2))) - (((1-e1) * e2)))
  let h05 : Int := (((e3 * (1-e4))) - (((1-e3) * e4)))
  let h11 : Int := ((((1-e0) * (1-e0))) - ((e0 * e0)))
  let h12 : Int := ((((1-e0) * (1-e1))) - ((e0 * e1)))
  let h14 : Int := ((((1-e0) * (1-e3))) - ((e0 * e3)))
  let h22 : Int := ((((1-e1) * (1-e1)) + (e2 * e2)) - ((e1 * e1) + ((1-e2) * (1-e2))))
  let h24 : Int := ((((1-e1) * (1-e3))) - ((e1 * e3)))
  let h33 : Int := ((((1-e2) * (1-e2))) - ((e2 * e2)))
  let h44 : Int := ((((1-e3) * (1-e3)) + (e4 * e4)) - ((e3 * e3) + ((1-e4) * (1-e4))))
  let h46 : Int := (((e4 * (1-e5))) - (((1-e4) * e5)))
  let h55 : Int := ((((1-e4) * (1-e4)) + (e5 * e5)) - ((e4 * e4) + ((1-e5) * (1-e5))))
  let h66 : Int := ((((1-e5) * (1-e5))) - ((e5 * e5)))
  let q00 : Int := (h00 * h00) + 1 + 1 + (h03 * h03) + 1 + (h05 * h05)
  let q01 : Int := h00 + h11 + h12 + h14
  let q02 : Int := h00 + h12 + h22 + h03 + h24
  let q03 : Int := (h00 * h03) + 1 + (h03 * h33)
  let q04 : Int := h00 + h14 + h24 + h44 + h05
  let q05 : Int := (h00 * h05) + 1 + (h05 * h55)
  let q06 : Int := h46 + h05
  let q11 : Int := 1 + (h11 * h11) + (h12 * h12) + (h14 * h14)
  let q12 : Int := 1 + (h11 * h12) + (h12 * h22) + (h14 * h24)
  let q13 : Int := h03 + h12
  let q14 : Int := 1 + (h11 * h14) + (h12 * h24) + (h14 * h44)
  let q15 : Int := h05 + h14
  let q16 : Int := (h14 * h46)
  let q22 : Int := 1 + (h12 * h12) + (h22 * h22) + 1 + (h24 * h24)
  let q23 : Int := h03 + h22 + h33
  let q24 : Int := 1 + (h12 * h14) + (h22 * h24) + (h24 * h44)
  let q25 : Int := h05 + h24
  let q26 : Int := (h24 * h46)
  let q33 : Int := (h03 * h03) + 1 + (h33 * h33)
  let q34 : Int := h03 + h24
  let q35 : Int := (h03 * h05)
  let q44 : Int := 1 + (h14 * h14) + (h24 * h24) + (h44 * h44) + 1 + (h46 * h46)
  let q45 : Int := h05 + h44 + h55 + h46
  let q46 : Int := (h44 * h46) + 1 + (h46 * h66)
  let q55 : Int := (h05 * h05) + 1 + (h55 * h55) + 1
  let q56 : Int := h46 + h55 + h66
  let q66 : Int := (h46 * h46) + 1 + (h66 * h66)
  let t : Int := q00 + q11 + q22 + q33 + q44 + q55 + q66
  4 * ((q00 * q00) + (q11 * q11) + (q22 * q22) + (q33 * q33) + (q44 * q44) + (q55 * q55) + (q66 * q66) + (2 * (q01 * q01)) + (2 * (q02 * q02)) + (2 * (q03 * q03)) + (2 * (q04 * q04)) + (2 * (q05 * q05)) + (2 * (q06 * q06)) + (2 * (q12 * q12)) + (2 * (q13 * q13)) + (2 * (q14 * q14)) + (2 * (q15 * q15)) + (2 * (q16 * q16)) + (2 * (q23 * q23)) + (2 * (q24 * q24)) + (2 * (q25 * q25)) + (2 * (q26 * q26)) + (2 * (q34 * q34)) + (2 * (q35 * q35)) + (2 * (q45 * q45)) + (2 * (q46 * q46)) + (2 * (q56 * q56))) - t*t

def rT1 (bits : Fin 64) : Int :=
  let e0 : Int := if bits.val.testBit 0 then 1 else 0
  let e1 : Int := if bits.val.testBit 1 then 1 else 0
  let e2 : Int := if bits.val.testBit 2 then 1 else 0
  let e3 : Int := if bits.val.testBit 3 then 1 else 0
  let e4 : Int := if bits.val.testBit 4 then 1 else 0
  let e5 : Int := if bits.val.testBit 5 then 1 else 0
  let h00 : Int := (((e0 * e0) + (e1 * e1) + (e3 * e3)) - (((1-e0) * (1-e0)) + ((1-e1) * (1-e1)) + ((1-e3) * (1-e3))))
  let h03 : Int := (((e1 * (1-e2))) - (((1-e1) * e2)))
  let h05 : Int := (((e3 * (1-e4))) - (((1-e3) * e4)))
  let h11 : Int := ((((1-e0) * (1-e0))) - ((e0 * e0)))
  let h12 : Int := ((((1-e0) * (1-e1))) - ((e0 * e1)))
  let h14 : Int := ((((1-e0) * (1-e3))) - ((e0 * e3)))
  let h22 : Int := ((((1-e1) * (1-e1)) + (e2 * e2)) - ((e1 * e1) + ((1-e2) * (1-e2))))
  let h24 : Int := ((((1-e1) * (1-e3))) - ((e1 * e3)))
  let h33 : Int := ((((1-e2) * (1-e2))) - ((e2 * e2)))
  let h44 : Int := ((((1-e3) * (1-e3)) + (e4 * e4)) - ((e3 * e3) + ((1-e4) * (1-e4))))
  let h46 : Int := (((e4 * (1-e5))) - (((1-e4) * e5)))
  let h55 : Int := ((((1-e4) * (1-e4)) + (e5 * e5)) - ((e4 * e4) + ((1-e5) * (1-e5))))
  let h66 : Int := ((((1-e5) * (1-e5))) - ((e5 * e5)))
  let k01 : Int := (e0 - (1-e0))
  let k02 : Int := (e1 - (1-e1))
  let k04 : Int := (e3 - (1-e3))
  let k10 : Int := ((1-e0) - e0)
  let k20 : Int := ((1-e1) - e1)
  let k23 : Int := (e2 - (1-e2))
  let k32 : Int := ((1-e2) - e2)
  let k40 : Int := ((1-e3) - e3)
  let k45 : Int := (e4 - (1-e4))
  let k54 : Int := ((1-e4) - e4)
  let k56 : Int := (e5 - (1-e5))
  let k65 : Int := ((1-e5) - e5)
  let a00 : Int := h00
  let a01 : Int := (((k01 * h11) + (k02 * h12) + (k04 * h14)) - ((h00 * k01)))
  let a02 : Int := (((k01 * h12) + (k02 * h22) + (k04 * h24)) - ((h00 * k02) + (h03 * k32)))
  let a03 : Int := h03
  let a04 : Int := (((k01 * h14) + (k02 * h24) + (k04 * h44)) - ((h00 * k04) + (h05 * k54)))
  let a05 : Int := h05
  let a06 : Int := (((k04 * h46)) - ((h05 * k56)))
  let a11 : Int := h11
  let a12 : Int := h12
  let a13 : Int := (((k10 * h03)) - ((h12 * k23)))
  let a14 : Int := h14
  let a15 : Int := (((k10 * h05)) - ((h14 * k45)))
  let a22 : Int := h22
  let a23 : Int := (((k20 * h03) + (k23 * h33)) - ((h22 * k23)))
  let a24 : Int := h24
  let a25 : Int := (((k20 * h05)) - ((h24 * k45)))
  let a33 : Int := h33
  let a34 : Int := (((k32 * h24)) - ((h03 * k04)))
  let a44 : Int := h44
  let a45 : Int := (((k40 * h05) + (k45 * h55)) - ((h44 * k45) + (h46 * k65)))
  let a46 : Int := h46
  let a55 : Int := h55
  let a56 : Int := (((k54 * h46) + (k56 * h66)) - ((h55 * k56)))
  let a66 : Int := h66
  let q00 : Int := (a00 * a00) + (a01 * a01) + (a02 * a02) + (a03 * a03) + (a04 * a04) + (a05 * a05) + (a06 * a06)
  let q01 : Int := (a00 * a01) + (a01 * a11) + (a02 * a12) + (a03 * a13) + (a04 * a14) + (a05 * a15)
  let q02 : Int := (a00 * a02) + (a01 * a12) + (a02 * a22) + (a03 * a23) + (a04 * a24) + (a05 * a25)
  let q03 : Int := (a00 * a03) + (a01 * a13) + (a02 * a23) + (a03 * a33) + (a04 * a34)
  let q04 : Int := (a00 * a04) + (a01 * a14) + (a02 * a24) + (a03 * a34) + (a04 * a44) + (a05 * a45) + (a06 * a46)
  let q05 : Int := (a00 * a05) + (a01 * a15) + (a02 * a25) + (a04 * a45) + (a05 * a55) + (a06 * a56)
  let q06 : Int := (a00 * a06) + (a04 * a46) + (a05 * a56) + (a06 * a66)
  let q11 : Int := (a01 * a01) + (a11 * a11) + (a12 * a12) + (a13 * a13) + (a14 * a14) + (a15 * a15)
  let q12 : Int := (a01 * a02) + (a11 * a12) + (a12 * a22) + (a13 * a23) + (a14 * a24) + (a15 * a25)
  let q13 : Int := (a01 * a03) + (a11 * a13) + (a12 * a23) + (a13 * a33) + (a14 * a34)
  let q14 : Int := (a01 * a04) + (a11 * a14) + (a12 * a24) + (a13 * a34) + (a14 * a44) + (a15 * a45)
  let q15 : Int := (a01 * a05) + (a11 * a15) + (a12 * a25) + (a14 * a45) + (a15 * a55)
  let q16 : Int := (a01 * a06) + (a14 * a46) + (a15 * a56)
  let q22 : Int := (a02 * a02) + (a12 * a12) + (a22 * a22) + (a23 * a23) + (a24 * a24) + (a25 * a25)
  let q23 : Int := (a02 * a03) + (a12 * a13) + (a22 * a23) + (a23 * a33) + (a24 * a34)
  let q24 : Int := (a02 * a04) + (a12 * a14) + (a22 * a24) + (a23 * a34) + (a24 * a44) + (a25 * a45)
  let q25 : Int := (a02 * a05) + (a12 * a15) + (a22 * a25) + (a24 * a45) + (a25 * a55)
  let q26 : Int := (a02 * a06) + (a24 * a46) + (a25 * a56)
  let q33 : Int := (a03 * a03) + (a13 * a13) + (a23 * a23) + (a33 * a33) + (a34 * a34)
  let q34 : Int := (a03 * a04) + (a13 * a14) + (a23 * a24) + (a33 * a34) + (a34 * a44)
  let q35 : Int := (a03 * a05) + (a13 * a15) + (a23 * a25) + (a34 * a45)
  let q36 : Int := (a03 * a06) + (a34 * a46)
  let q44 : Int := (a04 * a04) + (a14 * a14) + (a24 * a24) + (a34 * a34) + (a44 * a44) + (a45 * a45) + (a46 * a46)
  let q45 : Int := (a04 * a05) + (a14 * a15) + (a24 * a25) + (a44 * a45) + (a45 * a55) + (a46 * a56)
  let q46 : Int := (a04 * a06) + (a44 * a46) + (a45 * a56) + (a46 * a66)
  let q55 : Int := (a05 * a05) + (a15 * a15) + (a25 * a25) + (a45 * a45) + (a55 * a55) + (a56 * a56)
  let q56 : Int := (a05 * a06) + (a45 * a46) + (a55 * a56) + (a56 * a66)
  let q66 : Int := (a06 * a06) + (a46 * a46) + (a56 * a56) + (a66 * a66)
  let t : Int := q00 + q11 + q22 + q33 + q44 + q55 + q66
  4 * ((q00 * q00) + (q11 * q11) + (q22 * q22) + (q33 * q33) + (q44 * q44) + (q55 * q55) + (q66 * q66) + (2 * (q01 * q01)) + (2 * (q02 * q02)) + (2 * (q03 * q03)) + (2 * (q04 * q04)) + (2 * (q05 * q05)) + (2 * (q06 * q06)) + (2 * (q12 * q12)) + (2 * (q13 * q13)) + (2 * (q14 * q14)) + (2 * (q15 * q15)) + (2 * (q16 * q16)) + (2 * (q23 * q23)) + (2 * (q24 * q24)) + (2 * (q25 * q25)) + (2 * (q26 * q26)) + (2 * (q34 * q34)) + (2 * (q35 * q35)) + (2 * (q36 * q36)) + (2 * (q45 * q45)) + (2 * (q46 * q46)) + (2 * (q56 * q56))) - t*t

theorem noOrientation1 : ∀ b : Fin 64, rH1 b ≠ 0 ∨ rSH1 b ≠ 0 ∨ rT1 b ≠ 0 := by decide

-- Shape 2: leg lengths 2, 2, 2; edges (0,1), (1,2), (0,3), (3,4), (0,5), (5,6).
def rH2 (bits : Fin 64) : Int :=
  let e0 : Int := if bits.val.testBit 0 then 1 else 0
  let e1 : Int := if bits.val.testBit 1 then 1 else 0
  let e2 : Int := if bits.val.testBit 2 then 1 else 0
  let e3 : Int := if bits.val.testBit 3 then 1 else 0
  let e4 : Int := if bits.val.testBit 4 then 1 else 0
  let e5 : Int := if bits.val.testBit 5 then 1 else 0
  let h00 : Int := (((e0 * e0) + (e2 * e2) + (e4 * e4)) - (((1-e0) * (1-e0)) + ((1-e2) * (1-e2)) + ((1-e4) * (1-e4))))
  let h02 : Int := (((e0 * (1-e1))) - (((1-e0) * e1)))
  let h04 : Int := (((e2 * (1-e3))) - (((1-e2) * e3)))
  let h06 : Int := (((e4 * (1-e5))) - (((1-e4) * e5)))
  let h11 : Int := ((((1-e0) * (1-e0)) + (e1 * e1)) - ((e0 * e0) + ((1-e1) * (1-e1))))
  let h13 : Int := ((((1-e0) * (1-e2))) - ((e0 * e2)))
  let h15 : Int := ((((1-e0) * (1-e4))) - ((e0 * e4)))
  let h22 : Int := ((((1-e1) * (1-e1))) - ((e1 * e1)))
  let h33 : Int := ((((1-e2) * (1-e2)) + (e3 * e3)) - ((e2 * e2) + ((1-e3) * (1-e3))))
  let h35 : Int := ((((1-e2) * (1-e4))) - ((e2 * e4)))
  let h44 : Int := ((((1-e3) * (1-e3))) - ((e3 * e3)))
  let h55 : Int := ((((1-e4) * (1-e4)) + (e5 * e5)) - ((e4 * e4) + ((1-e5) * (1-e5))))
  let h66 : Int := ((((1-e5) * (1-e5))) - ((e5 * e5)))
  let q00 : Int := (h00 * h00) + (h02 * h02) + (h04 * h04) + (h06 * h06)
  let q02 : Int := (h00 * h02) + (h02 * h22)
  let q04 : Int := (h00 * h04) + (h04 * h44)
  let q06 : Int := (h00 * h06) + (h06 * h66)
  let q11 : Int := (h11 * h11) + (h13 * h13) + (h15 * h15)
  let q13 : Int := (h11 * h13) + (h13 * h33) + (h15 * h35)
  let q15 : Int := (h11 * h15) + (h13 * h35) + (h15 * h55)
  let q22 : Int := (h02 * h02) + (h22 * h22)
  let q24 : Int := (h02 * h04)
  let q26 : Int := (h02 * h06)
  let q33 : Int := (h13 * h13) + (h33 * h33) + (h35 * h35)
  let q35 : Int := (h13 * h15) + (h33 * h35) + (h35 * h55)
  let q44 : Int := (h04 * h04) + (h44 * h44)
  let q46 : Int := (h04 * h06)
  let q55 : Int := (h15 * h15) + (h35 * h35) + (h55 * h55)
  let q66 : Int := (h06 * h06) + (h66 * h66)
  let t : Int := q00 + q11 + q22 + q33 + q44 + q55 + q66
  4 * ((q00 * q00) + (q11 * q11) + (q22 * q22) + (q33 * q33) + (q44 * q44) + (q55 * q55) + (q66 * q66) + (2 * (q02 * q02)) + (2 * (q04 * q04)) + (2 * (q06 * q06)) + (2 * (q13 * q13)) + (2 * (q15 * q15)) + (2 * (q24 * q24)) + (2 * (q26 * q26)) + (2 * (q35 * q35)) + (2 * (q46 * q46))) - t*t

def rSH2 (bits : Fin 64) : Int :=
  let e0 : Int := if bits.val.testBit 0 then 1 else 0
  let e1 : Int := if bits.val.testBit 1 then 1 else 0
  let e2 : Int := if bits.val.testBit 2 then 1 else 0
  let e3 : Int := if bits.val.testBit 3 then 1 else 0
  let e4 : Int := if bits.val.testBit 4 then 1 else 0
  let e5 : Int := if bits.val.testBit 5 then 1 else 0
  let h00 : Int := (((e0 * e0) + (e2 * e2) + (e4 * e4)) - (((1-e0) * (1-e0)) + ((1-e2) * (1-e2)) + ((1-e4) * (1-e4))))
  let h02 : Int := (((e0 * (1-e1))) - (((1-e0) * e1)))
  let h04 : Int := (((e2 * (1-e3))) - (((1-e2) * e3)))
  let h06 : Int := (((e4 * (1-e5))) - (((1-e4) * e5)))
  let h11 : Int := ((((1-e0) * (1-e0)) + (e1 * e1)) - ((e0 * e0) + ((1-e1) * (1-e1))))
  let h13 : Int := ((((1-e0) * (1-e2))) - ((e0 * e2)))
  let h15 : Int := ((((1-e0) * (1-e4))) - ((e0 * e4)))
  let h22 : Int := ((((1-e1) * (1-e1))) - ((e1 * e1)))
  let h33 : Int := ((((1-e2) * (1-e2)) + (e3 * e3)) - ((e2 * e2) + ((1-e3) * (1-e3))))
  let h35 : Int := ((((1-e2) * (1-e4))) - ((e2 * e4)))
  let h44 : Int := ((((1-e3) * (1-e3))) - ((e3 * e3)))
  let h55 : Int := ((((1-e4) * (1-e4)) + (e5 * e5)) - ((e4 * e4) + ((1-e5) * (1-e5))))
  let h66 : Int := ((((1-e5) * (1-e5))) - ((e5 * e5)))
  let q00 : Int := (h00 * h00) + 1 + (h02 * h02) + 1 + (h04 * h04) + 1 + (h06 * h06)
  let q01 : Int := h00 + h11 + h02 + h13 + h15
  let q02 : Int := (h00 * h02) + 1 + (h02 * h22)
  let q03 : Int := h00 + h13 + h33 + h04 + h35
  let q04 : Int := (h00 * h04) + 1 + (h04 * h44)
  let q05 : Int := h00 + h15 + h35 + h55 + h06
  let q06 : Int := (h00 * h06) + 1 + (h06 * h66)
  let q11 : Int := 1 + (h11 * h11) + 1 + (h13 * h13) + (h15 * h15)
  let q12 : Int := h02 + h11 + h22
  let q13 : Int := 1 + (h11 * h13) + (h13 * h33) + (h15 * h35)
  let q14 : Int := h04 + h13
  let q15 : Int := 1 + (h11 * h15) + (h13 * h35) + (h15 * h55)
  let q16 : Int := h06 + h15
  let q22 : Int := (h02 * h02) + 1 + (h22 * h22)
  let q23 : Int := h02 + h13
  let q24 : Int := (h02 * h04)
  let q25 : Int := h02 + h15
  let q26 : Int := (h02 * h06)
  let q33 : Int := 1 + (h13 * h13) + (h33 * h33) + 1 + (h35 * h35)
  let q34 : Int := h04 + h33 + h44
  let q35 : Int := 1 + (h13 * h15) + (h33 * h35) + (h35 * h55)
  let q36 : Int := h06 + h35
  let q44 : Int := (h04 * h04) + 1 + (h44 * h44)
  let q45 : Int := h04 + h35
  let q46 : Int := (h04 * h06)
  let q55 : Int := 1 + (h15 * h15) + (h35 * h35) + (h55 * h55) + 1
  let q56 : Int := h06 + h55 + h66
  let q66 : Int := (h06 * h06) + 1 + (h66 * h66)
  let t : Int := q00 + q11 + q22 + q33 + q44 + q55 + q66
  4 * ((q00 * q00) + (q11 * q11) + (q22 * q22) + (q33 * q33) + (q44 * q44) + (q55 * q55) + (q66 * q66) + (2 * (q01 * q01)) + (2 * (q02 * q02)) + (2 * (q03 * q03)) + (2 * (q04 * q04)) + (2 * (q05 * q05)) + (2 * (q06 * q06)) + (2 * (q12 * q12)) + (2 * (q13 * q13)) + (2 * (q14 * q14)) + (2 * (q15 * q15)) + (2 * (q16 * q16)) + (2 * (q23 * q23)) + (2 * (q24 * q24)) + (2 * (q25 * q25)) + (2 * (q26 * q26)) + (2 * (q34 * q34)) + (2 * (q35 * q35)) + (2 * (q36 * q36)) + (2 * (q45 * q45)) + (2 * (q46 * q46)) + (2 * (q56 * q56))) - t*t

theorem noOrientation2 : ∀ b : Fin 64, rH2 b ≠ 0 ∨ rSH2 b ≠ 0 := by decide

#print axioms weightQuartic
#print axioms excludeEight
#print axioms excludeTen
#print axioms excludeTwelve
#print axioms noOrientation0
#print axioms noOrientation1
#print axioms noOrientation2
end MareG2Screen141
