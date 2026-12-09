import Std

/-! Independent mixed-deletion core for anchored vincular expressions.
No Mathlib, no new axioms. The function theorem below uses integer values;
replace Int by an additive commutative group for real signed expressions.
The manuscript supplies the literal tuple-to-cube correspondence. -/
namespace MahonianDeletion47

def delta : Nat → (List Bool → Int) → Int
  | 0, f => f []
  | n+1, f => delta n (fun s => f (true :: s)) - delta n (fun s => f (false :: s))

theorem delta_congr (n : Nat) (f g : List Bool → Int)
    (h : ∀ s, s.length = n → f s = g s) : delta n f = delta n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    simp only [delta]
    rw [ih (fun s => f (true::s)) (fun s => g (true::s)) (fun s hs => h (true::s) (by simp [hs]))]
    rw [ih (fun s => f (false::s)) (fun s => g (false::s)) (fun s hs => h (false::s) (by simp [hs]))]

theorem delta_const_zero (n : Nat) : delta n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [delta, ih]

theorem delta_zero (n : Nat) (f : List Bool → Int)
    (h : ∀ s, s.length = n → f s = 0) : delta n f = 0 := by
  rw [delta_congr n f (fun _ => 0) h, delta_const_zero]

theorem delta_add (n : Nat) (f g : List Bool → Int) :
    delta n (fun s => f s + g s) = delta n f + delta n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    simp only [delta, ih]
    omega

theorem delta_mul (n : Nat) (c : Int) (f : List Bool → Int) :
    delta n (fun s => c * f s) = c * delta n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [delta, ih, Int.mul_sub]

theorem delta_sum (n : Nat) (fs : List (List Bool → Int)) :
    delta n (fun s => (fs.map (fun f => f s)).sum) = (fs.map (delta n)).sum := by
  induction fs with
  | nil => simp [delta_const_zero]
  | cons f fs ih => simp only [List.map_cons, List.sum_cons, delta_add, ih]

/-- `none` is an unconstrained optional position. `some true` means selected;
    `some false` means deleted to make a required adjacency. -/
def cube : List (Option Bool) → List Bool → Int
  | [], [] => 1
  | none :: cs, _ :: s => cube cs s
  | some b :: cs, a :: s => if a = b then cube cs s else 0
  | _, _ => 0

theorem cube_delta_none (cs : List (Option Bool)) (h : none ∈ cs) :
    delta cs.length (cube cs) = 0 := by
  induction cs with
  | nil => simp at h
  | cons c cs ih =>
    cases c with
    | none => simp [cube, delta]
    | some b =>
      have hn : none ∈ cs := by simpa using h
      cases b <;> simp [cube, delta, ih hn, delta_const_zero]

theorem cube_delta_true (n : Nat) :
    delta n (cube (List.replicate n (some true))) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, delta, cube, ih, delta_const_zero]

theorem delta_full (n : Nat) (f : List Bool → Int)
    (h : ∀ s, s.length = n → s ≠ List.replicate n true → f s = 0) :
    delta n f = f (List.replicate n true) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    have ht : ∀ s : List Bool, s.length = n → s ≠ List.replicate n true → f (true::s) = 0 := by
      intro s hs hne
      apply h (true::s) (by simp [hs])
      simpa [List.replicate_succ] using hne
    have hf : ∀ s : List Bool, s.length = n → f (false::s) = 0 := by
      intro s hs
      apply h (false::s) (by simp [hs])
      simp [List.replicate_succ]
    simp only [delta, List.replicate_succ]
    rw [ih _ ht, delta_zero _ _ hf]
    simp

/-- Adjacent fixed-selected pairs bound the number of viable required gaps
    containing a deleted optional position. `true` marks an optional selected
    position. -/
def fixedCount : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 0 else 1) + fixedCount bs

def fixedEdges : List Bool → Nat
  | [] => 0
  | [_] => 0
  | a::b::bs => (if !a && !b then 1 else 0) + fixedEdges (b::bs)

theorem fixedEdges_bound (bs : List Bool) :
    fixedEdges bs + (if fixedCount bs = 0 then 0 else 1) ≤ fixedCount bs := by
  induction bs with
  | nil => decide
  | cons a bs ih =>
    cases bs with
    | nil => cases a <;> decide
    | cons b bs =>
      cases a <;> cases b <;> simp [fixedCount, fixedEdges] at * <;> omega

theorem fixedCount_le_length (bs : List Bool) : fixedCount bs ≤ bs.length := by
  induction bs with
  | nil => decide
  | cons b bs ih => cases b <;> simp [fixedCount] <;> omega

/-- Literal selected/deleted support count: u optional selected positions,
    b deleted positions in viable required gaps, f fixed selected positions.
    Any deleted variable sits between two consecutive fixed selections. -/
theorem support_count (k u b f : Nat)
    (hk : k = u+f) (hb : b = 0 ∨ b+1 ≤ f) : u+b ≤ k := by omega

theorem full_support_no_fixed_or_deleted (D k u b f : Nat)
    (hk : k = u+f) (hD : k ≤ D) (hs : D ≤ u+b)
    (hb : b = 0 ∨ b+1 ≤ f) : k = D ∧ u = D ∧ b = 0 ∧ f = 0 := by omega

/-- Interleave optional letters with immutable separators. A prefix letter and
    the separators protect both word endpoints. -/
def sub (ps : List (Nat × Nat)) (s : List Bool) : List Nat :=
  match ps, s with
  | [], _ => []
  | (v,f)::ps, b::s => (if b then [v,f] else [f]) ++ sub ps s
  | _, [] => []

def full (ps : List (Nat × Nat)) : List Nat := ps.flatMap (fun p => [p.1,p.2])

theorem sub_full (ps : List (Nat × Nat)) :
    sub ps (List.replicate ps.length true) = full ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih => rcases p with ⟨v,f⟩; simp [sub, full, List.replicate_succ, ih]

theorem full_length (ps : List (Nat × Nat)) : (full ps).length = 2*ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [full] at *; omega

theorem sub_length_le (ps : List (Nat × Nat)) (s : List Bool) :
    (sub ps s).length ≤ 2*ps.length := by
  induction ps generalizing s with
  | nil => simp [sub]
  | cons p ps ih =>
    rcases p with ⟨v,f⟩
    cases s with
    | nil => simp [sub]
    | cons b s => cases b <;> simp [sub] <;> have := ih s <;> omega

theorem sub_length_lt (ps : List (Nat × Nat)) (s : List Bool)
    (hs : s.length = ps.length) (hne : s ≠ List.replicate ps.length true) :
    (sub ps s).length < 2*ps.length := by
  induction ps generalizing s with
  | nil => simp at hs; subst s; exact False.elim (hne rfl)
  | cons p ps ih =>
    rcases p with ⟨v,f⟩
    cases s with
    | nil => simp at hs
    | cons b s =>
      have hlen : s.length = ps.length := by simpa using hs
      cases b with
      | false => simp [sub]; have := sub_length_le ps s; omega
      | true =>
        have hne' : s ≠ List.replicate ps.length true := by simpa [List.replicate_succ] using hne
        have := ih s hlen hne'
        simp [sub]; omega

theorem split_pairs (D : Nat) (w : List Nat) (h : 2*D ≤ w.length) :
    ∃ ps tail, ps.length = D ∧ full ps ++ tail = w := by
  induction D generalizing w with
  | zero => exact ⟨[],w,rfl,rfl⟩
  | succ D ih =>
    cases w with
    | nil => simp at h
    | cons a w =>
      cases w with
      | nil => simp at h; omega
      | cons b w =>
        have h' : 2*D ≤ w.length := by simp at h; omega
        obtain ⟨ps,tail,hps,hw⟩ := ih w h'
        refine ⟨(a,b)::ps,tail,by simp [hps],?_⟩
        simp [full] at hw ⊢
        exact hw

def deletion (F : List Nat → Int) (a : Nat) (ps : List (Nat × Nat)) (tail : List Nat) : Int :=
    delta ps.length (fun s => F (a :: (sub ps s ++ tail)))

/-- A length-`D` separated optional set whose mixed difference always
vanishes gives finite determination through 2D (both endpoints fixed). -/
theorem finite_zero_of_vanishing (F : List Nat → Int) (D : Nat)
    (hbase : ∀ w, w.length ≤ 2*D → F w = 0)
    (hdel : ∀ a ps tail, ps.length = D → deletion F a ps tail = 0) :
    ∀ w, F w = 0 := by
  intro w
  generalize he : w.length = n
  induction n using Nat.strongRecOn generalizing w with
  | ind n ih =>
    by_cases h : n ≤ 2*D
    · apply hbase; omega
    · cases w with
      | nil => simp at he; omega
      | cons a w =>
        have h' : 2*D ≤ w.length := by simp at he; omega
        obtain ⟨ps,tail,hps,hw⟩ := split_pairs D w h'
        have hshort : ∀ s, s.length = ps.length → s ≠ List.replicate ps.length true → F (a::(sub ps s ++ tail)) = 0 := by
          intro s hs hne
          have hl := sub_length_lt ps s hs hne
          have hf := full_length ps
          apply ih (a::(sub ps s ++ tail)).length
          · simp only [List.length_cons, List.length_append]
            rw [← hw] at he
            simp only [List.length_cons, List.length_append] at he
            omega
          · rfl
        have hh := delta_full ps.length (fun s => F (a::(sub ps s ++ tail))) hshort
        have hz := hdel a ps tail hps
        rw [deletion, hh, sub_full, hw] at hz
        exact hz

/-- For unrestricted anchored patterns the mixed difference extracts one
coefficient; in particular it is independent of the suffix tail. Therefore
vanishing through 2D+1 determines every longer word. -/
theorem finite_zero_of_tail_invariance (F : List Nat → Int) (D : Nat)
    (hbase : ∀ w, w.length ≤ 2*D+1 → F w = 0)
    (hdel : ∀ a ps tail, ps.length = D → deletion F a ps tail = deletion F a ps []) :
    ∀ w, F w = 0 := by
  apply finite_zero_of_vanishing F D
  · intro w hw; apply hbase; omega
  · intro a ps tail hps
    rw [hdel a ps tail hps, deletion]
    apply delta_zero
    intro s hs
    apply hbase
    have := sub_length_le ps s
    simp only [List.append_nil, List.length_cons]
    omega

#print axioms delta_sum
#print axioms cube_delta_none
#print axioms cube_delta_true
#print axioms fixedEdges_bound
#print axioms full_support_no_fixed_or_deleted
#print axioms finite_zero_of_vanishing
#print axioms finite_zero_of_tail_invariance
end MahonianDeletion47
