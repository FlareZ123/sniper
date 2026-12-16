import Std

namespace JointReflection46

-- The three anchors inside one triple of disjoint original masks.  Each
-- reflected extra avoiding the third group yields a distinct common-target
-- representation.  Thus n12+n13+n23 <= K=k-2.
theorem tripleSizes (K a b c n12 n13 n23 : Nat)
    (h12 : K <= n12 + c) (h13 : K <= n13 + b)
    (h23 : K <= n23 + a) (hcap : n12+n13+n23 <= K) :
    2*K <= a+b+c := by omega

theorem tripleDeficits (K a b c n12 n13 n23 : Nat)
    (h12 : K <= n12 + c) (h13 : K <= n13 + b)
    (h23 : K <= n23 + a) (hcap : n12+n13+n23 <= K) :
    (K-a)+(K-b)+(K-c) <= K := by omega

theorem sum_le_length_mul (l : List Nat) (d : Nat)
    (h : ∀ x ∈ l, x ≤ d) : l.sum ≤ l.length*d := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem sortedDeficitBound (K a b c : Nat) (l : List Nat)
    (ha : c ≤ a) (hb : c ≤ b) (h : a+b+c ≤ K)
    (hl : ∀ x ∈ l, x ≤ c) :
    (a::b::c::l).sum ≤ K + l.length*(K/3) := by
  have hc : c ≤ K/3 := by omega
  have hsum := sum_le_length_mul l c hl
  have hmul := Nat.mul_le_mul_left l.length hc
  simp only [List.sum_cons]
  omega

theorem sizePlusDeficit (K : Nat) (l : List Nat) :
    l.length*K ≤ l.sum + (l.map (fun x => K-x)).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.length_cons, Nat.add_mul, Nat.one_mul, List.sum_cons, List.map_cons]
    omega

-- Sorted smallest three sizes; all later sizes >= c.  This verifies the
-- integer-rounded quadratic bound, with no fixed choice of k or q.
theorem quadraticBound (K a b c : Nat) (l : List Nat)
    (ha : a ≤ c) (hb : b ≤ c)
    (h : (K-a)+(K-b)+(K-c) ≤ K)
    (hl : ∀ x ∈ l, c ≤ x) :
    (l.length+2)*K - l.length*(K/3) ≤ (a::b::c::l).sum := by
  have hd := sortedDeficitBound K (K-a) (K-b) (K-c)
    (l.map (fun x => K-x)) (by omega) (by omega) h (by
      intro x hx
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      have hy' := hl y hy
      omega)
  simp only [List.length_map] at hd
  have hp := sizePlusDeficit K (a::b::c::l)
  simp only [List.map_cons] at hp
  simp only [List.length_cons, Nat.add_mul, Nat.one_mul] at hp ⊢
  omega

theorem fiveBound (a b c : Nat) (l : List Nat)
    (hLen : l.length = 2) (ha : a ≤ c) (hb : b ≤ c)
    (h : (3-a)+(3-b)+(3-c) ≤ 3)
    (hl : ∀ x ∈ l, c ≤ x) :
    10 ≤ (a::b::c::l).sum := by
  have hq := quadraticBound 3 a b c l ha hb h hl
  rw [hLen] at hq
  exact hq

theorem sixBound (a b c : Nat) (l : List Nat)
    (hLen : l.length = 3) (ha : a ≤ c) (hb : b ≤ c)
    (h : (3-a)+(3-b)+(3-c) ≤ 3)
    (hl : ∀ x ∈ l, c ≤ x) :
    12 ≤ (a::b::c::l).sum := by
  have hq := quadraticBound 3 a b c l ha hb h hl
  rw [hLen] at hq
  exact hq

theorem oneSingleton (a b c : Nat) (h : a = 1) (hb : b ≤ 2) (hc : c ≤ 2) :
    ¬ ((3-a)+(3-b)+(3-c) ≤ 3) := by omega

theorem equalityThreePairs (n12 n13 n23 : Nat)
    (h12 : 3 ≤ n12+2) (h13 : 3 ≤ n13+2) (h23 : 3 ≤ n23+2)
    (hcap : n12+n13+n23 ≤ 3) :
    n12 = 1 ∧ n13 = 1 ∧ n23 = 1 := by omega

#print axioms tripleSizes
#print axioms tripleDeficits
#print axioms sortedDeficitBound
#print axioms quadraticBound
#print axioms fiveBound
#print axioms sixBound
#print axioms oneSingleton
#print axioms equalityThreePairs

end JointReflection46
