import Std
set_option autoImplicit false
set_option warningAsError true

namespace RankTwoJoint106

/-- Literal word a b, represented without quotient strings. -/
def b : List Char := ['b']
def ab : List Char := ['a','b']
/-- Literal word b a. -/
def ba : List Char := ['b','a']
/-- Literal word a a b. -/
def aab : List Char := ['a','a','b']
/-- Literal word a b a. -/
def aba : List Char := ['a','b','a']
/-- Literal word b a a. -/
def baa : List Char := ['b','a','a']

/-- A shortest obstruction for a numerical profile: b·ab = ba·b. -/
theorem collision_b_ab : b ++ ab = ba ++ b := by decide

/-- The first scalar-profile collision: ab·aab = aba·ab. -/
theorem collision_aab_aba : ab ++ aab = aba ++ ab := by decide

/-- The second scalar-profile collision: ba·aab = baa·ab. -/
theorem collision_aab_baa : ba ++ aab = baa ++ ab := by decide

/-- The third scalar-profile collision: ab·aba = aba·ba. -/
theorem collision_aba_baa : ab ++ aba = aba ++ ba := by decide

#print axioms collision_b_ab
#print axioms collision_aab_aba
#print axioms collision_aab_baa
#print axioms collision_aba_baa

end RankTwoJoint106
