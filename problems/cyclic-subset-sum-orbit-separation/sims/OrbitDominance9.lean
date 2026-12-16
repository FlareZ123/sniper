import Std

namespace OrbitDominance9

def pref (w : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | n+1 => pref w n + w n

-- Index j denotes weight H_(j+1), after clearing all denominators.
theorem strongPrefix (A : Nat) (w : Nat -> Nat)
    (hbase : A * w 0 < w 1)
    (hstep : forall j, 1 <= j -> (A+1)*w j <= w (j+1)) :
    forall j, 1 <= j -> A * pref w j < w j := by
  intro j hj
  induction j with
  | zero => omega
  | succ j ih =>
    cases j with
    | zero => simpa [pref] using hbase
    | succ j =>
      have hp := ih (by omega)
      have hs := hstep (j+1) (by omega)
      simp only [pref, Nat.mul_add, Nat.add_mul, Nat.one_mul] at hp hs ⊢
      omega

theorem ratioBase (A P : Nat) (hA : 1 <= A) (hP : A+1 <= P) :
    2*A < 2*P-1 := by omega

theorem ratioStep (A P r : Nat) (hA : 1 <= A) (hP : A+1 <= P)
    (hr : 3 <= r) : (A+1)*r <= (2*P-1)*(r-1) := by
  have h1 : A+1 <= 2*P-1 := by omega
  have h2 : (A+1)*3 <= (2*P-1)*2 := by omega
  have h3 := Nat.mul_le_mul_right (r-3) h1
  have hr1 : r = (r-3)+3 := by omega
  have hr2 : r-1 = (r-3)+2 := by omega
  calc
    (A+1)*r = (A+1)*(r-3)+(A+1)*3 := by
      rw [← Nat.mul_add, ← hr1]
    _ <= (2*P-1)*(r-3)+(2*P-1)*2 := Nat.add_le_add h3 h2
    _ = (2*P-1)*(r-1) := by rw [← Nat.mul_add, ← hr2]

-- For integer-scaled weights, the binomial ratio conditions imply the
-- required uniform weighted-tail domination, including the first step.
theorem scaledDominance (A P : Nat) (hA : 1 <= A) (hP : A+1 <= P)
    (w : Nat -> Nat) (hw : forall j, 0 < w j)
    (hr : forall j, (2*P-1)*(j+1)*w j <= (j+2)*w (j+1)) :
    forall j, 1 <= j -> A * pref w j < w j := by
  apply strongPrefix A w
  · have hb := ratioBase A P hA hP
    have hb' := Nat.mul_lt_mul_of_pos_right hb (hw 0)
    have ht := hr 0
    simp only [Nat.zero_add, Nat.mul_one] at ht
    rw [Nat.mul_assoc] at hb'
    omega
  · intro j hj
    have hs := ratioStep A P (j+2) hA hP (by omega)
    have hsub : j+2-1 = j+1 := by omega
    rw [hsub] at hs
    have hs' := Nat.mul_le_mul_right (w j) hs
    have ht := hr j
    have hc : (A+1)*w j*(j+2) <= w (j+1)*(j+2) := by
      calc
        _ = (A+1)*(j+2)*w j := by ac_rfl
        _ <= (2*P-1)*(j+1)*w j := hs'
        _ <= (j+2)*w (j+1) := ht
        _ = _ := Nat.mul_comm ..
    exact Nat.le_of_mul_le_mul_right hc (by omega)

-- If the signed first term is larger than the total error, its sign survives.
theorem positiveSign (a b M : Int) (ha : M < a) (hb : -M <= b) : 0 < a+b := by omega
theorem negativeSign (a b M : Int) (ha : a < -M) (hb : b <= M) : a+b < 0 := by omega

#print axioms strongPrefix
#print axioms ratioBase
#print axioms ratioStep
#print axioms scaledDominance
#print axioms positiveSign
#print axioms negativeSign
end OrbitDominance9
