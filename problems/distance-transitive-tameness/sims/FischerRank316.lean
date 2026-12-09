import Std

namespace FischerRank3

theorem fi22_geometry : (8748 : Rat) / 1296 = 27/4 ∧
    (918 - 648 : Nat) + 4*648 = 2862 ∧
    3*(918 - 648 : Nat) + 4*648 = 3402 ∧
    (3402 : Rat)*4/27 = 504 ∧
    (3159 : Rat)*1296/14080 + 279*(1-1296/14080) = 5985/11 ∧
    (5985 : Rat)/11 < 545 ∧ 648 - 544 = (104 : Nat) := by decide +kernel

theorem fi22_projected : let L : Rat := 3625/10861749; let M : Rat := 474112/1206861;
    M*M - 82944*L*L = 3072/21173 ∧
    (M*M - 82944*L*L)*105*2407 - 82944*(1-L*2512) = 9357975552/402287 ∧
    0 < (M*M - 82944*L*L)*105*2407 - 82944*(1-L*2512) := by decide +kernel

theorem fi23_local : (9450 : Rat)^2*31104/(28431*109200)=151200/169 ∧
    (389 : Nat)^2 > 151200 ∧ (58212 : Rat)/13 < 4500 := by decide +kernel

theorem fi23_mix : (28431 : Int)^2*1001*(22400-1000)-279^2*137632^2=15840875380233816 ∧
    (28431 : Int)^2*1001*(22599-1000)-279^2*137632^2=16001892266703255 := by decide +kernel

theorem ru_complement : (2304 : Int)^2*246*(1024-245)-154^2*4060^2=626347934144 ∧
    (2304 : Int)^2*196*(975-195)-154^2*4060^2=420625580480 := by decide +kernel

#print axioms fi22_geometry
#print axioms fi22_projected
#print axioms fi23_local
#print axioms fi23_mix
#print axioms ru_complement
end FischerRank3
