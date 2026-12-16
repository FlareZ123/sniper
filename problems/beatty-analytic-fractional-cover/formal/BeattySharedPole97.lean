import Std

namespace BeattySharedPole97

-- The correction for a product cycle of lengths a,b is
-- (a-1)(b-1)+(gcd(a,b)-1).
def corr (a b : Nat) : Nat := (a-1)*(b-1)+(Nat.gcd a b-1)
def cycles : Nat → List Nat
  | 0 => [2,1,1]
  | 1 => [2,2]
  | 2 => [3,1]
  | _ => [4]
def ind (a : Nat) := 4-(cycles a).length
def cost (a b : Nat) := ((cycles a).map fun x => ((cycles b).map (corr x)).sum).sum
def allSeq : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, b => ([0,1,2,3].flatMap fun a => if ind a ≤ b then (allSeq n (b-ind a)).map (a::·) else [])
def adj : List Nat → Nat
  | a::b::t => cost a b + adj (b::t)
  | _ => 0
def admissible (s : List Nat) (i : Nat) : Bool :=
  ((s.map ind).sum + (if i=4 then 0 else ind i) == 6) &&
  (s.count 3 ≤ 1) && (i ≠ 3)
def check (s : List Nat) (i : Nat) : Bool :=
  !(admissible s i) || (adj s + (if i=4 then 0 else cost i i) ≤ 16)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
/-- All finite chain orders of four-sheet branch cycles, with a possible
    distinguished infinity cycle. No two 4-cycles, and infinity not a 4-cycle. -/
theorem degree4_correction_bound :
    ((List.range 7).flatMap (fun n => allSeq n 6)).all (fun s => ([0,1,2,4] : List Nat).all (check s)) = true := by decide

/-- The swapped-reflection D4 count, except the purely central case. -/
theorem d4_counts (a b c d : Nat) (h : 3*a+2*b+c+2*d=6)
    (he : c=d) (hn : a+c>0) : b=0 ∧ a+c=2 := by omega

/-- The S3 x C2 mixed reflection count. -/
theorem d6_counts (a b c d e : Nat) (h : 3*a+4*b+5*c+2*d+3*e=10)
    (h2 : a+c+e=2) (he : d=e) (hd : d>0) : a=0 ∧ b=0 ∧ c+d=2 := by omega

/-- Overlap costs in the exceptional product enumerations. -/
theorem ramification_gaps :
    16 < 18 ∧ 12 < 18 ∧ 16 > 14 ∧ 36 > 30 ∧ 42 > 34 ∧ 38 > 34 := by omega

/-- Four odd squares give 4 modulo 8, not 0. -/
theorem odd_square_sum (a b c d : Nat)
    (ha : a%8=1) (hb : b%8=1) (hc : c%8=1) (hd : d%8=1) :
    (a+b+c+d)%8=4 := by omega

/-- Signs with an odd number of mismatches yield a dot product 2 mod 4. -/
theorem odd_mismatch_dot (k : Nat) (hk : k≤4) (ho : k%2=1) : (4+4-2*k)%4=2 := by omega

#print axioms degree4_correction_bound
#print axioms d4_counts
#print axioms d6_counts
#print axioms ramification_gaps
#print axioms odd_square_sum
#print axioms odd_mismatch_dot
end BeattySharedPole97
