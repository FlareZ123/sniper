import Std

namespace CoreStability95

def b (p : Bool) : Int := if p then 1 else 0
def c2 (n : Int) : Int := n * (n - 1) / 2

def signed0 (a b' c d e f : Bool) : Int :=
  c2 (b a) + c2 (b b' + b d) + c2 (b c + b e + b f) -
  c2 (b a + b b' + b c) - c2 (b d + b e) - c2 (b f)

def signed1 (d e f : Bool) : Int :=
  c2 (b d) + c2 (b e + b f) - c2 (b d + b e) - c2 (b f)

theorem row0_identity (a b' c d e f : Bool)
    (hbd : d = true → b' = true)
    (hce : e = true → c = true)
    (hef : f = true → e = true) :
    signed0 a b' c d e f =
      b d + b e + 2 * b f - b (a && b') - b (a && c) -
      b (b' && c) - b (d && e) := by
  cases a <;> cases b' <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp_all [signed0, c2, b] <;> decide

theorem row1_identity (d e f : Bool) (hef : f = true → e = true) :
    signed1 d e f = b f - b (d && e) := by
  cases d <;> cases e <;> cases f <;> simp_all [signed1, c2, b] <;> decide

theorem row2_identity (f : Bool) : c2 (b f) - c2 (b f) = 0 := by omega

theorem suffix_q_removal (d e f : Bool) (hd : d = true)
    (he : e = true) (hf : f = true) : signed1 d e f = 0 := by
  subst d; subst e; subst f; decide

theorem unrestricted_D_AB (t : Int) :
    2 * (t + 2) * (t + 1) + 2 * (t + 1) = 2 * (t + 1) * (t + 3) := by
  grind

theorem unrestricted_AC_F (t : Int) :
    (t + 2) * (t + 1) + 2 * (t + 1) + 4 = (t + 3) * (t + 2) + 2 := by
  grind

theorem near_descending_moves (L : Int) :
    2 * (L - 1) + 2 - 2 + 1 = 2 * L - 1 := by omega

theorem all_layer_signed_difference
    (d e f ab ac bc de dq eq fq abq acq bcq : Int)
    (h1 : d = ab) (h2 : e = bc) (h3 : de = f) (h4 : ac = f + 2)
    (h5 : dq = abq) (h6 : eq = bcq) (h7 : acq = fq + 1) :
    (d + e + 2 * f - ab - ac - bc - de) -
      (dq + eq + fq - abq - acq - bcq) = -1 := by omega

theorem highest_term_convolution (i j k : Nat) (hj : j ≤ i)
    (hk : k ≤ i) (h : Nat → Int) (p : Nat → Int)
    (hzero : ∀ l, j < l → l ≤ i → h l = 0)
    (pzero : ∀ l, i-j < l → p l = 0)
    (plead : p (i-j) = 1) :
    h k * p (i-k) = if k = j then h j else 0 := by
  by_cases he : k = j
  · subst k; simp [plead]
  · rw [if_neg he]
    by_cases hlt : k < j
    · have hp : i-j < i-k := by omega
      simp [pzero _ hp]
    · have hh : j < k := by omega
      simp [hzero _ hh hk]

#print axioms row0_identity
#print axioms row1_identity
#print axioms row2_identity
#print axioms suffix_q_removal
#print axioms unrestricted_D_AB
#print axioms unrestricted_AC_F
#print axioms near_descending_moves
#print axioms all_layer_signed_difference
#print axioms highest_term_convolution
end CoreStability95
