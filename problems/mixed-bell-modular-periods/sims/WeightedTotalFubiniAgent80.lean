import MixedFubiniShiftAgent80

/-! Literal weighted total mixed Fubini, inclusive/strict mixed Bell, and
universal modulus shift identities. No division in a modular ring. -/
namespace WeightedTotalFubiniAgent80
open MixedBellTransientAgent80 MixedFubiniShiftAgent80

def totalWeight (l : Int) : Nat → Int
  | 0 => 1
  | j+1 => ((j:Int)+1) * totalWeight l j + l^(j+1)

def touchard (l : Int) (n : Nat) : Int :=
  sum (fun j => stirling n j * l^j) (n+1)

def totalFubini (l : Int) (n : Nat) : Int :=
  sum (fun m => l^m * mixed n m) (n+1)

-- The literal strict-in-the-ordered-component sum, with m>=0.
def inclusiveBell (l : Int) (n : Nat) : Int :=
  sum (fun j => stirling n j * sum (fun m => l^m * weight m j) j) (n+1)

-- Remove m=0 (the nonempty fully ordered component).
def strictBell (l : Int) (n : Nat) : Int := inclusiveBell l n - mixed n 1

theorem sum_swap (f : Nat → Nat → Int) (a b : Nat) :
    sum (fun i => sum (fun j => f i j) b) a =
    sum (fun j => sum (fun i => f i j) a) b := by
  induction a with
  | zero =>
    change 0 = sum (fun _ => 0) b
    induction b with
    | zero => rfl
    | succ b ih => rw [sum, ← ih]; simp
  | succ a ih =>
    rw [sum, ih, ← sum_add]
    rfl

theorem sum_zero_extend (f : Nat → Int) (k n : Nat) (h : ∀ i, k ≤ i → f i = 0) :
    sum f (k+n) = sum f k := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show k+(n+1)=k+n+1 by omega, sum, ih, h (k+n) (by omega)]
    simp

theorem sum_zero_extend_le (f : Nat → Int) (k n : Nat) (hkn : k≤n)
    (h : ∀ i, k≤i → f i=0) : sum f n = sum f k := by
  obtain ⟨r, hr⟩ : ∃ r, n=k+r := ⟨n-k,by omega⟩
  subst n
  exact sum_zero_extend f k r h

theorem totalWeight_literal (l : Int) (j : Nat) :
    totalWeight l j = sum (fun m => l^m * weight m j) (j+1) := by
  induction j with
  | zero => simp [totalWeight,sum,weight]
  | succ j ih =>
    rw [totalWeight, ih]
    rw [show sum (fun m => l^m * weight m (j+1)) (j+1+1) =
          sum (fun m => l^m * weight m (j+1)) (j+1) + l^(j+1) * weight (j+1) (j+1) by rfl]
    rw [weight_self, Int.mul_one, ← sum_scale]
    congr 1
    apply sum_congr
    intro m hm
    rw [weight, ite_eq_right (by omega)]
    ac_rfl

theorem totalFubini_sequence (l : Int) :
    totalFubini l = sequence (totalWeight l) := by
  funext n
  rw [sequence_stirling]
  unfold totalFubini mixed
  simp only [← sum_scale]
  rw [sum_swap]
  apply sum_congr
  intro j hj
  rw [totalWeight_literal, ← sum_scale]
  calc
    sum (fun i => l^i * (stirling n j * weight i j)) (n+1) =
      sum (fun i => stirling n j * (l^i * weight i j)) (n+1) := by
        apply sum_congr; intro i _; ac_rfl
    _ = _ := by
      apply sum_zero_extend_le _ _ _ (by omega)
      intro i hi
      rw [weight_low i j (by omega), Int.mul_zero, Int.mul_zero]

theorem touchard_sequence (l : Int) : touchard l = sequence (fun j => l^j) := by
  funext n
  exact (sequence_stirling (fun j => l^j) n).symm

theorem inclusive_bridge (l : Int) (n : Nat) :
    inclusiveBell l n = totalFubini l n - touchard l n := by
  rw [totalFubini_sequence, sequence_stirling, touchard]
  have ht : ∀ j, totalWeight l j = sum (fun m => l^m * weight m j) j + l^j := by
    intro j
    rw [totalWeight_literal, sum, weight_self, Int.mul_one]
  have hh : sum (fun j => stirling n j * totalWeight l j) (n+1) =
      sum (fun j => stirling n j * sum (fun m => l^m * weight m j) j +
                    stirling n j * l^j) (n+1) := by
    apply sum_congr; intro j _; rw [ht, Int.mul_add]
  rw [hh,sum_add]
  unfold inclusiveBell
  omega

theorem weight_successor (m j : Nat) :
    weight m j = (if j=m then 1 else 0) + ((m:Int)+1)*weight (m+1) j := by
  induction j with
  | zero => simp [weight, eq_comm]
  | succ j ih =>
    by_cases h : j+1=m
    · rw [ite_eq_left h, weight_low (m+1) (j+1) (by omega), weight, ite_eq_left h]
      simp
    · rw [ite_eq_right h, weight, ite_eq_right h]
      by_cases hh : j=m
      · subst j
        rw [weight_self, weight_self]
        simp
      · rw [weight, ite_eq_right (by omega : j+1≠m+1), ih, ite_eq_right hh]
        simp only [Int.zero_add]
        ac_rfl

theorem sum_delta (f : Nat → Int) (m k : Nat) :
    sum (fun j => f j * (if j=m then 1 else 0)) k = if m<k then f m else 0 := by
  induction k with
  | zero => simp [sum]
  | succ k ih =>
    rw [sum,ih]
    by_cases hm : m<k
    · simp [hm, show m<k+1 by omega, show k≠m by omega]
    · by_cases he : k=m
      · simp [he]
      · simp [hm,he,show ¬m<k+1 by omega]

theorem mixed_difference (n m : Nat) :
    mixed n m - stirling n m = ((m:Int)+1)*mixed n (m+1) := by
  unfold mixed
  have hh : sum (fun j => stirling n j*weight m j) (n+1) =
      sum (fun j => stirling n j*(if j=m then 1 else 0) +
                    ((m:Int)+1)*(stirling n j*weight (m+1) j)) (n+1) := by
    apply sum_congr
    intro j _
    rw [weight_successor, Int.mul_add]
    congr 1
    ac_rfl
  rw [hh,sum_add,sum_scale,sum_delta]
  by_cases hm : m<n+1
  · rw [ite_eq_left hm]; omega
  · rw [ite_eq_right hm, stirling_high n m (by omega)]
    omega

theorem total_derivative_identity (l : Int) (n : Nat) :
    inclusiveBell l n = sum (fun m => ((m:Int)+1)*l^m*mixed n (m+1)) (n+1) := by
  rw [inclusive_bridge]
  unfold totalFubini touchard
  have ht : sum (fun j => stirling n j*l^j) (n+1) =
      sum (fun j => l^j*stirling n j) (n+1) := by
    apply sum_congr; intro j _; ac_rfl
  rw [ht]
  have hh : sum (fun m => l^m*mixed n m) (n+1) =
      sum (fun m => l^m*stirling n m + ((m:Int)+1)*l^m*mixed n (m+1)) (n+1) := by
    apply sum_congr
    intro m _
    have h := mixed_difference n m
    have he : mixed n m = stirling n m + ((m:Int)+1)*mixed n (m+1) := by omega
    rw [he, Int.mul_add]
    congr 1; ac_rfl
  rw [hh,sum_add]
  omega

theorem totalWeight_shift (l : Int) (q : Nat) (j : Nat) :
    same (q:Int) (totalWeight l (j+q)) (l^q*totalWeight l j) := by
  induction j with
  | zero =>
    cases q with
    | zero => simp [totalWeight,same]
    | succ q =>
      rw [Nat.zero_add,totalWeight,totalWeight,Int.mul_one]
      have hz : same ((q+1:Nat):Int) (((q:Int)+1)*totalWeight l q) 0 := by
        apply same_zero_dvd
        refine ⟨totalWeight l q,by simp⟩
      simpa using same_add hz (same_rfl _ (l^(q+1)))
  | succ j ih =>
    rw [show j+1+q=j+q+1 by omega,totalWeight,totalWeight,Int.mul_add]
    have hc : same (q:Int) (((j+q:Nat):Int)+1) ((j:Int)+1) := by
      apply same_of_dvd_sub
      refine ⟨1,?_⟩
      simp only [Int.natCast_add,Int.mul_one]
      omega
    have hh := same_mul hc ih
    have hp : l^(j+q+1)=l^q*l^(j+1) := by rw [show j+q+1=q+(j+1) by omega,Int.pow_add]
    rw [hp]
    have ht : ((j:Int)+1)*(l^q*totalWeight l j) = l^q*(((j:Int)+1)*totalWeight l j) := by ac_rfl
    rw [ht] at hh
    exact same_add hh (same_rfl _ _)

theorem iter_scale (n : Nat) (c : Int) (f : Seq) :
    iter n (fun j => c*f j) = fun j => c*iter n f j := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iter, ih]
    funext j
    simp only [iter, step, Int.sub_zero, Int.mul_add]
    rw [← Int.mul_assoc, Int.mul_comm (j:Int) c, Int.mul_assoc]

theorem eigen_shift (q : Nat) (c : Int) (f : Seq)
    (h : ∀ j, same (q:Int) (f (j+q)) (c*f j)) (n : Nat) :
    same (q:Int) (seqProd 0 q (sequence f) n) (c*sequence f n) := by
  rw [← sequence_prod]
  have hh := prod_mod_shift q f
  have h1 := iter_congr n hh 0
  have h2 := iter_congr n h 0
  rw [iter_scale] at h2
  exact same_trans h1 h2

theorem universal_totalFubini (q : Nat) (l : Int) (n : Nat) :
    same (q:Int) (seqProd 0 q (totalFubini l) n) (l^q*totalFubini l n) := by
  rw [totalFubini_sequence]
  exact eigen_shift q (l^q) _ (totalWeight_shift l q) n

theorem universal_touchard (q : Nat) (l : Int) (n : Nat) :
    same (q:Int) (seqProd 0 q (touchard l) n) (l^q*touchard l n) := by
  rw [touchard_sequence]
  apply eigen_shift
  intro j
  rw [Nat.add_comm j q,Int.pow_add]
  exact same_rfl _ _

theorem seqProd_sub (q : Nat) (a : Int) (f g : Seq) :
    seqProd a q (fun n => f n-g n) = fun n => seqProd a q f n-seqProd a q g n := by
  induction q generalizing a with
  | zero => rfl
  | succ q ih =>
    rw [seqProd,ih]
    funext n
    simp only [seqProd,seqStep,Int.mul_sub]
    omega

theorem universal_inclusiveBell (q : Nat) (l : Int) (n : Nat) :
    same (q:Int) (seqProd 0 q (inclusiveBell l) n) (l^q*inclusiveBell l n) := by
  have hh : inclusiveBell l = fun n => totalFubini l n-touchard l n := by
    funext n; exact inclusive_bridge l n
  rw [hh,seqProd_sub,Int.mul_sub]
  exact same_sub (universal_totalFubini q l n) (universal_touchard q l n)

theorem universal_strictBell (q : Nat) (hq : 2≤q) (l : Int) (n : Nat) :
    same (q:Int) (seqProd 0 q (strictBell l) n)
      (l^q*(strictBell l n + mixed n 1)) := by
  unfold strictBell
  rw [seqProd_sub,Int.sub_add_cancel]
  have hh := universal_shift q 1 n
  rw [ite_eq_right (by omega : ¬q≤1)] at hh
  have h := same_sub (universal_inclusiveBell q l n) hh
  simpa using h

#print axioms totalFubini_sequence
#print axioms inclusive_bridge
#print axioms mixed_difference
#print axioms total_derivative_identity
#print axioms universal_totalFubini
#print axioms universal_inclusiveBell
#print axioms universal_strictBell
end WeightedTotalFubiniAgent80
