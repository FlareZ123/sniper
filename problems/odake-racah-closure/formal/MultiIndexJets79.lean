import Std

/-! Abstract finite jet-rank step in the arbitrary deletion q-Racah degree theorem.
    No special-function identities or determinant continuity are assumed proved here.
    The two rank assumptions are precisely the full-rank and lower-space rank
    conclusions established by the analytic degeneration in the accompanying proof. -/
namespace MultiIndexJets79

abbrev Vec (n : Nat) := Fin (n+1) → Rat

def e (n : Nat) (k : Fin (n+1)) : Vec n := fun i => if i = k then 1 else 0

def plus {n : Nat} (x y : Vec n) : Vec n := fun i => x i + y i

def IsOrder {n : Nat} (j : Vec n) (k : Fin (n+1)) : Prop :=
  j k ≠ 0 ∧ ∀ i, i.val < k.val → j i = 0

/-- The maximal-order vector necessarily has exact degree: the kernel of
    the first n jets intersects the lower-degree subspace trivially. -/
theorem maximal_order_exact (n : Nat) (T : Vec n → Vec n)
    (lowerRank : ∀ x : Vec n, x (Fin.last n) = 0 →
        (∀ i, i.val < n → T x i = 0) → x = fun _ => 0)
    (zeroJet : T (fun _ => 0) = fun _ => 0)
    (v : Vec n) (hv : T v = e n (Fin.last n)) :
    v (Fin.last n) ≠ 0 := by
  intro h
  have hz : v = fun _ => 0 := lowerRank v h (by
    intro i hi
    rw [hv]
    have hne : i ≠ Fin.last n := by
      intro he
      have := congrArg Fin.val he
      simp at this
      omega
    simp [e, hne])
  have he : T v (Fin.last n) = 1 := by rw [hv]; simp [e]
  rw [hz, zeroJet] at he
  exact (by decide : (0 : Rat) ≠ 1) he

/-- Every possible order below the dimension is attained by a vector with
    nonzero highest coordinate, given full jet rank and lower-space rank. -/
theorem realize_jet_order (n : Nat) (T : Vec n → Vec n)
    (surj : ∀ y : Vec n, ∃ x : Vec n, T x = y)
    (addJet : ∀ x y, T (plus x y) = plus (T x) (T y))
    (zeroJet : T (fun _ => 0) = fun _ => 0)
    (lowerRank : ∀ x : Vec n, x (Fin.last n) = 0 →
        (∀ i, i.val < n → T x i = 0) → x = fun _ => 0)
    (k : Fin (n+1)) : ∃ x : Vec n, x (Fin.last n) ≠ 0 ∧ IsOrder (T x) k := by
  obtain ⟨x, hx⟩ := surj (e n k)
  obtain ⟨v, hv⟩ := surj (e n (Fin.last n))
  have hvdeg := maximal_order_exact n T lowerRank zeroJet v hv
  by_cases hxdeg : x (Fin.last n) = 0
  · have hk : k ≠ Fin.last n := by
      intro hk
      subst k
      exact (maximal_order_exact n T lowerRank zeroJet x hx) hxdeg
    refine ⟨plus x v, ?_, ?_⟩
    · simp [plus, hxdeg]
      grind
    · rw [addJet, hx, hv]
      constructor
      · simp [plus, e, hk]
        grind
      · intro i hi
        have hik : i ≠ k := by
          intro h
          have := congrArg Fin.val h
          omega
        have hil : i ≠ Fin.last n := by
          intro h
          have := congrArg Fin.val h
          simp at this
          omega
        simp [plus, e, hik, hil]
        grind
  · refine ⟨x, hxdeg, ?_⟩
    rw [hx]
    constructor
    · simp [e]
    · intro i hi
      have hik : i ≠ k := by
        intro h
        have := congrArg Fin.val h
        omega
      simp [e, hik]

/-- No nonzero multiplier can vanish in every one of the first n+1 jets. -/
theorem exclude_full_vanishing (n : Nat) (T : Vec n → Vec n)
    (injective : ∀ x y, T x = T y → x = y)
    (zeroJet : T (fun _ => 0) = fun _ => 0)
    (x : Vec n) (hx : x (Fin.last n) ≠ 0) : ∃ i, T x i ≠ 0 := by
  classical
  by_cases h : ∃ i, T x i ≠ 0
  · exact h
  exfalso
  have hz : T x = T (fun _ => 0) := by
    rw [zeroJet]
    funext i
    by_cases hz : T x i = 0
    · exact hz
    · exact False.elim (h ⟨i, hz⟩)
  have := injective _ _ hz
  exact hx (congrArg (fun y : Vec n => y (Fin.last n)) this)

/-- Pairing the two terminating-series factors gives a polynomial in u. -/
theorem paired_factor (p r s q : Rat) (h : r*s = q) :
    (1-p*r)*(1-p*s) = 1+p*p*q-p*(r+s) := by grind

/-- The possible degrees are precisely the integer interval in the theorem. -/
theorem degree_range (ell j k : Nat) (_hj : 0 < j) (hk : k < j) :
    ell + j + ell + 1 ≤ 2*(ell+j)-k ∧ 2*(ell+j)-k ≤ 2*(ell+j) := by omega

theorem degree_range_converse (ell j d : Nat) (_hj : 0 < j)
    (hl : ell+j+ell+1 ≤ d) (hu : d ≤ 2*(ell+j)) :
    ∃ k < j, d = 2*(ell+j)-k := by
  exact ⟨2*(ell+j)-d, by omega, by omega⟩

theorem range_sum_monotone (n s t : Nat) (h : s ≤ t) :
    (List.range' s n).sum ≤ (List.range' t n).sum := by
  induction n generalizing s t with
  | zero => simp
  | succ n ih =>
    rw [List.range'_succ, List.range'_succ, List.sum_cons, List.sum_cons]
    have h' := ih (s+1) (t+1) (by omega)
    omega

theorem least_sorted_subset (l : List Nat) (s : Nat)
    (hs : ∀ a ∈ l, s ≤ a) (hp : l.Pairwise (· < ·)) :
    (List.range' s l.length).sum ≤ l.sum ∧
      ((List.range' s l.length).sum = l.sum → l = List.range' s l.length) := by
  induction l generalizing s with
  | nil => simp
  | cons a l ih =>
    have hsa : s ≤ a := hs a (by simp)
    have hpair := List.pairwise_cons.mp hp
    have hb : ∀ b ∈ l, a+1 ≤ b := by
      intro b hmem
      exact Nat.succ_le_of_lt (hpair.1 b hmem)
    have hrec := ih (a+1) hb hpair.2
    have hmon := range_sum_monotone l.length (s+1) (a+1) (by omega)
    simp only [List.length_cons, List.range'_succ, List.sum_cons]
    constructor
    · omega
    · intro he
      have ha : a = s := by omega
      subst a
      have hsum : (List.range' (s+1) l.length).sum = l.sum := by omega
      rw [hrec.2 hsum]
      simp

#print axioms least_sorted_subset
#print axioms maximal_order_exact
#print axioms realize_jet_order
#print axioms exclude_full_vanishing
#print axioms paired_factor
#print axioms degree_range
#print axioms degree_range_converse
end MultiIndexJets79
