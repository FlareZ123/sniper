import Std

namespace UniversalFibers72

structure System where
  size : Nat → Nat
  depth : Nat → Nat
  bit : Nat → Nat → Nat → Bool
  parent : Nat → Nat → Nat
  depth_ge : ∀ n, n ≤ depth n
  depth_mono : ∀ n, depth n ≤ depth (n+1)
  parent_valid : ∀ n i, i < size (n+1) → parent n i < size n
  parent_bit : ∀ n i j, i < size (n+1) → j < depth n →
    bit (n+1) i j = bit n (parent n i) j
  separate : ∀ n i k, i < size n → k < size n →
    (∀ j, j < depth n → bit n i j = bit n k j) → i = k

def Path (S : System) (f : Nat → Nat) : Prop :=
  (∀ n, f n < S.size n) ∧ (∀ n, S.parent n (f (n+1)) = f n)

def Realizes (S : System) (b : Nat → Bool) : Prop :=
  ∀ n, ∃ i, i < S.size n ∧ ∀ j, j < S.depth n → b j = S.bit n i j

theorem depth_le (S : System) {n m : Nat} (h : n ≤ m) : S.depth n ≤ S.depth m := by
  induction h with
  | refl => exact Nat.le_refl _
  | step h ih => exact Nat.le_trans ih (S.depth_mono _)

theorem bit_coherent (S : System) (f : Nat → Nat) (hf : Path S f)
    {n m j : Nat} (h : n ≤ m) (hj : j < S.depth n) :
    S.bit m (f m) j = S.bit n (f n) j := by
  induction h with
  | refl => rfl
  | step h ih =>
    rw [S.parent_bit _ _ _ (hf.1 _) (Nat.lt_of_lt_of_le hj (depth_le S h)), hf.2 _]
    exact ih

def decode (S : System) (f : Nat → Nat) (j : Nat) : Bool :=
  S.bit (j+1) (f (j+1)) j

theorem decode_bit (S : System) (f : Nat → Nat) (hf : Path S f)
    (n j : Nat) (hj : j < S.depth n) : decode S f j = S.bit n (f n) j := by
  unfold decode
  have hbase : j < S.depth (j+1) := Nat.lt_of_lt_of_le (Nat.lt_succ_self j) (S.depth_ge _)
  by_cases h : j+1 ≤ n
  · exact (bit_coherent S f hf h hbase).symm
  · exact bit_coherent S f hf (by omega) hj

theorem decode_realizes (S : System) (f : Nat → Nat) (hf : Path S f) :
    Realizes S (decode S f) := by
  intro n
  exact ⟨f n, hf.1 n, fun j hj => decode_bit S f hf n j hj⟩

noncomputable def encode (S : System) (b : Nat → Bool) (hb : Realizes S b) (n : Nat) : Nat :=
  Classical.choose (hb n)

theorem encode_spec (S : System) (b : Nat → Bool) (hb : Realizes S b) (n : Nat) :
    encode S b hb n < S.size n ∧ ∀ j, j < S.depth n → b j = S.bit n (encode S b hb n) j :=
  Classical.choose_spec (hb n)

theorem encode_path (S : System) (b : Nat → Bool) (hb : Realizes S b) :
    Path S (encode S b hb) := by
  constructor
  · intro n; exact (encode_spec S b hb n).1
  · intro n
    apply S.separate n _ _ (S.parent_valid _ _ (encode_spec S b hb (n+1)).1) (encode_spec S b hb n).1
    intro j hj
    rw [← S.parent_bit n _ j (encode_spec S b hb (n+1)).1 hj,
      ← (encode_spec S b hb (n+1)).2 j (Nat.lt_of_lt_of_le hj (S.depth_mono n)),
      (encode_spec S b hb n).2 j hj]

theorem decode_encode (S : System) (b : Nat → Bool) (hb : Realizes S b) :
    decode S (encode S b hb) = b := by
  funext j
  exact ((encode_spec S b hb (j+1)).2 j (Nat.lt_of_lt_of_le (Nat.lt_succ_self j) (S.depth_ge _))).symm

theorem encode_decode (S : System) (f : Nat → Nat) (hf : Path S f) :
    encode S (decode S f) (decode_realizes S f hf) = f := by
  funext n
  apply S.separate n _ _ (encode_spec S _ (decode_realizes S f hf) n).1 (hf.1 n)
  intro j hj
  rw [← (encode_spec S _ (decode_realizes S f hf) n).2 j hj, decode_bit S f hf n j hj]

-- A finite interval witness: enclosure pruning never excludes a true intersection.
theorem prune_sound (a b L H rlo rhi s r x : Int)
    (hs : L ≤ s ∧ s ≤ H) (hr : rlo ≤ r ∧ r ≤ rhi)
    (hx : a < x ∧ x < b ∧ s ≤ x ∧ x ≤ s+r) :
    L < b ∧ a < H+rhi := by omega

theorem cover_sound (a b L H rlo rhi s r x : Int)
    (hs : L ≤ s ∧ s ≤ H) (hr : rlo ≤ r ∧ r ≤ rhi)
    (hc : H ≤ a ∧ b ≤ L+rlo) (hx : a ≤ x ∧ x ≤ b) :
    s ≤ x ∧ x ≤ s+r := by omega

-- A generic binary comb has exactly a continuing spine and one isolated path
-- for each split. Its paths are precisely zero or a delayed constant.
def CombPath (f : Nat → Nat) : Prop :=
  (∀ n, f n ≤ n) ∧ (∀ n, f n = if f (n+1) = n+1 then 0 else f (n+1))

theorem comb_forward (f : Nat → Nat) (h : CombPath f) {n : Nat} (hp : f n > 0) :
    f (n+1) = f n := by
  have he := h.2 n
  split at he <;> omega

theorem comb_constant (f : Nat → Nat) (h : CombPath f) {n m : Nat}
    (hnm : n ≤ m) (hp : f n > 0) : f m = f n := by
  induction hnm with
  | refl => rfl
  | step hnm ih =>
    rw [comb_forward f h (by omega), ih]

theorem comb_classify (f : Nat → Nat) (h : CombPath f) :
    (∀ n, f n = 0) ∨ ∃ t, 0 < t ∧ ∀ n, f n = if n < t then 0 else t := by
  classical
  by_cases hz : ∀ n, f n = 0
  · exact Or.inl hz
  · obtain ⟨n, hn⟩ := Classical.not_forall.mp hz
    have hp : f n > 0 := by omega
    let t := f n
    have ht : 0 < t := hp
    have htn : t ≤ n := h.1 n
    right
    refine ⟨t, ht, ?_⟩
    intro m
    by_cases hmt : m < t
    · have hmn : m ≤ n := by omega
      have hm0 : f m = 0 := by
        by_cases hm : f m = 0
        · exact hm
        · have he := comb_constant f h hmn (by omega)
          have hbound := h.1 m
          dsimp [t] at hmt
          omega
      simp [hmt, hm0]
    · have htm : t ≤ m := by omega
      have htn' : f t = t := by
        have hb : ∀ l, t ≤ l → l ≤ n → f l = t := by
          intro l hl hln
          obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hln
          have aux : ∀ d l, l+d=n → t≤l → f l=t := by
            intro d
            induction d with
            | zero => intro l he _; simp at he; subst l; rfl
            | succ d ih =>
              intro l he hlt
              have hnext := ih (l+1) (by omega) (by omega)
              have hh := h.2 l
              rw [hnext] at hh
              have hneq : t ≠ l+1 := by omega
              simpa [hneq] using hh
          exact aux d l (by omega) hl
        exact hb t (Nat.le_refl _) htn
      have he := comb_constant f h htm (by omega)
      simp [hmt, he, htn']

theorem comb_delayed (t : Nat) (_ht : 0 < t) :
    CombPath (fun n => if n < t then 0 else t) := by
  constructor
  · intro n; dsimp; split <;> omega
  · intro n
    by_cases h : n < t
    · by_cases h' : n+1 < t
      · simp [h,h']
      · have he : t=n+1 := by omega
        simp [he]
    · have h' : ¬ n+1 < t := by omega
      have he : t ≠ n+1 := by omega
      simp [h,h',he]

#print axioms decode_realizes
#print axioms encode_path
#print axioms decode_encode
#print axioms encode_decode
#print axioms prune_sound
#print axioms cover_sound
#print axioms comb_classify
#print axioms comb_delayed
end UniversalFibers72
