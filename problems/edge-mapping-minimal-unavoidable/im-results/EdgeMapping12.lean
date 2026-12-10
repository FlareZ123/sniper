import Std

set_option linter.unusedSectionVars false

namespace EdgeMapping12

variable {E : Type} [DecidableEq E]

/-- Edge lists represent the edge sets of copies, without any restriction to induced copies. -/
def Hit (f : E → E) (C : List E) : Prop := ∃ e ∈ C, f e ∈ C

def FixedFree (f : E → E) : Prop := ∀ e, f e ≠ e

def Fresh (C : List E) (Cs : List (List E)) : Prop :=
  ∀ a b, a ∈ C → b ∈ C → a ∈ Cs.flatten → b ∈ Cs.flatten → a = b

def Three (C : List E) : Prop := ∃ a b c, a ∈ C ∧ b ∈ C ∧ c ∈ C ∧
  a ≠ b ∧ a ≠ c ∧ b ≠ c

/-- The order is reversed: the head is the last copy attached to an incidence forest. -/
inductive Forest : List (List E) → Prop
  | nil : Forest []
  | cons {C Cs} : Three C → Fresh C Cs → Forest Cs → Forest (C :: Cs)

 theorem fresh_pair {C : List E} {Cs : List (List E)} (h3 : Three C) (hF : Fresh C Cs) :
    ∃ a b, a ∈ C ∧ b ∈ C ∧ a ≠ b ∧ a ∉ Cs.flatten ∧ b ∉ Cs.flatten := by
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := h3
  by_cases aold : a ∈ Cs.flatten
  · refine ⟨b,c,hb,hc,hbc,?_,?_⟩
    · intro bold
      exact hab (hF a b ha hb aold bold)
    · intro cold
      exact hac (hF a c ha hc aold cold)
  · by_cases bold : b ∈ Cs.flatten
    · refine ⟨a,c,ha,hc,hac,aold,?_⟩
      intro cold
      exact hbc (hF b c hb hc bold cold)
    · exact ⟨a,b,ha,hb,hab,aold,bold⟩

 def swapOverride (f : E → E) (a b : E) (e : E) : E :=
  if e = a then b else if e = b then a else f e

 theorem swap_fixedFree {f : E → E} {a b : E} (hf : FixedFree f) (hab : a ≠ b) :
    FixedFree (swapOverride f a b) := by
  intro e
  by_cases ha : e = a
  · subst e; simp [swapOverride, Ne.symm hab]
  · by_cases hb : e = b
    · subst e; simp [swapOverride, ha, hab]
    · simpa [swapOverride, ha, hb] using hf e

 theorem swap_hits {f : E → E} {a b : E} {C : List E} (ha : a ∈ C) (hb : b ∈ C) :
    Hit (swapOverride f a b) C := by
  exact ⟨a,ha,by simpa [swapOverride] using hb⟩

 theorem swap_preserves {f : E → E} {a b : E} {C : List E}
    (ha : a ∉ C) (hb : b ∉ C) (h : Hit f C) : Hit (swapOverride f a b) C := by
  obtain ⟨e,he,hfe⟩ := h
  have hna : e ≠ a := fun h => ha (h ▸ he)
  have hnb : e ≠ b := fun h => hb (h ▸ he)
  exact ⟨e,he,by simpa [swapOverride,hna,hnb] using hfe⟩

/-- A nontrivial host has a total fixed-point-free map. -/
 theorem base_map (u v : E) (huv : u ≠ v) : ∃ f : E → E, FixedFree f := by
  refine ⟨fun e => if e = u then v else u,?_⟩
  intro e
  by_cases h : e = u
  · subst e; simp [Ne.symm huv]
  · simp [h, Ne.symm h]

/-- The new combinatorial bridge: an incidence-forest order of copies with three distinct
edges each admits one common fixed-point-free map hitting *every* copy. -/
 theorem forest_map {Cs : List (List E)} (h : Forest Cs) (u v : E) (huv : u ≠ v) :
    ∃ f : E → E, FixedFree f ∧ ∀ C ∈ Cs, Hit f C := by
  induction h with
  | nil =>
    obtain ⟨f,hf⟩ := base_map u v huv
    exact ⟨f,hf,by simp⟩
  | @cons C Cs h3 hF _ ih =>
    obtain ⟨f,hf,hall⟩ := ih
    obtain ⟨a,b,ha,hb,hab,han,hbn⟩ := fresh_pair h3 hF
    refine ⟨swapOverride f a b,swap_fixedFree hf hab,?_⟩
    intro D hD
    rcases List.mem_cons.mp hD with rfl | hD
    · exact swap_hits ha hb
    · have hna : a ∉ D := fun h => han (List.mem_flatten.mpr ⟨D,hD,h⟩)
      have hnb : b ∉ D := fun h => hbn (List.mem_flatten.mpr ⟨D,hD,h⟩)
      exact swap_preserves hna hnb (hall D hD)

/-- Inclusion of a dense core transfers a hit to the original target copy. -/
 theorem hit_mono {f : E → E} {C D : List E} (h : Hit f C)
    (hsub : ∀ e ∈ C, e ∈ D) : Hit f D := by
  obtain ⟨e,he,hfe⟩ := h
  exact ⟨e,hsub e he,hsub (f e) hfe⟩

/-- Every target copy contains a core copy: hence a common avoiding map exists. -/
 theorem core_avoiding_map {Cs Ds : List (List E)} (h : Forest Cs) (u v : E) (huv : u ≠ v)
    (hcore : ∀ D ∈ Ds, ∃ C ∈ Cs, ∀ e ∈ C, e ∈ D) :
    ∃ f : E → E, FixedFree f ∧ ∀ D ∈ Ds, Hit f D := by
  obtain ⟨f,hf,hall⟩ := forest_map h u v huv
  refine ⟨f,hf,?_⟩
  intro D hD
  obtain ⟨C,hC,hsub⟩ := hcore D hD
  exact hit_mono (hall C hC) hsub

/-- Cross-multiplied density increase for two overlapping strictly balanced copies. -/
theorem overlap_density (p q v e i j : Int)
    (balance : q * (e-1) = p * (v-2))
    (inter : q * (j-1) < p * (i-2)) :
    p * (2*v-i-2) < q * (2*e-j-1) := by
  have h1 : q * (2*e-j-1) = 2 * (q*(e-1)) - q*(j-1) := by
    rw [show 2*e-j-1 = 2*(e-1)-(j-1) by omega, Int.mul_sub]
    rw [Int.mul_left_comm q 2]
  have h2 : p * (2*v-i-2) = 2 * (p*(v-2)) - p*(i-2) := by
    rw [show 2*v-i-2 = 2*(v-2)-(i-2) by omega, Int.mul_sub]
    rw [Int.mul_left_comm p 2]
  rw [h1,h2,balance]
  omega

/-- The extra vertex saving in a cyclic union raises 2-density strictly. -/
theorem cycle_density (p q v e k w : Int)
    (hpos : 0 ≤ p) (hpq : q < p)
    (balance : q*(e-1) = p*(v-2)) (hcount : w ≤ k*(v-2)+1) :
    p*(w-2) < q*(k*(e-1)-1) := by
  have h1 : q*(k*(e-1)-1) = p*(k*(v-2))-q := by
    rw [Int.mul_sub, Int.mul_one, Int.mul_left_comm q k, balance, Int.mul_left_comm k p]
  have h2 : p*(w-2) ≤ p*(k*(v-2)-1) :=
    Int.mul_le_mul_of_nonneg_left (by omega) hpos
  have h3 : p*(k*(v-2)-1) = p*(k*(v-2))-p := by simp [Int.mul_sub]
  rw [h3] at h2
  rw [h1]
  omega

/-- Density does not increase when induced subgraphs meet on at most one edge. -/
theorem glue_density (p q v1 v2 e1 e2 t z : Int)
    (h1 : q*(e1-1) ≤ p*(v1-2)) (h2 : q*(e2-1) ≤ p*(v2-2))
    (h3 : q*(1-z) ≤ p*(2-t)) :
    q*(e1+e2-z-1) ≤ p*(v1+v2-t-2) := by
  rw [show e1+e2-z-1 = (e1-1)+(e2-1)+(1-z) by omega,
      show v1+v2-t-2 = (v1-2)+(v2-2)+(2-t) by omega]
  simp only [Int.mul_add]
  omega

def Free (f : E → E) (C : List E) : Prop := ∀ e ∈ C, f e ∉ C

def Unavoidable (Cs : List (List E)) : Prop :=
  ∀ f : E → E, FixedFree f → ∃ C ∈ Cs, Free f C

def RamseyThree (Cs : List (List E)) : Prop :=
  ∀ col : E → Fin 3, ∃ C ∈ Cs, ∀ e ∈ C, ∀ d ∈ C, col e = col d

/-- Ramsey property plus conflict-graph colouring implies unavoidability for arbitrary maps,
not just involutions or injective maps. -/
 theorem ramsey_unavoidable {Cs : List (List E)} (hR : RamseyThree Cs)
    (hcolor : ∀ f : E → E, FixedFree f → ∃ col : E → Fin 3, ∀ e, col e ≠ col (f e)) :
    Unavoidable Cs := by
  intro f hf
  obtain ⟨col,hc⟩ := hcolor f hf
  obtain ⟨C,hC,hm⟩ := hR col
  refine ⟨C,hC,?_⟩
  intro e he hfe
  exact hc e (hm e he (f e) hfe)

/-- The local mapping excludes unavoidability in the exact quantifier order. -/
 theorem forest_not_unavoidable {Cs Ds : List (List E)} (h : Forest Cs) (u v : E)
    (huv : u ≠ v) (hcore : ∀ D ∈ Ds, ∃ C ∈ Cs, ∀ e ∈ C, e ∈ D) :
    ¬ Unavoidable Ds := by
  obtain ⟨f,hf,hhit⟩ := core_avoiding_map h u v huv hcore
  intro hU
  obtain ⟨D,hD,hfree⟩ := hU f hf
  obtain ⟨e,he,hfe⟩ := hhit D hD
  exact hfree e he hfe

end EdgeMapping12

#print axioms EdgeMapping12.fresh_pair
#print axioms EdgeMapping12.forest_map
#print axioms EdgeMapping12.core_avoiding_map
#print axioms EdgeMapping12.overlap_density
#print axioms EdgeMapping12.cycle_density
#print axioms EdgeMapping12.glue_density
#print axioms EdgeMapping12.ramsey_unavoidable
#print axioms EdgeMapping12.forest_not_unavoidable
