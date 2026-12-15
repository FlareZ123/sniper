import Std

namespace Excess135

/-- The two-step cross-closure charge at a single self-covered shift.
    `B` is the common retained set, and `U` the exceptional represented
    offsets outside `B`. The two hypotheses assert closure under the two
    retained summands, with exceptions charged to `U`. -/
theorem inversionShift (B U : List Nat) (hB : B.Nodup)
    (m a a' : Nat)
    (ha : ∀ b ∈ B, b + a ≤ m → b + a ∈ B ∨ b + a ∈ U)
    (ha' : ∀ b ∈ B, b + a' ≤ m → b + a' ∈ B ∨ b + a' ∈ U) :
    (B.filter (fun b => decide (b + (a+a') ≤ m ∧ b+(a+a') ∉ B))).length
      ≤ 2 * U.length := by
  let I := B.filter (fun b => decide (b+(a+a') ≤ m ∧ b+(a+a') ∉ B))
  let p : Nat → Bool := fun b => decide (b+a ∈ B)
  let I₁ := I.filter (fun b => !p b)
  let I₂ := I.filter p
  have hI : I.Nodup := hB.filter _
  have hI₁ : I₁.Nodup := hI.filter _
  have hI₂ : I₂.Nodup := hI.filter _
  have hsub₁ : (I₁.map (fun b => b+a)) ⊆ U := by
    intro x hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
    have hb' : b ∈ I ∧ b+a ∉ B := by
      simpa [I₁,p] using hb
    have hb'' : b ∈ B ∧ b+(a+a') ≤ m ∧ b+(a+a') ∉ B := by
      simpa [I] using hb'.1
    exact (ha b hb''.1 (by omega)).resolve_left hb'.2
  have hsub₂ : (I₂.map (fun b => b+(a+a'))) ⊆ U := by
    intro x hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
    have hb' : b ∈ I ∧ b+a ∈ B := by
      simpa [I₂,p] using hb
    have hb'' : b ∈ B ∧ b+(a+a') ≤ m ∧ b+(a+a') ∉ B := by
      simpa [I] using hb'.1
    have hh := ha' (b+a) hb'.2 (by omega)
    rw [Nat.add_assoc] at hh
    exact hh.resolve_left hb''.2.2
  have hd₁ : (I₁.map (fun b => b+a)).Nodup := by
    apply List.Pairwise.map (R := fun x y : Nat => x ≠ y)
    · intro x y hxy hEq
      exact hxy (by omega)
    · exact hI₁
  have hd₂ : (I₂.map (fun b => b+(a+a'))).Nodup := by
    apply List.Pairwise.map (R := fun x y : Nat => x ≠ y)
    · intro x y hxy hEq
      exact hxy (by omega)
    · exact hI₂
  have hlen₁ := hd₁.length_le_of_subset hsub₁
  have hlen₂ := hd₂.length_le_of_subset hsub₂
  simp only [List.length_map] at hlen₁ hlen₂
  have hpart : I.length = I₁.length + I₂.length := by
    simp only [I₁,I₂,← List.countP_eq_length_filter]
    rw [Nat.add_comm]
    simpa using (List.length_eq_countP_add_countP p (l := I))
  change I.length ≤ 2 * U.length
  omega

/-- The inversion count at a nonnegative shift. -/
def invCount (B : List Nat) (m p : Nat) : Nat :=
  (B.filter (fun b => decide (b+p ≤ m ∧ b+p ∉ B))).length

/-- The cross-sum closure needed in the charging proof follows from the
    literal left and right fringe sets. -/
theorem inversionShiftFringe (L R B U : List Nat) (hB : B.Nodup)
    (hcommon : ∀ b, b ∈ B ↔ b ∈ L ∧ b ∈ R)
    (m p : Nat)
    (hU : ∀ x ∈ L, ∀ y ∈ R, x+y ≤ m → x+y ∉ B → x+y ∈ U)
    (hself : ∃ a ∈ L, ∃ a' ∈ L, p = a+a') :
    invCount B m p ≤ 2*U.length := by
  obtain ⟨a,ha,a',ha',rfl⟩ := hself
  have closure : ∀ a ∈ L, ∀ b ∈ B, b+a ≤ m → b+a ∈ B ∨ b+a ∈ U := by
    intro x hx b hb hle
    by_cases h : b+x ∈ B
    · exact Or.inl h
    · right
      rw [Nat.add_comm] at hle h ⊢
      exact hU x hx b ((hcommon b).mp hb).2 hle h
  exact inversionShift B U hB m a a' (closure a ha) (closure a' ha')

/-- A trivial bound for shifts without a self representation. -/
theorem inversionShiftTrivial (B : List Nat) (hB : B.Nodup) (m p : Nat) :
    invCount B m p ≤ m+1 := by
  have hsub : B.filter (fun b => decide (b+p ≤ m ∧ b+p ∉ B)) ⊆ List.range (m+1) := by
    intro b hb
    have hb' : b ∈ B ∧ b+p ≤ m ∧ b+p ∉ B := by simpa using hb
    apply List.mem_range.mpr
    omega
  have hnd : (B.filter (fun b => decide (b+p ≤ m ∧ b+p ∉ B))).Nodup := hB.filter (fun b => decide (b+p ≤ m ∧ b+p ∉ B))
  simpa [invCount] using hnd.length_le_of_subset hsub

/-- Weighted finite summation with a uniform good-shift and bad-shift bound. -/
theorem sumBound (S : List Nat) (f : Nat → Nat) (good : Nat → Bool) (a b : Nat)
    (ha : ∀ p ∈ S, good p = true → f p ≤ a)
    (hb : ∀ p ∈ S, good p = false → f p ≤ b) :
    (S.map f).sum ≤ a*(S.filter good).length + b*(S.filter (fun p => !good p)).length := by
  induction S with
  | nil => simp
  | cons p S ih =>
    have ht := ih (fun q hq => ha q (by simp [hq])) (fun q hq => hb q (by simp [hq]))
    cases h : good p with
    | false =>
      have hp := hb p (by simp) h
      simp [h, Nat.mul_add]
      omega
    | true =>
      have hp := ha p (by simp) h
      simp [h, Nat.mul_add]
      omega

/-- Aggregate inversion inequality I ≤ (2u+s)(m+1), with `good` any
    indicator of shifts known to be self-covered. -/
theorem inversionAggregate (L R B U : List Nat) (hB : B.Nodup)
    (hcommon : ∀ b, b ∈ B ↔ b ∈ L ∧ b ∈ R)
    (m : Nat)
    (hU : ∀ x ∈ L, ∀ y ∈ R, x+y ≤ m → x+y ∉ B → x+y ∈ U)
    (good : Nat → Bool)
    (hgood : ∀ p, good p = true → ∃ a ∈ L, ∃ a' ∈ L, p = a+a') :
    ((List.range (m+1)).map (invCount B m)).sum ≤
      (2*U.length + ((List.range (m+1)).filter (fun p => !good p)).length)*(m+1) := by
  have hh := sumBound (List.range (m+1)) (invCount B m) good (2*U.length) (m+1)
    (fun p _ hp => inversionShiftFringe L R B U hB hcommon m p hU (hgood p hp))
    (fun p _ _ => inversionShiftTrivial B hB m p)
  have hlen : ((List.range (m+1)).filter good).length ≤ m+1 := by
    simpa using List.length_filter_le good (List.range (m+1))
  have hmul := Nat.mul_le_mul_left (2*U.length) hlen
  rw [Nat.add_mul, Nat.mul_comm (((List.range (m+1)).filter (fun p => !good p)).length) (m+1)]
  omega

/-- Improved charge: if the terminal offset is missing from the cross
    sumset, the first step of a two-step self representation must leave B.
    Only a single exceptional offset is charged per initial point. -/
theorem missingShift (L R B U P : List Nat) (hB : B.Nodup)
    (hcommon : ∀ b, b ∈ B ↔ b ∈ L ∧ b ∈ R)
    (m p : Nat)
    (hU : ∀ x ∈ L, ∀ y ∈ R, x+y ≤ m → x+y ∉ B → x+y ∈ U)
    (hP : ∀ z ∈ P, z ≤ m ∧ ∀ x ∈ L, ∀ y ∈ R, x+y ≠ z)
    (hself : ∃ a ∈ L, ∃ a' ∈ L, p = a+a') :
    (B.filter (fun b => decide (b+p ∈ P))).length ≤ U.length := by
  obtain ⟨a,ha,a',ha',rfl⟩ := hself
  let I := B.filter (fun b => decide (b+(a+a') ∈ P))
  have sub : (I.map (fun b => b+a)) ⊆ U := by
    intro x hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
    have hb' : b ∈ B ∧ b+(a+a') ∈ P := by simpa [I] using hb
    have hp := hP _ hb'.2
    have hnot : b+a ∉ B := by
      intro h
      have hh := hp.2 a' ha' (b+a) ((hcommon _).mp h).2
      exact hh (by omega)
    have hh := hU a ha b ((hcommon _).mp hb'.1).2 (by omega) (by rwa [Nat.add_comm])
    rwa [Nat.add_comm] at hh
  have hn : (I.map (fun b => b+a)).Nodup := by
    apply List.Pairwise.map (R := fun x y : Nat => x ≠ y)
    · intro x y hxy hEq
      exact hxy (by omega)
    · exact hB.filter _
  simpa [I] using hn.length_le_of_subset sub

/-- The arithmetic and disjoint-representation part of exact tail padding.
    If fewer than `T - ceil(s/2)` holes lie below `T`, and `s ≥ T-1`,
    one unordered representation of `s` has both summands below T and
    avoids all holes. Each hole can block at most one candidate pair. -/
theorem tailSelfSafe (holes : List Nat) (T s : Nat)
    (hs : T ≤ s+1) (hholes : holes.length < T - (s+1)/2) :
    ∃ a b : Nat, a < T ∧ b < T ∧ a+b=s ∧ a∉holes ∧ b∉holes := by
  let lo := s+1-T
  let count := T-(s+1)/2
  let F := (List.range count).map (fun i => lo+i)
  have hcount : 0 < count := by omega
  have hf : ∀ a ∈ F, lo ≤ a ∧ a ≤ s/2 ∧ a<T ∧ s-a<T := by
    intro a ha
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
    have hlt := List.mem_range.mp hi
    dsimp [lo,count] at *
    omega
  apply Classical.byContradiction
  intro hn
  let blocker : Nat → Nat := fun a => if a ∈ holes then a else s-a
  have sub : (F.map blocker) ⊆ holes := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    have hh := hf a ha
    by_cases h : a∈holes
    · simp [blocker,h]
    · by_cases h' : s-a∈holes
      · simpa [blocker,h] using h'
      · exact False.elim (hn ⟨a,s-a,hh.2.2.1,hh.2.2.2,by omega,h,h'⟩)
  have hFn : F.Nodup := by
    apply List.Pairwise.map (R := fun x y : Nat => x ≠ y)
    · intro x y hxy hEq
      exact hxy (by omega)
    · exact List.nodup_range
  have hinj : ∀ a∈F, ∀ b∈F, blocker a = blocker b → a=b := by
    intro a ha b hb he
    have ha' := hf a ha
    have hb' := hf b hb
    by_cases haH : a∈holes <;> by_cases hbH : b∈holes <;>
      simp [blocker,haH,hbH] at he <;> omega
  have hnmap : (F.map blocker).Nodup := by
    change List.Pairwise (fun a b : Nat => a ≠ b) (F.map blocker)
    rw [List.pairwise_map]
    refine List.Pairwise.imp_of_mem (R := fun x y : Nat => x ≠ y) ?_ hFn
    intro a b ha hb hne he
    exact hne (hinj a ha b hb he)
  have hle := hnmap.length_le_of_subset sub
  simp [F, count] at hle
  omega

end Excess135
