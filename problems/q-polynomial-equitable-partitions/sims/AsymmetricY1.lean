import Std

/-- In a J={p,q} cover, two disjoint opposite-contained private sets cannot
    both avoid q: by the nonmutual gate each must then contain p. -/
theorem noTwoSharedAvoidQ {p q : Nat} {U V : Nat → Prop}
    (hu : U p ∨ U q) (hv : V p ∨ V q)
    (hqu : ¬ U q) (hqv : ¬ V q)
    (hdisj : ∀ x, U x → V x → False) : False := by
  exact hdisj p (hu.resolve_right hqu) (hv.resolve_right hqv)

/-- A nonowner cover with q-private size at least 3 and z-private size at
    least 2 has exactly disjoint private sizes 3,1,2. -/
theorem lastPacking {a b c : Nat} (ha : 3 ≤ a) (hb : 1 ≤ b)
    (hc : 2 ≤ c) (hs : a+b+c ≤ 6) : a=3 ∧ b=1 ∧ c=2 := by omega

inductive Grade where | A | B | C deriving DecidableEq
inductive Lift where | diagB | diagC | mixedBC deriving DecidableEq

def retainsA (r : Grade → Nat) (l : Lift) : Prop :=
  match l with
  | .diagB => r .A = r .B
  | .diagC => r .A = r .C
  | .mixedBC => r .A = r .B ∨ r .A = r .C

def hasC : Lift → Prop
  | .diagB => False
  | .diagC => True
  | .mixedBC => True

/-- A foreign lift that loses the owner's A, but has pure grade <=4,
    must be X-type if its original A is diagonal. -/
theorem diagonalLiftIsX (r : Grade → Nat) (l : Lift)
    (hsep : r .A ≠ r .B) (h : retainsA r l) :
    r .A = r .C ∧ r .C ≠ r .B ∧ hasC l := by
  cases l with
  | diagB => exact (hsep h).elim
  | diagC =>
    change r .A = r .C at h
    exact ⟨h, fun hcb => hsep (h.trans hcb), trivial⟩
  | mixedBC =>
    change r .A = r .B ∨ r .A = r .C at h
    have hac := h.resolve_left hsep
    exact ⟨hac, fun hcb => hsep (hac.trans hcb), trivial⟩

/-- For q a Y, the opposite foreign X coatom is BB, so the f-unit lift
    cannot contain C. These are precisely the two conflicting residue
    requirements in the last private-triple argument. -/
theorem noDiagonalTriple (rf rg : Grade → Nat) (lf lg : Lift)
    (hf : rf .A ≠ rf .B) (hg : rg .A ≠ rg .B)
    (hflift : retainsA rf lf) (hglift : retainsA rg lg)
    (hcross : rg .C ≠ rg .B → ¬ hasC lf) : False := by
  have xf := diagonalLiftIsX rf lf hf hflift
  have xg := diagonalLiftIsX rg lg hg hglift
  exact hcross xg.2.1 xf.2.2

#print axioms noTwoSharedAvoidQ
#print axioms lastPacking
#print axioms diagonalLiftIsX
#print axioms noDiagonalTriple
