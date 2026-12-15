import Std

namespace CRTAgent80

-- A tournament selector need not be the half-interval selector.
def delta {A : Type} [DecidableEq A] (a b : A) : Int := if a = b then 1 else 0

def productMatrix {p q : Nat} (B : Fin p → Fin p → Int)
    (i j : Fin p × Fin (q+1)) : Int := delta i.2 j.2 - B i.1 j.1

-- Literal matrix semantics: all product vertices, not a surrogate pattern.
theorem product_diagonal {p q : Nat} (B : Fin p → Fin p → Int)
    (hdiag : ∀ a, B a a = 0) (i : Fin p × Fin (q+1)) :
    productMatrix B i i = 1 := by
  simp [productMatrix, delta, hdiag]

theorem product_offdiagonal {p q : Nat} (B : Fin p → Fin p → Int)
    (hdiag : ∀ a, B a a = 0)
    (hbit : ∀ a b, B a b = 0 ∨ B a b = 1)
    (hopp : ∀ a b, a ≠ b → B a b + B b a = 1)
    (i j : Fin p × Fin (q+1)) (hij : i ≠ j) :
    productMatrix B i j * productMatrix B j i = 0 := by
  by_cases ha : i.1 = j.1
  · have hb : i.2 ≠ j.2 := by
      intro h; exact hij (Prod.ext ha h)
    have hb' : j.2 ≠ i.2 := Ne.symm hb
    simp [productMatrix, delta, hb, hb', ha, hdiag]
  · have hs := hopp i.1 j.1 ha
    rcases hbit i.1 j.1 with h0 | h1
    · have h' : B j.1 i.1 = 1 := by omega
      by_cases hb : i.2 = j.2
      · simp [productMatrix, delta, hb, h0, h']
      · simp [productMatrix, delta, hb, Ne.symm hb, h0, h']
    · have h' : B j.1 i.1 = 0 := by omega
      by_cases hb : i.2 = j.2
      · simp [productMatrix, delta, hb, h1, h']
      · simp [productMatrix, delta, hb, Ne.symm hb, h1, h']

-- First group: one baseline row for every first coordinate, all second
-- coordinates equal to 0. Second group: q changes relative to baseline.
-- Thus the witness uses p+q, not p+q+1, rank-one factors.
def rowBase {p q : Nat} (B : Fin p → Fin p → Int) (a : Fin p)
    (j : Fin p × Fin (q+1)) : Int := delta (0 : Fin (q+1)) j.2 - B a j.1

def rowChange {p q : Nat} (b : Fin q) (j : Fin p × Fin (q+1)) : Int :=
    delta b.succ j.2 - delta (0 : Fin (q+1)) j.2

private theorem selectSum {A : Type} [DecidableEq A] (l : List A) (hn : l.Nodup)
    (x : A) (g : A → Int) :
    (l.map (fun a => delta x a * g a)).sum = if x ∈ l then g x else 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h := List.nodup_cons.mp hn
    simp only [List.map_cons, List.sum_cons, List.mem_cons]
    rw [ih h.2]
    by_cases he : x = a
    · subst x
      simp [delta, h.1]
    · simp [delta, he]

private theorem fullSelect {k : Nat} (x : Fin k) (g : Fin k → Int) :
    ((List.finRange k).map (fun a => delta x a * g a)).sum = g x := by
  rw [selectSum _ (List.nodup_finRange _) _ _]
  simp [List.mem_finRange]

private theorem changes {p q : Nat} (i j : Fin p × Fin (q+1)) :
    ((List.finRange q).map (fun b => delta i.2 b.succ * rowChange b j)).sum =
      delta i.2 j.2 - delta (0 : Fin (q+1)) j.2 := by
  rcases i with ⟨a,b⟩
  refine Fin.cases ?_ (fun c => ?_) b
  · have zeroSum (l : List (Fin q)) : (l.map (fun _ => (0 : Int))).sum = 0 := by
      induction l with
      | nil => rfl
      | cons x l ih => simp [ih]
    simpa [delta, rowChange, fun x => Ne.symm (Fin.succ_ne_zero x)] using zeroSum (List.finRange q)
  · change ((List.finRange q).map (fun b => delta c.succ b.succ * rowChange b j)).sum = _
    have he : (fun b : Fin q => delta c.succ b.succ * rowChange b j) =
        (fun b : Fin q => delta c b * rowChange b j) := by
      funext b
      simp [delta, Fin.succ_inj]
    rw [he, fullSelect]
    rfl

theorem product_factorization {p q : Nat} (B : Fin p → Fin p → Int)
    (i j : Fin p × Fin (q+1)) :
    productMatrix B i j =
      ((List.finRange p).map (fun a => delta i.1 a * rowBase B a j)).sum +
      ((List.finRange q).map (fun b => delta i.2 b.succ * rowChange b j)).sum := by
  rw [fullSelect, changes]
  unfold productMatrix rowBase
  omega

-- The exact signed cyclic instance: q+1 = p+1, and N=p*(p+1).
def P (m : Nat) : Nat := 2*m+1
def N (m : Nat) : Nat := P m * (P m + 1)

def resP (m : Nat) (i : Fin (N m)) : Fin (P m) :=
  ⟨i.val % P m, Nat.mod_lt _ (by unfold P; omega)⟩
def resQ (m : Nat) (i : Fin (N m)) : Fin (P m+1) :=
  ⟨i.val % (P m+1), Nat.mod_lt _ (by omega)⟩
def coordinates (m : Nat) (i : Fin (N m)) : Fin (P m) × Fin (P m+1) :=
  (resP m i, resQ m i)

private theorem mod_dvd_diff (a b k : Nat) (hab : a ≤ b) (h : a % k = b % k) :
    k ∣ b-a := by
  apply Nat.dvd_of_mod_eq_zero
  have he : (b : Int) % (k : Int) = (a : Int) % (k : Int) := by
    rw [Int.ofNat_mod_ofNat, Int.ofNat_mod_ofNat, h]
  have hz := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he
  rw [← Int.ofNat_sub hab, Int.ofNat_mod_ofNat] at hz
  exact_mod_cast hz

private theorem coprime_consecutive (p : Nat) : p.Coprime (p+1) := by
  rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_self_add_right, Nat.gcd_one_right]

private theorem coordinate_ordered (m : Nat) (i j : Fin (N m))
    (hij : i.val ≤ j.val) (he : coordinates m i = coordinates m j) : i = j := by
  apply Fin.ext
  have hp : i.val % P m = j.val % P m :=
    congrArg (fun x : Fin (P m) × Fin (P m+1) => x.1.val) he
  have hq : i.val % (P m+1) = j.val % (P m+1) :=
    congrArg (fun x : Fin (P m) × Fin (P m+1) => x.2.val) he
  have hd : N m ∣ j.val - i.val :=
    (coprime_consecutive (P m)).mul_dvd_of_dvd_of_dvd
      (mod_dvd_diff _ _ _ hij hp) (mod_dvd_diff _ _ _ hij hq)
  by_cases h : i.val = j.val
  · exact h
  · have hdpos : 0 < j.val-i.val := by omega
    have hle := Nat.le_of_dvd hdpos hd
    have hj := j.isLt
    omega

theorem coordinates_injective (m : Nat) (i j : Fin (N m))
    (he : coordinates m i = coordinates m j) : i = j := by
  by_cases h : i.val ≤ j.val
  · exact coordinate_ordered m i j h he
  · exact (coordinate_ordered m j i (by omega) he.symm).symm

def H (m : Nat) (d : Int) : Int :=
  if 0 < d % (P m : Int) ∧ d % (P m : Int) ≤ (m : Int) then 1 else 0

def B (m : Nat) (a b : Fin (P m)) : Int := H m ((b.val : Int) - (a.val : Int))

theorem H_bit (m : Nat) (d : Int) : H m d = 0 ∨ H m d = 1 := by
  unfold H; split <;> simp

theorem B_diag (m : Nat) (a : Fin (P m)) : B m a a = 0 := by simp [B,H]

private theorem complement (m : Nat) (d : Int) (hn : d % (P m : Int) ≠ 0) :
    H m d + H m (-d) = 1 := by
  have hp : 0 < (P m : Int) := by unfold P; omega
  have hlo := Int.emod_nonneg d (by omega : (P m : Int) ≠ 0)
  have hhi := Int.emod_lt_of_pos d hp
  have hd : ¬ (P m : Int) ∣ d := fun h => hn (Int.emod_eq_zero_of_dvd h)
  have hneg : (-d) % (P m : Int) = (P m : Int) - d % (P m : Int) := by
    rw [Int.neg_emod, ite_eq_right hd, Int.natAbs_of_nonneg (by omega : 0 ≤ (P m : Int))]
  unfold H
  rw [hneg]
  unfold P at *
  split <;> split <;> omega

theorem B_opposite (m : Nat) (a b : Fin (P m)) (hne : a ≠ b) :
    B m a b + B m b a = 1 := by
  have hab : a.val ≠ b.val := fun e => hne (Fin.ext e)
  have ha : (a.val : Int) < (P m : Int) := by exact_mod_cast a.isLt
  have hb : (b.val : Int) < (P m : Int) := by exact_mod_cast b.isLt
  have hd : ((b.val : Int) - (a.val : Int)) % (P m : Int) ≠ 0 := by
    intro hz
    have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr hz
    rw [Int.emod_eq_of_lt (by omega) hb, Int.emod_eq_of_lt (by omega) ha] at he
    omega
  have hc := complement m ((b.val : Int) - (a.val : Int)) hd
  unfold B
  rw [show (a.val : Int) - (b.val : Int) = -((b.val : Int) - (a.val : Int)) by omega]
  exact hc

def M (m : Nat) (i j : Fin (N m)) : Int :=
  productMatrix (B m) (coordinates m i) (coordinates m j)

-- These are the literal conditions of the FHLT original question.
theorem M_diag (m : Nat) (i : Fin (N m)) : M m i i = 1 :=
  product_diagonal (B m) (B_diag m) (coordinates m i)

theorem M_offdiag (m : Nat) (i j : Fin (N m)) (hne : i ≠ j) : M m i j * M m j i = 0 :=
  product_offdiagonal (B m) (B_diag m) (fun _ _ => H_bit m _) (B_opposite m)
    (coordinates m i) (coordinates m j) (fun h => hne (coordinates_injective m i j h))

-- Equality with the candidate's actual cyclic difference function.
def F (m : Nat) (d : Int) : Int :=
  (if d % ((P m+1 : Nat) : Int) = 0 then 1 else 0) - H m d

theorem M_difference (m : Nat) (i j : Fin (N m)) :
    M m i j = F m ((j.val : Int) - (i.val : Int)) := by
  have hq : resQ m i = resQ m j ↔
      ((j.val : Int) - (i.val : Int)) % ((P m+1 : Nat) : Int) = 0 := by
    rw [← Int.emod_eq_emod_iff_emod_sub_eq_zero, Int.ofNat_mod_ofNat, Int.ofNat_mod_ofNat]
    constructor
    · intro h; have h' := congrArg Fin.val h; change i.val % (P m+1) = j.val % (P m+1) at h'; omega
    · intro h; apply Fin.ext; change i.val % (P m+1) = j.val % (P m+1); omega
  have hp : ((resP m j).val : Int) - ((resP m i).val : Int) =
      (j.val : Int) % (P m : Int) - (i.val : Int) % (P m : Int) := by
    simp only [resP, Int.ofNat_mod_ofNat]
  unfold M productMatrix coordinates delta F B
  change (if resQ m i = resQ m j then (1 : Int) else 0) -
    H m (((resP m j).val : Int) - ((resP m i).val : Int)) = _
  simp only [hq, hp]
  unfold H
  rw [← Int.sub_emod]

theorem F_periodic (m : Nat) (d : Int) : F m (d + (N m : Int)) = F m d := by
  have hp : (N m : Int) % (P m : Int) = 0 := by
    rw [Int.ofNat_mod_ofNat]; simp [N]
  have hq : (N m : Int) % ((P m+1 : Nat) : Int) = 0 := by
    rw [Int.ofNat_mod_ofNat]; simp [N]
  have ep : (d + (N m : Int)) % (P m : Int) = d % (P m : Int) := by
    rw [Int.add_emod, hp, Int.add_zero, Int.emod_emod]
  have eq : (d + (N m : Int)) % ((P m+1 : Nat) : Int) = d % ((P m+1 : Nat) : Int) := by
    rw [Int.add_emod, hq, Int.add_zero, Int.emod_emod]
  simp only [F, H, ep, eq]

-- Two finite sums through exactly 2P inner coordinates; unlike a mere
-- row-pattern count, this is a literal rank factorization over the integers.
theorem M_factorization (m : Nat) (i j : Fin (N m)) :
    M m i j =
      ((List.finRange (P m)).map (fun a =>
        delta (resP m i) a * rowBase (B m) a (coordinates m j))).sum +
      ((List.finRange (P m)).map (fun b =>
        delta (resQ m i) b.succ * rowChange b (coordinates m j))).sum :=
  product_factorization (B m) (coordinates m i) (coordinates m j)

theorem coordinate_count (m : Nat) :
    (List.finRange (P m)).length + (List.finRange (P m)).length = 2 * P m := by
  simp; omega

theorem quadratic_scale (m : Nat) : (2 * P m) * (2 * P m) ≤ 4 * N m := by
  unfold N
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_add]
  have he : 2 * P m * (2 * P m) = 4 * (P m * P m) := by
    rw [show 4 = 2 * 2 by decide]; ac_rfl
  omega

-- The rational-power form of the exponent question, without real analysis:
-- for every numerator a < 2b and constant C, the literal witness violates
-- C * (rank-upper-bound)^a >= matrix-order^b.  Here b>0 follows from a<2b.
-- Any hypothetical real exponent <2 is dominated by a rational one <2,
-- and a real prefactor can be enlarged to an integer after taking bth powers.
theorem no_rational_lower_exponent (a b C : Nat) (hab : a < 2*b) :
    ∃ m : Nat, 1 ≤ m ∧ C * (2 * P m)^a < (N m)^b := by
  let m := C * 4^b + 1
  refine ⟨m, by dsimp [m]; omega, ?_⟩
  let R := 2 * P m
  have hr : C * 4^b < R := by dsimp [R,P,m]; omega
  have hpos : 0 < R := by omega
  have hpow : 0 < R^a := Nat.pow_pos hpos
  have hs : R^2 ≤ 4 * N m := by
    change (2 * P m)^2 ≤ _
    rw [Nat.pow_succ, Nat.pow_one]
    exact quadratic_scale m
  have hscale : R^(2*b) ≤ 4^b * (N m)^b := by
    rw [Nat.pow_mul, ← Nat.mul_pow]
    exact Nat.pow_le_pow_left hs b
  have h : 4^b * (C * R^a) < 4^b * (N m)^b := by
    calc
      4^b * (C * R^a) = (C * 4^b) * R^a := by ac_rfl
      _ < R * R^a := Nat.mul_lt_mul_of_pos_right hr hpow
      _ = R^(a+1) := by rw [Nat.pow_succ, Nat.mul_comm]
      _ ≤ R^(2*b) := Nat.pow_le_pow_right hpos (by omega)
      _ ≤ 4^b * (N m)^b := hscale
  exact Nat.lt_of_mul_lt_mul_left h

#print axioms product_offdiagonal
#print axioms product_factorization
#print axioms coordinates_injective
#print axioms B_opposite
#print axioms M_diag
#print axioms M_offdiag
#print axioms M_difference
#print axioms F_periodic
#print axioms M_factorization
#print axioms coordinate_count
#print axioms quadratic_scale
#print axioms no_rational_lower_exponent

end CRTAgent80
