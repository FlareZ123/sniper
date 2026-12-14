import Std

set_option warningAsError true

namespace Agent126

theorem uniqueRank (r W W' : Nat) (h : W = W' + 1) :
    (r <= W /\ W' < r) <-> r = W := by omega

theorem sameMaximumOrdinary (s t s' t' v M : Nat)
    (hd : t = s + 1)
    (hs : s' + M = s + 2*v)
    (ht : t' + M = t + 2*v) : t' = s' + 1 := by omega

theorem sameMaximumSpecial (s t s' t' a M : Nat)
    (hd : t = s + 1)
    (hs : s' + M = s + 2*a)
    (ht : t' + M = t + 2*(a+1)) : t' = s' + 3 := by omega

theorem differentMaximumCoalesce (s t s' t' a v : Nat)
    (hd : t = s + 1)
    (hs : s' + a = s + 2*v)
    (ht : t' + (a+1) = t + 2*v) : t' = s' := by omega

theorem differentMaximumSpecial (s t s' t' a : Nat)
    (hd : t = s + 1)
    (hs : s' + a = s + 2*a)
    (ht : t' + (a+1) = t + 2*(a+1)) : t' = s' + 2 := by omega

theorem unfinishedPositive (u d l : Nat) (hd : d < u) (hl : l = u+d) : l < 2*u := by omega
theorem evenExcursionCap (u l e : Nat) (hl : l < 2*u) (he : 2*e <= l+1) : e <= u := by omega

theorem negativeLatticeWitness :
    (296233440 : Int)*85878576 - 99944640*253714704 = 82681236794880 := by decide

def avec : Array Int := #[43270080,35135085,32128002,28327608,26637552,21084000,19524960,6350400]
def bmat : Array (Array Int) := #[
    #[0,71676141,81055173,75065464,73860264,59930192,56665392,18708480],
    #[71676141,0,45464595,55628799,54538182,46983810,44092554,15281490],
    #[81055173,45464595,0,34351386,46488630,39124116,39313030,13110630],
    #[75065464,55628799,34351386,0,24697656,32850096,31126536,12147948],
    #[73860264,54538182,46488630,24697656,0,18462192,28188432,9546048],
    #[59930192,46983810,39124116,32850096,18462192,0,9656640,8801520],
    #[56665392,44092554,39313030,31126536,28188432,9656640,0,2741760],
    #[18708480,15281490,13110630,12147948,9546048,8801520,2741760,0]]
def zvec : Array Int := #[0,-1,1,-4,6,-12,15,-37]
def dot : Int := (List.range 8).foldl (fun s i => s + avec[i]! * zvec[i]!) 0
def quad : Int := (List.range 8).foldl (fun s i =>
    s + (List.range 8).foldl (fun t j => t + zvec[i]! * bmat[i]![j]! * zvec[j]!) 0) 0

theorem nonLorentzianWitness :
    8*14112000*quad - 7*dot*dot = 7384005301906737 := by decide

#print axioms uniqueRank
#print axioms sameMaximumOrdinary
#print axioms sameMaximumSpecial
#print axioms differentMaximumCoalesce
#print axioms differentMaximumSpecial
#print axioms unfinishedPositive
#print axioms evenExcursionCap
#print axioms negativeLatticeWitness
#print axioms nonLorentzianWitness
end Agent126
