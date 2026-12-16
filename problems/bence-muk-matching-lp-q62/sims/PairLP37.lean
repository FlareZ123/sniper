import Std

/-!
The deterministic feasibility layer of Bence-Muk arXiv:2612.17085v1, Lemma 4.1.
Edges are strictly increasing length-r lists in [0,n), with ordinary distinct
entries. Dom is componentwise >=, exactly the source's orientation. Weights are
scaled by 3, so 2 represents the rational LP weight 2/3. The probabilistic
high-density construction and averaging argument are proved in the manuscript;
this file does not pretend to formalize the LIL or cardinality asymptotics.
-/

namespace PairLP37

def pc (l : List Nat) (t : Nat) : Nat :=
  (l.filter fun v => decide (v < t)).length

@[simp] theorem pc_nil (t : Nat) : pc [] t = 0 := rfl

@[simp] theorem pc_cons (v : Nat) (l : List Nat) (t : Nat) :
    pc (v :: l) t = (if v < t then 1 else 0) + pc l t := by
  by_cases h : v < t <;> simp [pc, h, Nat.add_comm]

theorem pc_append (a b : List Nat) (t : Nat) :
    pc (a ++ b) t = pc a t + pc b t := by
  simp [pc]

theorem pc_capacity (l : List Nat) (t : Nat) (h : l.Nodup) :
    pc l t ≤ t := by
  have hn : (l.filter fun v => decide (v < t)).Nodup :=
    List.filter_sublist.nodup h
  have hs : (l.filter fun v => decide (v < t)) ⊆ List.range t := by
    intro v hv
    have hh := (List.mem_filter.mp hv).2
    exact List.mem_range.mpr (of_decide_eq_true hh)
  simpa [pc] using hn.length_le_of_subset hs

def Dom : List Nat → List Nat → Prop
  | [], [] => True
  | u :: us, v :: vs => v ≤ u ∧ Dom us vs
  | _, _ => False

theorem dom_pc (e a : List Nat) (t : Nat) (hd : Dom e a) :
    pc e t ≤ pc a t := by
  induction e generalizing a with
  | nil => simp
  | cons u us ih =>
    cases a with
    | nil => simp [Dom] at hd
    | cons v vs =>
      have hh : v ≤ u ∧ Dom us vs := hd
      have htail := ih vs hh.2
      have hvu := hh.1
      simp only [pc_cons]
      by_cases hu : u < t <;> by_cases hv : v < t <;>
        simp [hu, hv] <;> omega

def Disjoint (a b : List Nat) : Prop :=
  ∀ x ∈ a, ∀ y ∈ b, x ≠ y

def TripleDisjoint (a b c : List Nat) : Prop :=
  Disjoint a b ∧ Disjoint a c ∧ Disjoint b c

theorem triple_pc_capacity (a b c : List Nat) (t : Nat)
    (ha : a.Nodup) (hb : b.Nodup) (hc : c.Nodup)
    (hd : TripleDisjoint a b c) :
    pc a t + pc b t + pc c t ≤ t := by
  have hab : (a ++ b).Nodup := List.nodup_append.mpr ⟨ha, hb, hd.1⟩
  have habc : ((a ++ b) ++ c).Nodup := by
    refine List.nodup_append.mpr ⟨hab, hc, ?_⟩
    intro x hx y hy
    rcases List.mem_append.mp hx with hx | hx
    · exact hd.2.1 x hx y hy
    · exact hd.2.2 x hx y hy
  have h := pc_capacity ((a ++ b) ++ c) t habc
  rw [pc_append, pc_append] at h
  exact h

def tauFrom (s : Nat) : Nat → List Nat
  | 0 => []
  | r + 1 => (3 * s + 2) :: tauFrom (s + 1) r

def tau (r : Nat) : List Nat := tauFrom 0 r

theorem tauFrom_pc_bound (r s t : Nat) :
    3 * pc (tauFrom s r) t ≤ t - 3 * s := by
  induction r generalizing s with
  | zero => simp [tauFrom]
  | succ r ih =>
    have hh := ih (s + 1)
    simp only [tauFrom, pc_cons]
    split <;> omega

theorem tau_pc_bound (r t : Nat) : 3 * pc (tau r) t ≤ t := by
  simpa [tau] using tauFrom_pc_bound r 0 t

def excess (e : List Nat) (t : Nat) : Int :=
  3 * Int.ofNat (pc e t) - Int.ofNat t

theorem dom_excess (e a : List Nat) (t : Nat) (hd : Dom e a) :
    excess e t ≤ excess a t := by
  have h := dom_pc e a t hd
  unfold excess
  omega

theorem threshold_excess (e : List Nat) (r t : Nat) (hd : Dom e (tau r)) :
    excess e t ≤ 0 := by
  have h := dom_pc e (tau r) t hd
  have hτ := tau_pc_bound r t
  unfold excess
  omega

theorem pair_excess (e c a b : List Nat) (t : Nat)
    (ha : a.Nodup) (hb : b.Nodup) (hc : c.Nodup)
    (hda : Dom e a) (hdb : Dom e b) (hd : TripleDisjoint a b c) :
    2 * excess e t + excess c t ≤ 0 := by
  have h1 := dom_pc e a t hda
  have h2 := dom_pc e b t hdb
  have h3 := triple_pc_capacity a b c t ha hb hc hd
  unfold excess
  omega

def High (J : List Nat) (h : Nat → Int) (e : List Nat) : Prop :=
  (∀ t ∈ J, -(2 * h t) ≤ excess e t) ∧
  (∃ t ∈ J, h t < excess e t)

noncomputable def weight3 (J : List Nat) (h : Nat → Int) (e : List Nat) : Nat := by
  classical
  exact if High J h e then 2 else 0

theorem weight3_le_two (J : List Nat) (h : Nat → Int) (e : List Nat) :
    weight3 J h e ≤ 2 := by
  classical
  by_cases he : High J h e <;> simp [weight3, he]

theorem high_shift (J : List Nat) (h : Nat → Int) (e a : List Nat)
    (hd : Dom e a) (he : High J h e) : High J h a := by
  refine ⟨?_, ?_⟩
  · intro t ht
    have h1 := he.1 t ht
    have h2 := dom_excess e a t hd
    omega
  · obtain ⟨t, ht, h1⟩ := he.2
    have h2 := dom_excess e a t hd
    exact ⟨t, ht, by omega⟩

theorem shifted_weight (J : List Nat) (h : Nat → Int) (e a : List Nat)
    (hd : Dom e a) : weight3 J h e ≤ weight3 J h a := by
  classical
  by_cases he : High J h e
  · have ha := high_shift J h e a hd he
    simp [weight3, he, ha]
  · have hz : weight3 J h e = 0 := by simp [weight3, he]
    rw [hz]
    exact Nat.zero_le _

theorem threshold_weight (J : List Nat) (h : Nat → Int) (e : List Nat) (r : Nat)
    (hpos : ∀ t ∈ J, 0 < h t) (hd : Dom e (tau r)) :
    weight3 J h e = 0 := by
  classical
  have hn : ¬ High J h e := by
    intro he
    obtain ⟨t, ht, hh⟩ := he.2
    have hb := threshold_excess e r t hd
    have hp := hpos t ht
    omega
  simp [weight3, hn]

theorem matching_weight (J : List Nat) (h : Nat → Int) (a b c : List Nat) :
    weight3 J h a + weight3 J h b + weight3 J h c ≤ 6 := by
  have h1 := weight3_le_two J h a
  have h2 := weight3_le_two J h b
  have h3 := weight3_le_two J h c
  omega

theorem pair_weight (J : List Nat) (h : Nat → Int) (e c a b : List Nat)
    (ha : a.Nodup) (hb : b.Nodup) (hc : c.Nodup)
    (hda : Dom e a) (hdb : Dom e b) (hd : TripleDisjoint a b c) :
    weight3 J h e + weight3 J h c ≤ 3 := by
  classical
  by_cases he : High J h e
  · have hn : ¬ High J h c := by
      intro hh
      obtain ⟨t, ht, hp⟩ := he.2
      have hl := hh.1 t ht
      have hbnd := pair_excess e c a b t ha hb hc hda hdb hd
      omega
    simp [weight3, he, hn]
  · have hz : weight3 J h e = 0 := by simp [weight3, he]
    have hw := weight3_le_two J h c
    omega

def RSet (n r : Nat) (e : List Nat) : Prop :=
  e.length = r ∧ e.Pairwise (fun a b => a < b) ∧
    e.Nodup ∧ ∀ x ∈ e, x < n

-- Literal four constraint families, with box bounds and denominator 3.
-- The lower box bound is automatic since w is Nat-valued.
def Feasible3 (n r : Nat) (w : List Nat → Nat) : Prop :=
  (∀ e, RSet n r e → w e ≤ 3) ∧
  (∀ e a, RSet n r e → RSet n r a → Dom e a → w e ≤ w a) ∧
  (∀ e, RSet n r e → Dom e (tau r) → w e = 0) ∧
  (∀ a b c, RSet n r a → RSet n r b → RSet n r c →
    TripleDisjoint a b c → w a + w b + w c ≤ 6) ∧
  (∀ e c a b, RSet n r e → RSet n r c → RSet n r a → RSet n r b →
    Dom e a → Dom e b → TripleDisjoint a b c → w e + w c ≤ 3)

theorem full_source_feasible (n r : Nat) (J : List Nat) (h : Nat → Int)
    (hpos : ∀ t ∈ J, 0 < h t) :
    Feasible3 n r (weight3 J h) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro e he
    have hw := weight3_le_two J h e
    omega
  · intro e a he ha hd
    exact shifted_weight J h e a hd
  · intro e he hd
    exact threshold_weight J h e r hpos hd
  · intro a b c ha hb hc hd
    exact matching_weight J h a b c
  · intro e c a b he hc ha hb hda hdb hd
    exact pair_weight J h e c a b ha.2.2.1 hb.2.2.1 hc.2.2.1 hda hdb hd

-- Exact comparisons of the two-star target and finite proof constants.
theorem target_below_five_ninths (r : Nat) :
    9 * (5 * r + 1) < 5 * (9 * r + 3) := by omega

theorem density_comparison (H C : Nat) (hd : 100 * H > 93 * C) :
    6 * H > 5 * C := by omega

theorem explicit_scalar_checks :
    (27 : Nat)^14 > 10^20 ∧ (27 : Nat)^5 > 10^7 ∧
    11^5 * 10 < 200 * 4^5 * 9 ∧
    40509 * 10 < 7982 * 51 ∧
    21 * 99 * 25 > 102 * 5 * 100 ∧
    31 * 9 > 5 * 50 := by decide

end PairLP37
