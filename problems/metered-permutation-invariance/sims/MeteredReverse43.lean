import Std

/-! Reverse-outcome automaton for the Hall-window repaired parking language.
    Street sites are 0,...,n-1. Occupancy is a Boolean predicate; `first`
    uses the literal least admissible vacant position. -/
namespace MeteredReverse43
set_option maxHeartbeats 0
abbrev Occ := Nat → Bool

def add (u : Occ) (x : Nat) : Occ := fun z => (z == x) || u z

theorem add_comm (u : Occ) (x y : Nat) : add (add u x) y = add (add u y) x := by
  funext z
  simp [add, Bool.or_left_comm]

def first (n p : Nat) (u : Occ) : Option Nat :=
  ((List.range n).filter (fun x => decide (p ≤ x) && !u x)).min?

theorem first_some {n p x : Nat} {u : Occ} : first n p u = some x ↔
    p ≤ x ∧ x < n ∧ u x = false ∧
      ∀ y, p ≤ y → y < n → u y = false → x ≤ y := by
  rw [first, List.min?_eq_some_iff]
  simp only [List.mem_filter, List.mem_range, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true']
  constructor
  · rintro ⟨⟨hx, hp, hu⟩, hm⟩
    exact ⟨hp,hx,hu,fun y hpy hyn huy => hm y ⟨hyn,hpy,huy⟩⟩
  · rintro ⟨hp,hx,hu,hm⟩
    exact ⟨⟨hx,hp,hu⟩,fun y ⟨hyn,hpy,huy⟩ => hm y hpy hyn huy⟩

theorem first_none {n p : Nat} {u : Occ} : first n p u = none ↔
    ∀ x, p ≤ x → x < n → u x = true := by
  rw [first, List.min?_eq_none_iff]
  constructor
  · intro h x hpx hxn
    cases hu : u x with
    | true => rfl
    | false =>
      have hm : x ∈ (List.range n).filter (fun x => decide (p ≤ x) && !u x) := by
        simp [hpx,hxn,hu]
      rw [h] at hm
      simp at hm
  · intro h
    apply List.eq_nil_iff_forall_not_mem.mpr
    intro x hx
    simp only [List.mem_filter, List.mem_range, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hx
    obtain ⟨hxn,hpx,hu⟩ := hx
    have ht := h x hpx hxn
    simp_all

theorem add_free_of_ne {u : Occ} {f x : Nat} (h : x ≠ f) (hu : u x = false) :
    add u f x = false := by simp [add,h,hu]

theorem add_false {u : Occ} {f x : Nat} (h : add u f x = false) :
    x ≠ f ∧ u x = false := by simpa [add] using h

-- If the extra occupied site is not the old first choice, no change.
theorem first_extra_other {n p x f : Nat} {u : Occ}
    (hx : first n p u = some x) (hxf : x ≠ f) :
    first n p (add u f) = some x := by
  obtain ⟨hp,hn,hu,hm⟩ := first_some.mp hx
  exact first_some.mpr ⟨hp,hn,add_free_of_ne hxf hu,
    fun y hy hny huy => hm y hy hny (add_false huy).2⟩

-- If the old choice equals the extra site, the new first choice is exactly
-- the first vacant site strictly above it (the displaced car's preference
-- no longer enters the computation).
theorem first_extra_hit {n p x : Nat} {u : Occ}
    (hx : first n p u = some x) :
    first n p (add u x) = first n (x+1) (add u x) := by
  obtain ⟨hp,hn,hu,hm⟩ := first_some.mp hx
  cases h : first n (x+1) (add u x) with
  | none =>
    apply first_none.mpr
    intro y hpy hyn
    by_cases hocc : add u x y = true
    · exact hocc
    · have hfree : add u x y = false := by cases hy : add u x y <;> simp_all
      have hy := hm y hpy hyn (add_false hfree).2
      have hne := (add_false hfree).1
      have hlt : x+1 ≤ y := by omega
      have ht := first_none.mp h y hlt hyn
      simp_all
  | some z =>
    obtain ⟨hz,hnz,huz,hmz⟩ := first_some.mp h
    apply first_some.mpr
    refine ⟨by omega,hnz,huz,?_⟩
    intro y hpy hyn huy
    have hxy := hm y hpy hyn (add_false huy).2
    have hne := (add_false huy).1
    exact hmz y (by omega) hyn huy

-- Classical parking of a preference list in its given order.
def park (n : Nat) (u : Occ) : List Nat → Option (List Nat)
  | [] => some []
  | p :: ps => match first n p u with
      | none => none
      | some x => (park n (add u x) ps).map (fun xs => x::xs)

-- Compute the displaced old outcomes when one extra site is occupied.
-- The old preferences are deliberately absent from the algorithm.
def bump (n : Nat) (u : Occ) (f : Nat) : List Nat → Option (List Nat)
  | [] => some []
  | x :: xs =>
    if x = f then
      match first n (x+1) (add u x) with
      | none => none
      | some y => (bump n (add u x) y xs).map (fun ys => y::ys)
    else (bump n (add u x) f xs).map (fun ys => x::ys)

-- Literal simulation theorem for all lists and all initial occupancies.
theorem park_extra_eq_bump (n : Nat) (ps : List Nat) (u : Occ) (f : Nat) (xs : List Nat)
    (h : park n u ps = some xs) :
    park n (add u f) ps = bump n u f xs := by
  induction ps generalizing u f xs with
  | nil => simp [park] at h; subst xs; rfl
  | cons p ps ih =>
    cases hx : first n p u with
    | none => simp [park,hx] at h
    | some x =>
      cases hrest : park n (add u x) ps with
      | none => simp [park,hx,hrest] at h
      | some rest =>
        simp [park,hx,hrest] at h
        subst xs
        by_cases he : x = f
        · subst f
          rw [park,first_extra_hit hx]
          simp [bump]
          cases hy : first n (x+1) (add u x) with
          | none => rfl
          | some y => simp only [ih (add u x) y rest hrest]
        · rw [park,first_extra_other hx he]
          simp only [bump,ite_eq_right he]
          rw [add_comm u f x,ih (add u x) f rest hrest]

-- From a successful reverse outcome for the last t preferences, prepending
-- p is simulated without retaining the old preferences. On success take
-- the first t reverse outcomes, dropping the oldest car.
def transition (n t p : Nat) (xs : List Nat) : Option (List Nat) :=
  if p < n then (bump n (fun _ => false) p xs).map (fun ys => (p::ys).take t)
  else none

theorem first_empty {n p : Nat} (h : p < n) : first n p (fun _ => false) = some p := by
  exact first_some.mpr ⟨Nat.le_refl _,h,rfl,fun _ hp _ _ => hp⟩

theorem transition_exact {n t p : Nat} {ps xs : List Nat}
    (hp : p < n) (h : park n (fun _ => false) ps = some xs) :
    transition n t p xs = (park n (fun _ => false) (p::ps)).map (fun ys => ys.take t) := by
  simp only [transition,ite_eq_left hp,park,first_empty hp,park_extra_eq_bump n ps (fun _ => false) p xs h]
  cases bump n (fun _ => false) p xs <;> rfl

-- Prefix high-counts distinguish every ordered reverse outcome. This is
-- the injectivity core behind the factorial minimal automaton.
def high (j : Nat) (xs : List Nat) : Nat := (xs.filter (fun x => decide (j ≤ x))).length

theorem high_cons (j a : Nat) (xs : List Nat) :
    high j (a::xs) = (if j ≤ a then 1 else 0) + high j xs := by
  by_cases h : j ≤ a <;> simp [high,h,List.length_cons,Nat.add_comm]

theorem head_from_high {a b : Nat} (h : ∀ j, 0 < j → high j [a] = high j [b]) : a=b := by
  by_cases he : a=b
  · exact he
  · rcases Nat.lt_or_gt_of_ne he with hab | hba
    · have hh := h b (by omega)
      have hb : ¬b ≤ a := by omega
      simp [high,hb] at hh
    · have hh := h a (by omega)
      have ha : ¬a ≤ b := by omega
      simp [high,ha] at hh

theorem prefixHigh_injective (xs ys : List Nat) (hlen : xs.length=ys.length)
    (h : ∀ k j, 0 < j → high j (xs.take k) = high j (ys.take k)) : xs=ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons a xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons b ys =>
      have hab : a=b := head_from_high (fun j hj => by simpa using h 1 j hj)
      subst b
      congr 1
      apply ih ys (by simpa using hlen)
      intro k j hj
      have hh := h (k+1) j hj
      rw [List.take_succ_cons,List.take_succ_cons,high_cons,high_cons] at hh
      omega

-- If B_l is a future threshold capacity after l steps, with each increase
-- at most one, then the late block 0^(k-m) j^m attains its terminal budget
-- without violating any earlier one. This is the numerical residual core.
theorem late_block_bound (k m l Bk Bl : Nat)
    (hm : m ≤ k) (hl : l ≤ k) (hB : m ≤ Bk) (hstep : Bk ≤ Bl+(k-l)) :
    l-(k-m) ≤ Bl := by omega

-- Literal count of threshold-j letters in the late block prefix.
theorem late_block_count (j k m l : Nat) (hj : 0 < j) (hm : m ≤ k) (hl : l ≤ k) :
    high j (((List.replicate (k-m) 0) ++ List.replicate m j).take l) = l-(k-m) := by
  rw [List.take_append]
  simp [high,List.filter_append,List.take_replicate,hj,show ¬j ≤ 0 by omega]
  omega

#print axioms first_some
#print axioms first_none
#print axioms first_extra_hit
#print axioms park_extra_eq_bump
#print axioms transition_exact
#print axioms prefixHigh_injective
#print axioms late_block_bound
#print axioms late_block_count
end MeteredReverse43
