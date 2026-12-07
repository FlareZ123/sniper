import Std

namespace NaplesBoundary81

-- Literal source convention after subtracting one from spots/car indices:
-- n spots 0,...,n-1; car i (zero based) has budget r i <= i.
-- First try preference, then descending backward spots, then ascending forward spots.
def back (H : List Nat) (a r : Nat) : List Nat :=
  H.filter (fun p => decide (a-r ≤ p ∧ p ≤ a))

def forward (H : List Nat) (a : Nat) : List Nat :=
  H.filter (fun p => decide (a < p))

def pick (H : List Nat) (a r : Nat) : Option Nat :=
  match (back H a r).max? with
  | some p => some p
  | none => (forward H a).min?

theorem pick_mem {H : List Nat} {a r p : Nat} (h : pick H a r = some p) : p ∈ H := by
  unfold pick at h
  split at h
  next q hq =>
    have he : q=p := by simpa using h
    subst q
    exact (List.mem_filter.mp (List.max?_eq_some_iff.mp hq).1).1
  next hq =>
    exact (List.mem_filter.mp (List.min?_eq_some_iff.mp h).1).1

theorem pick_none_iff {H : List Nat} {a r : Nat} :
    pick H a r = none ↔ ∀ p ∈ H, p < a-r := by
  constructor
  · intro hn p hp
    unfold pick at hn
    split at hn
    next q hq => contradiction
    next hq =>
      have hb := List.filter_eq_nil_iff.mp (List.max?_eq_none_iff.mp hq) p hp
      have hf := List.filter_eq_nil_iff.mp (List.min?_eq_none_iff.mp hn) p hp
      simp at hb hf
      omega
  · intro h
    have hb : back H a r = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro p hp
      simp
      have := h p hp
      omega
    have hf : forward H a = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro p hp
      simp
      have := h p hp
      omega
    simp [pick, hb, hf]

theorem failure_threshold {H : List Nat} {a r m : Nat} (hm : H.max? = some m) :
    pick H a r = none ↔ m+r < a := by
  have hmax := List.max?_eq_some_iff.mp hm
  rw [pick_none_iff]
  constructor
  · intro h
    have := h m hmax.1
    omega
  · intro h p hp
    have := hmax.2 p hp
    omega

theorem success_threshold {H : List Nat} {a r m : Nat} (hm : H.max? = some m) :
    (∃ p, pick H a r = some p) ↔ a ≤ m+r := by
  rw [← Option.isSome_iff_exists, Option.isSome_iff_ne_none]
  simp only [ne_eq, failure_threshold hm]
  omega

theorem exact_unit_threshold {H : List Nat} {a r m : Nat} (hm : H.max? = some m)
    (hf : pick H a r = none) (hs : ∃ p, pick H a (r+1) = some p) :
    a = m+r+1 := by
  have h₁ := (failure_threshold hm).mp hf
  have h₂ := (success_threshold hm).mp hs
  omega

theorem max_ge_length {H : List Nat} {m : Nat} (hd : H.Nodup) (hm : H.max? = some m) :
    H.length ≤ m+1 := by
  have hmax := (List.max?_eq_some_iff.mp hm).2
  have hs : H ⊆ List.range (m+1) := by
    intro x hx
    apply List.mem_range.mpr
    have := hmax x hx
    omega
  simpa using hd.length_le_of_subset hs

def step (S : Option (List Nat)) (a r : Nat) : Option (List Nat) := do
  let H ← S
  let p ← pick H a r
  return H.erase p

def run (n : Nat) (a r : Nat → Nat) : Nat → Option (List Nat)
  | 0 => some (List.range n)
  | i+1 => step (run n a r i) (a i) (r i)

def bump (r : Nat → Nat) (j : Nat) : Nat → Nat := fun i => if i=j then r i+1 else r i

def valid (n : Nat) (r : Nat → Nat) : Prop := ∀ i, i<n → r i≤i

def prefValid (n : Nat) (a : Nat → Nat) : Prop := ∀ i, i<n → a i<n

def success (n : Nat) (a r : Nat → Nat) : Prop := ∃ H, run n a r n = some H

theorem run_agree {n i : Nat} {a r s : Nat → Nat} (h : ∀ j<i, r j=s j) :
    run n a r i = run n a s i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    simp only [run]
    rw [ih (fun j hj => h j (by omega)), h i (by omega)]

theorem bump_agree {n i j : Nat} {a r : Nat → Nat} (h : i≤j) :
    run n a (bump r j) i = run n a r i := by
  apply run_agree
  intro k hk
  simp [bump, show k≠j by omega]

theorem run_none_later {n i j : Nat} {a r : Nat → Nat}
    (h : i≤j) (hf : run n a r i = none) : run n a r j = none := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i
    exact hf
  | succ j ih =>
    by_cases hj : i=j+1
    · subst i; exact hf
    · have h' : i≤j := by omega
      simp [run, ih h', step]

theorem success_prefix {n i : Nat} {a r : Nat → Nat}
    (h : i≤n) (hs : success n a r) : ∃ H, run n a r i = some H := by
  cases hh : run n a r i with
  | none =>
    obtain ⟨H,hH⟩ := hs
    rw [run_none_later h hh] at hH
    contradiction
  | some H => exact ⟨H,rfl⟩

theorem run_some_invariant {n i : Nat} {a r : Nat → Nat} {H : List Nat}
    (h : run n a r i = some H) : H.Nodup ∧ H.length = n-i ∧ H ⊆ List.range n := by
  induction i generalizing H with
  | zero =>
    simp [run] at h
    subst H
    exact ⟨List.nodup_range, by simp, fun _ hh => hh⟩
  | succ i ih =>
    cases hh : run n a r i with
    | none => simp [run, hh, step] at h
    | some G =>
      cases hp : pick G (a i) (r i) with
      | none => simp [run, hh, step, hp] at h
      | some p =>
        simp [run, hh, step, hp] at h
        subst H
        have hg := ih hh
        have hmem := pick_mem hp
        exact ⟨hg.1.erase p, by rw [List.length_erase_of_mem hmem, hg.2.1]; omega,
          fun _ hx => hg.2.2 (List.erase_subset hx)⟩

theorem run_prefix_max {n i : Nat} {a r : Nat → Nat} {H : List Nat}
    (hi : i<n) (h : run n a r i = some H) :
    ∃ m, H.max?=some m ∧ n-i≤m+1 := by
  have hinv := run_some_invariant h
  cases hm : H.max? with
  | none =>
    have hn := List.max?_eq_none_iff.mp hm
    simp [hn] at hinv
    omega
  | some m =>
    refine ⟨m,rfl,?_⟩
    have hh := max_ge_length hinv.1 hm
    omega

theorem maximum_step_succeeds {n i : Nat} {a r : Nat → Nat} {H : List Nat}
    (hi : i<n) (ha : prefValid n a) (h : run n a r i = some H) :
    ∃ p, pick H (a i) i = some p := by
  obtain ⟨m,hm,hl⟩ := run_prefix_max hi h
  apply (success_threshold hm).mpr
  have := ha i hi
  omega

theorem first_failure {n j : Nat} {a r : Nat → Nat}
    (hf : run n a r j = none) :
    ∃ i<j, ∃ H, run n a r i = some H ∧ pick H (a i) (r i) = none := by
  induction j with
  | zero => simp [run] at hf
  | succ j ih =>
    cases hh : run n a r j with
    | none =>
      obtain ⟨i,hi,H,hH,hp⟩ := ih hh
      exact ⟨i,by omega,H,hH,hp⟩
    | some H =>
      cases hp : pick H (a j) (r j) with
      | none => exact ⟨j,by omega,H,hh,hp⟩
      | some p => simp [run, hh, step, hp] at hf

-- This definition is exactly the immediate-successor condition for a maximal
-- failed vector in the finite product of chains, since success is an up-set.
def boundaryFailure (n : Nat) (a r : Nat → Nat) : Prop :=
    valid n r ∧ run n a r n = none ∧
    ∀ j<n, r j<j → success n a (bump r j)

-- Main necessity theorem: last nonmaximum coordinate is the first failure,
-- and a_i is forced by the rightmost pre-failure hole and that budget.
theorem boundary_failure_exact {n : Nat} {a r : Nat → Nat}
    (ha : prefValid n a) (hf : boundaryFailure n a r) :
    ∃ i<n, ∃ H m, run n a r i = some H ∧ H.max?=some m ∧
      r i<i ∧ (∀ j, i<j → j<n → r j=j) ∧ a i=m+r i+1 := by
  obtain ⟨hr,hn,hb⟩ := hf
  obtain ⟨i,hi,H,hH,hp⟩ := first_failure hn
  have hri : r i<i := by
    have hcap := hr i hi
    apply Classical.byContradiction
    intro hnot
    have he : r i=i := by omega
    obtain ⟨p,hp'⟩ := maximum_step_succeeds hi ha hH
    rw [he,hp'] at hp
    contradiction
  have hlast : ∀ j, i<j → j<n → r j=j := by
    intro j hij hj
    have hcap := hr j hj
    apply Classical.byContradiction
    intro hnot
    have hlt : r j<j := by omega
    have hs := hb j hj hlt
    obtain ⟨G,hG⟩ := success_prefix (show i+1≤n by omega) hs
    have hag := bump_agree (n:=n) (a:=a) (r:=r) (i:=i+1) (j:=j) (by omega)
    have hfail : run n a r (i+1) = none := by simp [run,hH,step,hp]
    rw [hag,hfail] at hG
    contradiction
  obtain ⟨m,hm,_⟩ := run_prefix_max hi hH
  have hs := hb i hi hri
  obtain ⟨G,hG⟩ := success_prefix (show i+1≤n by omega) hs
  have hag := bump_agree (n:=n) (a:=a) (r:=r) (i:=i) (j:=i) (by omega)
  have hp' : ∃ p, pick H (a i) (r i+1) = some p := by
    cases hq : pick H (a i) (r i+1) with
    | none => simp [run,hag,hH,step,bump,hq] at hG
    | some p => exact ⟨p,rfl⟩
  exact ⟨i,hi,H,m,hH,hm,hri,hlast,exact_unit_threshold hm hp hp'⟩

theorem boundary_failure_at_forced {n i : Nat} {a r : Nat → Nat} {H : List Nat} {m : Nat}
    (hi : i<n) (hH : run n a r i=some H) (hm : H.max?=some m)
    (he : a i=m+r i+1) : run n a r n=none := by
  have hp := (failure_threshold (a:=a i) (r:=r i) hm).mpr (by omega)
  apply run_none_later (i:=i+1) (by omega)
  simp [run,hH,step,hp]

-- Each prescribed successful prefix imposes an upper bound on the next
-- preference, whereas a maximal failure at this car imposes an equality.
-- These are exact scalar constraints, including empty intersections.
def allowed (n x : Nat) (ups eqs : List Nat) : Prop :=
    x<n ∧ (∀ u ∈ ups, x≤u) ∧ (∀ e ∈ eqs, x=e)

theorem allowed_eqs_empty {n x : Nat} {ups : List Nat} :
    allowed n x ups [] ↔ x<n ∧ ∀ u ∈ ups, x≤u := by simp [allowed]

theorem allowed_forced {n x y : Nat} {ups eqs : List Nat} {e : Nat}
    (he : e ∈ eqs) (hx : allowed n x ups eqs) (hy : allowed n y ups eqs) : x=y := by
  rw [hx.2.2 e he, hy.2.2 e he]

theorem allowed_initial {n x y : Nat} {ups : List Nat}
    (hxy : y≤x) (hx : allowed n x ups []) : allowed n y ups [] := by
  simp only [allowed, List.not_mem_nil, false_implies, implies_true, and_true] at *
  exact ⟨by omega,fun u hu => Nat.le_trans hxy (hx.2 u hu)⟩

-- The boundary-cover argument is independent of parking and quantifies the
-- complete product-order domain, not only sampled strategy vectors.
def below (n : Nat) (r s : Nat → Nat) : Prop := ∀ i<n, r i≤s i

theorem cover_suffices {n : Nat} {U P : (Nat → Nat) → Prop}
    {M F : (Nat → Nat) → Prop}
    (mono : ∀ r s, valid n r → valid n s → below n r s → P r → P s)
    (mcover : ∀ r, valid n r → U r → ∃ m, M m ∧ valid n m ∧ below n m r)
    (fcover : ∀ r, valid n r → ¬U r → ∃ f, F f ∧ valid n f ∧ below n r f)
    (ms : ∀ m, M m → P m) (ff : ∀ f, F f → ¬P f) :
    ∀ r, valid n r → (P r ↔ U r) := by
  intro r hr
  constructor
  · intro hp
    apply Classical.byContradiction
    intro hn
    obtain ⟨f,hf,hfv,hle⟩ := fcover r hr hn
    exact ff f hf (mono r f hr hfv hle hp)
  · intro hu
    obtain ⟨m,hm,hmv,hle⟩ := mcover r hr hu
    exact mono m r hmv hr hle (ms m hm)

-- A fresh proof of source monotonicity for the *same executable pick/run*.
def pc (H : List Nat) (k : Nat) : Nat := H.countP (fun p => decide (p<k))

theorem pc_split (H : List Nat) (k l : Nat) (hkl : k≤l) :
    pc H l = pc H k + H.countP (fun p => decide (k≤p ∧ p<l)) := by
  induction H with
  | nil => simp [pc]
  | cons p H ih =>
    simp only [pc, List.countP_cons, decide_eq_true_eq] at *
    by_cases hpk : p<k
    · have hpl : p<l := by omega
      simp [hpk,hpl,show ¬ k≤p by omega] at ih ⊢; omega
    · by_cases hpl : p<l
      · simp [hpk,hpl,show k≤p by omega] at ih ⊢; omega
      · simp [hpk,hpl] at ih ⊢; omega

theorem pc_gap {H : List Nat} {k l : Nat} (hkl : k≤l)
    (h : ∀ p∈H, ¬(k≤p ∧ p<l)) : pc H l=pc H k := by
  rw [pc_split H k l hkl]
  have he : H.countP (fun p => decide (k≤p ∧ p<l))=0 := by
    apply List.countP_eq_zero.mpr
    simpa using h
  omega

theorem pc_jump {H : List Nat} {k l p : Nat} (hp : p∈H) (hkp : k≤p) (hpl : p<l) :
    pc H k<pc H l := by
  rw [pc_split H k l (by omega)]
  have hp' : 0 < H.countP (fun q => decide (k≤q ∧ q<l)) := by
    apply List.countP_pos_iff.mpr
    exact ⟨p,hp,by simp [hkp,hpl]⟩
  omega

theorem pc_le_length (H : List Nat) (k : Nat) : pc H k≤H.length := List.countP_le_length

theorem pc_eq_length {H : List Nat} {k : Nat} : pc H k=H.length ↔ ∀ p∈H, p<k := by
  unfold pc
  rw [List.countP_eq_length]
  simp

theorem pc_erase {H : List Nat} {p : Nat} (hp : p∈H) (k : Nat) :
    pc H k = pc (H.erase p) k + if p<k then 1 else 0 := by
  induction H with
  | nil => simp at hp
  | cons q H ih =>
    by_cases he : q=p
    · subst q
      simp [pc, List.countP_cons]
    · have hm : p∈H := by simpa [List.mem_cons,Ne.symm he] using hp
      have hh := ih hm
      have hb : ¬(q==p)=true := by simpa
      simp only [List.erase_cons_tail hb, pc, List.countP_cons, decide_eq_true_eq] at *
      omega

theorem pick_eligible {H : List Nat} {a r x : Nat} (hx : pick H a r=some x) : a-r≤x := by
  unfold pick at hx
  split at hx
  next p hp =>
    have he : p=x := by simpa using hx
    subst p
    have hb := (List.mem_filter.mp (List.max?_eq_some_iff.mp hp).1).2
    simp at hb
    omega
  next hp =>
    have hf := (List.mem_filter.mp (List.min?_eq_some_iff.mp hx).1).2
    simp at hf
    omega

theorem pick_left_gap {H : List Nat} {a r x : Nat} (hx : pick H a r=some x) (hxa : x≤a) :
    ∀ q∈H, x<q → q≤a → False := by
  have he := pick_eligible hx
  unfold pick at hx
  split at hx
  next p hp =>
    have hh : p=x := by simpa using hx
    subst p
    have hmax := (List.max?_eq_some_iff.mp hp).2
    intro q hq hxq hqa
    have hq' : q∈back H a r := by
      apply List.mem_filter.mpr
      exact ⟨hq,by simp [show a-r≤q by omega,hqa]⟩
    have := hmax q hq'
    omega
  next hp =>
    have hf := (List.mem_filter.mp (List.min?_eq_some_iff.mp hx).1).2
    simp at hf
    omega

theorem pick_right_gap {H : List Nat} {a r x : Nat} (hx : pick H a r=some x) (hax : a<x) :
    ∀ q∈H, a-r≤q → q<x → False := by
  unfold pick at hx
  split at hx
  next p hp =>
    have hh : p=x := by simpa using hx
    subst p
    have hb := (List.mem_filter.mp (List.max?_eq_some_iff.mp hp).1).2
    simp at hb
    omega
  next hp =>
    intro q hq hqe hqx
    by_cases hqa : q≤a
    · have hnot := List.filter_eq_nil_iff.mp (List.max?_eq_none_iff.mp hp) q hq
      simp [hqe,hqa] at hnot
    · have hmin := (List.min?_eq_some_iff.mp hx).2
      have hq' : q∈forward H a := by
        apply List.mem_filter.mpr
        exact ⟨hq,by simp; omega⟩
      have := hmin q hq'
      omega

def dominates (H G : List Nat) : Prop := H.length=G.length ∧ ∀ k, pc G k≤pc H k

theorem pick_dom_exists {H G : List Nat} {a r s x : Nat}
    (hd : dominates H G) (hrs : r≤s) (hx : pick H a r=some x) :
    ∃ y, pick G a s=some y := by
  cases hy : pick G a s with
  | some y => exact ⟨y,rfl⟩
  | none =>
    have hb := pick_none_iff.mp hy
    have hfull : pc G (a-s)=G.length := pc_eq_length.mpr hb
    have hnot : pc H (a-s)≠H.length := by
      intro he
      have h := pc_eq_length.mp he x (pick_mem hx)
      have hx' := pick_eligible hx
      omega
    have hle := hd.2 (a-s)
    have hlen := pc_le_length H (a-s)
    have hlen' := hd.1
    omega

theorem pick_dom_step {H G : List Nat} {a r s x y : Nat}
    (hd : dominates H G) (hrs : r≤s) (hx : pick H a r=some x) (hy : pick G a s=some y) :
    dominates (H.erase x) (G.erase y) := by
  have hxm := pick_mem hx
  have hym := pick_mem hy
  have hxe := pick_eligible hx
  have hye := pick_eligible hy
  refine ⟨?_,?_⟩
  · rw [List.length_erase_of_mem hxm,List.length_erase_of_mem hym,hd.1]
  · intro k
    have h0 := hd.2 k
    have hxk := pc_erase hxm k
    have hyk := pc_erase hym k
    by_cases hxlt : x<k
    · by_cases hylt : y<k
      · simp [hxlt,hylt] at hxk hyk; omega
      · simp [hxlt,hylt] at hxk hyk
        by_cases heq : pc H k=pc G k
        · by_cases hya : y≤a
          · have hgap : pc H (a+1)=pc H k := by
              apply pc_gap (by omega)
              intro q hq hq'
              exact pick_left_gap hx (by omega) q hq (by omega) (by omega)
            have hjump := pc_jump hym (k:=k) (l:=a+1) (by omega) (by omega)
            have hdom := hd.2 (a+1)
            omega
          · have hgap : pc G k=pc G (a-s) := by
              apply pc_gap (by omega)
              intro q hq hq'
              exact pick_right_gap hy (by omega) q hq (by omega) (by omega)
            have hjump := pc_jump hxm (k:=a-s) (l:=k) (by omega) (by omega)
            have hdom := hd.2 (a-s)
            omega
        · omega
    · simp [hxlt] at hxk
      by_cases hylt : y<k <;> simp [hylt] at hyk <;> omega

theorem run_dom {n i : Nat} {a r s : Nat → Nat} {H : List Nat}
    (hrs : ∀ j<i, r j≤s j) (hh : run n a r i=some H) :
    ∃ G, run n a s i=some G ∧ dominates H G := by
  induction i generalizing H with
  | zero =>
    simp [run] at hh
    subst H
    exact ⟨List.range n,rfl,rfl,fun _ => Nat.le_refl _⟩
  | succ i ih =>
    cases hp : run n a r i with
    | none => simp [run,hp,step] at hh
    | some H' =>
      cases hq : pick H' (a i) (r i) with
      | none => simp [run,hp,step,hq] at hh
      | some x =>
        simp [run,hp,step,hq] at hh
        subst H
        obtain ⟨G',hg,hdom⟩ := ih (fun j hj => hrs j (by omega)) hp
        obtain ⟨y,hy⟩ := pick_dom_exists hdom (hrs i (by omega)) hq
        exact ⟨G'.erase y,by simp [run,hg,step,hy],pick_dom_step hdom (hrs i (by omega)) hq hy⟩

theorem literal_success_mono {n : Nat} {a r s : Nat → Nat}
    (hrs : ∀ j<n, r j≤s j) (hs : success n a r) : success n a s := by
  obtain ⟨H,hh⟩ := hs
  obtain ⟨G,hg,_⟩ := run_dom hrs hh
  exact ⟨G,hg⟩

def lastDef (n : Nat) (r : Nat→Nat) (i : Nat) : Prop :=
  i<n ∧ r i<i ∧ ∀ j, i<j → j<n → r j=j

def forcedFailure (n : Nat) (a r : Nat→Nat) : Prop :=
  ∃ i H m, lastDef n r i ∧ run n a r i=some H ∧ H.max?=some m ∧ a i=m+r i+1

theorem lastDef_unique {n i j : Nat} {r : Nat→Nat}
    (hi : lastDef n r i) (hj : lastDef n r j) : i=j := by
  rcases hi with ⟨hi,hri,hsi⟩
  rcases hj with ⟨hj,hrj,hsj⟩
  rcases Nat.lt_trichotomy i j with hij|hij|hij
  · have := hsi j hij hj; omega
  · exact hij
  · have := hsj i hij hi; omega

def realizes (n : Nat) (a : Nat→Nat) (U : (Nat→Nat)→Prop) : Prop :=
  ∀ r, valid n r → (success n a r ↔ U r)

-- Input assumptions are exactly the two supplied true boundary antichains
-- (membership, coverage, and the immediate successors of maximal failures).
-- No simulation/monotonicity axiom: success is the executable literal run.
theorem realizer_iff {n : Nat} {a : Nat→Nat} {U M F : (Nat→Nat)→Prop}
    (ha : prefValid n a)
    (minIn : ∀ m, M m → valid n m ∧ U m)
    (maxIn : ∀ f, F f → valid n f ∧ ¬U f ∧ ∀ j<n, f j<j → U (bump f j))
    (mcover : ∀ r, valid n r → U r → ∃ m, M m ∧ valid n m ∧ below n m r)
    (fcover : ∀ r, valid n r → ¬U r → ∃ f, F f ∧ valid n f ∧ below n r f) :
    realizes n a U ↔ (∀ m, M m → success n a m) ∧ (∀ f, F f → forcedFailure n a f) := by
  constructor
  · intro h
    constructor
    · intro m hm
      have hm' := minIn m hm
      exact (h m hm'.1).mpr hm'.2
    · intro f hf
      obtain ⟨hfv,hfu,hfb⟩ := maxIn f hf
      have hfail : run n a f n=none := by
        cases hq : run n a f n with
        | none => rfl
        | some H => exact False.elim (hfu ((h f hfv).mp ⟨H,hq⟩))
      have hb : boundaryFailure n a f := by
        refine ⟨hfv,hfail,?_⟩
        intro j hj hfj
        apply (h (bump f j) ?_).mpr (hfb j hj hfj)
        intro i hi
        by_cases he : i=j
        · subst i; simp [bump]; omega
        · simpa [bump,he] using hfv i hi
      obtain ⟨i,hi,H,m,hH,hm,hri,hlast,he⟩ := boundary_failure_exact ha hb
      exact ⟨i,H,m,⟨hi,hri,hlast⟩,hH,hm,he⟩
  · intro h
    apply cover_suffices (P:=success n a) (M:=M) (F:=F)
      (fun r s _ _ hrs hs => literal_success_mono hrs hs) mcover fcover h.1
    intro f hf hs
    obtain ⟨i,H,m,hi,hH,hm,he⟩ := h.2 f hf
    obtain ⟨G,hG⟩ := hs
    rw [boundary_failure_at_forced hi.1 hH hm he] at hG
    contradiction

theorem run_pref_agree {n i : Nat} {a b r : Nat→Nat} (h : ∀ j<i, a j=b j) :
    run n a r i=run n b r i := by
  induction i with
  | zero => rfl
  | succ i ih => simp only [run]; rw [ih (fun j hj => h j (by omega)),h i (by omega)]

def active (n : Nat) (F : (Nat→Nat)→Prop) (i : Nat) : Prop :=
  ∃ f, F f ∧ lastDef n f i

-- The exact forced/free reconstruction gives injectivity of projection onto
-- all inactive coordinates. The finite cardinal bound follows immediately.
theorem inactive_projection_injective {n : Nat} {a b : Nat→Nat} {F : (Nat→Nat)→Prop}
    (ha : ∀ f, F f → forcedFailure n a f)
    (hb : ∀ f, F f → forcedFailure n b f)
    (hfree : ∀ i<n, ¬active n F i → a i=b i) : ∀ i<n, a i=b i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    by_cases hac : active n F i
    · obtain ⟨f,hf,hil⟩ := hac
      obtain ⟨j,H,m,hjl,hH,hm,he⟩ := ha f hf
      obtain ⟨k,G,q,hkl,hG,hq,he'⟩ := hb f hf
      have hj := lastDef_unique hjl hil
      have hk := lastDef_unique hkl hil
      subst j; subst k
      have hr := run_pref_agree (n:=n) (r:=f) (i:=i) (fun j hj => ih j hj (by omega))
      rw [hH,hG] at hr
      have hHG : H=G := Option.some.inj hr
      subst G
      rw [hm] at hq
      have hmq : m=q := Option.some.inj hq
      omega
    · exact hfree i hi hac

#print axioms lastDef_unique
#print axioms realizer_iff
#print axioms run_pref_agree
#print axioms inactive_projection_injective

#print axioms pc_split
#print axioms pc_gap
#print axioms pc_jump
#print axioms pc_erase
#print axioms pick_eligible
#print axioms pick_left_gap
#print axioms pick_right_gap
#print axioms pick_dom_exists
#print axioms pick_dom_step
#print axioms run_dom
#print axioms literal_success_mono

#print axioms pick_mem
#print axioms pick_none_iff
#print axioms failure_threshold
#print axioms success_threshold
#print axioms exact_unit_threshold
#print axioms max_ge_length
#print axioms run_agree
#print axioms bump_agree
#print axioms run_none_later
#print axioms success_prefix
#print axioms run_some_invariant
#print axioms run_prefix_max
#print axioms maximum_step_succeeds
#print axioms first_failure
#print axioms boundary_failure_exact
#print axioms boundary_failure_at_forced
#print axioms allowed_eqs_empty
#print axioms allowed_forced
#print axioms allowed_initial
#print axioms cover_suffices

end NaplesBoundary81
