import Std

namespace VariableBlockBudget10

/-! Independent finite local certificates and arbitrary-size domination accounting.
The graph assembly (tree, degree and matching) is described in the companion
manuscript; these declarations explicitly separate that structural obligation. -/

def aTree (v : Fin 5) : List (Fin 5) :=
  match v.val with
  | 0 => [1,4] | 1 => [0,2,3] | 2 => [1] | 3 => [1] | _ => [0]
def aMate (v : Fin 5) : List (Fin 5) :=
  match v.val with
  | 0 => [2] | 1 => [] | 2 => [0] | 3 => [4] | _ => [3]
def bTree (v : Fin 8) : List (Fin 8) :=
  match v.val with
  | 0 => [1,5,7] | 1 => [0,2,4] | 2 => [1,3] | 3 => [2]
  | 4 => [1] | 5 => [0,6] | 6 => [5] | _ => [0]
def bMate (v : Fin 8) : List (Fin 8) :=
  match v.val with
  | 0 => [2] | 1 => [5] | 2 => [0] | 3 => [6]
  | 4 => [7] | 5 => [1] | 6 => [3] | _ => [4]
def aClosed (v : Fin 5) : List (Fin 5) := v :: (aTree v ++ aMate v)
def bClosed (v : Fin 8) : List (Fin 8) := v :: (bTree v ++ bMate v)
def aProtected (v : Fin 5) : Prop := 2 ≤ v.val
def bProtected (v : Fin 8) : Prop := v.val ≠ 3 ∧ v.val ≠ 5
instance (v : Fin 5) : Decidable (aProtected v) := inferInstanceAs (Decidable (2 ≤ v.val))
instance (v : Fin 8) : Decidable (bProtected v) := inferInstanceAs (Decidable (v.val ≠ 3 ∧ v.val ≠ 5))

theorem aTree_symm : ∀ v w : Fin 5, w ∈ aTree v ↔ v ∈ aTree w := by decide
theorem bTree_symm : ∀ v w : Fin 8, w ∈ bTree v ↔ v ∈ bTree w := by decide
theorem aMate_symm : ∀ v w : Fin 5, w ∈ aMate v ↔ v ∈ aMate w := by decide
theorem bMate_symm : ∀ v w : Fin 8, w ∈ bMate v ↔ v ∈ bMate w := by decide
theorem aMate_unique : ∀ v : Fin 5, (aMate v).length = (if v=1 then 0 else 1) := by decide
theorem bMate_unique : ∀ v : Fin 8, (bMate v).length = 1 := by decide
theorem aDisjoint : ∀ v w : Fin 5, w ∈ aMate v → w ≠ v ∧ w ∉ aTree v := by decide
theorem bDisjoint : ∀ v w : Fin 8, w ∈ bMate v → w ≠ v ∧ w ∉ bTree v := by decide
theorem aDegree : ∀ v : Fin 5, (aTree v).length + (if v=0 then 1 else 0) ≤ 3 := by decide
theorem bDegree : ∀ v : Fin 8, (bTree v).length + (if v=3 then 2 else if v=5 then 1 else 0) ≤ 3 := by decide
theorem aNoOne : ∀ d : Fin 5, ∃ p : Fin 5, aProtected p ∧ d ∉ aClosed p := by decide
theorem bNoTwo : ∀ d e : Fin 8, ∃ p : Fin 8, bProtected p ∧ d ∉ bClosed p ∧ e ∉ bClosed p := by decide
theorem aUpper : ∀ p : Fin 5, ∃ d : Fin 5, d ∈ ([0,1] : List (Fin 5)) ∧ d ∈ aClosed p := by decide
theorem bUpper : ∀ p : Fin 8, ∃ d : Fin 8, d ∈ ([0,1,3] : List (Fin 8)) ∧ d ∈ bClosed p := by decide

theorem aLower (D : List (Fin 5))
    (h : ∀ p, aProtected p → ∃ d ∈ D, d ∈ aClosed p) : 2 ≤ D.length := by
  cases D with
  | nil =>
    obtain ⟨d,hd,_⟩ := h 2 (by decide)
    simp at hd
  | cons x xs =>
    cases xs with
    | nil =>
      obtain ⟨p,hp,hn⟩ := aNoOne x
      obtain ⟨d,hd,hc⟩ := h p hp
      simp at hd
      subst d
      exact False.elim (hn hc)
    | cons y ys => simp

theorem bLower (D : List (Fin 8))
    (h : ∀ p, bProtected p → ∃ d ∈ D, d ∈ bClosed p) : 3 ≤ D.length := by
  cases D with
  | nil =>
    obtain ⟨d,hd,_⟩ := h 0 (by decide)
    simp at hd
  | cons x xs =>
    cases xs with
    | nil =>
      obtain ⟨p,hp,hn,_⟩ := bNoTwo x x
      obtain ⟨d,hd,hc⟩ := h p hp
      simp at hd
      subst d
      exact False.elim (hn hc)
    | cons y ys =>
      cases ys with
      | nil =>
        obtain ⟨p,hp,hx,hy⟩ := bNoTwo x y
        obtain ⟨d,hd,hc⟩ := h p hp
        simp at hd
        rcases hd with hd | hd <;> subst d
        · exact False.elim (hx hc)
        · exact False.elim (hy hc)
      | cons z zs => simp

theorem sum_map_length_lower {α : Type} (L : List (List α)) (k : Nat)
    (h : ∀ X ∈ L, k ≤ X.length) : k * L.length ≤ (L.map List.length).sum := by
  induction L with
  | nil => simp
  | cons X XS ih =>
    have hx := h X (by simp)
    have hs : ∀ Y ∈ XS, k ≤ Y.length := fun Y hy => h Y (by simp [hy])
    have hi := ih hs
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_one]
    omega

theorem arbitrary_partition_lower (AL : List (List (Fin 5))) (BL : List (List (Fin 8)))
    (ha : ∀ L ∈ AL, ∀ p, aProtected p → ∃ d ∈ L, d ∈ aClosed p)
    (hb : ∀ L ∈ BL, ∀ p, bProtected p → ∃ d ∈ L, d ∈ bClosed p) :
    2*AL.length + 3*BL.length ≤ (AL.map List.length).sum + (BL.map List.length).sum := by
  have h1 := sum_map_length_lower AL 2 (fun L hL => aLower L (ha L hL))
  have h2 := sum_map_length_lower BL 3 (fun L hL => bLower L (hb L hL))
  omega

/- Independent budget lemma: the thirteen consecutive even orders 56..80
all have feasible block counts. Adding two blocks of each kind adds 26
vertices and ten required dominating vertices. -/
def Budget (n m a : Nat) : Prop :=
  0 < m ∧ a % 2 = 0 ∧ a ≤ m+2 ∧ n = 8*m+5*a ∧
  3*m+2*a = (5*n+2)/13

theorem budget_step {n m a : Nat} (h : Budget n m a) : Budget (n+26) (m+2) (a+2) := by
  unfold Budget at *
  omega

theorem every_even_order (n : Nat) (he : n % 2 = 0) (hn : 56 ≤ n) :
    ∃ m a, Budget n m a := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 82
    · have hcases : n=56 ∨ n=58 ∨ n=60 ∨ n=62 ∨ n=64 ∨ n=66 ∨ n=68 ∨ n=70 ∨ n=72 ∨ n=74 ∨ n=76 ∨ n=78 ∨ n=80 := by omega
      rcases hcases with h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst n
      · exact ⟨7,0,by unfold Budget; decide⟩
      · exact ⟨6,2,by unfold Budget; decide⟩
      · exact ⟨5,4,by unfold Budget; decide⟩
      · exact ⟨4,6,by unfold Budget; decide⟩
      · exact ⟨8,0,by unfold Budget; decide⟩
      · exact ⟨7,2,by unfold Budget; decide⟩
      · exact ⟨6,4,by unfold Budget; decide⟩
      · exact ⟨5,6,by unfold Budget; decide⟩
      · exact ⟨9,0,by unfold Budget; decide⟩
      · exact ⟨8,2,by unfold Budget; decide⟩
      · exact ⟨7,4,by unfold Budget; decide⟩
      · exact ⟨6,6,by unfold Budget; decide⟩
      · exact ⟨10,0,by unfold Budget; decide⟩
    · have hsmall : n-26 < n := by omega
      obtain ⟨m,a,hb⟩ := ih (n-26) hsmall (by omega) (by omega)
      have hs := budget_step hb
      have heq : n-26+26=n := by omega
      rw [heq] at hs
      exact ⟨m+2,a+2,hs⟩

theorem strict_all_even (n : Nat) (he : n % 2 = 0) (hn : 82 ≤ n) :
    3*n < 8*((5*n+2)/13) := by omega

theorem exact_subsequence (m : Nat) : 13*(5*m+4) = 5*(13*m+10)+2 := by omega

#print axioms arbitrary_partition_lower
#print axioms strict_all_even
#print axioms aLower
#print axioms bLower
#print axioms every_even_order

end VariableBlockBudget10
