import Std

/-! Abstract finite-tournament lemmas supporting the unit path obstruction.
The host-to-paired-cycle reduction is proved in agent35-unit-path-obstruction.md.
These lemmas do not assert that the entire host reduction is formalized. -/
namespace UnitPath35

variable {V : Type}

-- A directed tournament in which at most two distinct vertices hit a vertex.
def AtMostTwoIn (T : V → V → Prop) : Prop :=
  ∀ x a b c, T a x → T b x → T c x → a ≠ b → a ≠ c → b ≠ c → False

def AtMostTwoOut (T : V → V → Prop) : Prop :=
  ∀ x a b c, T x a → T x b → T x c → a ≠ b → a ≠ c → b ≠ c → False

-- Only the tournament orientation on the five specified vertices is needed.
-- For a regular five-group both degree restrictions hold.
theorem forcedHoleImage
    (T : V → V → Prop)
    (tour : ∀ a b, a ≠ b → T a b ∨ T b a)
    (hin : AtMostTwoIn T)
    (j i z a b : V)
    (ji : j ≠ i) (jz : j ≠ z) (ja : j ≠ a) (jb : j ≠ b)
    (iz : i ≠ z) (ia : i ≠ a) (ib : i ≠ b)
    (za : z ≠ a) (zb : z ≠ b)
    (hjz : T j z) (hji : T j i) (hbz : T b z) :
    T i a ∧ T i b := by
  have hzi : T z i := by
    rcases tour z i (Ne.symm iz) with h | h
    · exact h
    · exact False.elim (hin z j b i hjz hbz h jb ji (Ne.symm ib))
  constructor
  · rcases tour i a ia with h | h
    · exact h
    · exact False.elim (hin i j z a hji hzi h jz ja za)
  · rcases tour i b ib with h | h
    · exact h
    · exact False.elim (hin i j z b hji hzi h jz jb zb)

-- Two predecessors of the hole in a directed four-cycle cannot be opposite.
theorem oppositePredImpossible
    (T : V → V → Prop)
    (tour : ∀ a b, a ≠ b → T a b ∨ T b a)
    (hout : AtMostTwoOut T)
    (i p q pnext qnext : V)
    (pq : p ≠ q) (iq : i ≠ q) (ip : i ≠ p)
    (iP : i ≠ pnext) (iQ : i ≠ qnext)
    (qP : q ≠ pnext) (pQ : p ≠ qnext)
    (hpi : T p i) (hqi : T q i)
    (hpp : T p pnext) (hqq : T q qnext) : False := by
  rcases tour p q pq with h | h
  · exact hout p i pnext q hpi hpp h iP iq (Ne.symm qP)
  · exact hout q i qnext p hqi hqq h iQ ip (Ne.symm pQ)

-- If the hole points to the other hole in a five-group with three good leaves,
-- it cannot also point to two of those leaves. In a directed 3-cycle of good
-- leaves this guarantees that a predecessor pair exists.
theorem twoPredOfThree
    (T : V → V → Prop)
    (tour : ∀ a b, a ≠ b → T a b ∨ T b a)
    (hout : AtMostTwoOut T)
    (i k p q r : V)
    (ip : i ≠ p) (iq : i ≠ q) (ir : i ≠ r)
    (kp : k ≠ p) (kq : k ≠ q) (kr : k ≠ r)
    (pq : p ≠ q) (pr : p ≠ r) (qr : q ≠ r)
    (hik : T i k) :
    (T p i ∧ T q i) ∨ (T q i ∧ T r i) ∨ (T r i ∧ T p i) := by
  rcases tour p i (Ne.symm ip) with hp | hp
  · rcases tour q i (Ne.symm iq) with hq | hq
    · exact Or.inl ⟨hp, hq⟩
    · rcases tour r i (Ne.symm ir) with hr | hr
      · exact Or.inr (Or.inr ⟨hr, hp⟩)
      · exact False.elim (hout i k q r hik hq hr kq kr qr)
  · rcases tour q i (Ne.symm iq) with hq | hq
    · rcases tour r i (Ne.symm ir) with hr | hr
      · exact Or.inr (Or.inl ⟨hq, hr⟩)
      · exact False.elim (hout i k p r hik hp hr kp kr pr)
    · exact False.elim (hout i k p q hik hp hq kp kq pq)

-- Core contradiction, once the two adjacent predecessors' local five-group
-- images have been forced to be two overlapping pairs of residual leaves.
-- R is residual incidence, F is an image flag, and G is same-five-group.
theorem adjacentPredContradiction
    (R : V → V → Prop) (F : V → V → V → Prop)
    (G : V → V → V → Prop)
    (i j p q a b c : V)
    (pq : p ≠ q) (jp : j ≠ p) (jq : j ≠ q)
    (aq : a ≠ q) (bq : b ≠ q) (ab : a ≠ b)
    (bp : b ≠ p) (cp : c ≠ p) (bc : b ≠ c)
    (rij : R i j) (nRpi : ¬ R p i) (nRqi : ¬ R q i)
    (noTag : ∀ x y, R x y → ¬ R y x → ¬ F x y j)
    (clique : ∀ x y, R i x → R i y → x ≠ y → F i x y ∨ F i y x)
    (noijp : ¬ F i j p) (noijq : ¬ F i j q)
    (imageTwo : ∀ x y u v w, F x y u → F x y v → F x y w →
       u ≠ v → u ≠ w → v ≠ w → False)
    (inGroup : ∀ x y, ¬ R i x → F i x y → G i x y)
    (same : ∀ x y z, G i x z → G i y z → G i x y)
    (groupClique : ∀ x y, G i x y → x ≠ y → F i x y ∨ F i y x)
    (ipa : F i p a) (ipb : F i p b) (iqb : F i q b) (iqc : F i q c) : False := by
  have hnp : ¬ R i p := by
    intro hp
    rcases clique j p rij hp jp with h | h
    · exact noijp h
    · exact noTag i p hp nRpi h
  have hnq : ¬ R i q := by
    intro hq
    rcases clique j q rij hq jq with h | h
    · exact noijq h
    · exact noTag i q hq nRqi h
  have hpq := same p q b (inGroup p b hnp ipb) (inGroup q b hnq iqb)
  rcases groupClique p q hpq pq with h | h
  · exact imageTwo i p a b q ipa ipb h ab aq bq
  · exact imageTwo i q b c p iqb iqc h bc bp cp

-- The nonclique q=8 exception: the same adjacent predecessor pattern forces
-- exactly one of p,q into the residual row, under independence number <=2.
theorem mixedExactlyOne
    (R : V → V → Prop) (F : V → V → V → Prop)
    (G : V → V → V → Prop)
    (i j p q : V)
    (pq : p ≠ q) (jp : j ≠ p) (jq : j ≠ q)
    (rij : R i j) (nRpi : ¬ R p i) (nRqi : ¬ R q i)
    (noTag : ∀ x y, R x y → ¬ R y x → ¬ F x y j)
    (noijp : ¬ F i j p) (noijq : ¬ F i j q)
    (noipq : ¬ F i p q) (noiqp : ¬ F i q p)
    (indepTwo : ∀ x y z, R i x → R i y → R i z → x ≠ y → x ≠ z → y ≠ z →
      (F i x y ∨ F i y x) ∨ (F i x z ∨ F i z x) ∨ (F i y z ∨ F i z y))
    (common : ¬ R i p → ¬ R i q → G i p q)
    (groupClique : ∀ x y, G i x y → x ≠ y → F i x y ∨ F i y x) :
    (R i p ∧ ¬ R i q) ∨ (R i q ∧ ¬ R i p) := by
  classical
  by_cases hp : R i p
  · left
    refine ⟨hp, ?_⟩
    intro hq
    rcases indepTwo j p q rij hp hq jp jq pq with h | h | h
    · rcases h with h | h
      · exact noijp h
      · exact noTag i p hp nRpi h
    · rcases h with h | h
      · exact noijq h
      · exact noTag i q hq nRqi h
    · rcases h with h | h
      · exact noipq h
      · exact noiqp h
  · right
    refine ⟨?_, hp⟩
    apply Classical.byContradiction
    intro hnq
    rcases groupClique p q (common hp hnq) pq with h | h
    · exact noipq h
    · exact noiqp h

-- Arithmetic after the four sites are all known to have paths.
theorem improvedFourProjection (N U D : Nat) (hU : 8 ≤ U)
    (h : 2*N + U ≤ 28 + 2*D) : N ≤ 10 + D := by omega

theorem improvedMixedProjection (N U D : Nat) (hU : 4 ≤ U)
    (h : 2*N + U ≤ 26 + 2*D) : N ≤ 11 + D := by omega

end UnitPath35

#print axioms UnitPath35.forcedHoleImage
#print axioms UnitPath35.oppositePredImpossible
#print axioms UnitPath35.twoPredOfThree
#print axioms UnitPath35.adjacentPredContradiction
#print axioms UnitPath35.mixedExactlyOne
#print axioms UnitPath35.improvedFourProjection
#print axioms UnitPath35.improvedMixedProjection
