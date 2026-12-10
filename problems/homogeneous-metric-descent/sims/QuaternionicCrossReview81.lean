import Std

namespace QuaternionicCrossReview81

-- Pure real-linear block algebra, abstracted to the pointwise identities used.
-- V is later instantiated by a real quaternionic vector space. These hypotheses
-- do not assert geometry or the existence of an invariant metric.
def swap {V : Type} (x : Prod V V) : Prod V V := (x.2, x.1)
def cross {V : Type} [Neg V] (R : V -> V) (x : Prod V V) : Prod V V :=
  (R x.2, -(R x.1))

-- If F commutes with the symmetric swap and three signed cross operators,
-- it is a common diagonal map, commuting with all three quaternionic units.
theorem block_rigidity {V : Type} [Zero V] [Add V] [Neg V]
    (F : Prod V V -> Prod V V) (I J K : V -> V)
    (addZero : forall x : V, x + 0 = x)
    (zeroAdd : forall x : V, 0 + x = x)
    (negZero : -(0 : V) = 0)
    (negInvol : forall x : V, -(-x) = x)
    (negFixedZero : forall x : V, x = -x -> x = 0)
    (Fadd : forall x y : Prod V V,
      F (x.1 + y.1, x.2 + y.2) =
        ((F x).1 + (F y).1, (F x).2 + (F y).2))
    (Fneg : forall x : Prod V V, F (-x.1, -x.2) = (-(F x).1, -(F x).2))
    (swapComm : forall x, F (swap x) = swap (F x))
    (Iz : I 0 = 0) (Jz : J 0 = 0) (Kz : K 0 = 0)
    (Iodd : forall x, I (-x) = -(I x))
    (Ksurj : forall x, Exists (fun y => K y = x))
    (units : (forall x, I (J x) = K x) \/ (forall x, I (J x) = -(K x)))
    (Icomm : forall x, F (cross I x) = cross I (F x))
    (Jcomm : forall x, F (cross J x) = cross J (F x))
    (Kcomm : forall x, F (cross K x) = cross K (F x)) :
    Exists (fun P : V -> V =>
      (forall x y, F (x,y) = (P x,P y)) /\
      (forall x, P (I x) = I (P x)) /\
      (forall x, P (J x) = J (P x)) /\
      (forall x, P (K x) = K (P x))) := by
  let P : V -> V := fun x => (F (x,0)).1
  let Q : V -> V := fun x => (F (x,0)).2
  have Fst : forall x, F (x,0) = (P x,Q x) := by
    intro x
    exact (Prod.eta (F (x,0))).symm
  have Snd : forall y, F (0,y) = (Q y,P y) := by
    intro y
    have h := swapComm (y,0)
    simpa [swap, Fst] using h
  have block : forall x y, F (x,y) = (P x + Q y,Q x + P y) := by
    intro x y
    have h := Fadd (x,0) (0,y)
    simpa only [addZero, zeroAdd, Fst, Snd] using h
  have Podd : forall x, P (-x) = -(P x) := by
    intro x
    have h := Fneg (x,0)
    have hp := congrArg Prod.fst h
    simpa only [negZero, P] using hp
  have Qodd : forall x, Q (-x) = -(Q x) := by
    intro x
    have h := Fneg (x,0)
    have hq := congrArg Prod.snd h
    simpa only [negZero, Q] using hq
  have auxiliary (R : V -> V) (Rz : R 0 = 0)
      (hR : forall x, F (cross R x) = cross R (F x)) :
      (forall x, P (R x) = R (P x)) /\ (forall x, Q (R x) = -(R (Q x))) := by
    constructor
    . intro x
      have h := hR (x,0)
      have hs := congrArg Prod.snd h
      simp only [cross, Rz, Fst, Snd, Podd] at hs
      have hn := congrArg (fun z : V => -z) hs
      simpa only [negInvol] using hn
    . intro x
      have h := hR (x,0)
      have hf := congrArg Prod.fst h
      simp only [cross, Rz, Fst, Snd, Qodd] at hf
      have hn := congrArg (fun z : V => -z) hf
      simpa only [negInvol] using hn
  have hI := auxiliary I Iz Icomm
  have hJ := auxiliary J Jz Jcomm
  have hK := auxiliary K Kz Kcomm
  have hIJ : forall y, Q (I (J y)) = I (J (Q y)) := by
    intro y
    rw [hI.2 (J y), hJ.2 y, Iodd, negInvol]
  have commK : forall y, Q (K y) = K (Q y) := by
    intro y
    cases units with
    | inl mulIJ => simpa only [mulIJ] using hIJ y
    | inr mulIJ =>
      have h := hIJ y
      simp only [mulIJ, Qodd] at h
      have hn := congrArg (fun z : V => -z) h
      simpa only [negInvol] using hn
  have Qzero : forall x, Q x = 0 := by
    intro x
    obtain ⟨y,hy⟩ := Ksurj x
    rw [<-hy]
    apply negFixedZero
    calc
      Q (K y) = -(K (Q y)) := hK.2 y
      _ = -(Q (K y)) := by rw [commK]
  refine ⟨P, ?_, hI.1, hJ.1, hK.1⟩
  intro x y
  simp only [block, Qzero, addZero, zeroAdd]


-- n divides neither 2n-1 (n>=2) nor 4n-2 (n>=3), and cancellation
-- of the common factor 2 gives the actual deck-order obstruction.
theorem generic_no_deck (n : Nat) (hn : 2 <= n) :
    Not ((2*n) ∣ (2*(2*n-1))) := by
  intro h
  have hs : n ∣ (2*n-1) := Nat.dvd_of_mul_dvd_mul_left (by decide : 0 < 2) h
  have h2 : n ∣ 2*n := Nat.dvd_mul_left n 2
  have h1 : n ∣ (2*n-(2*n-1)) := Nat.dvd_sub h2 hs
  have eq1 : 2*n-(2*n-1)=1 := by omega
  rw [eq1] at h1
  exact (by omega : Not (n <= 1)) (Nat.le_of_dvd (by decide) h1)

theorem axial_no_deck (n : Nat) (hn : 3 <= n) :
    Not ((2*n) ∣ (4*(2*n-1))) := by
  intro h
  have eq : 4*(2*n-1) = 2*(2*(2*n-1)) := by omega
  rw [eq] at h
  have hs : n ∣ 2*(2*n-1) := Nat.dvd_of_mul_dvd_mul_left (by decide : 0 < 2) h
  have h4 : n ∣ 4*n := Nat.dvd_mul_left n 4
  have h2 : n ∣ (4*n-2*(2*n-1)) := Nat.dvd_sub h4 hs
  have eq2 : 4*n-2*(2*n-1)=2 := by omega
  rw [eq2] at h2
  exact (by omega : Not (n <= 2)) (Nat.le_of_dvd (by decide) h2)

-- Cleared numerator of the diagonal ambient Ricci eigenvalue on E_i.
-- x,y,z are the three E scales, u is the squared V_P scale.
def ricciNumerator (c d x y z u : Rat) : Rat :=
  2*c*u*(2*y*z-y*y-z*z+x*x) + d*x*y*z*x

theorem ricci_difference_cleared (c d x y z u : Rat) :
    ricciNumerator c d x y z u - ricciNumerator c d y x z u =
      (x-y)*(4*c*u*(x+y-z)+d*x*y*z) := by
  unfold ricciNumerator
  grind

-- At (1,2,4), u=2*d/c forces the first two ambient eigenvalues equal.
theorem forced_degeneracy_124 (c d u : Rat) (h : c*u = 2*d) :
    ricciNumerator c d 1 2 4 u = ricciNumerator c d 2 1 4 u := by
  unfold ricciNumerator
  grind

-- At the same relation the third ambient eigenvalue has a strict gap
-- above the first, for positive d. The common denominator is positive.
theorem third_gap_124 (c d u : Rat) (h : c*u = 2*d) :
    ricciNumerator c d 4 1 2 u - ricciNumerator c d 1 2 4 u = 96*d := by
  unfold ricciNumerator
  grind

-- The three intrinsic leaf differences, after a common positive
-- denominator and the positive structure constant are removed.
theorem leaf_differences_124 :
    ((1 : Int)-2)*(1+2-4) = 1 /\
    ((1 : Int)-4)*(1+4-2) = -9 /\
    ((2 : Int)-4)*(2+4-1) = -10 := by decide

#print axioms block_rigidity
#print axioms generic_no_deck
#print axioms axial_no_deck
#print axioms ricci_difference_cleared
#print axioms forced_degeneracy_124
#print axioms third_gap_124
#print axioms leaf_differences_124
end QuaternionicCrossReview81
