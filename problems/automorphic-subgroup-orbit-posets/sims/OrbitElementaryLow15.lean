import Std
import Std.Tactic

namespace OrbitElementaryLow15

-- Elementary low block, high exponent a. A mixed pair has high subgroup
-- length u in [2,a-1] and low order one, with no pure low generator.
def Mixed (a u : Nat) : Prop := 2≤u ∧ u<a

-- For an actual map between mixed pairs, alpha is the high block entry,
-- gamma is the low-to-high entry divided by p^(a-1), delta the low entry,
-- and q the target generator coefficient. The high-to-low term vanishes
-- since u<a. These are precisely the generator membership equations.
def PairCongruences (p a u U alpha gamma delta q : Nat) : Prop :=
    (p^(a-u)*alpha+p^(a-1)*gamma)%p^a=(p^(a-U)*q)%p^a ∧
    delta%p=q%p

-- Extract the coefficient at p^k modulo p from equality modulo p^n,
-- allowing tails with valuation at least k+1 on either side.
theorem leading {p n k A B L R : Nat} (hp : 0<p) (hk : k<n)
    (hl : p^(k+1)∣L) (hr : p^(k+1)∣R)
    (eq : (p^k*A+L)%p^n=(p^k*B+R)%p^n) : A%p=B%p := by
  have hdiv : p^(k+1)∣p^n := Nat.pow_dvd_pow p (by omega)
  have he := congrArg (fun z : Nat => z % p^(k+1)) eq
  simp only [Nat.mod_mod_of_dvd _ hdiv] at he
  have hL : L%p^(k+1)=0 := Nat.mod_eq_zero_of_dvd hl
  have hR : R%p^(k+1)=0 := Nat.mod_eq_zero_of_dvd hr
  have left : (p^k*A+L)%p^(k+1)=(p^k*A)%p^(k+1) := by
    rw [Nat.add_mod,hL]; simp
  have right : (p^k*B+R)%p^(k+1)=(p^k*B)%p^(k+1) := by
    rw [Nat.add_mod,hR]; simp
  rw [left,right] at he
  rw [Nat.pow_succ,Nat.mul_mod_mul_left,Nat.mul_mod_mul_left] at he
  exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) he

-- The exact residue support: if u<U only high may be nonzero; if u>U
-- only low may be nonzero; if u=U the residues are tied.
def Residues (u U A D : Nat) : Prop :=
    (u<U → D=0) ∧ (U<u → A=0) ∧ (u=U → A=D)

theorem mixed_necessity {p a u U alpha gamma delta q : Nat} (hp : 0<p)
    (hu : Mixed a u) (hU : Mixed a U)
    (h : PairCongruences p a u U alpha gamma delta q) :
    Residues u U (alpha%p) (delta%p) := by
  unfold Mixed at hu hU
  unfold PairCongruences at h
  unfold Residues
  refine ⟨?_,?_,?_⟩
  · intro lt
    have H : 0%p=q%p := by
      apply leading hp (n:=a) (k:=a-U) (L:=p^(a-u)*alpha+p^(a-1)*gamma) (R:=0)
      · omega
      · exact Nat.dvd_add (Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p (by omega)) alpha)
          (Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p (by omega)) gamma)
      · simp
      · simpa using h.1
    rw [h.2,←H]; simp
  · intro lt
    have H : alpha%p=0%p := by
      apply leading hp (n:=a) (k:=a-u) (L:=p^(a-1)*gamma) (R:=p^(a-U)*q)
      · omega
      · exact Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p (by omega)) gamma
      · exact Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p (by omega)) q
      · simpa using h.1
    simpa using H
  · intro eq
    subst U
    have H : alpha%p=q%p := by
      apply leading hp (n:=a) (k:=a-u) (L:=p^(a-1)*gamma) (R:=0)
      · omega
      · exact Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p (by omega)) gamma
      · simp
      · simpa using h.1
    exact H.trans h.2.symm

theorem positive_power_mod_zero {p n x : Nat} (hn : 0<n) : (p^n*x)%p=0 := by
  apply Nat.mod_eq_zero_of_dvd
  simpa using Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p hn) x

-- Every permissible residue pair is lifted to an actual congruence
-- solution, not just a leading-term approximation. Gamma can be zero.
theorem mixed_sufficiency {p a u U A D : Nat} (_hp : 0<p)
    (hu : Mixed a u) (hU : Mixed a U) (hA : A<p) (hD : D<p)
    (h : Residues u U A D) :
    ∃ alpha q, alpha%p=A ∧ PairCongruences p a u U alpha 0 D q := by
  unfold Mixed at hu hU
  unfold Residues at h
  rcases Nat.lt_trichotomy u U with lt|eq|gt
  · have z := h.1 lt
    subst D
    refine ⟨A,p^(U-u)*A,Nat.mod_eq_of_lt hA,?_⟩
    unfold PairCongruences
    constructor
    · simp only [Nat.mul_zero,Nat.add_zero,←Nat.mul_assoc,←Nat.pow_add]
      have e : a-U+(U-u)=a-u := by omega
      rw [e]
    · rw [positive_power_mod_zero (by omega : 0<U-u)]
      simp
  · subst U
    have e := h.2.2 rfl
    subst D
    exact ⟨A,A,Nat.mod_eq_of_lt hA,by simp [PairCongruences]⟩
  · have z := h.2.1 gt
    subst A
    refine ⟨p^(u-U)*D,D,positive_power_mod_zero (by omega),?_⟩
    unfold PairCongruences
    constructor
    · simp only [Nat.mul_zero,Nat.add_zero,←Nat.mul_assoc,←Nat.pow_add]
      have e : a-u+(u-U)=a-U := by omega
      rw [e]
    · rfl

theorem mixed_residue_iff {p a u U A D : Nat} (hp : 0<p)
    (hu : Mixed a u) (hU : Mixed a U) (hA : A<p) (hD : D<p) :
    (∃ alpha gamma q, alpha%p=A ∧ PairCongruences p a u U alpha gamma D q) ↔
    Residues u U A D := by
  constructor
  · rintro ⟨alpha,gamma,q,ha,h⟩
    have res := mixed_necessity hp hu hU h
    rw [ha,Nat.mod_eq_of_lt hD] at res
    exact res
  · intro h
    obtain ⟨alpha,q,ha,hh⟩ := mixed_sufficiency hp hu hU hA hD h
    exact ⟨alpha,0,q,ha,hh⟩

-- A mixed low entry exists only for high subgroup lengths strictly between
-- one and the full high exponent. The residual row/column ordering in the
-- elementary block is determined by ordinary high lengths.
theorem elementary_activity {a u : Nat} (h : 2≤a) :
    (1<u ∧ u-(a-1)<1 ∧ u≤a) ↔ Mixed a u := by
  unfold Mixed
  omega

#print axioms leading
#print axioms mixed_necessity
#print axioms mixed_sufficiency
#print axioms mixed_residue_iff
#print axioms elementary_activity
end OrbitElementaryLow15
