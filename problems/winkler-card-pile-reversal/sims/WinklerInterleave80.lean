import Lean
namespace WinklerInterleave80
inductive Letter (A B C : Type) where
  | common : A → Letter A B C
  | left : B → Letter A B C
  | right : C → Letter A B C
def shared {A B : Type} : List (Sum A B) → List A
  | [] => []
  | Sum.inl a :: xs => a :: shared xs
  | Sum.inr _ :: xs => shared xs
def leftProj {A B C : Type} : List (Letter A B C) → List (Sum A B)
  | [] => []
  | Letter.common a :: xs => Sum.inl a :: leftProj xs
  | Letter.left b :: xs => Sum.inr b :: leftProj xs
  | Letter.right _ :: xs => leftProj xs
def rightProj {A B C : Type} : List (Letter A B C) → List (Sum A C)
  | [] => []
  | Letter.common a :: xs => Sum.inl a :: rightProj xs
  | Letter.left _ :: xs => rightProj xs
  | Letter.right c :: xs => Sum.inr c :: rightProj xs
theorem amalgamate {A B C : Type} (l : List (Sum A B)) (r : List (Sum A C))
    (h : shared l = shared r) :
    ∃ w : List (Letter A B C), leftProj w = l ∧ rightProj w = r := by
  induction l generalizing r with
  | nil =>
    induction r with
    | nil => exact ⟨[], rfl, rfl⟩
    | cons x xs ih =>
      cases x with
      | inl a => simp [shared] at h
      | inr c =>
        have h' : shared ([] : List (Sum A B)) = shared xs := by simpa [shared] using h
        obtain ⟨w, hw1, hw2⟩ := ih h'
        exact ⟨Letter.right c :: w, by simpa [leftProj] using hw1, by simp [rightProj, hw2]⟩
  | cons x xs ih =>
    cases x with
    | inr b =>
      have h' : shared xs = shared r := by simpa [shared] using h
      obtain ⟨w, hw1, hw2⟩ := ih r h'
      exact ⟨Letter.left b :: w, by simp [leftProj, hw1], by simpa [rightProj] using hw2⟩
    | inl a =>
      induction r with
      | nil => simp [shared] at h
      | cons y ys ir =>
        cases y with
        | inr c =>
          have h' : shared (Sum.inl a :: xs) = shared ys := by simpa [shared] using h
          obtain ⟨w, hw1, hw2⟩ := ir h'
          exact ⟨Letter.right c :: w, by simpa [leftProj] using hw1, by simp [rightProj, hw2]⟩
        | inl b =>
          have hh : a = b ∧ shared xs = shared ys := by simpa [shared] using h
          obtain ⟨w, hw1, hw2⟩ := ih ys hh.2
          exact ⟨Letter.common a :: w, by simp [leftProj, hw1], by simp [rightProj, hw2, hh.1]⟩
def leftUpdate {A : Type} (p : A × A) (incoming : A) : A × A := (p.2, incoming)
def rightUpdate {A : Type} (p : A × A) (incoming : A) : A × A := (incoming, p.1)
theorem paired_update {A : Type} (a b c d : A) :
    (rightUpdate (a,b) c, leftUpdate (c,d) b) = ((c,a),(d,b)) := rfl
theorem zeroSlack (m k k' : Nat) (h : m = k) (hm : k' ≤ m-1)
    (hstep : k ≤ k'+1) (hp : 0 < m) : k' = k-1 := by omega
theorem slackStep (m k k' : Int) (h : k-k' ≤ 1) :
    (m-1)-k' ≤ m-k := by omega
theorem exactLength (I M : Nat) (h : I = 3*M) : M = I/3 := by omega
#print axioms amalgamate
#print axioms paired_update
#print axioms zeroSlack
#print axioms slackStep
#print axioms exactLength
end WinklerInterleave80
