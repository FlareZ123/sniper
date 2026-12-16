import Std
namespace IntervalUniform68
theorem block_shorter {p n H c : Nat} (hH : H < n*p) (hc : H=p*c) : c<n := by
  by_cases h : c<n
  · exact h
  · have hn : n ≤ c := Nat.le_of_not_gt h
    have hm := Nat.mul_le_mul_left p hn
    rw [Nat.mul_comm p n] at hm
    omega
theorem quotient_surplus {p D H Q c : Nat} (hH : H=p*c)
    (hr : D*H < p*Q) : D*c+1 ≤ Q := by
  rw [hH, Nat.mul_left_comm D p c] at hr
  by_cases h : D*c+1≤Q
  · exact h
  · have hq : Q ≤ D*c := by omega
    have hm := Nat.mul_le_mul_left p hq
    omega
theorem extract_height {p H : Nat} (hp : 0<p) (hH : 0<H) :
    ∃ c r : Nat, H=p*c+r ∧ 1≤r ∧ r≤p := by
  refine ⟨(H-1)/p, (H-1)%p+1, ?_, by omega, ?_⟩
  · have hh := Nat.mod_add_div (H-1) p
    omega
  · have hh := Nat.mod_lt (H-1) hp
    omega
theorem extract_heavy {A d H p c r : Nat} (hH : H=p*c+r)
    (hA : d*H≤A) : d*r≤A-d*p*c := by
  rw [hH, Nat.mul_add, ← Nat.mul_assoc] at hA
  omega
theorem extract_light {A d H p c r : Nat} (hH : H=p*c+r)
    (hr : 1≤r) (hA : d*(H-1)≤A) : d*(r-1)≤A-d*p*c := by
  have he : H-1=p*c+(r-1) := by omega
  rw [he, Nat.mul_add, ← Nat.mul_assoc] at hA
  omega
theorem reservoir_distance {p n c : Nat} (hn : n≤p) (hc : c<n) :
    max (n+1) (c+1)≤p+1 := by omega
theorem make_reservoir_distance {p n c h : Nat}
    (hp : 2≤p) (hn : n≤p) (hc : c<n) (hh : h<p) :
    max (n+1) (c+h)≤2*p-2 ∨ p=2 := by omega
theorem matching_minimum {M B d v : Nat}
    (h : M≤B+(v+1)*d) : M-d≤B+v*d := by
  rw [Nat.add_mul, Nat.one_mul] at h
  omega
theorem separated_bands {p T q L : Nat} (hH : T≤p*L)
    (hq : p*q<T) : q<L := by
  by_cases h : q<L
  · exact h
  · have hl : L≤q := Nat.le_of_not_gt h
    have hm := Nat.mul_le_mul_left p hl
    omega
theorem tall_two {H h v n : Nat} (hH : H=v+2) (hh : v+1≤h)
    (hn : h+(n-1)≤H) : n≤2 := by omega
theorem matching_deficit {k Q q B b : Nat} (hQ : Q≤q) (hB : b≤B) :
    k*Q-B≤k*q-b := by
  have hm := Nat.mul_le_mul_left k hQ
  omega
theorem ray_heavy {A d H F : Nat} (hA : d*H≤A)
    (hF : F<d*(H-1)) (hH : 2≤H) : d≤A-F := by
  have he : H=H-1+1 := by omega
  rw [he, Nat.mul_add, Nat.mul_one] at hA
  omega
theorem ray_light {A d H F : Nat} (hA : d*(H-1)≤A)
    (hF : F<d*(H-1)) : 0<A-F := by omega
theorem normalized_long {p j c n : Nat} (hn : n≤p)
    (h : j+p-1<c+n) : j≤c := by omega
#print axioms block_shorter
#print axioms quotient_surplus
#print axioms extract_height
#print axioms extract_heavy
#print axioms extract_light
#print axioms reservoir_distance
#print axioms make_reservoir_distance
#print axioms matching_minimum
#print axioms separated_bands
#print axioms tall_two
#print axioms matching_deficit
#print axioms ray_heavy
#print axioms ray_light
#print axioms normalized_long
end IntervalUniform68
