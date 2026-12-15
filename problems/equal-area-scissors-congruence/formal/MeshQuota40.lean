import Std

namespace MeshQuota40

def quotas (n k : Nat) : List Nat :=
  List.replicate (n % k) (n / k + 1) ++
  List.replicate (k - n % k) (n / k)

 theorem sumReplicate (k x : Nat) : (List.replicate k x).sum = k * x := by
  induction k with
  | zero => simp
  | succ k ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem quotaLength (n k : Nat) (hk : 0 < k) : (quotas n k).length = k := by
  have h := Nat.mod_lt n hk
  simp [quotas]
  omega

theorem quotaSum (n k : Nat) (hk : 0 < k) : (quotas n k).sum = n := by
  have h : n % k ≤ k := Nat.le_of_lt (Nat.mod_lt n hk)
  unfold quotas
  rw [List.sum_append, sumReplicate, sumReplicate, Nat.mul_add, Nat.mul_one]
  calc
    n % k * (n / k) + n % k + (k - n % k) * (n / k)
        = (n % k + (k - n % k)) * (n / k) + n % k := by
          rw [Nat.add_mul]
          omega
    _ = k * (n / k) + n % k := by
          rw [Nat.add_sub_of_le h]
    _ = n := Nat.div_add_mod n k

theorem quotaBounds (n k x : Nat) (hx : x ∈ quotas n k) :
    n / k ≤ x ∧ x ≤ n / k + 1 := by
  simp only [quotas, List.mem_append, List.mem_replicate] at hx
  rcases hx with h | h <;> omega

theorem quotaPositive (n k x : Nat) (hk : 0 < k) (hn : k ≤ n)
    (hx : x ∈ quotas n k) : 0 < x := by
  have hd : 1 ≤ n / k := (Nat.le_div_iff_mul_le hk).2 (by simpa using hn)
  have hb := quotaBounds n k x hx
  omega

theorem noProductGrid (p a b : Nat) (hc : p.Coprime a)
    (hb : 0 < b) (hb' : b < p) : ¬ p ∣ a * b := by
  intro h
  have hdiv := hc.dvd_of_dvd_mul_left h
  have hle := Nat.le_of_dvd hb hdiv
  omega

theorem checkerboardMargins (a b c d t : Int) :
    (a+t)+(b-t)=a+b ∧ (c-t)+(d+t)=c+d ∧
    (a+t)+(c-t)=a+c ∧ (b-t)+(d+t)=b+d := by omega

#print axioms quotaLength
#print axioms quotaSum
#print axioms quotaBounds
#print axioms quotaPositive
#print axioms noProductGrid
#print axioms checkerboardMargins
end MeshQuota40
