import Std

/-! Logical, lattice and arithmetic core of the arbitrary-field polar
reduction and rank-three no-small-cut theorem.  The manuscript proves
subspace geometry, rank facts and all geometric realization hypotheses. -/
namespace PolarReductionC55

-- The exact lattice calculation on the radical quotient.
theorem inducedInvolution {S : Type} (p : S → S) (inf sup : S → S → S)
    (inv : ∀ X, p (p X) = X)
    (dm : ∀ X Y, p (inf X Y) = sup (p X) (p Y))
    (A L : S) (modularStep : inf (sup A L) (p L) = A) :
    inf (p (inf (p A) (p L))) (p L) = A := by
  rw [dm, inv, inv]
  exact modularStep

-- The projected cocircuit is the induced perpendicular of the restricted flat.
theorem projectedPerp {S : Type} (p : S → S) (inf sup : S → S → S)
    (inv : ∀ X, p (p X) = X)
    (dm : ∀ X Y, p (inf X Y) = sup (p X) (p Y))
    (H L : S) (modularStep : inf (sup (p H) L) (p L) =
      sup (p H) (inf L (p L))) :
    inf (p (inf H (p L))) (p L) = sup (p H) (inf L (p L)) := by
  rw [dm, inv]
  exact modularStep

-- Graph lifts of a quotient circuit: enough output dimensions to cut to 1.
theorem smallLiftCut (l k : Nat) (hk : 0 < k) (hle : k ≤ l+1) :
    ∃ a : Nat, a ≤ l ∧ a+1 = k := ⟨k-1, by omega, by omega⟩

-- If the radical reduction is free, its lines are projected cocircuits.
-- Thus the full-rank residual subspace is disjoint from every quotient circuit.
theorem freeResidualHole {Point Circuit Cut : Type}
    (inW : Point → Prop) (inC : Point → Circuit → Prop)
    (inD : Point → Cut → Prop)
    (cover : ∀ x, inW x → ∃ d, ∀ y, inD y d ↔ y = x)
    (noPointCut : ∀ c d x, inC x c → inD x d →
       (∀ y, inC y c → inD y d → y = x) → False) :
    ∀ x c, inW x → ¬ inC x c := by
  intro x c hx hc
  obtain ⟨d, hd⟩ := cover x hx
  exact noPointCut c d x hc ((hd x).mpr rfl) (fun y _ hy => (hd y).mp hy)

-- The essential rank-two-cocircuit graph code is impossible: all reductions
-- are injective, some nontrivial reduction is onto, and every pair has a
-- common reduction (the image of its difference fits in a plane).
theorem graphCodeObstruction {Lift Plane Value : Type}
    (red : Plane → Lift → Value)
    (inj : ∀ s f g, red s f = red s g → f = g)
    (coincide : ∀ f g, ∃ s, red s f = red s g)
    (s0 : Plane) (v0 v1 : Value) (hne : v0 ≠ v1)
    (onto : ∀ v, ∃ f, red s0 f = v) : False := by
  obtain ⟨f, hf⟩ := onto v0
  obtain ⟨g, hg⟩ := onto v1
  obtain ⟨s, hs⟩ := coincide f g
  have hfg := inj s f g hs
  subst g
  exact hne (hf.symm.trans hg)

-- Dependent one-dimensional extension of a plane inside a cocircuit
-- yields a prohibited intersection of dimension 1 or 2.
theorem planeClosureCut (c k : Nat) (hc : 2 ≤ c) (hle : c ≤ 3)
    (hinter : c+2 ≤ 3+k) (hk : k ≤ 2) : k = 1 ∨ k = 2 := by omega

-- The lattice proof of a nondegenerate plane uses either an isotropic
-- nonradical line paired nonorthogonally, or two orthogonal anisotropic
-- nonradical lines.  This formalizes the case split at the incidence level.
theorem nondegeneratePair {Line : Type} (nonrad iso : Line → Prop)
    (orth : Line → Line → Prop) (good : Line → Line → Prop)
    (exist : ∃ x, nonrad x)
    (partner : ∀ x, nonrad x → ∃ y, ¬ orth x y)
    (orthPartner : ∀ x, nonrad x → ∃ y, nonrad y ∧ orth x y)
    (isoPair : ∀ x y, iso x → ¬ orth x y → good x y)
    (anisoPair : ∀ x y, ¬ iso x → ¬ iso y → orth x y → good x y) :
    ∃ x y, good x y := by
  classical
  by_cases h : ∃ x, nonrad x ∧ iso x
  · obtain ⟨x, hn, hi⟩ := h
    obtain ⟨y, hp⟩ := partner x hn
    exact ⟨x, y, isoPair x y hi hp⟩
  · obtain ⟨x, hx⟩ := exist
    obtain ⟨y, hy, ho⟩ := orthPartner x hx
    exact ⟨x, y, anisoPair x y (fun hi => h ⟨x,hx,hi⟩)
      (fun hi => h ⟨y,hy,hi⟩) ho⟩

-- If every rank-two flat is totally isotropic, an independent
-- nonorthogonal pair is impossible.
theorem isotropicFlatContradiction {Line Flat : Type}
    (indep orth : Line → Line → Prop) (inside : Line → Flat → Prop)
    (extend : ∀ x y, indep x y → ∃ H, inside x H ∧ inside y H)
    (isotropic : ∀ H x y, inside x H → inside y H → orth x y)
    (pair : ∃ x y, indep x y ∧ ¬ orth x y) : False := by
  obtain ⟨x,y,hi,hn⟩ := pair
  obtain ⟨H,hx,hy⟩ := extend x y hi
  exact hn (isotropic H x y hx hy)

-- Dimensions of the polar residual.
theorem polarResidualCorank (n R l k m S : Nat)
    (hn : n = R+S) (hm : m+l+k = n) (hr : R ≤ m) :
    m-R+l+k = S := by omega
theorem lowEffectiveCorank (S l k s : Nat) (hl : 1 ≤ l)
    (hs : s+l+k = S) (hS : S ≤ 4) : s ≤ 3 := by omega
theorem loopfulFrontier (R S l k s : Nat) (hl : 1 ≤ l)
    (hs : s+l+k = S) (hr : 4 ≤ R) (heff : 4 ≤ s) :
    4 ≤ R ∧ 5+k ≤ S := by omega

-- Stronger basis-hole inequality after pinning an independent flat
-- of rank q in the projected orthogonal spanning space.
theorem fixedFlatHole (R q s t u m : Nat) (hq : q < R)
    (hm : m = R+s) (hu : u+t = s)
    (hspan : m-q ≤ (R-q)*(u+1)) :
    (R-q)*t ≤ (R-q-1)*s := by
  have hr : 1 ≤ R-q := by omega
  have hsum : (R-q)*u + (R-q)*t = (R-q)*s := by rw [← Nat.mul_add, hu]
  have hs : R-q+s ≤ (R-q)*u+(R-q) := by
    have he : m-q = R-q+s := by omega
    rw [he, Nat.mul_add, Nat.mul_one] at hspan
    exact hspan
  have hsplit : (R-q-1)*s+s = (R-q)*s := by
    calc
      (R-q-1)*s+s = (R-q-1)*s+1*s := by simp
      _ = (R-q-1+1)*s := by rw [Nat.add_mul]
      _ = (R-q)*s := by congr 1; omega
  omega
theorem onePinnedAtom (R s t : Nat) (hR : 2 ≤ R)
    (h : (R-1)*t ≤ (R-1-1)*s) : (R-1)*t ≤ (R-2)*s := by
  have he : R-1-1 = R-2 := by omega
  simpa only [he] using h
theorem fullHyperplanePinned (R q s t : Nat) (hR : 1 ≤ R)
    (hq : q+1 = R) (h : (R-q)*t ≤ (R-q-1)*s) : t = 0 := by
  have h1 : R-q = 1 := by omega
  rw [h1] at h
  simp at h
  omega

-- If a loopful nonfree q-matroid has a small quotient circuit,
-- its preimage hole is nonspanning, so pinning a singleton atom applies.
theorem smallCircuitBound (R s t c : Nat) (hc : c ≤ t)
    (h : (R-1)*t ≤ (R-2)*s) : (R-1)*c ≤ (R-2)*s :=
  Nat.le_trans (Nat.mul_le_mul_left (R-1) hc) h

#print axioms inducedInvolution
#print axioms projectedPerp
#print axioms smallLiftCut
#print axioms freeResidualHole
#print axioms graphCodeObstruction
#print axioms planeClosureCut
#print axioms nondegeneratePair
#print axioms isotropicFlatContradiction
#print axioms polarResidualCorank
#print axioms lowEffectiveCorank
#print axioms loopfulFrontier
#print axioms fixedFlatHole
#print axioms onePinnedAtom
#print axioms fullHyperplanePinned
#print axioms smallCircuitBound
end PolarReductionC55
