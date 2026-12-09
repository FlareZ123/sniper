import WangSwitch4

namespace WangAbelianSwitch4
open WangSwitch4

-- A difference between the all-zero flag endpoint and a prescribed endpoint
-- has a nonzero increment at some single-coordinate activation.
theorem flag_edge (m : Int) (f : List Int → Int) (xs : List Int)
    (h : ¬ m ∣ f xs - f (List.replicate xs.length 0)) :
    ∃ pre post : List Int, ∃ t : Int,
      xs = pre ++ t :: post ∧
      ¬ m ∣ f (pre ++ t :: List.replicate post.length 0) -
          f (pre ++ 0 :: List.replicate post.length 0) := by
  induction xs generalizing f with
  | nil => simp at h
  | cons t xs ih =>
    by_cases hfirst : m ∣ f (t :: List.replicate xs.length 0) -
        f (0 :: List.replicate xs.length 0)
    · have htail : ¬ m ∣ f (t :: xs) - f (t :: List.replicate xs.length 0) := by
        intro hd
        apply h
        have hs := Int.dvd_add hd hfirst
        simp only [List.length_cons, List.replicate_succ]
        have he : f (t :: xs) - f (t :: List.replicate xs.length 0) +
          (f (t :: List.replicate xs.length 0) - f (0 :: List.replicate xs.length 0)) =
          f (t :: xs) - f (0 :: List.replicate xs.length 0) := by omega
        rw [he] at hs
        exact hs
      obtain ⟨pre, post, u, heq, hd⟩ := ih (fun ys => f (t :: ys)) htail
      exact ⟨t :: pre, post, u, by simp only [List.cons_append]; rw [heq], by simpa using hd⟩
    · exact ⟨[], xs, t, by simp, by simpa using hfirst⟩

-- A nonzero single activation of a multiaffine polynomial gives a
-- nonzero affine slope, independent of the activation size.
theorem activation_slope (m : Int) (f : ML) (pre post : List Int) (t : Int)
    (h : ¬ m ∣ eval f (pre ++ t :: post) - eval f (pre ++ 0 :: post)) :
    ¬ m ∣ eval f (pre ++ 1 :: post) - eval f (pre ++ 0 :: post) := by
  intro hd
  apply h
  rw [affine_coordinate f pre post t]
  obtain ⟨k, hk⟩ := hd
  refine ⟨t*k, ?_⟩
  grind

-- No inverse-existence assumption is hidden in the root parameter:
-- if the slope has an inverse mod M then the affine equation is solved;
-- a root of a unit-intercept affine polynomial cannot be zero mod p.
theorem root_nonzero (p a b x : Int)
    (ha : ¬ p ∣ a) (hroot : p ∣ a+b*x) : ¬ p ∣ x := by
  intro hx
  obtain ⟨k, hk⟩ := hx
  apply ha
  have hd : p ∣ b*x := by
    refine ⟨b*k, ?_⟩
    grind
  have hs := Int.dvd_sub hroot hd
  simpa using hs

-- The precise coefficient test needed for the auxiliary flag.
theorem exists_activation (m : Int) (f : ML) (pref xs : List Int)
    (h : ¬ m ∣ eval f (pref ++ xs) -
        eval f (pref ++ List.replicate xs.length 0)) :
    ∃ pre post : List Int, ∃ t : Int,
      xs = pre ++ t :: post ∧
      ¬ m ∣ eval f ((pref ++ pre) ++ 1 :: List.replicate post.length 0) -
          eval f ((pref ++ pre) ++ 0 :: List.replicate post.length 0) := by
  obtain ⟨pre, post, t, heq, hd⟩ := flag_edge m (fun ys => eval f (pref ++ ys)) xs h
  refine ⟨pre, post, t, heq, ?_⟩
  apply activation_slope m f (pref ++ pre) (List.replicate post.length 0) t
  simpa only [List.append_assoc] using hd

-- Explicit extraspecial 3-group example: d=6, two possible noncentral
-- symplectic ranks in an index-3 kernel after imposing the power map.
def F1 : Nat := 1 + 4*(3^6-1)
def F2 : Nat := 1 + 40*(3^6-1) + 40*(3^6-1)*(3^6-3)

theorem example_counts : F1 = 2913 ∧ F2 = 21170241 := by decide

theorem example_cross_divisors : F1 % 971 = 0 ∧ F2 % 31 = 0 := by decide

theorem example_cyclic_and_stabilizer :
    (3^6-1 : Nat) % 7 = 0 ∧
    ((3-1)*3^9*(3^2-1)*(3^4-1)*3^6 : Nat) % 7 ≠ 0 := by decide

#print axioms flag_edge
#print axioms activation_slope
#print axioms root_nonzero
#print axioms exists_activation
#print axioms example_counts
#print axioms example_cross_divisors
#print axioms example_cyclic_and_stabilizer

end WangAbelianSwitch4
