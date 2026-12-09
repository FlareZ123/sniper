import Std

namespace AE6Witness16

-- A directionwise matching on scalar parameters after deleting the unique
-- zero and rank-drop parameter.  These hypotheses are precisely the
-- cancellation and additive inverse identities for translation by the mark.
theorem shifted_mark_bijection {F : Type} (zero one negOne : F)
    (subOne addOne : F → F)
    (leftInv : ∀ t, addOne (subOne t) = t)
    (rightInv : ∀ t, subOne (addOne t) = t)
    (hOne : subOne one = zero) (hZero : subOne zero = negOne) :
    ∃ (f : {t : F // t ≠ zero ∧ t ≠ one} → {s : F // s ≠ zero ∧ s ≠ negOne})
      (g : {s : F // s ≠ zero ∧ s ≠ negOne} → {t : F // t ≠ zero ∧ t ≠ one}),
      (∀ t, g (f t) = t) ∧ (∀ s, f (g s) = s) := by
  have subInject : ∀ a b, subOne a = subOne b → a = b := by
    intro a b h
    have e := congrArg addOne h
    simpa [leftInv] using e
  let f : {t : F // t ≠ zero ∧ t ≠ one} → {s : F // s ≠ zero ∧ s ≠ negOne} :=
    fun t => ⟨subOne t.val, fun h => t.property.2 (subInject _ _ (h.trans hOne.symm)),
      fun h => t.property.1 (subInject _ _ (h.trans hZero.symm))⟩
  let g : {s : F // s ≠ zero ∧ s ≠ negOne} → {t : F // t ≠ zero ∧ t ≠ one} :=
    fun s => ⟨addOne s.val, fun h => s.property.2 (by
      have e := congrArg subOne h
      simpa [rightInv, hZero] using e), fun h => s.property.1 (by
      have e := congrArg subOne h
      simpa [rightInv, hOne] using e)⟩
  refine ⟨f, g, ?_, ?_⟩
  · intro t
    apply Subtype.ext
    exact leftInv t.val
  · intro s
    apply Subtype.ext
    exact rightInv s.val

-- Rank-two decomposition closure eliminates every off-diagonal witness:
-- if inner rank-two vertices decompose into white vectors, each summand
-- is inner. The operation diff is z-u, and add u (diff z u)=z.
theorem no_outer_inner {V : Type} (inner white gray : V → Prop)
    (add diff : V → V → V)
    (cancel : ∀ z u, add u (diff z u) = z)
    (closed : ∀ r s, white r → white s → gray (add r s) →
       inner (add r s) → inner r ∧ inner s)
    (u v : V) (hu : white u) (hou : ¬ inner u)
    (hv : gray v) (hiv : inner v) : ¬ white (diff v u) := by
  intro h
  have hg : gray (add u (diff v u)) := by rw [cancel]; exact hv
  have hi : inner (add u (diff v u)) := by rw [cancel]; exact hiv
  exact hou (closed _ _ hu h hg hi).1

-- Finite positive block subtraction for the AE6 outer middle layer.
theorem outer_degree (q : Nat) : q^4*(q^4+1) - q^4 = q^8 := by
  have h : q^4*(q^4+1) = q^8+q^4 := by
    rw [Nat.mul_add, Nat.mul_one, ← Nat.pow_add]
  omega

theorem outer_positive (q : Nat) (hq : 0 < q) :
    0 < q^4*(q^4+1) - q^4 := by
  rw [outer_degree]
  exact Nat.pow_pos hq

-- Count one singular representative in each affine line of length q
-- inside a q^8-element fiber, as used in the inner tangent block.
theorem inner_tangent_count (q m : Nat) (hq : 0 < q)
    (h : q*m = q^8) : m = q^7 := by
  have h' : q*m = q*(q^7) := by rw [h, ← Nat.pow_succ']
  exact Nat.eq_of_mul_eq_mul_left hq h'

-- If the projective matching on tangent directions is a bijection and
-- each fiber has an explicitly bijective scalar map, their union gives
-- a bijection of all nonzero rank-one representatives. This is the
-- formal block-lifting step, including the inverse across fibers.
theorem fiber_matching {D E A B : Type}
    (f : D → E) (g : E → D) (leftInv : ∀ d, g (f d) = d)
    (rightInv : ∀ e, f (g e) = e)
    (map : D → A → B)
    (mapInject : ∀ d (a b : A), map d a = map d b → a = b)
    (mapSurj : ∀ d (b : B), ∃ a : A, map d a = b) :
    (∀ x y : D × A, (f x.1, map x.1 x.2) =
                      (f y.1, map y.1 y.2) → x = y) ∧
    (∀ y : E × B, ∃ x : D × A, (f x.1, map x.1 x.2) = y) := by
  constructor
  · intro x y heq
    have h : f x.1 = f y.1 := congrArg Prod.fst heq
    have h' := congrArg g h
    simp only [leftInv] at h'
    have hp : map x.1 x.2 = map x.1 y.2 := by
      have hs := congrArg Prod.snd heq
      simpa only [← h'] using hs
    exact Prod.ext h' (mapInject x.1 x.2 y.2 hp)
  · intro y
    obtain ⟨a, ha⟩ := mapSurj (g y.1) y.2
    exact ⟨(g y.1, a), Prod.ext (rightInv y.1) ha⟩

#print axioms shifted_mark_bijection
#print axioms no_outer_inner
#print axioms outer_degree
#print axioms outer_positive
#print axioms inner_tangent_count
#print axioms fiber_matching

end AE6Witness16
