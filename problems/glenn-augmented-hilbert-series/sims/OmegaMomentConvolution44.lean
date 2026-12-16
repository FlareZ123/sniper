import Std

namespace OmegaMomentConvolution44

/-- All labelled frequency words of the given length, including repetitions. -/
def words (alphabet : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => alphabet.flatMap fun a => (words alphabet k).map fun w => a::w

theorem mem_words (alphabet : List Nat) (k : Nat) (w : List Nat) :
    w ∈ words alphabet k ↔ w.length=k ∧ ∀ x∈w, x∈alphabet := by
  induction k generalizing w with
  | zero =>
    cases w <;> simp [words]
  | succ k ih =>
    cases w with
    | nil => simp [words,List.mem_flatMap]
    | cons a t =>
      constructor
      · intro h
        simp only [words,List.mem_flatMap,List.mem_map] at h
        obtain ⟨b,hb,u,hu,he⟩ := h
        have hab : b=a := (List.cons.inj he).1
        have hut : u=t := (List.cons.inj he).2
        subst b; subst u
        have ht := (ih t).mp hu
        exact ⟨by simp [ht.1], fun x hx => by
          rcases List.mem_cons.mp hx with e | e
          · subst x; exact hb
          · exact ht.2 x e⟩
      · rintro ⟨hl,ha⟩
        simp only [words,List.mem_flatMap,List.mem_map]
        refine ⟨a,ha a List.mem_cons_self,t,?_,rfl⟩
        apply (ih t).mpr
        exact ⟨by simp at hl; omega,fun x hx => ha x (List.mem_cons_of_mem _ hx)⟩

def weight (coeff : Nat → Int) (w : List Nat) : Int := (w.map coeff).prod

theorem weight_nonzero (coeff : Nat → Int) (w : List Nat) :
    weight coeff w≠0 ↔ ∀ x∈w, coeff x≠0 := by
  induction w with
  | nil => simp [weight]
  | cons a t ih =>
    change coeff a * weight coeff t ≠ 0 ↔ ∀ x∈a::t, coeff x≠0
    constructor
    · intro h x hx
      have ha : coeff a≠0 := fun h0 => h (by simp [h0])
      have ht : weight coeff t≠0 := fun h0 => h (by simp [h0])
      rcases List.mem_cons.mp hx with e | e
      · subst x; exact ha
      · exact ih.mp ht x e
    · intro h hz
      rcases Int.mul_eq_zero.mp hz with hz | hz
      · exact h a List.mem_cons_self hz
      · exact (ih.mpr (fun x hx => h x (List.mem_cons_of_mem _ hx))) hz

def conv (alphabet : List Nat) (coeff : Nat → Int) (m k ξ : Nat) : Int :=
  (((words alphabet k).filter fun w => w.sum % m = ξ).map (weight coeff)).sum

theorem zero_map_sum {α : Type} (f : α → Int) (l : List α)
    (h : ∀ a∈l, f a=0) : (l.map f).sum=0 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a List.mem_cons_self
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp [ha,ht]

theorem convolution_zero (alphabet : List Nat) (coeff : Nat → Int) (m k ξ : Nat)
    (h : ∀ w : List Nat, w.length=k → (∀ x∈w, x∈alphabet) → w.sum % m=ξ →
      ¬ (∀ x∈w, coeff x≠0)) : conv alphabet coeff m k ξ=0 := by
  unfold conv
  apply zero_map_sum
  intro w hw
  have hw' := List.mem_filter.mp hw
  have hh := (mem_words alphabet k w).mp hw'.1
  apply Classical.byContradiction
  intro hz
  exact h w hh.1 hh.2 (by simpa using hw'.2) ((weight_nonzero coeff w).mp hz)

/-- Removing zero-frequency letters preserves the sum and decreases the
    length if any zero occurs. -/
def nonzeroLetters (w : List Nat) : List Nat := w.filter (·≠0)

theorem nonzero_mem (w : List Nat) (a : Nat) :
    a∈nonzeroLetters w ↔ a∈w ∧ a≠0 := by
  simp [nonzeroLetters]

theorem nonzero_sum (w : List Nat) : (nonzeroLetters w).sum=w.sum := by
  induction w with
  | nil => simp [nonzeroLetters]
  | cons a t ih =>
    by_cases h : a=0
    · subst a; simpa [nonzeroLetters] using ih
    · simp [nonzeroLetters,h,List.sum_cons]
      simpa [nonzeroLetters] using congrArg (a+·) ih

theorem nonzero_length_le (w : List Nat) : (nonzeroLetters w).length≤w.length := by
  unfold nonzeroLetters
  exact List.length_filter_le _ _

theorem nonzero_length_lt (w : List Nat) (h : 0∈w) :
    (nonzeroLetters w).length<w.length := by
  induction w with
  | nil => simp at h
  | cons a t ih =>
    rcases List.mem_cons.mp h with h | h
    · subst a
      have hh := nonzero_length_le t
      simp [nonzeroLetters]
      simpa [nonzeroLetters] using Nat.lt_succ_of_le hh
    · have hh := ih h
      by_cases ha : a=0
      · subst a
        simp [nonzeroLetters]
        exact Nat.lt_succ_of_lt (by simpa [nonzeroLetters] using hh)
      · simp [nonzeroLetters,ha]
        simpa [nonzeroLetters] using hh

/-- An elementary positivity lemma for a finite sum with at least one
    strictly positive term. -/
theorem positive_sum {α : Type} (f : α → Int) (l : List α)
    (h : ∀ a∈l, 0≤f a) (hex : ∃ a∈l, 0<f a) : 0<(l.map f).sum := by
  have sum_nonneg : ∀ t : List α, (∀ a∈t, 0≤f a) → 0≤(t.map f).sum := by
    intro t ht
    induction t with
    | nil => simp
    | cons a u ih =>
      have ha := ht a List.mem_cons_self
      have hu := ih (fun b hb => ht b (List.mem_cons_of_mem _ hb))
      simp only [List.map_cons,List.sum_cons]; omega
  induction l with
  | nil => simp at hex
  | cons a t ih =>
    have ha := h a List.mem_cons_self
    have ht := fun b hb => h b (List.mem_cons_of_mem _ hb)
    obtain ⟨b,hb,hpos⟩ := hex
    rcases List.mem_cons.mp hb with e | e
    · subst b
      have hs := sum_nonneg t ht
      simp only [List.map_cons,List.sum_cons]; omega
    · have hs := ih ht ⟨b,e,hpos⟩
      simp only [List.map_cons,List.sum_cons]; omega

theorem sign_weight_pos (coeff : Nat → Int) (w : List Nat)
    (h : ∀ x∈w, coeff x<0) : 0<(-1:Int)^w.length*weight coeff w := by
  induction w with
  | nil => simp [weight]
  | cons a t ih =>
    have ha := h a List.mem_cons_self
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    change 0<(-1:Int)^(t.length+1)*(coeff a*weight coeff t)
    have he : (-1:Int)^(t.length+1)*(coeff a*weight coeff t) =
        (-coeff a)*((-1:Int)^t.length*weight coeff t) := by
      rw [Int.pow_succ]
      grind
    rw [he]
    exact Int.mul_pos (by omega) ht

theorem factor_sum {α : Type} (f : α → Int) (l : List α) (c : Int) :
    (l.map fun a => c*f a).sum = c*(l.map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih,Int.mul_add]

/-- Exact first nonzero convolution at a shortest supported frequency word.
    Constant frequency may have arbitrary coefficient; it cannot contribute
    at the first positive order. Nonzero support coefficients all have the
    same (negative) sign. This is the algebraic core of simultaneous earliest
    moment-pole restoration. -/
theorem first_convolution_nonzero (alphabet : List Nat) (coeff : Nat → Int)
    (m k ξ : Nat)
    (hneg : ∀ x∈alphabet, x≠0 → coeff x≠0 → coeff x<0)
    (hmin : ∀ w : List Nat, w.length<k → (∀ x∈w, x∈alphabet ∧ x≠0 ∧ coeff x≠0) → w.sum % m≠ξ)
    (hw : ∃ w : List Nat, w.length=k ∧ (∀ x∈w, x∈alphabet ∧ x≠0 ∧ coeff x≠0) ∧ w.sum % m=ξ) :
    0<(-1:Int)^k*conv alphabet coeff m k ξ := by
  let l := (words alphabet k).filter fun w => w.sum % m = ξ
  have hpos : ∀ w∈l, 0≤(-1:Int)^k*weight coeff w := by
    intro w hwl
    have hw' := List.mem_filter.mp hwl
    have hh := (mem_words alphabet k w).mp hw'.1
    by_cases hz : weight coeff w=0
    · simp [hz]
    · have hcoeff := (weight_nonzero coeff w).mp hz
      have hn : ∀ x∈w, x≠0 := by
        intro x hx h0
        subst x
        have hl := nonzero_length_lt w hx
        have hs := nonzero_sum w
        apply hmin (nonzeroLetters w) (by omega) ?_ ?_
        · intro y hy
          have hy' := (nonzero_mem w y).mp hy
          exact ⟨hh.2 y hy'.1,hy'.2,hcoeff y hy'.1⟩
        · rw [hs]; simpa using hw'.2
      have hp := sign_weight_pos coeff w (fun x hx => hneg x (hh.2 x hx) (hn x hx) (hcoeff x hx))
      rw [hh.1] at hp
      exact Int.le_of_lt hp
  obtain ⟨w,hlen,hall,hsum⟩ := hw
  have hwl : w∈l := List.mem_filter.mpr ⟨(mem_words alphabet k w).mpr ⟨hlen,fun x hx => (hall x hx).1⟩,by simp [hsum]⟩
  have hwp := sign_weight_pos coeff w (fun x hx => hneg x (hall x hx).1 (hall x hx).2.1 (hall x hx).2.2)
  rw [hlen] at hwp
  have hp := positive_sum (fun w => (-1:Int)^k*weight coeff w) l hpos ⟨w,hwl,hwp⟩
  rw [factor_sum] at hp
  exact hp

#print axioms mem_words
#print axioms weight_nonzero
#print axioms convolution_zero
#print axioms nonzero_sum
#print axioms nonzero_length_lt
#print axioms sign_weight_pos
#print axioms first_convolution_nonzero
end OmegaMomentConvolution44
