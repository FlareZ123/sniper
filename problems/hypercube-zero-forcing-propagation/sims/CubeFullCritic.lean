import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace CubeCritic
abbrev U := BitVec 32

def vertices : List Nat := List.range 64

def nbr (v : Nat) : List Nat := [v ^^^ 1, v ^^^ 2, v ^^^ 4, v ^^^ 8, v ^^^ 16, v ^^^ 32]

def xorSum (f : Nat → Bool) : List Nat → Bool
  | [] => false
  | v::vs => f v ^^ xorSum f vs

def coeffs (v : Nat) : List Nat :=
  if v < 32 then [v] else
    let u := v - 32
    [u ^^^ 1, u ^^^ 2, u ^^^ 4, u ^^^ 8, u ^^^ 16]

def code (x : U) (v : Nat) : Bool := xorSum x.getLsbD (coeffs v)

def row (v : Nat) : List Nat := (nbr v).flatMap coeffs

def pairlist (l : List Nat) : List Nat := l.flatMap (fun i => [i,i])

def rowHalf (v : Nat) : List Nat := (List.range 32).flatMap (fun i => List.replicate ((row v).count i / 2) i)

theorem row_pairs : ∀ v : Fin 64, (row v.val).Perm (pairlist (rowHalf v.val)) := by decide

theorem xorSum_append (f : Nat → Bool) (a b : List Nat) :
    xorSum f (a ++ b) = (xorSum f a ^^ xorSum f b) := by
  induction a with
  | nil => simp [xorSum]
  | cons a as ih => simp [xorSum, ih]

theorem xorSum_perm (f : Nat → Bool) {a b : List Nat} (h : a.Perm b) : xorSum f a = xorSum f b := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [xorSum, ih]
  | swap a b l => simp [xorSum, Bool.xor_left_comm]
  | trans _ _ i j => exact i.trans j

theorem xorSum_pairs (f : Nat → Bool) (a : List Nat) : xorSum f (pairlist a) = false := by
  induction a with
  | nil => rfl
  | cons a as ih =>
    change (f a ^^ (f a ^^ xorSum f (pairlist as))) = false
    simp [ih]

theorem xorSum_flatMap (f : Nat → Bool) (c : Nat → List Nat) (a : List Nat) :
    xorSum f (a.flatMap c) = xorSum (fun i => xorSum f (c i)) a := by
  induction a with
  | nil => rfl
  | cons a as ih => simp [List.flatMap_cons, xorSum_append, xorSum, ih]

theorem code_parity (x : U) (v : Nat) (hv : v ∈ vertices) : xorSum (code x) (nbr v) = false := by
  have hlt : v < 64 := List.mem_range.1 hv
  have hp := row_pairs ⟨v,hlt⟩
  have he := xorSum_perm x.getLsbD hp
  rw [xorSum_pairs] at he
  rw [row, xorSum_flatMap] at he
  exact he

theorem xorSum_diff (f g : Nat → Bool) (l : List Nat) :
    xorSum (fun v => f v ^^ g v) l = (xorSum f l ^^ xorSum g l) := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    simp only [xorSum, ih]
    generalize f a = p
    generalize g a = q
    generalize xorSum f as = r
    generalize xorSum g as = s
    cases p <;> cases q <;> cases r <;> cases s <;> decide

def white (b : List Nat) (u : Nat) : List Nat := (nbr u).filter (fun v => !b.contains v)

def force (b : List Nat) (u : Nat) : Option Nat :=
  if b.contains u then
    match white b u with
    | [v] => some v
    | _ => none
  else none

def targets (b : List Nat) : List Nat := vertices.filterMap (force b)

def next (b : List Nat) : List Nat := b ++ targets b

def run : Nat → List Nat → List Nat
  | 0, b => b
  | k+1, b => run k (next b)

def complete (b : List Nat) : Bool := vertices.all b.contains

theorem xorSum_filter (f : Nat → Bool) (b l : List Nat) (h : ∀ v ∈ b, f v = false) :
    xorSum f l = xorSum f (l.filter (fun v => !b.contains v)) := by
  induction l with
  | nil => rfl
  | cons a as ih =>
    by_cases ha : a ∈ b
    · have hba : b.contains a = true := List.contains_iff_mem.2 ha
      simp [xorSum, ha, h a ha, ih]
    · have hba : b.contains a = false := by simpa [List.contains_iff_mem] using ha
      simp [xorSum, ha, ih]

theorem force_white {b : List Nat} {u v : Nat} (h : force b u = some v) : white b u = [v] := by
  unfold force at h
  split at h
  · split at h <;> simp_all
  · simp at h

theorem next_preserves (f : Nat → Bool) (b : List Nat)
    (hp : ∀ u ∈ vertices, xorSum f (nbr u) = false)
    (hb : ∀ v ∈ b, f v = false) : ∀ v ∈ next b, f v = false := by
  intro v hv
  rw [next, List.mem_append] at hv
  rcases hv with hv | hv
  · exact hb v hv
  · obtain ⟨u, hu, hforce⟩ := List.mem_filterMap.1 hv
    have hw := force_white hforce
    have hf := xorSum_filter f b (nbr u) hb
    change xorSum f (nbr u) = xorSum f (white b u) at hf
    rw [hp u hu, hw] at hf
    simpa [xorSum] using hf.symm

theorem run_preserves (f : Nat → Bool) (k : Nat) (b : List Nat)
    (hp : ∀ u ∈ vertices, xorSum f (nbr u) = false)
    (hb : ∀ v ∈ b, f v = false) : ∀ v ∈ run k b, f v = false := by
  induction k generalizing b with
  | zero => exact hb
  | succ k ih => exact ih (next b) (next_preserves f b hp hb)

theorem map_eq_on {α β : Type} (f g : α → β) (l : List α) (h : l.map f = l.map g) : ∀ a ∈ l, f a = g a := by
  induction l with
  | nil => simp
  | cons a as ih =>
    simp only [List.map_cons, List.cons.injEq] at h
    intro v hv
    rcases List.mem_cons.1 hv with he | hm
    · subst v; exact h.1
    · exact ih h.2 v hm

theorem recover (b : List Nat) (k : Nat) (h : complete (run k b) = true) (x y : U)
    (he : b.map (code x) = b.map (code y)) : x = y := by
  let f := fun v => code x v ^^ code y v
  have hp : ∀ u ∈ vertices, xorSum f (nbr u) = false := by
    intro u hu
    simp [f, xorSum_diff, code_parity x u hu, code_parity y u hu]
  have hb : ∀ v ∈ b, f v = false := by
    intro v hv
    simp [f, map_eq_on (code x) (code y) b he v hv]
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have hiv : i ∈ vertices := List.mem_range.2 (by omega)
  have hr : i ∈ run k b := List.contains_iff_mem.1 ((List.all_eq_true.1 h) i hiv)
  have hf := run_preserves f k b hp hb i hr
  change (code x i ^^ code y i) = false at hf
  simp [code, coeffs, hi, xorSum] at hf
  exact hf

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (fun l => false::l) ++ (words n).map (fun l => true::l)

theorem words_len (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [words, ih, Nat.pow_succ]; omega

theorem mem_words (l : List Bool) : l ∈ words l.length := by
  induction l with
  | nil => simp [words]
  | cons a as ih =>
    cases a <;> simp [words, List.mem_map, ih]

def outputs (b : List Nat) : List (List Bool) :=
  (List.finRange (2^32)).map (fun i => b.map (code (BitVec.ofFin i)))

theorem outputs_nodup (b : List Nat) (k : Nat) (h : complete (run k b) = true) : (outputs b).Nodup := by
  unfold outputs
  change (List.map _ _).Pairwise (fun a d => a ≠ d)
  rw [List.pairwise_map]
  exact (List.nodup_finRange (2^32)).imp (fun {a d} hne he => hne (congrArg BitVec.toFin (recover b k h (BitVec.ofFin a) (BitVec.ofFin d) he)))

theorem minimum_bound (b : List Nat) (k : Nat) (h : complete (run k b) = true) : 32 ≤ b.length := by
  have hs : outputs b ⊆ words b.length := by
    intro l hl
    obtain ⟨i, _, rfl⟩ := List.mem_map.1 hl
    simpa only [List.length_map] using mem_words (b.map (code (BitVec.ofFin i)))
  have hlen := (outputs_nodup b k h).length_le_of_subset hs
  simp only [outputs, List.length_map, List.length_finRange, words_len] at hlen
  by_cases hn : 32 ≤ b.length
  · exact hn
  · have hk : b.length < 32 := by omega
    have hlt : 2^b.length < 2^32 := Nat.pow_lt_pow_right (by decide) hk
    omega

def initial : List Nat := [0,3,6,8,12,13,15,16,18,19,20,21,23,24,25,26,28,38,39,41,42,44,45,46,49,50,53,55,57,58,60,62]

theorem initialCount : initial.length = 32 := by decide

theorem initialValid : initial.Nodup ∧ (∀ v ∈ initial, v ∈ vertices) := by decide

theorem done18 : complete (run 18 initial) = true := by decide

theorem notDoneEarlier : (List.range 18).all (fun n => !complete (run n initial)) = true := by decide

theorem exact_counterexample :
    initial.Nodup ∧ (∀ v ∈ initial, v ∈ vertices) ∧ initial.length = 32 ∧
    complete (run 18 initial) = true ∧
    (∀ n < 18, complete (run n initial) = false) ∧
    (∀ b k, complete (run k b) = true → initial.length ≤ b.length) := by
  refine ⟨initialValid.1, initialValid.2, initialCount, done18, ?_, ?_⟩
  · intro n hn
    have hh := List.all_eq_true.1 notDoneEarlier n (List.mem_range.2 hn)
    simpa using hh
  · intro b k h
    rw [initialCount]
    exact minimum_bound b k h

-- Every listed neighborhood consists of six distinct genuine cube vertices.
theorem neighbor_valid : ∀ u : Fin 64, (nbr u.val).Nodup ∧
    (∀ v ∈ nbr u.val, v ∈ vertices) := by decide

-- A legal parallel round may use any subset of the available forces, and
-- may repeat a target in its list representation; membership is the set semantics.
def legalRound (b c : List Nat) : Prop := b ⊆ c ∧ c ⊆ next b

theorem force_blue {b : List Nat} {u v : Nat} (h : force b u = some v) : u ∈ b := by
  unfold force at h
  split at h
  · rename_i hblue
    exact List.contains_iff_mem.1 hblue
  · simp at h

theorem white_nested {b c : List Nat} (h : b ⊆ c) (u : Nat) :
    white c u = (white b u).filter (fun v => !c.contains v) := by
  unfold white
  rw [List.filter_filter]
  apply List.filter_congr
  intro v hv
  by_cases hc : v ∈ c
  · simp [hc]
  · have hb : v ∉ b := fun hv => hc (h hv)
    simp [hc, hb]

theorem next_monotone {b c : List Nat} (h : b ⊆ c) : next b ⊆ next c := by
  intro v hv
  rw [next, List.mem_append] at hv ⊢
  rcases hv with hv | hv
  · exact Or.inl (h hv)
  · obtain ⟨u, hu, hf⟩ := List.mem_filterMap.1 hv
    by_cases hc : v ∈ c
    · exact Or.inl hc
    · have huc : u ∈ c := h (force_blue hf)
      have hw : white c u = [v] := by
        rw [white_nested h u, force_white hf]
        simp [hc]
      have hfc : force c u = some v := by
        unfold force
        simp [huc, hw]
      exact Or.inr (List.mem_filterMap.2 ⟨u,hu,hfc⟩)

def legalSchedule : Nat → List Nat → List Nat → Prop
  | 0, b, c => b ⊆ c ∧ c ⊆ b
  | k+1, b, c => ∃ a, legalRound b a ∧ legalSchedule k a c

theorem run_monotone (k : Nat) {b c : List Nat} (h : b ⊆ c) : run k b ⊆ run k c := by
  induction k generalizing b c with
  | zero => exact h
  | succ k ih => exact ih (next_monotone h)

theorem greedy_dominates (k : Nat) {b c : List Nat} (h : legalSchedule k b c) : c ⊆ run k b := by
  induction k generalizing b c with
  | zero => exact h.2
  | succ k ih =>
    obtain ⟨a,ha,hs⟩ := h
    exact List.Subset.trans (ih hs) (run_monotone k ha.2)

theorem greedy_legal (k : Nat) (b : List Nat) : legalSchedule k b (run k b) := by
  induction k generalizing b with
  | zero => exact ⟨List.Subset.refl _,List.Subset.refl _⟩
  | succ k ih =>
    refine ⟨next b, ⟨?_,List.Subset.refl _⟩, ih (next b)⟩
    intro v hv
    exact List.mem_append_left _ hv

theorem complete_mono {b c : List Nat} (h : b ⊆ c) (hb : complete b = true) : complete c = true := by
  apply List.all_eq_true.2
  intro v hv
  exact List.contains_iff_mem.2 (h (List.contains_iff_mem.1 (List.all_eq_true.1 hb v hv)))

-- The exact formal conclusion quantifies over arbitrary valid schedules,
-- not merely the deterministic witness algorithm.
theorem original_counterexample :
    initial.Nodup ∧ (∀ v ∈ initial, v ∈ vertices) ∧ initial.length = 32 ∧
    (∃ c, legalSchedule 18 initial c ∧ complete c = true) ∧
    (∀ n < 18, ∀ c, legalSchedule n initial c → complete c = false) ∧
    (∀ b k c, legalSchedule k b c → complete c = true → initial.length ≤ b.length) := by
  refine ⟨initialValid.1, initialValid.2, initialCount, ⟨run 18 initial,greedy_legal _ _,done18⟩,?_,?_⟩
  · intro n hn c hs
    cases hc : complete c
    · rfl
    · have hg := complete_mono (greedy_dominates n hs) hc
      have he := exact_counterexample.2.2.2.2.1 n hn
      rw [he] at hg
      contradiction
  · intro b k c hs hc
    exact exact_counterexample.2.2.2.2.2 b k (complete_mono (greedy_dominates k hs) hc)

#print axioms row_pairs
#print axioms code_parity
#print axioms next_preserves
#print axioms recover
#print axioms minimum_bound
#print axioms exact_counterexample
#print axioms neighbor_valid
#print axioms greedy_dominates
#print axioms original_counterexample
end CubeCritic
