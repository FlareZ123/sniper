import Std
namespace NearSlope92

def loss (c n : Nat) := (n+c-1)/c
def credit (c n : Nat) := n-loss c n

theorem loss_cover (c n : Nat) (hc : 0<c) : n ≤ loss c n * c := by
  unfold loss
  have h := Nat.div_add_mod (n+c-1) c
  have hm := Nat.mod_lt (n+c-1) hc
  rw [Nat.mul_comm c] at h
  omega

theorem loss_le (c n : Nat) (hc : 0<c) : loss c n ≤ n := by
  unfold loss
  apply (Nat.div_le_iff_le_mul hc).2
  have h := Nat.mul_le_mul_left n (show 1≤c by omega)
  simp only [Nat.mul_one] at h
  omega

theorem loss_add_le (c x y : Nat) (hc : 0<c) : loss c (x+y) ≤ loss c x + loss c y := by
  have hx := loss_cover c x hc
  have hy := loss_cover c y hc
  change (x+y+c-1)/c ≤ loss c x + loss c y
  apply (Nat.div_le_iff_le_mul hc).2
  rw [Nat.add_mul]
  omega

theorem credit_superadd (c x y : Nat) (hc : 0<c) : credit c x + credit c y ≤ credit c (x+y) := by
  have hx := loss_le c x hc
  have hy := loss_le c y hc
  have hxy := loss_le c (x+y) hc
  have ha := loss_add_le c x y hc
  unfold credit
  omega

theorem credit_mono (c x y : Nat) (hc : 0<c) (hxy : x≤y) : credit c x ≤ credit c y := by
  have h := credit_superadd c x (y-x) hc
  have he : x+(y-x)=y := by omega
  rw [he] at h
  omega

theorem credit_small (c n : Nat) (hc : 0<c) (hn : 0<n) (h : n≤c) : credit c n=n-1 := by
  have hl : loss c n=1 := by
    unfold loss
    have hlb : 1≤(n+c-1)/c := (Nat.le_div_iff_mul_le hc).2 (by simp; omega)
    have hub : (n+c-1)/c≤1 := (Nat.div_le_iff_le_mul hc).2 (by simp; omega)
    omega
  simp [credit,hl]

theorem credit_zero (c : Nat) (_hc : 0<c) : credit c 0=0 := by simp [credit]

theorem credit_one (c : Nat) (hc : 0<c) : credit c 1=0 := by rw [credit_small c 1 hc (by omega) (by omega)]

theorem positive_loss (c n : Nat) (hc : 0<c) (hn : 0<n) : credit c n+1≤n := by
  have h := loss_cover c n hc
  have h' : 0<loss c n := by
    cases he : loss c n with
    | zero => simp [he] at h; omega
    | succ k => omega
  have hl := loss_le c n hc
  unfold credit
  omega

theorem credit_a_plus_two (a : Nat) (ha : 2≤a) : a ≤ credit a (a+2) := by
  have h1 := credit_small a a (by omega) (by omega) (by omega)
  have h2 := credit_small a 2 (by omega) (by omega) ha
  have hs := credit_superadd a a 2 (by omega)
  omega

theorem high_mixed_capacity (a c r delta : Nat) (ha : 2≤a) (hc : a+3≤c)
    (hr : 1≤r) (hra : r≤a) (hd : delta<r) :
    a ≤ credit a (c-r+delta) + credit (a+1) r := by
  by_cases h : r=1
  · subst r
    have hd0 : delta=0 := by omega
    subst delta
    have h' := credit_a_plus_two a ha
    have hm := credit_mono a (a+2) (c-1) (by omega) (by omega)
    simp only [Nat.add_zero, credit_one (a+1) (by omega : 0<a+1)]
    omega
  · have hsmall := credit_small (a+1) r (by omega) (by omega) (by omega)
    have hy := credit_small a (a-r+2) (by omega) (by omega) (by omega)
    have hm := credit_mono a (a-r+2) (c-r+delta) (by omega) (by omega)
    omega

theorem high_z_capacity (a c : Nat) (ha : 2≤a) (hc : a+3≤c) :
    a ≤ 1 + credit a (c-1) := by
  have h := credit_a_plus_two a ha
  have hm := credit_mono a (a+2) (c-1) (by omega) (by omega)
  omega

-- A list of residual capacities: exact saving leaves at most delta.
def saving (r delta : Nat) := r-delta

theorem residue_deficit (r delta : Nat) : r-saving r delta ≤ delta := by
  unfold saving
  omega

theorem deficit_sum (rs ds : List Nat) (h : rs.length=ds.length) :
    (List.zipWith (fun r d => r-saving r d) rs ds).sum ≤ ds.sum := by
  induction rs generalizing ds with
  | nil => simp
  | cons r rs ih =>
    cases ds with
    | nil => simp at h
    | cons d ds =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [List.zipWith_cons_cons, List.sum_cons]
      have hr := residue_deficit r d
      have ht := ih ds h
      omega

-- For the eventual low-ray socle, all padding coordinates have positive loss.
theorem loss_sum_lower (c : Nat) (xs : List Nat) (hc : 0<c)
    (hp : ∀ x ∈ xs, 0<x) :
    (xs.map (credit c)).sum+xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := positive_loss c x hc (hp x (by simp))
    have ht := ih (fun y hy => hp y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem socle_degree_lower (a k z y : Nat) (xs : List Nat) (ha : 2≤a)
    (hy : 0<y) (hp : ∀ x ∈ xs, 0<x)
    (hs : z+credit a y+(xs.map (credit (a+1))).sum+1=a*k) :
    a*k+xs.length ≤ z+y+xs.sum := by
  have hyl := positive_loss a y (by omega) hy
  have hxl := loss_sum_lower (a+1) xs (by omega) hp
  omega

#print axioms loss_cover
#print axioms credit_superadd
#print axioms credit_small
#print axioms positive_loss
#print axioms credit_a_plus_two
#print axioms high_mixed_capacity
#print axioms high_z_capacity
#print axioms deficit_sum
#print axioms socle_degree_lower
end NearSlope92
