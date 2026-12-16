import Std
open Lean.Grind
namespace DPVInterval43

-- The characteristic gaps are listed in reverse order.
def evenBudget : Bool → List Nat → Nat
  | _, [] => 0
  | b, x :: xs => (if b then 0 else x) + evenBudget (!b) xs

def oddBudget : Bool → List Nat → Nat
  | _, [] => 0
  | b, x :: xs => (if b then x else 0) + oddBudget (!b) xs

theorem evenBudget_bound (b : Bool) (xs : List Nat)
    (hp : ∀ x ∈ xs, 0 < x) :
    xs.length ≤ 2 * evenBudget b xs + (if b then 1 else 0) := by
  induction xs generalizing b with
  | nil => simp [evenBudget]
  | cons x xs ih =>
    have hx := hp x (by simp)
    have ht : ∀ y ∈ xs, 0 < y := fun y hy => hp y (by simp [hy])
    have hi := ih (!b) ht
    cases b <;> simp [evenBudget] at * <;> omega

theorem cardinal_lower (xs : List Nat) (hp : ∀ x ∈ xs, 0 < x)
    (Z : Nat → Prop) (hZ : ∀ n, oddBudget true xs ≤ n →
      n ≤ oddBudget true xs + 2 * evenBudget true xs → Z n) :
    ∃ ys : List Nat, ys.Nodup ∧ ys.length ≥ xs.length ∧ ∀ n ∈ ys, Z n := by
  let l := oddBudget true xs
  let e := evenBudget true xs
  let ys := (List.range (2*e+1)).map (fun i => l+i)
  refine ⟨ys, ?_, ?_, ?_⟩
  · change List.Pairwise (· ≠ ·) ((List.range (2*e+1)).map (fun i => l+i))
    rw [List.pairwise_map]
    apply List.Pairwise.imp (fun {a b} hne => ?_) List.nodup_range
    omega
  · simp [ys, e]
    exact evenBudget_bound true xs hp
  · intro n hn
    rcases List.mem_map.mp hn with ⟨i, hi, rfl⟩
    have hlt := List.mem_range.mp hi
    apply hZ <;> omega

-- For k vanishing orders a_i, at least h orders >=k forces each of the
-- final h orders to exceed its baseline (i) by h. Here we verify the
-- finite arithmetic under the two pointwise consequences of sortedness.
theorem nullity_square (k h : Nat) (a : Nat → Nat) (hh : h ≤ k)
    (ha : ∀ i, i < k → i ≤ a i)
    (hb : ∀ i, k-h ≤ i → i < k → i+h ≤ a i) :
    h*h ≤ ((List.range k).map (fun i => a i-i)).sum := by
  have sum_tail : ∀ n, n ≤ k →
      ((List.range n).map (fun i => a i-i)).sum ≥ (n-(k-h))*h := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      have hp := ih (by omega)
      rw [List.range_succ, List.map_append, List.sum_append]
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
      by_cases hc : k-h ≤ n
      · have hb' := hb n hc (by omega)
        have he : n+1-(k-h) = n-(k-h)+1 := by omega
        rw [he, Nat.add_mul]
        omega
      · have he : n+1-(k-h)=0 := by omega
        simp [he]
  have he := sum_tail k (Nat.le_refl k)
  have hx : k-(k-h)=h := by omega
  simpa [hx] using he

theorem double_nullity_one (k h : Nat) (a : Nat → Nat)
    (hpos : 0 < h) (hh : h ≤ k)
    (ha : ∀ i, i < k → i ≤ a i)
    (hb : ∀ i, k-h ≤ i → i < k → i+h ≤ a i)
    (hs : ((List.range k).map (fun i => a i-i)).sum ≤ 2) : h=1 := by
  have hp := nullity_square k h a hh ha hb
  by_cases hn : h = 1
  · exact hn
  · have h2 : 2 ≤ h := by omega
    have h4 : 4 ≤ h*h := Nat.mul_le_mul h2 h2
    omega

-- Codimension-two coefficient elimination and the differentiated
-- integrand identity (the derivative power rule and integral remain prose).
section Field
variable {K : Type} [Field K]

theorem coefficient_elimination (A B z k theta : K)
    (h : B-k*z*A=theta*A) : B=(k*z+theta)*A := by grind

theorem cluster_derivative_factor (k y t d rho : K) :
    k*(k*y+d*rho-t)+k*(y+t)=k*((k+1)*y+d*rho) := by grind

theorem cluster_anchor (k q rho mk mk1 : K) (h : rho*mk=mk1) :
    (1+k*q)*rho*mk-mk1-k*q*mk1=0 := by grind

theorem recentered_constraint (r d k c : K) (h : c= -k*r*d) :
    -c=k*r*d := by grind
end Field

#print axioms evenBudget_bound
#print axioms cardinal_lower
#print axioms nullity_square
#print axioms double_nullity_one
#print axioms coefficient_elimination
#print axioms cluster_derivative_factor
#print axioms cluster_anchor
#print axioms recentered_constraint
end DPVInterval43
