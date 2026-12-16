import Std

namespace AdjointThree68

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- All lengths are scaled by 15 from the integer blocks (54,14) and (31,23,14).
def shifts : List Nat := [0,35,135,170]
def middleDigits : List Nat := [345,465,555,675]
def digits : List Nat := [0,210,345,465,555,675,810,1020]

def makePairs (a b lo count : Nat) : List (Nat × Nat) :=
  (List.range count).map fun i => (30*a+lo+i, 30*b+lo+i)

def pairs : List (Nat × Nat) :=
  makePairs 0 2 0 9 ++ makePairs 0 4 15 15 ++
  makePairs 0 5 0 30 ++ makePairs 1 4 15 15 ++
  makePairs 1 5 0 30 ++ makePairs 1 6 0 24 ++
  makePairs 2 5 0 9 ++ makePairs 2 6 0 9 ++ makePairs 4 6 15 9

def mid (v : Nat) : Bool := decide (69 ≤ v ∧ v < 135)
def good (S : List Nat) : Bool :=
  S.any mid || pairs.any (fun p => S.contains p.1 && S.contains p.2)

def successors (v z : Nat) : List Nat :=
  (shifts.filter (fun h => decide (h ≤ v ∧ 6*(v-h)+z < 204))).map
    (fun h => 6*(v-h)+z)

def step (S : List Nat) (z : Nat) : List Nat :=
  S.flatMap (fun v => successors v z)

def initial (i : Nat) : List Nat :=
  (middleDigits.filter (fun d => decide (d ≤ i ∧ i-d < 204))).map (fun d => i-d)

def initCheck : Bool := (List.range 396).all fun i => good (initial (414+i))
def stepCheck : Bool := pairs.all fun p => (List.range 6).all fun z => good (step [p.1,p.2] z)
def pairCheck : Bool := pairs.all fun p => decide (p.1 < 204 ∧ p.2 < 204)

theorem pair_count : pairs.length = 150 := by decide

theorem initial_certificate : initCheck = true := by decide

theorem step_certificate : stepCheck = true := by decide

theorem bounded_certificate : pairCheck = true := by decide

-- Concrete digit set, independently enumerated from the actual three weights.
def subsums : List Nat → List Nat
  | [] => [0]
  | a :: as => let s := subsums as; s ++ s.map (fun x => a+x)

theorem digit_check : subsums [210,345,465] = [0,465,345,810,210,675,555,1020] := by decide

theorem digit_membership (d : Nat) : d ∈ subsums [210,345,465] ↔ d ∈ digits := by
  rw [digit_check]
  simp [digits]
  omega

-- Semantic interpretations of the finite Boolean checks.
theorem good_spec (S : List Nat) (hg : good S = true) :
    (∃ v ∈ S, 69 ≤ v ∧ v < 135) ∨
    (∃ p ∈ pairs, p.1 ∈ S ∧ p.2 ∈ S) := by
  simp only [good, Bool.or_eq_true, List.any_eq_true, mid,
    decide_eq_true_eq, Bool.and_eq_true, List.contains_iff_mem] at hg
  exact hg

theorem pair_bound (p : Nat × Nat) (hp : p ∈ pairs) : p.1 < 204 ∧ p.2 < 204 := by
  have h := List.all_eq_true.mp bounded_certificate p hp
  exact of_decide_eq_true h

theorem init_good (i : Nat) (hi : 414 ≤ i ∧ i < 810) : good (initial i) = true := by
  have hr : i-414 ∈ List.range 396 := List.mem_range.mpr (by omega)
  have h := List.all_eq_true.mp initial_certificate (i-414) hr
  have he : 414+(i-414)=i := by omega
  simpa only [he] using h

theorem pair_step_good (p : Nat × Nat) (hp : p ∈ pairs) (z : Nat) (hz : z < 6) :
    good (step [p.1,p.2] z) = true := by
  exact List.all_eq_true.mp (List.all_eq_true.mp step_certificate p hp) z (List.mem_range.mpr hz)

theorem step_spec (S : List Nat) (z w : Nat) (hw : w ∈ step S z) :
    ∃ v ∈ S, ∃ h ∈ shifts, h ≤ v ∧ w = 6*(v-h)+z := by
  obtain ⟨v,hv,hw⟩ := List.mem_flatMap.mp hw
  obtain ⟨h,hh,he⟩ := List.mem_map.mp hw
  obtain ⟨hs,hb⟩ := List.mem_filter.mp hh
  have hle := (of_decide_eq_true hb).1
  exact ⟨v,hv,h,hs,hle,he.symm⟩

theorem initial_spec (i v : Nat) (hv : v ∈ initial i) :
    ∃ d ∈ middleDigits, d ≤ i ∧ v=i-d := by
  obtain ⟨d,hd,he⟩ := List.mem_map.mp hv
  obtain ⟨hm,hb⟩ := List.mem_filter.mp hd
  exact ⟨d,hm,(of_decide_eq_true hb).1,he.symm⟩

-- A finite ordinary base-six fractional prefix, and its error bound.
def frac : List Nat → Rat
  | [] => 0
  | z::zs => ((z:Rat)+frac zs)/6

def err : List Nat → Rat
  | [] => 204
  | _::zs => err zs/6

theorem frac_bounds (zs : List Nat) (hz : ∀ z ∈ zs, z < 6) : 0 ≤ frac zs ∧ frac zs ≤ 1 := by
  induction zs with
  | nil => decide
  | cons z zs ih =>
    have hz0 := hz z (List.mem_cons_self)
    have hz1 : ∀ a ∈ zs, a < 6 := fun a ha => hz a (List.mem_cons_of_mem _ ha)
    have h := ih hz1
    have hcast : (z:Rat) ≤ 5 := by exact_mod_cast (show z ≤ 5 by omega)
    have hnon : 0 ≤ (z:Rat) := by exact_mod_cast (Nat.zero_le z)
    simp only [frac]
    grind

theorem err_nonneg (zs : List Nat) : 0 ≤ err zs := by
  induction zs with
  | nil => decide
  | cons z zs ih => simp only [err]; grind

-- The actual arbitrary-prefix semantics: for ANY predicate P on rational points
-- with 0, the full middle interval, and closure under the four contractions,
-- a good residual state produces a point of P within 204/6^length of the prefix.
theorem approximate (P : Rat → Prop) (h0 : P 0)
    (hm : ∀ x : Rat, 69 ≤ x → x ≤ 135 → P x)
    (hc : ∀ h ∈ shifts, ∀ x : Rat, P x → P ((h:Rat)+x/6))
    (zs : List Nat) (hz : ∀ z ∈ zs, z < 6)
    (S : List Nat) (hg : good S = true) :
    ∃ v ∈ S, ∃ p : Rat, P p ∧ (v:Rat)+frac zs-err zs ≤ p ∧ p ≤ (v:Rat)+frac zs+err zs := by
  induction zs generalizing S with
  | nil =>
    rcases good_spec S hg with ⟨v,hv,hl,hu⟩ | ⟨p,hp,hp1,hp2⟩
    · have hvl : (69:Rat) ≤ (v:Rat) := by exact_mod_cast hl
      have hvu : (v:Rat) ≤ 135 := by exact_mod_cast (show v ≤ 135 by omega)
      exact ⟨v,hv,(v:Rat),hm _ hvl hvu,by simp [frac,err]; grind,by simp [frac,err]; grind⟩
    · have hb := (pair_bound p hp).1
      have hvl : 0 ≤ (p.1:Rat) := by exact_mod_cast (Nat.zero_le p.1)
      have hvu : (p.1:Rat) ≤ 204 := by exact_mod_cast (show p.1 ≤ 204 by omega)
      exact ⟨p.1,hp1,0,h0,by simp [frac,err]; grind,by simp [frac,err]; grind⟩
  | cons z zs ih =>
    have hz0 := hz z (List.mem_cons_self)
    have hz1 : ∀ a ∈ zs, a < 6 := fun a ha => hz a (List.mem_cons_of_mem _ ha)
    rcases good_spec S hg with ⟨v,hv,hl,hu⟩ | ⟨p,hp,hp1,hp2⟩
    · have hvl : (69:Rat) ≤ (v:Rat) := by exact_mod_cast hl
      have hvu : (v:Rat) ≤ 134 := by exact_mod_cast (show v ≤ 134 by omega)
      have hf := frac_bounds (z::zs) hz
      have he := err_nonneg (z::zs)
      exact ⟨v,hv,(v:Rat)+frac (z::zs),hm _ (by grind) (by grind),by grind,by grind⟩
    · have hgood := pair_step_good p hp z hz0
      obtain ⟨w,hw,x,hx,hxl,hxu⟩ := ih hz1 (step [p.1,p.2] z) hgood
      obtain ⟨v,hv,h,hh,hle,he⟩ := step_spec [p.1,p.2] z w hw
      have hvs : v ∈ S := by
        simp at hv
        rcases hv with he|he
        · simpa [he] using hp1
        · simpa [he] using hp2
      have hcast : (w:Rat) = 6*((v:Rat)-(h:Rat))+(z:Rat) := by
        have hn : w+6*h=6*v+z := by omega
        have hr : (w:Rat)+6*(h:Rat)=6*(v:Rat)+(z:Rat) := by exact_mod_cast hn
        grind
      refine ⟨v,hvs,(h:Rat)+x/6,hc h hh x hx,?_,?_⟩ <;> simp only [frac,err] <;> grind

-- Translate the residual approximation back to the large central interval.
theorem central_prefix (P : Rat → Prop) (h0 : P 0)
    (hm : ∀ x : Rat, 69 ≤ x → x ≤ 135 → P x)
    (hc : ∀ h ∈ shifts, ∀ x : Rat, P x → P ((h:Rat)+x/6))
    (i : Nat) (hi : 414 ≤ i ∧ i < 810)
    (zs : List Nat) (hz : ∀ z ∈ zs, z < 6) :
    ∃ d ∈ middleDigits, ∃ p : Rat, P p ∧
      (i:Rat)+frac zs-err zs ≤ (d:Rat)+p ∧ (d:Rat)+p ≤ (i:Rat)+frac zs+err zs := by
  obtain ⟨v,hv,p,hp,hpl,hpu⟩ := approximate P h0 hm hc zs hz (initial i) (init_good i hi)
  obtain ⟨d,hd,hle,he⟩ := initial_spec i v hv
  have hcast : (v:Rat) = (i:Rat)-(d:Rat) := by
    have hn : v+d=i := by omega
    have hr : (v:Rat)+(d:Rat)=(i:Rat) := by exact_mod_cast hn
    grind
  exact ⟨d,hd,p,hp,by grind,by grind⟩

-- Literal fast-convergence and geometric constants in the rescaled model.
theorem constants : (810:Rat) > 210+204 ∧ (210:Rat) > 204 ∧
    (810+210+204:Rat)/6=204 ∧ (210+204:Rat)/6=69 ∧
    (810:Rat)/6=135 ∧ (210:Rat)/6=35 ∧
    (810+210:Rat)/6=170 ∧ (465:Rat)/6<210 := by grind

def shape (P : Rat → Prop) (x : Rat) : Prop :=
  P x ∨ P (x-210) ∨ (414 ≤ x ∧ x ≤ 810) ∨ P (x-810) ∨ P (x-1020)

def bounded (P : Rat → Prop) : Prop := ∀ x, P x → 0 ≤ x ∧ x ≤ 204
def sides (P : Rat → Prop) : Prop := ∀ x, 0 ≤ x → x ≤ 69 → (P x ↔ P (x+135))

theorem digits_class (d : Nat) (hd : d ∈ digits) :
    d=0 ∨ d=210 ∨ d=345 ∨ d=465 ∨ d=555 ∨ d=675 ∨ d=810 ∨ d=1020 := by
  simpa [digits] using hd

theorem upper_inclusion (P : Rat → Prop) (hb : bounded P) (hs : sides P)
    (x : Rat) (hx : ∃ d ∈ subsums [210,345,465], P (x-(d:Rat))) : shape P x := by
  obtain ⟨d,hd,hp⟩ := hx
  rcases digits_class d ((digit_membership d).mp hd) with he|he|he|he|he|he|he|he
  · subst d
    have he : x-(0:Nat)=x := by grind
    exact Or.inl (he ▸ hp)
  · subst d
    exact Or.inr (Or.inl hp)
  · subst d
    have hb' := hb _ hp
    by_cases h : x ≤ 414
    · have hp' := (hs (x-345) (by grind) (by grind)).mp hp
      have he : x-345+135=x-210 := by grind
      rw [he] at hp'
      exact Or.inr (Or.inl hp')
    · exact Or.inr (Or.inr (Or.inl (by grind)))
  · subst d; have hb' := hb _ hp
    exact Or.inr (Or.inr (Or.inl (by grind)))
  · subst d; have hb' := hb _ hp
    exact Or.inr (Or.inr (Or.inl (by grind)))
  · subst d
    have hb' := hb _ hp
    by_cases h : 810 ≤ x
    · have he : x-810+135=x-675 := by grind
      have hp' := (hs (x-810) (by grind) (by grind)).mpr (by rwa [he])
      exact Or.inr (Or.inr (Or.inr (Or.inl hp')))
    · exact Or.inr (Or.inr (Or.inl (by grind)))
  · subst d
    exact Or.inr (Or.inr (Or.inr (Or.inl hp)))
  · subst d
    exact Or.inr (Or.inr (Or.inr (Or.inr hp)))

theorem middle_digit_subset (d : Nat) (hd : d ∈ middleDigits) : d ∈ subsums [210,345,465] := by
  rw [digit_membership]
  simp [middleDigits] at hd
  simp [digits]
  omega

-- The exact recursive approximation is already in the true three-weight digit set.
theorem central_prefix_actual_digits (P : Rat → Prop) (h0 : P 0)
    (hm : ∀ x : Rat, 69 ≤ x → x ≤ 135 → P x)
    (hc : ∀ h ∈ shifts, ∀ x : Rat, P x → P ((h:Rat)+x/6))
    (i : Nat) (hi : 414 ≤ i ∧ i < 810)
    (zs : List Nat) (hz : ∀ z ∈ zs, z < 6) :
    ∃ d ∈ subsums [210,345,465], ∃ p : Rat, P p ∧
      (i:Rat)+frac zs-err zs ≤ (d:Rat)+p ∧ (d:Rat)+p ≤ (i:Rat)+frac zs+err zs := by
  obtain ⟨d,hd,p,hp,hpl,hpu⟩ := central_prefix P h0 hm hc i hi zs hz
  exact ⟨d,middle_digit_subset d hd,p,hp,hpl,hpu⟩

end AdjointThree68

#print axioms AdjointThree68.initial_certificate
#print axioms AdjointThree68.step_certificate
#print axioms AdjointThree68.bounded_certificate
#print axioms AdjointThree68.digit_membership

#print axioms AdjointThree68.good_spec
#print axioms AdjointThree68.step_spec
#print axioms AdjointThree68.frac_bounds
#print axioms AdjointThree68.approximate
#print axioms AdjointThree68.central_prefix

#print axioms AdjointThree68.constants
#print axioms AdjointThree68.upper_inclusion
#print axioms AdjointThree68.central_prefix_actual_digits
