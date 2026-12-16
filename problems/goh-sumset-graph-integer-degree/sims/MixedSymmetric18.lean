import Std
import Lean

namespace MixedSymmetric18

-- The two summands in a forbidden sum are in A and B. No inverses or
-- finiteness are needed for the incidence inclusion.
theorem mixed_forbidden {G : Type} (add : G → G → G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (B C : G → Prop) (x d y : G)
    (hx : C x) (hxd : C (add x d))
    (hy : C y) (hb : ∃ b, B b ∧ y = add b d) :
    C y ∧ ∃ a b, (B a ∨ C a) ∧ B b ∧ add x y = add a b := by
  obtain ⟨b,hb,hyb⟩ := hb
  refine ⟨hy, add x d,b,Or.inr hxd,hb,?_⟩
  rw [hyb, ←assoc, comm x b, assoc, comm b (add x d)]

-- If x=b+d lies in C then all partners y in C with y+d in A are bad.
theorem translated_forbidden {G : Type} (add : G → G → G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (B C : G → Prop) (b d y : G)
    (hb : B b) (hx : C (add b d))
    (hy : C y) (hy' : B (add y d) ∨ C (add y d)) :
    C y ∧ ∃ a b', (B a ∨ C a) ∧ B b' ∧ add (add b d) y = add a b' := by
  refine ⟨hy,add y d,b,hy',hb,?_⟩
  calc
    add (add b d) y = add b (add d y) := assoc _ _ _
    _ = add b (add y d) := by rw [comm d y]
    _ = add (add y d) b := comm _ _

-- Literal finite cardinality bridge, with a list enumerating the group.
-- The proof does not need nodup (and is therefore also valid for multisets).
theorem mixed_count {G : Type} (add sub : G → G → G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (cancel : ∀ y d, add (sub y d) d = y)
    (B C S : G → Bool) (U : List G) (x d : G) (g : Nat)
    (hs : ∀ a b, (B a = true ∨ C a = true) → B b = true → S (add a b) = true)
    (hx : C x = true) (hxd : C (add x d) = true)
    (bad : U.countP (fun y => C y && S (add x y)) ≤ g) :
    U.countP (fun y => C y && B (sub y d)) ≤ g := by
  apply Nat.le_trans _ bad
  apply List.countP_mono_left
  intro y _ hy
  have hy' := (Bool.and_eq_true_iff.mp hy)
  have h := mixed_forbidden add assoc comm (fun a => B a = true)
    (fun a => C a = true) x d y hx hxd hy'.1 ⟨sub y d,hy'.2,(cancel y d).symm⟩
  obtain ⟨hc,a,b,ha,hb,hab⟩ := h
  apply Bool.and_eq_true_iff.mpr
  exact ⟨hc,by rw [hab]; exact hs a b ha hb⟩

-- Disjoint predicates contained in one predicate have additive counts.
private theorem disjoint_counts {G : Type} (p q r : G → Bool) (U : List G)
    (hd : ∀ x, p x = true → q x = false)
    (hp : ∀ x, p x = true → r x = true)
    (hq : ∀ x, q x = true → r x = true) :
    U.countP p + U.countP q ≤ U.countP r := by
  induction U with
  | nil => simp
  | cons a U ih =>
    rw [List.countP_cons,List.countP_cons,List.countP_cons]
    cases hpa : p a <;> cases hqa : q a <;> cases hra : r a <;> simp_all <;> omega

theorem translated_count {G : Type} (add : G → G → G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (comm : ∀ a b, add a b = add b a)
    (B C S : G → Bool) (U : List G) (b d : G) (g : Nat)
    (hdisj : ∀ y, B y = true → C y = false)
    (hs : ∀ a b, (B a = true ∨ C a = true) → B b = true → S (add a b) = true)
    (hb : B b = true) (hx : C (add b d) = true)
    (bad : U.countP (fun y => C y && S (add (add b d) y)) ≤ g) :
    U.countP (fun y => C y && C (add y d)) +
    U.countP (fun y => C y && B (add y d)) ≤ g := by
  apply Nat.le_trans _ bad
  apply disjoint_counts
  · intro y hy
    have hy' := (Bool.and_eq_true_iff.mp hy)
    cases hb' : B (add y d)
    · simp [hb']
    · have h := hdisj _ hb'
      simp_all
  · intro y hy
    have hy' := (Bool.and_eq_true_iff.mp hy)
    obtain ⟨hc,a,b',ha,hb',hab⟩ := translated_forbidden add assoc comm
      (fun a => B a = true) (fun a => C a = true) b d y hb hx hy'.1 (Or.inr hy'.2)
    apply Bool.and_eq_true_iff.mpr
    exact ⟨hc,by rw [hab]; exact hs a b' ha hb'⟩
  · intro y hy
    have hy' := (Bool.and_eq_true_iff.mp hy)
    obtain ⟨hc,a,b',ha,hb',hab⟩ := translated_forbidden add assoc comm
      (fun a => B a = true) (fun a => C a = true) b d y hb hx hy'.1 (Or.inl hy'.2)
    apply Bool.and_eq_true_iff.mpr
    exact ⟨hc,by rw [hab]; exact hs a b' ha hb'⟩

-- Pointwise unweighted packing with independent thresholds. The assumptions
-- are exactly the mixed-incidence count inequalities, including the symmetric
-- implication r>0 -> e,f<=g. The cross-product form avoids division.
theorem unweighted (r e f g k l : Int)
    (hr : 0 ≤ r) (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g)
    (hk : 0 < k) (hl : 0 < l)
    (hk2 : 2*g ≤ k) (hl2 : g ≤ l) (hweight : g*(k+l) ≤ k*l)
    (he' : 0 < e → r+f ≤ g) (hf' : 0 < f → r+e ≤ g)
    (hr' : 0 < r → e ≤ g ∧ f ≤ g) :
    k*min l r + l*(min k e+min k f) ≤ k*l := by
  have hk0 : 0 ≤ k := by omega
  have hl0 : 0 ≤ l := by omega
  have hkz : min k 0 = 0 := Int.min_eq_right hk0
  have hlz : min l 0 = 0 := Int.min_eq_right hl0
  have hkr := Int.mul_le_mul_of_nonneg_left (Int.min_le_left l r) hk0
  have hle := Int.mul_le_mul_of_nonneg_left (Int.min_le_left k e) hl0
  have hlf := Int.mul_le_mul_of_nonneg_left (Int.min_le_left k f) hl0
  have hcomm : l*k=k*l := by grind
  by_cases er : e=0
  · by_cases fr : f=0
    · subst e f
      rw [hkz]
      simp
      exact hkr
    · have hfp : 0 < f := by omega
      have hrg := hf' hfp
      by_cases rz : r=0
      · subst r e
        rw [hlz,hkz]
        simpa [hcomm] using hlf
      · have hfg := (hr' (by omega)).2
        have h1 := Int.mul_le_mul_of_nonneg_left (show r ≤ g by omega) hk0
        have h2 := Int.mul_le_mul_of_nonneg_left hfg hl0
        rw [er,hkz,Int.min_eq_right (show r ≤ l by omega),Int.min_eq_right (show f ≤ k by omega)]
        simp
        have h3 : g*(k+l)=k*g+l*g := by grind
        omega
  · have hep : 0 < e := by omega
    by_cases fr : f=0
    · have hrg := he' hep
      by_cases rz : r=0
      · subst r f
        rw [hlz,hkz]
        simpa [hcomm] using hle
      · have heg := (hr' (by omega)).1
        have h1 := Int.mul_le_mul_of_nonneg_left (show r ≤ g by omega) hk0
        have h2 := Int.mul_le_mul_of_nonneg_left heg hl0
        rw [fr,hkz,Int.min_eq_right (show r ≤ l by omega),Int.min_eq_right (show e ≤ k by omega)]
        simp
        have h3 : g*(k+l)=k*g+l*g := by grind
        omega
    · have hrg := he' hep
      have hrg2 := hf' (by omega)
      rw [Int.min_eq_right (show r ≤ l by omega),Int.min_eq_right (show e ≤ k by omega),Int.min_eq_right (show f ≤ k by omega)]
      have h1 := Int.mul_le_mul_of_nonneg_left (show e+f ≤ 2*(g-r) by omega) hl0
      have h2 : l*(2*(g-r))=2*l*g-2*l*r := by grind
      by_cases h : k ≤ 2*l
      · have h3 := Int.mul_le_mul_of_nonneg_right h hr
        have h4 := Int.mul_le_mul_of_nonneg_left hk2 hl0
        have h5 : l*(2*g)=2*l*g := by grind
        omega
      · have h3 := Int.mul_le_mul_of_nonneg_right (show 2*l ≤ k by omega) (show 0 ≤ g-r by omega)
        have h4 := Int.mul_le_mul_of_nonneg_left (show g ≤ l by omega) hk0
        have h5 : (2*l)*(g-r)=2*l*g-2*l*r := by grind
        have h6 : k*(g-r)=k*g-k*r := by grind
        omega

#print axioms mixed_forbidden
#print axioms translated_forbidden
#print axioms mixed_count
#print axioms translated_count
#print axioms unweighted
end MixedSymmetric18
