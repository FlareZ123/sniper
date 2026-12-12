import Std

namespace Frontier24

/-- One breadth-first pairing round. q=d-1; m is the number of discoveries,
    pF pairs two frontier stubs, pN pairs a frontier stub with a newly
    discovered vertex. F' is the next frontier. -/
theorem round_exact (q F m pF pN F' : Nat)
    (hF : F = m + 2*pF + pN) (hN : q*m = F' + pN) :
    F' + 2*q*pF + (q+1)*pN = q*F := by
  grind

theorem round_loss (q F m pF pN F' : Nat) (hq : 1 <= q)
    (hF : F = m + 2*pF + pN) (hN : q*m = F' + pN) :
    q*F <= F' + 2*q*(pF+pN) := by
  have he := round_exact q F m pF pN F' hF hN
  have hm := Nat.mul_le_mul_right pN (show q+1 <= 2*q by omega)
  grind

theorem round_pairs (F m pF pN : Nat) (hF : F = m+2*pF+pN) :
    F <= (m+pF+pN)+(pF+pN) := by omega

/-- The exponentially weighted accumulated loss from preceding rounds. -/
def defect (q : Nat) (p : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | i+1 => q*defect q p i+2*q*p i

/-- Uniform deterministic frontier lower bound, valid for every sequence
    of collision counts satisfying the local round loss. -/
theorem frontier_bound (d q : Nat) (F p : Nat -> Nat)
    (h0 : F 0 = d)
    (hstep : forall i, q*F i <= F (i+1)+2*q*p i) :
    forall i, d*q^i <= F i+defect q p i := by
  intro i
  induction i with
  | zero => simp [h0, defect]
  | succ i ih =>
    have hmul := Nat.mul_le_mul_left q ih
    have hs := hstep i
    rw [Nat.pow_succ, defect]
    grind

/-- An empty prefix has no loss, no matter how many subsequent collisions. -/
theorem defect_zero (q : Nat) (p : Nat -> Nat) (i : Nat)
    (hz : forall j, j<i -> p j=0) : defect q p i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    have h0 := hz i (by omega)
    have hpre := ih (fun j hj => hz j (by omega))
    simp [defect, h0, hpre]

/-- Sum of collisions, in ordinary prefix indexing. -/
def psum (p : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | i+1 => psum p i+p i

/-- Every collision after round g contributes at most 2*q^(i-g) to the
    final frontier loss at round i. The statement avoids truncated powers
    by starting a new index at g. -/
theorem tail_defect_bound (q : Nat) (p : Nat -> Nat) (g i : Nat)
    (hq : 1 <= q) (h0 : defect q p g=0) :
    defect q p (g+i) <= 2*q^i*psum (fun j => p (g+j)) i := by
  induction i with
  | zero => simp [h0, psum]
  | succ i ih =>
    have hmul := Nat.mul_le_mul_left q ih
    have hp : 1 <= q^i := Nat.one_le_pow i q hq
    have hqle : q <= q^(i+1) := by
      rw [Nat.pow_succ]
      simpa using Nat.mul_le_mul_right q hp
    have hp2 := Nat.mul_le_mul_right (2*p (g+i)) hqle
    rw [Nat.add_succ, defect, psum, Nat.pow_succ]
    grind

/-- Exact bookkeeping for a pairing round. A,B,C count pairs with two
    frontier endpoints, two outside endpoints, and one of each. -/
theorem pairing_conservation (F M S A B C S' T : Nat)
    (hF : F=2*A+C) (hM : M=2*B+C) (hS : S=F+M)
    (hS' : S'=2*B) (hT : T=A+C) :
    S = S'+2*T /\ M = S'+C /\ S' <= M := by omega

/-- Pairing as a fixed-point-free involution on a finite set of stubs. -/
def IsMatching {alpha : Type} (m : alpha -> alpha) : Prop :=
  (forall x, m (m x)=x) /\ (forall x, m x = x -> False)

def survives {alpha : Type} (outside : alpha -> Prop) (m : alpha -> alpha) (x : alpha) : Prop :=
  outside x /\ outside (m x)

/-- Relabeling by an outside-preserving bijection is a bijection on
    matchings and carries the survivor set to the relabeled survivor set.
    This is the deterministic symmetry behind conditional uniformity. -/
theorem relabel_matching {alpha : Type} (m f g : alpha -> alpha)
    (hm : IsMatching m) (hfg : forall x, f (g x)=x)
    (hgf : forall x, g (f x)=x) :
    IsMatching (fun x => f (m (g x))) := by
  constructor
  · intro x
    change f (m (g (f (m (g x))))) = x
    rw [hgf, hm.1, hfg]
  · intro x h
    have he := congrArg g h
    simp [hgf] at he
    exact hm.2 (g x) he

theorem relabel_survives {alpha : Type} (m f g : alpha -> alpha)
    (outside : alpha -> Prop)
    (hgf : forall x, g (f x)=x)
    (hf : forall x, outside (f x) <-> outside x) :
    forall x, survives outside (fun y => f (m (g y))) (f x) <-> survives outside m x := by
  intro x
  simp [survives, hgf, hf]

/-- Conjugation by the inverse relabeling recovers the original matching. -/
theorem relabel_inverse {alpha : Type} (m f g : alpha -> alpha)
    (_hfg : forall x, f (g x)=x) (hgf : forall x, g (f x)=x) :
    (fun x => g (f (m (g (f x))))) = m := by
  funext x
  simp [hgf]

/-- Exact algebraic identity bounding the difference between the expected
    number of outside-outside stubs M(M-1)/(S-1) and M^2/S, after clearing
    denominators. -/
theorem survivor_expectation_bias (S M : Int) :
    M*M*(S-1)-S*M*(M-1) = M*(S-M) := by grind

/-- The log-ratio recurrence. Here eS and eU are the signed logarithmic
    relative errors in the survivor count and the surviving vertex count. -/
theorem log_ratio_recurrence (d s u z eS eU s' u' z' : Rat)
    (hz : z=u-s) (hs : s'=s+2*z+eS)
    (hu : u'=u+d*z+d*eS+eU) (hz' : z'=u'-s') :
    z' = (d-1)*z+(d-1)*eS+eU := by grind

/-- Deterministic upper-envelope update. A single bound W on three
    normalized log variables propagates with a uniform additive error
    budget, after multiplying through by the positive denominators.
    q=d-1, and B' = q*B. -/
theorem log_envelope (q B W E s u z eS eU s' u' z' : Rat)
    (hq : 2 <= q) (_hB : 0 < B) (hE : 0 <= E)
    (hs : (q-1)*s <= 2*W*B)
    (hu : (q-1)*u <= (q+1)*W*B) (hz : z <= W*B)
    (heS : eS <= E) (heU : eU <= E)
    (hs' : s'=s+2*z+eS)
    (hu' : u'=u+(q+1)*z+(q+1)*eS+eU)
    (hz' : z'=q*z+q*eS+eU) :
    (q-1)*s' <= 2*(W*(q*B)+(q+2)*E) /\
    (q-1)*u' <= (q+1)*(W*(q*B)+(q+2)*E) /\
    z' <= W*(q*B)+(q+2)*E := by
  have qE := Rat.mul_nonneg (show 0 <= q by grind) hE
  have q2E := Rat.mul_nonneg (show 0 <= q by grind) qE
  constructor
  · have hm := Rat.mul_le_mul_of_nonneg_left heS (show 0 <= q-1 by grind)
    have hz2 := Rat.mul_le_mul_of_nonneg_left hz (show 0 <= 2*(q-1) by grind)
    rw [hs']
    grind
  · constructor
    · have hpos : 0 <= q-1 := by grind
      have hp : 0 <= (q-1)*(q+1) := Rat.mul_nonneg hpos (by grind)
      have hz2 := Rat.mul_le_mul_of_nonneg_left hz hp
      have hs2 := Rat.mul_le_mul_of_nonneg_left heS hp
      have hu2 := Rat.mul_le_mul_of_nonneg_left heU hpos
      rw [hu']
      grind
    · have hm := Rat.mul_le_mul_of_nonneg_left heS (show 0 <= q by grind)
      have hz2 := Rat.mul_le_mul_of_nonneg_left hz (show 0 <= q by grind)
      rw [hz']
      grind

#print axioms round_exact
#print axioms round_loss
#print axioms round_pairs
#print axioms frontier_bound
#print axioms defect_zero
#print axioms tail_defect_bound
#print axioms pairing_conservation
#print axioms relabel_matching
#print axioms relabel_survives
#print axioms relabel_inverse
#print axioms survivor_expectation_bias
#print axioms log_ratio_recurrence
#print axioms log_envelope

end Frontier24
