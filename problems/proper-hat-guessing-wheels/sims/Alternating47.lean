import Lean
namespace Alternating47

def S (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem S_congr (xs : List α) (f g : α → Nat)
    (H : ∀ x ∈ xs, f x = g x) : S xs f = S xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [S, List.map_cons, List.sum_cons]
    rw [H x (by simp)]
    exact congrArg (fun z => g x + z) (ih (fun y hy => H y (by simp [hy])))

theorem S_add (xs : List α) (f g : α → Nat) :
    S xs (fun x => f x + g x) = S xs f + S xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [S, List.map_cons, List.sum_cons] at *
    omega

theorem S_le (xs : List α) (f g : α → Nat) (H : ∀ x ∈ xs, f x ≤ g x) :
    S xs f ≤ S xs g := by
  induction xs with
  | nil => simp [S]
  | cons x xs ih =>
    have h := H x (by simp)
    have t := ih (fun y hy => H y (by simp [hy]))
    simp only [S, List.map_cons, List.sum_cons] at *
    omega

theorem S_eq_each (xs : List α) (f g : α → Nat)
    (H : ∀ x ∈ xs, f x ≤ g x) (eq : S xs f = S xs g) : ∀ x ∈ xs, f x = g x := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := H x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := fun y hy => H y (by simp [hy])
    have le := S_le xs f g ht
    simp only [S, List.map_cons, List.sum_cons] at eq
    have ex : f x = g x := by
      change S xs f ≤ S xs g at le
      unfold S at le
      omega
    have et : S xs f = S xs g := by unfold S; omega
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact ex
    · exact ih ht et y hy

theorem S_swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    S xs (fun x => S ys (f x)) = S ys (fun y => S xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    induction ys with
    | nil => rfl
    | cons y ys ih => simpa [S] using ih
  | cons x xs ih =>
    change S ys (f x) + S xs (fun x => S ys (f x)) = _
    rw [ih, ← S_add]
    apply S_congr
    intro y _
    rfl

abbrev C := Fin 8
abbrev H := Fin 4
abbrev I := Fin 4
abbrev cs := List.finRange 8
abbrev hs := List.finRange 4
abbrev is := List.finRange 4

def legal (h : H) (a b : C) : Bool := a != b && a.val != h.val && b.val != h.val

def legalN (h : H) (a b : C) : Nat := if legal h a b then 1 else 0

def one (h : H) (a b t : C) : Nat := if legal h a b && a == t then 1 else 0

set_option maxHeartbeats 0 in
theorem oneRow : ∀ (h : H) (b t : C), b.val ≠ h.val → t.val ≠ h.val → t ≠ b →
    S cs (fun a => one h a b t) = 1 := by decide

set_option maxHeartbeats 0 in
theorem zeroRow : ∀ (h : H) (b t : C), b.val = h.val →
    S cs (fun a => one h a b t) = 0 := by decide

set_option maxHeartbeats 0 in
theorem sevenRows : ∀ h : H, S cs (fun b => if b.val = h.val then 0 else 1) = 7 := by decide

def hit (g : H → I → C → C) (h : H) (i : I) (a b : C) : Nat :=
  if i.val % 2 = 0 then one h a b (g h i b) else one h b a (g h i a)

def LegalG (g : H → I → C → C) : Prop :=
  ∀ h i x, x.val ≠ h.val → (g h i x).val ≠ h.val ∧ g h i x ≠ x

theorem hitSum (g : H → I → C → C) (G : LegalG g) (h : H) (i : I) :
    S cs (fun a => S cs (hit g h i a)) = 7 := by
  by_cases e : i.val % 2 = 0
  · have eq : S cs (fun a => S cs (hit g h i a)) = S cs (fun b => S cs (fun a => one h a b (g h i b))) := by
      rw [S_swap]
      apply S_congr; intro b _; apply S_congr; intro a _; simp [hit,e]
    rw [eq, ← sevenRows h]
    apply S_congr; intro b _; by_cases hbh : b.val = h.val
    · simp [hbh, zeroRow h b (g h i b) hbh]
    · simp [hbh, oneRow h b (g h i b) hbh (G h i b hbh).1 (G h i b hbh).2]
  · have eq : S cs (fun a => S cs (hit g h i a)) = S cs (fun a => S cs (fun b => one h b a (g h i a))) := by
      apply S_congr; intro a _; apply S_congr; intro b _; simp [hit,e]
    rw [eq, ← sevenRows h]
    apply S_congr; intro a _; by_cases hah : a.val = h.val
    · simp [hah, zeroRow h a (g h i a) hah]
    · simp [hah, oneRow h a (g h i a) hah (G h i a hah).1 (G h i a hah).2]

def hits (g : H → I → C → C) (h : H) (a b : C) : Nat := S is (fun i => hit g h i a b)
def miss (g : H → I → C → C) (h : H) (a b : C) : Nat := if legal h a b && hits g h a b == 0 then 1 else 0

def total (f : H → C → C → Nat) : Nat := S hs (fun h => S cs (fun a => S cs (f h a)))

theorem hitsTotal (g : H → I → C → C) (G : LegalG g) : total (hits g) = 112 := by
  have perH : ∀ h : H, S cs (fun a => S cs (hits g h a)) = 28 := by
    intro h
    unfold hits
    rw [show (S cs (fun a => S cs (fun b => S is (fun i => hit g h i a b)))) =
        S is (fun i => S cs (fun a => S cs (hit g h i a))) from by
      have mid : S cs (fun a => S cs (fun b => S is (fun i => hit g h i a b))) =
          S cs (fun a => S is (fun i => S cs (hit g h i a))) := by
        apply S_congr; intro a _; exact S_swap cs is (fun b i => hit g h i a b)
      rw [mid, S_swap cs is (fun a i => S cs (hit g h i a))]]
    rw [S_congr is _ (fun _ => 7) (fun i _ => hitSum g G h i)]
    decide
  unfold total
  rw [S_congr hs _ (fun _ => 28) (fun h _ => perH h)]
  decide

def covered (g : H → I → C → C) (h : H) (a b : C) : Nat :=
  if legal h a b && hits g h a b != 0 then 1 else 0

theorem covered_le_hits (g : H → I → C → C) (h : H) (a b : C) :
    covered g h a b ≤ hits g h a b := by
  unfold covered
  by_cases z : hits g h a b = 0
  · simp [z]
  · split <;> omega

theorem covered_le_one (g : H → I → C → C) (h : H) (a b : C) :
    covered g h a b ≤ 1 := by unfold covered; split <;> omega

theorem miss_le_one (g : H → I → C → C) (h : H) (a b : C) :
    miss g h a b ≤ 1 := by unfold miss; split <;> omega

theorem partition (g : H → I → C → C) (h : H) (a b : C) :
    covered g h a b + miss g h a b = legalN h a b := by
  unfold covered miss legalN
  cases legal h a b <;> by_cases z : hits g h a b = 0 <;> simp [z]

theorem total_le (f g : H → C → C → Nat) (P : ∀ h a b, f h a b ≤ g h a b) : total f ≤ total g := by
  unfold total
  apply S_le; intro h _; apply S_le; intro a _; apply S_le; intro b _; exact P h a b

theorem total_add (f g : H → C → C → Nat) : total (fun h a b => f h a b + g h a b) = total f + total g := by
  unfold total
  rw [← S_add]
  apply S_congr; intro h _; rw [← S_add]
  apply S_congr; intro a _; exact S_add cs (f h a) (g h a)

theorem total_eq_each (f g : H → C → C → Nat)
    (P : ∀ h a b, f h a b ≤ g h a b) (eq : total f = total g) : ∀ h a b, f h a b = g h a b := by
  intro h a b
  unfold total at eq
  have eh := S_eq_each hs _ _ (by intro h _; apply S_le; intro a _; apply S_le; intro b _; exact P h a b) eq h (List.mem_finRange h)
  have ea := S_eq_each cs _ _ (by intro a _; apply S_le; intro b _; exact P h a b) eh a (List.mem_finRange a)
  exact S_eq_each cs _ _ (fun b _ => P h a b) ea b (List.mem_finRange b)

def pairTotal (f : H → C → C → Nat) : Nat := S cs (fun a => S cs (fun b => S hs (fun h => f h a b)))

theorem total_swap (f : H → C → C → Nat) : total f = pairTotal f := by
  unfold total pairTotal
  rw [S_swap hs cs (fun h a => S cs (f h a))]
  apply S_congr; intro a _; exact S_swap hs cs (fun h b => f h a b)

set_option maxHeartbeats 0 in
theorem legalTotal : total legalN = 168 := by decide

set_option maxHeartbeats 0 in
theorem pairCount : S cs (fun a => S cs (fun b => if a = b then 0 else 1)) = 56 := by decide

def PairSep (g : H → I → C → C) : Prop :=
  ∀ h k a b, h ≠ k → miss g h a b = 1 → miss g k a b = 0

theorem missRowBound (g : H → I → C → C) (P : PairSep g) (a b : C) :
    S hs (fun h => miss g h a b) ≤ if a = b then 0 else 1 := by
  by_cases e : a = b
  · subst b; simp [S,hs,List.finRange,miss,legal]
  · simp only [ite_eq_right e]
    have h0 := miss_le_one g 0 a b
    have h1 := miss_le_one g 1 a b
    have h2 := miss_le_one g 2 a b
    have h3 := miss_le_one g 3 a b
    have h01 := P 0 1 a b (by decide)
    have h02 := P 0 2 a b (by decide)
    have h03 := P 0 3 a b (by decide)
    have h12 := P 1 2 a b (by decide)
    have h13 := P 1 3 a b (by decide)
    have h23 := P 2 3 a b (by decide)
    change miss g 0 a b + (miss g 1 a b + (miss g 2 a b + (miss g 3 a b + 0))) ≤ 1
    omega

theorem missTotalBound (g : H → I → C → C) (P : PairSep g) : total (miss g) ≤ 56 := by
  rw [total_swap, pairTotal, ← pairCount]
  apply S_le; intro a _; apply S_le; intro b _; exact missRowBound g P a b

/-- Exact alternating rigidity for arbitrary legal single-guess four-site rules. -/
theorem alternatingRigidity (g : H → I → C → C) (G : LegalG g) (P : PairSep g) :
    (∀ a b : C, a ≠ b → S hs (fun h => miss g h a b) = 1) ∧
    (∀ h a b, hits g h a b ≤ 1) := by
  have hp : total (covered g) + total (miss g) = 168 := by
    rw [← total_add]
    have eq : total (fun h a b => covered g h a b + miss g h a b) = total legalN := by
      unfold total
      apply S_congr; intro h _; apply S_congr; intro a _; apply S_congr; intro b _; exact partition g h a b
    rw [eq,legalTotal]
  have hc : total (covered g) ≤ 112 := by
    rw [← hitsTotal g G]
    exact total_le _ _ (covered_le_hits g)
  have hm := missTotalBound g P
  have eqc : total (covered g) = total (hits g) := by rw [hitsTotal g G]; omega
  have eqm : total (miss g) = 56 := by omega
  have per := total_eq_each _ _ (covered_le_hits g) eqc
  constructor
  · intro a b e
    rw [total_swap, pairTotal, ← pairCount] at eqm
    have ea := S_eq_each cs _ _ (by intro a _; apply S_le; intro b _; exact missRowBound g P a b) eqm a (List.mem_finRange a)
    have eb := S_eq_each cs _ _ (fun b _ => missRowBound g P a b) ea b (List.mem_finRange b)
    simpa [e] using eb
  · intro h a b
    rw [← per h a b]
    exact covered_le_one g h a b

#print axioms alternatingRigidity
end Alternating47

namespace Alternating47

theorem sum_ne_one (xs : List Nat) (h : ∀ x ∈ xs, x ≠ 1) : xs.sum ≠ 1 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

/-- The aggregate local-demand inequality and the exclusion of unit slack force 372. -/
theorem nonredundant372 (x0 x1 x2 x3 : Nat)
    (h1 : x1 ≤ 96) (h2 : x2 ≤ 96) (h3 : x3 ≤ 96)
    (h : 1904 ≤ 3*x0+6*x1+5*x2+8*x3)
    (noUnit : 3*x0+6*x1+5*x2+8*x3 ≠ 1905) :
    372 ≤ x0+x1+x2+x3+56 := by omega

#print axioms sum_ne_one
#print axioms nonredundant372
end Alternating47
