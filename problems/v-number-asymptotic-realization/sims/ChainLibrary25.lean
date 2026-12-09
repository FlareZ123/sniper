import Lean

namespace ChainLibrary25

/-- A rank transition either stays at a cheap-stay row or switches strictly
    upward between two cheap-switch rows. -/
def Compatible (b : Nat → Nat → Bool) (j i k : Nat) : Prop :=
  (i = k ∧ b i j = true) ∨ (i < k ∧ b i j = false ∧ b k j = false)

def skip (k i : Nat) : Nat := if i < k then i else i + 1

theorem skip_ne (k i : Nat) : skip k i ≠ k := by
  unfold skip
  split <;> omega

theorem skip_lt (k i m : Nat) (h : i < m - 1) : skip k i < m := by
  unfold skip
  split <;> omega

theorem skip_strict (k i j : Nat) (h : i < j) : skip k i < skip k j := by
  unfold skip
  split <;> split <;> omega

theorem last_false (b : Nat → Bool) (m : Nat) :
    (∀ i, i < m → b i = true) ∨
    ∃ k, k < m ∧ b k = false ∧ ∀ i, i < m → k < i → b i = true := by
  induction m with
  | zero => exact Or.inl (by intro i h; omega)
  | succ m ih =>
    cases hbm : b m with
    | false => exact Or.inr ⟨m, by omega, hbm, by intro i hi hki; omega⟩
    | true =>
      rcases ih with ha | ⟨k, hk, hbk, hmax⟩
      · left
        intro i hi
        by_cases he : i = m
        · simpa [he] using hbm
        · exact ha i (by omega)
      · right
        refine ⟨k, by omega, hbk, ?_⟩
        intro i hi hki
        by_cases he : i = m
        · simpa [he] using hbm
        · exact hmax i (by omega) hki

/-- The deletion-of-last-bad-row construction. This is a universal finite
    path existence theorem, not an enumeration of Boolean matrices. -/
theorem compatible_path (b : Nat → Nat → Bool) (m s : Nat) (hm : s < m) :
    ∃ p : Nat → Nat,
      (∀ j, j ≤ s → p j < m) ∧
      (∀ j, j < s → Compatible b (j+1) (p j) (p (j+1))) := by
  induction s generalizing m b with
  | zero =>
      exact ⟨fun _ => 0, by intro j hj; omega, by intro j hj; omega⟩
  | succ s ih =>
      rcases last_false (fun i => b i (s+1)) m with ha | ⟨k, hk, hbk, hmax⟩
      · obtain ⟨p, hp, hc⟩ := ih b m (by omega)
        let q : Nat → Nat := fun j => if j ≤ s then p j else p s
        refine ⟨q, ?_, ?_⟩
        · intro j hj
          dsimp [q]
          split
          · exact hp j (by assumption)
          · exact hp s (by omega)
        · intro j hj
          by_cases hj' : j < s
          · have h1 : j ≤ s := by omega
            have h2 : j+1 ≤ s := by omega
            simpa [q, h1, h2] using hc j hj'
          · have he : j = s := by omega
            subst j
            have hs : ¬ s+1 ≤ s := by omega
            simp only [q, Nat.le_refl, ite_true, hs, ite_false]
            exact Or.inl ⟨rfl, ha (p s) (hp s (by omega))⟩
      · let b' : Nat → Nat → Bool := fun i j => b (skip k i) j
        obtain ⟨p, hp, hc⟩ := ih b' (m-1) (by omega)
        let e := skip k (p s)
        have hem : e < m := skip_lt k (p s) m (hp s (by omega))
        have hne : e ≠ k := skip_ne k (p s)
        let q : Nat → Nat := fun j => if j ≤ s then skip k (p j)
                                      else if b e (s+1) then e else k
        refine ⟨q, ?_, ?_⟩
        · intro j hj
          dsimp [q]
          split
          · exact skip_lt k (p j) m (hp j (by assumption))
          · split
            · exact hem
            · exact hk
        · intro j hj
          by_cases hj' : j < s
          · have h1 : j ≤ s := by omega
            have h2 : j+1 ≤ s := by omega
            simp only [q, h1, h2, ite_true]
            rcases hc j hj' with ⟨heq, hb⟩ | ⟨hlt, hb1, hb2⟩
            · exact Or.inl ⟨congrArg (skip k) heq, hb⟩
            · exact Or.inr ⟨skip_strict k _ _ hlt, hb1, hb2⟩
          · have he : j = s := by omega
            subst j
            have hs : ¬ s+1 ≤ s := by omega
            simp only [q, Nat.le_refl, ite_true, hs, ite_false]
            change Compatible b (s+1) e (if b e (s+1) then e else k)
            cases hbe : b e (s+1) with
            | true =>
                simp only [ite_true]
                exact Or.inl ⟨rfl, hbe⟩
            | false =>
                simp only [Bool.false_eq_true, ite_false]
                have hlt : e < k := by
                  by_cases hn : e < k
                  · exact hn
                  · have hke : k < e := by omega
                    have ht := hmax e hem hke
                    rw [hbe] at ht
                    contradiction
                exact Or.inr ⟨hlt, hbe, hbk⟩

/-- The two endpoint costs of a compatible transition equal twice its
    actual witness cost, with no numerical approximation. -/
def cap (a v : Nat) : Nat := min v (2*a-1)

theorem stay_cost (a v : Nat) (h : v ≤ 2*a-1) :
    2*v = cap a v + cap a v := by
  simp [cap, Nat.min_eq_left h]
  omega

theorem switch_cost (a b v w : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hva : 2*a-1 ≤ v) (hwb : 2*b-1 ≤ w) :
    2*(a+b-1) = cap a v + cap b w := by
  simp [cap, Nat.min_eq_right hva, Nat.min_eq_right hwb]
  omega

theorem average_bound (cost x y : Nat) (h : 2*cost=x+y) :
    cost ≤ max x y := by omega

theorem ratio_bound (p q pad V D U R : Nat) (hpq : q ≤ p)
    (hv : V ≤ pad+1+U) (hd : pad+1+R ≤ D) (hw : q*U ≤ p*R) :
    q*V ≤ p*D := by
  calc
    q*V ≤ q*(pad+1+U) := Nat.mul_le_mul_left q hv
    _ = q*(pad+1)+q*U := by rw [Nat.mul_add]
    _ ≤ p*(pad+1)+p*R := Nat.add_le_add (Nat.mul_le_mul_right (pad+1) hpq) hw
    _ = p*(pad+1+R) := by simp only [Nat.mul_add]
    _ ≤ p*D := Nat.mul_le_mul_left p hd

/-- At saturated high/cubic path cost, a row using only high/medium
    labels contradicts the shared all-odd discount bound. -/
theorem no_cubic_free_row (h u w : Nat) (hu : 1 ≤ u)
    (hstock : 17*h+3*u ≤ 7*(2*(h+u)+2))
    (hreg : 12*(h+u) ≤ 12*h+2*u+2*w)
    (hv : 17*h+3*u+5*w ≤ 18*(h+u)) : False := by
  omega

theorem no_cubic_free_row_with_allfield (h u w q : Nat) (hu : 1 ≤ u)
    (hstock : 17*h+3*u ≤ 7*(2*(h+u)+2))
    (hreg : 12*(h+u)+5*q ≤ 12*h+2*u+2*w)
    (hv : 17*h+3*u+5*w ≤ 18*(h+u)+6*q) : False := by omega

theorem allfield_exception (h u : Nat) (hh : 1 ≤ h) (hu : 1 ≤ u ∧ u ≤ 4)
    (hstock : 23*h+3*u ≤ 3*(2*(h+u)+2)) : h=1 ∧ u=4 := by omega

theorem odd_cubic_exception (h u : Nat) (hh : 1 ≤ h) (hu : 1 ≤ u ∧ u ≤ 3)
    (hstock : 17*h+3*u ≤ 3*(2*(h+u)+2)) : h=1 ∧ (u=2 ∨ u=3) := by omega

theorem odd_medium_exception (h : Nat) (hstock : 17*h+13 ≤ 7*(2*(h+1)+2)) : h ≤ 5 := by omega

theorem odd_medium_attains (h : Nat) (hh : 1 ≤ h ∧ h ≤ 5) :
    let m := 2*(h+1)+2
    let V := m-1+17*h+13
    let D := m-1+12*h+10
    let W := m-2+7*m
    V=19*h+16 ∧ D=14*h+13 ∧ V-D=5*h+3 ∧ V≤W+1 := by
  dsimp
  omega

theorem allfield_replace_five (h u : Nat) (hu : 5 ≤ u) :
    19*(h+1)+4*(u-5)+2 ≤ 19*h+4*u+1 ∧
    6*h+u < 6*(h+1)+(u-5) := by omega

theorem odd_replace_four (h u : Nat) (hu : 4 ≤ u) :
    14*(h+1)+4*(u-4)+2 ≤ 14*h+4*u+1 ∧
    5*h+u < 5*(h+1)+(u-4) := by omega

theorem odd_allfield_label_dominated (h u q : Nat) (hq : 1 ≤ q) :
    14*(h+q)+4*(u+q)+2 ≤ 14*h+4*u+19*q+1 ∧
    5*(h+q)+(u+q) = 5*h+u+6*q := by omega

#print axioms compatible_path
#print axioms stay_cost
#print axioms switch_cost
#print axioms average_bound
#print axioms ratio_bound
#print axioms no_cubic_free_row
#print axioms no_cubic_free_row_with_allfield
#print axioms allfield_exception
#print axioms odd_cubic_exception
#print axioms odd_medium_exception
#print axioms odd_medium_attains
#print axioms allfield_replace_five
#print axioms odd_replace_four
#print axioms odd_allfield_label_dominated
end ChainLibrary25
