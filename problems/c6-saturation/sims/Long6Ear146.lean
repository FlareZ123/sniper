import Std

namespace Long6Ear146

variable {V : Type} (E : V → V → Prop)

def P3 (x y a b : V) : Prop :=
  x ≠ y ∧ x ≠ a ∧ x ≠ b ∧ y ≠ a ∧ y ≠ b ∧ a ≠ b ∧
  E x a ∧ E a b ∧ E b y

def P4 (x y a b c : V) : Prop :=
  x ≠ y ∧ x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ y ≠ a ∧ y ≠ b ∧ y ≠ c ∧
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ E x a ∧ E a b ∧ E b c ∧ E c y

def P5 (x y a b c d : V) : Prop :=
  x ≠ y ∧ x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d ∧
  y ≠ a ∧ y ≠ b ∧ y ≠ c ∧ y ≠ d ∧
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
  E x a ∧ E a b ∧ E b c ∧ E c d ∧ E d y

-- A second 3-path avoiding the near interior a, or the only exceptional
-- 4-path y-w-x-b-a, requiring b and a third vertex w common to x,y.
theorem witnessAvoid (symm : ∀ u v, E u v → E v u)
    (no5 : ∀ u v, E u v → ∀ a b c d, ¬ P5 E u v a b c d)
    (x y a b r s t : V) (xy : E x y) (p : P3 E x y a b)
    (q : P4 E y a r s t) (no4 : ∀ u v w, ¬ P4 E x y u v w) :
    (∃ c d, P3 E x y c d ∧ c ≠ a ∧ d ≠ a) ∨
    (E x b ∧ ∃ w, w ≠ x ∧ w ≠ y ∧ w ≠ a ∧ w ≠ b ∧ E x w ∧ E y w) := by
  by_cases hr : r = x
  · subst r
    by_cases hs : s = b
    · subst s
      exact False.elim (no4 a t b (by grind [P3, P4]))
    by_cases ht : t = b
    · subst t
      exact Or.inl ⟨s,b,by grind [P3,P4],by grind [P3,P4],by grind [P3]⟩
    · exact False.elim (no5 x y xy s t a b (by grind [P3,P4,P5]))
  by_cases hs : s = x
  · subst s
    by_cases ht : t = b
    · subst t
      exact Or.inr ⟨by grind [P4], r, by grind [P4], by grind [P4], by grind [P4], by grind [P4], by grind [P4], by grind [P4]⟩
    · exact False.elim (no4 t a b (by grind [P3,P4]))
  by_cases ht : t = x
  · subst t
    exact Or.inl ⟨s,r,by grind [P3,P4],by grind [P4],by grind [P4]⟩
  · have xa : E x a := by grind [P3]
    exact False.elim (no5 x a xa y r s t (by grind [P3,P4,P5]))

-- If x-y is an edge of a C6-free graph, two internally disjoint three-paths
-- would create a six-cycle. The intersection property is supplied explicitly.
def Intersect3 (x y : V) : Prop :=
  ∀ a b c d, P3 E x y a b → P3 E x y c d → a = c ∨ a = d ∨ b = c ∨ b = d

theorem reverse3 (symm : ∀ u v, E u v → E v u) {x y a b : V}
    (p : P3 E x y a b) : P3 E y x b a := by grind [P3]

theorem reverse4 (symm : ∀ u v, E u v → E v u) {x y a b c : V}
    (p : P4 E x y a b c) : P4 E y x c b a := by grind [P4]

-- Two distinct 3-path pairs avoiding opposite members of {a,b} force a
-- triangle of internal pairs, hence a prohibited 4-path.
theorem bothAvoid (symm : ∀ u v, E u v → E v u)
    (x y a b : V) (p : P3 E x y a b) (inter : Intersect3 E x y)
    (avoidA : ∃ c d, P3 E x y c d ∧ c ≠ a ∧ d ≠ a)
    (avoidB : ∃ c d, P3 E x y c d ∧ c ≠ b ∧ d ≠ b)
    (no4 : ∀ u v w, ¬ P4 E x y u v w) : False := by
  obtain ⟨c,d,pc,hca,hda⟩ := avoidA
  obtain ⟨e,f,pe,heb,hfb⟩ := avoidB
  have i1 := inter a b c d p pc
  have i2 := inter a b e f p pe
  have i3 := inter c d e f pc pe
  -- The remaining member of the pair avoiding a equals the remaining
  -- member of the pair avoiding b. It forms the middle of a four-path.
  rcases i1 with h|h|h|h
  · exact hca h.symm
  · exact hda h.symm
  · subst c
    exact no4 a d b (by grind [P3,P4])
  · subst d
    exact no4 a c b (by grind [P3,P4])

-- A path using one exclusive and one common hub neighbor is also impossible.
theorem oneCommon (symm : ∀ u v, E u v → E v u)
    (x y a b : V) (p : P3 E x y a b) (ax : ¬ E a y) (bx : E x b)
    (inter : Intersect3 E x y)
    (avoidB : ∃ c d, P3 E x y c d ∧ c ≠ b ∧ d ≠ b)
    (no4 : ∀ u v w, ¬ P4 E x y u v w) : False := by
  obtain ⟨c,d,pc,hcb,hdb⟩ := avoidB
  have i := inter a b c d p pc
  rcases i with h|h|h|h
  · subst c
    exact no4 b a d (by grind [P3,P4])
  · subst d
    exact ax (by grind [P3])
  · exact hcb h.symm
  · exact hdb h.symm

-- If both original interior vertices are common, a different interior pair
-- intersects them and immediately gives a prohibited four-path.
theorem commonUnique (symm : ∀ u v, E u v → E v u)
    (x y a b c d : V) (p : P3 E x y a b) (pc : P3 E x y c d)
    (ay : E a y) (bx : E x b) (inter : Intersect3 E x y)
    (no4 : ∀ u v w, ¬ P4 E x y u v w) :
    (c = a ∧ d = b) ∨ (c = b ∧ d = a) := by
  have i := inter a b c d p pc
  rcases i with h|h|h|h
  · subst c
    by_cases hd : d = b
    · exact Or.inl ⟨rfl,hd⟩
    · exact False.elim (no4 b a d (by grind [P3,P4]))
  · subst d
    by_cases hc : c = b
    · exact Or.inr ⟨hc,rfl⟩
    · exact False.elim (no4 c a b (by grind [P3,P4]))
  · subst c
    by_cases hd : d = a
    · exact Or.inr ⟨rfl,hd⟩
    · exact False.elim (no4 a b d (by grind [P3,P4]))
  · subst d
    by_cases hc : c = a
    · exact Or.inl ⟨hc,rfl⟩
    · exact False.elim (no4 c b a (by grind [P3,P4]))

-- C6-freeness expressed as absence of a five-path between adjacent vertices
-- implies the intersection property directly.
theorem intersectFromNo5 (symm : ∀ u v, E u v → E v u)
    (no5 : ∀ u v, E u v → ∀ a b c d, ¬ P5 E u v a b c d)
    (x y : V) : Intersect3 E x y := by
  intro a b c d p q
  classical
  by_cases h : a = c ∨ a = d ∨ b = c ∨ b = d
  · exact h
  · have xa : E x a := by grind [P3]
    exact False.elim (no5 x a xa c d y b (by grind [P3,P5]))

-- Full local hub classification, not just its scalar consequence.
theorem hubClassification (symm : ∀ u v, E u v → E v u)
    (no5 : ∀ u v, E u v → ∀ a b c d, ¬ P5 E u v a b c d)
    (x y a b : V) (xy : E x y) (p : P3 E x y a b)
    (fa : ∃ r s t, P4 E y a r s t) (fb : ∃ r s t, P4 E x b r s t)
    (no4 : ∀ u v w, ¬ P4 E x y u v w) :
    E a y ∧ E x b ∧
    (∀ c d, P3 E x y c d → (c = a ∧ d = b) ∨ (c = b ∧ d = a)) ∧
    (∃ w, w ≠ x ∧ w ≠ y ∧ w ≠ a ∧ w ≠ b ∧ E x w ∧ E y w) := by
  obtain ⟨r,s,t,qa⟩ := fa
  obtain ⟨u,v,w,qb⟩ := fb
  have yx := symm x y xy
  have rev := reverse3 E symm p
  have no4rev : ∀ u v w, ¬ P4 E y x u v w := by
    intro u v w q
    exact no4 w v u (reverse4 E symm q)
  have i := intersectFromNo5 E symm no5 x y
  have ir := intersectFromNo5 E symm no5 y x
  have aa := witnessAvoid E symm no5 x y a b r s t xy p qa no4
  have bb := witnessAvoid E symm no5 y x b a u v w yx rev qb no4rev
  have avoidB : (∃ c d, P3 E x y c d ∧ c ≠ b ∧ d ≠ b) ∨ E a y := by
    rcases bb with h|h
    · obtain ⟨c,d,q,hc,hd⟩ := h
      exact Or.inl ⟨d,c,reverse3 E symm q,hd,hc⟩
    · exact Or.inr (symm y a h.1)
  have common : E a y ∧ E x b := by
    by_cases hay : E a y
    · by_cases hxb : E x b
      · exact ⟨hay,hxb⟩
      · rcases aa with h|h
        · obtain ⟨c,d,q,hc,hd⟩ := h
          have ar : ∃ c d, P3 E y x c d ∧ c ≠ a ∧ d ≠ a :=
            ⟨d,c,reverse3 E symm q,hd,hc⟩
          exact False.elim (oneCommon E symm y x b a rev (fun h => hxb (symm b x h))
            (symm a y hay) ir ar no4rev)
        · exact False.elim (hxb h.1)
    · rcases avoidB with ab|h
      · by_cases hxb : E x b
        · exact False.elim (oneCommon E symm x y a b p hay hxb i ab no4)
        · rcases aa with ha|h
          · exact False.elim (bothAvoid E symm x y a b p i ha ab no4)
          · exact False.elim (hxb h.1)
      · exact False.elim (hay h)
  have uniq : ∀ c d, P3 E x y c d → (c = a ∧ d = b) ∨ (c = b ∧ d = a) :=
    fun c d q => commonUnique E symm x y a b c d p q common.1 common.2 i no4
  refine ⟨common.1,common.2,uniq,?_⟩
  rcases aa with h|h
  · obtain ⟨c,d,q,hc,hd⟩ := h
    rcases uniq c d q with h|h
    · exact False.elim (hc h.1)
    · exact False.elim (hd h.2)
  · exact h.2

-- Defect is unchanged by a six-ear -> two-leaf replacement; the exceptional
-- two-hub core has enough defect even with one leaf on each common neighbor.
theorem replacement (c n : Int) : 3*(c-1)-(n-3) = 3*c-n := by omega

theorem exceptional (t l : Int) (ht : 4 ≤ t) (hl : l ≤ t) :
    3*(t+2)-(t+7+l) ≥ 3 := by omega

#print axioms witnessAvoid
#print axioms reverse3
#print axioms reverse4
#print axioms bothAvoid
#print axioms oneCommon
#print axioms commonUnique
#print axioms intersectFromNo5
#print axioms hubClassification
#print axioms replacement
#print axioms exceptional
end Long6Ear146
