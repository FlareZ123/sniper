import Std

/- Exact finite certificate for the Sturm--Stieltjes order-three theorem.
   Only arithmetic checks are formalized here; the analytic argument is in the manuscript. -/
namespace FiskOrderThree92
set_option maxRecDepth 200000
set_option maxHeartbeats 0

def scale : Nat := 1000000

def fLower (a b : Nat) : Nat :=
  let A := a^4
  let B := b^4
  scale * A * (3*B-A) * B / (A+B)^3

def gUpper (a b : Nat) : Nat :=
  let A := a^4
  let B := b^4
  let D := (A+B)^3
  (scale * A * (A-3*B) * B + D-1) / D

def boxSum (i k : Nat) : Nat :=
  (List.range 31).foldl (fun s j =>
    let b := (i+1)*(400+5*j*(k+1))
    if 10*b <= 13*40000 then
      s + min (fLower (i*(100+j*k)) 10000) (fLower b 40000)
    else s) 0

def boxOK (i k : Nat) : Bool :=
  decide (boxSum i k * i*k > 670000000+56000*i*k)

def rowOK (i : Nat) : Bool := (List.range 20).all (fun k => boxOK i (k+45))

def lowerIntegral : Nat := (List.range 750).foldl (fun s k =>
  let i := k+300
  s+min (fLower i 1000) (fLower (i+1) 1000)) 0

def upperIntegral : Nat := (List.range 1340).foldl (fun s k =>
  let i := k+260
  s+(if i == 332 then 56000 else max (gUpper i 200) (gUpper (i+1) 200))) 0

-- All natural number arithmetic is evaluated by the kernel, not native_decide.
theorem lowerIntegral_exact : lowerIntegral = 180405420 := by decide
theorem upperIntegral_exact : upperIntegral = 13154539 := by decide
theorem integral_bounds : 180405420 > 179000000 ∧
  (13154539*1536+200000000)*1000 < 67*200000000*1536 := by decide

-- The root interval and every scalar estimate used in the proof.
theorem scalar_bounds :
  3605^2 < 13*1000^2 ∧ 13*1000^2 < 3606^2 ∧
  395*2606*1000*50 < 19*1394^3 ∧
  7606*4606*1000*125 < 7*8605^3 ∧
  13^4 < 3*10^4 ∧ 3*289^2 > 500^2 ∧
  (3:Nat)*20^2*500*288 > 3*21^2*289*288+3*5*20^2*500+20^2*500*288 ∧
  (1:Nat)*100*206^2*32*25 > 13^2*4800*32*25+5*100*206^2*25+16*100*206^2*32 ∧
  7^2 > 3*4^2 ∧
  (179*4*1000-67*7*1000)*200*125*50 > 13*(19*125+7*50)*7000*1000 ∧
  314^2*20^2 > 100^2*9^2*48 ∧ 22^2*20^2 < 7^2*13^2*24 ∧
  166^4*1000 < 7605*100^4 ∧ 7606*200^4 < 333^4*1000 := by decide

-- Polynomials, ascending coefficient lists, using exact signed integers.
abbrev Poly := List Int

def coeff (p : Poly) (k : Nat) : Int := p[k]?.getD 0

def add (p q : Poly) : Poly := (List.range (max p.length q.length)).map
  (fun k => coeff p k + coeff q k)

def smul (v : Int) (p : Poly) : Poly := p.map (fun x => v*x)

def sub (p q : Poly) : Poly := add p (smul (-1) q)

def mul (p q : Poly) : Poly := (List.range (p.length+q.length-1)).map (fun k =>
  (List.range (k+1)).foldl (fun s i => s+coeff p i * coeff q (k-i)) 0)

def deriv (p : Poly) : Poly := (List.range (p.length-1)).map (fun k =>
  (Int.ofNat (k+1))*coeff p (k+1))

def fact (n : Nat) : Nat := (List.range n).foldl (fun s i => s*(i+1)) 1

def binom (n k : Nat) : Nat := fact n / (fact k * fact (n-k))

def lag (n : Nat) : Poly := (List.range (n+1)).map (fun k =>
  Int.ofNat (binom n k * fact (n+2) / fact (k+2)))

def modulus (n : Nat) : Poly :=
  let r := lag n
  let q := (List.range (n+1)).map (fun k => if k%2 == 0 then coeff r k else -(coeff r k))
  let s := mul r q
  (List.range (n+1)).map (fun k => if k%2 == 0 then coeff s (2*k) else -(coeff s (2*k)))

def densityNumerator (n : Nat) : Poly :=
  let p := modulus n
  let v := add (mul p (deriv p)) (0 :: sub (mul p (deriv (deriv p))) (mul (deriv p) (deriv p)))
  add (mul p v) (smul 2 (0 :: sub (mul p (deriv v)) (smul 2 (mul (deriv p) v))))

def finiteOK (n : Nat) : Bool :=
  let w := densityNumerator n
  (modulus n).all (fun c => decide (c>0)) && decide (coeff w 0 > 0) &&
    (w.drop 1).all (fun c => decide (c <= 0)) && (w.drop 1).any (fun c => decide (c < 0))
theorem grid_10 : rowOK 10 = true := by decide
theorem grid_11 : rowOK 11 = true := by decide
theorem grid_12 : rowOK 12 = true := by decide
theorem grid_13 : rowOK 13 = true := by decide
theorem grid_14 : rowOK 14 = true := by decide
theorem grid_15 : rowOK 15 = true := by decide
theorem grid_16 : rowOK 16 = true := by decide
theorem grid_17 : rowOK 17 = true := by decide
theorem grid_18 : rowOK 18 = true := by decide
theorem grid_19 : rowOK 19 = true := by decide
theorem grid_20 : rowOK 20 = true := by decide
theorem grid_21 : rowOK 21 = true := by decide
theorem grid_22 : rowOK 22 = true := by decide
theorem grid_23 : rowOK 23 = true := by decide
theorem grid_24 : rowOK 24 = true := by decide
theorem grid_25 : rowOK 25 = true := by decide
theorem grid_26 : rowOK 26 = true := by decide
theorem grid_27 : rowOK 27 = true := by decide
theorem grid_28 : rowOK 28 = true := by decide
theorem grid_29 : rowOK 29 = true := by decide
theorem grid_30 : rowOK 30 = true := by decide
theorem grid_31 : rowOK 31 = true := by decide
theorem grid_32 : rowOK 32 = true := by decide
theorem grid_33 : rowOK 33 = true := by decide
theorem grid_34 : rowOK 34 = true := by decide
theorem grid_35 : rowOK 35 = true := by decide
theorem grid_36 : rowOK 36 = true := by decide
theorem grid_37 : rowOK 37 = true := by decide
theorem grid_38 : rowOK 38 = true := by decide
theorem grid_39 : rowOK 39 = true := by decide
theorem grid_40 : rowOK 40 = true := by decide
theorem grid_41 : rowOK 41 = true := by decide
theorem grid_42 : rowOK 42 = true := by decide
theorem grid_43 : rowOK 43 = true := by decide
theorem grid_44 : rowOK 44 = true := by decide
theorem grid_45 : rowOK 45 = true := by decide
theorem grid_46 : rowOK 46 = true := by decide
theorem grid_47 : rowOK 47 = true := by decide
theorem grid_48 : rowOK 48 = true := by decide
theorem grid_49 : rowOK 49 = true := by decide
theorem grid_50 : rowOK 50 = true := by decide
theorem grid_51 : rowOK 51 = true := by decide
theorem grid_52 : rowOK 52 = true := by decide
theorem grid_53 : rowOK 53 = true := by decide
theorem grid_54 : rowOK 54 = true := by decide
theorem grid_55 : rowOK 55 = true := by decide
theorem grid_56 : rowOK 56 = true := by decide
theorem grid_57 : rowOK 57 = true := by decide
theorem grid_58 : rowOK 58 = true := by decide
theorem grid_59 : rowOK 59 = true := by decide
theorem grid_60 : rowOK 60 = true := by decide
theorem grid_61 : rowOK 61 = true := by decide
theorem grid_62 : rowOK 62 = true := by decide
theorem grid_63 : rowOK 63 = true := by decide
theorem grid_64 : rowOK 64 = true := by decide
theorem grid_65 : rowOK 65 = true := by decide
theorem grid_66 : rowOK 66 = true := by decide
theorem grid_67 : rowOK 67 = true := by decide
theorem grid_68 : rowOK 68 = true := by decide
theorem grid_69 : rowOK 69 = true := by decide
theorem grid_70 : rowOK 70 = true := by decide
theorem grid_71 : rowOK 71 = true := by decide
theorem grid_72 : rowOK 72 = true := by decide
theorem grid_73 : rowOK 73 = true := by decide
theorem grid_74 : rowOK 74 = true := by decide
theorem grid_75 : rowOK 75 = true := by decide
theorem grid_76 : rowOK 76 = true := by decide
theorem grid_77 : rowOK 77 = true := by decide
theorem grid_78 : rowOK 78 = true := by decide
theorem grid_79 : rowOK 79 = true := by decide
theorem grid_80 : rowOK 80 = true := by decide
theorem grid_81 : rowOK 81 = true := by decide
theorem grid_82 : rowOK 82 = true := by decide
theorem grid_83 : rowOK 83 = true := by decide
theorem grid_84 : rowOK 84 = true := by decide
theorem grid_85 : rowOK 85 = true := by decide
theorem grid_86 : rowOK 86 = true := by decide
theorem grid_87 : rowOK 87 = true := by decide
theorem grid_88 : rowOK 88 = true := by decide
theorem grid_89 : rowOK 89 = true := by decide
theorem grid_90 : rowOK 90 = true := by decide
theorem grid_91 : rowOK 91 = true := by decide
theorem grid_92 : rowOK 92 = true := by decide
theorem grid_93 : rowOK 93 = true := by decide
theorem grid_94 : rowOK 94 = true := by decide
theorem grid_95 : rowOK 95 = true := by decide
theorem grid_96 : rowOK 96 = true := by decide
theorem grid_97 : rowOK 97 = true := by decide
theorem grid_98 : rowOK 98 = true := by decide
theorem grid_99 : rowOK 99 = true := by decide
theorem finite_1 : finiteOK 1 = true := by decide
theorem finite_2 : finiteOK 2 = true := by decide
theorem finite_3 : finiteOK 3 = true := by decide
theorem finite_4 : finiteOK 4 = true := by decide
theorem finite_5 : finiteOK 5 = true := by decide
theorem finite_6 : finiteOK 6 = true := by decide
theorem finite_7 : finiteOK 7 = true := by decide
theorem finite_8 : finiteOK 8 = true := by decide
theorem finite_9 : finiteOK 9 = true := by decide
theorem finite_10 : finiteOK 10 = true := by decide
theorem finite_11 : finiteOK 11 = true := by decide
theorem finite_12 : finiteOK 12 = true := by decide
theorem finite_13 : finiteOK 13 = true := by decide
theorem finite_14 : finiteOK 14 = true := by decide
theorem finite_15 : finiteOK 15 = true := by decide
theorem finite_16 : finiteOK 16 = true := by decide
theorem finite_17 : finiteOK 17 = true := by decide
theorem finite_18 : finiteOK 18 = true := by decide
theorem finite_19 : finiteOK 19 = true := by decide
theorem finite_20 : finiteOK 20 = true := by decide
theorem finite_21 : finiteOK 21 = true := by decide
theorem finite_22 : finiteOK 22 = true := by decide
theorem finite_23 : finiteOK 23 = true := by decide
theorem finite_24 : finiteOK 24 = true := by decide
theorem finite_25 : finiteOK 25 = true := by decide
theorem finite_26 : finiteOK 26 = true := by decide
theorem finite_27 : finiteOK 27 = true := by decide
theorem finite_28 : finiteOK 28 = true := by decide
theorem finite_29 : finiteOK 29 = true := by decide
theorem finite_30 : finiteOK 30 = true := by decide
theorem finite_31 : finiteOK 31 = true := by decide
theorem finite_32 : finiteOK 32 = true := by decide
theorem finite_33 : finiteOK 33 = true := by decide
theorem finite_34 : finiteOK 34 = true := by decide
theorem finite_35 : finiteOK 35 = true := by decide
theorem finite_36 : finiteOK 36 = true := by decide
theorem finite_37 : finiteOK 37 = true := by decide
theorem finite_38 : finiteOK 38 = true := by decide
theorem finite_39 : finiteOK 39 = true := by decide
theorem finite_40 : finiteOK 40 = true := by decide
theorem finite_41 : finiteOK 41 = true := by decide
theorem finite_42 : finiteOK 42 = true := by decide
theorem finite_43 : finiteOK 43 = true := by decide
theorem finite_44 : finiteOK 44 = true := by decide
theorem finite_45 : finiteOK 45 = true := by decide
theorem finite_46 : finiteOK 46 = true := by decide
theorem finite_47 : finiteOK 47 = true := by decide
theorem finite_48 : finiteOK 48 = true := by decide
theorem finite_49 : finiteOK 49 = true := by decide

#print axioms lowerIntegral_exact
#print axioms upperIntegral_exact
#print axioms scalar_bounds
#print axioms grid_10
#print axioms grid_99
#print axioms finite_1
#print axioms finite_49
end FiskOrderThree92
