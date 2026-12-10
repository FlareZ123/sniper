import Std

namespace ForestDeepCarry32

-- The strict geometric residue bound improves the crude C<m estimate.
theorem sharper_carry (C P H m : Nat) (hm : 0 < m) (hPH : P ≤ H)
    (hmH : m ≤ H+1) (h : C*P+m ≤ m*P) : C < H := by
  by_cases hn : C < H
  · exact hn
  have hHC : H ≤ C := by omega
  have hmul := Nat.mul_le_mul_right P hHC
  by_cases hh : m ≤ H
  · have hh' := Nat.mul_le_mul_right P hh
    omega
  · have he : m=H+1 := by omega
    rw [he, Nat.add_mul, Nat.one_mul] at h
    omega

-- H^2+H+1 is the exact integer threshold implied by the geometric bound.
theorem quadratic_carry (C P H m : Nat) (hm : 0<m) (hPH : P ≤ H)
    (hmH : m ≤ H*H+H+1) (h : C*P+m ≤ m*P) : C < H*H := by
  by_cases hn : C < H*H
  · exact hn
  have hHC : H*H ≤ C := by omega
  have hmul := Nat.mul_le_mul_right P hHC
  by_cases hh : m ≤ H*H
  · have hh' := Nat.mul_le_mul_right P hh
    omega
  · let r := m-H*H
    have he : m=H*H+r := by dsimp [r]; omega
    have hr : r ≤ H+1 := by omega
    have hprod := Nat.mul_le_mul_left r hPH
    rw [he, Nat.add_mul] at h
    have hsmall : r*H ≤ H*H+H := by
      have hh := Nat.mul_le_mul_right H hr
      rw [Nat.add_mul, Nat.one_mul] at hh
      exact hh
    -- Since m<=H^2+H+1, the surplus r is too small to pay m.
    have hp : r*P ≤ r*H := hprod
    have hmax : r*H < H*H+r := by
      by_cases hrr : r ≤ H
      · have hb := Nat.mul_le_mul_right H hrr
        have hrp : 0<r := by omega
        omega
      · have hrr' : r=H+1 := by omega
        rw [hrr', Nat.add_mul, Nat.one_mul]
        omega
    omega

-- Top coefficient is one. The two-digit carry bound does not require the
-- exact powers to be computed.
theorem top_five (C P : Nat) (_hp : 0<P) (h : C*(2*P)+5 ≤ 6*P) : C<3 := by
  by_cases hn : C < 3
  · exact hn
  have h3 : 3≤C := by omega
  have hmul := Nat.mul_le_mul_right (2*P) h3
  rw [← Nat.mul_assoc] at hmul
  omega

theorem four_carry_top (C P c : Nat) (hC : 4≤C)
    (h : C*(2*P)+5 ≤ c*P+5*P) : 4≤c := by
  by_cases hn : 4≤c
  · exact hn
  have hc : c≤3 := by omega
  have hmul := Nat.mul_le_mul_right (2*P) hC
  rw [← Nat.mul_assoc] at hmul
  have hm := Nat.mul_le_mul_right P hc
  omega

theorem deeper_bit_window (B d b e i t : Nat) (hslack : B+d+2≤b)
    (he : e≤B+d) (hi : i≤2*t+1) (ht : d*t≤B) : d+e+d*i<3*b := by
  have h := Nat.mul_le_mul_left d hi
  -- Avoid nonlinear reasoning: the extra factor two is only a constant.
  have heq : d*(2*t+1)=2*(d*t)+d := by
    rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm d 2, Nat.mul_assoc]
  rw [heq] at h
  omega

theorem q3_hull (t f k : Nat) (ht : 1≤t) (hf : 4*(t+1)<f)
    (hk : k≤9*(t+2)) : k+5≤4*f := by omega

theorem q5_hull (t f k : Nat) (ht : 5≤t) (hf : 6*(t+1)<f)
    (hk : k≤20*(t+2)) : k+7≤4*f := by omega

theorem no_wrap_prefix (d a b c s v g : Nat) (ha : a+b=s+d)
    (hv : b+v<s) (hg : c+a+g<2*d) : g+v<d := by omega

-- Difference-set injection, using one row of translates and then one column.
theorem difference_sumset (A N V : List Int) (amin nmin : Int)
    (hA : A.Nodup) (hN : N.Nodup) (ha : amin ∈ A) (hn : nmin ∈ N)
    (hminA : ∀ a ∈ A, amin≤a) (hminN : ∀ n ∈ N, nmin≤n)
    (hmem : ∀ a ∈ A, ∀ n ∈ N, n-a ∈ V) : A.length+N.length≤V.length+1 := by
  let C := (A.map (fun a => nmin-a)) ++ ((N.erase nmin).map (fun n => n-amin))
  have hC : C.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨?_, ?_, ?_⟩
    · apply List.pairwise_map.mpr
      exact hA.imp (by intro a b h; omega)
    · apply List.pairwise_map.mpr
      exact (hN.erase nmin).imp (by intro a b h; omega)
    · intro a ha' b hb' he
      obtain ⟨x,hx,hxe⟩ := List.mem_map.mp ha'
      obtain ⟨y,hy,hye⟩ := List.mem_map.mp hb'
      have hyn : y≠nmin := by
        intro h
        subst y
        exact hN.not_mem_erase hy
      have hx' := hminA x hx
      have hy' := hminN y (List.mem_of_mem_erase hy)
      omega
  have hsub : ∀ c ∈ C, c ∈ V := by
    intro c hc
    rcases List.mem_append.mp hc with hleft | hright
    · obtain ⟨a,ha',rfl⟩ := List.mem_map.mp hleft
      exact hmem a ha' nmin hn
    · obtain ⟨n,hn',rfl⟩ := List.mem_map.mp hright
      exact hmem amin ha n (List.mem_of_mem_erase hn')
  have hlen := hC.length_le_of_subset hsub
  simp [C,List.length_erase_of_mem hn] at hlen
  omega

#print axioms sharper_carry
#print axioms quadratic_carry
#print axioms top_five
#print axioms four_carry_top
#print axioms deeper_bit_window
#print axioms q3_hull
#print axioms q5_hull
#print axioms no_wrap_prefix
#print axioms difference_sumset
end ForestDeepCarry32
