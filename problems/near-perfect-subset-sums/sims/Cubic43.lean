import Std
namespace Sniper43Cubic

def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n+n

def triples : Nat → Nat
  | 0 => 0
  | n+1 => triples n+pairs n

def sign (n : Nat) : Int := if n%2=0 then 1 else -1

theorem signStep (n : Nat) : sign (n+1) = -sign n := by
  unfold sign
  split <;> split <;> omega

theorem cubic (n : Nat) : sign n % 16 = (1-2*(n:Int)+4*(pairs n:Int)-8*(triples n:Int)) % 16 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [signStep]
    simp only [pairs, triples, Int.natCast_add, Int.natCast_succ]
    omega

theorem fibreCubic (xs : List Nat) :
  ((xs.map sign).sum) % 16 = ((xs.length:Int)-2*(xs.sum:Int)+4*((xs.map pairs).sum:Int)-8*((xs.map triples).sum:Int)) % 16 := by
  induction xs with
  | nil => decide
  | cons n xs ih =>
    have h := cubic n
    simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add, Int.natCast_succ] at *
    omega

theorem zeroCubic (xs : List Nat) (hT : xs.length % 16 = 0) :
    ((xs.map sign).sum) % 16 = 0 ↔ (xs.sum%2=0 ∧
      (xs.sum/2)%4 = ((xs.map pairs).sum+2*(xs.map triples).sum)%4) := by
  have h := fibreCubic xs
  omega

#print axioms cubic
#print axioms fibreCubic
#print axioms zeroCubic
end Sniper43Cubic
