import UniversalSubdivision41

namespace UniversalSubdivisionStrict41
open UniversalSubdivision41

-- The denominator of the minimum-degree-three repair bound p*(1-(1-p)^3).
def D : Nat := 244140625
def M : Nat := 97533294

def strictOrdinary (t : Table) (k : Nat) : Bool :=
  states.all fun x => states.all fun y =>
    let e := mass t (fun w => endpoints w k x y)
    (15625*e == D*probNum x*probNum y) &&
    (!x || 125*mass t (fun w => endpoints w k x y && b w 1) == 79*e) &&
    (!y || 125*mass t (fun w => endpoints w k x y && b w k) == 79*e)

def strictLoop (t : Table) (k : Nat) : Bool :=
  (t.all fun r => b r.1 0 == b r.1 (k+1)) &&
  (125*mass t (fun w => b w 0) == 79*D) &&
  (125^2 * mass t (fun w => b w 0 && !b w 1 && !b w k) <=
    46^2 * mass t (fun w => b w 0))

def strictInterface (t : Table) : Bool :=
  (mass t (fun w => !b w 1 && !b w 2) == 0) &&
  (states.all fun x => states.all fun y =>
    mass t (fun w => (b w 1 == x) && (b w 2 == y)) <= M)

def strictTable (t : Table) (k : Nat) (loop pumpable : Bool) : Bool :=
  (mass t (fun _ => true) == D) &&
  t.all (fun r => r.2 > 0 && r.1 < 2^(k+2) && interiorOK r.1 k) &&
  (List.range k).all (fun j => mass t (fun w => b w (j+1)) >= D-M) &&
  (List.range (k+1)).all (fun j => mass t (fun w => b w j && b w (j+1)) <= M) &&
  (if loop then strictLoop t k else strictOrdinary t k) &&
  (!pumpable || strictInterface t)

def s2 : Table := [(6,33062500),(8,20895500),(12,13188287),(14,22697463),(1,20895500),(3,19856544),(7,16029206),(13,35885750),(11,35885750),(15,25744125)]
def s3 : Table := [(12,28178537),(6,4866294),(14,17669),(16,12573507),(22,8321993),(30,35885750),(13,20895500),(7,35885750),(25,35885750),(19,35885750),(27,13188287),(31,12555838)]
def s4 : Table := [(6,33062500),(44,20895500),(54,20488993),(62,15396757),(13,7689544),(29,13205956),(27,35885750),(45,35885750),(59,33044831),(55,28585044)]
def s5 : Table := [(54,33062500),(76,4883963),(70,16011537),(102,17669),(110,597111),(126,35270970),(13,7707213),(29,13188287),(3,19856544),(51,16011537),(59,17669),(109,35885750),(91,35885750),(123,13170618),(103,12573507)]
def s6 : Table := [(108,632449),(118,9526845),(110,22903206),(188,14375470),(198,35885750),(182,6520030),(61,20895500),(123,13188287),(7,12573507),(55,7283037),(111,2840919),(237,22697463),(221,13188287),(243,25744125),(155,35885750)]
def sl2 : Table := [(6,89843750),(13,56763581),(11,97533294)]
def sl3 : Table := [(12,40769713),(6,28178537),(14,20895500),(17,20895500),(29,35868081),(27,61665213),(23,35868081)]
def sl4 : Table := [(24,614780),(28,40154933),(6,40769713),(30,8304324),(49,47844477),(45,8919104),(51,614780),(59,48459257),(39,7689544),(55,614780),(47,40154933)]
def sl6 : Table := [(108,28178537),(54,614780),(118,48459257),(110,12591176),(237,8304324),(157,8304324),(221,27563757),(189,12591176),(195,12591176),(219,49074037),(183,35868081)]
def sl7 : Table := [(236,40154933),(220,614780),(54,40769713),(246,8304324),(365,8919104),(413,47844477),(307,7074764),(435,1229560),(283,614780),(475,48459257),(359,40154933)]

theorem strict_ordinary_2 : strictTable s2 2 false false = true := by decide
theorem strict_ordinary_3 : strictTable s3 3 false false = true := by decide
theorem strict_ordinary_4 : strictTable s4 4 false true = true := by decide
theorem strict_ordinary_5 : strictTable s5 5 false true = true := by decide
theorem strict_ordinary_6 : strictTable s6 6 false true = true := by decide
theorem strict_loop_2 : strictTable sl2 2 true true = true := by decide
theorem strict_loop_3 : strictTable sl3 3 true false = true := by decide
theorem strict_loop_4 : strictTable sl4 4 true false = true := by decide
theorem strict_loop_6 : strictTable sl6 6 true true = true := by decide
theorem strict_loop_7 : strictTable sl7 7 true true = true := by decide

theorem strict_insertion_arithmetic (p01 p10 p11 : Nat)
    (sum : p01+p10+p11=D)
    (a : p01<=M) (b : p10<=M) (c : p11<=M) :
    D-M <= p10+p11 ∧ D-M <= p01+p11 ∧ D-M <= p01+p10 := by
  omega

-- Singleton rule conditional on both highs selected is c=33/79.
theorem strict_singletons :
    46^2+2*79*46+79*33+79*46=15625 ∧
    79^2=79*33+79*46 ∧
    2*79*46+79*33=79*125 ∧
    79*46+79*33=79^2 ∧
    (D-M)*125<=79*D ∧
    79^2*D<=M*125^2 ∧
    2*33<=79 ∧ 79<=3*33 ∧
    13*125<=46^2 := by decide

theorem sharp_constants :
    D=125^4 ∧ D-M=79*(125^3-46^3) ∧
    5*M<2*D ∧ 8*M>=3*D := by decide

-- Compare the isolate-repair failure ratio at arbitrary high degree with
-- its degree-three value, without any floating-point division.
theorem strict_failure_power (k : Nat) (hk : 3<=k) :
    46^k * 125^3 <= 46^3 * 125^k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
  clear hk
  induction j with
  | zero => decide
  | succ j ih =>
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ]
    calc
      (46^(3+j)*46)*125^3 = (46^(3+j)*125^3)*46 := by ac_rfl
      _ <= (46^3*125^(3+j))*46 := Nat.mul_le_mul_right _ ih
      _ <= (46^3*125^(3+j))*125 := Nat.mul_le_mul_left _ (by decide)
      _ = 46^3*(125^(3+j)*125) := by rw [Nat.mul_assoc]

theorem strict_repair_marginal (k : Nat) (hk : 3<=k) :
    125^3*79*(125^k-46^k) >= (D-M)*125^k := by
  have h := strict_failure_power k hk
  have hpow : 46^k<=125^k := Nat.pow_le_pow_left (by decide) _
  unfold D M
  rw [Nat.mul_sub]
  omega

-- For all cycles other than C5, S(C_n)=C_(2n) admits density <=3/8.
theorem other_cycle_bound (n : Nat) (hn : 3<=n) (hne : n≠5) :
    4*((2*n+2)/3)<=3*n := by
  by_cases h : 8<=n
  · omega
  · have hs : n=3 ∨ n=4 ∨ n=6 ∨ n=7 := by omega
    rcases hs with h3|h4|h6|h7 <;> subst n <;> decide

#print axioms strict_ordinary_2
#print axioms strict_ordinary_3
#print axioms strict_ordinary_4
#print axioms strict_ordinary_5
#print axioms strict_ordinary_6
#print axioms strict_loop_2
#print axioms strict_loop_3
#print axioms strict_loop_4
#print axioms strict_loop_6
#print axioms strict_loop_7
#print axioms strict_insertion_arithmetic
#print axioms strict_singletons
#print axioms sharp_constants
#print axioms strict_failure_power
#print axioms strict_repair_marginal
#print axioms other_cycle_bound
end UniversalSubdivisionStrict41
