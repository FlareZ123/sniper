import Lean
namespace MSTDSparseFringe144

def H : List Int := [0,2,3,4,7,11,12,14]

def sumSupport (L R : List Int) : List Int := (L.flatMap (fun x => R.map (fun y => x+y))).eraseDups

def diffSupport (L R : List Int) : List Int := (L.flatMap (fun x => R.map (fun y => x-y))).eraseDups

theorem base_counts : (sumSupport H H).length = 26 ∧ (diffSupport H H).length = 25 := by decide

theorem high_ratio : 2*25^18 < (26:Nat)^18 := by decide

-- Twice the surplus of a Cartesian product with a q-point Sidon set.
theorem sidon_surplus (S D q : Int) :
    S*q*(q+1) - 2*D*(q*(q-1)+1) =
      (S-2*D)*q*q+(S+2*D)*q-2*D := by grind

-- No carry in the explicit Sidon sum formula (both low digits below q).
theorem sidon_high_digit (q i j k l r s u v : Nat)
    (hr : r<q) (hs : s<q) (hu : u<q) (hv : v<q)
    (h : 2*q*i+r+(2*q*j+s)=2*q*k+u+(2*q*l+v)) : i+j=k+l := by
  have hh : 2*q*(i+j)+(r+s)=2*q*(k+l)+(u+v) := by grind
  have hqr : 0<2*q := by omega
  have hrl : r+s<2*q := by omega
  have hul : u+v<2*q := by omega
  have hl := congrArg (fun x => x/(2*q)) hh
  rw [Nat.add_comm (2*q*(i+j)) (r+s), Nat.add_comm (2*q*(k+l)) (u+v), Nat.add_mul_div_left _ _ hqr, Nat.add_mul_div_left _ _ hqr, Nat.div_eq_of_lt hrl, Nat.div_eq_of_lt hul] at hl
  omega

-- Scalar edge-count margin: K<=n/8 and at least 3/4 of sources good.
theorem extension_margin (n K : Nat) (hn : 16 ≤ n) (hK : 8*K ≤ n) :
    3*(n-2*K) > 8*(K+1) := by omega

#print axioms base_counts
#print axioms high_ratio
#print axioms sidon_surplus
#print axioms sidon_high_digit
#print axioms extension_margin
end MSTDSparseFringe144
