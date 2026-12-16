import Std
namespace OdakeSharp112

-- All scalar lemmas use exact rational arithmetic; the manuscript gives
-- the corresponding ordered-real proofs, including square roots.
def quadB (s : Rat) (k : Nat) : Rat := (k : Rat)^2-(k : Rat)*s
def quadA (s : Rat) (k : Nat) : Rat := (k : Rat)^2+(k : Rat)*s

def quadNegOrdered (m : Nat) (s : Rat) : Prop :=
  quadB s 1 < 0 ∧ ∀ k : Nat, 1 ≤ k → k ≤ m → quadB s (k+1) < quadB s k

theorem quadStep (s : Rat) (k : Nat) :
  quadB s (k+1) < quadB s k ↔ 2*(k : Rat)+1 < s := by
  simp [quadB, Rat.natCast_add]
  grind

theorem quadNegOrdered_iff (m : Nat) (s : Rat) :
    quadNegOrdered m s ↔ 2*(m : Rat)+1 < s := by
  constructor
  · intro h
    by_cases hm : m=0
    · subst m
      have hh := h.1
      simp [quadB] at hh ⊢
      grind
    · exact (quadStep s m).mp (h.2 m (by omega) (by omega))
  · intro h
    constructor
    · have h0 := Rat.natCast_nonneg (a:=m)
      simp [quadB]
      grind
    · intro k hk hkm
      have hkm' := Rat.natCast_le_natCast.mpr hkm
      exact (quadStep s k).mpr (by grind)

theorem quadPositive (s : Rat) (hs : 0 ≤ s) (k : Nat) (hk : 0 < k) :
    0 < quadA s k ∧ quadA s k < quadA s (k+1) := by
  have h0 := Rat.natCast_pos.mpr hk
  have hsq := Rat.pow_pos (n:=2) h0
  have hprod := Rat.mul_nonneg (Rat.le_of_lt h0) hs
  simp [quadA, Rat.natCast_add]
  grind

def a (q qi u v : Rat) (k : Nat) : Rat := (qi^k-1)*u+(q^k-1)*v
def b (q qi u v : Rat) (k : Nat) : Rat := (q^k-1)*u+(qi^k-1)*v

theorem powerInverse (q qi : Rat) (h : q*qi=1) (k : Nat) : q^k*qi^k=1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    grind

theorem powerLe (q : Rat) (hq : 0 < q) (hq1 : q ≤ 1) {i j : Nat} (h : i ≤ j) : q^j ≤ q^i := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i
    exact Rat.le_refl
  | succ j ih =>
    by_cases hi : i=j+1
    · subst i; exact Rat.le_refl
    · have hj : i≤j := by omega
      have hp := Rat.pow_pos (n:=j) hq
      have hstep := Rat.mul_le_mul_of_nonneg_left hq1 (Rat.le_of_lt hp)
      have he : q^j*q≤q^j := by simpa using hstep
      rw [Rat.pow_succ]
      exact Rat.le_trans he (ih hj)

theorem awFirst (q qi u v : Rat) (_hq : 0 < q) (hq1 : q < 1) (hqi : 0 < qi) (hinv : q*qi=1) :
    b q qi u v 1 < 0 ↔ v < q*u := by
  have hf : 0 < (1-q)*qi := Rat.mul_pos (by grind) hqi
  have he : b q qi u v 1 = ((1-q)*qi)*(v-q*u) := by
    simp [b]; grind
  rw [he]
  have hh := @Rat.mul_lt_mul_left (v-q*u) 0 ((1-q)*qi) hf
  -- multiplication by a positive factor is order reflecting
  have hc : ((1-q)*qi)*(0:Rat)=0 := by simp
  grind

theorem awStep (q qi u v : Rat) (_hq : 0 < q) (hq1 : q < 1) (hqi : 0 < qi) (hinv : q*qi=1) (k : Nat) :
    b q qi u v (k+1) < b q qi u v k ↔ v < q*q^k*q^k*u := by
  have hp := Rat.pow_pos (n:=k) hqi
  have hf : 0 < (1-q)*qi*qi^k := Rat.mul_pos (Rat.mul_pos (by grind) hqi) hp
  have hI := powerInverse q qi hinv k
  have he : b q qi u v (k+1) - b q qi u v k = ((1-q)*qi*qi^k)*(v-q*q^k*q^k*u) := by
    simp [b, Rat.pow_succ]; grind
  have hh := @Rat.mul_lt_mul_left (v-q*q^k*q^k*u) 0 ((1-q)*qi*qi^k) hf
  have hc : ((1-q)*qi*qi^k)*(0:Rat)=0 := by simp
  grind

def awNegOrdered (m : Nat) (q qi u v : Rat) : Prop :=
  b q qi u v 1 < 0 ∧ ∀ k : Nat, 1 ≤ k → k ≤ m → b q qi u v (k+1) < b q qi u v k

theorem boundMono (q u : Rat) (hq : 0 < q) (hq1 : q < 1) (hu : 0 < u) {i j : Nat} (h : i≤j) :
    q*q^j*q^j*u ≤ q*q^i*q^i*u := by
  have hi := Rat.pow_pos (n:=i) hq
  have hj := Rat.pow_pos (n:=j) hq
  have hm := powerLe q hq (Rat.le_of_lt hq1) h
  have h1 := Rat.mul_le_mul_of_nonneg_left hm (Rat.le_of_lt hj)
  have h2 := Rat.mul_le_mul_of_nonneg_left hm (Rat.le_of_lt hi)
  have hh : q^j*q^j ≤ q^i*q^i := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left hh (Rat.le_of_lt hq)
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (Rat.le_of_lt hu)
  grind

theorem awNegOrdered_iff (m : Nat) (q qi u v : Rat) (hq : 0 < q) (hq1 : q < 1)
    (hqi : 0 < qi) (hinv : q*qi=1) (hu : 0 < u) :
    awNegOrdered m q qi u v ↔ v < q*q^m*q^m*u := by
  constructor
  · intro h
    by_cases hm : m=0
    · subst m
      have hh := (awFirst q qi u v hq hq1 hqi hinv).mp h.1
      simpa using hh
    · exact (awStep q qi u v hq hq1 hqi hinv m).mp (h.2 m (by omega) (by omega))
  · intro h
    constructor
    · have hh := boundMono q u hq hq1 hu (i:=0) (j:=m) (by omega)
      simp at hh
      exact (awFirst q qi u v hq hq1 hqi hinv).mpr (by grind)
    · intro k hk hkm
      have hh := boundMono q u hq hq1 hu hkm
      exact (awStep q qi u v hq hq1 hqi hinv k).mpr (by grind)

theorem awCollision (q qi u : Rat) (hinv : q*qi=1) (k : Nat) :
    b q qi u (q*q^k*q^k*u) (k+1) = b q qi u (q*q^k*q^k*u) k := by
  have hI := powerInverse q qi hinv k
  simp [b, Rat.pow_succ]
  grind

theorem awZero (q qi u : Rat) (hinv : q*qi=1) : b q qi u (q*u) 1=0 := by
  simp [b]; grind

-- Positive branch is strictly increasing whenever u is the larger root.
theorem awPositiveStep (q qi u v : Rat) (hq : 0 < q) (hq1 : q < 1)
    (hqi : 0 < qi) (hinv : q*qi=1) (hu : 0 < u) (hv : v≤u) (k : Nat) :
    a q qi u v k < a q qi u v (k+1) := by
  have hp := Rat.pow_pos (n:=k) hqi
  have hf : 0 < (1-q)*qi*qi^k := Rat.mul_pos (Rat.mul_pos (by grind) hqi) hp
  have hI := powerInverse q qi hinv k
  have he : a q qi u v (k+1) - a q qi u v k = ((1-q)*qi*qi^k)*(u-q*q^k*q^k*v) := by
    simp [a, Rat.pow_succ]; grind
  have hc : 0 < q*q^k*q^k := Rat.mul_pos (Rat.mul_pos hq (Rat.pow_pos hq)) (Rat.pow_pos hq)
  have hbound := boundMono q 1 hq hq1 (by decide) (i:=0) (j:=k) (by omega)
  simp at hbound
  have hc1 : q*q^k*q^k<1 := by grind
  have hcv := Rat.mul_le_mul_of_nonneg_left hv (Rat.le_of_lt hc)
  have hcu := Rat.mul_lt_mul_of_pos_right hc1 hu
  have hgap : 0 < u-q*q^k*q^k*v := by grind
  have hpos := Rat.mul_pos hf hgap
  grind

theorem awPositive (q qi u v : Rat) (hq : 0 < q) (hq1 : q < 1)
    (hqi : 0 < qi) (hinv : q*qi=1) (hu : 0 < u) (hv : v≤u) (k : Nat) (hk : 0<k) :
    0 < a q qi u v k := by
  induction k with
  | zero => omega
  | succ k ih =>
    have hstep := awPositiveStep q qi u v hq hq1 hqi hinv hu hv k
    by_cases hz : k=0
    · subst k
      have hzero : a q qi u v 0=0 := by simp [a]; grind
      grind
    · have hprev := ih (by omega)
      grind

-- Exact cutoff polynomial; this avoids taking rational square roots.
theorem awCutoff (c u v : Rat) (hc : 0<c) (hc1 : c<1) (hu : 0<u) (hv : v≤u) :
    v<c*u ↔ (1+c)^2*(u*v)<c*(u+v)^2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hv (Rat.le_of_lt hc)
  have h2 := Rat.mul_lt_mul_of_pos_right hc1 hu
  have hf : 0 < u-c*v := by grind
  have he : c*(u+v)^2-(1+c)^2*(u*v) = (u-c*v)*(c*u-v) := by grind
  have hh := @Rat.mul_lt_mul_left 0 (c*u-v) (u-c*v) hf
  have hz : (u-c*v)*0=0 := by simp
  grind

-- At z=0, s=1+B and the condition is B<c whenever c*B<1.
theorem awGlobalCutoff (c B : Rat) (hcB : c*B<1) :
    B<c ↔ (1+c)^2*B<c*(1+B)^2 := by
  have hf : 0 < 1-c*B := by grind
  have he : c*(1+B)^2-(1+c)^2*B = (1-c*B)*(c-B) := by grind
  have hh := @Rat.mul_lt_mul_left 0 (c-B) (1-c*B) hf
  have hz : (1-c*B)*0=0 := by simp
  grind

theorem quadCollision (k : Nat) : quadB (2*(k : Rat)+1) (k+1) = quadB (2*(k : Rat)+1) k := by
  simp [quadB, Rat.natCast_add]; grind

theorem quadZero : quadB 1 1=0 := by simp [quadB]; grind

#print axioms quadStep
#print axioms quadNegOrdered_iff
#print axioms quadPositive
#print axioms powerInverse
#print axioms powerLe
#print axioms awFirst
#print axioms awStep
#print axioms boundMono
#print axioms awNegOrdered_iff
#print axioms awCollision
#print axioms awZero
#print axioms awPositiveStep
#print axioms awPositive
#print axioms awCutoff
#print axioms awGlobalCutoff
#print axioms quadCollision
#print axioms quadZero
end OdakeSharp112
