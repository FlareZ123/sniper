import Std

namespace DeficitTwoOne103

/- The exact finite checker rejects only a reachable empty SP residual.
   These definitions use literal words and factor lists, not Parikh vectors. -/
abbrev Word (α : Type) := List α
abbrev Factors (C : List (Word α)) (xs : List (Word α)) : Prop :=
  ∀ w ∈ xs, w ∈ C

def UD (C : List (Word α)) : Prop :=
  ∀ xs ys, Factors C xs → Factors C ys → xs.flatten = ys.flatten → xs = ys

inductive SP (C : List (Word α)) : Word α → Prop where
  | seed {u v s} (hu : u ∈ C) (hv : v ∈ C) (hne : u ≠ v)
      (heq : u ++ s = v) : SP C s
  | short {s t w} (hr : SP C s) (hw : w ∈ C)
      (heq : w ++ t = s) : SP C t
  | long {s t w} (hr : SP C s) (hw : w ∈ C)
      (heq : s ++ t = w) : SP C t

def Witness (C : List (Word α)) (s : Word α) : Prop :=
  ∃ (u v : Word α) (xs ys : List (Word α)),
    u ≠ v ∧ Factors C (u :: xs) ∧ Factors C (v :: ys) ∧
      (u :: xs).flatten ++ s = (v :: ys).flatten

private theorem factors_snoc {C xs : List (Word α)} {w : Word α}
    (hx : Factors C xs) (hw : w ∈ C) : Factors C (xs ++ [w]) := by
  intro z hz
  simp only [List.mem_append, List.mem_singleton] at hz
  rcases hz with h | h
  · exact hx z h
  · simpa [h] using hw

theorem sp_witness {C : List (Word α)} {s : Word α}
    (h : SP C s) : Witness C s := by
  induction h with
  | seed hu hv hne heq =>
    refine ⟨_, _, [], [], hne, ?_, ?_, ?_⟩
    · intro w hw; simp at hw; subst w; exact hu
    · intro w hw; simp at hw; subst w; exact hv
    · simpa using heq
  | @short s t w hr hw heq ih =>
    rcases ih with ⟨u, v, xs, ys, hne, hx, hy, hxy⟩
    refine ⟨u, v, xs ++ [w], ys, hne, ?_, hy, ?_⟩
    · exact factors_snoc hx hw
    · simpa [List.flatten_append, List.append_assoc, heq] using hxy
  | @long s t w hr hw heq ih =>
    rcases ih with ⟨u, v, xs, ys, hne, hx, hy, hxy⟩
    refine ⟨v, u, ys, xs ++ [w], Ne.symm hne, hy, ?_, ?_⟩
    · exact factors_snoc hx hw
    · simp [List.flatten_append, List.append_assoc, ← heq, ← hxy]

theorem sp_empty_not_ud {C : List (Word α)} (h : SP C []) : ¬ UD C := by
  intro hud
  rcases sp_witness h with ⟨u, v, xs, ys, hn, hx, hy, hxy⟩
  have he := hud (u :: xs) (v :: ys) hx hy (by simpa using hxy)
  exact hn (List.cons.inj he).1

/- A color class consists of pairwise incompatible vertices. At most one
   chosen item per class is allowed. All weights are natural numbers. -/
def score (w : α → Nat) (xs : List α) : Nat := (xs.map w).sum

theorem single_class_bound (w : α → Nat) (xs : List α) (b : Nat)
    (hlen : xs.length ≤ 1) (hweight : ∀ x ∈ xs, w x ≤ b) : score w xs ≤ b := by
  cases xs with
  | nil => simp [score]
  | cons x xs =>
    cases xs with
    | nil => simpa [score] using hweight x (by simp)
    | cons y ys => simp at hlen

inductive ColorCertificate (w : α → Nat) : List (List α) → List Nat → Prop where
  | nil : ColorCertificate w [] []
  | cons {xs : List α} {xss : List (List α)} {b : Nat} {bs : List Nat}
      (hlen : xs.length ≤ 1) (hweight : ∀ x ∈ xs, w x ≤ b)
      (tail : ColorCertificate w xss bs) : ColorCertificate w (xs :: xss) (b :: bs)

theorem score_append (w : α → Nat) (xs ys : List α) :
    score w (xs ++ ys) = score w xs + score w ys := by
  simp [score, List.map_append, List.sum_append]

theorem color_certificate_bound {w : α → Nat} {classes : List (List α)} {bs : List Nat}
    (h : ColorCertificate w classes bs) : score w classes.flatten ≤ bs.sum := by
  induction h with
  | nil => simp [score]
  | cons hlen hweight tail ih =>
    simp only [List.flatten_cons, score_append, List.sum_cons]
    exact Nat.add_le_add (single_class_bound _ _ _ hlen hweight) ih

/- Independent branch enumeration. The literal C++ search prunes branches
   only by incompatibility (necessary for any feasible extension), an upper
   bound, or an SP empty witness. The list sublist relation is the exact
   include/omit search space. -/
def subsets : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (fun ys => x :: ys)

theorem sublist_mem_subsets {xs ys : List α} (h : ys.Sublist xs) : ys ∈ subsets xs := by
  induction h with
  | slnil => simp [subsets]
  | cons a h ih => exact List.mem_append_left _ ih
  | cons_cons a h ih => exact List.mem_append_right _ (List.mem_map.mpr ⟨_, ih, rfl⟩)

theorem rejection_complete (w : α → Nat) (ok : List α → Bool)
    (xs : List α) (target : Nat)
    (h : (subsets xs).all (fun ys => !(ok ys && decide (target ≤ score w ys))) = true)
    {ys : List α} (hs : ys.Sublist xs) (hok : ok ys = true) : score w ys < target := by
  have hm := sublist_mem_subsets hs
  have hcheck := List.all_eq_true.mp h ys hm
  simp [hok] at hcheck
  omega

/- The literal finite signed-tail objective. `true` is a, `false` is b.
   g(r,k) is [z^k](1-z)^(-r)/(1-3z).  The separate zero guards
   avoid truncated natural subtraction in a negative b-degree. -/
def g : Nat → Nat → Nat
  | 0, k => 3^k
  | _r+1, 0 => 1
  | r+1, k+1 => g (r+1) k + g r (k+1)
termination_by r k => r+k

def coefficient (i j S t : Nat) : Nat :=
  if S < t then 0
  else if i < j then g (j-i) (S-t)
  else if S < t+(i-j) then 0
  else 2^(i-j)*3^(S-t-(i-j))

def contribution (j S : Nat) (w : Word Bool) : Nat :=
  coefficient (w.count true) j S (w.count false)

def signedTail (C : List (Word Bool)) (j S : Nat) : Int :=
  (g j S : Int) - (score (contribution j S) C : Int)

theorem contribution_after_window (j S : Nat) (w : Word Bool)
    (h : S < w.count false) : contribution j S w = 0 := by
  simp [contribution, coefficient, h]

theorem score_truncate (C : List (Word Bool)) (j S : Nat) :
    score (contribution j S) (C.filter (fun w => decide (w.count false ≤ S))) =
      score (contribution j S) C := by
  induction C with
  | nil => rfl
  | cons w C ih =>
    by_cases h : w.count false ≤ S
    · simp [score] at ih ⊢
      simp [h, ih]
    · have hlt : S < w.count false := by omega
      have hz := contribution_after_window j S w hlt
      simp [score] at ih ⊢
      simp [h, ih, hz]

theorem signed_truncate (C : List (Word Bool)) (j S : Nat) :
    signedTail (C.filter (fun w => decide (w.count false ≤ S))) j S =
      signedTail C j S := by
  simp [signedTail, score_truncate]

theorem signed_extension (low high : List (Word Bool)) (j S : Nat) :
    signedTail (low ++ high) j S = signedTail low j S -
      (score (contribution j S) high : Int) := by
  simp [signedTail, score_append]
  omega

theorem exact_target (low high : List (Word Bool)) (j S : Nat)
    (h : (score (contribution j S) high : Int) < signedTail low j S + 1) :
    0 ≤ signedTail (low ++ high) j S := by
  rw [signed_extension]
  omega

#print axioms sp_witness
#print axioms sp_empty_not_ud
#print axioms single_class_bound
#print axioms color_certificate_bound
#print axioms sublist_mem_subsets
#print axioms rejection_complete
#print axioms contribution_after_window
#print axioms score_truncate
#print axioms signed_truncate
#print axioms signed_extension
#print axioms exact_target

end DeficitTwoOne103
