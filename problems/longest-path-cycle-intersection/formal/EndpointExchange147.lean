import Std

/-!
# Actual graph construction behind the blue-track tail lower bound

This uses the same finite simple-graph and vertex-list path conventions as
GraphModel147.  The theorem constructs a competing simple path.  It has no
external graph interface or numerical exchange premise.

If A ++ [a] ++ R is globally longest, and B ++ [a] is a simple path whose B
vertices avoid the original path, then |B| <= |A|.  Taking B to be all interior
vertices of an incident blue track proves alpha >= w_blue - 1.
-/

namespace EndpointExchange147

structure FiniteSimpleGraph (n : Nat) where
  edge : Fin n → Fin n → Prop
  symmetric : ∀ u v, edge u v → edge v u
  loopless : ∀ u, ¬ edge u u

def follows {n : Nat} (G : FiniteSimpleGraph n) : List (Fin n) → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => G.edge a b ∧ follows G (b :: rest)

def IsPath {n : Nat} (G : FiniteSimpleGraph n) (P : List (Fin n)) : Prop :=
  P ≠ [] ∧ P.Nodup ∧ follows G P

def GloballyLongestPath {n : Nat} (G : FiniteSimpleGraph n)
    (P : List (Fin n)) : Prop :=
  IsPath G P ∧ ∀ Q : List (Fin n), IsPath G Q → Q.length ≤ P.length

theorem nodup_suffix {V : Type} (A R : List V) :
    (A ++ R).Nodup → R.Nodup := by
  induction A with
  | nil => intro h; exact h
  | cons a rest ih =>
      intro h
      exact ih (List.nodup_cons.mp h).2

theorem append_nodup {V : Type} (B R : List V) :
    B.Nodup → R.Nodup → (∀ v ∈ B, v ∉ R) → (B ++ R).Nodup := by
  induction B with
  | nil => intro _ hR _; exact hR
  | cons b rest ih =>
      intro hB hR hdis
      rcases List.nodup_cons.mp hB with ⟨hb, hrest⟩
      apply List.nodup_cons.mpr
      constructor
      · intro hmem
        rcases List.mem_append.mp hmem with hleft | hright
        · exact hb hleft
        · exact hdis b (by simp) hright
      · exact ih hrest hR (fun v hv => hdis v (List.mem_cons_of_mem b hv))

theorem follows_tail {n : Nat} (G : FiniteSimpleGraph n)
    (a : Fin n) (R : List (Fin n)) :
    follows G (a :: R) → follows G R := by
  cases R with
  | nil => intro _; trivial
  | cons b rest => intro h; exact h.2

theorem follows_suffix {n : Nat} (G : FiniteSimpleGraph n)
    (A R : List (Fin n)) : follows G (A ++ R) → follows G R := by
  induction A with
  | nil => intro h; exact h
  | cons a rest ih =>
      intro h
      exact ih (follows_tail G a (rest ++ R) h)

theorem follows_glue {n : Nat} (G : FiniteSimpleGraph n)
    (B : List (Fin n)) (a : Fin n) (R : List (Fin n)) :
    follows G (B ++ [a]) → follows G (a :: R) → follows G (B ++ a :: R) := by
  induction B with
  | nil => intro _ hR; exact hR
  | cons b rest ih =>
      intro hB hR
      cases rest with
      | nil => exact ⟨hB.1, hR⟩
      | cons c tail => exact ⟨hB.1, ih hB.2 hR⟩

/-- Replacing an end-segment by a disjoint real path cannot increase its length. -/
theorem longest_prefix_replacement
    {n : Nat} (G : FiniteSimpleGraph n)
    (A B R : List (Fin n)) (a : Fin n)
    (hP : GloballyLongestPath G (A ++ a :: R))
    (hB : B.Nodup)
    (hchain : follows G (B ++ [a]))
    (havoid : ∀ v ∈ B, v ∉ (A ++ a :: R)) :
    B.length ≤ A.length := by
  have hnew : IsPath G (B ++ a :: R) := by
    refine ⟨by simp, ?_, ?_⟩
    · apply append_nodup B (a :: R) hB (nodup_suffix A (a :: R) hP.1.2.1)
      intro v hv hmem
      exact havoid v hv (List.mem_append_right A hmem)
    · exact follows_glue G B a R hchain (follows_suffix G A (a :: R) hP.1.2.2)
  have hlen := hP.2 (B ++ a :: R) hnew
  simp only [List.length_append, List.length_cons] at hlen
  omega

end EndpointExchange147

#check EndpointExchange147.longest_prefix_replacement
#print axioms EndpointExchange147.longest_prefix_replacement
