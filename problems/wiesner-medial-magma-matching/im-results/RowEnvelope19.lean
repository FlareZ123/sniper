import Std

namespace RowEnvelope19

abbrev Pair := Nat × Nat

def plus (x y : Pair) : Pair := (x.1 + y.1, x.2 + y.2)

/-- Independent color domains; one pair is selected per color. -/
inductive Chooses : List (List Pair) → Pair → Prop where
  | nil : Chooses [] (0, 0)
  | cons {xs : List Pair} {rest : List (List Pair)} {x y : Pair} :
      x ∈ xs → Chooses rest y → Chooses (xs :: rest) (plus x y)

def capped (P T : Nat) : List (List Pair) → List Pair
  | [] => [(0, 0)]
  | xs :: rest => (xs.flatMap fun x => (capped P T rest).map (plus x)).filter
      (fun z => decide (z.1 ≤ P ∧ z.2 ≤ T))

/-- Completeness and soundness of the independent additive envelope,
    including truncation after every color, not only at the end. -/
theorem capped_iff (P T : Nat) (ds : List (List Pair)) (z : Pair) :
    z ∈ capped P T ds ↔ Chooses ds z ∧ z.1 ≤ P ∧ z.2 ≤ T := by
  induction ds generalizing z with
  | nil =>
    constructor
    · intro hz
      simp [capped] at hz
      subst z
      exact ⟨Chooses.nil, Nat.zero_le _, Nat.zero_le _⟩
    · rintro ⟨hc, _, _⟩
      cases hc
      simp [capped]
  | cons xs rest ih =>
    constructor
    · intro hz
      have hm := List.mem_filter.mp hz
      have hb : z.1 ≤ P ∧ z.2 ≤ T := by simpa using hm.2
      obtain ⟨x, hx, hxm⟩ := List.mem_flatMap.mp hm.1
      obtain ⟨y, hy, heq⟩ := List.mem_map.mp hxm
      have hc := (ih y).mp hy
      subst z
      exact ⟨Chooses.cons hx hc.1, hb⟩
    · rintro ⟨hc, hp, ht⟩
      cases hc with
      | @cons _ _ x y hx hy =>
        have hyp : y.1 ≤ P := by unfold plus at hp; omega
        have hyt : y.2 ≤ T := by unfold plus at ht; omega
        have hym := (ih y).mpr ⟨hy, hyp, hyt⟩
        exact List.mem_filter.mpr ⟨List.mem_flatMap.mpr ⟨x, hx, List.mem_map.mpr ⟨y, hym, rfl⟩⟩, by simpa using And.intro hp ht⟩

/-- The selected row has overlap 19 with itself and ten other rows
    of overlap at most nine; its incident deficit is 109 minus load. -/
theorem row_window (P S L D : Nat) (hload : L + D = 109) (hbudget : P + D ≤ S) (hS : S ≤ 109) :
    109 - S + P ≤ L ∧ L ≤ 109 := by
  omega

def totalCost (xs : List Pair) : Nat := (xs.map Prod.fst).sum

def totalDeficit (xs : List Pair) : Nat := (xs.map Prod.snd).sum

def totalWeight (xs : List Pair) : Nat := (xs.map fun z => 2*z.1+z.2).sum

theorem weight_sum (xs : List Pair) : totalWeight xs = 2*totalCost xs+totalDeficit xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [totalWeight, totalCost, totalDeficit, List.map_cons, List.sum_cons] at *; omega

/-- Each omission is charged once; each pair deficit at most twice. -/
theorem weighted_class_bound (xs : List Pair) (P D S : Nat)
    (hc : totalCost xs ≤ P) (hd : totalDeficit xs ≤ 2*D) (hbudget : P+D≤S) :
    totalWeight xs ≤ 2*S := by
  rw [weight_sum]
  omega

def tri (n : Nat) := n*(n+1)/2

def omission (v : Nat) := 1 + tri (4-v)

def saving (v : Nat) := if 5≤v then 1 else 0

/-- An exact discrete lower bound used in the three-owner class test. -/
theorem owner_linear (v : Fin 12) : 5 + saving v.val ≤ omission v.val + v.val := by
  have h : ∀ x : Fin 12, 5 + saving x.val ≤ omission x.val + x.val := by decide
  exact h v

theorem triple_owner (u v w : Fin 12) (s : Nat) (hs : s ≤ 1)
    (hss : s ≤ saving u.val + saving v.val + saving w.val)
    (hm : u.val+v.val+w.val≤11) :
    4+s ≤ omission u.val+omission v.val+omission w.val := by
  have h1 := owner_linear u
  have h2 := owner_linear v
  have h3 := owner_linear w
  omega

end RowEnvelope19

#print axioms RowEnvelope19.capped_iff
#print axioms RowEnvelope19.row_window
#print axioms RowEnvelope19.weight_sum
#print axioms RowEnvelope19.weighted_class_bound
#print axioms RowEnvelope19.owner_linear
#print axioms RowEnvelope19.triple_owner
