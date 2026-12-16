import Std

namespace BadKernel55

-- All natural numbers: the triangular count of unordered pairs.
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

theorem tri_succ (n : Nat) : tri (n+1) = tri n + n := rfl
theorem tri_lower (n : Nat) : n ≤ tri n + 1 := by
  cases n with
  | zero => simp [tri]
  | succ n => simp only [tri]; omega

-- Algebraic lower/upper range of Q-d+1+2L, with m=n-1.
theorem range_core (m d a l q : Nat)
    (_hm : 1 ≤ m) (hda : d+a=m) (hl : l+1≤m)
    (hlo : tri d ≤ q) (hhi : q+tri a≤tri m) :
    d≤q+1+2*l ∧ q+1+2*l≤tri (m+1)+d := by
  have hd := tri_lower d
  have ha := tri_lower a
  rw [tri_succ]
  omega

theorem literal_range (m d a l q : Nat)
    (hm : 1 ≤ m) (hda : d+a=m) (hl : l+1≤m)
    (hlo : tri d ≤ q) (hhi : q+tri a≤tri m) :
    q+1+2*l-d≤tri (m+1) ∧ (q+1+2*l-d)+d=q+1+2*l := by
  obtain ⟨hlow,hup⟩ := range_core m d a l q hm hda hl hlo hhi
  omega

-- One nonadjacent outer pair, using the left and right adjacent comparisons.
def leftTerm (x xNext y : Nat) : Nat := if x>xNext ∧ x>y then 1 else 0
def rightTerm (x yPrev y : Nat) : Nat := if yPrev>y ∧ x<y then 1 else 0

theorem exclusive_outer_pair (x xNext yPrev y : Nat) :
    leftTerm x xNext y + rightTerm x yPrev y ≤ 1 := by
  unfold leftTerm rightTerm
  split <;> split <;> omega

theorem descent_pair_unit (x xNext yPrev y : Nat)
    (h1 : x>xNext) (h2 : yPrev>y) (hne : x≠y) :
    leftTerm x xNext y + rightTerm x yPrev y = 1 := by
  unfold leftTerm rightTerm
  split <;> split <;> omega

theorem ascent_pair_hole (x xNext yPrev y : Nat)
    (h1 : x≤xNext) (h2 : yPrev≤y) :
    leftTerm x xNext y + rightTerm x yPrev y = 0 := by
  simp [leftTerm, rightTerm, show ¬ x>xNext by omega, show ¬ yPrev>y by omega]

-- If both occurrence count lists are compared through the implication
-- that a positive count on a long increasing word implies a positive
-- count on the zero witness, a nonnegative integral expression cannot
-- separate them.  The actual flagged-pattern embedding is analytic.
def total : List (Nat × Nat) → Nat
  | [] => 0
  | (c,k)::tail => c*k + total tail

theorem positivity_transfer (terms : List (Nat × Nat × Nat))
    (h : ∀ t ∈ terms, t.2.1>0 → t.2.2>0) :
    total (terms.map fun t => (t.1,t.2.1)) > 0 →
    total (terms.map fun t => (t.1,t.2.2)) > 0 := by
  induction terms with
  | nil => simp [total]
  | cons t ts ih =>
    intro hp
    have ht : t.2.1>0 → t.2.2>0 := h t (by simp)
    have hts : ∀ s ∈ ts, s.2.1>0 → s.2.2>0 := fun s hs => h s (by simp [hs])
    simp only [List.map_cons, total] at hp ⊢
    by_cases hprod : t.1*t.2.1>0
    · have hc : t.1>0 := by
        by_cases hzero : t.1=0
        · simp [hzero] at hprod
        · omega
      have hk : t.2.1>0 := by
        by_cases hzero : t.2.1=0
        · simp [hzero] at hprod
        · omega
      have hnew := Nat.mul_pos hc (ht hk)
      omega
    · have hp' : total (List.map (fun t => (t.1,t.2.1)) ts)>0 := by omega
      have hnew := ih hts hp'
      omega

#print axioms tri_lower
#print axioms literal_range
#print axioms exclusive_outer_pair
#print axioms descent_pair_unit
#print axioms ascent_pair_hole
#print axioms positivity_transfer

end BadKernel55
