import Std

namespace DirectorCactusRotation

-- A rotation fixes the prefix and reverses the remaining suffix.
def rotateSuffix (xs : List α) (j : Nat) : List α :=
  xs.take j ++ (xs.drop j).reverse

theorem rotation_involutive (xs : List α) (j : Nat) (hj : j ≤ xs.length) :
    rotateSuffix (rotateSuffix xs j) j = xs := by
  let a := xs.take j
  let b := xs.drop j
  have ha : a.length = j := by simp [a, List.length_take, Nat.min_eq_left hj]
  have ht : (a ++ b.reverse).take j = a := by
    rw [← ha]
    exact List.take_left
  have hd : (a ++ b.reverse).drop j = b.reverse := by
    rw [← ha]
    exact List.drop_left
  change (a ++ b.reverse).take j ++ ((a ++ b.reverse).drop j).reverse = xs
  rw [ht, hd, List.reverse_reverse]
  exact List.take_append_drop j xs

-- For each fixed inverse index, the prefix determines at most one preimage.
theorem rotation_injective_at (xs ys : List α) (j : Nat)
    (hx : j ≤ xs.length) (hy : j ≤ ys.length)
    (h : rotateSuffix xs j = rotateSuffix ys j) : xs = ys := by
  have hr := congrArg (fun z => rotateSuffix z j) h
  rw [rotation_involutive xs j hx, rotation_involutive ys j hy] at hr
  exact hr

-- If S short paths map into L long paths with fibers of size at most c,
-- an assumed per-root bound e contradicts S >= N*B when c*e < B.
theorem average_excess (N B L S c e : Nat) (hN : 0 < N)
    (hbase : N * B ≤ S) (hf : S ≤ c * L)
    (hsmall : L ≤ N * e) (hgap : c * e < B) : False := by
  have h2 := Nat.mul_le_mul_left c hsmall
  rw [Nat.mul_left_comm c N e] at h2
  have h3 := Nat.mul_lt_mul_of_pos_left hgap hN
  omega

-- A clique-incidence forest with clique order d+2 has twice-density <= d+2.
-- For d>=3 this contradicts density >=d.
theorem clique_forest_density_gap (d M N : Nat) (hd : 3 ≤ d) (hN : 0 < N)
    (hclique : 2 * M ≤ (d + 2) * N) (hrho : d * N ≤ M) : False := by
  have hlt : d + 2 < d + d := by omega
  have h := Nat.mul_lt_mul_of_pos_right hlt hN
  simp only [Nat.add_mul] at h hclique
  omega

#print axioms rotation_involutive
#print axioms rotation_injective_at
#print axioms average_excess
#print axioms clique_forest_density_gap
end DirectorCactusRotation
