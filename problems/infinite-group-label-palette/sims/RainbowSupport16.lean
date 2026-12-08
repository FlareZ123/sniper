import Std

namespace RainbowSupport16

-- Kinds: 0 = one triangle, 1 = positive even multiplicity,
-- 2 = odd multiplicity at least three. Here s,p are projected F_2^2.
def evenAllowed (k : Fin 3) (s p : Fin 4) : Prop :=
  if p = 0 then k ≠ 0 ∨ s ≠ 0 else if k = 1 then s = p else s = 0

def bad (k : Fin 3) (s p : Fin 4) : Prop := p = 0 ∧ ¬ evenAllowed k s p

theorem bad_iff : ∀ k s p, bad k s p ↔ k = 0 ∧ s = 0 ∧ p = 0 := by
  unfold bad evenAllowed
  decide

theorem repair_local : ∀ (k : Fin 3) (s p q : Fin 4),
    bad k s p → q ≠ 0 → evenAllowed k s q := by
  unfold bad evenAllowed
  decide

-- Recolor all bad zero vertices simultaneously: their original class is independent.
theorem recolor_relaxed {V : Type} (adj : V → V → Prop)
    (symm : ∀ u v, adj u v → adj v u)
    (k : V → Fin 3) (s p : V → Fin 4)
    (proper : ∀ u v, adj u v → p u ≠ p v)
    (relaxed : ∀ v, p v = 0 ∨ evenAllowed (k v) (s v) (p v))
    (missing : ∀ v, bad (k v) (s v) (p v) →
       ∃ q : Fin 4, q ≠ 0 ∧ ∀ w, adj v w → q ≠ p w) :
    ∃ p' : V → Fin 4,
      (∀ u v, adj u v → p' u ≠ p' v) ∧
      (∀ v, evenAllowed (k v) (s v) (p' v)) ∧
      (∀ v, ¬ bad (k v) (s v) (p v) → p' v = p v) := by
  classical
  let p' : V → Fin 4 := fun v =>
    if h : bad (k v) (s v) (p v) then Classical.choose (missing v h) else p v
  have changed (v : V) (h : bad (k v) (s v) (p v)) :
      p' v ≠ 0 ∧ ∀ w, adj v w → p' v ≠ p w := by
    simpa [p', h] using Classical.choose_spec (missing v h)
  have unchanged (v : V) (h : ¬ bad (k v) (s v) (p v)) : p' v = p v := by
    simp [p', h]
  refine ⟨p', ?_, ?_, unchanged⟩
  · intro u v e
    by_cases hu : bad (k u) (s u) (p u)
    · have hv : ¬ bad (k v) (s v) (p v) := by
        intro h
        exact proper u v e (hu.1.trans h.1.symm)
      rw [unchanged v hv]
      exact (changed u hu).2 v e
    · rw [unchanged u hu]
      by_cases hv : bad (k v) (s v) (p v)
      · exact Ne.symm ((changed v hv).2 u (symm u v e))
      · rw [unchanged v hv]
        exact proper u v e
  · intro v
    by_cases h : bad (k v) (s v) (p v)
    · exact repair_local (k v) (s v) (p v) (p' v) h (changed v h).1
    · rw [unchanged v h]
      rcases relaxed v with hp | ha
      · exact Classical.byContradiction (fun hn =>
        h ⟨hp, hn⟩)
      · exact ha

-- A single marker a=1 permits exactly the following local possibilities.
theorem one_marker_even : ∀ (k : Fin 3) (p : Fin 4),
    (∃ s : Fin 4, (s = 0 ∨ s = 1) ∧ evenAllowed k s p) ↔
    k ≠ 1 ∨ p = 0 ∨ p = 1 := by
  unfold evenAllowed
  decide

theorem even_zero_free : ∀ s : Fin 4, evenAllowed 1 s 0 := by
  unfold evenAllowed
  decide

theorem odd_single_marker : ∀ p : Fin 4,
    (∃ s : Fin 4, (s = 0 ∨ s = 1) ∧ p ≠ s) := by decide

-- Shift each flexible bit by its forbidden bit. A true flag means equality
-- with the forbidden bit. The two flags may not both be true.
theorem forbidden_flags : ∀ s t f g : Bool,
    ¬ (s = f ∧ t = g) ↔ ¬ ((s == f) = true ∧ (t == g) = true) := by decide

def parity : List Bool → Bool
  | [] => false
  | b::bs => xor b (parity bs)

theorem flag_parity (xs : List (Bool × Bool)) :
    parity (xs.map (fun x => x.1 == x.2)) =
      xor (xor (parity (xs.map Prod.fst)) (parity (xs.map Prod.snd)))
        (parity (xs.map (fun _ => true))) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, parity, ih]
    generalize parity (List.map Prod.fst xs) = a
    generalize parity (List.map Prod.snd xs) = b
    generalize parity (List.map (fun _ => true) xs) = c
    rcases x with ⟨d,e⟩
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

-- Finite incidence system: each item of xs is one endpoint of a flexible
-- edge, its node is the corresponding component, and forbidden pairs are
-- the two endpoints of a restricted edge. Free edges impose no pair condition.
def countAt {I V : Type} [DecidableEq V] (xs : List I) (node : I → V)
    (sel : I → Bool) (v : V) : Nat :=
  (xs.filter (fun i => decide (node i = v) && sel i)).length

theorem singleton_of_unique {I : Type} {xs : List I} {a : I}
    (nd : xs.Nodup) (ha : a ∈ xs) (hu : ∀ i ∈ xs, i = a) : xs = [a] := by
  cases xs with
  | nil => simp at ha
  | cons b bs =>
    have hb : b = a := hu b (by simp)
    subst b
    have hn : a ∉ bs := (List.nodup_cons.mp nd).1
    have he : bs = [] := List.eq_nil_iff_forall_not_mem.mpr (by
      intro i hi
      have hia := hu i (List.mem_cons_of_mem _ hi)
      exact hn (hia ▸ hi))
    simp [he]

-- All-order parity-to-matching rounding, not a finite certificate.
-- Keep exactly one selected incidence at each odd node; keep none at even nodes.
theorem round_incidence {I V : Type} [DecidableEq I] [DecidableEq V]
    (xs : List I) (node : I → V) (q : V → Bool) (sel : I → Bool)
    (nd : xs.Nodup)
    (hpar : ∀ v, countAt xs node sel v % 2 = if q v then 1 else 0) :
    ∃ pick : I → Bool,
      (∀ i, pick i = true → sel i = true) ∧
      (∀ v, countAt xs node pick v = if q v then 1 else 0) := by
  classical
  have ex (v : V) (hv : q v = true) : ∃ i, i ∈ xs ∧ node i = v ∧ sel i = true := by
    have h := hpar v
    rw [hv] at h
    have hn : xs.filter (fun i => decide (node i = v) && sel i) ≠ [] := by
      intro he
      simp [countAt, he] at h
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil _ hn
    exact ⟨i, by simpa using List.mem_filter.mp hi⟩
  let w : V → Option I := fun v => if hv : q v = true then some (Classical.choose (ex v hv)) else none
  have spec (v : V) (i : I) (h : w v = some i) : i ∈ xs ∧ node i = v ∧ sel i = true := by
    by_cases hv : q v = true
    · have hi : Classical.choose (ex v hv) = i := by simpa [w,hv] using h
      rw [← hi]
      exact Classical.choose_spec (ex v hv)
    · simp [w,hv] at h
  let pick : I → Bool := fun i => decide (w (node i) = some i)
  refine ⟨pick, ?_, ?_⟩
  · intro i hi
    exact (spec (node i) i (by simpa [pick] using hi)).2.2
  · intro v
    by_cases hv : q v = true
    · let i := Classical.choose (ex v hv)
      have hi : i ∈ xs ∧ node i = v ∧ sel i = true := Classical.choose_spec (ex v hv)
      have hw : w v = some i := by simp [w,hv,i]
      have hf : i ∈ xs.filter (fun j => decide (node j = v) && pick j) := by
        simp [hi.1,hi.2.1,pick,hw]
      have hu : ∀ j ∈ xs.filter (fun j => decide (node j = v) && pick j), j = i := by
        intro j hj
        have hh : j ∈ xs ∧ node j = v ∧ w (node j) = some j := by
          simpa [pick] using List.mem_filter.mp hj
        rw [hh.2.1,hw] at hh
        exact (Option.some.inj hh.2.2).symm
      have he := singleton_of_unique (List.Nodup.sublist List.filter_sublist nd) hf hu
      simp [countAt,he,hv]
    · have he : xs.filter (fun j => decide (node j = v) && pick j) = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro j hj h
        have hh : node j = v ∧ w (node j) = some j := by simpa [pick] using h
        rw [hh.1] at hh
        simp [w,hv] at hh
      simp [countAt,he,hv]

-- Exact one-incidence selection is equivalent to prescribed parity even in
-- the presence of arbitrary pairwise exclusion constraints.
theorem parity_iff_exact_one {I V : Type} [DecidableEq I] [DecidableEq V]
    (xs : List I) (node : I → V) (q : V → Bool) (forbid : I → I → Prop)
    (nd : xs.Nodup) :
    (∃ sel : I → Bool,
      (∀ i j, forbid i j → ¬ (sel i = true ∧ sel j = true)) ∧
      (∀ v, countAt xs node sel v % 2 = if q v then 1 else 0)) ↔
    (∃ pick : I → Bool,
      (∀ i j, forbid i j → ¬ (pick i = true ∧ pick j = true)) ∧
      (∀ v, countAt xs node pick v = if q v then 1 else 0)) := by
  constructor
  · rintro ⟨sel,hf,hp⟩
    obtain ⟨pick,hs,he⟩ := round_incidence xs node q sel nd hp
    exact ⟨pick,fun i j h hp => hf i j h ⟨hs i hp.1,hs j hp.2⟩,he⟩
  · rintro ⟨pick,hf,he⟩
    refine ⟨pick,hf,?_⟩
    intro v
    rw [he]
    cases q v <;> decide

#print axioms bad_iff
#print axioms repair_local
#print axioms recolor_relaxed
#print axioms one_marker_even
#print axioms even_zero_free
#print axioms odd_single_marker
#print axioms forbidden_flags
#print axioms flag_parity
#print axioms round_incidence
#print axioms parity_iff_exact_one
end RainbowSupport16
