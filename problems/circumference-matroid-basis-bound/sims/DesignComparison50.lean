import Std

namespace DesignComparison50

def risingNumerator (s : Nat) : Nat :=
  (List.range (s-1)).foldl (fun p i => p * (s*(i+4)-3)) 1

def denominator (s : Nat) : Nat :=
  s^(s-1) * (List.range (s-1)).foldl (fun p i => p*(i+1)) 1

def comparison (s : Nat) : Bool :=
  decide ((s*(s+2)*(s+3))^(s-1) * (denominator s)^s >
      6^(s-1) * (risingNumerator s)^s)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finiteComparison : (List.range 124).all (fun i => comparison (i+4)) = true := by decide

def risingNumeratorTwo (s : Nat) : Nat :=
  (List.range (s-1)).foldl (fun p i => p * (s*(i+3)-2)) 1

def comparisonTwo (s : Nat) : Bool :=
  decide ((s*(s+2))^(s-1) * (denominator s)^s <
      2^(s-1) * (risingNumeratorTwo s)^s)

theorem finiteComparisonTwo : (List.range 5).all (fun i => comparisonTwo (i+4)) = true := by decide

-- Upper bound on exp(9/8) from its first 3 terms and geometric tail.
theorem logTwentyFiveEighthCertificate : (9091 : Nat)*8 < 2944*25 := by decide

theorem twoTailCertificate : (9 : Nat)*5*25*8 + 12*4*9*10*8 < 4*9*10*5*25 := by decide

-- The rational lower bound on exp(897/500) from its terms 0 through 7.
theorem logSixCertificate : (26294420939682107723557 : Nat) >
    6 * 4375000000000000000000 := by decide

-- 3/250 - 6/129 + 9/260 > 0, after multiplying denominators.
theorem tailCertificate : (3 : Nat)*129*260 + 9*250*129 > 6*250*260 := by decide

-- 8! times the first fourteen terms of exp(7) exceed 9^8.
theorem mixedDesignLimitCertificate : (40320 : Nat)*240759699749 >
    9^8*222393600 := by decide

#print axioms finiteComparison
#print axioms finiteComparisonTwo
#print axioms logTwentyFiveEighthCertificate
#print axioms twoTailCertificate
#print axioms logSixCertificate
#print axioms tailCertificate
#print axioms mixedDesignLimitCertificate
end DesignComparison50
