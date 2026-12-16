import Std

namespace RobustSafeSaturation54

-- A path is represented by its finite list of capacity-copy edge identities.
def Avoids {E : Type} (p q : List E) : Prop := ∀ e, e ∈ p → e ∉ q

def Contained {E : Type} (p k : List E) : Prop := ∀ e, e ∈ p → e ∈ k

-- Arbitrary families of finite paths, not necessarily closed under concatenation.
-- The preserver can be chosen before the deletion list q is known.
theorem fault_preserver_pair {E : Type} [DecidableEq E]
    (n : Nat) (P : List E → Prop) :
    ∃ k : List E, ∀ q : List E, q.length ≤ n →
      (∃ p, P p ∧ Avoids p q) →
      ∃ p, P p ∧ Avoids p q ∧ Contained p k := by
  classical
  induction n generalizing P with
  | zero =>
    by_cases h : ∃ p, P p
    · obtain ⟨p, hp⟩ := h
      refine ⟨p, ?_⟩
      intro q hq _
      have hn : q.length = 0 := by omega
      have hnil : q = [] := List.eq_nil_of_length_eq_zero hn
      subst q
      exact ⟨p, hp, by simp [Avoids], by intro e he; exact he⟩
    · exact ⟨[], by intro q hq hp; obtain ⟨p, hp, _⟩ := hp; exact (h ⟨p, hp⟩).elim⟩
  | succ n ih =>
    by_cases h : ∃ p, P p
    · obtain ⟨p, hp⟩ := h
      let child (e : E) : List E := Classical.choose (ih (fun t => P t ∧ e ∉ t))
      let k := p ++ p.flatMap child
      refine ⟨k, ?_⟩
      intro q hq hx
      by_cases ha : Avoids p q
      · exact ⟨p, hp, ha, by intro e he; simp [k, he]⟩
      · have he : ∃ e, e ∈ p ∧ e ∈ q := by
          apply Classical.byContradiction
          intro hno
          apply ha
          intro e hep heq
          exact hno ⟨e, hep, heq⟩
        obtain ⟨e, hep, heq⟩ := he
        have hchild := Classical.choose_spec (ih (fun t => P t ∧ e ∉ t))
        have hl : (q.erase e).length ≤ n := by
          have hlen := List.length_erase_of_mem heq
          omega
        obtain ⟨t, ht, hta⟩ := hx
        have hta' : Avoids t (q.erase e) := by
          intro f hft hfe
          exact hta f hft (List.mem_of_mem_erase hfe)
        have hte : e ∉ t := by intro het; exact hta e het heq
        obtain ⟨s, ⟨hs, hse⟩, hsa, hsc⟩ := hchild (q.erase e) hl ⟨t, ⟨ht, hte⟩, hta'⟩
        refine ⟨s, hs, ?_, ?_⟩
        · intro f hfs hfq
          by_cases hfe : f = e
          · subst f; exact hse hfs
          · exact hsa f hfs (List.mem_erase_of_ne hfe |>.mpr hfq)
        · intro f hfs
          have hf : f ∈ child e := hsc f hfs
          exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨e, hep, hf⟩))
    · exact ⟨[], by intro q hq hp; obtain ⟨p, hp, _⟩ := hp; exact (h ⟨p, hp⟩).elim⟩

-- Combine all pairwise terminal preservers, finite even when the graph is not.
theorem fault_preserver_family {E I : Type} [DecidableEq E]
    (n : Nat) (is : List I) (P : I → List E → Prop) :
    ∃ k : List E, ∀ i ∈ is, ∀ q : List E, q.length ≤ n →
      (∃ p, P i p ∧ Avoids p q) →
      ∃ p, P i p ∧ Avoids p q ∧ Contained p k := by
  classical
  let one (i : I) := Classical.choose (fault_preserver_pair n (P i))
  refine ⟨is.flatMap one, ?_⟩
  intro i hi q hq hp
  obtain ⟨p, hpp, hpa, hpc⟩ := Classical.choose_spec (fault_preserver_pair n (P i)) q hq hp
  exact ⟨p, hpp, hpa, by intro e he; exact List.mem_flatMap.mpr ⟨i, hi, hpc e he⟩⟩

-- Pure Boolean cut localization after deletion of the small crossing copy-set.
abbrev Cross {V E : Type} (ends : E → V × V) (x : V → Bool) (e : E) : Prop :=
  x (ends e).1 ≠ x (ends e).2

theorem terminal_free_cut {V E : Type} (ends : E → V × V) (x c : V → Bool)
    (T : V → Prop) (positive : E → Prop) (e : E)
    (he : Cross ends x e)
    (hce : c (ends e).1 = true ∧ c (ends e).2 = true)
    (hboundary : ∀ f, positive f → Cross ends c f → Cross ends x f)
    (hterm : ∀ v w, T v → T w → c v = true → c w = true → x v = x w) :
    ∃ y : V → Bool,
      Cross ends y e ∧ (∀ v, T v → y v = false) ∧
      (∀ f, positive f → Cross ends y f → Cross ends x f) := by
  classical
  let s : Bool := if ∃ v, T v ∧ c v = true ∧ x v = false then false else true
  have hs : ∀ v, T v → c v = true → x v = s := by
    intro v hv hcv
    by_cases hh : ∃ t, T t ∧ c t = true ∧ x t = false
    · obtain ⟨t, ht, hct, hxt⟩ := hh
      have hh' : ∃ t, T t ∧ c t = true ∧ x t = false := ⟨t, ht, hct, hxt⟩
      simp only [s, ite_eq_left hh']
      exact (hterm v t hv ht hcv hct).trans hxt
    · simp only [s, ite_eq_right hh]
      cases h : x v
      · exact (hh ⟨v, hv, hcv, h⟩).elim
      · rfl
  let y (v : V) : Bool := c v && (x v != s)
  refine ⟨y, ?_, ?_, ?_⟩
  · rcases hce with ⟨h1,h2⟩
    unfold Cross at he ⊢
    simp only [y,h1,h2,Bool.true_and]
    cases hxe1 : x (ends e).1 <;> cases hxe2 : x (ends e).2 <;> cases s <;> simp_all
  · intro v hv
    cases hcv : c v
    · simp [y,hcv]
    · simp [y,hcv,hs v hv hcv]
  · intro f hf hy
    by_cases hc : Cross ends c f
    · exact hboundary f hf hc
    · unfold Cross at hc hy ⊢
      have hc' : c (ends f).1 = c (ends f).2 := Classical.not_not.mp hc
      intro hx
      apply hy
      simp only [y, hc', hx]

-- Finite-support weighted cut dominance. List may be any common support list;
-- choosing a nodup enumeration of the union gives ordinary cut capacity.
def otherCap {V E : Type} [DecidableEq E] (ends : E → V × V)
    (w : E → Nat) (x : V → Bool) (e : E) : List E → Nat
  | [] => 0
  | f :: fs => (if f ≠ e ∧ Cross ends x f then w f else 0) + otherCap ends w x e fs

theorem otherCap_mono {V E : Type} [DecidableEq E] (ends : E → V × V)
    (w : E → Nat) (x y : V → Bool) (e : E) (es : List E)
    (h : ∀ f, w f > 0 → Cross ends y f → Cross ends x f) :
    otherCap ends w y e es ≤ otherCap ends w x e es := by
  classical
  induction es with
  | nil => simp [otherCap]
  | cons f fs ih =>
    simp only [otherCap]
    by_cases hy : f ≠ e ∧ Cross ends y f
    · by_cases hw : w f = 0
      · simp [hy,hw]; exact ih
      · have hx : f ≠ e ∧ Cross ends x f := ⟨hy.1,h f (by omega) hy.2⟩
        simp only [ite_eq_left hy, ite_eq_left hx]
        omega
    · simp only [ite_eq_right hy]
      omega

theorem otherCap_agree {V E : Type} [DecidableEq E] (ends : E → V × V)
    (a b : E → Nat) (y : V → Bool) (e : E) (es : List E)
    (h : ∀ f, Cross ends y f → a f = b f) :
    otherCap ends a y e es = otherCap ends b y e es := by
  classical
  induction es with
  | nil => rfl
  | cons f fs ih =>
    simp only [otherCap,ih]
    by_cases hf : f ≠ e ∧ Cross ends y f
    · simp [hf,h f hf.2]
    · simp [hf]

-- If a prospective bad cut is localizable away from all changed-edge endpoints,
-- it contradicts cut dominance of a. The copy-scaffold theorem supplies precisely
-- the localization hypotheses (component boundary and common terminal shore).
theorem no_dominant_cut_after_repair {V E : Type} [DecidableEq E]
    (ends : E → V × V) (a b : E → Nat) (es : List E)
    (x c : V → Bool) (T : V → Prop) (e : E)
    (he : Cross ends x e)
    (hce : c (ends e).1 = true ∧ c (ends e).2 = true)
    (hboundary : ∀ f, b f > 0 → Cross ends c f → Cross ends x f)
    (hterm : ∀ v w, T v → T w → c v = true → c w = true → x v = x w)
    (hchange : ∀ f, a f ≠ b f → T (ends f).1 ∧ T (ends f).2)
    (hdom : ∀ z f, Cross ends z f → a f ≤ otherCap ends a z f es) :
    b e ≤ otherCap ends b x e es := by
  classical
  obtain ⟨y,hye,hyt,hy⟩ := terminal_free_cut ends x c T (fun f => b f > 0) e he hce hboundary hterm
  have hagree : ∀ f, Cross ends y f → a f = b f := by
    intro f hf
    apply Classical.byContradiction
    intro hn
    obtain ⟨ht1,ht2⟩ := hchange f hn
    exact hf ((hyt _ ht1).trans (hyt _ ht2).symm)
  have h1 := hdom y e hye
  rw [hagree e hye, otherCap_agree ends a b y e es hagree] at h1
  exact Nat.le_trans h1 (otherCap_mono ends b x y e es hy)

-- Arithmetic of the unbounded two-rail counterexample. The two parallel
-- tracks on each shore can be subdivided into a simple graph.
def R : Nat → Nat
  | 0 => 1
  | n+1 => 2^n

def S (n : Nat) : Nat := 2^n

def pref : Nat → Nat
  | 0 => R 0
  | n+1 => pref n + R (n+1)

theorem prefix_eq_S (n : Nat) : pref n = S n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pref,ih,R,S,S,Nat.pow_succ]
    omega

theorem R_monotone_step (n : Nat) : R n ≤ R (n+1) := by
  cases n with
  | zero => decide
  | succ n =>
    simp only [R,Nat.pow_succ]
    omega

theorem R_pos (n : Nat) : R n > 0 := by
  cases n with
  | zero => decide
  | succ n => exact Nat.pow_pos (by decide)

def pairs (r : Nat → Nat) : Nat → Nat
  | 0 => r 0
  | n+1 => r (n+1) - pairs r n

theorem pairs_le (r : Nat → Nat) (n : Nat) : pairs r n ≤ r n := by
  cases n <;> simp [pairs]

theorem adjacent_pair_balance (r : Nat → Nat)
    (hr : ∀ n, r n ≤ r (n+1)) (n : Nat) :
    pairs r n + pairs r (n+1) = r (n+1) := by
  have h := Nat.le_trans (pairs_le r n) (hr n)
  simp only [pairs]
  omega

theorem patch_last_rung (n : Nat) : 2 * pref n = 2 * R (n+1) := by
  rw [prefix_eq_S]
  rfl

-- All earlier rungs supply 2R(n+1) copies; the last supplies another
-- 2R(n+1). The fixed rectangle subtraction removes two earlier crossings.
theorem strict_unbounded_defect (n : Nat) :
    2 * (2 * R (n+1)) > 2 * pref n + 2 * R (n+1) - 2 := by
  have h := patch_last_rung n
  have hp := R_pos (n+1)
  omega

#print axioms fault_preserver_pair
#print axioms fault_preserver_family
#print axioms terminal_free_cut
#print axioms otherCap_mono
#print axioms otherCap_agree
#print axioms no_dominant_cut_after_repair
#print axioms prefix_eq_S
#print axioms R_monotone_step
#print axioms adjacent_pair_balance
#print axioms patch_last_rung
#print axioms strict_unbounded_defect

end RobustSafeSaturation54
