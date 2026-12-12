import LauUnicyclic47

namespace LauUnion84
open LauUnicyclic47

theorem tri_formula (n : Nat) : 2 * tri n + n = n*n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [tri]; grind

theorem distinct_twice_lower (l : List Nat) (hn : l.Nodup)
    (hp : ∀ x ∈ l, 1 ≤ x) : l.length * (l.length+1) ≤ 2*l.sum := by
  have h := distinct_sum_lower l hn hp
  have ht := tri_formula l.length
  grind

theorem sum_complement (l : List Nat) (M : Nat) (hu : ∀ x ∈ l, x ≤ M) :
    (l.map (fun x => M+1-x)).sum + l.sum = l.length*(M+1) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := hu a (by simp)
    have hl : ∀ x ∈ l, x ≤ M := fun x hx => hu x (by simp [hx])
    have h := ih hl
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem complement_nodup (l : List Nat) (M : Nat) (hn : l.Nodup) (hu : ∀ x ∈ l, x ≤ M) :
    (l.map (fun x => M+1-x)).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons,List.nodup_cons,List.mem_map]
    constructor
    · intro ⟨b,hb,he⟩
      have ha := hu a (by simp)
      have hb' := hu b (by simp [hb])
      have eq : a=b := by omega
      exact hn.1 (eq ▸ hb)
    · exact ih hn.2 (fun x hx => hu x (by simp [hx]))

theorem distinct_twice_upper (l : List Nat) (M : Nat) (hn : l.Nodup)
    (hu : ∀ x ∈ l, x ≤ M) :
    2*l.sum + l.length*(l.length+1) ≤ 2*l.length*(M+1) := by
  have h := distinct_twice_lower (l.map (fun x => M+1-x)) (complement_nodup l M hn hu) (by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    have := hu y hy
    omega)
  rw [List.length_map] at h
  have he := sum_complement l M hu
  grind

theorem impossible_aggregate (k r S : Int) (hk : k≥3) (hr : r>0)
    (hpair : (r*(2*k+5))*(r*(2*k+5)+1)+r*(r+1) ≤ 2*r*S)
    (hleaf : 2*(k-1)*r*S + (5*r)*(5*r+1)+r*(r+1) + (2*k*r)*(2*k*r+1)
      ≤ 2*(2*k*r)*(6*r*(k+1)+1)) : False := by
  have h1 : 2*r*(r*(2*k*k+10*k+13)+k+3) ≤ 2*r*S := by grind
  have h2 : 2*r*((k-1)*S) ≤ 2*r*(r*(10*k*k+12*k-13)+k-3) := by grind
  have hpos : 0 < 2*r := by omega
  have h3 := Int.le_of_mul_le_mul_left h1 hpos
  have h4 := Int.le_of_mul_le_mul_left h2 hpos
  have h5 := Int.mul_le_mul_of_nonneg_left h3 (show 0≤k-1 by omega)
  have h6 : r*(k*(2*k*k-2*k-9))+k*k+k ≤ 0 := by grind
  have h7 : 0 ≤ (k-3)*(2*k+4) := Int.mul_nonneg (by omega) (by omega)
  have h8 : 3 ≤ 2*k*k-2*k-9 := by grind
  have h9 : 0 < k*(2*k*k-2*k-9) := Int.mul_pos (by omega) (by omega)
  have h10 := Int.mul_pos hr h9
  have h11 : 0 ≤ k*k := Int.mul_nonneg (by omega) (by omega)
  omega

#print axioms distinct_twice_lower
#print axioms distinct_twice_upper
#print axioms impossible_aggregate
end LauUnion84

namespace LauUnion84
open LauUnicyclic47

/-- Aggregate label lists of a putative 3-coloring. Each of the r triangles
uses all three weights. Take the two least-weight hubs in each triangle.
D is the list of their distinct incident objects, R the shared cycle edges,
B their distinct nonpendant objects, and L the corresponding leaf vertices.
The two sum constraints follow from the exact vertex-weight definition. -/
theorem no_three_aggregate_lists (k r S : Nat) (hk : k≥3) (hr : r>0)
    (D R B L : List Nat)
    (hD : D.Nodup) (hR : R.Nodup) (hB : B.Nodup) (hL : L.Nodup)
    (pD : ∀ x ∈ D, 1 ≤ x) (pR : ∀ x ∈ R, 1 ≤ x) (pB : ∀ x ∈ B, 1 ≤ x)
    (uL : ∀ x ∈ L, x ≤ 6*r*(k+1))
    (lD : D.length = r*(2*k+5)) (lR : R.length = r)
    (lB : B.length = 5*r) (lL : L.length = 2*k*r)
    (sD : D.sum+R.sum=r*S)
    (sL : (k-1)*r*S+B.sum+R.sum≤L.sum) : False := by
  have h1 := distinct_twice_lower D hD pD
  have h2 := distinct_twice_lower R hR pR
  have h3 := distinct_twice_lower B hB pB
  have h4 := distinct_twice_upper L (6*r*(k+1)) hL uL
  rw [lD] at h1
  rw [lR] at h2
  rw [lB] at h3
  rw [lL] at h4
  have p : (r*(2*k+5))*(r*(2*k+5)+1)+r*(r+1) ≤ 2*r*S := by
    grind
  have q : 2*(k-1)*r*S + (5*r)*(5*r+1)+r*(r+1) + (2*k*r)*(2*k*r+1)
      ≤ 2*(2*k*r)*(6*r*(k+1)+1) := by grind
  apply impossible_aggregate (Int.ofNat k) (Int.ofNat r) (Int.ofNat S)
  · exact Int.ofNat_le.mpr hk
  · exact Int.ofNat_lt.mpr hr
  · have z := Int.ofNat_le.mpr p
    simpa [Int.natCast_add, Int.natCast_mul] using z
  · have hs : ((k-1 : Nat) : Int) = (k:Int)-1 := by omega
    have z := Int.ofNat_le.mpr q
    simpa [Int.natCast_add, Int.natCast_mul, hs] using z

#print axioms no_three_aggregate_lists
end LauUnion84
