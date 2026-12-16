import BiasedPeeling15

namespace DiscountedHierarchy15
open LocalPeeling15 BiasedPeeling15

-- A wire may lose weight: the crossing of its parent is prepaid.
structure WireCharge where
  weight : Rat
  crosses : Bool
  children : Nat

def parentCharge (e : WireCharge) : Rat := if e.crosses then e.weight else 0
def childCharge (e : WireCharge) : Rat := if e.crosses then e.weight * (e.children : Rat) else 0
def nextWeight (b C : Rat) (e : WireCharge) : Rat :=
  if e.crosses then e.weight * (b + (e.children : Rat)) / (b+C) else e.weight

def totalMass (es : List WireCharge) : Rat := (es.map WireCharge.weight).sum
def parentMass (es : List WireCharge) : Rat := (es.map parentCharge).sum
def childMass (es : List WireCharge) : Rat := (es.map childCharge).sum
def nextMass (b C : Rat) (es : List WireCharge) : Rat := (es.map (nextWeight b C)).sum

theorem single_discount (b C : Rat) (e : WireCharge) (hn : b+C ≠ 0) :
    nextWeight b C e * (b+C) =
      e.weight * (b+C) + childCharge e - C * parentCharge e := by
  cases h : e.crosses <;> simp [nextWeight,childCharge,parentCharge,h]
  · grind
  · rw [Rat.div_mul_cancel hn]
    grind

theorem total_discount (b C : Rat) (es : List WireCharge) (hn : b+C ≠ 0) :
    nextMass b C es * (b+C) =
      totalMass es * (b+C) + childMass es - C * parentMass es := by
  induction es with
  | nil => simp [nextMass,totalMass,parentMass,childMass]; grind
  | cons e es ih =>
    simp only [nextMass,totalMass,parentMass,childMass,List.map_cons,List.sum_cons] at ih ⊢
    have he := single_discount b C e hn
    grind

-- Cancellation is exact, independent of the order of the parent cells.
theorem compensated_step (b C E : Rat) (es : List WireCharge) (hn : b+C ≠ 0)
    (hcut : childMass es ≤ C * parentMass es + E) :
    nextMass b C es * (b+C) ≤ totalMass es * (b+C) + E := by
  rw [total_discount b C es hn]
  grind

theorem positive_update (b C : Rat) (e : WireCharge) (hb : 0 < b) (hC : 0 ≤ C)
    (hw : 0 < e.weight) : 0 < nextWeight b C e := by
  cases h : e.crosses <;> simp [nextWeight,h]
  · exact hw
  · have hn : (0:Rat) ≤ (e.children : Rat) := by grind
    have hb' : 0 < b+(e.children:Rat) := by grind
    have hp : 0 < b+C := by grind
    rw [Rat.div_def]
    exact Rat.mul_pos (Rat.mul_pos hw hb') (Rat.inv_pos.mpr hp)

-- Sum of disjoint-cell weighted intersection masses gives a cheap next cell.
theorem sum_ge_of_all (xs : List Rat) (z : Rat) (h : ∀ x ∈ xs, z ≤ x) :
    (xs.length : Rat) * z ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons,List.sum_cons,Rat.natCast_add,Rat.natCast_ofNat]
    grind

theorem cheap_cell (xs : List Rat) (hne : xs ≠ []) (z : Rat)
    (hs : xs.sum ≤ (xs.length : Rat)*z) : ∃ x ∈ xs, x ≤ z := by
  cases xs with
  | nil => contradiction
  | cons a xs =>
    by_cases ha : a ≤ z
    · exact ⟨a,by simp,ha⟩
    by_cases hx : ∃ x ∈ xs, x ≤ z
    · obtain ⟨x,hm,hl⟩ := hx
      exact ⟨x,by simp [hm],hl⟩
    have hall : ∀ x ∈ xs, z ≤ x := by
      intro x hm
      rcases Rat.le_total (a:=z) (b:=x) with h | h
      · exact h
      · exact False.elim (hx ⟨x,hm,h⟩)
    have hsum := sum_ge_of_all xs z hall
    simp only [List.sum_cons,List.length_cons,Rat.natCast_add,Rat.natCast_ofNat] at hs
    grind

-- Per-parent occupancy plus vertical point cuts preserves the global node cap.
theorem layer_count (b k parents base extra children : Nat)
    (hp : parents ≤ 2*b^k) (hb : 2*base ≤ b*parents)
    (he : extra ≤ b^(k+1)) (hc : children ≤ base+extra) : children ≤ 2*b^(k+1) := by
  have h := Nat.mul_le_mul_left b hp
  rw [Nat.pow_succ]
  rw [Nat.pow_succ, Nat.mul_comm (b^k) b] at he
  rw [Nat.mul_comm (b^k) b]
  have heq : b*(2*b^k)=2*(b*b^k) := by ac_rfl
  rw [heq] at h
  omega

-- Specialization of the fully formal exact-pair transfer: no aspect factor.
theorem min_type_local_partition {M : Matrix} {A : List Nat} {C : Nat} (hc : 0 < C)
    (oracle : ∀ (B : List Nat) (h : Nat), B.length ≤ 8^h →
      RowMaxColAvg M A B (C*2^h) (C*2^h)) :
    ∀ (h : Nat) (B : List Nat), B.length ≤ 8^h →
      HasPart M A B (128*(C*2^h)) := by
  have hm : MeasureShrinks List.length := by
    constructor
    · intro B; omega
    · intro B B' h; omega
  exact small_peel hc List.length hm oracle

#print axioms single_discount
#print axioms total_discount
#print axioms compensated_step
#print axioms positive_update
#print axioms cheap_cell
#print axioms layer_count
#print axioms min_type_local_partition

end DiscountedHierarchy15
