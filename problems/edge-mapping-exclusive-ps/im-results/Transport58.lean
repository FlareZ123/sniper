import Std

namespace Transport58

variable {V : Type} (hit : V → V → V → Prop)

/-- The two slots of a source edge contain only the indicated two endpoints. -/
def TwoSlots : Prop := ∀ a b x y c : V,
  x ≠ y → hit a b x → hit a b y → hit a b c → c = x ∨ c = y

def Symmetric : Prop := ∀ a b c : V, hit a b c → hit b a c

/-- Cross transport: outward flag at the receiving endpoint would send the
    intervening edge to the original source center, conflicting with its pair. -/
theorem outwardImpossible (slots : TwoSlots hit) (symm : Symmetric hit)
    {a p x y c : V} (hxy : x ≠ y) (hcy : c ≠ y)
    (apx : hit a p x) (apy : hit a p y) (pyx : hit p y x)
    (apc : hit a p c) (nonconf : ¬hit y p c) : False := by
  rcases slots a p x y c hxy apx apy apc with hx | hy
  · subst c
    exact nonconf (symm p y x pyx)
  · exact hcy hy

/-- At a singleton recipient two transported arcs would force a reciprocal hit
    between nonresidual leaves, which cannot occur in a five-clique. -/
theorem singletonImpossible (symm : Symmetric hit)
    {x y z : V} (zyx : hit z y x) (xyz : hit x y z)
    (noDouble : ¬(hit y z x ∧ hit y x z)) : False := by
  exact noDouble ⟨symm z y x zyx, symm x y z xyz⟩

/-- Two inward endpoints are incompatible with nonincreasing Boolean flags. -/
theorem inwardEndpointsImpossible (first last : Nat)
    (mono : last ≤ first) (hfirst : first = 0) (hlast : last = 1) : False := by omega

/-- The list of odd-source arc recipients is injective into the even sites. -/
theorem oddSourceCapacity {targets evens : List V} (D E : Nat)
    (hn : targets.Nodup) (hs : targets ⊆ evens)
    (ht : targets.length = 2*D) (he : evens.length = E) : 2*D ≤ E := by
  have h := List.Nodup.length_le_of_subset hn hs
  omega

theorem cleanRatio (s d S O : Nat) (hs : 3*d ≤ s) (hS : S ≤ s)
    (hO : O = S+d) : 3*O ≤ 4*s := by omega

theorem cleanThroughFive (s d S O : Nat) (hs : 3*d ≤ s) (hS : S ≤ s)
    (hO : O = S+d) (hsmall : s ≤ 5) (hpar : O%2 = s%2) : O ≤ s := by omega

#print axioms outwardImpossible
#print axioms singletonImpossible
#print axioms inwardEndpointsImpossible
#print axioms oddSourceCapacity
#print axioms cleanRatio
#print axioms cleanThroughFive
end Transport58
