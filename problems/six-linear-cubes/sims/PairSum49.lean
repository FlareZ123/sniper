import Std
namespace PairSum49
set_option maxHeartbeats 0

def C1 (t : Int) : Int := 180 - 40*t
def C2 (t : Int) : Int := -340 - 100*t
def C3 (t : Int) : Int := 20 + 200*t
def N (t : Int) : Int := 17138940*t - 5712980
def Droot (t : Int) : Int := 13600*(2*t-9)*(5*t+17)*(10*t+1)
def q (t a b c : Int) : Int := C1 t*a*a + C2 t*b*b + C3 t*c*c

theorem square_discriminant (t : Int) :
  3*(Droot t)*(Droot t) = C1 t*C2 t*C3 t*(C1 t*C1 t*C1 t + C2 t*C2 t*C2 t + C3 t*C3 t*C3 t - 4*N t) := by
  unfold C1 C2 C3 N Droot
  grind

theorem witness_identity (x : Int) :
  (x+90)^3 + (-x+90)^3 + (3*x+34)^3 + (-3*x-374)^3 +
    (12*x+877)^3 + (-12*x-857)^3 = N 0 := by
  simp [N, Int.pow_succ]
  grind

theorem exceptional (k : Int) : N (3*k) % 9 = 4 := by
  unfold N
  omega

theorem bad_residues (k : Int) : C1 (252+363*k) % 121 = 22 ∧
  C2 (252+363*k) % 11 = 2 ∧ C3 (252+363*k) % 11 = 7 := by
  unfold C1 C2 C3
  omega

theorem finite11 : ∀ a b : Fin 11,
  (2*a.val*a.val+7*b.val*b.val)%11=0 → a.val=0 ∧ b.val=0 := by decide


theorem integral11 (b c : Int) (h : (2*(b%11)*(b%11)+7*(c%11)*(c%11))%11=0) :
  b%11=0 ∧ c%11=0 := by
  have hb : 0 ≤ b%11 := Int.emod_nonneg b (by decide)
  have hc : 0 ≤ c%11 := Int.emod_nonneg c (by decide)
  have hb' : b%11 < 11 := Int.emod_lt_of_pos b (by decide)
  have hc' : c%11 < 11 := Int.emod_lt_of_pos c (by decide)
  let B : Fin 11 := ⟨(b%11).toNat, by omega⟩
  let C : Fin 11 := ⟨(c%11).toNat, by omega⟩
  have eB : (B.val : Int) = b%11 := Int.toNat_of_nonneg hb
  have eC : (C.val : Int) = c%11 := Int.toNat_of_nonneg hc
  have h' : (2*B.val*B.val+7*C.val*C.val)%11=0 := by
    have H : ((2*B.val*B.val+7*C.val*C.val : Nat) : Int)%11=0 := by
      simp only [Int.natCast_add, Int.natCast_mul]
      rw [eB,eC]
      exact h
    omega
  obtain ⟨hB,hC⟩ := finite11 B C h'
  omega

theorem residue_primitive (k a b c : Int) (h : q (252+363*k) a b c = 0) :
    a%11=0 ∧ b%11=0 ∧ c%11=0 := by
  let t := 252+363*k
  obtain ⟨h1,h2,h3⟩ := bad_residues k
  change C1 t%121=22 at h1
  change C2 t%11=2 at h2
  change C3 t%11=7 at h3
  have h1' : C1 t%11=0 := by omega
  have hm := congrArg (fun z : Int => z%11) h
  change (C1 t*a*a + C2 t*b*b + C3 t*c*c)%11 = 0 at hm
  rw [Int.add_emod (C1 t*a*a + C2 t*b*b) (C3 t*c*c),
    Int.add_emod (C1 t*a*a) (C2 t*b*b),
    Int.mul_emod (C1 t*a) a, Int.mul_emod (C1 t) a,
    Int.mul_emod (C2 t*b) b, Int.mul_emod (C2 t) b,
    Int.mul_emod (C3 t*c) c, Int.mul_emod (C3 t) c,
    h1',h2,h3] at hm
  simp at hm
  have E1 : (2*(b%11))%11 = 2*(b%11) - 11*((2*(b%11))/11) := by omega
  have E2 : (7*(c%11))%11 = 7*(c%11) - 11*((7*(c%11))/11) := by omega
  have E : (2*(b%11))%11*(b%11) + (7*(c%11))%11*(c%11) =
      2*(b%11)*(b%11)+7*(c%11)*(c%11) -
      11*(((2*(b%11))/11)*(b%11)+((7*(c%11))/11)*(c%11)) := by grind
  rw [E] at hm
  have H : (2*(b%11)*(b%11)+7*(c%11)*(c%11))%11=0 := by omega
  obtain ⟨hb,hc⟩ := integral11 b c H
  have hbdiv : b = 11*(b/11) := by omega
  have hcdiv : c = 11*(c/11) := by omega
  have hq : C1 t*a*a = 121*(-C2 t*(b/11)*(b/11)-C3 t*(c/11)*(c/11)) := by
    change C1 t*a*a+C2 t*b*b+C3 t*c*c=0 at h
    grind
  have hqmod : (C1 t*a*a)%121=0 := by rw [hq]; omega
  rw [Int.mul_emod (C1 t*a) a,Int.mul_emod (C1 t) a,h1] at hqmod
  -- A simpler proof divides the equality C1*a^2 by 11 and then reduces mod 11.
  have hcoef : C1 t = 121*(C1 t/121)+22 := by omega
  have ha22 : (22*a*a)%121=0 := by
    have e : C1 t*a*a = 121*((C1 t/121)*a*a)+22*a*a := by grind
    have hm' := congrArg (fun z : Int => z%121) e
    have hzero : (C1 t*a*a)%121=0 := by rw [hq]; omega
    rw [hzero] at hm'
    omega
  have ha : a%11=0 := by
    have haDiv : 22*a*a=121*((22*a*a)/121) := by omega
    have H0 : 22*(a*a)=121*((22*a*a)/121) := by grind
    have h11 : (a*a)%11=0 := by omega
    rw [Int.mul_emod] at h11
    have H : (2*(a%11)*(a%11)+7*((0:Int)%11)*((0:Int)%11))%11=0 := by
      have E : 2*(a%11)*(a%11)=2*((a%11)*(a%11)) := by grind
      rw [E]
      omega
    exact (integral11 a 0 H).1
  exact ⟨ha,hb,hc⟩

theorem no_nonzero (k a b c : Int) (h : q (252+363*k) a b c = 0) :
  a=0 ∧ b=0 ∧ c=0 := by
  by_cases hz : a=0 ∧ b=0 ∧ c=0
  · exact hz
  obtain ⟨ha,hb,hc⟩ := residue_primitive k a b c h
  have ea : a=11*(a/11) := by omega
  have eb : b=11*(b/11) := by omega
  have ec : c=11*(c/11) := by omega
  have H : q (252+363*k) (a/11) (b/11) (c/11)=0 := by
    unfold q at h ⊢
    grind
  have eA : a.natAbs = 11*(a/11).natAbs := by
    have E := congrArg Int.natAbs ea
    simpa [Int.natAbs_mul] using E
  have eB : b.natAbs = 11*(b/11).natAbs := by
    have E := congrArg Int.natAbs eb
    simpa [Int.natAbs_mul] using E
  have eC : c.natAbs = 11*(c/11).natAbs := by
    have E := congrArg Int.natAbs ec
    simpa [Int.natAbs_mul] using E
  have pos : 0 < a.natAbs+b.natAbs+c.natAbs := by omega
  have small : (a/11).natAbs+(b/11).natAbs+(c/11).natAbs < a.natAbs+b.natAbs+c.natAbs := by omega
  obtain ⟨hA,hB,hC⟩ := no_nonzero k (a/11) (b/11) (c/11) H
  omega
termination_by a.natAbs+b.natAbs+c.natAbs

#print axioms square_discriminant
#print axioms witness_identity
#print axioms exceptional
#print axioms bad_residues
#print axioms finite11
#print axioms integral11
#print axioms residue_primitive
#print axioms no_nonzero
end PairSum49
