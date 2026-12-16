import Std

/- Supporting lemmas for the monochromatic-active-repeat sharp-diameter
   theorem. Counts below are literal List.count on color lists. The
   graph decomposition and actual exchange path remain analytic. -/
namespace MonochromeRepeats28

theorem residual_pair (r m u v a b : Nat)
    (hr : m+1 ≤ r) (hc : a+b ≤ r-(m+1))
    (hu : a ≤ u) (hv : b ≤ v) (hs : r+1 ≤ u+v) :
    m+2 ≤ (u-a)+(v-b) := by omega

theorem one_low (m u v : Nat) (hm : 1 ≤ m) (hp : m+2 ≤ u+v) :
    ¬ (u=1 ∧ v=1) := by omega

theorem anchor_capacity (u a m : Nat) (h : a+m < u) :
    m+1 ≤ u-a := by omega

theorem ordinary_mobile (cap : Nat → Nat) (K : List Nat) (C x m : Nat)
    (hC : K.count C + m+1 ≤ cap C)
    (hpos : ∀ D, K.count D < cap D) :
    ∀ D, (K ++ List.replicate m C ++ [x]).count D ≤ cap D := by
  intro D
  simp only [List.count_append, List.count_replicate, List.count_cons,
    List.count_nil, Nat.zero_add, beq_iff_eq]
  by_cases h : C = D
  · subst D
    by_cases hx : x=C <;> simp [hx] <;> omega
  · have hd := hpos D
    simp only [h, ite_false, Nat.add_zero]
    split <;> omega

theorem block_mobile (cap : Nat → Nat) (K : List Nat) (C x y m : Nat)
    (hm : 1 ≤ m) (hC : K.count C + m+1 ≤ cap C)
    (hpos : ∀ D, K.count D < cap D)
    (hbad : ∀ D, cap D-K.count D=1 → ¬ (x=D ∧ y=D)) :
    ∀ D, (K ++ List.replicate (m-1) C ++ [x,y]).count D ≤ cap D := by
  intro D
  simp only [List.count_append, List.count_replicate, List.count_cons,
    List.count_nil, Nat.zero_add, beq_iff_eq]
  by_cases h : C=D
  · subst D
    by_cases hx : x=C <;> by_cases hy : y=C <;> simp [hx,hy] <;> omega
  · have hp := hpos D
    simp only [h, ite_false, Nat.add_zero]
    by_cases hx : x=D <;> by_cases hy : y=D
    · simp [hx,hy]
      have hn : cap D-K.count D ≠ 1 := fun he => hbad D he ⟨hx,hy⟩
      omega
    · simp [hx,hy]; omega
    · simp [hx,hy]; omega
    · simp [hx,hy]; omega

def Repeated (present : Nat → Nat → Prop) (a : Nat) : Prop :=
  ∃ i j, i ≠ j ∧ present i a ∧ present j a

theorem donor_absent (present : Nat → Nat → Prop) (active : Nat → Prop)
    (color : Nat → Nat) (p i j q y : Nat)
    (hp : p ≠ i) (hj : i ≠ j)
    (hqp : present p q) (hqi : present i q) (hyj : present j y)
    (haq : active q) (hay : active y) (hc : color q ≠ color y)
    (hmono : ∀ a b, present i a → present i b → active a → active b →
      Repeated present a → Repeated present b → color a = color b) :
    ¬ present i y := by
  intro hyi
  exact hc (hmono q y hqi hyi haq hay ⟨p,i,hp,hqp,hqi⟩ ⟨i,j,hj,hyi,hyj⟩)

def Endpoint (X removed inserted : Nat → Prop) (a : Nat) : Prop :=
  (X a ∧ ¬ removed a) ∨ inserted a

theorem endpoint_in_union (X Y removed inserted : Nat → Prop)
    (hin : ∀ a, inserted a → Y a) (a : Nat) :
    Endpoint X removed inserted a → X a ∨ Y a := by
  intro h;rcases h with h | h
  · exact Or.inl h.1
  · exact Or.inr (hin a h)

theorem reorder_membership (X removed inserted : Nat → Prop)
    (a b : Nat) (ha : X a) (hnot : ¬ removed a)
    (hb : ¬ X b) (hbnot : ¬ inserted b) :
    Endpoint X removed inserted a ∧ ¬ Endpoint X removed inserted b := by
  constructor
  · exact Or.inl ⟨ha,hnot⟩
  · intro h;rcases h with h | h
    · exact hb h.1
    · exact hbnot h

theorem safe_band (r u v h other : Nat) (hs : r+1 ≤ u+v)
    (hl : u ≤ h+1) (hn : h+other ≤ r) : other ≤ v := by omega

theorem lower_band_universal (r u v h other : Nat)
    (hs : r+1 ≤ u+v) (hh : h+1=u) (hn : h+other+1 ≤ r) :
    other < v := by omega

theorem widened_band (r u v h other : Nat)
    (hs : r+1 ≤ u+v) (hh : h+2=u) (hn : h+other+1 ≤ r) :
    other ≤ v := by omega

theorem shortcut_budget (s j l : Nat) (hj : 1 ≤ j) (hjl : j ≤ l)
    (hl : l+2 ≤ s) : (l-j+1)+(s-(l-j+1)-1)=s-1 := by omega

theorem boundary_usable (A Z : Nat) (h : A ≠ Z)
    (p q : Prop) (mono : p → q → A=Z) : ¬ (p ∧ q) := by
  intro h2;exact h (mono h2.1 h2.2)

theorem dynamic_savings (r T g ci gi qi : Nat)
    (hc : ci ≤ T) (hg : gi ≤ g) (hs : ci+gi+qi=r) :
    r ≤ T+g+qi := by omega

theorem separated_savings (r T u v ci cj pi pj : Nat)
    (ht : ci+cj ≤ T) (hu : ci+pi=u) (hv : cj+pj=v)
    (hs : r+1 ≤ u+v) : r+1 ≤ T+pi+pj := by omega

theorem global_budget (r k W T saved : Nat) (hw : W+T=r*k)
    (ht : r ≤ T+saved) (_hk : 1 ≤ k) : W-saved ≤ r*(k-1) := by
  rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  omega

#print axioms residual_pair
#print axioms one_low
#print axioms anchor_capacity
#print axioms ordinary_mobile
#print axioms block_mobile
#print axioms donor_absent
#print axioms endpoint_in_union
#print axioms reorder_membership
#print axioms safe_band
#print axioms lower_band_universal
#print axioms widened_band
#print axioms shortcut_budget
#print axioms boundary_usable
#print axioms dynamic_savings
#print axioms separated_savings
#print axioms global_budget
end MonochromeRepeats28
