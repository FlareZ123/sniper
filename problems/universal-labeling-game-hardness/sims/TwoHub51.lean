import Std

namespace TwoHub51

/-- The second hub has sum B; the first hub is finished at A. P contains
    the finished columns, s is the current column's preload. -/
def Legal (k A B : Nat) (P : List Nat) (s b : Nat) : Prop :=
  0 < b ∧ b ≤ k ∧ s+b ≠ A ∧ s+b ≠ B ∧ B+b ≠ s ∧ B+b ∉ P

/-- Fixed-order continuation. The tag is chosen before the two replies. -/
def Win (k A : Nat) : Nat → List Nat → List Nat → Prop
  | _, _, [] => True
  | B, P, s::R => ∃ b, Legal k A B P s b ∧
      Win k A (B+b) (s::P) R ∧ Win k A B ((s+b)::P) R

/-- A cover of every old sum which could still forbid an inward label.
    Values <= B never become relevant again. Duplicates need only one entry. -/
def Cover (B : Nat) (P Q : List Nat) : Prop :=
  ∀ p ∈ P, B < p → p ∈ Q

def NoA (k A s : Nat) : Prop := A ≤ s ∨ s+k < A

theorem choose_avoiding (k B : Nat) (F : List Nat) (h : F.length < k) :
    ∃ b, 0 < b ∧ b ≤ k ∧ B+b ∉ F := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range' (B+1) k ⊆ F := by
    intro x hx
    rw [List.mem_range'_1] at hx
    have hb : 0 < x-B ∧ x-B ≤ k := by omega
    by_cases hm : x ∈ F
    · exact hm
    · exact False.elim (hn ⟨x-B, hb.1, hb.2, by rwa [show B+(x-B)=x by omega]⟩)
  have hlen := (List.nodup_range' (s := B+1) (n := k)).length_le_of_subset sub
  simp at hlen
  omega

theorem choose_two (k A B s : Nat) (P Q : List Nat) (hc : Cover B P Q)
    (h : Q.length+2 < k) : ∃ b, Legal k A B P s b := by
  let F := (B+(A-s))::(B+max (B-s) (s-B))::Q
  rcases choose_avoiding k B F (by simpa [F] using h) with ⟨b,hb,hbk,hf⟩
  simp only [F,List.mem_cons,not_or] at hf
  refine ⟨b,hb,hbk,?_,?_,?_,?_⟩
  · intro he; apply hf.1; omega
  · intro he; apply hf.2.1; omega
  · intro he; apply hf.2.1; omega
  · intro hm; exact hf.2.2 (hc _ hm (by omega))

theorem choose_one (k A B s : Nat) (P Q : List Nat) (hc : Cover B P Q)
    (ha : NoA k A s ∨ A = B) (h : Q.length+1 < k) :
    ∃ b, Legal k A B P s b := by
  let F := (B+max (B-s) (s-B))::Q
  rcases choose_avoiding k B F (by simpa [F] using h) with ⟨b,hb,hbk,hf⟩
  simp only [F,List.mem_cons,not_or] at hf
  refine ⟨b,hb,hbk,?_,?_,?_,?_⟩
  · intro he
    rcases ha with (ha|ha) | ha <;> omega
  · intro he; apply hf.1; omega
  · intro he; apply hf.1; omega
  · intro hm; exact hf.2 (hc _ hm (by omega))

theorem cover_in (B b s : Nat) (P Q : List Nat) (hc : Cover B P Q) :
    Cover (B+b) (s::P) (s::Q) := by
  intro p hp hgt
  rcases List.mem_cons.mp hp with rfl | hp
  · exact List.mem_cons_self
  · exact List.mem_cons_of_mem _ (hc p hp (by omega))

theorem cover_in_free (B b s : Nat) (P Q : List Nat) (hc : Cover B P Q)
    (hs : s ≤ B+b) : Cover (B+b) (s::P) Q := by
  intro p hp hgt
  rcases List.mem_cons.mp hp with rfl | hp
  · omega
  · exact hc p hp (by omega)

theorem cover_out (B p : Nat) (P Q : List Nat) (hc : Cover B P Q) :
    Cover B (p::P) (p::Q) := by
  intro x hx hgt
  rcases List.mem_cons.mp hx with rfl | hx
  · exact List.mem_cons_self
  · exact List.mem_cons_of_mem _ (hc x hx hgt)

theorem cover_out_free (B p : Nat) (P Q : List Nat) (hc : Cover B P Q)
    (hp : p ≤ B ∨ p ∈ Q) : Cover B (p::P) Q := by
  intro x hx hgt
  rcases List.mem_cons.mp hx with rfl | hx
  · rcases hp with hp | hp
    · omega
    · exact hp
  · exact hc x hx hgt

theorem cover_self (B : Nat) (P : List Nat) : Cover B P P := by
  intro p hp _; exact hp

theorem greedy_two (k A B : Nat) (P Q R : List Nat) (hc : Cover B P Q)
    (h : Q.length+R.length+2 ≤ k) : Win k A B P R := by
  induction R generalizing B P Q with
  | nil => trivial
  | cons s R ih =>
    simp only [List.length_cons] at h
    rcases choose_two k A B s P Q hc (by omega) with ⟨b,hb⟩
    exact ⟨b,hb,ih (B+b) (s::P) (s::Q) (cover_in B b s P Q hc) (by simp; omega),
      ih B ((s+b)::P) ((s+b)::Q) (cover_out B (s+b) P Q hc) (by simp; omega)⟩

theorem greedy_one (k A B : Nat) (P Q R : List Nat) (hc : Cover B P Q)
    (ha : ∀ s ∈ R, NoA k A s) (h : Q.length+R.length+1 ≤ k) : Win k A B P R := by
  induction R generalizing B P Q with
  | nil => trivial
  | cons s R ih =>
    simp only [List.length_cons] at h
    rcases choose_one k A B s P Q hc (Or.inl (ha s List.mem_cons_self)) (by omega) with ⟨b,hb⟩
    have ha' : ∀ t ∈ R, NoA k A t := fun t ht => ha t (List.mem_cons_of_mem _ ht)
    exact ⟨b,hb,ih (B+b) (s::P) (s::Q) (cover_in B b s P Q hc) ha' (by simp; omega),
      ih B ((s+b)::P) ((s+b)::Q) (cover_out B (s+b) P Q hc) ha' (by simp; omega)⟩

theorem greedy_last (k A B last : Nat) (P Q R : List Nat) (hc : Cover B P Q)
    (ha : NoA k A last) (h : Q.length+R.length+2 ≤ k) :
    Win k A B P (R++[last]) := by
  induction R generalizing B P Q with
  | nil =>
    simp only [List.length_nil,Nat.add_zero] at h
    rcases choose_one k A B last P Q hc (Or.inl ha) (by omega) with ⟨b,hb⟩
    exact ⟨b,hb,trivial,trivial⟩
  | cons s R ih =>
    simp only [List.length_cons] at h
    rcases choose_two k A B s P Q hc (by omega) with ⟨b,hb⟩
    exact ⟨b,hb,ih (B+b) (s::P) (s::Q) (cover_in B b s P Q hc) (by simp; omega),
      ih B ((s+b)::P) ((s+b)::Q) (cover_out B (s+b) P Q hc) (by simp; omega)⟩

theorem greedy_equal (k : Nat) (P Q R : List Nat) (hc : Cover k P Q)
    (hs : ∀ s ∈ R, s ≤ k) (h : Q.length+R.length+1 ≤ k) : Win k k k P R := by
  induction R generalizing P Q with
  | nil => trivial
  | cons s R ih =>
    simp only [List.length_cons] at h
    rcases choose_one k k k s P Q hc (Or.inr rfl) (by omega) with ⟨b,hb⟩
    have hs' : ∀ t ∈ R, t ≤ k := fun t ht => hs t (List.mem_cons_of_mem _ ht)
    exact ⟨b,hb,greedy_two k k (k+b) (s::P) Q R (cover_in_free k b s P Q hc (by have := hs s List.mem_cons_self; omega)) (by omega),
      ih ((s+b)::P) ((s+b)::Q) (cover_out k (s+b) P Q hc) hs' (by simp; omega)⟩

end TwoHub51

#print axioms TwoHub51.choose_two
#print axioms TwoHub51.choose_one
#print axioms TwoHub51.greedy_two
#print axioms TwoHub51.greedy_one
#print axioms TwoHub51.greedy_last
#print axioms TwoHub51.greedy_equal
