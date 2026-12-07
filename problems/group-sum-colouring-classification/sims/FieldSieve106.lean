import Std
namespace FieldSieve106

/-- Congruence modulo a larger period implies congruence modulo its divisor. -/
theorem residue_of_dvd (s r M g : Nat) (hg : g ∣ M) (h : s % M = r % M) :
    s % g = r % g := by
  have h1 := congrArg (fun x : Nat => x % g) h
  simpa only [Nat.mod_mod_of_dvd _ hg] using h1

/-- A finite modular row eliminates the entire infinite progression. -/
theorem eliminate_progression (f : Nat → Nat) (s r M L : Nat) (hL : 0 < L)
    (hr : s % M = r % M)
    (safe : ∀ b, b < L → b % Nat.gcd M L = r % Nat.gcd M L → f b ≠ 0) :
    f (s % L) ≠ 0 := by
  apply safe (s % L) (Nat.mod_lt _ hL)
  rw [Nat.mod_mod_of_dvd _ (Nat.gcd_dvd_right M L)]
  exact residue_of_dvd s r M _ (Nat.gcd_dvd_left M L) hr

/-- Exact Horner evaluation for an ascending coefficient list. -/
def evalMod (m z : Nat) (cs : List Nat) : Nat :=
  cs.foldr (fun c acc => (c + z*acc) % m) 0

def poly5 : List Nat := [14,13,19,3,18,17,25,27,24]
def poly25 : List Nat := [210,81,241,81,24,41,109,192,37,250,191,195,109,55,136,239,143,60,151,112,67,72,214,228,112,96,169,86,78,131,70,137,167,79,245,42,203,177,148]
def poly7 : List Nat := [0,2,12,0,12,40]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem poly5_rootless : ((List.range 31).all (fun z => evalMod 31 z poly5 != 0)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem poly25_rootless : ((List.range 251).all (fun z => evalMod 251 z poly25 != 0)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem poly7_nonzero_residues : ((List.range 42).all (fun z => evalMod 43 (z+1) poly7 != 0)) = true := by decide

/-- The arithmetic implication used to discard full orbits in the palette ring. -/
theorem integer_shift_period (n a p : Nat) : (n+p*a)%p=n%p := by simp

#print axioms residue_of_dvd
#print axioms eliminate_progression
#print axioms poly5_rootless
#print axioms poly25_rootless
#print axioms poly7_nonzero_residues
#print axioms integer_shift_period
end FieldSieve106
