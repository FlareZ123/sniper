import Std

namespace MultiplicativeCoset128

/-- Finite exponent boxes, with a precise mixed-radix encoding. -/
def boundedDigits : List Nat → List Nat → Prop
  | [], [] => True
  | b :: bs, x :: xs => x ≤ b ∧ boundedDigits bs xs
  | _, _ => False

def boxSize : List Nat → Nat
  | [] => 1
  | b :: bs => (b+1) * boxSize bs

def encode : List Nat → List Nat → Nat
  | b :: bs, x :: xs => (b+1) * encode bs xs + x
  | _, _ => 0

theorem boxSize_pos (bs : List Nat) : 0 < boxSize bs := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    exact Nat.mul_pos (Nat.succ_pos b) ih

theorem encode_lt (bs xs : List Nat) (hx : boundedDigits bs xs) :
    encode bs xs < boxSize bs := by
  induction bs generalizing xs with
  | nil =>
    cases xs with
    | nil => decide
    | cons x xs => exact False.elim hx
  | cons b bs ih =>
    cases xs with
    | nil => exact False.elim hx
    | cons x xs =>
      obtain ⟨hb, hr⟩ := hx
      have h := ih xs hr
      have hm := Nat.mul_le_mul_left (b+1) (show encode bs xs + 1 ≤ boxSize bs by omega)
      rw [Nat.mul_add, Nat.mul_one] at hm
      change (b+1)*encode bs xs + x < (b+1)*boxSize bs
      omega

theorem encode_injective (bs xs ys : List Nat)
    (hx : boundedDigits bs xs) (hy : boundedDigits bs ys)
    (he : encode bs xs = encode bs ys) : xs = ys := by
  induction bs generalizing xs ys with
  | nil =>
    cases xs with
    | nil => cases ys with
      | nil => rfl
      | cons y ys => exact False.elim hy
    | cons x xs => exact False.elim hx
  | cons b bs ih =>
    cases xs with
    | nil => exact False.elim hx
    | cons x xs =>
      cases ys with
      | nil => exact False.elim hy
      | cons y ys =>
        obtain ⟨hx, hxs⟩ := hx
        obtain ⟨hy, hys⟩ := hy
        change (b+1)*encode bs xs+x = (b+1)*encode bs ys+y at he
        have hmod := congrArg (fun n : Nat => n % (b+1)) he
        simp only [Nat.add_mod, Nat.mul_mod_right, Nat.zero_add, Nat.mod_mod] at hmod
        have hxmod : x % (b+1) = x := Nat.mod_eq_of_lt (by omega)
        have hymod : y % (b+1) = y := Nat.mod_eq_of_lt (by omega)
        rw [hxmod, hymod] at hmod
        subst y
        have hm : (b+1)*encode bs xs = (b+1)*encode bs ys := by omega
        have hcodes := Nat.eq_of_mul_eq_mul_left (Nat.succ_pos b) hm
        exact congrArg (List.cons x) (ih xs ys hxs hys hcodes)

/-- Any finite set of elements in one coset with bounded prime exponents has
    size at most the product of the cap sizes. The explicit assumption hinj is
    the injectivity supplied by unique factorization inside the coset. -/
theorem coset_cap {α : Type} (bs : List Nat) (digits : α → List Nat)
    (xs : List α) (hn : xs.Nodup)
    (hb : ∀ x ∈ xs, boundedDigits bs (digits x))
    (hinj : ∀ x ∈ xs, ∀ y ∈ xs, digits x = digits y → x = y) :
    xs.length ≤ boxSize bs := by
  classical
  let f := fun x => encode bs (digits x)
  have hf : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y := by
    intro x hxm y hym he
    exact hinj x hxm y hym (encode_injective bs _ _ (hb x hxm) (hb y hym) he)
  have hmap : (xs.map f).Nodup := by
    induction xs with
    | nil => simp
    | cons x xs ih =>
      simp only [List.nodup_cons] at hn
      simp only [List.map_cons, List.nodup_cons]
      constructor
      · intro hmem
        obtain ⟨y, hym, hfy⟩ := List.mem_map.mp hmem
        have hyx := hf y (by simp [hym]) x (by simp) hfy
        exact hn.1 (hyx ▸ hym)
      · exact ih hn.2 (fun y hy => hb y (by simp [hy]))
          (fun y hy z hz h => hinj y (by simp [hy]) z (by simp [hz]) h)
          (fun y hy z hz h => hf y (by simp [hy]) z (by simp [hz]) h)
  have hsub : xs.map f ⊆ List.range (boxSize bs) := by
    intro a ha
    obtain ⟨x, hxm, rfl⟩ := List.mem_map.mp ha
    exact List.mem_range.mpr (encode_lt bs _ (hb x hxm))
  simpa using hmap.length_le_of_subset hsub

/-- Two distinct bounded positive integer parts cannot have a positive ratio
    closer to one than (R+1)/R: cross-multiplied form. -/
theorem part_separation (a b R : Nat) (ha : a ≤ R) (hab : a < b) :
    R*a + a ≤ R*b := by
  have h := Nat.mul_le_mul_left R (show a+1 ≤ b by omega)
  rw [Nat.mul_add, Nat.mul_one] at h
  omega

/-- A positive-valued additive valuation bounds the length of any finite
    increasing power progression in a capped set. -/
theorem ray_cap (v : Nat → Nat) (x r n cap : Nat)
    (hx : 0 < x) (hr : 0 < r) (hv : 0 < v r)
    (hmul : ∀ a b, 0 < a → 0 < b → v (a*b) = v a + v b)
    (hc : ∀ i < n, v (x*r^i) ≤ cap) : n ≤ cap+1 := by
  have hvone : v 1 = 0 := by
    have h := hmul 1 1 (by decide) (by decide)
    simp at h
    omega
  have hpow : ∀ i, v (r^i) = i * v r := by
    intro i
    induction i with
    | zero => simp [hvone]
    | succ i ih =>
      rw [Nat.pow_succ, hmul _ _ (Nat.pow_pos hr) hr, ih, Nat.succ_mul]
  cases n with
  | zero => omega
  | succ n =>
    have h := hc n (by omega)
    rw [hmul _ _ hx (Nat.pow_pos hr), hpow n] at h
    have hle : n ≤ n*v r := by
      simpa using Nat.mul_le_mul_left n (show 1 ≤ v r by omega)
    omega

#print axioms encode_lt
#print axioms encode_injective
#print axioms coset_cap
#print axioms part_separation
#print axioms ray_cap
end MultiplicativeCoset128
