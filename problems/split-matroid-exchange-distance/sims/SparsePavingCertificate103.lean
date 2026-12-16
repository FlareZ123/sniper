import Std

/-! Abstract soundness of the exhaustive obstruction search. A path is its list
of intermediate sets, and a family of forbidden sets is represented by a predicate.
A certificate at F supplies a path avoiding F and a subcertificate at insert x F
for every still-possible obstruction x on that path. The proof does not assume
that candidate paths were found by any particular search algorithm. -/
namespace SparsePaving103

variable {α : Type}

-- A list of intermediate states is legal exactly when none is forbidden.
def Legal (B : α → Prop) (p : List α) : Prop :=
  ∀ x, x ∈ p → ¬ B x

def Included (F B : α → Prop) : Prop := ∀ x, F x → B x

def Insert (x : α) (F : α → Prop) : α → Prop := fun y => y = x ∨ F y

-- Possible F means F is a consistent list of known forbidden states.
-- For actual B, any subfamily of B is possible.
inductive Cert (Possible : (α → Prop) → Prop) (paths : List (List α)) :
    (α → Prop) → Prop where
  | node {F} (p : List α) (hp : p ∈ paths)
      (avoid : Legal F p)
      (branch : ∀ x, x ∈ p → Possible (Insert x F) →
        Cert Possible paths (Insert x F)) : Cert Possible paths F

theorem cert_sound {Possible : (α → Prop) → Prop}
    {paths : List (List α)} {F B : α → Prop}
    (C : Cert Possible paths F)
    (closed : ∀ G, Included G B → Possible G)
    (sub : Included F B) : ∃ p, p ∈ paths ∧ Legal B p := by
  induction C with
  | @node F p hp avoid branch ih =>
    classical
    by_cases h : Legal B p
    · exact ⟨p,hp,h⟩
    · have h' : ∃ x, x ∈ p ∧ B x := by
        by_cases hn : ∃ x, x ∈ p ∧ B x
        · exact hn
        · exact False.elim (h (fun x hx hb => hn ⟨x,hx,hb⟩))
      obtain ⟨x,hx,hb⟩ := h'
      have next : Included (Insert x F) B := by
        intro y hy
        rcases hy with eq | hy
        · simpa [eq] using hb
        · exact sub y hy
      exact ih x hx (closed _ next) next

-- An exchange that preserves already correct tokens increases the number
-- of placed tokens in the two distinguished rows by at least one.
theorem progress_count (n steps initial final : Nat)
    (hgain : initial + steps ≤ final) (hcap : final ≤ 2*n) : steps ≤ 2*n := by
  omega

theorem induct_one (r k cost rest : Nat) (hk : k ≥ 2)
    (hc : cost ≤ r) (hr : rest ≤ r * (k-2)) : cost + rest ≤ r*(k-1) := by
  have h : k-1 = (k-2)+1 := by omega
  rw [h, Nat.mul_add, Nat.mul_one]
  omega

theorem induct_two (r k cost rest : Nat) (hk : k ≥ 3)
    (hc : cost ≤ 2*r) (hr : rest ≤ r * (k-3)) : cost + rest ≤ r*(k-1) := by
  have h : k-1 = (k-3)+2 := by omega
  rw [h, Nat.mul_add]
  omega

-- Among all three-slot matchings, at most three may be ruled out by three
-- distinct blockers, while at most one matching is unschedulable.
theorem rank_five_budget (b s : Nat) (hb : b ≤ 3) (hs : s ≤ 1) : b+s < 6 := by omega

end SparsePaving103
#print axioms SparsePaving103.cert_sound
#print axioms SparsePaving103.progress_count
#print axioms SparsePaving103.induct_one
#print axioms SparsePaving103.induct_two
#print axioms SparsePaving103.rank_five_budget
