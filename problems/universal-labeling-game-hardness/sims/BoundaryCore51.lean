import Std

namespace BoundaryCore51

abbrev Leaf := Nat × Nat

def Legal (k B : Nat) (P : List Nat) (l : Leaf) (b : Nat) : Prop :=
  0 < b ∧ b ≤ k ∧ b ≠ l.2 ∧ l.1+b ≠ B ∧ B+b ≠ l.1 ∧ B+b ∉ P

/-- The order may be fixed while the label is chosen adaptively. -/
def Win (k : Nat) : Nat → List Nat → List Leaf → Prop
  | _, _, [] => True
  | B, P, l::R => ∃ b, Legal k B P l b ∧
      Win k (B+b) (l.1::P) R ∧ Win k B ((l.1+b)::P) R

def Cover (B : Nat) (P Q : List Nat) : Prop :=
  ∀ p ∈ P, B < p → p ∈ Q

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

theorem choose_two (k B : Nat) (P Q : List Nat) (l : Leaf) (hc : Cover B P Q)
    (h : Q.length+2 < k) : ∃ b, Legal k B P l b := by
  let F := (B+l.2)::(B+max (B-l.1) (l.1-B))::Q
  rcases choose_avoiding k B F (by simpa [F] using h) with ⟨b,hb,hbk,hf⟩
  simp only [F,List.mem_cons,not_or] at hf
  refine ⟨b,hb,hbk,?_,?_,?_,?_⟩
  · intro he; apply hf.1; omega
  · intro he; apply hf.2.1; omega
  · intro he; apply hf.2.1; omega
  · intro hm; exact hf.2.2 (hc _ hm (by omega))

theorem choose_avoid_sum (k B T : Nat) (P Q : List Nat) (l : Leaf)
    (hc : Cover B P Q) (h : Q.length+3 < k) :
    ∃ b, Legal k B P l b ∧ B+b ≠ T := by
  let F := T::(B+l.2)::(B+max (B-l.1) (l.1-B))::Q
  rcases choose_avoiding k B F (by simpa [F] using h) with ⟨b,hb,hbk,hf⟩
  simp only [F,List.mem_cons,not_or] at hf
  refine ⟨b,⟨hb,hbk,?_,?_,?_,?_⟩,hf.1⟩
  · intro he; apply hf.2.1; omega
  · intro he; apply hf.2.2.1; omega
  · intro he; apply hf.2.2.1; omega
  · intro hm; exact hf.2.2.2 (hc _ hm (by omega))

theorem choose_free (k B : Nat) (P Q : List Nat) (s : Nat) (hc : Cover B P Q)
    (h : Q.length+1 < k) : ∃ b, Legal k B P (s,0) b := by
  let F := (B+max (B-s) (s-B))::Q
  rcases choose_avoiding k B F (by simpa [F] using h) with ⟨b,hb,hbk,hf⟩
  simp only [F,List.mem_cons,not_or] at hf
  refine ⟨b,hb,hbk,by omega,?_,?_,?_⟩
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

theorem greedy_two (k B : Nat) (P Q : List Nat) (R : List Leaf) (hc : Cover B P Q)
    (h : Q.length+R.length+2 ≤ k) : Win k B P R := by
  induction R generalizing B P Q with
  | nil => trivial
  | cons l R ih =>
    simp only [List.length_cons] at h
    rcases choose_two k B P Q l hc (by omega) with ⟨b,hb⟩
    exact ⟨b,hb,ih (B+b) (l.1::P) (l.1::Q) (cover_in B b l.1 P Q hc) (by simp; omega),
      ih B ((l.1+b)::P) ((l.1+b)::Q) (cover_out B (l.1+b) P Q hc) (by simp; omega)⟩

theorem greedy_last (k B last : Nat) (P Q : List Nat) (R : List Leaf) (hc : Cover B P Q)
    (h : Q.length+R.length+2 ≤ k) : Win k B P (R++[(last,0)]) := by
  induction R generalizing B P Q with
  | nil =>
    simp only [List.length_nil,Nat.add_zero] at h
    rcases choose_free k B P Q last hc (by omega) with ⟨b,hb⟩
    exact ⟨b,hb,trivial,trivial⟩
  | cons l R ih =>
    simp only [List.length_cons] at h
    rcases choose_two k B P Q l hc (by omega) with ⟨b,hb⟩
    exact ⟨b,hb,ih (B+b) (l.1::P) (l.1::Q) (cover_in B b l.1 P Q hc) (by simp; omega),
      ih B ((l.1+b)::P) ((l.1+b)::Q) (cover_out B (l.1+b) P Q hc) (by simp; omega)⟩

/-- A fixed-order prefix game ending in any desired terminal property. -/
def Prefix (k : Nat) (G : Nat → List Nat → Prop) : Nat → List Nat → List Leaf → Prop
  | B,P,[] => G B P
  | B,P,l::R => ∃ b, Legal k B P l b ∧
      Prefix k G (B+b) (l.1::P) R ∧ Prefix k G B ((l.1+b)::P) R

/-- Given one saving, leave two edges for the exact endgame and avoid a prescribed
hub sum until they are reached. The theorem is unbounded, not finite search. -/
theorem reserve_avoid (k B T : Nat) (P Q : List Nat) (R : List Leaf)
    (hc : Cover B P Q) (hB : B ≠ T) (h : Q.length+R.length+3 ≤ k) :
    Prefix k (fun A P' => A ≠ T ∧ ∃ Q', Cover A P' Q' ∧ Q'.length+3 ≤ k) B P R := by
  induction R generalizing B P Q with
  | nil => exact ⟨hB,Q,hc,by simpa using h⟩
  | cons l R ih =>
    simp only [List.length_cons] at h
    rcases choose_avoid_sum k B T P Q l hc (by omega) with ⟨b,hb,ht⟩
    exact ⟨b,hb,ih (B+b) (l.1::P) (l.1::Q) (cover_in B b l.1 P Q hc) ht (by simp; omega),
      ih B ((l.1+b)::P) ((l.1+b)::Q) (cover_out B (l.1+b) P Q hc) hB (by simp; omega)⟩

/-- If three preloads are distinct or not all equal to B, some pair can be
reserved with unequal midpoint; an equal pair is always safe in the endgame. -/
theorem reserve_pair (a b c B : Nat) :
    (a=b ∨ a+b≠2*B) ∨ (a=c ∨ a+c≠2*B) ∨ (b=c ∨ b+c≠2*B) := by
  by_cases hab : a=b
  · exact Or.inl (Or.inl hab)
  by_cases h : a+b=2*B
  · by_cases hac : a=c
    · exact Or.inr (Or.inl (Or.inl hac))
    by_cases h' : a+c=2*B
    · exact Or.inr (Or.inr (Or.inl (by omega)))
    · exact Or.inr (Or.inl (Or.inr h'))
  · exact Or.inl (Or.inr h)

/-- The favorable two-positive seed. Same positive output p and both tags
larger than their preloads; either inward reply yields a free leaf, while
both outward replies duplicate a leaf sum. -/
theorem seed_pair (k s t f g b c : Nat)
    (hs : 0 < s) (ht : 0 < t) (hb : s < b) (hc : t < c)
    (hbk : b ≤ k) (hck : c ≤ k) (hbf : b ≠ f) (hcg : c ≠ g)
    (hp : s+b=t+c) :
    Legal k 0 [] (s,f) b ∧ Cover b [s] [] ∧
    Legal k 0 [s+b] (t,g) c ∧ Cover c [t,s+b] [s+b] ∧
    Cover 0 [t+c,s+b] [s+b] := by
  refine ⟨⟨by omega,hbk,hbf,by omega,by omega,by simp⟩,?_,
    ⟨by omega,hck,hcg,by omega,by omega,by simp; omega⟩,?_,?_⟩
  · intro x hx hxgt; simp at hx; omega
  · intro x hx hxgt; simp at hx; simp; omega
  · intro x hx hxgt; simp at hx; simp; omega

end BoundaryCore51

#print axioms BoundaryCore51.choose_two
#print axioms BoundaryCore51.choose_avoid_sum
#print axioms BoundaryCore51.greedy_two
#print axioms BoundaryCore51.greedy_last
#print axioms BoundaryCore51.reserve_avoid
#print axioms BoundaryCore51.reserve_pair
#print axioms BoundaryCore51.seed_pair
