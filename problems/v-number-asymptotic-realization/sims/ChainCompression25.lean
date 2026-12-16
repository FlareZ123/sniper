import Std

namespace ChainCompression25

/-- A rank chain in all rows below n except the designated omitted row.
    Omission n means that no row is omitted. -/
def Chain (A : Nat → Nat → Prop) (n s omitted : Nat) (f : Nat → Nat) : Prop :=
  (∀ i, i < n → i ≠ omitted → A i (f i) ∧ f i < s) ∧
  (∀ i j, i < j → j < n → i ≠ omitted → j ≠ omitted → f i < f j)

/-- If every one-row deletion has a chain but the full set does not,
    every interior row has at least two distinct available ranks. -/
theorem interior_two_ranks (A : Nat → Nat → Prop) (n s i : Nat)
    (hi : 0 < i) (hj : i+1 < n)
    (del : ∀ o, o < n → ∃ f, Chain A n s o f)
    (nofull : ¬ ∃ f, Chain A n s n f) :
    ∃ a b, A i a ∧ A i b ∧ a < s ∧ b < s ∧ a ≠ b := by
  obtain ⟨f,hf⟩ := del (n-1) (by omega)
  obtain ⟨g,hg⟩ := del 0 (by omega)
  obtain ⟨hfa,hfs⟩ := hf.1 i (by omega) (by omega)
  obtain ⟨hga,hgs⟩ := hg.1 i (by omega) (by omega)
  by_cases h : f i = g i
  · exfalso
    apply nofull
    let k := fun j => if j ≤ i then f j else g j
    refine ⟨k, ?_, ?_⟩
    · intro j hn _
      by_cases hj' : j ≤ i
      · simpa [k, hj'] using hf.1 j hn (by omega)
      · simpa [k, hj'] using hg.1 j hn (by omega)
    · intro p q hpq hq _ _
      by_cases hqi : q ≤ i
      · have hpi : p ≤ i := by omega
        simpa [k, hpi, hqi] using hf.2 p q hpq hq (by omega) (by omega)
      · by_cases hpi : p ≤ i
        · have hfi : f p ≤ f i := by
            by_cases he : p=i
            · simp [he]
            · exact Nat.le_of_lt (hf.2 p i (by omega) (by omega) (by omega) (by omega))
          have hgi : g i < g q := hg.2 i q (by omega) hq (by omega) (by omega)
          have hfg : f p < g q := by omega
          simpa [k, hpi, hqi] using hfg
        · simpa [k, hpi, hqi] using hg.2 p q hpq hq (by omega) (by omega)
  · exact ⟨f i, g i, hfa, hga, hfs, hgs, h⟩

theorem endpoint_rank (A : Nat → Nat → Prop) (n s i : Nat)
    (hn : 2 ≤ n) (hi : i < n)
    (del : ∀ o, o < n → ∃ f, Chain A n s o f) :
    ∃ a, A i a ∧ a < s := by
  let o := if i=0 then 1 else 0
  have ho : o<n := by dsimp [o]; split <;> omega
  have hio : i≠o := by dsimp [o]; split <;> omega
  obtain ⟨f,hf⟩ := del o ho
  exact ⟨f i, hf.1 i hi hio⟩

/-- Explicit cutoff witness for s+1 rows and s ranks, using one flag at
    each end and two flags at every interior row. -/
def Cutoff (s i a : Nat) : Prop := (i < s ∧ a=i) ∨ (0<i ∧ i≤s ∧ a=i-1)

def skipRank (o i : Nat) : Nat := if i<o then i else i-1

theorem cutoff_deletion (s o : Nat) (hs : 1≤s) (ho : o<s+1) :
    Chain (Cutoff s) (s+1) s o (skipRank o) := by
  constructor
  · intro i hi hio
    unfold skipRank Cutoff
    split <;> omega
  · intro i j hij hj hio hjo
    unfold skipRank
    split <;> split <;> omega

/-- Every length-n increasing chain of nonnegative ranks has f(i)>=i. -/
theorem increasing_lower (f : Nat → Nat) (n : Nat)
    (h : ∀ i j, i<j → j<n → f i < f j) (i : Nat) (hi : i<n) : i ≤ f i := by
  induction i with
  | zero => omega
  | succ i ih => have h1 := h i (i+1) (by omega) hi; have h2 := ih (by omega); omega

theorem cutoff_no_full (s : Nat) : ¬ ∃ f, Chain (Cutoff s) (s+1) s (s+1) f := by
  intro h
  obtain ⟨f,hf⟩ := h
  have hlow : s ≤ f s := increasing_lower f (s+1) (by
    intro i j hij hj
    exact hf.2 i j hij hj (by omega) (by omega)) s (by omega)
  have hhigh := (hf.1 s (by omega) (by omega)).2
  omega

/-- A monotone map of a finite interval into itself has a fixed point.
    Used to show the greedy monotone path hits every weak rank chain. -/
theorem monotone_fixed_point (F : Nat → Nat) (L : Nat) (hL : 0<L)
    (mono : ∀ b c, b<c → c<L → F b≤F c)
    (bound : F (L-1)<L) : ∃ b, b<L ∧ F b=b := by
  by_cases h : ∃ b, b<L ∧ F b=b
  · exact h
  · exfalso
    have hl : ∀ b, b<L → b<F b := by
      intro b
      induction b with
      | zero =>
        intro hz
        have hn : F 0≠0 := by intro he; exact h ⟨0,hz,he⟩
        omega
      | succ b ih =>
        intro hb
        have he : F (b+1)≠b+1 := by intro he; exact h ⟨b+1,hb,he⟩
        have h1 := ih (by omega)
        have h2 := mono b (b+1) (by omega) hb
        omega
    have hc := hl (L-1) (by omega)
    omega

theorem path_distinct_ranks (row : Nat → Nat) (L b c : Nat)
    (mono : ∀ b c, b<c → c<L → row b≤row c)
    (hbc : b<c) (hc : c<L) : b+row b<c+row c := by
  have h := mono b c hbc hc
  omega

/-- Scalar minimization underlying the v-number at all missing-set levels. -/
theorem middle_bound (s t m a v : Nat) (hs : 1≤s) (ht : 1≤t)
    (hst : t≤s+1) (hm : 2*s+2≤m) (ha : 1≤a) :
    m-1+s*min v (2*a-1) ≤ m-t+(s+1-t)*v+2*(t-1)*a := by
  let c := min v (2*a-1)
  have hcv : c≤v := Nat.min_le_left ..
  have hca : c+1≤2*a := by
    have h := Nat.min_le_right v (2*a-1)
    dsimp [c]; omega
  have h1 := Nat.mul_le_mul_left (s+1-t) hcv
  have h2 := Nat.mul_le_mul_left (t-1) hca
  have hsplit : s*c = (s+1-t)*c+(t-1)*c := by
    rw [← Nat.add_mul]
    congr 1 <;> omega
  rw [Nat.mul_add, Nat.mul_one] at h2
  have h3 : 2*(t-1)*a=(t-1)*(2*a) := by
    rw [Nat.mul_comm 2 (t-1), Nat.mul_assoc]
  change m-1+s*c ≤ _
  rw [hsplit,h3]
  omega

theorem no_second_power_discount (m s a v : Nat) (hs : 1≤s)
    (hm : 2*s+2≤m) (ha : 1≤a) :
    m-1+s*min v (2*a-1) ≤ m+m*a-2 := by
  have hc : min v (2*a-1) ≤ 2*a := by
    have h := Nat.min_le_right v (2*a-1)
    omega
  have h1 := Nat.mul_le_mul_left s hc
  have h2 := Nat.mul_le_mul_right a hm
  rw [Nat.add_mul, Nat.mul_assoc] at h2
  rw [← Nat.mul_assoc s 2 a, Nat.mul_comm s 2, Nat.mul_assoc] at h1
  omega

theorem compressed_budgets (s C r : Nat) (hr : 1≤r) :
    (2*s+2-1+s*C, 2*s+2-1+s*(r-1)) = (s*(C+2)+1,s*(r+1)+1) := by
  have h : s*(r-1)+s=s*r := by
    calc
      s*(r-1)+s = s*(r-1)+s*1 := by rw [Nat.mul_one]
      _ = s*((r-1)+1) := by rw [Nat.mul_add]
      _ = s*r := by congr 1 <;> omega
  apply Prod.ext
  · change 2*s+2-1+s*C = s*(C+2)+1
    rw [Nat.mul_add, Nat.mul_comm s 2]
    omega
  · change 2*s+2-1+s*(r-1) = s*(r+1)+1
    rw [Nat.mul_add, Nat.mul_one]
    omega

theorem all_fields_profile (s : Nat) :
    (s*(min 24 (2*12-1)+2)+1,s*(18+1)+1)=(25*s+1,19*s+1) := by
  simp [Nat.mul_comm]

theorem non_two_profile (s : Nat) :
    (s*(min 18 (2*9-1)+2)+1,s*(13+1)+1)=(19*s+1,14*s+1) := by
  simp [Nat.mul_comm]

#print axioms interior_two_ranks
#print axioms endpoint_rank
#print axioms cutoff_deletion
#print axioms increasing_lower
#print axioms cutoff_no_full
#print axioms monotone_fixed_point
#print axioms path_distinct_ranks
#print axioms middle_bound
#print axioms no_second_power_discount
#print axioms compressed_budgets
#print axioms all_fields_profile
#print axioms non_two_profile

end ChainCompression25
