import Std

/-! A143: kernel-size bound for a binary low-rank update.
The linear-algebra dimension inputs are explicit finite encodings of the
two auxiliary kernels. The fiber injection and cardinality deduction are
formalized; no rank-normal-form theorem or unproved axioms are added. -/
namespace RankCorrection143

theorem fin_injection_le {a b : Nat} (f : Fin a → Fin b)
    (hf : Function.Injective f) : a ≤ b := by
  let l := (List.finRange a).map f
  have hn : l.Nodup := by
    apply List.nodup_iff_pairwise_ne.mpr
    apply List.pairwise_map.mpr
    exact (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange a)).imp
      (fun h eq => h (hf eq))
  have hs : l ⊆ List.finRange b := by
    intro x _
    exact List.mem_finRange x
  have h := hn.length_le_of_subset hs
  simpa [l] using h

def pairCode {a b : Nat} (x : Fin a) (y : Fin b) : Fin (a*b) :=
  ⟨y.val + x.val*b, by
    have h₁ := Nat.add_lt_add_right y.isLt (x.val*b)
    have h₂ : (x.val+1)*b ≤ a*b :=
      Nat.mul_le_mul_right b (by omega)
    rw [Nat.add_mul, Nat.one_mul] at h₂
    omega⟩

theorem pairCode_injective {a b : Nat} {x x' : Fin a} {y y' : Fin b}
    (h : pairCode x y = pairCode x' y') : x = x' ∧ y = y' := by
  have hval : y.val + x.val*b = y'.val + x'.val*b := congrArg Fin.val h
  have hb : 0 < b := Nat.zero_lt_of_lt y.isLt
  have hmod := congrArg (· % b) hval
  simp only [Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt y.isLt,
    Nat.mod_eq_of_lt y'.isLt] at hmod
  have hdiv := congrArg (· / b) hval
  rw [Nat.add_mul_div_right _ _ hb, Nat.add_mul_div_right _ _ hb,
    Nat.div_eq_of_lt y.isLt, Nat.div_eq_of_lt y'.isLt,
    Nat.zero_add, Nat.zero_add] at hdiv
  exact ⟨Fin.ext hdiv, Fin.ext hmod⟩

/-- For Hx=Z(B(Qx)), Q maps the solution into ker(P∘Z∘B), where
    P kills H. Two solutions with the same Q differ in ker H∩ker Q.
    Finite injective encodings of these kernels give the product bound. -/
theorem kernel_size_bound {n j p k d e : Nat}
    (H : BitVec n → BitVec n) (Q : BitVec n → BitVec j)
    (Z : BitVec j → BitVec n) (B : BitVec j → BitVec j)
    (P : BitVec n → BitVec p)
    (hH : ∀ x y, H (x ^^^ y) = H x ^^^ H y)
    (hQ : ∀ x y, Q (x ^^^ y) = Q x ^^^ Q y)
    (hP : ∀ x, P (H x) = 0)
    (K : Fin k → BitVec n) (hK : Function.Injective K)
    (sol : ∀ i, H (K i) = Z (B (Q (K i))))
    (codeD : {x : BitVec n // H x = 0 ∧ Q x = 0} → Fin d)
    (injD : Function.Injective codeD)
    (codeY : {y : BitVec j // P (Z (B y)) = 0} → Fin e)
    (injY : Function.Injective codeY) : k ≤ d*e := by
  classical
  let value := fun i : Fin k => Q (K i)
  let repr := fun y : {y : BitVec j // ∃ i : Fin k, value i = y} =>
    Classical.choose y.property
  have hrepr : ∀ y, value (repr y) = y.val := fun y =>
    Classical.choose_spec y.property
  let r := fun i : Fin k => repr ⟨value i, ⟨i,rfl⟩⟩
  have hr : ∀ i, value (r i) = value i := fun i => hrepr _
  have hrEq : ∀ i l, value i = value l → r i = r l := by
    intro i l eq
    exact congrArg repr (Subtype.ext eq)
  let diff := fun i : Fin k => K i ^^^ K (r i)
  have hd : ∀ i, H (diff i) = 0 ∧ Q (diff i) = 0 := by
    intro i
    have eq : Q (K (r i)) = Q (K i) := hr i
    dsimp [diff]
    constructor
    · rw [hH, sol i, sol (r i), eq, BitVec.xor_self]
    · rw [hQ, eq, BitVec.xor_self]
  have hy : ∀ i, P (Z (B (value i))) = 0 := by
    intro i
    exact (congrArg P (sol i)).symm.trans (hP (K i))
  let code := fun i : Fin k => pairCode (codeD ⟨diff i,hd i⟩) (codeY ⟨value i,hy i⟩)
  apply fin_injection_le code
  intro i l eq
  have h := pairCode_injective eq
  have hdiff : diff i = diff l := congrArg Subtype.val (injD h.1)
  have hval : value i = value l := congrArg Subtype.val (injY h.2)
  have hre : r i = r l := hrEq i l hval
  dsimp [diff] at hdiff
  rw [hre] at hdiff
  have h' := congrArg (· ^^^ K (r l)) hdiff
  rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero,
      BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero] at h'
  exact hK h'

/-- Conversion from kernel cardinality bounds to dimension bounds. -/
theorem power_dimension_bound {ap a u v j : Nat}
    (hu : u ≤ a) (hv : v ≤ j)
    (h : 2^ap ≤ 2^(a-u)*2^(j-v)) :
    ap ≤ a+j-u-v := by
  rw [← Nat.pow_add] at h
  have h' : ap ≤ (a-u)+(j-v) := by
    apply Nat.le_of_not_gt
    intro hlt
    exact (Nat.not_lt_of_ge h) (Nat.pow_lt_pow_right (by decide) hlt)
  omega

/-- The lower-bound kernel embeddings and the product upper bound give
    the nullity interval used by the integer certificate. -/
theorem nullity_interval {ap a u v j m : Nat}
    (hua : u ≤ a) (hva : v ≤ a) (hvj : v ≤ j)
    (h1 : 2^(a-u) ≤ 2^ap) (h2 : 2^(a-v) ≤ 2^ap)
    (h3 : 2^ap ≤ 2^(a-u)*2^(j-v)) (hm : ap ≤ m) :
    a - min u v ≤ ap ∧ ap ≤ min m (a+j-u-v) := by
  have lower (x : Nat) (hx : 2^x ≤ 2^ap) : x ≤ ap := by
    apply Nat.le_of_not_gt
    intro hlt
    exact (Nat.not_lt_of_ge hx) (Nat.pow_lt_pow_right (by decide) hlt)
  have hl := lower _ h1
  have hr := lower _ h2
  have hu := power_dimension_bound hua hvj h3
  constructor
  · omega
  · omega

end RankCorrection143

#print axioms RankCorrection143.fin_injection_le
#print axioms RankCorrection143.pairCode_injective
#print axioms RankCorrection143.kernel_size_bound
#print axioms RankCorrection143.power_dimension_bound
#print axioms RankCorrection143.nullity_interval
