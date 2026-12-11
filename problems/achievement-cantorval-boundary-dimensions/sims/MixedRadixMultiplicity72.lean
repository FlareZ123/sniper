import Std

namespace MixedRadixMultiplicity72

def Digit (b a d : Int) : Prop :=
  (0 <= d ∧ d <= b-2 ∧ d % 2 = 0) ∨
  (a <= d ∧ d <= a+b-2 ∧ d % 2 = 1)

structure Params (b a : Int) : Prop where
  hb : 4 <= b
  ha : 3 <= a
  hab : a <= b-1
  hbe : b % 2 = 0
  hao : a % 2 = 1

theorem digit_residue_unique (b a d e k : Int) (p : Params b a)
    (hd : Digit b a d) (he : Digit b a e) (hk : d-e=b*k) : d=e := by
  obtain ⟨hb,ha,hab,hbe,hao⟩ := p
  have hdb : 0 <= d ∧ d < 2*b := by rcases hd with hd | hd <;> omega
  have heb : 0 <= e ∧ e < 2*b := by rcases he with he | he <;> omega
  have hmul : -2*b < b*k ∧ b*k < 2*b := by omega
  have hkl : -2 < k := by
    by_cases h : k <= -2
    · have hh := Int.mul_le_mul_of_nonneg_left h (show 0 <= b by omega)
      omega
    · omega
  have hku : k < 2 := by
    by_cases h : 2 <= k
    · have hh := Int.mul_le_mul_of_nonneg_left h (show 0 <= b by omega)
      omega
    · omega
  have hh : k = -1 ∨ k = 0 ∨ k = 1 := by omega
  rcases hh with hh | hh | hh
  · subst k
    simp at hk
    rcases hd with hd | hd <;> rcases he with he | he <;> omega
  · subst k
    simp at hk
    omega
  · subst k
    simp at hk
    rcases hd with hd | hd <;> rcases he with he | he <;> omega

inductive Valid : List (Int × Int) → List Int → Prop where
  | nil : Valid [] []
  | cons {b a : Int} {bs : List (Int × Int)} {d : Int} {ds : List Int} :
      Params b a → Digit b a d → Valid bs ds → Valid ((b,a)::bs) (d::ds)

def modulus : List (Int × Int) → Int
  | [] => 1
  | (b,_)::bs => b * modulus bs

def encode : List (Int × Int) → List Int → Int
  | (b,_)::bs, d::ds => d + b * encode bs ds
  | _, _ => 0

theorem prefix_residue_injective {bs : List (Int × Int)} {xs ys : List Int}
    (hx : Valid bs xs) (hy : Valid bs ys) (k : Int)
    (h : encode bs xs - encode bs ys = modulus bs * k) : xs=ys := by
  induction hx generalizing ys k with
  | nil => cases hy; rfl
  | @cons b a bs d ds p hd hv ih =>
    cases hy with
    | @cons _ _ _ e es _ he hw =>
      simp only [encode,modulus] at h
      have hdif : d-e = b * (modulus bs*k - encode bs ds + encode bs es) := by
        simp [Int.mul_add, Int.mul_sub, Int.mul_assoc] at *
        omega
      have hde := digit_residue_unique b a d e _ p hd he hdif
      subst e
      have ht : b * (encode bs ds - encode bs es) = b * (modulus bs * k) := by
        simp only [Int.mul_sub, ← Int.mul_assoc]
        omega
      have hc : encode bs ds - encode bs es = modulus bs * k := by
        exact Int.eq_of_mul_eq_mul_left (by have := p.hb; omega) ht
      rw [ih hw k hc]

theorem two_integer_carries (s : Int) (h : 0 <= s ∧ s < 2) : s=0 ∨ s=1 := by omega

theorem carry_distinct (Q k : Int) (hQ : 1 < Q) : 1 ≠ Q*k := by
  intro h
  by_cases hk : k <= 0
  · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 <= Q by omega) hk
    omega
  · have hh := Int.mul_le_mul_of_nonneg_left (show 1 <= k by omega) (show 0 <= Q by omega)
    simpa using (show False by omega)

theorem left_gap_hull (p r u v : Int) (_hr : 0 <= r) (hg : r < v-u)
    (hp : p <= u) (hend : p+r <= u ∨ v <= p+r) : p+r <= u := by omega

theorem right_gap_hull (p r u v : Int) (_hr : 0 <= r) (hg : r < v-u)
    (hp : p <= u ∨ v <= p) (h : v <= p+r) : v <= p := by omega

end MixedRadixMultiplicity72

#print axioms MixedRadixMultiplicity72.digit_residue_unique
#print axioms MixedRadixMultiplicity72.prefix_residue_injective
#print axioms MixedRadixMultiplicity72.two_integer_carries
#print axioms MixedRadixMultiplicity72.carry_distinct
#print axioms MixedRadixMultiplicity72.left_gap_hull
#print axioms MixedRadixMultiplicity72.right_gap_hull
