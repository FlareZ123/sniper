import Std

namespace ChuCRTTiling68

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def H : List Nat := [0,2,3,4,7,11,12,14]

def cert : List (Nat × Nat) := [
 (73,32),(89,37),(113,92),(137,103),(193,3),(241,33),
 (257,115),(281,102),(337,23),(401,161),(409,126),(433,393),
 (449,179),(457,261),(569,198),(577,373),(601,270),(641,249),
 (673,74),(769,277),(809,120),(857,732),(881,802),(929,333),
 (937,68),(953,512),(977,151),(1009,428),(1033,320),(1049,209),
 (1097,94),(1129,356),(1153,273),(1193,327),(1201,69),(1217,49),
 (1249,43),(1289,594),(1297,758),(1321,10),(1361,400),(1409,133),
 (1433,440),(1481,28),(1489,225),(1601,1340),(1609,775),(1657,352),
 (1697,465),(1721,15),(1753,7),(1777,304),(1801,15),(1873,169),
 (1889,76),(1913,164)]

-- Modular exponent with reduction at every multiplication.
def modpow (a p : Nat) : Nat → Nat
 | 0 => 1
 | e+1 => (a * modpow a p e) % p

def good (pa : Nat × Nat) : Bool :=
 let (p,a) := pa
 let labels := H.map (fun h => modpow (a+h) p ((p-1)/8))
 p % 8 == 1 && p > 44 && p < 2025 &&
 (List.range 45).all (fun d => d < 2 || p % d != 0) &&
 labels.all (fun r => r != 0) && labels.eraseDups.length == 8

theorem certificate_length : cert.length = 56 := by decide

theorem distinct_primes : (cert.map Prod.fst).eraseDups.length = 56 := by decide

theorem all_prime_coset_checks : cert.all good = true := by decide

def f (x : Nat) : Nat := (3*x)%8

def active (x : Nat) : Nat := (H.map (fun h => f (x+16-h))).sum

theorem slot_count : ((List.range 16).map f).sum = 56 := by decide

theorem horizontal_counts : (List.range 16).map active =
 [33,33,25,25,25,33,25,25,33,33,25,25,25,33,25,25] := by decide

theorem all_counts_fit : (List.range 16).all (fun x => active x % 8 == 1 && active x < 56) = true := by decide

theorem strong_absorber_inequality : 26^18 > 2*25^18+4*8^18+2 := by decide

theorem two_colour_tail (n base : Nat) (hn : n ≥ base+4) (hb : base ≥ 16) : n-(base-16) ≥ 20 := by omega

end ChuCRTTiling68
