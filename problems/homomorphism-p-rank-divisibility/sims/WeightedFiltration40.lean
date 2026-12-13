import Std

/-! Abstract graded-operation argument for the unrestricted order theorem.
The group-theoretic construction of the filtration, Hall collection and the
verification that its two operations satisfy these hypotheses are analytic. -/
namespace WeightedFiltration40

variable {E : Type}

def powIter (P : E → E) : Nat → E → E
  | 0, x => x
  | j+1, x => P (powIter P j x)

def brPrefix (T : Nat → E → E) : Nat → E → E
  | 0, x => x
  | k+1, x => T k (brPrefix T k x)

theorem pow_zero (P : E → E) (z : E) (hz : P z = z) (j : Nat) :
    powIter P j z = z := by
  induction j with
  | zero => rfl
  | succ j ih => simp [powIter, ih, hz]

theorem pow_comm (P Q : E → E) (hc : ∀ x, P (Q x) = Q (P x))
    (j : Nat) (x : E) : powIter P j (Q x) = Q (powIter P j x) := by
  induction j with
  | zero => rfl
  | succ j ih => simp [powIter, ih, hc]

def rect (P : E → E) (T : Nat → E → E) (x : E) (k l : Nat) : E :=
  powIter P l (brPrefix T k x)

theorem rect_v (P : E → E) (T : Nat → E → E) (x : E) (k l : Nat) :
    rect P T x k (l+1) = P (rect P T x k l) := rfl

theorem rect_h (P : E → E) (T : Nat → E → E)
    (hc : ∀ i x, P (T i x) = T i (P x)) (x : E) (k l : Nat) :
    rect P T x (k+1) l = T k (rect P T x k l) := by
  simp only [rect, brPrefix]
  exact pow_comm P (T k) (hc k) l (brPrefix T k x)

theorem propagate (v : Nat → E) (z : E)
    (hz : ∀ n, v n = z → v (n+1) = z) {a b : Nat}
    (hab : a ≤ b) (ha : v a = z) : v b = z := by
  induction b with
  | zero =>
    have heq : a = 0 := by omega
    simpa [heq] using ha
  | succ b ih =>
    by_cases h : a = b+1
    · simpa [h] using ha
    · exact hz b (ih (by omega))

theorem rectangle_survival (P : E → E) (T : Nat → E → E) (z x : E)
    (hp : P z = z) (ht : ∀ i, T i z = z)
    (hc : ∀ i x, P (T i x) = T i (P x))
    (r j : Nat) (hne : rect P T x r j ≠ z)
    (k l : Nat) (hk : k ≤ r) (hl : l ≤ j) : rect P T x k l ≠ z := by
  intro hzero
  have hright : rect P T x r l = z := by
    apply propagate (fun u => rect P T x u l) z _ hk hzero
    intro n h
    rw [rect_h P T hc x n l, h, ht]
  apply hne
  apply propagate (fun u => rect P T x r u) z _ hl hright
  intro n h
  rw [rect_v, h, hp]

theorem pow_add (P : E → E) (a b : Nat) (x : E) :
    powIter P (a+b) x = powIter P b (powIter P a x) := by
  induction b with
  | zero => rfl
  | succ b ih => simp [powIter, ih]

theorem power_count_lt (P : E → E) (z x : E) (hp : P z = z)
    (s j : Nat) (hnil : ∀ x, powIter P s x = z)
    (hne : powIter P j x ≠ z) : j < s := by
  by_cases h : j < s
  · exact h
  · have hs : s ≤ j := by omega
    have hsplit : j = s+(j-s) := by omega
    have eq : powIter P j x = powIter P (s+(j-s)) x := congrArg (fun n => powIter P n x) hsplit
    rw [eq, pow_add, hnil, pow_zero P z hp] at hne
    exact False.elim (hne rfl)

/-- The nonzero prefix rectangle covers every degree when its width is at
least the spacing of the power operation. No division or approximation. -/
theorem interval_cover (d r j n : Nat) (hw : d ≤ r+1)
    (hlo : 2 ≤ n) (hhi : n ≤ 2+r+j*d) :
    ∃ k l : Nat, k ≤ r ∧ l ≤ j ∧ n = 2+k+l*d := by
  induction j with
  | zero => exact ⟨n-2, 0, by simp at hhi; omega, by omega, by simp; omega⟩
  | succ j ih =>
    by_cases h : n ≤ 2+r+j*d
    · obtain ⟨k,l,hk,hl,heq⟩ := ih h
      exact ⟨k,l,hk,by omega,heq⟩
    · have hmul : (j+1)*d = j*d+d := by rw [Nat.add_mul, Nat.one_mul]
      rw [hmul] at hhi
      have hn : 2+(j+1)*d ≤ n := by rw [hmul]; omega
      let k := n-(2+(j+1)*d)
      refine ⟨k,j+1,?_,by omega,?_⟩
      · dsimp [k]; rw [hmul]; omega
      · dsimp [k]; omega

/-- A terminal degree at or beyond s*d+1 and fewer than s powers forces
at least d consecutive commutator-prefix grades. -/
theorem width_from_degree (d s r j : Nat) (hj : j < s)
    (hdegree : s*d+1 ≤ 2+r+j*d) : d ≤ r+1 := by
  have hj' : j+1 ≤ s := by omega
  have hmul : (j+1)*d ≤ s*d := Nat.mul_le_mul_right d hj'
  rw [Nat.add_mul, Nat.one_mul] at hmul
  omega

/-- Hall-term weight estimate: p^a >= a(p-1)+1. -/
theorem bernoulli_nat (p a : Nat) (hp : 1 ≤ p) : a*(p-1)+1 ≤ p^a := by
  induction a with
  | zero => simp
  | succ a ih =>
    have hp' : p = (p-1)+1 := by omega
    calc
      (a+1)*(p-1)+1 = (a*(p-1)+1)+(p-1) := by rw [Nat.add_mul, Nat.one_mul]; omega
      _ ≤ p^a+(p-1) := Nat.add_le_add_right ih _
      _ ≤ p^a + p^a*(p-1) := by
        have hx : 1 ≤ p^a := by exact Nat.pow_pos (by omega)
        have h := Nat.mul_le_mul_right (p-1) hx
        simpa using Nat.add_le_add_left h (p^a)
      _ = p^(a+1) := by
        rw [Nat.pow_succ]
        calc
          p^a + p^a*(p-1) = p^a*1 + p^a*(p-1) := by simp
          _ = p^a*(1+(p-1)) := by rw [Nat.mul_add]
          _ = p^a*p := by congr 1; omega

theorem hall_weight (p s a i : Nat) (hp : 1 ≤ p) (ha : a ≤ s)
    (hi : p^a ≤ i) : s*(p-1)+1 ≤ i+(s-a)*(p-1) := by
  have h := Nat.le_trans (bernoulli_nat p a hp) hi
  have heq : s = a+(s-a) := by omega
  have hmul : s*(p-1) = a*(p-1)+(s-a)*(p-1) := by
    calc
      s*(p-1) = (a+(s-a))*(p-1) := congrArg (fun x => x*(p-1)) heq
      _ = _ := Nat.add_mul _ _ _
  omega

/-- Main abstract certificate: every grade between 2 and the terminal
surviving degree is occupied by a nonzero rectangle entry. -/
theorem surviving_degrees (P : E → E) (T : Nat → E → E) (z x : E)
    (hp : P z = z) (ht : ∀ i, T i z = z)
    (hc : ∀ i x, P (T i x) = T i (P x))
    (d s r j : Nat) (hnil : ∀ x, powIter P s x = z)
    (hne : rect P T x r j ≠ z)
    (hdegree : s*d+1 ≤ 2+r+j*d) :
    ∀ n, 2 ≤ n → n ≤ 2+r+j*d →
      ∃ k l, k ≤ r ∧ l ≤ j ∧ n = 2+k+l*d ∧ rect P T x k l ≠ z := by
  have hj : j < s := power_count_lt P z (brPrefix T r x) hp s j hnil hne
  have hw : d ≤ r+1 := width_from_degree d s r j hj hdegree
  intro n hlo hhi
  obtain ⟨k,l,hk,hl,heq⟩ := interval_cover d r j n hw hlo hhi
  exact ⟨k,l,hk,hl,heq,rectangle_survival P T z x hp ht hc r j hne k l hk hl⟩

end WeightedFiltration40

#print axioms WeightedFiltration40.pow_comm
#print axioms WeightedFiltration40.rectangle_survival
#print axioms WeightedFiltration40.power_count_lt
#print axioms WeightedFiltration40.interval_cover
#print axioms WeightedFiltration40.width_from_degree
#print axioms WeightedFiltration40.bernoulli_nat
#print axioms WeightedFiltration40.hall_weight
#print axioms WeightedFiltration40.surviving_degrees
