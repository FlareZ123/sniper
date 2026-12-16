import Std

namespace MixedCoreCounterexample
abbrev Word := List Bool

def fromString (s : String) : Word := s.toList.map (· == 'a')
def prefixFree (P : List Word) : Prop := P.Pairwise (fun u v => ¬ u <+: v ∧ ¬ v <+: u)
def uniquelyDecodable (C : List Word) : Prop :=
  ∀ xs ys : List Word, (∀ w ∈ xs, w ∈ C) → (∀ w ∈ ys, w ∈ C) →
    xs.flatten = ys.flatten → xs = ys

-- A finite residual certificate: all proper initial remainders and all
-- subsequent comparable remainders are in R, and the empty word is not.
def checkR (R : List Word) (u v : Word) : Bool :=
  !u.isPrefixOf v || (v.drop u.length ∈ R)
def initialCheck (C R : List Word) : Bool :=
  C.all (fun u => C.all (fun v => (u == v) || checkR R u v))
def stepCheck (C R : List Word) : Bool :=
  R.all (fun r => C.all (fun w => checkR R r w && checkR R w r))

theorem checkR_sound (R : List Word) (u v s : Word) (hc : checkR R u v = true)
    (he : u ++ s = v) : s ∈ R := by
  have hp : u.isPrefixOf v = true := List.isPrefixOf_iff_prefix.mpr ⟨s,he⟩
  simp only [checkR,hp,Bool.not_true,Bool.false_or] at hc
  rw [← he] at hc
  simpa using hc

theorem residual_excludes (C R : List Word) (h0 : [] ∉ R)
    (hs : stepCheck C R = true) (fuel : Nat) :
    ∀ xs ys : List Word, xs.length + ys.length ≤ fuel →
      (∀ w ∈ xs, w ∈ C) → (∀ w ∈ ys, w ∈ C) →
      ∀ r ∈ R, r ++ xs.flatten ≠ ys.flatten := by
  induction fuel with
  | zero =>
    intro xs ys hf hx hy r hr he
    cases xs <;> cases ys <;> simp_all
  | succ n ih =>
    intro xs ys hf hx hy r hr he
    cases ys with
    | nil => simp at he; exact h0 (by simpa [he.1] using hr)
    | cons y ys =>
      have hy0 : y ∈ C := hy y (by simp)
      have hyt : ∀ w ∈ ys, w ∈ C := fun w hw => hy w (by simp [hw])
      have hf' : xs.length + ys.length ≤ n := by simp at hf; omega
      have hs' := List.all_eq_true.mp (List.all_eq_true.mp hs r hr) y hy0
      simp only [Bool.and_eq_true] at hs'
      rw [List.flatten_cons] at he
      have hpr : r <+: (r ++ xs.flatten) := List.prefix_append _ _
      have hpy : y <+: (r ++ xs.flatten) := by rw [he]; exact List.prefix_append _ _
      rcases List.prefix_or_prefix_of_prefix hpr hpy with h | h
      · obtain ⟨s,heq⟩ := h
        have hsR := checkR_sound R r y s hs'.1 heq
        rw [← heq,List.append_assoc] at he
        have he' := List.append_cancel_left he
        exact ih ys xs (by omega) hyt hx s hsR he'.symm
      · obtain ⟨s,heq⟩ := h
        have hsR := checkR_sound R y r s hs'.2 heq
        rw [← heq,List.append_assoc] at he
        exact ih xs ys hf' hx hyt s hsR (List.append_cancel_left he)

theorem certificate_ud (C R : List Word) (hc : [] ∉ C) (h0 : [] ∉ R)
    (hi : initialCheck C R = true) (hs : stepCheck C R = true) : uniquelyDecodable C := by
  intro xs
  induction xs with
  | nil =>
    intro ys hx hy he
    cases ys with
    | nil => rfl
    | cons y ys =>
      have hy0 : y ∈ C := hy y (by simp)
      simp at he
      exact False.elim (hc (by simpa [he.1] using hy0))
  | cons x xs ih =>
    intro ys hx hy he
    have hx0 : x ∈ C := hx x (by simp)
    have hxt : ∀ w ∈ xs, w ∈ C := fun w hw => hx w (by simp [hw])
    cases ys with
    | nil => simp at he; exact False.elim (hc (by simpa [he.1] using hx0))
    | cons y ys =>
      have hy0 : y ∈ C := hy y (by simp)
      have hyt : ∀ w ∈ ys, w ∈ C := fun w hw => hy w (by simp [hw])
      rw [List.flatten_cons,List.flatten_cons] at he
      by_cases heq : x = y
      · subst y
        rw [ih ys hxt hyt (List.append_cancel_left he)]
      · have hpx : x <+: (x ++ xs.flatten) := List.prefix_append _ _
        have hpy : y <+: (x ++ xs.flatten) := by rw [he]; exact List.prefix_append _ _
        rcases List.prefix_or_prefix_of_prefix hpx hpy with h | h
        · obtain ⟨s,he'⟩ := h
          have hci := List.all_eq_true.mp (List.all_eq_true.mp hi x hx0) y hy0
          have hci' : checkR R x y = true := by simpa [initialCheck,heq] using hci
          have hsr := checkR_sound R x y s hci' he'
          rw [← he',List.append_assoc] at he
          have hrest := List.append_cancel_left he
          exact False.elim (residual_excludes C R h0 hs (ys.length+xs.length) ys xs (by omega) hyt hxt s hsr hrest.symm)
        · obtain ⟨s,he'⟩ := h
          have hci := List.all_eq_true.mp (List.all_eq_true.mp hi y hy0) x hx0
          have hci' : checkR R y x = true := by simpa [initialCheck,Ne.symm heq] using hci
          have hsr := checkR_sound R y x s hci' he'
          rw [← he',List.append_assoc] at he
          exact False.elim (residual_excludes C R h0 hs (xs.length+ys.length) xs ys (by omega) hxt hyt s hsr (List.append_cancel_left he))
def base : List Word := ["b", "bbbbabbbb", "abbbbbbabbbb", "abbbbbabbbb", "abbbbabbb", "bbabbba", "babba", "aba", "aa", "abbbabbbabbbb", "abbbbabbbabbb", "bbabbbbbabbba", "abbabbbabbbbb", "bbabbbababbbb", "abbbabbabbbbb", "ababbbabbbbbb", "abbabbabbbbbb", "bbabbbaabbbbb", "bbabbbbabbabb", "aabbbabbbbbbb", "ababbabbbbbbb", "aabbabbbbbbbb", "abbababbbbbbb", "abababbbbbbbb", "abbaabbbbbbbb", "aababbbbbbbbb", "abaabbbbbbbbb", "aaabbbbbbbbbb"].map fromString
def residuals : List Word := ["abba", "abbabb", "abbabbbbb", "abbb", "abbba", "abbbaabbbbb", "abbbababbbb", "abbbabbb", "abbbabbbb", "abbbb", "abbbbabbabb", "abbbbb", "abbbbbabbba", "abbbbbb", "abbbbbbb", "abbbbbbbb", "abbbbbbbbb", "abbbbbbbbbb", "babbb", "babbba", "babbbaabbbbb", "babbbababbbb", "babbbabbb", "babbbb", "babbbbabbabb", "babbbbb", "babbbbbabbba", "babbbbbb", "babbbbbbb", "babbbbbbbb", "babbbbbbbbb", "bbabbbb", "bbabbbbb", "bbabbbbbb", "bbabbbbbbb", "bbabbbbbbbb", "bbbabbbb", "bbbabbbbb", "bbbabbbbbb", "bbbabbbbbbb"].map fromString
def witness : List Word := ["b", "aa", "aba", "abbab", "abbbabb", "abbbbabbb", "abbbbbbbb", "abbbbbabbbb", "abbbbbbabbbb", "abbaabbbbbbbb", "abbbaabbbbbbb", "abbbababbbbbb", "abbbbaabbbbbb", "abbbbababbbbb", "abbbbabbabbbb", "abbbbbaabbbbb", "abbbbbababbbb", "abbbbbabbabbb", "abbbbbabbbabb", "abbbbbbaabbbb", "abbbbbbababbb", "abbbbbbabbabb", "abbbbbbabbbab", "abbbbbbbaabbb", "abbbbbbbababb", "abbbbbbbabbab", "abbaaabbbbbbb"].map fromString

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_ud : uniquelyDecodable base := by
  apply certificate_ud base residuals <;> decide

def wt (w : Word) : Nat := 2 ^ w.count true
def profile (C : List Word) (k : Nat) : Nat := ((C.filter (fun w => w.length == k)).map wt).sum
def pfCheck : List Word → Bool
  | [] => true
  | u::us => (us.all (fun v => !u.isPrefixOf v && !v.isPrefixOf u)) && pfCheck us

theorem pfCheck_sound (P : List Word) (h : pfCheck P = true) : prefixFree P := by
  unfold prefixFree
  induction P with
  | nil => simp
  | cons u us ih =>
    simp only [pfCheck,Bool.and_eq_true] at h
    apply List.pairwise_cons.mpr
    refine ⟨?_,ih h.2⟩
    intro v hv
    have he := List.all_eq_true.mp h.1 v hv
    simp only [Bool.and_eq_true,Bool.not_eq_true'] at he
    exact ⟨fun hp => by have hq := List.isPrefixOf_iff_prefix.mpr hp; rw [he.1] at hq; contradiction,
      fun hp => by have hq := List.isPrefixOf_iff_prefix.mpr hp; rw [he.2] at hq; contradiction⟩

theorem profile_zero_above (C : List Word) (K k : Nat) (hK : ∀ w ∈ C, w.length ≤ K)
    (hk : K < k) : profile C k = 0 := by
  have h : C.filter (fun w => w.length == k) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro w hw
    have hlen := hK w hw
    simp
    omega
  simp [profile,h]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_profile : prefixFree witness ∧ base.length = 28 ∧ witness.length = 27 ∧
    ∀ k, profile base k = profile witness k := by
  refine ⟨pfCheck_sound _ (by decide),by decide,by decide,?_⟩
  intro k
  by_cases hk : k < 14
  · have hc : (List.range 14).all (fun n => decide (profile base n = profile witness n)) = true := by decide
    exact of_decide_eq_true (List.all_eq_true.mp hc k (List.mem_range.mpr hk))
  · have hb : base.all (fun w => decide (w.length ≤ 13)) = true := by decide
    have hw : witness.all (fun w => decide (w.length ≤ 13)) = true := by decide
    rw [profile_zero_above base 13 k (fun w hm => of_decide_eq_true (List.all_eq_true.mp hb w hm)) (by omega),
      profile_zero_above witness 13 k (fun w hm => of_decide_eq_true (List.all_eq_true.mp hw w hm)) (by omega)]

def score (C : List Word) (S : Nat) : Nat := (C.map (fun w =>
  if w.count true = 2 then S+1-w.count false else
  if w.count true = 3 ∧ w.count false ≤ S then 1 else 0)).sum

def capacity (S t : Nat) : Nat := ((List.range t).map (fun s => S+1-s)).sum

theorem base_overfull : base.Nodup ∧ score base 10 = 61 ∧ capacity 10 8 = 60 := by decide

/-- Integer inequality behind the scaled cardinality loss. x=extra two-a leaves,
    m=missing three-a leaves, z=number of higher-a leaves. -/
theorem cardinalityLoss (k x m z : Nat) (hx : x ≤ k) (hm : k*(k+1) ≤ 2*m)
    (hmass : 4*x+16*z ≤ 8*m) : k*k+4*x+4*z ≤ 2*k+4*m := by
  have hk : k*(k+1)=k*k+k := by simp [Nat.mul_add]
  omega

#print axioms base_ud
#print axioms base_overfull
#print axioms witness_profile
#print axioms cardinalityLoss
end MixedCoreCounterexample
