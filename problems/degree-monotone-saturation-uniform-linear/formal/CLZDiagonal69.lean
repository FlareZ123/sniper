import Std
open List
namespace CLZDiagonal69

-- A finite, injective list supported on two elements has length at most two.
theorem two_members_length {α : Type} (u v : α) (p : List α)
    (hn : p.Nodup) (hs : ∀ x ∈ p, x = u ∨ x = v) : p.length ≤ 2 := by
  cases p with
  | nil => simp
  | cons a p =>
    cases p with
    | nil => simp
    | cons b p =>
      cases p with
      | nil => simp
      | cons c p =>
        have ha := hs a (by simp)
        have hb := hs b (by simp)
        have hc := hs c (by simp)
        simp only [List.nodup_cons, List.mem_cons, not_or] at hn
        rcases ha with h | h <;> rcases hb with i | i <;> rcases hc with j | j <;> simp_all

def promote {α : Type} [DecidableEq α] (d : α → Nat) (u v x : α) : Nat :=
  d x + if x = u ∨ x = v then 1 else 0

-- The leaf argument works for arbitrary simple paths, not only Hamilton paths.
-- hnext is the actual unique-neighbor condition on a path beginning at the leaf.
theorem leaf_nonincident_bound {α : Type} [DecidableEq α]
    (d : α → Nat) (u v l w : α) (p : List α)
    (hl : l ∈ p) (hn : p.Nodup)
    (hm : p.Pairwise (fun a b => promote d u v a ≤ promote d u v b))
    (hlu : l ≠ u) (hlv : l ≠ v) (hd : d l = 1)
    (hmin : ∀ x ∈ p, x ≠ l → 2 ≤ d x)
    (hmax : ∀ x ∈ p, x ≠ w → d x < d w)
    (hnext : ∀ y q, p = l :: y :: q → y = w) : p.length ≤ 4 := by
  have hdl : promote d u v l = 1 := by simp [promote, hlu, hlv, hd]
  cases p with
  | nil => simp at hl
  | cons a q =>
    have he : a = l := by
      by_cases hne : a = l
      · exact hne
      · exfalso
        have hlq : l ∈ q := by simpa [Ne.symm hne] using hl
        have ha := hmin a (by simp) hne
        have hle := (List.pairwise_cons.mp hm).1 l hlq
        have hge : d a ≤ promote d u v a := by unfold promote; omega
        omega
    subst a
    cases q with
    | nil => simp
    | cons b q =>
      have hb : b = w := hnext b q rfl
      subst b
      have hq := (List.nodup_cons.mp (List.nodup_cons.mp hn).2)
      have hw : ∀ x ∈ q, promote d u v w ≤ promote d u v x :=
        (List.pairwise_cons.mp (List.pairwise_cons.mp hm).2).1
      have hp : ∀ x ∈ q, x = u ∨ x = v := by
        intro x hx
        by_cases hu : x = u
        · exact Or.inl hu
        by_cases hv : x = v
        · exact Or.inr hv
        have hxw : x ≠ w := fun h => hq.1 (h ▸ hx)
        have hlt := hmax x (by simp [hx]) hxw
        have hle := hw x hx
        have hdx : promote d u v x = d x := by simp [promote, hu, hv]
        have hdw : d w ≤ promote d u v w := by unfold promote; omega
        omega
      have hh := two_members_length u v q hq.2 hp
      simp; omega

-- Low-vertex count from the path prefix, with one leaf allowed.
theorem noncomplete_high_bound (n e r l b : Nat)
    (hhand : 3*n ≤ 2*e+2*l+b)
    (hl : l ≤ 1) (hzero : l=0 → b≤r+2)
    (hone : l=1 → b≤r) : 3*n ≤ 2*e+r+2 := by omega

-- With a complete high graph every low has at least one high incidence.
theorem complete_high_bound (n e r l b h : Nat)
    (hn : n=h+b+l) (hh : 4≤h) (hl : l≤1)
    (hs : h*(h-1)+3*b+2*l≤2*e) : 3*n≤2*e+r+2 := by
  have hmul : 3*h≤h*(h-1) := by
    rw [Nat.mul_comm 3 h]
    exact Nat.mul_le_mul_left h (by omega)
  omega

theorem threshold_form (n k e r : Nat) (hn : n=k+r)
    (h : 3*n≤2*e+r+2) : 2*n+k≤2*e+2 := by omega

-- Parity at maximum degree four after the graph-theoretic low exclusions.
theorem quartic_counts (n e c : Nat) (hc : c≤3)
    (hhand : 2*e+c=4*n) : (c=0 ∧ e=2*n) ∨ (c=2 ∧ e+1=2*n) := by omega

-- At n>=23 a complete high graph or complete upper graph is already too dense
-- to realize the low-density alternative. The high-graph case has h>=n-4;
-- the upper-graph case has h>=n-6 and n>=23, so 6h>4n.
theorem dense_high (n e h : Nat) (hn : 23≤n) (hh : n≤h+4)
    (hs : h*(h-1)≤2*e) : 2*n<e := by
  have hm : 6*h≤h*(h-1) := by
    rw [Nat.mul_comm 6 h]
    exact Nat.mul_le_mul_left h (by omega)
  omega

theorem dense_upper (n e h : Nat) (hn : 23≤n) (hh : n≤h+6)
    (hs : h*(h-1)≤2*e) : 2*n<e := by
  have hm : 6*h≤h*(h-1) := by
    rw [Nat.mul_comm 6 h]
    exact Nat.mul_le_mul_left h (by omega)
  omega

-- Singleton immediate upper class above degree three: other vertices above
-- degree four pay enough surplus to overcome all low deficits.
theorem singleton_four (n e l c z X : Nat) (hn : 23≤n)
    (hl : l≤2) (hc : c≤7) (hs : n=l+c+1+z) (hx : z≤X)
    (hhand : 2*e+2*l+c=4*n+X) : 2*n<e := by omega

theorem singleton_higher (n e l c z X : Nat) (hn : 23≤n)
    (hl : l≤2) (hc : c≤9) (hs : n=l+c+1+z) (hx : 1+2*z≤X)
    (hhand : 2*e+2*l+c=4*n+X) : 2*n<e := by omega

-- In the remaining low-density branch, at most three vertices have degree
-- below four, total deficit <=5. A positive high excess forces a large S4;
-- its next class cannot be a singleton, by the upward-incidence size bound.
theorem low_density_four_class (n e l c b h X q : Nat)
    (hn : 23≤n) (hl : l+c≤3) (hd : 2*l+c≤5)
    (hs : n=l+c+b+h) (hh : h≤X) (hq : q≤4+X)
    (he : e≤2*n) (hhand : 2*e+2*l+c=4*n+X) :
    15≤b ∧ q+5<b := by omega

theorem no_lower_positive_surplus (n e X : Nat) (hx : 0<X)
    (hhand : 2*e=4*n+X) : 2*n<e := by omega

#print axioms two_members_length
#print axioms leaf_nonincident_bound
#print axioms noncomplete_high_bound
#print axioms complete_high_bound
#print axioms threshold_form
#print axioms quartic_counts
#print axioms dense_high
#print axioms dense_upper
#print axioms singleton_four
#print axioms singleton_higher
#print axioms low_density_four_class
#print axioms no_lower_positive_surplus
end CLZDiagonal69
