import Std

namespace ShiftedSkew

abbrev Word := List Bool

def Incomparable (a b : Word) : Prop := ¬ a <+: b ∧ ¬ b <+: a

def prefixFree (words : List Word) : Prop := words.Pairwise Incomparable

def probability (y : Rat) : Word → Rat
  | [] => 1
  | b :: w => (if b then y else 1-y) * probability y w

def mass (y : Rat) : List Word → Rat
  | [] => 0
  | w :: ws => probability y w + mass y ws

def strip (b : Bool) : Word → Option Word
  | [] => none
  | c :: w => if b = c then some w else none

theorem strip_some {b : Bool} {w v : Word} (h : strip b w = some v) : w = b :: v := by
  cases w with
  | nil => simp [strip] at h
  | cons c w =>
    by_cases hbc : b = c
    · subst c
      simp [strip] at h
      subst v
      rfl
    · simp [strip, hbc] at h

theorem strip_prefixFree (b : Bool) {ws : List Word} (h : prefixFree ws) :
    prefixFree (ws.filterMap (strip b)) := by
  apply List.Pairwise.filterMap (strip b) _ h
  intro a a' haa v hv v' hv'
  rw [strip_some hv, strip_some hv'] at haa
  simpa [Incomparable] using haa

theorem strip_depth (b : Bool) {ws : List Word} {d : Nat}
    (h : ∀ w ∈ ws, w.length ≤ d+1) :
    ∀ w ∈ ws.filterMap (strip b), w.length ≤ d := by
  intro w hw
  obtain ⟨v,hv,he⟩ := List.mem_filterMap.mp hw
  have hh := h v hv
  rw [strip_some he] at hh
  simp at hh
  omega

theorem empty_member_forces_singleton {ws : List Word} (hp : prefixFree ws)
    (h : [] ∈ ws) : ws = [[]] := by
  induction ws with
  | nil => simp at h
  | cons w ws ih =>
    obtain ⟨hrel,htail⟩ := List.pairwise_cons.mp hp
    rcases List.mem_cons.mp h with h | h
    · subst w
      cases ws with
      | nil => rfl
      | cons v vs =>
        exact False.elim ((hrel v (by simp)).1 List.nil_prefix)
    · exact False.elim ((hrel [] h).2 List.nil_prefix)

theorem mass_split (y : Rat) (ws : List Word) (hn : [] ∉ ws) :
    mass y ws = y * mass y (ws.filterMap (strip true)) +
                    (1-y) * mass y (ws.filterMap (strip false)) := by
  induction ws with
  | nil => simp [mass, Rat.mul_zero, Rat.add_zero]
  | cons w ws ih =>
    have hnt : [] ∉ ws := fun h => hn (List.mem_cons_of_mem _ h)
    have hw : w ≠ [] := fun h => hn (h ▸ List.mem_cons_self)
    cases w with
    | nil => contradiction
    | cons b w =>
      cases b <;> simp [mass, strip, probability, ih hnt, Rat.mul_add, Rat.add_assoc, Rat.add_left_comm, Rat.add_comm]

theorem sub_nonneg {y : Rat} (hy : y ≤ 1) : 0 ≤ 1-y :=
  (Rat.le_iff_sub_nonneg y 1).mp hy

theorem weighted_le_one {a b y : Rat} (ha : a ≤ 1) (hb : b ≤ 1)
    (hy0 : 0 ≤ y) (hy1 : y ≤ 1) : y*a + (1-y)*b ≤ 1 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ha hy0
  have h2 := Rat.mul_le_mul_of_nonneg_left hb (sub_nonneg hy1)
  simp only [Rat.mul_one] at h1 h2
  have h3 := (Rat.add_le_add_right (c := (1-y)*b)).mpr h1
  have h4 := (Rat.add_le_add_left (c := y)).mpr h2
  have h5 := Rat.le_trans h3 h4
  rw [Rat.add_comm y, Rat.sub_add_cancel] at h5
  exact h5

/-- Weighted Kraft inequality, with no bound on the number of stopping prefixes. -/
theorem prefix_mass_le_one (y : Rat) (hy0 : 0 ≤ y) (hy1 : y ≤ 1)
    (depth : Nat) (ws : List Word) (hp : prefixFree ws)
    (hd : ∀ w ∈ ws, w.length ≤ depth) : mass y ws ≤ 1 := by
  induction depth generalizing ws with
  | zero =>
    cases ws with
    | nil => change (0 : Rat) ≤ 1; decide
    | cons w ws =>
      have hw := hd w (by simp)
      have he : w = [] := List.length_eq_zero_iff.mp (by omega)
      have hh := empty_member_forces_singleton hp (by simp [he])
      rw [hh]
      simp [mass, probability, Rat.add_zero]
  | succ depth ih =>
    by_cases hnil : [] ∈ ws
    · rw [empty_member_forces_singleton hp hnil]
      simp [mass, probability, Rat.add_zero]
    · rw [mass_split y ws hnil]
      apply weighted_le_one
      · exact ih _ (strip_prefixFree true hp) (strip_depth true hd)
      · exact ih _ (strip_prefixFree false hp) (strip_depth false hd)
      · exact hy0
      · exact hy1

/-- A deterministic threshold rule: successes are cumulative, failures advance the stage.
The rule must stop immediately upon meeting the current threshold. -/
inductive FirstHit (b : Nat → Nat) : Nat → Nat → Word → Prop where
  | stop {a s} : b s ≤ a → FirstHit b a s []
  | success {a s w} : a < b s → FirstHit b (a+1) s w → FirstHit b a s (true :: w)
  | failure {a s w} : a < b s → FirstHit b a (s+1) w → FirstHit b a s (false :: w)

theorem firstHit_prefix_eq {b : Nat → Nat} {a s : Nat} {u v : Word}
    (hu : FirstHit b a s u) (hv : FirstHit b a s v) (hp : u <+: v) : u = v := by
  induction hu generalizing v with
  | stop h =>
    cases hv with
    | stop => rfl
    | success hv _ => omega
    | failure hv _ => omega
  | success h hu ih =>
    cases hv with
    | stop hv => omega
    | success hv hnext =>
      have h := List.cons_prefix_cons.mp hp
      exact congrArg (List.cons true) (ih hnext h.2)
    | failure hv hnext => simp at hp
  | failure h hu ih =>
    cases hv with
    | stop hv => omega
    | failure hv hnext =>
      have h := List.cons_prefix_cons.mp hp
      exact congrArg (List.cons false) (ih hnext h.2)
    | success hv hnext => simp at hp

theorem firstHit_prefixFree {b : Nat → Nat} {a s : Nat} {ws : List Word}
    (hn : ws.Nodup) (hh : ∀ w ∈ ws, FirstHit b a s w) : prefixFree ws := by
  induction ws with
  | nil => exact List.Pairwise.nil
  | cons w ws ih =>
    obtain ⟨hne,hn'⟩ := List.nodup_cons.mp hn
    apply List.pairwise_cons.mpr
    refine ⟨?_, ih hn' (fun v hv => hh v (List.mem_cons_of_mem _ hv))⟩
    intro v hv
    have hw := hh w (by simp)
    have hv' := hh v (List.mem_cons_of_mem _ hv)
    exact ⟨fun hp => hne (firstHit_prefix_eq hw hv' hp ▸ hv),
           fun hp => hne ((firstHit_prefix_eq hv' hw hp).symm ▸ hv)⟩

theorem mul_left_comm (a b c : Rat) : a * (b*c) = b * (a*c) := by
  rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]

theorem probability_counts (y : Rat) (w : Word) :
    probability y w = y^(w.count true) * (1-y)^(w.count false) := by
  induction w with
  | nil => simp [probability]
  | cons b w ih =>
    cases b <;> simp [probability, ih, Rat.pow_succ, Rat.mul_assoc, Rat.mul_comm, mul_left_comm]

def powerMass (y : Rat) : List Word → Rat
  | [] => 0
  | w :: ws => y^(w.count true) * (1-y)^(w.count false) + powerMass y ws

theorem powerMass_eq_mass (y : Rat) (ws : List Word) : powerMass y ws = mass y ws := by
  induction ws with
  | nil => rfl
  | cons w ws ih => simp [mass, powerMass, probability_counts, ih]

/-- The weighted sum of any distinct first-stop prefixes is at most one. -/
theorem stopping_prefix_bound (y : Rat) (hy0 : 0 ≤ y) (hy1 : y ≤ 1)
    (b : Nat → Nat) (ws : List Word) (depth : Nat) (hn : ws.Nodup)
    (hh : ∀ w ∈ ws, FirstHit b 0 0 w)
    (hd : ∀ w ∈ ws, w.length ≤ depth) : powerMass y ws ≤ 1 := by
  rw [powerMass_eq_mass]
  exact prefix_mass_le_one y hy0 hy1 depth ws (firstHit_prefixFree hn hh) hd

/-- A list of numbers of successes between successive failures (and after
    the last failure). The final run reaches the threshold exactly. -/
inductive ValidRuns (b : Nat → Nat) : Nat → Nat → List Nat → Prop where
  | last {a s n} : a+n = b s → ValidRuns b a s [n]
  | next {a s n m rs} : a+n < b s → ValidRuns b (a+n) (s+1) (m::rs) →
      ValidRuns b a s (n::m::rs)

def encodeRuns : List Nat → Word
  | [] => []
  | [n] => List.replicate n true
  | n::m::rs => List.replicate n true ++ false :: encodeRuns (m::rs)

def decodeRuns : Word → Nat → List Nat
  | [], a => [a]
  | true::w, a => decodeRuns w (a+1)
  | false::w, a => a :: decodeRuns w 0

theorem decode_successes (n a : Nat) (w : Word) :
    decodeRuns (List.replicate n true ++ w) a = decodeRuns w (a+n) := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ, List.cons_append, decodeRuns, ih]
    congr 1 <;> omega

theorem decode_encode (rs : List Nat) (hn : rs ≠ []) : decodeRuns (encodeRuns rs) 0 = rs := by
  induction rs with
  | nil => contradiction
  | cons n rs ih =>
    cases rs with
    | nil =>
      change decodeRuns (List.replicate n true) 0 = [n]
      rw [← List.append_nil (List.replicate n true), decode_successes]
      simp [decodeRuns]
    | cons m rs =>
      rw [encodeRuns, decode_successes]
      simp only [Nat.zero_add, decodeRuns]
      rw [ih (by simp)]

theorem prepend_successes {b : Nat → Nat} (n a s : Nat) (w : Word)
    (hle : a+n ≤ b s) (h : FirstHit b (a+n) s w) :
    FirstHit b a s (List.replicate n true ++ w) := by
  induction n generalizing a with
  | zero => simpa using h
  | succ n ih =>
    rw [List.replicate_succ, List.cons_append]
    apply FirstHit.success (by omega)
    apply ih (a+1) (by omega)
    have he : a+1+n = a+(n+1) := by omega
    rw [he]
    exact h

theorem validRuns_nonempty {b : Nat → Nat} {a s : Nat} {rs : List Nat}
    (h : ValidRuns b a s rs) : rs ≠ [] := by cases h <;> simp

theorem validRuns_firstHit {b : Nat → Nat} {a s : Nat} {rs : List Nat}
    (h : ValidRuns b a s rs) : FirstHit b a s (encodeRuns rs) := by
  induction h with
  | @last a s n h =>
    rw [encodeRuns, ← List.append_nil (List.replicate n true)]
    apply prepend_successes n a s [] (by omega)
    exact FirstHit.stop (by omega)
  | @next a s n m rs h hnext ih =>
    rw [encodeRuns]
    apply prepend_successes n a s _ (by omega)
    exact FirstHit.failure h ih

theorem encode_counts (rs : List Nat) :
    (encodeRuns rs).count true = rs.sum ∧ (encodeRuns rs).count false = rs.length-1 := by
  induction rs with
  | nil => simp [encodeRuns]
  | cons n rs ih =>
    cases rs with
    | nil => simp [encodeRuns, List.count_replicate]
    | cons m rs =>
      simp only [encodeRuns, List.count_append, List.count_replicate_self,
        List.count_cons_of_ne (by decide : false ≠ true), List.sum_cons,
        List.count_replicate, List.count_cons_self, List.length_cons]
      constructor
      · rw [ih.1]
        simp
      · rw [ih.2]
        simp

theorem validRuns_nodup_map {b : Nat → Nat} {a s : Nat} {rss : List (List Nat)}
    (hn : rss.Nodup) (hv : ∀ rs ∈ rss, ValidRuns b a s rs) : (rss.map encodeRuns).Nodup := by
  induction rss with
  | nil => simp
  | cons rs rss ih =>
    obtain ⟨hne, hn'⟩ := List.nodup_cons.mp hn
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih hn' (fun r hr => hv r (List.mem_cons_of_mem _ hr))⟩
    intro hmem
    obtain ⟨v,hv',he⟩ := List.mem_map.mp hmem
    have hv0 := validRuns_nonempty (hv v (List.mem_cons_of_mem _ hv'))
    have hr0 := validRuns_nonempty (hv rs (by simp))
    have h := congrArg (fun w => decodeRuns w 0) he
    rw [decode_encode v hv0, decode_encode rs hr0] at h
    exact hne (h ▸ hv')

def runMass (y : Rat) : List (List Nat) → Rat
  | [] => 0
  | rs::rss => y^rs.sum * (1-y)^(rs.length-1) + runMass y rss

theorem runMass_eq (y : Rat) (rss : List (List Nat)) : runMass y rss = powerMass y (rss.map encodeRuns) := by
  induction rss with
  | nil => rfl
  | cons rs rss ih =>
    simp [runMass, powerMass, (encode_counts rs).1, (encode_counts rs).2, ih]

/-- The probability sum in (7) of the manuscript: for any finite list of
    distinct admissible success-run lists, its weighted monomial sum is <=1.
    No restriction on thresholds, number of stages, or length. -/
theorem stopping_runs_bound (y : Rat) (hy0 : 0 ≤ y) (hy1 : y ≤ 1)
    (b : Nat → Nat) (rss : List (List Nat)) (depth : Nat) (hn : rss.Nodup)
    (hv : ∀ rs ∈ rss, ValidRuns b 0 0 rs)
    (hd : ∀ rs ∈ rss, (encodeRuns rs).length ≤ depth) : runMass y rss ≤ 1 := by
  rw [runMass_eq]
  apply stopping_prefix_bound y hy0 hy1 b _ depth (validRuns_nodup_map hn hv)
  · intro w hw
    obtain ⟨rs,hr,he⟩ := List.mem_map.mp hw
    rw [← he]
    exact validRuns_firstHit (hv rs hr)
  · intro w hw
    obtain ⟨rs,hr,he⟩ := List.mem_map.mp hw
    rw [← he]
    exact hd rs hr

#print axioms stopping_runs_bound
#print axioms prefix_mass_le_one
#print axioms stopping_prefix_bound

end ShiftedSkew
