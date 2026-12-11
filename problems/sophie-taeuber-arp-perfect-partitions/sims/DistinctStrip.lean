import Std
namespace SophieStrips
set_option maxHeartbeats 1000000

def shifted (q a b : Nat) : List Nat :=
  List.range' q a ++ List.range' (q+a+1) b

theorem shifted_length (q a b : Nat) : (shifted q a b).length = a+b := by
  simp [shifted]

theorem shifted_nodup (q a b : Nat) : (shifted q a b).Nodup := by
  unfold shifted
  rw [List.nodup_append]
  refine ⟨List.nodup_range',List.nodup_range',?_⟩
  intro x hx y hy
  rw [List.mem_range'_1] at hx hy
  omega

theorem shifted_bounds (q a b v : Nat) (hv : v ∈ shifted q a b) :
  q ≤ v ∧ v ≤ q+a+b := by
  unfold shifted at hv
  rw [List.mem_append] at hv
  rcases hv with h|h <;> rw [List.mem_range'_1] at h <;> omega

theorem shifted_sum (q a b : Nat) :
    (shifted q a b).sum = (a+b)*q + (a+b)*(a+b-1)/2+b := by
  have h1 : (List.range' q a ++ List.range' (q+a) b) = List.range' q (a+b) := by
    simpa using (List.range'_append (s:=q) (m:=a) (n:=b) (step:=1))
  have h2 := congrArg List.sum h1
  rw [List.sum_append] at h2
  simp only [List.sum_range',Nat.mul_one] at h2
  unfold shifted
  rw [List.sum_append]
  simp only [List.sum_range',Nat.mul_one,Nat.mul_add]
  rw [Nat.mul_add] at h2
  grind

def tri (k : Nat) : Nat := k*(k-1)/2

def distinctSum (N k : Nat) : List Nat :=
  let q := (N-tri k)/k
  let r := (N-tri k)%k
  shifted q (k-r) r

theorem distinct_exact (N k : Nat) (hk : 0 < k) (hN : tri k + k ≤ N) :
  (distinctSum N k).length=k ∧ (distinctSum N k).Nodup ∧
  (distinctSum N k).sum=N ∧
  ∀ v ∈ distinctSum N k, 0<v ∧ v ≤ (N-tri k)/k+k ∧ (N-tri k)/k ≤ v := by
  let q := (N-tri k)/k
  let r := (N-tri k)%k
  have hr : r<k := Nat.mod_lt _ hk
  have hq : 0<q := Nat.div_pos (by omega) hk
  have hkr : k-r+r=k := Nat.sub_add_cancel (by omega)
  have he : k*q+r=N-tri k := Nat.div_add_mod _ _
  change (shifted q (k-r) r).length=k ∧ (shifted q (k-r) r).Nodup ∧
    (shifted q (k-r) r).sum=N ∧
    ∀ v ∈ shifted q (k-r) r, 0<v ∧ v≤q+k ∧ q≤v
  refine ⟨?_, shifted_nodup _ _ _,?_,?_⟩
  · rw [shifted_length,hkr]
  · rw [shifted_sum,hkr]
    have htri : k*(k-1)/2=tri k := rfl
    rw [htri]
    omega
  · intro v hv
    have hb := shifted_bounds q (k-r) r v hv
    omega

-- A convenient integral form of the distance bound: |k*v-N| <= k*k.
-- Stronger than required by the asymptotic strip construction (up to constants).
theorem distinct_near (N k v : Nat) (hk : 0 < k) (hN : tri k+k ≤ N)
    (hv : v ∈ distinctSum N k) :
    k*v ≤ N+k*k ∧ N ≤ k*v+k*k := by
  let q := (N-tri k)/k
  let r := (N-tri k)%k
  have hr : r<k := Nat.mod_lt _ hk
  have he : k*q+r=N-tri k := Nat.div_add_mod _ _
  have hb := (distinct_exact N k hk hN).2.2.2 v hv
  change 0<v ∧ v≤q+k ∧ q≤v at hb
  have hlow := Nat.mul_le_mul_left k hb.2.2
  have hhigh := Nat.mul_le_mul_left k hb.2.1
  rw [Nat.mul_add] at hhigh
  have htri : tri k+k ≤ k*k := by
    unfold tri
    have h : k*(k-1)+k=k*k := by
      have hh : k-1+1=k := by omega
      calc
        k*(k-1)+k = k*(k-1+1) := by rw [Nat.mul_add,Nat.mul_one]
        _ = k*k := by rw [hh]
    have h2 := Nat.div_le_self (k*(k-1)) 2
    omega
  omega

#print axioms distinct_exact
#print axioms distinct_near
end SophieStrips
