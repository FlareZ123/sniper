import Std

namespace SimplicialThree105

-- The ten heavy types on each of two sides have all 3-subsets and all
-- 2-subsets of four auxiliary labels.  Masks below are their memberships.
def membership (i : Nat) : Nat :=
  ([14, 13, 11, 7, 3, 5, 9, 6, 10, 12] : List Nat)[i]?.getD 0

def indices := List.range 10

def side (a : Nat) := indices.filter (fun i => a.testBit i)

-- If two types from side A and one type j from side B occur in an
-- independent set, they must have a common auxiliary label. The repeated
-- pair i=k also checks mixed two-type obstructions.
def eligible (a j : Nat) : Bool :=
  (side a).all fun i => (side a).all fun k =>
    membership i &&& membership k &&& membership j != 0

def cap (a : Nat) : Nat :=
  (side a).length + (indices.filter (eligible a)).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cap_table : (List.range 1024).all (fun a => cap a <= 12) = true := by decide

theorem cap_bound (a : Nat) (ha : a < 1024) : cap a <= 12 := by
  have h := List.all_eq_true.mp cap_table a (List.mem_range.mpr ha)
  exact of_decide_eq_true h

theorem filter_length_mono {α : Type} (l : List α) (p q : α → Bool)
    (h : ∀ x ∈ l, p x = true → q x = true) :
    (l.filter p).length ≤ (l.filter q).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hl := ih (fun x hx hp => h x (by simp [hx]) hp)
    cases hp : p a <;> cases hq : q a
    · simpa [hp,hq] using hl
    · simp [hp,hq]; omega
    · have hbad := h a (by simp) hp
      simp [hq] at hbad
    · simpa [hp,hq] using hl

theorem compatible_bound (a b : Nat) (ha : a < 1024)
    (h : ∀ j ∈ side b, eligible a j = true) :
    (side a).length + (side b).length <= 12 := by
  have hh : (side b).length <= (indices.filter (eligible a)).length := by
    unfold side
    exact filter_length_mono indices _ _ (fun j hj hb => h j (by simp [side, hj, hb]))
  have := cap_bound a ha
  unfold cap at this
  omega

-- Each side has four pin types followed by ten heavy types.
def typeMask (s : Bool) (i : Nat) : Nat :=
  (if s then 1 else 2) |||
  (if i < 4 then 1 <<< (i+2) else membership (i-4) <<< 2)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem pin_opposite_empty : ∀ (s : Bool) (i j : Fin 4) (k : Fin 14),
    i ≠ j → typeMask s i.val &&& typeMask s j.val &&& typeMask (!s) k.val = 0 := by decide

-- A proper active profile has a nonempty common membership whenever
-- three active types (possibly repeated, to cover pairs) use one color.
def ProfileOK (active : Bool → Nat → Fin 3 → Prop) : Prop :=
  ∀ s1 s2 s3 i j k c, i < 14 → j < 14 → k < 14 →
    active s1 i c → active s2 j c → active s3 k c →
    typeMask s1 i &&& typeMask s2 j &&& typeMask s3 k ≠ 0

theorem repeated_color : ∀ a b c d : Fin 3,
    a=b ∨ a=c ∨ a=d ∨ b=c ∨ b=d ∨ c=d := by decide

theorem pin_repeat (p : Fin 4 → Fin 3) : ∃ i j : Fin 4, i ≠ j ∧ p i = p j := by
  rcases repeated_color (p 0) (p 1) (p 2) (p 3) with h|h|h|h|h|h
  · exact ⟨0,1,by decide,h⟩
  · exact ⟨0,2,by decide,h⟩
  · exact ⟨0,3,by decide,h⟩
  · exact ⟨1,2,by decide,h⟩
  · exact ⟨1,3,by decide,h⟩
  · exact ⟨2,3,by decide,h⟩

theorem confinement (active : Bool → Nat → Fin 3 → Prop)
    (ok : ProfileOK active) (s : Bool)
    (covered : ∀ i : Fin 4, ∃ c, active s i.val c) :
    ∃ c : Fin 3, (∃ i : Fin 4, active s i.val c) ∧
      ∀ k : Fin 14, ¬ active (!s) k.val c := by
  classical
  let p : Fin 4 → Fin 3 := fun i => Classical.choose (covered i)
  have hp (i : Fin 4) : active s i.val (p i) := Classical.choose_spec (covered i)
  obtain ⟨i,j,hij,heq⟩ := pin_repeat p
  refine ⟨p i, ⟨i,hp i⟩, ?_⟩
  intro k hk
  have h := ok s s (!s) i.val j.val k.val (p i) (by omega) (by omega) k.isLt (hp i) (heq ▸ hp j) hk
  exact h (pin_opposite_empty s i j k hij)

theorem two_confined (active : Bool → Nat → Fin 3 → Prop)
    (ok : ProfileOK active)
    (covered : ∀ s : Bool, ∀ i : Fin 4, ∃ c, active s i.val c) :
    ∃ a b : Fin 3, a ≠ b ∧
      (∀ k : Fin 14, ¬ active false k.val a) ∧
      (∀ k : Fin 14, ¬ active true k.val b) := by
  obtain ⟨a, ⟨i,hi⟩,ha⟩ := confinement active ok true (covered true)
  obtain ⟨b, ⟨j,hj⟩,hb⟩ := confinement active ok false (covered false)
  refine ⟨a,b,?_,ha,hb⟩
  intro heq
  exact hb ⟨i.val,by omega⟩ (heq ▸ hi)

-- Three-color growth has base 2^12; the four-color lower bound has
-- base 3^8 * 2^12. The squared three-color base is strictly smaller.
theorem strict_exponential_gap : (2^12 : Nat)^2 < 3^8 * 2^12 := by decide

-- Explicit witness t=1024*m^2, m=3(d-2)+1.  The polynomial prefactor
-- in the squared three-color bound is smaller than 2^(t/2).
theorem half_decay : (2 : Nat) * (2^12)^2 < (3^8)^2 := by decide

theorem exponent_budget (m : Nat) (hm : 4 ≤ m) :
    2*(84+16*m+20*m+20*(m-1)*(12+2*m)) < 512*(m*m) := by
  have hm2 : 16 ≤ m*m := Nat.mul_le_mul hm hm
  have h4 : 4*m ≤ m*m := Nat.mul_le_mul_right m hm
  have h1 : 84 ≤ 6*(m*m) := by omega
  have h2 : 36*m ≤ 9*(m*m) := by omega
  have h3 : 20*(m-1)*(12+2*m) ≤ 100*(m*m) := by
    calc
      20*(m-1)*(12+2*m) ≤ 20*m*(5*m) :=
        Nat.mul_le_mul (Nat.mul_le_mul_left 20 (by omega)) (by omega)
      _ = (20*5)*(m*m) := by ac_rfl
      _ = 100*(m*m) := by rfl
  omega

#print axioms cap_table
#print axioms cap_bound
#print axioms compatible_bound
#print axioms pin_opposite_empty
#print axioms confinement
#print axioms two_confined
#print axioms strict_exponential_gap
#print axioms half_decay
#print axioms exponent_budget

end SimplicialThree105
