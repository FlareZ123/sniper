import Std

set_option warningAsError true
namespace PhaseGap100

-- A nonempty b-containing word, as its exterior a-runs and internal gaps.
structure GapWord where
  lead : Nat
  inside : List Nat
  trail : Nat
  deriving DecidableEq, Repr

def GapWord.bCount (w : GapWord) : Nat := w.inside.length + 1

def GapWord.aCount (w : GapWord) : Nat := w.lead + w.inside.sum + w.trail

def GapWord.word (w : GapWord) : List Bool :=
  List.replicate w.lead true ++ [false] ++
    w.inside.flatMap (fun g => List.replicate g true ++ [false]) ++
    List.replicate w.trail true

def GapWord.join (u v : GapWord) : GapWord :=
  ⟨u.lead, u.inside ++ [u.trail + v.lead] ++ v.inside, v.trail⟩

-- Literal decoder: the nonempty list of successive a-run lengths.
def bump (n : Nat) : List Nat → List Nat
  | [] => [n]
  | g :: gs => (n+g) :: gs

def runs : List Bool → List Nat
  | [] => [0]
  | true :: xs => bump 1 (runs xs)
  | false :: xs => 0 :: runs xs

theorem runs_nonempty (xs : List Bool) : runs xs ≠ [] := by
  cases xs with
  | nil => simp [runs]
  | cons a xs =>
    cases a
    · simp [runs]
    · simp only [runs]; cases runs xs <;> simp [bump]

theorem runs_prepend (n : Nat) (xs : List Bool) :
    runs (List.replicate n true ++ xs) = bump n (runs xs) := by
  induction n with
  | zero =>
    have h := runs_nonempty xs
    cases he : runs xs with
    | nil => contradiction
    | cons g gs => simpa [bump] using he
  | succ n ih =>
    simp [List.replicate_succ, runs, ih]
    cases he : runs xs with
    | nil => simp [bump, Nat.add_comm]
    | cons g gs => simp [bump]; omega

theorem runs_internal (gs : List Nat) (t : Nat) :
    runs (gs.flatMap (fun g => List.replicate g true ++ [false]) ++
      List.replicate t true) = gs ++ [t] := by
  induction gs with
  | nil =>
    simp only [List.flatMap_nil, List.nil_append]
    have h := runs_prepend t []
    simpa [runs, bump] using h
  | cons g gs ih =>
    simp only [List.flatMap_cons, List.append_assoc, List.cons_append, List.nil_append]
    rw [runs_prepend]
    simp [runs, bump, ih]

theorem runs_word (w : GapWord) : runs w.word = w.lead :: (w.inside ++ [w.trail]) := by
  simp only [GapWord.word, List.append_assoc, List.cons_append, List.nil_append]
  rw [runs_prepend]
  simp [runs, bump, runs_internal]

theorem word_injective : Function.Injective GapWord.word := by
  intro u v h
  have hr := congrArg runs h
  rw [runs_word, runs_word] at hr
  have h1 := List.cons.inj hr
  have hl := congrArg List.length h1.2
  simp at hl
  have h2 := List.append_inj h1.2 hl
  cases u; cases v
  simp_all

-- All-false absence forces an all-a word.
theorem all_a (xs : List Bool) (h : false ∉ xs) : xs = List.replicate xs.length true := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | false => simp at h
    | true =>
      have hn : false ∉ xs := by simpa using h
      simp only [List.length_cons, List.replicate_succ]
      exact congrArg (List.cons true) (ih hn)

theorem word_surjective_b (xs : List Bool) (h : false ∈ xs) : ∃ w : GapWord, w.word = xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    cases x with
    | true =>
      have hx : false ∈ xs := by simpa using h
      obtain ⟨w, hw⟩ := ih hx
      refine ⟨⟨w.lead+1,w.inside,w.trail⟩, ?_⟩
      simp [GapWord.word, List.replicate_succ] at hw ⊢
      exact hw
    | false =>
      by_cases hx : false ∈ xs
      · obtain ⟨w, hw⟩ := ih hx
        refine ⟨⟨0,w.lead::w.inside,w.trail⟩, ?_⟩
        simp [GapWord.word, List.flatMap_cons, List.append_assoc] at hw ⊢
        exact hw
      · exact ⟨⟨0,[],xs.length⟩, by simp [GapWord.word, ← all_a xs hx]⟩

-- The internal-run encoding has one b for each gap.
theorem inner_count_b (gs : List Nat) :
    (gs.flatMap (fun g => List.replicate g true ++ [false])).count false = gs.length := by
  induction gs with
  | nil => simp
  | cons g gs ih => simp [List.flatMap_cons, List.count_append, List.count_replicate, ih]

theorem inner_count_a (gs : List Nat) :
    (gs.flatMap (fun g => List.replicate g true ++ [false])).count true = gs.sum := by
  induction gs with
  | nil => simp
  | cons g gs ih => simp [List.flatMap_cons, List.count_append, ih]

theorem word_bCount (w : GapWord) : w.word.count false = w.bCount := by
  simp [GapWord.word, GapWord.bCount, List.count_append, List.count_replicate, inner_count_b]

theorem word_aCount (w : GapWord) : w.word.count true = w.aCount := by
  simp [GapWord.word, GapWord.aCount, List.count_append, inner_count_a, Nat.add_assoc]

theorem bool_count_length (xs : List Bool) : xs.count true + xs.count false = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp <;> omega

theorem word_length (w : GapWord) : w.word.length = w.aCount + w.bCount := by
  rw [← word_aCount, ← word_bCount, bool_count_length]

theorem join_word (u v : GapWord) : (u.join v).word = u.word ++ v.word := by
  simp [GapWord.join, GapWord.word, List.flatMap_append, List.append_assoc,
    ← List.replicate_append_replicate]

theorem join_bCount (u v : GapWord) : (u.join v).bCount = u.bCount + v.bCount := by
  simp [GapWord.join, GapWord.bCount]
  omega

theorem join_aCount (u v : GapWord) : (u.join v).aCount = u.aCount + v.aCount := by
  simp [GapWord.join, GapWord.aCount, List.sum_append]
  omega

def Good (d : Nat) (G : Nat → Nat → Prop) (w : GapWord) : Prop :=
  d ∣ w.bCount ∧ ∀ (i : Nat) (hi : i < w.inside.length), G ((i+1) % d) w.inside[i]

theorem join_good {d : Nat} {G : Nat → Nat → Prop} {u v : GapWord}
    (hu : Good d G u) (hv : Good d G v) (hb : G 0 (u.trail + v.lead)) :
    Good d G (u.join v) := by
  constructor
  · rw [join_bCount]
    exact Nat.dvd_add hu.1 hv.1
  · intro i hi
    change i < (u.inside ++ [u.trail + v.lead] ++ v.inside).length at hi
    change G ((i+1)%d) ((u.inside ++ [u.trail + v.lead] ++ v.inside)[i]'hi)
    have hlen : i < u.inside.length + 1 + v.inside.length := by
      simpa only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add] using hi
    have hm : (u.inside.length + 1) % d = 0 := Nat.mod_eq_zero_of_dvd hu.1
    by_cases hlt : i < u.inside.length
    · rw [List.getElem_append_left (by simp; omega), List.getElem_append_left hlt]
      exact hu.2 i hlt
    · by_cases heq : i = u.inside.length
      · subst i
        rw [hm, List.getElem_append_left (by simp), List.getElem_append_right (by omega)]
        simp
        exact hb
      · have hge : u.inside.length+1 ≤ i := by omega
        rw [List.getElem_append_right (by simp; omega)]
        have hvlt : i - (u.inside ++ [u.trail + v.lead]).length < v.inside.length := by
          simp
          omega
        have hv' := hv.2 (i - (u.inside ++ [u.trail + v.lead]).length) hvlt
        have hphase : (i+1)%d = (i - (u.inside ++ [u.trail+v.lead]).length + 1)%d := by
          have he : i+1 = (u.inside.length+1) + (i - (u.inside ++ [u.trail+v.lead]).length + 1) := by
            simp
            omega
          rw [he, Nat.add_mod, hm]
          simp
        rw [hphase]
        exact hv'

def BoundedPhase (d M : Nat) (w : GapWord) : Prop :=
  Good d (fun r g => r = 0 ∨ g ≤ M) w

theorem join_bounded {d M : Nat} {u v : GapWord}
    (hu : BoundedPhase d M u) (hv : BoundedPhase d M v) :
    BoundedPhase d M (u.join v) :=
  join_good hu hv (Or.inl rfl)

def joinAll (w : GapWord) (ws : List GapWord) : GapWord := ws.foldl GapWord.join w

theorem joinAll_bounded {d M : Nat} (w : GapWord) (ws : List GapWord)
    (hw : BoundedPhase d M w) (hs : ∀ v ∈ ws, BoundedPhase d M v) :
    BoundedPhase d M (joinAll w ws) := by
  induction ws generalizing w with
  | nil => exact hw
  | cons v vs ih =>
    exact ih (w.join v) (join_bounded hw (hs v (by simp))) (fun z hz => hs z (by simp [hz]))

theorem joinAll_word (w : GapWord) (ws : List GapWord) :
    (joinAll w ws).word = w.word ++ (ws.map GapWord.word).flatten := by
  induction ws generalizing w with
  | nil => simp [joinAll]
  | cons v vs ih =>
    change (joinAll (w.join v) vs).word = w.word ++ (v.word ++ (ws.map GapWord.word).flatten)
    rw [ih, join_word, List.append_assoc]

theorem get_le_sum (xs : List Nat) (i : Nat) (hi : i < xs.length) : xs[i] ≤ xs.sum := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons a xs ih =>
    cases i with
    | zero => simp
    | succ i =>
      have h : i < xs.length := by simpa using hi
      have := ih i h
      simp
      omega

theorem short_word_bounded {d K : Nat} (w : GapWord)
    (hd : d ∣ w.bCount) (hK : w.aCount + w.bCount ≤ K) :
    BoundedPhase d (K-d) w := by
  constructor
  · exact hd
  · intro i hi
    right
    have hB : d ≤ w.bCount := Nat.le_of_dvd (by simp [GapWord.bCount]) hd
    have h := get_le_sum w.inside i hi
    simp [GapWord.aCount] at hK
    omega

-- Integer mass bound for the scalar reserve threshold at p=2/3:
-- d>=3 and K>=d gives p^(K-d+1) >= (3/2)^2 p^K > 2 p^K.
-- The inequality below is the corresponding cleared-denominator comparison.
theorem three_phase_scalar (K d : Nat) (hd : 3 ≤ d) (hK : d ≤ K) :
    2 * 2^K ≤ 2^(K-d+1) * 3^(d-1) := by
  have hsplit : K = (K-d+1)+(d-1) := by omega
  have hpow : 2 * 2^(d-1) ≤ 3^(d-1) := by
    have hd' : 2 ≤ d-1 := by omega
    obtain ⟨t, ht⟩ := Nat.exists_eq_add_of_le hd'
    rw [ht, Nat.pow_add, Nat.pow_add]
    have h : 2^t ≤ 3^t := Nat.pow_le_pow_left (by decide) t
    omega
  calc
    2 * 2^K = 2^(K-d+1) * (2 * 2^(d-1)) := by
      rw [← Nat.mul_assoc, Nat.mul_comm (2^(K-d+1)) 2, Nat.mul_assoc, ← Nat.pow_add, ← hsplit]
    _ ≤ 2^(K-d+1) * 3^(d-1) := Nat.mul_le_mul_left _ hpow

theorem literal_concat_phase {d K : Nat} (w : GapWord) (ws : List GapWord)
    (hd : d ∣ w.word.count false) (hK : w.word.length ≤ K)
    (hs : ∀ v ∈ ws, d ∣ v.word.count false ∧ v.word.length ≤ K) :
    ∃ z : GapWord, z.word = w.word ++ (ws.map GapWord.word).flatten ∧
      BoundedPhase d (K-d) z := by
  refine ⟨joinAll w ws, joinAll_word w ws, joinAll_bounded w ws ?_ ?_⟩
  · apply short_word_bounded w
    · simpa only [word_bCount] using hd
    · simpa only [word_length] using hK
  · intro v hv
    obtain ⟨hvd,hvk⟩ := hs v hv
    apply short_word_bounded v
    · simpa only [word_bCount] using hvd
    · simpa only [word_length] using hvk

#print axioms word_injective
#print axioms word_surjective_b
#print axioms word_aCount
#print axioms word_bCount
#print axioms join_word
#print axioms join_good
#print axioms joinAll_bounded
#print axioms literal_concat_phase
#print axioms three_phase_scalar

end PhaseGap100
