import Std

namespace SameLaneEqual8

-- Words in this file are HIGH-to-low, the reverse of the manuscript's
-- low-to-high convention. A length-preserving overflow sets the high digit
-- to one, and can never involve a one thereafter.
inductive Step (K : Nat) : List Nat → List Nat → Prop
| head (b a : Nat) (r : List Nat) (hb : b<K) (ha : a<K) (h : K<a+b) :
    Step K (b::a::r) (1::(a+b-K)::r)
| tail (b : Nat) {w v : List Nat} : Step K w v → Step K (b::w) (b::v)

inductive Path (K : Nat) : List Nat → List Nat → Prop
| refl (w) : Path K w w
| step {w x v} : Step K w x → Path K x v → Path K w v

inductive Scan (K : Nat) : List Nat → List Nat → Prop
| nil : Scan K [] []
| same (b : Nat) {w v} : Scan K w v → Scan K (b::w) (b::v)
| carry (b a : Nat) {r v : List Nat} (hb : b<K) (ha : a<K) (h : K<a+b) :
    Scan K ((a+b-K)::r) v → Scan K (b::a::r) (1::v)

theorem path_tail (K b : Nat) {w v : List Nat} (h : Path K w v) : Path K (b::w) (b::v) := by
  induction h with
  | refl w => exact .refl _
  | step hs hp ih => exact .step (.tail b hs) ih

theorem scan_sound (K : Nat) {w v : List Nat} (h : Scan K w v) : Path K w v := by
  induction h with
  | nil => exact .refl _
  | same b hs ih => exact path_tail K b ih
  | carry b a hb ha h hs ih => exact .step (.head b a _ hb ha h) (path_tail K 1 ih)

theorem scan_refl (K : Nat) (w : List Nat) : Scan K w w := by
  induction w with
  | nil => exact .nil
  | cons b w ih => exact .same b ih

-- Inverse closure: any overflow step can be absorbed into the unique
-- high-to-low greedy scan. The only possible interference would require
-- another overflow involving a newly created one, which is impossible.
theorem scan_pre_step (K : Nat) {w x v : List Nat} (h : Scan K x v)
    (hs : Step K w x) : Scan K w v := by
  induction h generalizing w with
  | nil => cases hs
  | same b h ih =>
    cases hs with
    | head c a r hc ha hca => exact .carry c a hc ha hca h
    | tail _ hs => exact .same _ (ih hs)
  | carry b a hb ha hab h ih =>
    cases hs with
    | head c d r hc hd hcd => omega
    | tail _ hs =>
      cases hs with
      | head c d r hc hd hcd => omega
      | tail _ hs =>
        exact .carry b a hb ha hab (ih (.tail (a+b-K) hs))

theorem path_scan (K : Nat) {w v : List Nat} (h : Path K w v) : Scan K w v := by
  induction h with
  | refl w => exact scan_refl K w
  | step hs hp ih => exact scan_pre_step K ih hs

theorem path_iff_scan (K : Nat) (w v : List Nat) : Path K w v ↔ Scan K w v :=
  ⟨path_scan K,scan_sound K⟩

-- Executable high-to-low decision. The recursion drops one digit per step,
-- including the carry case where the new head is a remainder.
def decideScan (K : Nat) (w v : List Nat) : Bool :=
  match w,v with
  | [],[] => true
  | b::w',c::v' =>
    if b=c then decideScan K w' v'
    else match w' with
    | [] => false
    | a::r =>
      if c=1 ∧ b<K ∧ a<K ∧ K<a+b then decideScan K ((a+b-K)::r) v'
      else false
  | _,_ => false
termination_by w.length

theorem decideScan_iff (K : Nat) (w v : List Nat) : decideScan K w v = true ↔ Scan K w v := by
  induction v generalizing w with
  | nil =>
    cases w with
    | nil => exact ⟨fun _ => .nil,fun _ => decideScan.eq_1 K⟩
    | cons b w =>
      rw [decideScan.eq_4 K (b::w) [] (by simp) (by simp)]
      constructor
      · intro h; contradiction
      · intro h; cases h
  | cons c v ih =>
    cases w with
    | nil =>
      rw [decideScan.eq_4 K [] (c::v) (by simp) (by simp)]
      constructor
      · intro h; contradiction
      · intro h; cases h
    | cons b w =>
      cases w with
      | nil =>
        rw [decideScan.eq_2]
        by_cases he : b=c
        · rw [ite_eq_left he,ih]
          subst c
          constructor
          · intro h; exact .same _ h
          · intro h; cases h with
            | same _ hs => exact hs
        · rw [ite_eq_right he]
          constructor
          · intro h; contradiction
          · intro h; cases h with
            | same _ _ => contradiction
      | cons a r =>
        rw [decideScan.eq_3]
        by_cases he : b=c
        · rw [ite_eq_left he,ih]
          subst c
          constructor
          · intro h; exact .same _ h
          · intro h; cases h with
            | same _ hs => exact hs
            | carry b a hb ha hab hs => omega
        · rw [ite_eq_right he]
          by_cases hf : c=1 ∧ b<K ∧ a<K ∧ K<a+b
          · rw [ite_eq_left hf,ih]
            constructor
            · intro h; obtain ⟨rfl,hb,ha,hab⟩ := hf; exact .carry b a hb ha hab h
            · intro h; cases h with
              | same _ _ => contradiction
              | carry b a hb ha hab hs => exact hs
          · rw [ite_eq_right hf]
            constructor
            · intro h; contradiction
            · intro h; cases h with
              | same _ _ => contradiction
              | carry b a hb ha hab hs => exact False.elim (hf ⟨rfl,hb,ha,hab⟩)

theorem decideScan_iff_path (K : Nat) (w v : List Nat) : decideScan K w v = true ↔ Path K w v :=
  (decideScan_iff K w v).trans (path_iff_scan K w v).symm

-- All three original adjacent word rules, still in high-to-low order.
inductive AnyStep (K : Nat) : List Nat → List Nat → Prop
| merge (b a : Nat) (r : List Nat) (hb : 0<b) (ha : 0<a) (h : a+b<K) :
    AnyStep K (b::a::r) ((a+b)::r)
| exactCarry (b a : Nat) (r : List Nat) (hb : 0<b) (ha : 0<a) (h : a+b=K) :
    AnyStep K (b::a::r) (1::r)
| overflow (b a : Nat) (r : List Nat) (hb : b<K) (ha : a<K) (h : K<a+b) :
    AnyStep K (b::a::r) (1::(a+b-K)::r)
| tail (b : Nat) {w v : List Nat} : AnyStep K w v → AnyStep K (b::w) (b::v)

inductive AnyPath (K : Nat) : List Nat → List Nat → Prop
| refl (w) : AnyPath K w w
| step {w x v} : AnyStep K w x → AnyPath K x v → AnyPath K w v

theorem anyStep_len (K : Nat) {w v : List Nat} (h : AnyStep K w v) : v.length≤w.length := by
  induction h <;> simp_all <;> omega

theorem anyStep_eq (K : Nat) {w v : List Nat} (h : AnyStep K w v)
    (he : v.length=w.length) : Step K w v := by
  induction h with
  | merge b a r hb ha hab => simp at he
  | exactCarry b a r hb ha hab => simp at he
  | overflow b a r hb ha hab => exact .head b a r hb ha hab
  | tail b hs ih => exact .tail b (ih (by simpa using he))

theorem anyPath_len (K : Nat) {w v : List Nat} (h : AnyPath K w v) : v.length≤w.length := by
  induction h with
  | refl _ => exact Nat.le_refl _
  | step hs hp ih => exact Nat.le_trans ih (anyStep_len K hs)

theorem anyPath_eq (K : Nat) {w v : List Nat} (h : AnyPath K w v)
    (he : v.length=w.length) : Path K w v := by
  induction h with
  | refl _ => exact .refl _
  | step hs hp ih =>
    have h1 := anyStep_len K hs
    have h2 := anyPath_len K hp
    exact .step (anyStep_eq K hs (by omega)) (ih (by omega))

theorem step_any (K : Nat) {w v : List Nat} (h : Step K w v) : AnyStep K w v := by
  induction h with
  | head b a r hb ha hab => exact .overflow b a r hb ha hab
  | tail b hs ih => exact .tail b ih

theorem path_any (K : Nat) {w v : List Nat} (h : Path K w v) : AnyPath K w v := by
  induction h with
  | refl _ => exact .refl _
  | step hs hp ih => exact .step (step_any K hs) ih

theorem decideScan_iff_anyPath (K : Nat) (w v : List Nat) (he : v.length=w.length) :
    decideScan K w v = true ↔ AnyPath K w v :=
  ⟨fun h => path_any K ((decideScan_iff_path K w v).mp h),
    fun h => (decideScan_iff_path K w v).mpr (anyPath_eq K h he)⟩

#print axioms scan_pre_step
#print axioms path_iff_scan
#print axioms decideScan_iff_path
#print axioms decideScan_iff_anyPath

end SameLaneEqual8
