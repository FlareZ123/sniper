import Std

/- Abstract graded cancellation, using the geometric cancellation hypotheses
   proved in the manuscript for nonzero Ga homomorphisms. -/
theorem gradedAlternative {V0 V1 V2 T : Type} [Zero V1]
    (p0 n0 : V0 -> V1) (p1 n1 : V1 -> V2) (tail : V2 -> T)
    (surjN : n0 ≠ (fun _ => 0) -> Function.Surjective n0)
    (cancelTail : (forall x, tail (p1 x) = tail (n1 x)) -> p1 = n1)
    (cancelP : (forall x, p1 (n0 x) = p1 (p0 x)) -> n0 = p0)
    (commute : forall x, n1 (p0 x) = p1 (n0 x))
    (leading : forall x, tail (p1 (n0 x)) = tail (n1 (n0 x))) :
    n0 = (fun _ => 0) \/ n0 = p0 := by
  classical
  by_cases h : n0 = (fun _ => 0)
  · exact Or.inl h
  · right
    have hs := surjN h
    have he : p1 = n1 := cancelTail (by
      intro y
      obtain ⟨x, hx⟩ := hs y
      rw [← hx]
      exact leading x)
    apply cancelP
    intro x
    rw [← commute x, ← he]

theorem connectedChoice {G V0 V1 : Type} [Zero V1]
    (e : G) (x : V0) (p : V0 -> V1) (n : G -> V0 -> V1)
    (alt : forall g, n g = (fun _ => 0) \/ n g = p)
    (atIdentity : n e = (fun _ => 0))
    (constancy : (forall g, n g x = 0 \/ n g x = p x) ->
       forall g, n g x = n e x) :
    forall g, n g x = 0 := by
  have h : forall g, n g x = 0 \/ n g x = p x := by
    intro g
    rcases alt g with h | h <;> simp [h]
  intro g
  rw [constancy h g, atIdentity]

theorem fixedCocycleAssoc (x y z cxy cxyz cyz cx_yz ty tz t_uz : Int)
    (cocycle : cxy + cxyz = cyz + cx_yz)
    (action : t_uz = tz) :
    (x + ty + cxy) + t_uz + cxyz = x + (ty + tz + cyz) + cx_yz := by
  omega

theorem highTerms (a j v : Nat) (hj : 3 <= j) (hv : v + 2 <= j)
    (hva : v <= a) : a - v + j >= a + 2 := by omega

theorem powerOrderModFour (u : Nat) (h : u % 4 = 3) : (u - 1) % 4 = 2 := by omega

#print axioms gradedAlternative
#print axioms connectedChoice
#print axioms fixedCocycleAssoc
#print axioms highTerms
#print axioms powerOrderModFour
