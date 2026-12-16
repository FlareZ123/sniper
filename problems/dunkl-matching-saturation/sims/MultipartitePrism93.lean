import Std

/-!
Core finite-count and ring identities for the multipartite-prism theorem.
The manuscript supplies the matching coverage and span-induction bridges.
-/
namespace MultipartitePrism93

def hits {V : Type} (p : V -> Bool) (e : V × V) : Nat :=
  (if p e.1 then 1 else 0) + (if p e.2 then 1 else 0)

def countHits {V : Type} (p : V -> Bool) (M : List (V × V)) : Nat :=
  (M.map (hits p)).sum

theorem dominant_pair {V : Type} (p : V -> Bool) (M : List (V × V))
    (h : M.length < countHits p M) :
    ∃ e ∈ M, p e.1 = true ∧ p e.2 = true := by
  induction M with
  | nil => simp [countHits] at h
  | cons e M ih =>
    rcases e with ⟨a,b⟩
    cases ha : p a <;> cases hb : p b
    · have h' : M.length < countHits p M := by
        simp [countHits, hits, ha, hb] at h ⊢
        omega
      obtain ⟨f, hf, h1, h2⟩ := ih h'
      exact ⟨f, by simp [hf], h1, h2⟩
    · have h' : M.length < countHits p M := by
        simp [countHits, hits, ha, hb] at h ⊢
        omega
      obtain ⟨f, hf, h1, h2⟩ := ih h'
      exact ⟨f, by simp [hf], h1, h2⟩
    · have h' : M.length < countHits p M := by
        simp [countHits, hits, ha, hb] at h ⊢
        omega
      obtain ⟨f, hf, h1, h2⟩ := ih h'
      exact ⟨f, by simp [hf], h1, h2⟩
    · exact ⟨(a,b), by simp, ha,hb⟩

theorem clean_pair {V : Type} (p : V -> Bool) (M : List (V × V))
    (h : countHits p M < M.length) :
    ∃ e ∈ M, p e.1 = false ∧ p e.2 = false := by
  induction M with
  | nil => simp [countHits] at h
  | cons e M ih =>
    rcases e with ⟨a,b⟩
    cases ha : p a <;> cases hb : p b
    · exact ⟨(a,b), by simp, ha,hb⟩
    · have h' : countHits p M < M.length := by
        simp [countHits, hits, ha, hb] at h ⊢
        omega
      obtain ⟨f, hf, h1, h2⟩ := ih h'
      exact ⟨f, by simp [hf], h1, h2⟩
    · have h' : countHits p M < M.length := by
        simp [countHits, hits, ha, hb] at h ⊢
        omega
      obtain ⟨f, hf, h1, h2⟩ := ih h'
      exact ⟨f, by simp [hf], h1, h2⟩
    · have h' : countHits p M < M.length := by
        simp [countHits, hits, ha, hb] at h ⊢
        omega
      obtain ⟨f, hf, h1, h2⟩ := ih h'
      exact ⟨f, by simp [hf], h1, h2⟩

theorem clean_after_bad {V : Type} (p : V -> Bool) (a b : V)
    (M : List (V × V)) (ha : p a = true) (hb : p b = true)
    (h : countHits p ((a,b)::M) ≤ ((a,b)::M).length) :
    ∃ e ∈ M, p e.1 = false ∧ p e.2 = false := by
  apply clean_pair p M
  simp [countHits, hits, ha, hb] at h ⊢
  omega

def bad {V C : Type} [DecidableEq C] (color : V -> C) (e : V × V) : Nat :=
  if color e.1 = color e.2 then 1 else 0

theorem switches_reduce_bad {V C : Type} [DecidableEq C] (color : V -> C)
    (a b c d : V) (hab : color a = color b)
    (hac : color a ≠ color c) (had : color a ≠ color d) :
    bad color (a,c) + bad color (b,d) < bad color (a,b) + bad color (c,d) ∧
    bad color (a,d) + bad color (b,c) < bad color (a,b) + bad color (c,d) := by
  have hbc : color b ≠ color c := by simpa [← hab] using hac
  have hbd : color b ≠ color d := by simpa [← hab] using had
  simp [bad, hab, hbc, hbd]
  split <;> omega

section Ring
variable {R : Type} [Lean.Grind.CommRing R]

theorem garnir (a b c d : R) :
    (a-b)*(c-d) = (a-c)*(b-d) - (a-d)*(b-c) := by grind

theorem garnir_mul (a b c d q : R) :
    (a-b)*(c-d)*q = (a-c)*(b-d)*q - (a-d)*(b-c)*q := by
  rw [garnir a b c d]
  grind

end Ring

#print axioms dominant_pair
#print axioms clean_pair
#print axioms clean_after_bad
#print axioms switches_reduce_bad
#print axioms garnir
#print axioms garnir_mul
end MultipartitePrism93
