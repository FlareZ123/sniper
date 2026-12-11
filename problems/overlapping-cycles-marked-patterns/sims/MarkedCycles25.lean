import Std

namespace MarkedCycles25

def rising (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rising x n * (x + (n : Rat))

def falling (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => falling x n * (x - (n : Rat))

def op (m v : Rat) (Q : Rat → Rat) (a : Rat) : Rat :=
  (v+a)*Q (a+1) - (v-m+a)*Q a

theorem rising_shift (x : Rat) (i : Nat) :
    x * rising (x+1) i = (x+(i : Rat))*rising x i := by
  induction i with
  | zero => simp [rising]; grind
  | succ i ih =>
    simp only [rising]
    have hc : ((i+1 : Nat) : Rat) = (i : Rat)+1 := by grind
    rw [hc]
    calc
      x * (rising (x+1) i * (x+1+(i : Rat))) =
          (x * rising (x+1) i) * (x+1+(i : Rat)) := by grind
      _ = (x+(i : Rat))*rising x i*(x+1+(i : Rat)) := by rw [ih]
      _ = (x+((i : Rat)+1))*(rising x i*(x+(i : Rat))) := by grind

theorem rising_eigen (m v a : Rat) (i : Nat) :
    op m v (fun t => rising (v+t) i) a =
      (m+(i : Rat))*rising (v+a) i := by
  unfold op
  dsimp only
  have h := rising_shift (v+a) i
  have he : v+(a+1) = v+a+1 := by grind
  rw [he]
  grind

theorem rising_add (v : Rat) (p a : Nat) :
    rising v (p+a) = rising v p * rising (v+(p : Rat)) a := by
  induction a with
  | zero => simp [rising]
  | succ a ih =>
    have hc : ((p+a : Nat) : Rat) = (p : Rat)+(a : Rat) := by grind
    rw [Nat.add_succ, rising, ih, rising, hc]
    grind

theorem falling_add (v : Rat) (p a : Nat) :
    falling v (p+a) = falling v p * falling (v-(p : Rat)) a := by
  induction a with
  | zero => simp [falling]
  | succ a ih =>
    have hc : ((p+a : Nat) : Rat) = (p : Rat)+(a : Rat) := by grind
    rw [Nat.add_succ, falling, ih, falling, hc]
    grind

theorem falling_linear (x t : Rat) (d : Nat) :
    (x+t)*falling x d = falling x (d+1) + ((d : Rat)+t)*falling x d := by
  simp only [falling]
  grind

def basisPoly (v : Rat) : Nat → List Rat → Rat → Rat
  | _, [], _ => 0
  | i, c::cs, a => c*rising (v+a) i + basisPoly v (i+1) cs a

def inversePoly (m v : Rat) : Nat → List Rat → Rat → Rat
  | _, [], _ => 0
  | i, c::cs, a => (c/(m+(i : Rat)))*rising (v+a) i + inversePoly m v (i+1) cs a

theorem op_add (m v a : Rat) (Q S : Rat → Rat) :
    op m v (fun t => Q t + S t) a = op m v Q a + op m v S a := by
  unfold op
  grind

theorem op_scale (m v a c : Rat) (Q : Rat → Rat) :
    op m v (fun t => c*Q t) a = c*op m v Q a := by
  unfold op
  grind

theorem inverse_correct (m v a : Rat) (hm : 0 < m) (cs : List Rat) (i : Nat) :
    op m v (inversePoly m v i cs) a = basisPoly v i cs a := by
  induction cs generalizing i with
  | nil => simp [op,inversePoly,basisPoly]; grind
  | cons c cs ih =>
    change op m v (fun t => (c/(m+(i : Rat)))*rising (v+t) i + inversePoly m v (i+1) cs t) a = _
    rw [op_add, op_scale, rising_eigen, ih]
    simp only [basisPoly]
    have hi : 0 ≤ (i : Rat) := by grind
    have hz : m+(i : Rat) ≠ 0 := by grind
    have hdiv : c / (m+(i : Rat)) * (m+(i : Rat)) = c := by
      exact Rat.div_mul_cancel hz
    calc
      (c/(m+(i : Rat)))*((m+(i : Rat))*rising (v+a) i) + basisPoly v (i+1) cs a =
          (c/(m+(i : Rat))*(m+(i : Rat)))*rising (v+a) i + basisPoly v (i+1) cs a := by grind
      _ = _ := by rw [hdiv]

def prefixSum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => prefixSum f n + f n

def endpoint (v : Rat) (m : Nat) (Q : Rat → Rat) (a : Nat) : Rat :=
  Q (a : Rat) * rising v a * falling v (m+1-a)

def weighted (m : Nat) (v : Rat) (Q : Rat → Rat) (a : Nat) : Rat :=
  op (m : Rat) v Q (a : Rat) * rising v a * falling v (m-a)

theorem local_telescoping (m a : Nat) (v : Rat) (Q : Rat → Rat) (ha : a ≤ m) :
    weighted m v Q a = endpoint v m Q (a+1) - endpoint v m Q a := by
  unfold weighted endpoint op
  have hc : ((a+1 : Nat) : Rat) = (a : Rat)+1 := by grind
  have hsub : m+1-(a+1) = m-a := by omega
  have hsub2 : m+1-a = m-a+1 := by omega
  have hnat : m-a+a = m := Nat.sub_add_cancel ha
  have hs := congrArg (fun t : Nat => (t : Rat)) hnat
  rw [Rat.natCast_add] at hs
  have hcast : ((m-a : Nat) : Rat) = (m : Rat)-(a : Rat) := by grind
  rw [hc, hsub, hsub2, rising, falling, hcast]
  grind

theorem prefix_telescoping (m k : Nat) (v : Rat) (Q : Rat → Rat) (hk : k ≤ m+1) :
    prefixSum (weighted m v Q) k = endpoint v m Q k - endpoint v m Q 0 := by
  induction k with
  | zero => simp [prefixSum]; grind
  | succ k ih =>
    rw [prefixSum, ih (by omega), local_telescoping m k v Q (by omega)]
    grind

theorem boundary_telescoping (m : Nat) (v : Rat) (Q : Rat → Rat) :
    prefixSum (weighted m v Q) (m+1) =
      Q ((m+1 : Nat) : Rat)*rising v (m+1) - Q 0*falling v (m+1) := by
  rw [prefix_telescoping m (m+1) v Q (by omega)]
  simp [endpoint,rising,falling]

theorem sum_congr (f g : Nat → Rat) (n : Nat) (h : ∀ a : Nat, f a = g a) :
    prefixSum f n = prefixSum g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [prefixSum,ih,h]

theorem exact_polynomial_convolution (m : Nat) (hm : 0 < m) (v : Rat) (cs : List Rat) :
    prefixSum (fun a => basisPoly v 0 cs (a : Rat)*rising v a*falling v (m-a)) (m+1) =
      inversePoly (m : Rat) v 0 cs ((m+1 : Nat) : Rat)*rising v (m+1) -
      inversePoly (m : Rat) v 0 cs 0*falling v (m+1) := by
  have hm' : 0 < (m : Rat) := Rat.natCast_pos.mpr hm
  rw [← boundary_telescoping m v (inversePoly (m : Rat) v 0 cs)]
  apply sum_congr
  intro a
  unfold weighted
  rw [inverse_correct (m : Rat) v (a : Rat) hm' cs 0]

/-! Shifted parameters remove all apparent singularities of the joint kernel. -/

def shiftedWeighted (m M : Nat) (alpha beta : Rat) (Q : Rat → Rat) (j : Nat) : Rat :=
  op (m : Rat) alpha Q (j : Rat) * rising alpha j * falling beta (M-j)

def shiftedEndpoint (M : Nat) (alpha beta : Rat) (Q : Rat → Rat) (j : Nat) : Rat :=
  Q (j : Rat)*rising alpha j*falling beta (M+1-j)

theorem shifted_local (m M j : Nat) (alpha beta : Rat) (Q : Rat → Rat)
    (hparam : alpha-beta+(M : Rat)=(m : Rat)) (hj : j ≤ M) :
    shiftedWeighted m M alpha beta Q j =
      shiftedEndpoint M alpha beta Q (j+1)-shiftedEndpoint M alpha beta Q j := by
  unfold shiftedWeighted shiftedEndpoint op
  have hc : ((j+1 : Nat) : Rat) = (j : Rat)+1 := by grind
  have hs : M+1-(j+1)=M-j := by omega
  have hs2 : M+1-j=M-j+1 := by omega
  have hnat : M-j+j=M := Nat.sub_add_cancel hj
  have hcast := congrArg (fun t : Nat => (t : Rat)) hnat
  rw [Rat.natCast_add] at hcast
  have hd : ((M-j : Nat) : Rat) = (M : Rat)-(j : Rat) := by grind
  rw [hc,hs,hs2,rising,falling,hd]
  grind

theorem shifted_prefix (m M k : Nat) (alpha beta : Rat) (Q : Rat → Rat)
    (hparam : alpha-beta+(M : Rat)=(m : Rat)) (hk : k≤M+1) :
    prefixSum (shiftedWeighted m M alpha beta Q) k =
      shiftedEndpoint M alpha beta Q k-shiftedEndpoint M alpha beta Q 0 := by
  induction k with
  | zero => simp [prefixSum]; grind
  | succ k ih =>
    rw [prefixSum, ih (by omega), shifted_local m M k alpha beta Q hparam (by omega)]
    grind

theorem shifted_convolution (m M : Nat) (hm : 0 < m) (alpha beta : Rat)
    (hparam : alpha-beta+(M : Rat)=(m : Rat)) (cs : List Rat) :
    prefixSum (fun j => basisPoly alpha 0 cs (j : Rat)*rising alpha j*falling beta (M-j)) (M+1) =
      inversePoly (m : Rat) alpha 0 cs ((M+1 : Nat) : Rat)*rising alpha (M+1) -
      inversePoly (m : Rat) alpha 0 cs 0*falling beta (M+1) := by
  let Q := inversePoly (m : Rat) alpha 0 cs
  have h := shifted_prefix m M (M+1) alpha beta Q hparam (by omega)
  have he : shiftedEndpoint M alpha beta Q (M+1)-shiftedEndpoint M alpha beta Q 0 =
       Q ((M+1 : Nat) : Rat)*rising alpha (M+1)-Q 0*falling beta (M+1) := by
    simp [shiftedEndpoint,rising,falling]
  rw [← he, ← h]
  apply sum_congr
  intro j
  unfold shiftedWeighted Q
  rw [inverse_correct (m : Rat) alpha (j : Rat) (Rat.natCast_pos.mpr hm) cs 0]

/-! Exact rising-basis coefficient construction for an arbitrary product of affine factors. -/

def addHead (y : Rat) : List Rat → List Rat
  | [] => [y]
  | z::zs => (y+z)::zs

theorem addHead_correct (alpha a y : Rat) (i : Nat) (cs : List Rat) :
    basisPoly alpha i (addHead y cs) a =
      y*rising (alpha+a) i + basisPoly alpha i cs a := by
  cases cs <;> simp only [addHead,basisPoly] <;> grind

def mulLinear (alpha u c : Rat) : Nat → List Rat → List Rat
  | _, [] => []
  | i, x::xs => (x*(c-u*(alpha+(i : Rat))))::addHead (u*x) (mulLinear alpha u c (i+1) xs)

theorem rising_affine (alpha a u c : Rat) (i : Nat) :
    (u*a+c)*rising (alpha+a) i =
      u*rising (alpha+a) (i+1)+(c-u*(alpha+(i : Rat)))*rising (alpha+a) i := by
  simp only [rising]
  grind

theorem mulLinear_correct (alpha a u c : Rat) (i : Nat) (cs : List Rat) :
    basisPoly alpha i (mulLinear alpha u c i cs) a =
      (u*a+c)*basisPoly alpha i cs a := by
  induction cs generalizing i with
  | nil => simp [mulLinear,basisPoly]
  | cons x xs ih =>
    simp only [mulLinear,basisPoly]
    rw [addHead_correct,ih]
    have h := rising_affine alpha a u c i
    grind

def productCoeffs (alpha : Rat) : List (Rat × Rat) → List Rat
  | [] => [1]
  | (u,c)::fs => mulLinear alpha u c 0 (productCoeffs alpha fs)

def affineProduct (a : Rat) : List (Rat × Rat) → Rat
  | [] => 1
  | (u,c)::fs => (u*a+c)*affineProduct a fs

theorem productCoeffs_correct (alpha a : Rat) (fs : List (Rat × Rat)) :
    basisPoly alpha 0 (productCoeffs alpha fs) a = affineProduct a fs := by
  induction fs with
  | nil => simp [basisPoly,productCoeffs,affineProduct,rising]; grind
  | cons f fs ih =>
    rcases f with ⟨u,c⟩
    simp only [productCoeffs,affineProduct]
    rw [mulLinear_correct,ih]

theorem affine_append (a : Rat) (fs gs : List (Rat × Rat)) :
    affineProduct a (fs++gs) = affineProduct a fs * affineProduct a gs := by
  induction fs with
  | nil => simp [affineProduct]
  | cons f fs ih =>
    rcases f with ⟨u,c⟩
    simp only [List.cons_append,affineProduct,ih]
    grind

def fallingFactors (u c : Rat) : Nat → List (Rat × Rat)
  | 0 => []
  | n+1 => (u,c-(n : Rat))::fallingFactors u c n

theorem fallingFactors_correct (u c a : Rat) (n : Nat) :
    affineProduct a (fallingFactors u c n) = falling (u*a+c) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [fallingFactors,affineProduct,falling,ih]
    grind

def kernelCoeffs (v : Rat) (M p q : Nat) : List Rat :=
  productCoeffs (v+(p : Rat)) (fallingFactors 1 (p : Rat) p ++
    fallingFactors (-1) ((q : Rat)+(M : Rat)) q)

theorem kernelCoeffs_correct (v a : Rat) (M p q : Nat) :
    basisPoly (v+(p : Rat)) 0 (kernelCoeffs v M p q) a =
      falling ((p : Rat)+a) p * falling ((q : Rat)+(M : Rat)-a) q := by
  unfold kernelCoeffs
  rw [productCoeffs_correct, affine_append, fallingFactors_correct, fallingFactors_correct]
  have h1 : (1 : Rat)*a+(p : Rat)=(p : Rat)+a := by grind
  have h2 : (-1 : Rat)*a+((q : Rat)+(M : Rat))=(q : Rat)+(M : Rat)-a := by grind
  rw [h1,h2]

theorem joint_kernel_exact (v : Rat) (M p q : Nat) (hm : 0 < M+p+q) :
    let alpha := v+(p : Rat)
    let beta := v-(q : Rat)
    let m := M+p+q
    let Q := inversePoly (m : Rat) alpha 0 (kernelCoeffs v M p q)
    prefixSum (fun j => falling ((p : Rat)+(j : Rat)) p *
        falling ((q : Rat)+(M : Rat)-(j : Rat)) q *
        rising alpha j * falling beta (M-j)) (M+1) =
      Q ((M+1 : Nat) : Rat)*rising alpha (M+1)-Q 0*falling beta (M+1) := by
  dsimp only
  have hp : v+(p : Rat)-(v-(q : Rat))+(M : Rat) = ((M+p+q : Nat) : Rat) := by
    rw [Rat.natCast_add, Rat.natCast_add]
    grind
  rw [← shifted_convolution (M+p+q) M hm (v+(p : Rat)) (v-(q : Rat)) hp (kernelCoeffs v M p q)]
  apply sum_congr
  intro j
  rw [kernelCoeffs_correct]

#print axioms shifted_local
#print axioms shifted_prefix
#print axioms shifted_convolution
#print axioms rising_affine
#print axioms mulLinear_correct
#print axioms productCoeffs_correct
#print axioms fallingFactors_correct
#print axioms kernelCoeffs_correct
#print axioms joint_kernel_exact

#print axioms rising_shift
#print axioms rising_eigen
#print axioms rising_add
#print axioms falling_add
#print axioms falling_linear
#print axioms inverse_correct
#print axioms local_telescoping
#print axioms prefix_telescoping
#print axioms boundary_telescoping
#print axioms exact_polynomial_convolution
end MarkedCycles25
