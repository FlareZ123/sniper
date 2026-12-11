import Std

/-! Finite core of the multinacci spectrum argument. Bits are least-significant
first. All weights are integers here; homogeneous inequalities transfer to the
real recurrence by rational approximation of its initial weights. -/

namespace Multinacci40

def value (w : Nat → Int) (n : Nat) : List Bool → Int
  | [] => 0
  | b :: bs => (if b then w n else 0) + value w (n+1) bs

def runSum (w : Nat → Int) (n d : Nat) : Int :=
  value w n (List.replicate d true)

def admissible (d : Nat) (bs : List Bool) : Prop :=
  ¬ ∃ p s : List Bool, bs = p ++ List.replicate d true ++ s

theorem value_append (w : Nat → Int) (n : Nat) (xs ys : List Bool) :
    value w n (xs ++ ys) =
      value w n xs + value w (n+xs.length) ys := by
  induction xs generalizing n with
  | nil => simp [value]
  | cons b bs ih =>
    simp only [List.cons_append, value, List.length_cons, ih]
    have h : n+1+bs.length = n+(bs.length+1) := by omega
    rw [h]
    omega

theorem value_false_run (w : Nat → Int) (n d : Nat) :
    value w n (List.replicate d false) = 0 := by
  induction d generalizing n with
  | zero => rfl
  | succ d ih => simp [List.replicate_succ, value, ih]

theorem rewrite_carry (w : Nat → Int) (d : Nat)
    (hrec : ∀ n, w (n+d) = runSum w n d)
    (p s : List Bool) :
    value w 0 (p ++ List.replicate d true ++ [false] ++ s) =
      value w 0 (p ++ List.replicate d false ++ [true] ++ s) := by
  simp only [value_append, List.length_append, List.length_replicate,
    List.length_cons, List.length_nil, value, value_false_run]
  have h := hrec (0+p.length)
  unfold runSum at h
  simp at h ⊢
  omega

theorem rewrite_end (w : Nat → Int) (d : Nat)
    (hrec : ∀ n, w (n+d) = runSum w n d)
    (p : List Bool) :
    value w 0 (p ++ List.replicate d true) =
      value w 0 (p ++ List.replicate d false ++ [true]) := by
  simp only [value_append, List.length_append, List.length_replicate,
    value, value_false_run]
  have h := hrec (0+p.length)
  unfold runSum at h
  simp at h ⊢
  omega

theorem carry_decreases (d : Nat) (hd : 2 ≤ d) (p s : List Bool) :
    (p ++ List.replicate d false ++ [true] ++ s).count true <
      (p ++ List.replicate d true ++ [false] ++ s).count true := by
  simp [List.count_append, List.count_replicate]
  omega

theorem end_decreases (d : Nat) (hd : 2 ≤ d) (p : List Bool) :
    (p ++ List.replicate d false ++ [true]).count true <
      (p ++ List.replicate d true).count true := by
  simp [List.count_append, List.count_replicate]
  omega

-- Slide a run towards the most significant end until its next bit is zero
-- or the run reaches the end.
theorem locate_run (d : Nat) (p s : List Bool) :
    (∃ p' s', p ++ List.replicate d true ++ s =
       p' ++ List.replicate d true ++ [false] ++ s') ∨
    (∃ p', p ++ List.replicate d true ++ s = p' ++ List.replicate d true) := by
  induction s generalizing p with
  | nil => exact Or.inr ⟨p, by simp⟩
  | cons b bs ih =>
    cases b
    · exact Or.inl ⟨p, bs, by simp [List.append_assoc]⟩
    · have h :
          p ++ List.replicate d true ++ (true :: bs) =
            (p ++ [true]) ++ List.replicate d true ++ bs := by
        rw [← List.singleton_append]
        -- A constant run commutes with the adjacent singleton.
        have hh : List.replicate d true ++ [true] =
            [true] ++ List.replicate d true := by
          rw [← List.replicate_succ', List.replicate_succ]
          rfl
        simp only [List.append_assoc]
        rw [← List.append_assoc (List.replicate d true) [true] bs, hh]
        simp
      rw [h]
      exact ih (p ++ [true])

-- Uniform normalization: one normal word works for *every* weight
-- sequence satisfying the recurrence, not merely one numerical evaluation.
theorem normalize (d : Nat) (hd : 2 ≤ d) (xs : List Bool) :
    ∃ ys, admissible d ys ∧
      ∀ w : Nat → Int, (∀ n, w (n+d) = runSum w n d) →
        value w 0 ys = value w 0 xs := by
  classical
  have main : ∀ k : Nat, ∀ xs : List Bool, xs.count true = k →
      ∃ ys, admissible d ys ∧
        ∀ w : Nat → Int, (∀ n, w (n+d) = runSum w n d) →
          value w 0 ys = value w 0 xs := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro xs hx
      by_cases ha : admissible d xs
      · exact ⟨xs, ha, fun _ _ => rfl⟩
      · have hb : ∃ p s : List Bool, xs = p ++ List.replicate d true ++ s := by
          unfold admissible at ha
          exact Classical.byContradiction ha
        obtain ⟨p, s, hps⟩ := hb
        rcases locate_run d p s with h | h
        · obtain ⟨p', s', h'⟩ := h
          have he : xs = p' ++ List.replicate d true ++ [false] ++ s' := hps.trans h'
          let zs := p' ++ List.replicate d false ++ [true] ++ s'
          have hz : zs.count true < k := by
            rw [← hx, he]
            exact carry_decreases d hd p' s'
          obtain ⟨ys, hy, hv⟩ := ih _ hz zs rfl
          refine ⟨ys, hy, ?_⟩
          intro w hw
          rw [hv w hw, he]
          exact (rewrite_carry w d hw p' s').symm
        · obtain ⟨p', h'⟩ := h
          have he : xs = p' ++ List.replicate d true := hps.trans h'
          let zs := p' ++ List.replicate d false ++ [true]
          have hz : zs.count true < k := by
            rw [← hx, he]
            exact end_decreases d hd p'
          obtain ⟨ys, hy, hv⟩ := ih _ hz zs rfl
          refine ⟨ys, hy, ?_⟩
          intro w hw
          rw [hv w hw, he]
          exact (rewrite_end w d hw p').symm
  exact main _ xs rfl

theorem value_nonneg (w : Nat → Int) (hw : ∀ n, 0 ≤ w n)
    (n : Nat) (xs : List Bool) : 0 ≤ value w n xs := by
  induction xs generalizing n with
  | nil => simp [value]
  | cons b bs ih =>
    have h := ih (n+1)
    have h' := hw n
    cases b <;> simp [value] <;> omega

theorem value_le_run (w : Nat → Int) (hw : ∀ n, 0 ≤ w n)
    (n : Nat) (xs : List Bool) :
    value w n xs ≤ runSum w n xs.length := by
  induction xs generalizing n with
  | nil => simp [value, runSum]
  | cons b bs ih =>
    have h := ih (n+1)
    have h' := hw n
    cases b <;> simp [value, runSum, List.replicate_succ] at h ⊢ <;> omega

theorem missing_bit_bound (w : Nat → Int) (hw : ∀ n, 0 ≤ w n)
    (hm : ∀ a b, a ≤ b → w a ≤ w b)
    (n : Nat) (xs : List Bool) (hf : false ∈ xs) :
    value w n xs ≤ runSum w n xs.length - w n := by
  induction xs generalizing n with
  | nil => simp at hf
  | cons b bs ih =>
    cases b
    · have h := value_le_run w hw (n+1) bs
      simp [value, runSum, List.replicate_succ] at h ⊢
      omega
    · have hf' : false ∈ bs := by simpa using hf
      have h := ih (n+1) hf'
      have h' := hm n (n+1) (by omega)
      simp [value, runSum, List.replicate_succ] at h ⊢
      omega

theorem admissible_left (d : Nat) (xs ys : List Bool)
    (h : admissible d (xs ++ ys)) : admissible d xs := by
  intro ⟨p,s,hs⟩
  apply h
  exact ⟨p,s++ys, by simp [hs,List.append_assoc]⟩

theorem admissible_bound (d : Nat) (hd : 2 ≤ d) (w : Nat → Int)
    (hw : ∀ n, 0 ≤ w n) (hm : ∀ a b, a ≤ b → w a ≤ w b)
    (hrec : ∀ n, w (n+d) = runSum w n d)
    (c : Int) (hinit : ∀ k, k < d → runSum w 0 k ≤ w k - c)
    (xs : List Bool) (ha : admissible d xs) :
    value w 0 xs ≤ w xs.length - c := by
  have main : ∀ k : Nat, ∀ xs : List Bool, xs.length = k →
      admissible d xs → value w 0 xs ≤ w k - c := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro xs hk h
      by_cases hkd : k < d
      · have h1 := value_le_run w hw 0 xs
        rw [hk] at h1
        exact Int.le_trans h1 (hinit k hkd)
      · let lo := xs.take (k-d)
        let hi := xs.drop (k-d)
        have hlen : lo.length = k-d := by
          simp [lo, List.length_take, hk]
        have hlen' : hi.length = d := by
          simp [hi, List.length_drop, hk]; omega
        have hsplit : lo ++ hi = xs := List.take_append_drop _ _
        have hlo : admissible d lo := by
          apply admissible_left d lo hi
          rwa [hsplit]
        have hfalse : false ∈ hi := by
          apply Classical.byContradiction
          intro hf
          have heq : hi = List.replicate d true := by
            apply List.eq_replicate_iff.mpr
            refine ⟨hlen', ?_⟩
            intro b hb
            cases b
            · exact False.elim (hf hb)
            · rfl
          apply h
          exact ⟨lo, [], by rw [← hsplit, heq]; simp⟩
        have h1 := ih (k-d) (by omega) lo hlen hlo
        have h2 := missing_bit_bound w hw hm (k-d) hi hfalse
        rw [hlen'] at h2
        have h3 := hrec (k-d)
        have he : k-d+d = k := by omega
        rw [he] at h3
        rw [← hsplit, value_append, hlen]
        simp only [Nat.zero_add]
        omega
  exact main _ xs rfl ha

-- Lexicographic separation at the highest differing bit; arbitrary common
-- more-significant suffix cancels. The lower bound c transfers to real
-- weights by homogeneous rational approximation.
theorem highest_difference (d : Nat) (hd : 2 ≤ d) (w : Nat → Int)
    (hw : ∀ n, 0 ≤ w n) (hm : ∀ a b, a ≤ b → w a ≤ w b)
    (hrec : ∀ n, w (n+d) = runSum w n d)
    (c : Int) (hinit : ∀ k, k < d → runSum w 0 k ≤ w k - c)
    (u v t : List Bool) (hlen : u.length = v.length)
    (hu : admissible d u) :
    c ≤ value w 0 (v ++ [true] ++ t) -
      value w 0 (u ++ [false] ++ t) := by
  have h1 := admissible_bound d hd w hw hm hrec c hinit u hu
  have h2 := value_nonneg w hw 0 v
  simp only [value_append, List.length_append, List.length_cons,
    List.length_nil, value, Nat.zero_add] 
  rw [← hlen]
  simp
  omega

end Multinacci40

#print axioms Multinacci40.rewrite_carry
#print axioms Multinacci40.rewrite_end
#print axioms Multinacci40.carry_decreases
#print axioms Multinacci40.end_decreases
#print axioms Multinacci40.locate_run
#print axioms Multinacci40.normalize
#print axioms Multinacci40.value_nonneg
#print axioms Multinacci40.value_le_run
#print axioms Multinacci40.missing_bit_bound
#print axioms Multinacci40.admissible_bound
#print axioms Multinacci40.highest_difference
