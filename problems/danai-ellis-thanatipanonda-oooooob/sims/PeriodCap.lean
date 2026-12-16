import Std

namespace PeriodCap

def cap (B x : Nat) : Nat := if x ≤ B then x else if x % 2 = B % 2 then B else B - 1

theorem cap_le (B x : Nat) : cap B x ≤ B := by
  unfold cap
  split <;> try omega
  split <;> omega

theorem cap_pos {B x : Nat} (hB : 3 ≤ B) : 0 < cap B x ↔ 0 < x := by
  unfold cap
  split <;> try omega
  split <;> omega

def R (B x y : Nat) : Prop := x = y ∨ x = B ∧ y = B - 2

theorem cap_pred {B x : Nat} (hB : 3 ≤ B) : R B (cap B (x-1)) (cap B x - 1) := by
  unfold R cap
  split <;> split <;> try omega
  all_goals split <;> try omega
  all_goals split <;> omega

-- A mask decrements its true coordinates, retaining zero padding.
def step : List Nat → List Bool → List Nat
| [], _ => []
| xs, [] => xs
| x::xs, b::bs => (if b then x-1 else x)::step xs bs

def support (xs : List Nat) : List Bool := xs.map (fun x => decide (0 < x))
def bounded (B : Nat) (xs : List Nat) : Prop := ∀ x ∈ xs, x ≤ B

inductive CoordRel (B : Nat) : List Nat → List Nat → Prop
| nil : CoordRel B [] []
| cons {x y xs ys} : R B x y → CoordRel B xs ys → CoordRel B (x::xs) (y::ys)

theorem CoordRel.refl (B : Nat) (xs : List Nat) : CoordRel B xs xs := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih => exact .cons (Or.inl rfl) ih

theorem cap_step (B : Nat) (hB : 3 ≤ B) (xs : List Nat) (ms : List Bool) :
  CoordRel B ((step xs ms).map (cap B)) (step (xs.map (cap B)) ms) := by
  induction xs generalizing ms with
  | nil => cases ms <;> exact .nil
  | cons x xs ih =>
    cases ms with
    | nil => exact CoordRel.refl _ _
    | cons b bs =>
      cases b with
      | false => exact .cons (Or.inl rfl) (ih bs)
      | true => exact .cons (cap_pred hB) (ih bs)

theorem support_cap (B : Nat) (hB : 3 ≤ B) (xs : List Nat) :
  support (xs.map (cap B)) = support xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [support, List.map_cons] at ih ⊢
    rw [ih]
    have hp := cap_pos (x:=x) hB
    by_cases h : 0 < x
    · simp [h, hp.mpr h]
    · have h' : ¬ 0 < cap B x := fun hc => h (hp.mp hc)
      simp [h, h']

theorem bounded_map_cap (B : Nat) (xs : List Nat) : bounded B (xs.map (cap B)) := by
  intro x hx
  obtain ⟨y, _, rfl⟩ := List.mem_map.mp hx
  exact cap_le B y

theorem step_length (xs : List Nat) (ms : List Bool) : (step xs ms).length = xs.length := by
  induction xs generalizing ms with
  | nil => cases ms <;> rfl
  | cons x xs ih => cases ms <;> simp [step, ih]

theorem bounded_step {B : Nat} {xs : List Nat} (h : bounded B xs) (ms : List Bool) : bounded B (step xs ms) := by
  induction xs generalizing ms with
  | nil => cases ms <;> simp [bounded, step]
  | cons x xs ih =>
    cases ms with
    | nil => exact h
    | cons b bs =>
      have hx := h x (by simp)
      have ht : bounded B xs := fun z hz => h z (by simp [hz])
      intro y hy
      simp only [step, List.mem_cons] at hy
      rcases hy with rfl | hy
      · cases b <;> simp <;> omega
      · exact ih ht bs y hy

theorem bounded_append {B : Nat} {xs ys : List Nat} :
    bounded B (xs++ys) ↔ bounded B xs ∧ bounded B ys := by
  constructor
  · intro h
    exact ⟨fun z hz => h z (List.mem_append_left _ hz), fun z hz => h z (List.mem_append_right _ hz)⟩
  · intro h z hz
    rcases List.mem_append.mp hz with hl | hr
    · exact h.1 z hl
    · exact h.2 z hr

theorem bounded_cons {B x : Nat} {xs : List Nat} : bounded B (x::xs) ↔ x ≤ B ∧ bounded B xs := by
  constructor
  · intro h
    exact ⟨h x (by simp), fun z hz => h z (by simp [hz])⟩
  · intro h z hz
    rcases List.mem_cons.mp hz with rfl | ht
    · exact h.1
    · exact h.2 z ht

theorem CoordRel.length_eq {B : Nat} {xs ys : List Nat} (h : CoordRel B xs ys) : xs.length = ys.length := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]

-- Local equality at one coordinate extends to any finite collection of replacements.
theorem rel_value {B K : Nat} {F : List Nat → Prop}
    (localEq : ∀ pre post : List Nat, (pre++B::post).length = K →
      bounded B pre → bounded B post → (F (pre++B::post) ↔ F (pre++(B-2)::post)))
    {xs ys : List Nat} (hr : CoordRel B xs ys) :
    ∀ pre : List Nat, bounded B pre → bounded B xs → bounded B ys → (pre++xs).length=K →
    (F (pre++xs) ↔ F (pre++ys)) := by
  induction hr with
  | nil => intro pre _ _ _ _; rfl
  | @cons x y xs ys hxy hrest ih =>
    intro pre hp hx hy hk
    obtain ⟨hxb,hxs⟩ := bounded_cons.mp hx
    obtain ⟨hyb,hys⟩ := bounded_cons.mp hy
    have hp' : bounded B (pre++[x]) := bounded_append.mpr ⟨hp, bounded_cons.mpr ⟨hxb, by simp [bounded]⟩⟩
    have hk' : ((pre++[x])++xs).length=K := by simpa [List.append_assoc] using hk
    have hh := ih (pre++[x]) hp' hxs hys hk'
    simp only [List.append_assoc, List.cons_append, List.nil_append] at hh
    apply hh.trans
    rcases hxy with hxy | ⟨h1,h2⟩
    · rw [hxy]
    · subst x; subst y
      exact localEq pre ys (by simpa [List.length_append, hrest.length_eq] using hk) hp hys

-- Any support-dependent legal-mask rule whose moves decrease token sum.
-- This includes B and C; they choose exactly the same masks when support agrees.
theorem extension {B K : Nat} (hB : 3 ≤ B)
    (legal : List Bool → List Bool → Prop) (F P : List Nat → Prop)
    (decrease : ∀ xs ms, legal (support xs) ms → (step xs ms).sum < xs.sum)
    (actual : ∀ xs, xs.length = K → (P xs ↔ ∀ ms, legal (support xs) ms → ¬ P (step xs ms)))
    (box : ∀ xs, xs.length=K → bounded B xs → (F xs ↔ ∀ ms, legal (support xs) ms → ¬ F (step xs ms)))
    (localEq : ∀ pre post : List Nat, (pre++B::post).length=K → bounded B pre → bounded B post →
       (F (pre++B::post) ↔ F (pre++(B-2)::post))) :
    ∀ xs, xs.length=K → (P xs ↔ F (xs.map (cap B))) := by
  have aux : ∀ n (xs : List Nat), xs.sum=n → xs.length=K → (P xs ↔ F (xs.map (cap B))) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro xs hn hk
      have hc := box (xs.map (cap B)) (by simpa using hk) (bounded_map_cap B xs)
      rw [actual xs hk, hc, support_cap B hB]
      constructor <;> intro H ms hm
      all_goals
        have hs : (step xs ms).sum < n := by simpa [hn] using decrease xs ms hm
        have hi := ih _ hs (step xs ms) rfl (by simpa [step_length] using hk)
        have hr := cap_step B hB xs ms
        have he := rel_value localEq hr [] (by simp [bounded]) (bounded_map_cap B _) (bounded_step (bounded_map_cap B xs) ms) (by simp [step_length,hk])
        simp only [List.nil_append] at he
      · intro hf
        exact H ms hm (hi.mpr (he.mpr hf))
      · intro hp
        exact H ms hm (he.mp (hi.mp hp))
  intro xs hk
  exact aux xs.sum xs rfl hk

#print axioms cap_pred
#print axioms cap_step
#print axioms rel_value
#print axioms extension
end PeriodCap
