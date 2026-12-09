import Std

/-! Agent67: core formalization of the parking lucky-to-pointer bijection.
    No mathlib dependencies. Nat slots start at 1. -/
namespace Parking67

set_option maxHeartbeats 3000000

/-- Remove the first free slot at least as large as the request. -/
def step (p : Nat) : List Nat → List Nat
  | [] => []
  | a :: as => if p ≤ a then as else a :: step p as

def run (fs : List Nat) (ps : List Nat) : List Nat := ps.foldl (fun f p => step p f) fs

def low (k : Nat) (xs : List Nat) : Nat := xs.countP (fun x => decide (x ≤ k))

theorem step_sublist (p : Nat) (fs : List Nat) : (step p fs).Sublist fs := by
  induction fs with
  | nil => exact .slnil
  | cons a as ih =>
    simp only [step]
    split
    · exact .cons a (List.Sublist.refl _)
    · exact .cons₂ a ih

theorem step_subset (p : Nat) (fs : List Nat) : step p fs ⊆ fs := (step_sublist p fs).subset

theorem step_sorted {fs : List Nat} (h : fs.Pairwise (· < ·)) (p : Nat) :
    (step p fs).Pairwise (· < ·) := h.sublist (step_sublist p fs)

theorem step_len (p : Nat) (fs : List Nat) : (step p fs).length + 1 ≥ fs.length := by
  induction fs with
  | nil => simp [step]
  | cons a as ih =>
    simp only [step]
    split <;> simp_all <;> omega

theorem step_len_le (p : Nat) (fs : List Nat) : (step p fs).length ≤ fs.length :=
  (step_sublist p fs).length_le

theorem step_of_all_lt {p : Nat} {fs : List Nat} (h : ∀ a ∈ fs, a < p) : step p fs = fs := by
  induction fs with
  | nil => rfl
  | cons a as ih =>
    have ha := h a (by simp)
    have hb : ∀ b ∈ as, b < p := fun b hb => h b (by simp [hb])
    simp [step, Nat.not_le.mpr ha, ih hb]

theorem step_of_exists {p : Nat} {fs : List Nat} (h : ∃ a ∈ fs, p ≤ a) :
    (step p fs).length + 1 = fs.length := by
  induction fs with
  | nil => simp at h
  | cons a as ih =>
    by_cases ha : p ≤ a
    · simp [step,ha]
    · have h' : ∃ b ∈ as, p ≤ b := by
        obtain ⟨b,hb,hp⟩ := h
        simp only [List.mem_cons] at hb
        rcases hb with rfl | hb
        · contradiction
        · exact ⟨b,hb,hp⟩
      simp only [step, if_neg ha, List.length_cons]
      have := ih h'
      omega

theorem step_comm {fs : List Nat} (hs : fs.Pairwise (· < ·)) (x y : Nat) (hxy : x ≤ y) :
    step y (step x fs) = step x (step y fs) := by
  induction fs with
  | nil => rfl
  | cons a as ih =>
    have hp := List.pairwise_cons.mp hs
    by_cases hx : x ≤ a
    · by_cases hy : y ≤ a
      · simp only [step, if_pos hx, if_pos hy]
        cases as with
        | nil => rfl
        | cons b bs =>
          have hab := hp.1 b (by simp)
          have hxb : x ≤ b := by omega
          have hyb : y ≤ b := by omega
          simp [step, hxb, hyb]
      · simp [step, hx, hy]
    · have hy : ¬ y ≤ a := by omega
      simp [step, hx, hy, ih hp.2]

theorem run_nil (fs : List Nat) : run fs [] = fs := rfl

theorem run_cons (fs : List Nat) (p : Nat) (ps : List Nat) :
    run fs (p::ps) = run (step p fs) ps := rfl

theorem run_append (fs pre post : List Nat) :
    run fs (pre ++ post) = run (run fs pre) post := by simp [run,List.foldl_append]

theorem run_sublist (fs ps : List Nat) : (run fs ps).Sublist fs := by
  induction ps generalizing fs with
  | nil => exact List.Sublist.refl _
  | cons p ps ih => exact (ih (step p fs)).trans (step_sublist p fs)

theorem run_sorted {fs : List Nat} (hs : fs.Pairwise (· < ·)) (ps : List Nat) :
    (run fs ps).Pairwise (· < ·) := hs.sublist (run_sublist fs ps)

theorem run_length_lower (fs ps : List Nat) : fs.length ≤ (run fs ps).length + ps.length := by
  induction ps generalizing fs with
  | nil => simp [run]
  | cons p ps ih =>
    simp only [run_cons,List.length_cons]
    have := ih (step p fs)
    have := step_len p fs
    omega

theorem run_perm {a b : List Nat} (h : a.Perm b) {fs : List Nat} (hs : fs.Pairwise (· < ·)) :
    run fs a = run fs b := by
  induction h generalizing fs with
  | nil => rfl
  | cons x h ih =>
    simp only [run_cons]
    exact ih (step_sorted hs x)
  | swap x y ps =>
    simp only [run_cons]
    by_cases hxy : x ≤ y
    · rw [step_comm hs x y hxy]
    · rw [step_comm hs y x (by omega)]
  | trans h₁ h₂ ih₁ ih₂ => exact (ih₁ hs).trans (ih₂ hs)

theorem low_cons (k a : Nat) (as : List Nat) : low k (a::as) = low k as + (if a ≤ k then 1 else 0) := by
  simp [low,List.countP_cons]

/-- In a final free cut k, exactly the requests ≤k have consumed slots ≤k. -/
theorem step_cut {fs : List Nat} (hs : fs.Pairwise (· < ·)) {p k : Nat} (hk : k ∈ step p fs) :
    low k fs = low k (step p fs) + (if p ≤ k then 1 else 0) := by
  induction fs with
  | nil => simp [step] at hk
  | cons a as ih =>
    have hp := List.pairwise_cons.mp hs
    by_cases hpa : p ≤ a
    · simp only [step,if_pos hpa] at hk ⊢
      have hak := hp.1 k hk
      have ha : a ≤ k := by omega
      have hp' : p ≤ k := by omega
      simp [low,List.countP_cons,ha,hp']
    · simp only [step,if_neg hpa] at hk ⊢
      simp only [List.mem_cons] at hk
      rcases hk with rfl | hk
      · have hall : ∀ b ∈ as, k < b := hp.1
        have hc : low k as = 0 := by
          unfold low
          apply List.countP_eq_zero.mpr
          intro b hb
          have := hall b hb
          simp; omega
        have hc' : low k (step p as) = 0 := by
          have hh := (step_sublist p as).countP_le (p := fun b => decide (b ≤ k))
          unfold low at hc ⊢
          omega
        simp [low_cons,hpa,hc,hc']
      · have he := ih hp.2 hk
        rw [low_cons,low_cons,he]
        omega

theorem step_cut_le (fs : List Nat) (p k : Nat) :
    low k fs ≤ low k (step p fs) + (if p ≤ k then 1 else 0) := by
  induction fs with
  | nil => simp [low,step]
  | cons a as ih =>
    by_cases hpa : p ≤ a
    · simp only [step,if_pos hpa,low,List.countP_cons,decide_eq_true_eq]
      by_cases hak : a ≤ k
      · have hpk : p ≤ k := by omega
        simp [hak,hpk]
      · simp [hak]
    · simp only [step,if_neg hpa,low,List.countP_cons,decide_eq_true_eq] at ih ⊢
      omega

theorem run_cut {fs : List Nat} (hs : fs.Pairwise (· < ·)) (ps : List Nat) (k : Nat)
    (hk : k ∈ run fs ps) : low k fs = low k (run fs ps) + low k ps := by
  induction ps generalizing fs with
  | nil => simp [run,low]
  | cons p ps ih =>
    simp only [run_cons] at hk ⊢
    have hks : k ∈ step p fs := (run_sublist (step p fs) ps).subset hk
    have h₁ := step_cut hs hks
    have h₂ := ih (step_sorted hs p) hk
    simp only [low,List.countP_cons,decide_eq_true_eq] at h₁ h₂ ⊢
    omega

theorem run_cut_le (fs ps : List Nat) (k : Nat) :
    low k fs ≤ low k (run fs ps) + low k ps := by
  induction ps generalizing fs with
  | nil => simp [run,low]
  | cons p ps ih =>
    simp only [run_cons]
    have h₁ := step_cut_le fs p k
    have h₂ := ih (step p fs)
    simp only [low,List.countP_cons,decide_eq_true_eq] at h₁ h₂ ⊢
    omega

/-- The positive classical spaces [1,n]. -/
def spaces (n : Nat) := List.range' 1 n

theorem mem_spaces {k n : Nat} : k ∈ spaces n ↔ 1 ≤ k ∧ k ≤ n := by
  simp only [spaces,List.mem_range',Nat.mul_one,Nat.one_mul]
  constructor
  · rintro ⟨i,hi,rfl⟩; omega
  · intro h; exact ⟨k-1, by omega, by omega⟩

theorem spaces_len (n : Nat) : (spaces n).length = n := by simp [spaces]

theorem range'_sorted (s n : Nat) : (List.range' s n).Pairwise (· < ·) := by
  induction n generalizing s with
  | zero => simp [List.range']
  | succ n ih =>
    simp only [List.range'_succ,List.pairwise_cons]
    constructor
    · intro a ha
      rcases List.mem_range'.mp ha with ⟨i,hi,ha⟩
      simp at ha
      omega
    · exact ih (s+1)

theorem spaces_sorted (n : Nat) : (spaces n).Pairwise (· < ·) := range'_sorted 1 n

theorem low_range' (s n k : Nat) : low k (List.range' s n) = min n (k+1-s) := by
  induction n generalizing s with
  | zero => simp [List.range',low]
  | succ n ih =>
    simp only [List.range'_succ, low, List.countP_cons,decide_eq_true_eq]
    have h := ih (s+1)
    unfold low at h
    rw [h]
    by_cases hk : s ≤ k <;> simp [hk] <;> omega

theorem low_spaces (n k : Nat) : low k (spaces n) = min n k := by
  rw [spaces,low_range']; simp

/-- PF is the exact sorted-word prefix-count condition (with positive requests). -/
def PF (n : Nat) (ps : List Nat) : Prop :=
  ps.length = n ∧ (∀ p ∈ ps, 1 ≤ p) ∧ (∀ k, 1 ≤ k → k ≤ n → k ≤ low k ps)

theorem pf_iff_run_empty {n : Nat} {ps : List Nat} (hlen : ps.length = n)
    (hpos : ∀ p ∈ ps, 1 ≤ p) : PF n ps ↔ run (spaces n) ps = [] := by
  constructor
  · intro h
    cases he : run (spaces n) ps with
    | nil => rfl
    | cons k ks =>
      have hk : k ∈ run (spaces n) ps := by simp [he]
      have hk₀ := mem_spaces.mp ((run_sublist (spaces n) ps).subset hk)
      have hc := run_cut (spaces_sorted n) ps k hk
      rw [he,low_spaces] at hc
      have hck : 1 ≤ low k (k::ks) := by simp [low,List.countP_cons]
      have := h.2.2 k hk₀.1 hk₀.2
      omega
  · intro h
    refine ⟨hlen,hpos,?_⟩
    intro k hk hkn
    have hc := run_cut_le (spaces n) ps k
    rw [h,low_spaces] at hc
    simp only [low, List.countP_nil, Nat.zero_add] at hc ⊢
    omega

theorem perm_middle_to_end (pre post : List Nat) (x : Nat) :
    (pre ++ x::post).Perm (pre ++ post ++ [x]) := by
  have h := (List.perm_append_singleton x post).symm
  simpa [List.append_assoc] using List.Perm.append_left pre h

/-- Unique empty space after deleting a car of a successful n-car word. -/
theorem delete_one_empty {n x : Nat} {pre post : List Nat} (hp : PF n (pre ++ x::post)) :
    ∃ k, 1 ≤ k ∧ k ≤ n ∧ run (spaces n) (pre ++ post) = [k] := by
  have h := (pf_iff_run_empty hp.1 hp.2.1).mp hp
  rw [run_perm (perm_middle_to_end pre post x) (spaces_sorted n),run_append] at h
  have hl := run_length_lower (spaces n) (pre ++ post)
  have he := run_length_lower (run (spaces n) (pre ++ post)) [x]
  rw [h] at he
  have hlen := hp.1
  simp [spaces_len] at hl
  simp at he hlen
  have hh : (run (spaces n) (pre ++ post)).length = 1 := by omega
  obtain ⟨k,hk⟩ := List.length_eq_one_iff.mp hh
  have km : k ∈ run (spaces n) (pre ++ post) := by simp [hk]
  have kb := mem_spaces.mp ((run_sublist (spaces n) (pre ++ post)).subset km)
  exact ⟨k,kb.1,kb.2,hk⟩

theorem replacement_pf {n k x : Nat} {pre post : List Nat}
    (hlen : pre.length + post.length + 1 = n)
    (hpos : ∀ p ∈ pre ++ post, 1 ≤ p) (hx : 1 ≤ x)
    (hk : run (spaces n) (pre ++ post) = [k]) :
    PF n (pre ++ x::post) ↔ x ≤ k := by
  have hlen' : (pre ++ x::post).length = n := by simp; omega
  have hpos' : ∀ p ∈ pre ++ x::post, 1 ≤ p := by
    intro p hp
    simp only [List.mem_append,List.mem_cons] at hp
    rcases hp with hp | rfl | hp
    · exact hpos p (by simp [hp])
    · exact hx
    · exact hpos p (by simp [hp])
  rw [pf_iff_run_empty hlen' hpos',run_perm (perm_middle_to_end pre post x) (spaces_sorted n),run_append,hk]
  by_cases h : x ≤ k <;> simp [run_cons,run_nil,step,h]

/-- Cardinality of lucky slots equals the eligible later-parent positions plus root.
    The prefix and suffix are arbitrary; no bound on n. -/
theorem local_choice_count {n k : Nat} {pre post : List Nat}
    (hk : run (spaces n) (pre ++ post) = [k]) :
    ((run (spaces n) pre).filter (fun x => decide (x ≤ k))).length = low k post + 1 := by
  have hr := hk
  rw [run_append] at hr
  have hm : k ∈ run (run (spaces n) pre) post := by simp [hr]
  have hc := run_cut (run_sorted (spaces_sorted n) pre) post k hm
  rw [hr] at hc
  simp [low,List.countP_eq_length_filter] at hc ⊢
  omega

/-- Later eligible indices, ending with the distinguished root index post.length. -/
def parents (k : Nat) : List Nat → List Nat
  | [] => [0]
  | p :: ps => (if p ≤ k then [0] else []) ++ (parents k ps).map Nat.succ

theorem parents_len (k : Nat) (post : List Nat) : (parents k post).length = low k post + 1 := by
  induction post with
  | nil => simp [parents,low]
  | cons p ps ih =>
    rw [parents,List.length_append,List.length_map,ih,low_cons]
    by_cases h : p ≤ k <;> simp [h] <;> omega

theorem parents_sorted (k : Nat) (post : List Nat) : (parents k post).Pairwise (· < ·) := by
  induction post with
  | nil => simp [parents]
  | cons p ps ih =>
    have hm : ((parents k ps).map Nat.succ).Pairwise (· < ·) := by
      rw [List.pairwise_map]
      exact ih.imp (by intro a b h; omega)
    by_cases h : p ≤ k
    · simp [parents,h,List.pairwise_cons,hm]
    · simp [parents,h,hm]

def parentLabel (post : List Nat) (j : Nat) : Nat := post[j]?.getD 1

theorem parents_mem {k j : Nat} {post : List Nat} (hk : 1 ≤ k) :
    j ∈ parents k post ↔ j ≤ post.length ∧ parentLabel post j ≤ k := by
  induction post generalizing j with
  | nil => simp [parents,parentLabel,hk]
  | cons p ps ih =>
    cases j with
    | zero =>
      by_cases h : p ≤ k <;> simp [parents,parentLabel,h]
    | succ j =>
      by_cases h : p ≤ k <;>
        simp [parents,h,parentLabel,List.mem_map,ih, Nat.succ_le_succ_iff] <;>
        (change (j ≤ ps.length ∧ parentLabel ps j ≤ k) ↔ _; rfl)

theorem parent_positive {post : List Nat} (h : ∀ p ∈ post, 1 ≤ p) (j : Nat) :
    1 ≤ parentLabel post j := by
  unfold parentLabel
  by_cases hj : j < post.length
  · rw [List.getElem?_eq_getElem hj]
    exact h _ (List.getElem_mem hj)
  · simp [List.getElem?_eq_none_iff.mpr (by omega : post.length ≤ j)]

structure Iso (A B : Type) where
  to : A → B
  inv : B → A
  left : ∀ a, inv (to a) = a
  right : ∀ b, to (inv b) = b

def Iso.symm {A B : Type} (e : Iso A B) : Iso B A := ⟨e.inv,e.to,e.right,e.left⟩
def Iso.trans {A B C : Type} (e : Iso A B) (f : Iso B C) : Iso A C :=
  ⟨f.to ∘ e.to, e.inv ∘ f.inv, by intro a; simp [e.left,f.left], by intro b; simp [e.right,f.right]⟩

abbrev Member (l : List Nat) := {x : Nat // x ∈ l}

def rankTo (D E : List Nat) (hl : D.length = E.length) (x : Member D) : Member E :=
  let h : D.idxOf x.val < E.length := hl ▸ List.idxOf_lt_length_of_mem x.property
  ⟨E[D.idxOf x.val]'h,List.getElem_mem h⟩

theorem rank_inverse {D E : List Nat} (hn : E.Nodup) (hl : D.length = E.length) (x : Member D) :
    rankTo E D hl.symm (rankTo D E hl x) = x := by
  apply Subtype.ext
  unfold rankTo
  dsimp only
  simp only [hn.idxOf_getElem, List.getElem_idxOf]

def rankIso (D E : List Nat) (hd : D.Nodup) (he : E.Nodup) (hl : D.length = E.length) :
    Iso (Member D) (Member E) :=
  ⟨rankTo D E hl,rankTo E D hl.symm,rank_inverse he hl,rank_inverse hd hl.symm⟩

def LuckyFibre (n : Nat) (pre post : List Nat) :=
  {x : Nat // PF n (pre ++ x::post) ∧ x ∈ run (spaces n) pre}

def PointerFibre (n : Nat) (pre post : List Nat) :=
  {j : Nat // j ≤ post.length ∧ PF n (pre ++ parentLabel post j :: post)}

def subtypeIso {P Q : Nat → Prop} (h : ∀ x, P x ↔ Q x) : Iso {x // P x} {x // Q x} :=
  ⟨fun x => ⟨x.val,(h x.val).mp x.property⟩,fun x => ⟨x.val,(h x.val).mpr x.property⟩,
    by intro x; rfl,by intro x; rfl⟩

theorem lucky_fibre_iff {n k x : Nat} {pre post : List Nat}
    (hlen : pre.length + post.length + 1 = n) (hpos : ∀ p ∈ pre ++ post, 1 ≤ p)
    (hk : run (spaces n) (pre ++ post) = [k]) :
    (PF n (pre ++ x::post) ∧ x ∈ run (spaces n) pre) ↔
    x ∈ (run (spaces n) pre).filter (fun x => decide (x ≤ k)) := by
  constructor
  · rintro ⟨hp,hm⟩
    have hx := hp.2.1 x (by simp)
    exact List.mem_filter.mpr ⟨hm,by simpa using (replacement_pf hlen hpos hx hk).mp hp⟩
  · intro hm
    rcases List.mem_filter.mp hm with ⟨hm,hx⟩
    have hx' := (mem_spaces.mp ((run_sublist (spaces n) pre).subset hm)).1
    exact ⟨(replacement_pf hlen hpos hx' hk).mpr (by simpa using hx),hm⟩

theorem pointer_fibre_iff {n k j : Nat} {pre post : List Nat}
    (hlen : pre.length + post.length + 1 = n) (hpos : ∀ p ∈ pre ++ post, 1 ≤ p)
    (hk : run (spaces n) (pre ++ post) = [k]) (hkpos : 1 ≤ k) :
    (j ≤ post.length ∧ PF n (pre ++ parentLabel post j :: post)) ↔ j ∈ parents k post := by
  have hp := parent_positive (post := post) (fun p hp => hpos p (List.mem_append.mpr (Or.inr hp))) j
  rw [parents_mem hkpos,replacement_pf hlen hpos hp hk]

def local_fibre_iso {n k : Nat} {pre post : List Nat}
    (hlen : pre.length + post.length + 1 = n) (hpos : ∀ p ∈ pre ++ post, 1 ≤ p)
    (hk : run (spaces n) (pre ++ post) = [k]) (hkpos : 1 ≤ k) :
    Iso (LuckyFibre n pre post) (PointerFibre n pre post) :=
  let D := (run (spaces n) pre).filter (fun x => decide (x ≤ k))
  let E := parents k post
  let hd0 : (run (spaces n) pre).Nodup := (run_sorted (spaces_sorted n) pre).imp (fun h => Nat.ne_of_lt h)
  let hd : D.Nodup := hd0.sublist List.filter_sublist
  let he : E.Nodup := (parents_sorted k post).imp (fun h => Nat.ne_of_lt h)
  let hl : D.length = E.length := (local_choice_count hk).trans (parents_len k post).symm
  (subtypeIso (fun _ => lucky_fibre_iff hlen hpos hk)).trans
    ((rankIso D E hd he hl).trans (subtypeIso (fun _ => pointer_fibre_iff hlen hpos hk hkpos)).symm)

/-- All fibres, even the empty ones, have a bijection. -/
noncomputable def all_local_fibres (n : Nat) (pre post : List Nat) : Iso (LuckyFibre n pre post) (PointerFibre n pre post) := by
  classical
  by_cases h : ∃ x, PF n (pre ++ x::post)
  · let x := Classical.choose h
    have hp := Classical.choose_spec h
    let k := Classical.choose (delete_one_empty hp)
    have hk := Classical.choose_spec (delete_one_empty hp)
    have hl := hp.1
    simp at hl
    have hl' : pre.length + post.length + 1 = n := by omega
    have hpos : ∀ p ∈ pre ++ post, 1 ≤ p := by
      intro p hm
      apply hp.2.1
      simp only [List.mem_append,List.mem_cons] at hm ⊢
      exact hm.elim Or.inl (fun h => Or.inr (Or.inr h))
    exact local_fibre_iso hl' hpos hk.2.2 hk.1
  · have hL : ∀ a : LuckyFibre n pre post, False := fun a => h ⟨a.val,a.property.1⟩
    have hR : ∀ a : PointerFibre n pre post, False := fun a => h ⟨_,a.property.2⟩
    exact ⟨fun a => (hL a).elim,fun a => (hR a).elim,fun a => (hL a).elim,fun a => (hR a).elim⟩

/-! Global classical transformation. Free entries may carry arbitrary data
    constrained only by their own labels (physical within-block offsets). -/
inductive Mode where
  | free | lucky | pointer
  deriving DecidableEq, Repr

structure Car where
  label : Nat
  tag : Nat
  deriving DecidableEq, Repr

def labels (cs : List Car) := cs.map Car.label

def rule (n : Nat) (F : Nat → Nat → Prop) (hist : List Nat) (m : Mode) (c : Car) (cs : List Car) : Prop :=
  match m with
  | .free => F c.label c.tag
  | .lucky => c.tag = 0 ∧ c.label ∈ run (spaces n) hist
  | .pointer => c.tag ≤ cs.length ∧ c.label = parentLabel (labels cs) c.tag

def OK (n : Nat) (F : Nat → Nat → Prop) (hist : List Nat) : List Mode → List Car → Prop
  | [], [] => True
  | m::ms, c::cs => rule n F hist m c cs ∧ OK n F (hist++[c.label]) ms cs
  | _, _ => False

theorem ok_length {n : Nat} {F : Nat → Nat → Prop} {hist : List Nat} {ms : List Mode} {cs : List Car}
    (h : OK n F hist ms cs) : cs.length = ms.length := by
  induction ms generalizing hist cs with
  | nil => cases cs <;> simp [OK] at h ⊢
  | cons m ms ih =>
    cases cs with
    | nil => simp [OK] at h
    | cons c cs =>
      simp only [OK] at h
      simp [ih h.2]

def Front (ms : List Mode) := ∀ m ∈ ms, m ≠ Mode.pointer
def Back (ms : List Mode) := ∀ m ∈ ms, m ≠ Mode.lucky

theorem front_append {n : Nat} {F : Nat → Nat → Prop} {hist : List Nat} {front ms : List Mode}
    {pre cs : List Car} (hf : Front front) (hl : pre.length = front.length) :
    OK n F hist (front++ms) (pre++cs) ↔
    OK n F hist front pre ∧ OK n F (hist++labels pre) ms cs := by
  induction front generalizing hist pre with
  | nil =>
    cases pre with
    | nil => simp [OK,labels]
    | cons c pre => simp at hl
  | cons m front ih =>
    cases pre with
    | nil => simp at hl
    | cons c pre =>
      have hf' : Front front := fun m hm => hf m (by simp [hm])
      have hln : pre.length = front.length := by simpa using hl
      have hm : m ≠ Mode.pointer := hf m (by simp)
      have hrec := ih (hist := hist++[c.label]) (pre := pre) hf' hln
      cases m with
      | pointer => exact (hm rfl).elim
      | free =>
        simp only [List.cons_append,OK,rule,hrec,labels,List.map_cons,List.append_assoc,List.singleton_append]
        exact and_assoc.symm
      | lucky =>
        simp only [List.cons_append,OK,rule,hrec,labels,List.map_cons,List.append_assoc,List.singleton_append]
        exact and_assoc.symm

theorem back_indep {n : Nat} {F : Nat → Nat → Prop} {h1 h2 : List Nat} {back : List Mode} {cs : List Car}
    (hb : Back back) : OK n F h1 back cs ↔ OK n F h2 back cs := by
  induction back generalizing h1 h2 cs with
  | nil => cases cs <;> simp [OK]
  | cons m ms ih =>
    cases cs with
    | nil => simp [OK]
    | cons c cs =>
      have hb' : Back ms := fun m hm => hb m (by simp [hm])
      have hm : m ≠ Mode.lucky := hb m (by simp)
      have hrec := ih (h1 := h1++[c.label]) (h2 := h2++[c.label]) (cs := cs) hb'
      cases m with
      | lucky => exact (hm rfl).elim
      | free => simp only [OK,rule,hrec]
      | pointer => simp only [OK,rule,hrec]

def State (n : Nat) (F : Nat → Nat → Prop) (ms : List Mode) :=
  {cs : List Car // PF n (labels cs) ∧ OK n F [] ms cs}

/-- Split at the selected car. -/
structure SplitCar where
  pre : List Car
  car : Car
  post : List Car
  deriving DecidableEq, Repr

def SplitCar.word (s : SplitCar) := s.pre ++ s.car :: s.post

def SplitState (n : Nat) (F : Nat → Nat → Prop) (front back : List Mode) (m : Mode) :=
  {s : SplitCar // s.pre.length = front.length ∧ PF n (labels s.word) ∧ OK n F [] (front++m::back) s.word}

theorem split_exists (cs : List Car) (k : Nat) (hk : k < cs.length) :
    ∃ s : SplitCar, s.pre.length = k ∧ s.word = cs := by
  induction k generalizing cs with
  | zero =>
    cases cs with
    | nil => simp at hk
    | cons c cs => exact ⟨⟨[],c,cs⟩,rfl,rfl⟩
  | succ k ih =>
    cases cs with
    | nil => simp at hk
    | cons c cs =>
      obtain ⟨s,hs,hw⟩ := ih cs (by simp at hk; omega)
      exact ⟨⟨c::s.pre,s.car,s.post⟩,by simp [hs],by simp [SplitCar.word] at hw ⊢; exact hw⟩

theorem split_unique (s t : SplitCar) (hl : s.pre.length = t.pre.length) (hw : s.word = t.word) : s = t := by
  rcases s with ⟨pre,c,post⟩
  rcases t with ⟨pre',c',post'⟩
  simp only [SplitCar.word] at hl hw
  induction pre generalizing pre' with
  | nil =>
    cases pre' with
    | nil => simp_all
    | cons a as => simp at hl
  | cons a as ih =>
    cases pre' with
    | nil => simp at hl
    | cons b bs =>
      simp only [List.cons_append,List.cons.injEq] at hw
      have hs := ih bs (by simpa using hl) hw.2
      cases hs
      simp [hw.1]

noncomputable def splitIso (n : Nat) (F : Nat → Nat → Prop) (front back : List Mode) (m : Mode) :
    Iso (State n F (front++m::back)) (SplitState n F front back m) := by
  classical
  have hex (a : State n F (front++m::back)) : ∃ s : SplitCar, s.pre.length = front.length ∧ s.word = a.val := by
    apply split_exists
    have hl := ok_length a.property.2
    simp at hl
    omega
  let chooseSplit (a : State n F (front++m::back)) := Classical.choose (hex a)
  have hs (a : State n F (front++m::back)) : (chooseSplit a).pre.length = front.length ∧ (chooseSplit a).word = a.val :=
    Classical.choose_spec (hex a)
  let f (a : State n F (front++m::back)) : SplitState n F front back m :=
    ⟨chooseSplit a,(hs a).1,by rw [(hs a).2]; exact a.property⟩
  let g (s : SplitState n F front back m) : State n F (front++m::back) := ⟨s.val.word,s.property.2⟩
  exact ⟨f,g,by intro a; apply Subtype.ext; exact (hs a).2,
    by intro s; apply Subtype.ext; exact split_unique _ _ ((hs (g s)).1.trans s.property.1.symm) (hs (g s)).2⟩

theorem split_ok {n : Nat} {F : Nat → Nat → Prop} {front back : List Mode} {m : Mode} {s : SplitCar}
    (hf : Front front) (hb : Back back) (hl : s.pre.length = front.length) :
    OK n F [] (front++m::back) s.word ↔
    OK n F [] front s.pre ∧ rule n F (labels s.pre) m s.car s.post ∧ OK n F [] back s.post := by
  unfold SplitCar.word
  rw [front_append hf hl]
  simp only [List.nil_append,OK]
  exact and_congr_right (fun _ => and_congr_right (fun _ => back_indep hb))

theorem split_labels (s : SplitCar) : labels s.word = labels s.pre ++ s.car.label :: labels s.post := by
  simp [labels,SplitCar.word]

def split_lucky_fibre {n : Nat} {F : Nat → Nat → Prop} {front back : List Mode}
    (hf : Front front) (hb : Back back) (s : SplitState n F front back .lucky) :
    LuckyFibre n (labels s.val.pre) (labels s.val.post) := by
  have h := (split_ok hf hb s.property.1).mp s.property.2.2
  exact ⟨s.val.car.label,by simpa [split_labels] using s.property.2.1,h.2.1.2⟩

def split_pointer_fibre {n : Nat} {F : Nat → Nat → Prop} {front back : List Mode}
    (hf : Front front) (hb : Back back) (s : SplitState n F front back .pointer) :
    PointerFibre n (labels s.val.pre) (labels s.val.post) := by
  have h := (split_ok hf hb s.property.1).mp s.property.2.2
  have hp := s.property.2.1
  rw [split_labels,h.2.1.2] at hp
  exact ⟨s.val.car.tag,by simpa [labels] using h.2.1.1,hp⟩

noncomputable def split_lucky_to_pointer {n : Nat} {F : Nat → Nat → Prop} {front back : List Mode}
    (hf : Front front) (hb : Back back) (s : SplitState n F front back .lucky) : SplitState n F front back .pointer := by
  let p := (all_local_fibres n (labels s.val.pre) (labels s.val.post)).to (split_lucky_fibre hf hb s)
  let t : SplitCar := ⟨s.val.pre,⟨parentLabel (labels s.val.post) p.val,p.val⟩,s.val.post⟩
  have h := (split_ok hf hb s.property.1).mp s.property.2.2
  refine ⟨t,s.property.1,?_,?_⟩
  · rw [split_labels]; exact p.property.2
  · apply (split_ok (s := t) hf hb s.property.1).mpr
    exact ⟨h.1,⟨by simpa [labels] using p.property.1,rfl⟩,h.2.2⟩

noncomputable def split_pointer_to_lucky {n : Nat} {F : Nat → Nat → Prop} {front back : List Mode}
    (hf : Front front) (hb : Back back) (s : SplitState n F front back .pointer) : SplitState n F front back .lucky := by
  let p := (all_local_fibres n (labels s.val.pre) (labels s.val.post)).inv (split_pointer_fibre hf hb s)
  let t : SplitCar := ⟨s.val.pre,⟨p.val,0⟩,s.val.post⟩
  have h := (split_ok hf hb s.property.1).mp s.property.2.2
  refine ⟨t,s.property.1,?_,?_⟩
  · rw [split_labels]; exact p.property.1
  · apply (split_ok (s := t) hf hb s.property.1).mpr
    exact ⟨h.1,⟨rfl,p.property.2⟩,h.2.2⟩

noncomputable def split_swap_iso {n : Nat} {F : Nat → Nat → Prop} {front back : List Mode}
    (hf : Front front) (hb : Back back) : Iso (SplitState n F front back .lucky) (SplitState n F front back .pointer) := by
  refine ⟨split_lucky_to_pointer hf hb,split_pointer_to_lucky hf hb,?_,?_⟩
  · intro s
    have h := (split_ok hf hb s.property.1).mp s.property.2.2
    have he : s.val.car.tag = 0 := h.2.1.1
    let iso := all_local_fibres n (labels s.val.pre) (labels s.val.post)
    have hp : split_pointer_fibre hf hb (split_lucky_to_pointer hf hb s) = iso.to (split_lucky_fibre hf hb s) := by
      apply Subtype.ext
      rfl
    have hi := congrArg Subtype.val (iso.left (split_lucky_fibre hf hb s))
    apply Subtype.ext
    -- Proof irrelevance makes the common fibre after the split definitional.
    change SplitCar.mk s.val.pre ⟨(iso.inv (split_pointer_fibre hf hb (split_lucky_to_pointer hf hb s))).val,0⟩ s.val.post = s.val
    rw [hp]
    change SplitCar.mk s.val.pre ⟨(iso.inv (iso.to (split_lucky_fibre hf hb s))).val,0⟩ s.val.post = s.val
    rw [iso.left]
    change SplitCar.mk s.val.pre ⟨s.val.car.label,0⟩ s.val.post = s.val
    rw [← he]
  · intro s
    have h := (split_ok hf hb s.property.1).mp s.property.2.2
    have he : s.val.car.label = parentLabel (labels s.val.post) s.val.car.tag := h.2.1.2
    let iso := all_local_fibres n (labels s.val.pre) (labels s.val.post)
    have hp : split_lucky_fibre hf hb (split_pointer_to_lucky hf hb s) = iso.inv (split_pointer_fibre hf hb s) := by
      apply Subtype.ext
      rfl
    apply Subtype.ext
    change SplitCar.mk s.val.pre ⟨parentLabel (labels s.val.post) (iso.to (split_lucky_fibre hf hb (split_pointer_to_lucky hf hb s))).val,(iso.to (split_lucky_fibre hf hb (split_pointer_to_lucky hf hb s))).val⟩ s.val.post = s.val
    rw [hp,iso.right]
    change SplitCar.mk s.val.pre ⟨parentLabel (labels s.val.post) s.val.car.tag,s.val.car.tag⟩ s.val.post = s.val
    rw [← he]

noncomputable def swap_iso {n : Nat} {F : Nat → Nat → Prop} {front back : List Mode}
    (hf : Front front) (hb : Back back) : Iso (State n F (front++Mode.lucky::back)) (State n F (front++Mode.pointer::back)) :=
  (splitIso n F front back .lucky).trans ((split_swap_iso hf hb).trans (splitIso n F front back .pointer).symm)

def modes (pointer : Bool) (mask : List Bool) : List Mode :=
  mask.map (fun b => if b then if pointer then Mode.pointer else Mode.lucky else Mode.free)

theorem front_modes (mask : List Bool) : Front (modes false mask) := by
  intro m hm
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hm
  cases b <;> decide

theorem back_modes (mask : List Bool) : Back (modes true mask) := by
  intro m hm
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hm
  cases b <;> decide

def Iso.refl (A : Type) : Iso A A := ⟨id,id,by intro; rfl,by intro; rfl⟩

/-- Full classical transformation for arbitrary masks and arbitrary free offsets. -/
noncomputable def classical_iso_aux (n : Nat) (F : Nat → Nat → Prop) (front : List Mode) (hf : Front front) (mask : List Bool) :
    Iso (State n F (front++modes false mask)) (State n F (front++modes true mask)) := by
  induction mask generalizing front with
  | nil => exact Iso.refl _
  | cons b bs ih =>
    cases b with
    | false =>
      have hfront : Front (front++[Mode.free]) := by
        intro m hm
        simp only [List.mem_append,List.mem_singleton] at hm
        rcases hm with hm | rfl
        · exact hf m hm
        · decide
      simpa [modes,List.append_assoc] using ih (front++[Mode.free]) hfront
    | true =>
      have hfront : Front (front++[Mode.lucky]) := by
        intro m hm
        simp only [List.mem_append,List.mem_singleton] at hm
        rcases hm with hm | rfl
        · exact hf m hm
        · decide
      have h : Iso (State n F (front++Mode.lucky::modes false bs)) (State n F (front++Mode.lucky::modes true bs)) := by
        simpa [List.append_assoc] using ih (front++[Mode.lucky]) hfront
      have s : Iso (State n F (front++Mode.lucky::modes true bs)) (State n F (front++Mode.pointer::modes true bs)) :=
        swap_iso hf (back_modes bs)
      exact h.trans s

noncomputable def classical_iso (n : Nat) (F : Nat → Nat → Prop) (mask : List Bool) :
    Iso (State n F (modes false mask)) (State n F (modes true mask)) :=
  classical_iso_aux n F [] (by simp [Front]) mask

#print axioms pf_iff_run_empty
#print axioms local_fibre_iso
#print axioms classical_iso
end Parking67
