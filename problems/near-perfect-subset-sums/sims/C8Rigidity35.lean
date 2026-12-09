import Std
namespace C8Rigidity35
def Allowed (g h : Int) : Prop :=
  (g = 0 ∧ h = -1) ∨ (g = 2 ∧ h = 1) ∨ (g = -2 ∧ h = 1)
theorem evenD (R I Rp g h eps : Int) (hg : Allowed g h)
    (he : eps = 1 ∨ eps = -1)
    (hi : 0 < I) (hri : I ≤ R) (hr : R < 2*I)
    (heq : R = I → Rp = R)
    (eq1 : Rp + g*R - h*eps*I = 0)
    (eq2 : h*R + eps*(1+g)*I = 0) : False := by
  rcases hg with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    rcases he with rfl | rfl <;> simp at eq1 eq2
  all_goals first | omega | (have e : R = I := by omega; have e' := heq e; omega)
theorem oddE (A B C g h eps : Int) (hg : Allowed g h)
    (he : eps = 1 ∨ eps = -1)
    (ha : 0 < A) (hb : 0 ≤ B) (hbc : B ≤ C) (hc : 2*C < A)
    (eq1 : (1-g)*A = (2-h*eps)*(C-B))
    (eq2 : h*A + eps*(C+B+g*(C-B)) = 0) : False := by
  rcases hg with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    rcases he with rfl | rfl <;> simp at eq1 eq2 <;> omega
theorem evenE (A B C g h eps : Int) (hg : Allowed g h)
    (he : eps = 1 ∨ eps = -1)
    (ha : 0 < A) (hb : 0 < B) (hc0 : 0 ≤ C) (hc : 2*C < A)
    (hz : C = 0 → B = 2*A)
    (eq1 : (1-g)*A = (2+h*eps)*(C+B))
    (eq2 : h*A + eps*(-(1+g)*C+(1-g)*B) = 0) : False := by
  rcases hg with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    rcases he with rfl | rfl <;> simp at eq1 eq2
  all_goals first | omega | (have e : C = 0 := by omega; have e' := hz e; omega)
def rise2 (X : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rise2 X n * (X+2*n)
theorem rise2_pos (X n : Nat) (h : 0 < X) : 0 < rise2 X n := by
  induction n with
  | zero => simp [rise2]
  | succ n ih => simp only [rise2]; exact Nat.mul_pos ih (by omega)
def weighted : List (Int × Int) → Int
  | [] => 0
  | (a,w)::xs => a*w + weighted xs
theorem weighted_nonneg (xs : List (Int × Int))
    (h : ∀ a w, (a,w) ∈ xs → 0 ≤ a ∧ 0 < w) : 0 ≤ weighted xs := by
  induction xs with
  | nil => simp [weighted]
  | cons p xs ih =>
    obtain ⟨a,w⟩ := p
    have hp := h a w (by simp)
    have ht := ih (by intro a w hm; exact h a w (by simp [hm]))
    simp only [weighted]
    exact Int.add_nonneg (Int.mul_nonneg hp.1 (Int.le_of_lt hp.2)) ht
theorem weighted_pos (xs : List (Int × Int))
    (h : ∀ a w, (a,w) ∈ xs → 0 ≤ a ∧ 0 < w)
    (hp : ∃ a w, (a,w) ∈ xs ∧ 0 < a) : 0 < weighted xs := by
  induction xs with
  | nil => simp at hp
  | cons p xs ih =>
    obtain ⟨a,w⟩ := p
    have hh := h a w (by simp)
    have ht : ∀ a w, (a,w) ∈ xs → 0 ≤ a ∧ 0 < w := by
      intro a w hm; exact h a w (by simp [hm])
    obtain ⟨b,v,hm,hb⟩ := hp
    simp only [List.mem_cons] at hm
    rcases hm with heq | hm
    · have ha : 0 < a := by cases heq; exact hb
      have hw := Int.mul_pos ha hh.2
      have htail := weighted_nonneg xs ht
      simp only [weighted]
      omega
    · have htail := ih ht ⟨b,v,hm,hb⟩
      have hw := Int.mul_nonneg hh.1 (Int.le_of_lt hh.2)
      simp only [weighted]
      omega
#print axioms evenD
#print axioms oddE
#print axioms evenE
#print axioms rise2_pos
#print axioms weighted_pos
end C8Rigidity35
