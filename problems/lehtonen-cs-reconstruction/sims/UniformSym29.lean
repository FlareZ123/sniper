import Std

namespace UniformSym29
variable {A B : Type} [DecidableEq A]

def Copies (b : Nat) (xs : List A) : List A :=
  match b with
  | 0 => []
  | n+1 => xs ++ Copies n xs

theorem count_copies (b : Nat) (xs : List A) (a : A) :
    (Copies b xs).count a = b * xs.count a := by
  induction b with
  | zero => simp [Copies]
  | succ b ih => simp [Copies, List.count_append, ih, Nat.succ_mul, Nat.add_comm]

theorem length_copies (b : Nat) (xs : List A) :
    (Copies b xs).length = b * xs.length := by
  induction b with
  | zero => simp [Copies]
  | succ b ih => simp [Copies, List.length_append, ih, Nat.succ_mul, Nat.add_comm]

def Symmetric (f : List A → B) : Prop := ∀ xs ys, xs.Perm ys → f xs = f ys

def Edge (f g : List A → B) (b t w : Nat) : Prop :=
  ∀ x y z : List A, x.length = t → y.length = t → z.length = w →
    f (Copies b x ++ y ++ z) = g (x ++ Copies b y ++ z)

-- General weighted spare-token exchange. The actual words have repeated
-- blocks of arbitrary uniform weight b, not just pairs.
theorem exchange_one {f g : List A → B} {b t w : Nat}
    (hf : Symmetric f) (hg : Symmetric g) (edge : Edge f g b t w)
    (X Y C : List A) (x y z : A)
    (hx : X.length + 1 = t) (hy : Y.length + 1 = t)
    (hc : C.length + 1 = w) :
    f (Copies b (x::X) ++ (y::Y) ++ (z::C)) =
    f (Copies b (y::X) ++ (x::Y) ++ (z::C)) := by
  calc
    _ = f (Copies b (x::X) ++ (z::Y) ++ (y::C)) := by
      apply hf; apply List.perm_iff_count.mpr; intro a
      simp only [List.count_append, List.count_cons]; omega
    _ = g ((x::X) ++ Copies b (z::Y) ++ (y::C)) :=
      edge _ _ _ (by simpa using hx) (by simpa using hy) (by simpa using hc)
    _ = g ((y::X) ++ Copies b (z::Y) ++ (x::C)) := by
      apply hg; apply List.perm_iff_count.mpr; intro a
      simp only [List.count_append, List.count_cons]; omega
    _ = f (Copies b (y::X) ++ (z::Y) ++ (x::C)) :=
      (edge _ _ _ (by simpa using hx) (by simpa using hy) (by simpa using hc)).symm
    _ = _ := by
      apply hf; apply List.perm_iff_count.mpr; intro a
      simp only [List.count_append, List.count_cons]; omega

-- All t selected tokens may be exchanged with the disjoint t unselected
-- tokens while a single spare remains; counts are tracked literally.
theorem exchange_many {f g : List A → B} {b t w : Nat}
    (hf : Symmetric f) (hg : Symmetric g) (edge : Edge f g b t w)
    (C : List A) (z : A) (hc : C.length + 1 = w)
    (P Q a d : List A) (ha : P.length + a.length = t)
    (hd : Q.length + d.length = t) (had : a.length = d.length) :
    f (Copies b (P++a) ++ (Q++d) ++ (z::C)) =
    f (Copies b (P++d) ++ (Q++a) ++ (z::C)) := by
  induction a generalizing d P Q with
  | nil =>
      have : d = [] := List.eq_nil_of_length_eq_zero (by simpa using had.symm)
      subst d; rfl
  | cons x a ih =>
      cases d with
      | nil => simp at had
      | cons y d =>
        have hlen : a.length = d.length := by simpa using had
        have hx : (P++a).length + 1 = t := by simp at ha ⊢; omega
        have hy : (Q++d).length + 1 = t := by simp at hd ⊢; omega
        calc
          _ = f (Copies b (x::(P++a)) ++ (y::(Q++d)) ++ (z::C)) := by
            apply hf; apply List.perm_iff_count.mpr; intro u
            simp only [List.count_append, count_copies, List.count_cons]
            rw [show (P.count u + (a.count u + if (x == u) = true then 1 else 0)) =
              (P.count u + a.count u + if (x == u) = true then 1 else 0) by omega]
            omega
          _ = f (Copies b (y::(P++a)) ++ (x::(Q++d)) ++ (z::C)) :=
            exchange_one hf hg edge (P++a) (Q++d) C x y z hx hy hc
          _ = f (Copies b ((y::P)++a) ++ ((x::Q)++d) ++ (z::C)) := rfl
          _ = f (Copies b ((y::P)++d) ++ ((x::Q)++a) ++ (z::C)) :=
            ih (y::P) (x::Q) d (by simp at hx ⊢; omega)
              (by simp at hy ⊢; omega) hlen
          _ = _ := by
            apply hf; apply List.perm_iff_count.mpr; intro u
            simp only [List.count_append, count_copies, List.count_cons]
            rw [show (P.count u + (if (y == u) = true then 1 else 0) + d.count u) =
              (P.count u + (d.count u + if (y == u) = true then 1 else 0)) by omega]
            omega

theorem disjoint_aligned {f g : List A → B} {b t w : Nat}
    (hf : Symmetric f) (hg : Symmetric g) (edge : Edge f g b t w)
    (hw : 0 < w) (a d c : List A)
    (ha : a.length = t) (hd : d.length = t) (hc : c.length = w) :
    f (Copies b a ++ d ++ c) = g (Copies b a ++ d ++ c) := by
  cases c with
  | nil => simp at hc; omega
  | cons z C =>
    have hw' : C.length + 1 = w := by simpa using hc
    calc
      _ = f (Copies b d ++ a ++ (z::C)) := by
        simpa using exchange_many hf hg edge C z hw' [] [] a d
          (by simpa using ha) (by simpa using hd) (ha.trans hd.symm)
      _ = g (d ++ Copies b a ++ (z::C)) := edge d a _ hd ha hc
      _ = _ := by
        apply hg; apply List.perm_iff_count.mpr; intro u
        simp only [List.count_append]; omega

-- A literal mod-(b+1) obstruction. The two profiles sum to a multiple
-- of b+1 at every label when the mark sets exhaust the independent slots.
theorem boundary_sum (b : Nat) (x y : List A) (a : A) :
    ((Copies b x ++ y).count a + (x ++ Copies b y).count a) % (b+1) = 0 := by
  simp only [List.count_append, count_copies]
  rw [show b*x.count a+y.count a+(x.count a+b*y.count a) = (b+1)*(x.count a+y.count a) by
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_add]; omega]
  exact Nat.mul_mod_right _ _

-- From opposite residues, 1 on one side is equivalent to b on the other.
theorem opposite_residue (b x y : Nat) (hb : 2 ≤ b) (h : (x+y)%(b+1)=0) :
    x%(b+1)=1 ↔ y%(b+1)=b := by
  have hx := Nat.mod_lt x (show 0 < b+1 by omega)
  have hy := Nat.mod_lt y (show 0 < b+1 by omega)
  rw [Nat.add_mod] at h
  constructor
  · intro hx1
    rw [hx1] at h
    by_cases hlt : 1+y%(b+1) < b+1
    · rw [Nat.mod_eq_of_lt hlt] at h; omega
    · omega
  · intro hyb
    rw [hyb] at h
    by_cases hlt : x%(b+1)+b < b+1
    · rw [Nat.mod_eq_of_lt hlt] at h; omega
    · rw [Nat.mod_eq_sub_mod (show b+1 ≤ x%(b+1)+b by omega)] at h
      rw [Nat.mod_eq_of_lt (show x%(b+1)+b-(b+1) < b+1 by omega)] at h
      omega

def modOne (b : Nat) (xs : List Bool) : Bool := xs.count true % (b+1) == 1
def modB (b : Nat) (xs : List Bool) : Bool := xs.count true % (b+1) == b

theorem boundary_equal (b t : Nat) (hb : 2 ≤ b) : Edge (modOne b) (modB b) b t 0 := by
  intro x y z hx hy hz
  have : z=[] := List.eq_nil_of_length_eq_zero hz
  subst z
  unfold modOne modB
  simp only [List.append_nil]
  apply Bool.eq_iff_iff.mpr
  simp only [beq_iff_eq]
  exact opposite_residue b _ _ hb (boundary_sum b x y true)

theorem boundary_distinct (b t : Nat) (hb : 2 ≤ b) (ht : 0 < t) :
    ∃ xs : List Bool, xs.length = (b+1)*t ∧ modOne b xs ≠ modB b xs := by
  have hbt : 0 < (b+1)*t := Nat.mul_pos (by omega) ht
  refine ⟨true :: List.replicate ((b+1)*t-1) false, ?_, ?_⟩
  · simp; omega
  · simp [modOne,modB,List.count_replicate,Nat.mod_eq_of_lt (show 1 < b+1 by omega)]
    omega

#print axioms count_copies
#print axioms exchange_one
#print axioms exchange_many
#print axioms disjoint_aligned
#print axioms boundary_sum
#print axioms opposite_residue
#print axioms boundary_equal
#print axioms boundary_distinct
end UniformSym29
