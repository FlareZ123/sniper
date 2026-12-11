import Std

set_option warningAsError true
set_option linter.unusedVariables false
set_option maxHeartbeats 0
namespace IntervalGap115

-- All vertex indices are natural numbers in [0, order k).
def order (k : Nat) : Nat := 7*k+7
def base (i : Nat) : Nat := 7*i+5

def hi (k u : Nat) : Nat :=
  if u < 3 then 4 else if u = 3 then 6 else if u = 4 then 8
  else if order k - 5 ≤ u then order k - 1
  else
    let b := base ((u-5)/7)
    let t := (u-5)%7
    if t < 2 then b+4 else if t < 4 then b+5
    else if t = 4 then b+6 else if t = 5 then b+8 else b+10

def lo (k u : Nat) : Nat :=
  if u < 5 then 0 else if order k - 3 ≤ u then order k - 5
  else
    let b := base ((u-5)/7)
    let t := (u-5)%7
    if t < 2 then b-2 else if t < 4 then b-1
    else if t = 4 then b else if t = 5 then b+2 else b+4

-- The edges are the ordered interval edges; this is symmetric by definition.
def Adj (k u v : Nat) : Prop :=
  u < order k ∧ v < order k ∧ ((u < v ∧ v ≤ hi k u) ∨ (v < u ∧ u ≤ hi k v))

theorem adj_symm {k u v : Nat} : Adj k u v ↔ Adj k v u := by
  unfold Adj; constructor <;> intro h <;> exact ⟨h.2.1, h.1, h.2.2.symm⟩

theorem adj_irrefl (k u : Nat) : ¬ Adj k u u := by simp [Adj]

-- Local piecewise evaluation lemmas, including boundary caps.
theorem endpoints_left {k u : Nat} (hk : 0 < k) (hu : u < 5) :
  lo k u = 0 ∧ hi k u = (if u < 3 then 4 else if u = 3 then 6 else 8) := by
  constructor
  · simp [lo, hu]
  · have hh : u = 4 ∨ u = 3 ∨ u < 3 := by omega
    rcases hh with h|h|h <;> simp [hi,h]

private theorem core_eval {k i t : Nat} (h : i < k) (ht : t < 7)
    (hlo : base i+t < order k-3) :
    lo k (base i+t) = (if t < 2 then base i-2 else if t < 4 then base i-1 else if t=4 then base i else if t=5 then base i+2 else base i+4) ∧
    hi k (base i+t) = (if order k-5 ≤ base i+t then order k-1 else if t<2 then base i+4 else if t<4 then base i+5 else if t=4 then base i+6 else if t=5 then base i+8 else base i+10) := by
  have hd : (base i+t-5)/7=i := by unfold base; omega
  have hm : (base i+t-5)%7=t := by unfold base; omega
  have h5 : ¬base i+t < 5 := by unfold base; omega
  have h3 : ¬base i+t < 3 := by unfold base; omega
  have h3' : base i+t ≠ 3 := by unfold base; omega
  have h4 : base i+t ≠ 4 := by unfold base; omega
  simp [lo, hi, hd, hm, h5, h3, h3', h4, show ¬order k-3 ≤ base i+t by omega]

theorem endpoints_A {k i t : Nat} (hi' : i < k) (ht : t < 2) :
  lo k (base i+t) = base i-2 ∧ hi k (base i+t) = base i+4 := by
  have hh : base i+t < order k-5 := by unfold base order; omega
  simpa [ht, show ¬order k-5 ≤ base i+t by omega] using
    (core_eval hi' (show t<7 by omega) (show base i+t < order k-3 by omega))

theorem endpoints_B {k i t : Nat} (hi' : i < k) (ht : t < 2) :
  lo k (base i+2+t) = base i-1 ∧ hi k (base i+2+t) = base i+5 := by
  have hh : base i+(2+t) < order k-5 := by unfold base order; omega
  have hc := core_eval hi' (show 2+t<7 by omega) (show base i+(2+t) < order k-3 by omega)
  simpa [Nat.add_assoc, show ¬2+t<2 by omega, show 2+t<4 by omega, show ¬order k-5 ≤ base i+(2+t) by omega] using hc

theorem endpoints_p {k i : Nat} (hi' : i < k) :
  lo k (base i+4) = base i ∧
  hi k (base i+4) = (if i+1=k then base i+8 else base i+6) := by
  have hc := core_eval hi' (by decide : 4<7) (show base i+4 < order k-3 by unfold base order; omega)
  by_cases hh : i+1=k
  · have h1 : order k-5 ≤ base i+4 := by unfold base order; omega
    have h2 : order k-1=base i+8 := by unfold base order; omega
    simpa [hh,h1,h2] using hc
  · have h1 : ¬order k-5 ≤ base i+4 := by unfold base order; omega
    simpa [hh,h1] using hc

theorem endpoints_q {k i : Nat} (hi' : i < k) :
  lo k (base i+5) = base i+2 ∧ hi k (base i+5) = base i+8 := by
  have hc := core_eval hi' (by decide : 5<7) (show base i+5 < order k-3 by unfold base order; omega)
  by_cases hh : i+1=k
  · have h1 : order k-5 ≤ base i+5 := by unfold base order; omega
    have h2 : order k-1=base i+8 := by unfold base order; omega
    simpa [h1,h2] using hc
  · have h1 : ¬order k-5 ≤ base i+5 := by unfold base order; omega
    simpa [h1] using hc

theorem endpoints_t {k i : Nat} (hi' : i+1 < k) :
  lo k (base i+6) = base i+4 ∧ hi k (base i+6) = base i+10 := by
  have hc := core_eval (show i<k by omega) (by decide : 6<7) (show base i+6 < order k-3 by unfold base order; omega)
  have h1 : ¬order k-5 ≤ base i+6 := by unfold base order; omega
  simpa [h1] using hc

theorem endpoints_right {k u : Nat} (hk : 0 < k) (hu : order k - 3 ≤ u) (hv : u < order k) :
  lo k u = order k-5 ∧ hi k u = order k-1 := by
  have h5 : ¬u < 5 := by unfold order at hu; omega
  simp [lo,hi,h5,hu,show ¬u<3 by omega,show u≠3 by omega,show u≠4 by omega,show order k-5≤u by omega]

-- Every index belongs to the left cap, the periodic core, or the right cap.
theorem vertex_cases {k u : Nat} (hu : u < order k) :
  u < 5 ∨ order k-3 ≤ u ∨ ∃ i t, i<k ∧ t<7 ∧ u=base i+t ∧ (t=6 → i+1<k) := by
  by_cases h : u<5
  · exact Or.inl h
  by_cases h' : order k-3≤u
  · exact Or.inr (Or.inl h')
  right; right
  refine ⟨(u-5)/7,(u-5)%7,?_,?_,?_,?_⟩ <;> unfold base order at * <;> omega

-- All exact neighborhood intervals fit the graph; every degree is even and ≤8.
theorem interval_bounds {k u : Nat} (hk : 0<k) (hu : u<order k) :
  lo k u ≤ u ∧ u ≤ hi k u ∧ hi k u < order k ∧
  (hi k u - lo k u)%2=0 ∧ hi k u-lo k u≤8 ∧
  min (u+2) (order k-1) ≤ hi k u := by
  rcases vertex_cases hu with h|h|⟨i,t,hi',ht,rfl,h6⟩
  · obtain ⟨hl,hr⟩ := endpoints_left hk h
    rw [hl,hr]
    have h' : u<3 ∨ u=3 ∨ u=4 := by omega
    rcases h' with h'|h'|h' <;> simp [h',order,Nat.min_def] <;> (try split) <;> omega
  · obtain ⟨hl,hr⟩ := endpoints_right hk h hu
    rw [hl,hr]; unfold order at *; omega
  · have hs : t<2 ∨ (2≤t ∧ t<4) ∨ t=4 ∨ t=5 ∨ t=6 := by omega
    rcases hs with ht'|ht'|rfl|rfl|rfl
    · obtain ⟨hl,hr⟩ := endpoints_A hi' ht'
      rw [hl,hr]; unfold base order at *; omega
    · have hEq : base i+t=base i+2+(t-2) := by omega
      rw [hEq]
      obtain ⟨hl,hr⟩ := endpoints_B hi' (show t-2<2 by omega)
      rw [hl,hr]; unfold base order at *; omega
    · obtain ⟨hl,hr⟩ := endpoints_p hi'
      rw [hl,hr]; split <;> unfold base order at * <;> omega
    · obtain ⟨hl,hr⟩ := endpoints_q hi'
      rw [hl,hr]; unfold base order at *; omega
    · obtain ⟨hl,hr⟩ := endpoints_t (h6 rfl)
      rw [hl,hr]; unfold base order at *; omega

-- Right endpoints are nondecreasing. This is checked even across each block seam.
theorem hi_step {k u : Nat} (hk : 0<k) (hu : u+1<order k) : hi k u ≤ hi k (u+1) := by
  rcases vertex_cases (show u<order k by omega) with h|h|⟨i,t,hi',ht,rfl,h6⟩
  · have h' : u=0 ∨ u=1 ∨ u=2 ∨ u=3 ∨ u=4 := by omega
    rcases h' with rfl|rfl|rfl|rfl|rfl
    all_goals try (simp [hi]; done)
    have hA := (endpoints_A (k:=k) (i:=0) (t:=0) hk (by decide)).2
    simp [base] at hA
    change hi k 4 ≤ hi k 5
    rw [hA]; simp [hi]
  · rw [(endpoints_right hk h (by omega)).2, (endpoints_right hk (by omega) hu).2]; omega
  · have hs : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 ∨ t=6 := by omega
    rcases hs with rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · rw [(endpoints_A hi' (by decide : 0<2)).2]
      rw [show base i+0+1=base i+1 by omega, (endpoints_A hi' (by decide : 1<2)).2]; omega
    · rw [(endpoints_A hi' (by decide : 1<2)).2]
      rw [show base i+1+1=base i+2+0 by omega, (endpoints_B hi' (by decide : 0<2)).2]; omega
    · rw [show base i+2=base i+2+0 by omega, (endpoints_B hi' (by decide : 0<2)).2]
      rw [(endpoints_B hi' (by decide : 1<2)).2]; omega
    · rw [show base i+3=base i+2+1 by omega, (endpoints_B hi' (by decide : 1<2)).2]
      rw [show base i+2+1+1=base i+4 by omega, (endpoints_p hi').2]; split <;> omega
    · rw [(endpoints_p hi').2, show base i+4+1=base i+5 by omega, (endpoints_q hi').2]; split <;> omega
    · rw [(endpoints_q hi').2, show base i+5+1=base i+6 by omega]
      by_cases hlast : i+1=k
      · have he : order k-3≤base i+6 := by unfold base order; omega
        rw [(endpoints_right hk he (by unfold base order; omega)).2]; unfold base order; omega
      · rw [(endpoints_t (show i+1<k by omega)).2]; omega
    · rw [(endpoints_t (h6 rfl)).2]
      rw [show base i+6+1=base (i+1)+0 by unfold base; omega, (endpoints_A (h6 rfl) (by decide : 0<2)).2]
      unfold base; omega

theorem hi_mono {k u v : Nat} (hk : 0<k) (h : u≤v) (hv : v<order k) : hi k u ≤ hi k v := by
  induction v with
  | zero =>
    have hu : u=0 := by omega
    subst u
    exact Nat.le_refl _
  | succ v ih =>
    by_cases he : u=v+1
    · subst u; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega) (by omega)) (hi_step hk hv)

-- Previous three core indices have a uniform interface, including the left cap.
theorem left_interface {k i : Nat} (hi' : i<k) :
  hi k (base i-3)=base i-1 ∧ hi k (base i-2)=base i+1 ∧
  hi k (base i-1)=base i+3 := by
  cases i with
  | zero => simp [base,hi]
  | succ j =>
    have hj : j<k := by omega
    have heq : base (j+1)=base j+7 := by unfold base; omega
    rw [heq, show base j+7-3=base j+4 by omega, show base j+7-2=base j+5 by omega, show base j+7-1=base j+6 by omega]
    rw [(endpoints_p hj).2, (endpoints_q hj).2, (endpoints_t hi').2]
    simp [show j+1≠k by omega]

-- The proposed left endpoint is exactly the first interval reaching u.
theorem lo_boundary {k u : Nat} (hk : 0<k) (hu : u<order k) :
  u ≤ hi k (lo k u) ∧ (0<lo k u → hi k (lo k u-1)<u) := by
  rcases vertex_cases hu with h|h|⟨i,t,hi',ht,rfl,h6⟩
  · rw [(endpoints_left hk h).1]; simp [hi]; omega
  · have hi' : k-1<k := by omega
    have heq : order k-5=base (k-1)+4 := by unfold base order; omega
    rw [(endpoints_right hk h hu).1, heq, (endpoints_p hi').2]
    rw [show base (k-1)+4-1=base (k-1)+2+1 by omega, (endpoints_B hi' (by decide : 1<2)).2]
    simp [show k-1+1=k by omega]
    unfold base order at *; omega
  · obtain ⟨hl,hm,hr⟩ := left_interface hi'
    have hs : t<2 ∨ (2≤t ∧ t<4) ∨ t=4 ∨ t=5 ∨ t=6 := by omega
    rcases hs with ht'|ht'|rfl|rfl|rfl
    · rw [(endpoints_A hi' ht').1, hm, show base i-2-1=base i-3 by omega, hl]; omega
    · have hEq : base i+t=base i+2+(t-2) := by omega
      rw [hEq, (endpoints_B hi' (show t-2<2 by omega)).1, hr, show base i-1-1=base i-2 by omega, hm]; omega
    · rw [(endpoints_p hi').1, show base i=base i+0 by omega, (endpoints_A hi' (by decide : 0<2)).2]
      rw [show base i+0-1=base i-1 by omega,hr]; omega
    · rw [(endpoints_q hi').1, show base i+2=base i+2+0 by omega,(endpoints_B hi' (by decide : 0<2)).2]
      rw [show base i+2+0-1=base i+1 by omega,(endpoints_A hi' (by decide : 1<2)).2]; omega
    · rw [(endpoints_t (h6 rfl)).1,(endpoints_p hi').2,show base i+4-1=base i+2+1 by omega,(endpoints_B hi' (by decide : 1<2)).2]
      simp [show i+1≠k by omega]

theorem adj_iff_interval {k u v : Nat} (hk : 0<k) (hu : u<order k) (hv : v<order k) :
  Adj k u v ↔ lo k u ≤ v ∧ v ≤ hi k u ∧ v≠u := by
  have hb := interval_bounds hk hu
  have hh := lo_boundary hk hu
  have lower : (u ≤ hi k v) ↔ lo k u ≤ v := by
    constructor
    · intro h
      by_cases hn : lo k u ≤ v
      · exact hn
      · have hd : v ≤ lo k u-1 := by omega
        have hm := hi_mono hk hd (show lo k u-1<order k by omega)
        have hc := hh.2 (by omega)
        omega
    · intro h
      have hm := hi_mono hk h hv
      omega
  simp only [Adj,hu,hv,true_and,lower]
  omega

theorem umbrella {k u v w : Nat} (hk : 0<k) (h1 : u<v) (h2 : v<w) (h : Adj k u w) :
  Adj k u v ∧ Adj k v w := by
  have hv : v<order k := by have := h.2.1; omega
  have hm := hi_mono hk (show u≤v by omega) hv
  unfold Adj at *; omega

theorem path_square {k u v : Nat} (hk : 0<k) (hu : u<order k) (hv : v<order k)
    (h1 : u<v) (h2 : v≤u+2) : Adj k u v := by
  have h := (interval_bounds hk hu).2.2.2.2.2
  unfold Adj; omega

-- Semantic zero-force closure: all neighbors other than the target are blue.
def ForceClosed (k : Nat) (F : Nat → Prop) : Prop :=
  ∀ u v, F u → Adj k u v → (∀ w, Adj k u w → w≠v → F w) → F v

def Tail (k : Nat) (F : Nat → Prop) (a : Nat) : Prop :=
  ∀ v, a≤v → v<order k → F v

def Seed (k v : Nat) : Prop :=
  v=1 ∨ v=2 ∨ (∃ i, i<k ∧ (v=base i+1 ∨ v=base i+3)) ∨
    (order k-4≤v ∧ v<order k)

-- A tail can be extended by a seed or by forcing its immediate predecessor.
theorem tail_seed {k a : Nat} {F : Nat→Prop} (ht : Tail k F (a+1)) (ha : F a) : Tail k F a := by
  intro v hv hn
  by_cases he : v=a
  · rwa [he]
  · exact ht v (by omega) hn

theorem tail_force {k a u : Nat} {F : Nat→Prop} (hk : 0<k) (hc : ForceClosed k F)
    (ht : Tail k F (a+1)) (hu : a<u) (hn : u<order k) (hl : lo k u=a) : Tail k F a := by
  have hB := interval_bounds hk hn
  apply tail_seed ht
  apply hc u a (ht u (by omega) hn)
  · rw [adj_iff_interval hk hn (by omega), hl]; omega
  · intro w hw hne
    have hw' := (adj_iff_interval hk hn hw.2.1).mp hw
    apply ht w (by omega) hw.2.1

-- The three-step sweep of an individual block after its high end is blue.
theorem tail_block {k i : Nat} {F : Nat→Prop} (hi' : i<k) (hc : ForceClosed k F)
    (hs : ∀ v, Seed k v → F v) (ht : Tail k F (base i+4)) : Tail k F (base i) := by
  have hk : 0<k := by omega
  have h3 : F (base i+3) := hs _ (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inr rfl⟩)))
  have t3 : Tail k F (base i+3) := tail_seed ht h3
  have t2 : Tail k F (base i+2) := tail_force hk hc t3
    (u:=base i+5) (by omega) (by unfold base order; omega) (endpoints_q hi').1
  have h1 : F (base i+1) := hs _ (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inl rfl⟩)))
  have t1 : Tail k F (base i+1) := tail_seed t2 h1
  exact tail_force hk hc t1 (u:=base i+4) (by omega) (by unfold base order; omega) (endpoints_p hi').1

-- For any d blocks to the right of block i, color the entire suffix by induction.
theorem tail_core {k : Nat} {F : Nat→Prop} (hc : ForceClosed k F)
    (hs : ∀ v, Seed k v → F v) (d : Nat) : ∀ i, i+d+1=k → Tail k F (base i) := by
  induction d with
  | zero =>
    intro i he
    have hi' : i<k := by omega
    have hk : 0<k := by omega
    have ht : Tail k F (base i+5) := by
      intro v hv hn
      apply hs
      exact Or.inr (Or.inr (Or.inr ⟨by unfold order base at *; omega,hn⟩))
    have heq : lo k (base i+6)=base i+4 := by
      have he1 : order k-3≤base i+6 := by unfold base order; omega
      have he2 : base i+6<order k := by unfold base order; omega
      rw [(endpoints_right hk he1 he2).1]; unfold base order; omega
    have t4 : Tail k F (base i+4) := tail_force hk hc ht (u:=base i+6)
      (by omega) (by unfold base order; omega) heq
    exact tail_block hi' hc hs t4
  | succ d ih =>
    intro i he
    have hi' : i<k := by omega
    have hn' : i+1<k := by omega
    have hk : 0<k := by omega
    have ht := ih (i+1) (by omega)
    have heq : base (i+1)=base i+7 := by unfold base; omega
    rw [heq] at ht
    have eB := (endpoints_B hn' (by decide : 0<2)).1
    have eA := (endpoints_A hn' (by decide : 0<2)).1
    rw [heq] at eB eA
    have eB' : lo k (base i+9)=base i+6 := by
      have h : base i+7+2+0=base i+9 := by omega
      rw [h] at eB; omega
    have eA' : lo k (base i+7)=base i+5 := by
      have h : base i+7+0=base i+7 := by omega
      rw [h] at eA; omega
    have t6 : Tail k F (base i+6) := tail_force hk hc ht (u:=base i+9)
      (by omega) (by unfold base order; omega) eB'
    have t5 : Tail k F (base i+5) := tail_force hk hc t6 (u:=base i+7)
      (by omega) (by unfold base order; omega) eA'
    have t4 : Tail k F (base i+4) := tail_force hk hc t5 (u:=base i+6)
      (by omega) (by unfold base order; omega) (endpoints_t hn').1
    exact tail_block hi' hc hs t4

-- This is an all-order proof, not an enumeration of finite witnesses.
theorem seed_forces {k : Nat} {F : Nat→Prop} (hk : 0<k)
    (hc : ForceClosed k F) (hs : ∀ v, Seed k v → F v) : ∀ v, v<order k → F v := by
  have t5 := tail_core hc hs (k-1) 0 (by omega)
  change Tail k F 5 at t5
  have eB := (endpoints_B (i:=0) hk (by decide : 0<2)).1
  have eA := (endpoints_A (i:=0) hk (by decide : 0<2)).1
  change lo k 7=4 at eB
  change lo k 5=3 at eA
  have t4 : Tail k F 4 := tail_force hk hc t5 (u:=7) (by decide) (by unfold order; omega) eB
  have t3 : Tail k F 3 := tail_force hk hc t4 (u:=5) (by decide) (by unfold order; omega) eA
  have t2 : Tail k F 2 := tail_seed t3 (hs 2 (Or.inr (Or.inl rfl)))
  have t1 : Tail k F 1 := tail_seed t2 (hs 1 (Or.inl rfl))
  have t0 : Tail k F 0 := tail_force hk hc t1 (u:=1) (by decide) (by unfold order; omega) (by simp [lo])
  intro v hv
  exact t0 v (Nat.zero_le v) hv

-- Semantic forcing, independent of any algorithm or chosen trace representation.
def Forcing (k : Nat) (B : Nat→Prop) : Prop :=
  ∀ F, ForceClosed k F → (∀ v, B v → F v) → ∀ v, v<order k → F v

def TwoWhite (k : Nat) (B : Nat→Prop) : Prop :=
  ∀ u, u<order k → B u → ∃ x y, x≠y ∧ Adj k u x ∧ Adj k u y ∧ ¬B x ∧ ¬B y

theorem two_white_closed {k : Nat} {B : Nat→Prop} (h : TwoWhite k B) : ForceClosed k B := by
  intro u v hu huv hall
  obtain ⟨x,y,hxy,hux,huy,hx,hy⟩ := h u huv.1 hu
  by_cases he : x=v
  · have hh := hall y huy (by omega); exact False.elim (hy hh)
  · exact False.elim (hx (hall x hux he))

theorem stall_blocks_forcing {k : Nat} {B : Nat→Prop} (h : TwoWhite k B)
    (hw : ∃ v, v<order k ∧ ¬B v) : ¬Forcing k B := by
  intro hf
  obtain ⟨v,hv,hn⟩ := hw
  exact hn (hf B (two_white_closed h) (fun _ h' => h') v hv)

-- If two vertices have the same neighborhood outside the pair, one must be seeded.
theorem twin_must_hit {k a b : Nat} {B : Nat→Prop} (ha : a<order k) (hab : a≠b)
    (ht : ∀ u, u≠a → u≠b → (Adj k u a ↔ Adj k u b)) (hf : Forcing k B) : B a ∨ B b := by
  by_cases hA : B a
  · exact Or.inl hA
  by_cases hB : B b
  · exact Or.inr hB
  let F : Nat→Prop := fun v => v≠a ∧ v≠b
  have hs : ∀ v, B v → F v := by
    intro v hv
    constructor <;> intro he <;> subst v
    · exact hA hv
    · exact hB hv
  have hc : ForceClosed k F := by
    intro u v hu huv hall
    constructor
    · intro he; subst v
      exact (hall b ((ht u hu.1 hu.2).mp huv) (Ne.symm hab)).2 rfl
    · intro he; subst v
      exact (hall a ((ht u hu.1 hu.2).mpr huv) hab).1 rfl
  exact False.elim ((hf F hc hs a ha).1 rfl)

-- Equal closed neighborhoods imply the needed twin relation.
theorem interval_twins {k a b : Nat} (hk : 0<k) (ha : a<order k) (hb : b<order k)
    (hl : lo k a=lo k b) (hh : hi k a=hi k b) :
    ∀ u, u≠a → u≠b → (Adj k u a ↔ Adj k u b) := by
  intro u hua hub
  by_cases hu : u<order k
  · rw [adj_symm (u:=u) (v:=a),adj_symm (u:=u) (v:=b),adj_iff_interval hk ha hu,adj_iff_interval hk hb hu,hl,hh]
    simp [hua,hub]
  · simp [Adj,hu]

def Sparse (k : Nat) (B : Nat→Prop) : Prop :=
  (∃ x, x<3 ∧ ¬B x) ∧
  (∃ x, order k-3≤x ∧ x<order k ∧ ¬B x) ∧
  (∃ x, 3≤x ∧ x≤4 ∧ ¬B x) ∧
  (∃ x, order k-5≤x ∧ x≤order k-4 ∧ ¬B x) ∧
  (∀ i, i<k → (∃ x, base i≤x ∧ x≤base i+1 ∧ ¬B x) ∧
    (∃ y, base i+2≤y ∧ y≤base i+3 ∧ ¬B y))

private theorem whites_in_interval {k u x y : Nat} {B : Nat→Prop} (hk : 0<k)
    (hu : u<order k) (hbu : B u) (hxy : x≠y)
    (hlx : lo k u≤x) (hhx : x≤hi k u) (hly : lo k u≤y) (hhy : y≤hi k u)
    (hx : ¬B x) (hy : ¬B y) :
    ∃ a b, a≠b ∧ Adj k u a ∧ Adj k u b ∧ ¬B a ∧ ¬B b := by
  have hhi := (interval_bounds hk hu).2.2.1
  have hxu : x≠u := by intro e; subst x; exact hx hbu
  have hyu : y≠u := by intro e; subst y; exact hy hbu
  exact ⟨x,y,hxy,(adj_iff_interval hk hu (by omega)).2 ⟨hlx,hhx,hxu⟩,
    (adj_iff_interval hk hu (by omega)).2 ⟨hly,hhy,hyu⟩,hx,hy⟩

-- The exact equality case of the connected-seed count cannot initiate any force.
theorem sparse_stalled {k : Nat} {B : Nat→Prop} (hk : 0<k) (hs : Sparse k B) : TwoWhite k B := by
  obtain ⟨⟨l,hl,hwl⟩,⟨r,hr,hr',hwr⟩,⟨s,hs,hs',hws⟩,⟨t,ht,ht',hwt⟩,hcore⟩ := hs
  intro u hu hb
  rcases vertex_cases hu with h|h|⟨i,j,hi',hj,rfl,h6⟩
  · obtain ⟨hlo,hhi⟩ := endpoints_left hk h
    by_cases h' : u<3
    · apply whites_in_interval hk hu hb (x:=l) (y:=s) (by omega) <;> (try assumption)
      all_goals try rw [hlo]
      all_goals try rw [hhi]
      all_goals simp [h'] <;> omega
    · obtain ⟨⟨x,hx,hx',hbx⟩,_⟩ := hcore 0 hk
      have hh : u=3 ∨ u=4 := by omega
      have hhi' : 6≤hi k u := by rcases hh with rfl|rfl <;> simp [hi]
      apply whites_in_interval hk hu hb (x:=l) (y:=x) (by unfold base at *; omega) <;> (try assumption)
      all_goals try rw [hlo]
      all_goals unfold base at * <;> omega
  · obtain ⟨hlo,hhi⟩ := endpoints_right hk h hu
    apply whites_in_interval hk hu hb (x:=r) (y:=t) (by unfold order at *; omega) <;> (try assumption) <;> (try rw [hlo]) <;> (try rw [hhi]) <;> omega
  · obtain ⟨⟨x,hx,hx',hbx⟩,⟨y,hy,hy',hby⟩⟩ := hcore i hi'
    have hcat : j<2 ∨ (2≤j ∧ j<4) ∨ j=4 ∨ j=5 ∨ j=6 := by omega
    rcases hcat with hcat|hcat|rfl|rfl|rfl
    · obtain ⟨hlo,hhi⟩ := endpoints_A hi' hcat
      apply whites_in_interval hk hu hb (x:=x) (y:=y) (by omega) <;> (try assumption) <;> (try rw [hlo]) <;> (try rw [hhi]) <;> omega
    · have heq : base i+j=base i+2+(j-2) := by omega
      have ⟨hlo,hhi⟩ := endpoints_B hi' (show j-2<2 by omega)
      rw [←heq] at hlo hhi
      apply whites_in_interval hk hu hb (x:=x) (y:=y) (by omega) <;> (try assumption) <;> (try rw [hlo]) <;> (try rw [hhi]) <;> omega
    · obtain ⟨hlo,hhi⟩ := endpoints_p hi'
      apply whites_in_interval hk hu hb (x:=x) (y:=y) (by omega) <;> (try assumption) <;> (try rw [hlo]) <;> (try rw [hhi]) <;> (try split) <;> omega
    · obtain ⟨hlo,hhi⟩ := endpoints_q hi'
      by_cases hlast : i+1=k
      · apply whites_in_interval hk hu hb (x:=y) (y:=r) (by unfold base order at *; omega) <;> (try assumption) <;> (try rw [hlo]) <;> (try rw [hhi]) <;> unfold base order at * <;> omega
      · obtain ⟨⟨z,hz,hz',hbz⟩,_⟩ := hcore (i+1) (by omega)
        apply whites_in_interval hk hu hb (x:=y) (y:=z) (by unfold base at *; omega) <;> (try assumption) <;> (try rw [hlo]) <;> (try rw [hhi]) <;> unfold base at * <;> omega
    · obtain ⟨hlo,hhi⟩ := endpoints_t (h6 rfl)
      obtain ⟨⟨z,hz,hz',hbz⟩,⟨w,hw,hw',hbw⟩⟩ := hcore (i+1) (h6 rfl)
      apply whites_in_interval hk hu hb (x:=z) (y:=w) (by omega) <;> (try assumption) <;> (try rw [hlo]) <;> (try rw [hhi]) <;> unfold base at * <;> omega

theorem sparse_not_forcing {k : Nat} {B : Nat→Prop} (hk : 0<k) (hs : Sparse k B) : ¬Forcing k B := by
  apply stall_blocks_forcing (sparse_stalled hk hs)
  obtain ⟨x,hx,hbx⟩ := hs.1
  exact ⟨x,by unfold order; omega,hbx⟩

-- Counting legal forces using a clique-edge cover: every clique is saturated
-- immediately by its first force and can never support another.
def Add (B : Nat→Prop) (v : Nat) : Nat→Prop := fun w => B w ∨ w=v
def Legal (k : Nat) (B : Nat→Prop) (e : Nat×Nat) : Prop :=
  B e.1 ∧ ¬B e.2 ∧ Adj k e.1 e.2 ∧
  ∀ w, Adj k e.1 w → w≠e.2 → B w
inductive Trace (k : Nat) : (Nat→Prop) → List (Nat×Nat) → (Nat→Prop) → Prop where
  | nil (B) : Trace k B [] B
  | cons {B C e es} : Legal k B e → Trace k (Add B e.2) es C → Trace k B (e::es) C

theorem trace_edge {k B C es} (tr : Trace k B es C) : ∀ e∈es, Adj k e.1 e.2 := by
  induction tr with
  | nil => simp
  | @cons B C e es hl tr ih =>
    intro f hf
    rcases List.mem_cons.mp hf with rfl|hf
    · exact hl.2.2.1
    · exact ih f hf

theorem trace_target_not_initial {k B C es} (tr : Trace k B es C) : ∀ e∈es, ¬B e.2 := by
  induction tr with
  | nil => simp
  | @cons B C e es hl tr ih =>
    intro f hf
    rcases List.mem_cons.mp hf with rfl|hf
    · exact hl.2.1
    · intro h; exact ih f hf (Or.inl h)

theorem trace_final {k B C es} (tr : Trace k B es C) : ∀ v, C v → B v ∨ v∈es.map Prod.snd := by
  induction tr with
  | nil => simp
  | @cons B C e es hl tr ih =>
    intro v hv
    rcases ih v hv with (hv|hv)|hv
    · exact Or.inl hv
    · exact Or.inr (by simp [hv])
    · exact Or.inr (by simp [hv])

def EdgeKey (k : Nat) (e : Nat×Nat) : Nat := hi k (min e.1 e.2)

theorem edge_in_key {k : Nat} {e : Nat×Nat} (h : Adj k e.1 e.2) :
  min e.1 e.2 ≤ e.1 ∧ min e.1 e.2 ≤ e.2 ∧ e.1≤EdgeKey k e ∧ e.2≤EdgeKey k e ∧ min e.1 e.2 < order k := by
  unfold EdgeKey Adj at *
  rcases h with ⟨h1,h2,h3|h3⟩
  · rw [Nat.min_eq_left (by omega : e.1≤e.2)]; omega
  · rw [Nat.min_eq_right (by omega : e.2≤e.1)]; omega

-- All endpoints of edges with the same right-endpoint key lie in one clique.
theorem same_key_saturated {k B} {e f : Nat×Nat} (hk : 0<k) (he : Legal k B e)
    (hf : Adj k f.1 f.2) (hkey : EdgeKey k e=EdgeKey k f) : Add B e.2 f.2 := by
  by_cases hv : f.2=e.2
  · exact Or.inr hv
  by_cases hu : f.2=e.1
  · exact Or.inl (hu ▸ he.1)
  have he' := edge_in_key he.2.2.1
  have hf' := edge_in_key hf
  let m := min (min e.1 e.2) (min f.1 f.2)
  have hm : hi k m=EdgeKey k e := by
    by_cases h : min e.1 e.2≤min f.1 f.2
    · simp [m,Nat.min_eq_left h,EdgeKey]
    · simp [m,Nat.min_eq_right (by omega : min f.1 f.2≤min e.1 e.2)]
      exact hkey.symm
  have hmu : m≤e.1 := by unfold m; omega
  have hmv : m≤f.2 := by unfold m; omega
  have hu' := he.2.2.1.1
  have hv' := hf.2.1
  have h1 := hi_mono hk hmu hu'
  have h2 := hi_mono hk hmv hv'
  have hadj : Adj k e.1 f.2 := by unfold Adj; omega
  exact Or.inl (he.2.2.2 f.2 hadj hv)

theorem trace_keys_nodup {k B C es} (hk : 0<k) (tr : Trace k B es C) : (es.map (EdgeKey k)).Nodup := by
  induction tr with
  | nil => simp
  | @cons B C e es hl tr ih =>
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih⟩
    intro hmem
    obtain ⟨f,hf,hkey⟩ := List.mem_map.mp hmem
    exact trace_target_not_initial tr f hf (same_key_saturated hk hl (trace_edge tr f hf) hkey.symm)

def blockEnds (i : Nat) : List Nat := [base i+4,base i+5,base i+6,base i+8,base i+10]
def ends (k : Nat) : List Nat := [4,6,8] ++ (List.range (k-1)).flatMap blockEnds ++
  [base (k-1)+4,base (k-1)+5,base (k-1)+8]

private theorem blockEnds_length (l : List Nat) : (l.flatMap blockEnds).length=5*l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [blockEnds,ih]; omega

theorem ends_length {k : Nat} (hk : 0<k) : (ends k).length=5*k+1 := by
  unfold ends
  simp only [List.length_append,blockEnds_length,List.length_range,List.length_cons,List.length_nil]
  omega

theorem hi_mem_ends {k u : Nat} (hk : 0<k) (hu : u<order k) : hi k u∈ends k := by
  have inblock (i r : Nat) (h : i+1<k) (hm : r∈blockEnds i) : r∈ends k := by
    unfold ends
    apply List.mem_append.mpr; left
    apply List.mem_append.mpr; right
    exact List.mem_flatMap.mpr ⟨i,List.mem_range.mpr (by omega),hm⟩
  have inlast (i r : Nat) (h : i+1=k) (hm : r=base i+4 ∨ r=base i+5 ∨ r=base i+8) : r∈ends k := by
    have he : i=k-1 := by omega
    subst i
    unfold ends; apply List.mem_append.mpr; right
    simpa using hm
  rcases vertex_cases hu with h|h|⟨i,t,hi',ht,rfl,h6⟩
  · have hh := (endpoints_left hk h).2
    rw [hh]; unfold ends; simp only [List.mem_append,List.mem_cons,List.not_mem_nil,or_false]
    repeat' (first | (solve | omega | simp) | split)
  · rw [(endpoints_right hk h hu).2]
    apply inlast (k-1) _ (by omega)
    right; right; unfold order base; omega
  · have hcat : t<2 ∨ (2≤t ∧ t<4) ∨ t=4 ∨ t=5 ∨ t=6 := by omega
    rcases hcat with hcat|hcat|rfl|rfl|rfl
    · rw [(endpoints_A hi' hcat).2]
      by_cases h : i+1=k
      · exact inlast i _ h (Or.inl rfl)
      · exact inblock i _ (by omega) (by simp [blockEnds])
    · rw [show base i+t=base i+2+(t-2) by omega,(endpoints_B hi' (show t-2<2 by omega)).2]
      by_cases h : i+1=k
      · exact inlast i _ h (Or.inr (Or.inl rfl))
      · exact inblock i _ (by omega) (by simp [blockEnds])
    · rw [(endpoints_p hi').2]
      by_cases h : i+1=k
      · simp [h]; exact inlast i _ h (Or.inr (Or.inr rfl))
      · simp [h]; exact inblock i _ (by omega) (by simp [blockEnds])
    · rw [(endpoints_q hi').2]
      by_cases h : i+1=k
      · exact inlast i _ h (Or.inr (Or.inr rfl))
      · exact inblock i _ (by omega) (by simp [blockEnds])
    · rw [(endpoints_t (h6 rfl)).2]
      exact inblock i _ (h6 rfl) (by simp [blockEnds])

-- Literal all-order lower bound on cardinality of ANY initial list admitting
-- a successful ordinary zero-forcing trace. No assumption of distinct seeds needed.
theorem ordinary_lower {k : Nat} {S : List Nat} {C : Nat→Prop} {es : List (Nat×Nat)}
    (hk : 0<k) (tr : Trace k (fun v => v∈S) es C) (hfull : ∀ v, v<order k → C v) : 2*k+6≤S.length := by
  have hklen : es.length≤5*k+1 := by
    have hsub : es.map (EdgeKey k) ⊆ ends k := by
      intro r hr
      obtain ⟨e,he,rfl⟩ := List.mem_map.mp hr
      exact hi_mem_ends hk (edge_in_key (trace_edge tr e he)).2.2.2.2
    have h := (trace_keys_nodup hk tr).length_le_of_subset hsub
    rw [List.length_map,ends_length hk] at h
    exact h
  have hsub : List.range (order k) ⊆ S ++ es.map Prod.snd := by
    intro v hv
    exact List.mem_append.mpr (trace_final tr v (hfull v (List.mem_range.mp hv)))
  have hlen := (List.nodup_range (n:=order k)).length_le_of_subset hsub
  rw [List.length_range,List.length_append,List.length_map] at hlen
  unfold order at hlen; omega

-- Semantic cut condition, equivalent to induced-subgraph connectivity for
-- nonempty finite seed sets.
def Connected (k : Nat) (B : Nat→Prop) : Prop :=
  ∀ P : Nat→Prop, (∃ x, B x ∧ P x) → (∃ y, B y ∧ ¬P y) →
    ∃ u v, B u ∧ B v ∧ P u ∧ ¬P v ∧ Adj k u v

theorem trace_forcing {k B C es} (tr : Trace k B es C) (hfull : ∀ v, v<order k → C v) : Forcing k B := by
  induction tr with
  | nil => intro F hc hs v hv; exact hs v (hfull v hv)
  | @cons B C e es hl tr ih =>
    intro F hc hs v hv
    apply ih hfull F hc _ v hv
    intro w hw
    rcases hw with hw|rfl
    · exact hs w hw
    · exact hc e.1 e.2 (hs _ hl.1) hl.2.2.1 (fun w h h' => hs w (hl.2.2.2 w h h'))

-- If the left side cannot see beyond an interval, every connected seed set
-- meeting both sides must meet that interval.
theorem hit_separator {k a b : Nat} {B : Nat→Prop} (hk : 0<k) (ha : 0<a) (hab : a≤b)
    (hb : b<order k) (hhi : hi k (a-1)≤b) (hconn : Connected k B)
    (hL : ∃ x, B x ∧ x<a) (hR : ∃ y, B y ∧ b<y) : ∃ w, B w ∧ a≤w ∧ w≤b := by
  classical
  by_cases h : ∃ w, B w ∧ a≤w ∧ w≤b
  · exact h
  · obtain ⟨y,hy,hy'⟩ := hR
    obtain ⟨u,v,hu,hv,hu',hv',hadj⟩ := hconn (fun x => x<a) hL ⟨y,hy,by omega⟩
    have hv'' : b<v := by
      by_cases hh : v≤b
      · exact False.elim (h ⟨v,hv,by omega,hh⟩)
      · omega
    have hm := hi_mono hk (show u≤a-1 by omega) (show a-1<order k by omega)
    unfold Adj at hadj
    exfalso; omega

-- Count list members in a closed interval. Multiplicity is harmless in lower
-- bounds, so these theorems apply even to initial lists with repeated entries.
def cnt (S : List Nat) (a b : Nat) : Nat := (S.filter (fun v => decide (a≤v ∧ v≤b))).length

theorem cnt_split (S : List Nat) (a b c : Nat) (hab : a≤b+1) (hbc : b≤c) :
  cnt S a c=cnt S a b+cnt S (b+1) c := by
  induction S with
  | nil => simp [cnt]
  | cons v S ih =>
    simp only [cnt,List.filter_cons] at *
    by_cases hvb : v≤b
    · have hvc : v≤c := by omega
      have hR : ¬b+1≤v := by omega
      by_cases ha : a≤v <;> simp [ha,hvb,hvc,hR] at * <;> omega
    · have hR : b+1≤v := by omega
      have ha : a≤v := by omega
      by_cases hvc : v≤c <;> simp [ha,hvb,hvc,hR] at * <;> omega

theorem cnt_bound (S : List Nat) (a b : Nat) : cnt S a b≤S.length := List.length_filter_le _ _

theorem cnt_witnesses {S W : List Nat} {a b : Nat} (hn : W.Nodup)
    (h : ∀ x∈W, x∈S ∧ a≤x ∧ x≤b) : W.length≤cnt S a b := by
  apply hn.length_le_of_subset
  intro x hx
  obtain ⟨hs,ha,hb⟩ := h x hx
  simp [hs,ha,hb]

theorem cnt_one {S : List Nat} {a b x : Nat} (hx : x∈S) (ha : a≤x) (hb : x≤b) : 1≤cnt S a b := by
  exact cnt_witnesses (W:=[x]) (by simp) (by intro y hy; simp at hy; subst y; exact ⟨hx,ha,hb⟩)

theorem cnt_two {S : List Nat} {a b x y : Nat} (hx : x∈S) (hy : y∈S) (hxy : x≠y)
    (hax : a≤x) (hbx : x≤b) (hay : a≤y) (hby : y≤b) : 2≤cnt S a b := by
  exact cnt_witnesses (W:=[x,y]) (by simp [hxy]) (by intro z hz; simp at hz; rcases hz with rfl|rfl; exact ⟨hx,hax,hbx⟩; exact ⟨hy,hay,hby⟩)

theorem cnt_three {S : List Nat} {a : Nat} (h0 : a∈S) (h1 : a+1∈S) (h2 : a+2∈S) : 3≤cnt S a (a+2) := by
  apply cnt_witnesses (W:=[a,a+1,a+2])
  · simp
  · intro z hz; simp at hz; rcases hz with rfl|rfl|rfl <;> (first | exact ⟨h0,by omega,by omega⟩ | exact ⟨h1,by omega,by omega⟩ | exact ⟨h2,by omega,by omega⟩)

theorem pair_count {k : Nat} {S : List Nat} {a : Nat} (hk : 0<k) (ha : a+1<order k)
    (hl : lo k a=lo k (a+1)) (hh : hi k a=hi k (a+1)) (hf : Forcing k (fun v => v∈S)) : 1≤cnt S a (a+1) := by
  rcases twin_must_hit (a:=a) (b:=a+1) (by omega) (by omega)
    (interval_twins hk (by omega) ha hl hh) hf with h|h
  · exact cnt_one h (by omega) (by omega)
  · exact cnt_one h (by omega) (by omega)

theorem triple_count {k : Nat} {S : List Nat} {a : Nat} (hk : 0<k) (ha : a+2<order k)
    (hl : ∀ x, a≤x → x≤a+2 → lo k x=lo k a)
    (hh : ∀ x, a≤x → x≤a+2 → hi k x=hi k a)
    (hf : Forcing k (fun v => v∈S)) : 2≤cnt S a (a+2) := by
  have hit (x y : Nat) (hx : a≤x) (hy : y≤a+2) (hxy : x<y) : x∈S ∨ y∈S := by
    apply twin_must_hit (by omega) (by omega) _ hf
    exact interval_twins hk (by omega) (by omega) (by rw [hl x hx (by omega),hl y (by omega) hy]) (by rw [hh x hx (by omega),hh y (by omega) hy])
  by_cases h0 : a∈S
  · rcases hit (a+1) (a+2) (by omega) (by omega) (by omega) with h1|h2
    · exact cnt_two h0 h1 (by omega) (by omega) (by omega) (by omega) (by omega)
    · exact cnt_two h0 h2 (by omega) (by omega) (by omega) (by omega) (by omega)
  · have h1 := (hit a (a+1) (by omega) (by omega) (by omega)).resolve_left h0
    have h2 := (hit a (a+2) (by omega) (by omega) (by omega)).resolve_left h0
    exact cnt_two h1 h2 (by omega) (by omega) (by omega) (by omega) (by omega)

theorem cnt_positive_witness {S : List Nat} {a b : Nat} (h : 0<cnt S a b) : ∃ x, x∈S ∧ a≤x ∧ x≤b := by
  induction S with
  | nil => simp [cnt] at h
  | cons v S ih =>
    simp only [cnt,List.filter_cons] at h
    split at h
    · rename_i hv
      have he : a≤v ∧ v≤b := by simpa using hv
      exact ⟨v,by simp,he⟩
    · obtain ⟨x,hx,ha,hb⟩ := ih h
      exact ⟨x,by simp [hx],ha,hb⟩

theorem cnt_missing_pair {S : List Nat} {a : Nat} (h : cnt S a (a+1)≤1) : ∃ x, a≤x ∧ x≤a+1 ∧ x∉S := by
  by_cases h0 : a∈S
  · by_cases h1 : a+1∈S
    · have h2 := cnt_two h0 h1 (a:=a) (b:=a+1) (by omega) (by omega) (by omega) (by omega) (by omega)
      omega
    · exact ⟨a+1,by omega,by omega,h1⟩
  · exact ⟨a,by omega,by omega,h0⟩

theorem cnt_missing_triple {S : List Nat} {a : Nat} (h : cnt S a (a+2)≤2) : ∃ x, a≤x ∧ x≤a+2 ∧ x∉S := by
  by_cases h0 : a∈S
  · by_cases h1 : a+1∈S
    · by_cases h2 : a+2∈S
      · have hh := cnt_three h0 h1 h2; omega
      · exact ⟨a+2,by omega,by omega,h2⟩
    · exact ⟨a+1,by omega,by omega,h1⟩
  · exact ⟨a,by omega,by omega,h0⟩

def blockEnd (k i : Nat) : Nat := if i+1=k then base i+5 else base i+6

theorem block_end_bounds {k i : Nat} (h : i<k) : base i+5≤blockEnd k i ∧ blockEnd k i≤order k-4 := by
  unfold blockEnd base order; split <;> omega

theorem block_count_split {k i : Nat} (S : List Nat) (h : i<k) :
  cnt S (base i) (blockEnd k i) = cnt S (base i) (base i+1) +
    cnt S (base i+2) (base i+3) + cnt S (base i+4) (blockEnd k i) := by
  have hb := block_end_bounds h
  rw [cnt_split S (base i) (base i+1) (blockEnd k i) (by omega) (by omega)]
  rw [cnt_split S (base i+2) (base i+3) (blockEnd k i) (by omega) (by omega)]
  rw [show base i+3+1=base i+4 by omega]
  omega

theorem core_lower {k : Nat} {S : List Nat} (hc : ∀ i, i<k → 3≤cnt S (base i) (blockEnd k i))
    (d : Nat) : ∀ i, i+d+1=k → 3*(d+1)≤cnt S (base i) (order k-4) := by
  induction d with
  | zero =>
    intro i he
    have hb : blockEnd k i=order k-4 := by unfold blockEnd; simp [show i+1=k by omega]; unfold base order; omega
    have h := hc i (by omega)
    rwa [hb] at h
  | succ d ih =>
    intro i he
    have hn : i+1<k := by omega
    have hb : blockEnd k i=base i+6 := by simp [blockEnd,show i+1≠k by omega]
    have hb' := hc i (by omega)
    rw [hb] at hb'
    have ht := ih (i+1) (by omega)
    have heq : base (i+1)=base i+6+1 := by unfold base; omega
    rw [heq] at ht
    rw [cnt_split S (base i) (base i+6) (order k-4) (by omega) (by unfold base order; omega)]
    omega

theorem core_tail_upper {k : Nat} {S : List Nat} (hc : ∀ i, i<k → 3≤cnt S (base i) (blockEnd k i))
    (ht : cnt S 5 (order k-4)≤3*k) : ∀ i, i<k → cnt S (base i) (order k-4)≤3*(k-i) := by
  intro i
  induction i with
  | zero => intro _; simpa [base] using ht
  | succ i ih =>
    intro hi'
    have hn : i<k := by omega
    have hprev := ih hn
    have hb : blockEnd k i=base i+6 := by simp [blockEnd,show i+1≠k by omega]
    have hblock := hc i hn
    rw [hb] at hblock
    rw [cnt_split S (base i) (base i+6) (order k-4) (by omega) (by unfold base order; omega)] at hprev
    have heq : base (i+1)=base i+6+1 := by unfold base; omega
    rw [heq]; omega

theorem block_upper {k : Nat} {S : List Nat} (hc : ∀ i, i<k → 3≤cnt S (base i) (blockEnd k i))
    (ht : cnt S 5 (order k-4)≤3*k) {i : Nat} (hi' : i<k) : cnt S (base i) (blockEnd k i)≤3 := by
  have hu := core_tail_upper hc ht i hi'
  by_cases hlast : i+1=k
  · have hb : blockEnd k i=order k-4 := by simp [blockEnd,hlast]; unfold base order; omega
    rw [hb]; omega
  · have hb : blockEnd k i=base i+6 := by simp [blockEnd,hlast]
    have hs := core_lower hc (k-i-2) (i+1) (by omega)
    have heq : base (i+1)=base i+6+1 := by unfold base; omega
    rw [heq] at hs
    rw [cnt_split S (base i) (base i+6) (order k-4) (by omega) (by unfold base order; omega)] at hu
    rw [hb]; omega

-- All compulsory group counts; this uses the graph, not an assumed numerical bound.
theorem compulsory_counts {k : Nat} {S : List Nat} (hk : 0<k)
    (hf : Forcing k (fun v => v∈S)) (hc : Connected k (fun v => v∈S)) :
    2≤cnt S 0 2 ∧ 1≤cnt S 3 4 ∧ 2≤cnt S (order k-3) (order k-1) ∧
    ∀ i, i<k → 1≤cnt S (base i) (base i+1) ∧ 1≤cnt S (base i+2) (base i+3) ∧
      1≤cnt S (base i+4) (blockEnd k i) := by
  have hL : 2≤cnt S 0 2 := by
    apply triple_count hk (by unfold order; omega) _ _ hf
    · intro x _ hx; simp [lo,show x<5 by omega]
    · intro x _ hx; simp [hi,show x<3 by omega]
  have he : order k-3+2=order k-1 := by unfold order; omega
  have hR : 2≤cnt S (order k-3) (order k-1) := by
    rw [←he]
    apply triple_count hk (by unfold order; omega) _ _ hf
    · intro x hx hx'
      rw [(endpoints_right hk hx (by omega)).1, (endpoints_right hk (Nat.le_refl _) (by unfold order; omega)).1]
    · intro x hx hx'
      rw [(endpoints_right hk hx (by omega)).2, (endpoints_right hk (Nat.le_refl _) (by unfold order; omega)).2]
  obtain ⟨l,hl,hl',hl''⟩ := cnt_positive_witness (show 0<cnt S 0 2 by omega)
  obtain ⟨r,hr,hr',hr''⟩ := cnt_positive_witness (show 0<cnt S (order k-3) (order k-1) by omega)
  have hLP : 1≤cnt S 3 4 := by
    obtain ⟨w,hw,hwa,hwb⟩ := hit_separator (a:=3) (b:=4) hk (by decide) (by decide)
      (by unfold order; omega) (by simp [hi]) hc ⟨l,hl,by omega⟩ ⟨r,hr,by unfold order at *; omega⟩
    exact cnt_one hw hwa hwb
  refine ⟨hL,hLP,hR,?_⟩
  intro i hi'
  have hA0 := endpoints_A hi' (by decide : 0<2)
  have hA1 := endpoints_A hi' (by decide : 1<2)
  have hB0 := endpoints_B hi' (by decide : 0<2)
  have hB1 := endpoints_B hi' (by decide : 1<2)
  have hA : 1≤cnt S (base i) (base i+1) :=
    pair_count hk (by unfold base order; omega) (hA0.1.trans hA1.1.symm) (hA0.2.trans hA1.2.symm) hf
  have hB : 1≤cnt S (base i+2) (base i+3) :=
    pair_count hk (by unfold base order; omega) (hB0.1.trans hB1.1.symm) (hB0.2.trans hB1.2.symm) hf
  have hb := block_end_bounds hi'
  have hh : hi k (base i+4-1)≤blockEnd k i := by
    rw [show base i+4-1=base i+2+1 by omega,hB1.2]; omega
  obtain ⟨w,hw,hwa,hwb⟩ := hit_separator (a:=base i+4) (b:=blockEnd k i) hk
    (by omega) (by omega) (by omega) hh hc ⟨l,hl,by unfold base; omega⟩ ⟨r,hr,by omega⟩
  exact ⟨hA,hB,cnt_one hw hwa hwb⟩

-- Literal all-order lower bound on every finite connected forcing seed list.
theorem connected_lower {k : Nat} {S : List Nat} (hk : 0<k) (hf : Forcing k (fun v => v∈S))
    (hconn : Connected k (fun v => v∈S)) : 3*k+6≤S.length := by
  obtain ⟨hL,hLP,hR,hblocks⟩ := compulsory_counts hk hf hconn
  have hc : ∀ i, i<k → 3≤cnt S (base i) (blockEnd k i) := by
    intro i hi'
    have h := hblocks i hi'
    rw [block_count_split S hi']; omega
  have hcore := core_lower hc (k-1) 0 (by omega)
  change 3*(k-1+1)≤cnt S 5 (order k-4) at hcore
  have htotal := cnt_bound S 0 (order k-1)
  rw [cnt_split S 0 2 (order k-1) (by omega) (by unfold order; omega),
    cnt_split S 3 4 (order k-1) (by omega) (by unfold order; omega),
    cnt_split S 5 (order k-4) (order k-1) (by unfold order; omega) (by omega),
    show order k-4+1=order k-3 by unfold order; omega] at htotal
  by_cases hbig : 3*k+6≤S.length
  · exact hbig
  have hL' : cnt S 0 2≤2 := by omega
  have hLP' : cnt S 3 4≤1 := by omega
  have hR' : cnt S (order k-3) (order k-1)≤2 := by omega
  have hcore' : cnt S 5 (order k-4)≤3*k := by omega
  have exactBlock (i : Nat) (hi' : i<k) : cnt S (base i) (base i+1)≤1 ∧
      cnt S (base i+2) (base i+3)≤1 ∧ cnt S (base i+4) (blockEnd k i)≤1 := by
    have hh := block_upper hc hcore' hi'
    rw [block_count_split S hi'] at hh
    have hl := hblocks i hi'
    omega
  have hSparse : Sparse k (fun v=>v∈S) := by
    obtain ⟨l,_,hl,hml⟩ := cnt_missing_triple hL'
    obtain ⟨s,hs,hs',hms⟩ := cnt_missing_pair hLP'
    have he : order k-3+2=order k-1 := by unfold order; omega
    rw [←he] at hR'
    obtain ⟨r,hr,hr',hmr⟩ := cnt_missing_triple hR'
    have hp := (exactBlock (k-1) (by omega)).2.2
    have e1 : base (k-1)+4=order k-5 := by unfold base order; omega
    have e2 : blockEnd k (k-1)=order k-5+1 := by simp [blockEnd,show k-1+1=k by omega]; unfold base order; omega
    rw [e1,e2] at hp
    obtain ⟨t,ht,ht',hmt⟩ := cnt_missing_pair hp
    refine ⟨⟨l,by omega,hml⟩,⟨r,hr,by omega,hmr⟩,⟨s,hs,hs',hms⟩,⟨t,ht,by omega,hmt⟩,?_⟩
    intro i hi'
    have hh := exactBlock i hi'
    exact ⟨cnt_missing_pair hh.1,cnt_missing_pair hh.2.1⟩
  exact False.elim ((sparse_not_forcing hk hSparse) hf)

theorem connected_trace_lower {k : Nat} {S : List Nat} {C : Nat→Prop} {es : List (Nat×Nat)}
    (hk : 0<k) (tr : Trace k (fun v=>v∈S) es C) (hfull : ∀ v, v<order k → C v)
    (hconn : Connected k (fun v=>v∈S)) : 3*k+6≤S.length :=
  connected_lower hk (trace_forcing tr hfull) hconn

-- Bridge between the semantic closure predicate and literal sequential traces.
theorem forcing_mono {k : Nat} {B C : Nat→Prop} (h : ∀ v, B v → C v) (hf : Forcing k B) : Forcing k C := by
  intro F hc hs; exact hf F hc (fun v hv => hs v (h v hv))

theorem trace_exists {k : Nat} {B : Nat→Prop} (hf : Forcing k B) :
    ∃ es C, Trace k B es C ∧ ∀ v, v<order k → C v := by
  classical
  have aux (fuel : Nat) : ∀ (D : Nat→Prop) (W : List Nat), W.length=fuel →
      (∀ v, v<order k → ¬D v → v∈W) → Forcing k D →
      ∃ es C, Trace k D es C ∧ ∀ v, v<order k → C v := by
    induction fuel with
    | zero =>
      intro D W hw hcover hf'
      refine ⟨[],D,Trace.nil D,?_⟩
      intro v hv
      by_cases h : D v
      · exact h
      · have hm := hcover v hv h
        rw [List.eq_nil_of_length_eq_zero hw] at hm
        simp at hm
    | succ fuel ih =>
      intro D W hw hcover hf'
      by_cases hfull : ∀ v, v<order k → D v
      · exact ⟨[],D,Trace.nil D,hfull⟩
      · have hstep : ∃ e, Legal k D e := by
          by_cases h : ∃ e, Legal k D e
          · exact h
          · have hc : ForceClosed k D := by
              intro u v hu huv hall
              by_cases hv : D v
              · exact hv
              · exact False.elim (h ⟨(u,v),hu,hv,huv,hall⟩)
            exact False.elim (hfull (hf' D hc (fun _ x=>x)))
        obtain ⟨e,he⟩ := hstep
        have hm : e.2∈W := hcover e.2 he.2.2.1.2.1 he.2.1
        have hlen : (W.erase e.2).length=fuel := by rw [List.length_erase_of_mem hm,hw]; omega
        have hcov : ∀ v, v<order k → ¬Add D e.2 v → v∈W.erase e.2 := by
          intro v hv hn
          have hne : v≠e.2 := by intro h; exact hn (Or.inr h)
          rw [List.mem_erase_of_ne hne]
          exact hcover v hv (fun h => hn (Or.inl h))
        obtain ⟨es,C,tr,hc⟩ := ih (Add D e.2) (W.erase e.2) hlen hcov
          (forcing_mono (fun _ h=>Or.inl h) hf')
        exact ⟨e::es,C,Trace.cons he tr,hc⟩
  exact aux (order k) B (List.range (order k)) (by simp) (fun v hv _ => List.mem_range.mpr hv) hf

def pairSeeds (i : Nat) : List Nat := [base i+1,base i+3]
def seedList (k : Nat) : List Nat := [1,2] ++ (List.range k).flatMap pairSeeds ++
  [order k-4,order k-3,order k-2,order k-1]

def connBlock (i : Nat) : List Nat := [base i+1,base i+3,base i+5]
def connList (k : Nat) : List Nat := [1,2,4] ++ (List.range k).flatMap connBlock ++
  [order k-3,order k-2,order k-1]

private theorem pairSeeds_length (l : List Nat) : (l.flatMap pairSeeds).length=2*l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [pairSeeds,ih]; omega
private theorem connBlock_length (l : List Nat) : (l.flatMap connBlock).length=3*l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [connBlock,ih]; omega

theorem seed_length (k : Nat) : (seedList k).length=2*k+6 := by
  unfold seedList
  simp only [List.length_append,pairSeeds_length,List.length_range,List.length_cons,List.length_nil]
  omega
theorem conn_length (k : Nat) : (connList k).length=3*k+6 := by
  unfold connList
  simp only [List.length_append,connBlock_length,List.length_range,List.length_cons,List.length_nil]
  omega

theorem seed_mem {k v : Nat} (hk : 0<k) : v∈seedList k ↔ Seed k v := by
  unfold seedList Seed
  simp only [List.mem_append,List.mem_cons,List.not_mem_nil,or_false,List.mem_flatMap,List.mem_range,pairSeeds]
  constructor
  · intro h
    rcases h with ((h|h)|h)|(h|h|h|h)
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
    all_goals exact Or.inr (Or.inr (Or.inr (by unfold order at *; omega)))
  · intro h
    rcases h with h|h|h|h
    · exact Or.inl (Or.inl (Or.inl h))
    · exact Or.inl (Or.inl (Or.inr h))
    · exact Or.inl (Or.inr h)
    · right; unfold order at *; omega

theorem seed_valid {k v : Nat} (hk : 0<k) (hv : v∈seedList k) : v<order k := by
  rcases (seed_mem hk).mp hv with h|h|⟨i,hi',h|h⟩|h <;> simp only [order,base] at * <;> omega

theorem seed_total {k : Nat} (hk : 0<k) : ∀ v∈seedList k, ∃ w, w∈seedList k ∧ Adj k v w := by
  intro v hv
  have hv' := seed_valid hk hv
  have make (w : Nat) (hw : Seed k w) (hne : v≠w) (h1 : v≤w+2) (h2 : w≤v+2) : ∃ w, w∈seedList k ∧ Adj k v w := by
    have hw' := (seed_mem hk).2 hw
    have hwn := seed_valid hk hw'
    refine ⟨w,hw',?_⟩
    by_cases h : v<w
    · exact path_square hk hv' hwn h h2
    · exact (adj_symm).2 (path_square hk hwn hv' (by omega) h1)
  rcases (seed_mem hk).mp hv with rfl|rfl|⟨i,hi',rfl|rfl⟩|hv''
  · exact make 2 (Or.inr (Or.inl rfl)) (by decide) (by decide) (by decide)
  · exact make 1 (Or.inl rfl) (by decide) (by decide) (by decide)
  · exact make (base i+3) (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inr rfl⟩))) (by omega) (by omega) (by omega)
  · exact make (base i+1) (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inl rfl⟩))) (by omega) (by omega) (by omega)
  · by_cases h : v=order k-1
    · apply make (v-1) (Or.inr (Or.inr (Or.inr (by unfold order at *; omega)))) <;> unfold order at * <;> omega
    · apply make (v+1) (Or.inr (Or.inr (Or.inr (by omega)))) <;> omega

theorem seedList_forcing {k : Nat} (hk : 0<k) : Forcing k (fun v=>v∈seedList k) := by
  intro F hc hs
  exact seed_forces hk hc (fun v hv => hs v ((seed_mem hk).2 hv))

theorem conn_mem {k v : Nat} (hk : 0<k) : v∈connList k ↔
    v=1 ∨ v=2 ∨ v=4 ∨ (∃ i, i<k ∧ (v=base i+1 ∨ v=base i+3 ∨ v=base i+5)) ∨
    (order k-3≤v ∧ v<order k) := by
  unfold connList
  simp only [List.mem_append,List.mem_cons,List.not_mem_nil,or_false,List.mem_flatMap,List.mem_range,connBlock]
  constructor
  · intro h
    rcases h with ((h|h|h)|h)|(h|h|h)
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
    all_goals exact Or.inr (Or.inr (Or.inr (Or.inr (by unfold order at *; omega))))
  · intro h
    rcases h with h|h|h|h|h
    · exact Or.inl (Or.inl (Or.inl h))
    · exact Or.inl (Or.inl (Or.inr (Or.inl h)))
    · exact Or.inl (Or.inl (Or.inr (Or.inr h)))
    · exact Or.inl (Or.inr h)
    · right; unfold order at *; omega

theorem conn_valid {k v : Nat} (hk : 0<k) (hv : v∈connList k) : v<order k := by
  rcases (conn_mem hk).mp hv with h|h|h|⟨i,hi',h|h|h⟩|h <;> simp only [order,base] at * <;> omega

theorem seed_subset_conn {k : Nat} (hk : 0<k) : seedList k ⊆ connList k := by
  intro v hv
  apply (conn_mem hk).2
  rcases (seed_mem hk).mp hv with h|h|⟨i,hi',h|h⟩|h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inl h⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inr (Or.inl h)⟩)))
  · by_cases he : v=order k-4
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨k-1,by omega,Or.inr (Or.inr (by unfold base order at *; omega))⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (by omega))))

theorem conn_forcing {k : Nat} (hk : 0<k) : Forcing k (fun v=>v∈connList k) :=
  forcing_mono (fun _ h=>seed_subset_conn hk h) (seedList_forcing hk)

-- All seed vertices lie on a connected chain. The proof uses the actual cut
-- condition and no assumptions about cardinality or layout.
theorem conn_connected {k : Nat} (hk : 0<k) : Connected k (fun v=>v∈connList k) := by
  classical
  intro P hP hnP
  by_cases hcross : ∃ u v, u∈connList k ∧ v∈connList k ∧ P u ∧ ¬P v ∧ Adj k u v
  · exact hcross
  · have same (u v : Nat) (hu : u∈connList k) (hv : v∈connList k) (ha : Adj k u v) : P u ↔ P v := by
      constructor
      · intro hp; by_cases h : P v
        · exact h
        · exact False.elim (hcross ⟨u,v,hu,hv,hp,h,ha⟩)
      · intro hp; by_cases h : P u
        · exact h
        · exact False.elim (hcross ⟨v,u,hv,hu,hp,h,(adj_symm).1 ha⟩)
    have m1 : 1∈connList k := (conn_mem hk).2 (Or.inl rfl)
    have m2 : 2∈connList k := (conn_mem hk).2 (Or.inr (Or.inl rfl))
    have m4 : 4∈connList k := (conn_mem hk).2 (Or.inr (Or.inr (Or.inl rfl)))
    have mA (i : Nat) (hi' : i<k) : base i+1∈connList k := (conn_mem hk).2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inl rfl⟩))))
    have mB (i : Nat) (hi' : i<k) : base i+3∈connList k := (conn_mem hk).2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inr (Or.inl rfl)⟩))))
    have mQ (i : Nat) (hi' : i<k) : base i+5∈connList k := (conn_mem hk).2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨i,hi',Or.inr (Or.inr rfl)⟩))))
    have mR (v : Nat) (h1 : order k-3≤v) (h2 : v<order k) : v∈connList k := (conn_mem hk).2 (Or.inr (Or.inr (Or.inr (Or.inr ⟨h1,h2⟩))))
    have near (u v : Nat) (hu : u∈connList k) (hv : v∈connList k) (h1 : u<v) (h2 : v≤u+2) : P u ↔ P v :=
      same u v hu hv (path_square hk (conn_valid hk hu) (conn_valid hk hv) h1 h2)
    have p2 : P 1↔P 2 := near 1 2 m1 m2 (by decide) (by decide)
    have p4 : P 1↔P 4 := p2.trans (near 2 4 m2 m4 (by decide) (by decide))
    have blockSame (i : Nat) (hi' : i<k) : (P 1↔P (base i+1)) ∧ (P 1↔P (base i+3)) ∧ (P 1↔P (base i+5)) := by
      induction i with
      | zero =>
        have e1 : P 1↔P (base 0+1) := p4.trans (near 4 (base 0+1) m4 (mA 0 hk) (by decide) (by decide))
        have e2 := e1.trans (near (base 0+1) (base 0+3) (mA 0 hk) (mB 0 hk) (by omega) (by omega))
        exact ⟨e1,e2,e2.trans (near (base 0+3) (base 0+5) (mB 0 hk) (mQ 0 hk) (by omega) (by omega))⟩
      | succ i ih =>
        have hi0 : i<k := by omega
        have ha : Adj k (base i+5) (base (i+1)+1) := by
          unfold Adj
          rw [(endpoints_q hi0).2]
          unfold base order at *; omega
        have e1 := (ih hi0).2.2.trans (same _ _ (mQ i hi0) (mA (i+1) hi') ha)
        have e2 := e1.trans (near _ _ (mA (i+1) hi') (mB (i+1) hi') (by omega) (by omega))
        exact ⟨e1,e2,e2.trans (near _ _ (mB (i+1) hi') (mQ (i+1) hi') (by omega) (by omega))⟩
    have every (v : Nat) (hv : v∈connList k) : P 1↔P v := by
      rcases (conn_mem hk).mp hv with rfl|rfl|rfl|⟨i,hi',rfl|rfl|rfl⟩|hr
      · exact Iff.rfl
      · exact p2
      · exact p4
      · exact (blockSame i hi').1
      · exact (blockSame i hi').2.1
      · exact (blockSame i hi').2.2
      · have hi' : k-1<k := by omega
        have he : base (k-1)+5=order k-4 := by unfold base order; omega
        have hq := (blockSame (k-1) hi').2.2
        rw [he] at hq
        have mq := mQ (k-1) hi'
        rw [he] at mq
        have mr := mR (order k-3) (by omega) (by unfold order; omega)
        have pr := hq.trans (near _ _ mq mr (by unfold order; omega) (by omega))
        by_cases he' : v=order k-3
        · rwa [he']
        · exact pr.trans (near _ _ mr hv (by omega) (by omega))
    obtain ⟨u,hu,hpu⟩ := hP
    obtain ⟨v,hv,hnv⟩ := hnP
    exact False.elim (hnv ((every v hv).1 ((every u hu).2 hpu)))

-- Complete exact finite graph result in terms of actual forcing traces.
theorem exact_forcing_numbers (k : Nat) (hk : 0<k) :
    ((seedList k).length=2*k+6 ∧ (∀ v∈seedList k, ∃ w, w∈seedList k ∧ Adj k v w) ∧
      ∃ es C, Trace k (fun v=>v∈seedList k) es C ∧ ∀ v, v<order k → C v) ∧
    ((connList k).length=3*k+6 ∧ Connected k (fun v=>v∈connList k) ∧
      ∃ es C, Trace k (fun v=>v∈connList k) es C ∧ ∀ v, v<order k → C v) ∧
    (∀ S : List Nat, (∃ es C, Trace k (fun v=>v∈S) es C ∧ ∀ v, v<order k → C v) → 2*k+6≤S.length) ∧
    (∀ S : List Nat, Connected k (fun v=>v∈S) →
      (∃ es C, Trace k (fun v=>v∈S) es C ∧ ∀ v, v<order k → C v) → 3*k+6≤S.length) := by
  refine ⟨⟨seed_length k,seed_total hk,trace_exists (seedList_forcing hk)⟩,
    ⟨conn_length k,conn_connected hk,trace_exists (conn_forcing hk)⟩,?_,?_⟩
  · intro S h; obtain ⟨es,C,tr,hfull⟩ := h; exact ordinary_lower hk tr hfull
  · intro S hc h; obtain ⟨es,C,tr,hfull⟩ := h; exact connected_trace_lower hk tr hfull hc

-- A perfect elimination ordering and the absence of three independent
-- neighbors are explicit consequences of the proper-interval ordering.
theorem peo {k u v w : Nat} (hk : 0<k) (huv : u<v) (huw : u<w) (hvw : v≠w)
    (hav : Adj k u v) (haw : Adj k u w) : Adj k v w := by
  by_cases h : v<w
  · exact (umbrella hk huv h haw).2
  · exact (adj_symm).2 (umbrella hk huw (by omega) hav).2

theorem claw_free {k c a b d : Nat} (hk : 0<k) (ha : Adj k c a) (hb : Adj k c b) (hd : Adj k c d)
    (hab : a≠b) (had : a≠d) (hbd : b≠d) : Adj k a b ∨ Adj k a d ∨ Adj k b d := by
  have la (x y : Nat) (hx : Adj k c x) (hy : Adj k c y) (hxy : x≠y)
      (hs : (x<c ∧ y<c) ∨ (c<x ∧ c<y)) : Adj k x y := by
    rcases hs with hs|hs
    · by_cases h : x<y
      · exact (umbrella hk h hs.2 ((adj_symm).1 hx)).1
      · exact (adj_symm).2 (umbrella hk (by omega : y<x) hs.1 ((adj_symm).1 hy)).1
    · exact peo hk hs.1 hs.2 hxy hx hy
  have ha' : a≠c := by intro h; subst a; exact adj_irrefl k c ha
  have hb' : b≠c := by intro h; subst b; exact adj_irrefl k c hb
  have hd' : d≠c := by intro h; subst d; exact adj_irrefl k c hd
  have h : ((a<c ∧ b<c) ∨ (c<a ∧ c<b)) ∨ ((a<c ∧ d<c) ∨ (c<a ∧ c<d)) ∨ ((b<c ∧ d<c) ∨ (c<b ∧ c<d)) := by omega
  rcases h with h|h|h
  · exact Or.inl (la a b ha hb hab h)
  · exact Or.inr (Or.inl (la a d ha hd had h))
  · exact Or.inr (Or.inr (la b d hb hd hbd h))

-- The graph remains connected after deleting any single vertex. This uses
-- the square of the spanning path and the semantic cut condition.
theorem delete_connected {k : Nat} (hk : 0<k) (d : Nat) :
    Connected k (fun v => v<order k ∧ v≠d) := by
  classical
  intro P hp hn
  by_cases hcross : ∃ u v, (u<order k ∧ u≠d) ∧ (v<order k ∧ v≠d) ∧ P u ∧ ¬P v ∧ Adj k u v
  · exact hcross
  · have near (u v : Nat) (hu : u<order k) (hv : v<order k) (hud : u≠d) (hvd : v≠d)
        (h1 : u<v) (h2 : v≤u+2) : P u↔P v := by
      have ha := path_square hk hu hv h1 h2
      constructor
      · intro h; by_cases h' : P v
        · exact h'
        · exact False.elim (hcross ⟨u,v,⟨hu,hud⟩,⟨hv,hvd⟩,h,h',ha⟩)
      · intro h; by_cases h' : P u
        · exact h'
        · exact False.elim (hcross ⟨v,u,⟨hv,hvd⟩,⟨hu,hud⟩,h,h',(adj_symm).1 ha⟩)
    have pref (t : Nat) : ∀ u v, u≤v → v≤t → v<order k → u≠d → v≠d → (P u↔P v) := by
      induction t with
      | zero =>
        intro u v huv hv _ _ _
        have he : u=v := by omega
        rw [he]
      | succ t ih =>
        intro u v huv hvt hv hud hvd
        by_cases h : v≤t
        · exact ih u v huv h hv hud hvd
        have he : v=t+1 := by omega
        subst v
        by_cases hu : u=t+1
        · rw [hu]
        by_cases hd : t=d
        · have e : u≤t-1 := by omega
          have htd : t-1≠d := by omega
          exact (ih u (t-1) e (by omega) (by omega) hud htd).trans
            (near (t-1) (t+1) (by omega) hv htd hvd (by omega) (by omega))
        · exact (ih u t (by omega) (by omega) (by omega) hud hd).trans
            (near t (t+1) (by omega) hv hd hvd (by omega) (by omega))
    obtain ⟨u,hu,hpu⟩ := hp
    obtain ⟨v,hv,hnv⟩ := hn
    by_cases h : u≤v
    · exact False.elim (hnv ((pref v u v h (by omega) hv.1 hu.2 hv.2).1 hpu))
    · exact False.elim (hnv ((pref u v u (by omega) (by omega) hu.1 hv.2 hu.2).2 hpu))

#print axioms adj_symm
#print axioms adj_irrefl
#print axioms interval_bounds
#print axioms hi_mono
#print axioms lo_boundary
#print axioms adj_iff_interval
#print axioms umbrella
#print axioms path_square
#print axioms peo
#print axioms claw_free
#print axioms delete_connected
#print axioms seed_forces
#print axioms sparse_not_forcing
#print axioms twin_must_hit
#print axioms trace_keys_nodup
#print axioms ordinary_lower
#print axioms connected_lower
#print axioms connected_trace_lower
#print axioms trace_exists
#print axioms seed_length
#print axioms seed_total
#print axioms seed_valid
#print axioms conn_length
#print axioms conn_valid
#print axioms conn_connected
#print axioms exact_forcing_numbers

end IntervalGap115
