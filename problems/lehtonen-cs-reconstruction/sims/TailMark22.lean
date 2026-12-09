import Std

/- Arithmetic cores of the forced-singleton mark-normalization theorem.
   The full reconstruction, packing and order arguments are analytic. -/

theorem quota_half (b r z : Nat) (hb : 3 <= b) (hr : 1 <= r) :
    (z + 1) / 2 <= (r + (b-1)*z) / b := by
  have hpos : 0 < b := by omega
  apply (Nat.le_div_iff_mul_le hpos).2
  let q := z/2
  have hz : z = 2*q + z%2 := by dsimp [q]; omega
  have hmod : z%2 = 0 ∨ z%2 = 1 := by omega
  have hb' : b ≤ 2*(b-1) := by omega
  have hm := Nat.mul_le_mul_right q hb'
  have hm' : q*b ≤ (b-1)*(2*q) := by
    simpa only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using hm
  rcases hmod with h | h
  · have hq : (z+1)/2=q := by dsimp [q]; omega
    have he : z=2*q := by omega
    rw [hq, he]
    omega
  · have hq : (z+1)/2=q+1 := by dsimp [q]; omega
    have he : z=2*q+1 := by omega
    rw [hq, he, Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one]
    omega

theorem quota_sum_bound (zs : List Nat) (b : Nat) (hb : 3 ≤ b) :
    zs.sum ≤ 2 * (zs.map (fun z => (1+(b-1)*z)/b)).sum := by
  induction zs with
  | nil => simp
  | cons z zs ih =>
    have h := quota_half b 1 z hb (by omega)
    simp only [List.sum_cons, List.map_cons]
    omega

/- B is the repeated baseline, h1 the number of residue-one labels.
   n >= b*t+(b-1)*(k-1), h<=k, B=n+(b-1)*L, B<=(b-1)*h+h1. -/
theorem forced_tokens (b t k h h1 L n B R : Nat)
    (hb : 3 ≤ b) (ht : 2 ≤ t) (hk : 1 ≤ k) (hh : h ≤ k)
    (hL : 1 ≤ L) (hv : b*t + (b-1)*(k-1) ≤ n)
    (hB : B = n + (b-1)*L) (hcap : B ≤ (b-1)*h+h1)
    (hR : R+L=h1) : 2*t+1 ≤ R := by
  have hmul := Nat.mul_le_mul_left (b-1) hh
  have hbmul : (b-1)*k = (b-1)*(k-1)+(b-1) := by
    have hk' : k = (k-1)+1 := by omega
    calc
      (b-1)*k = (b-1)*((k-1)+1) := congrArg (fun x => (b-1)*x) hk'
      _ = _ := by simp [Nat.mul_add]
  have hLmul := Nat.mul_le_mul_left (b-2) hL
  have hsplit : (b-1)*L = (b-2)*L + L := by
    have he : b-1=(b-2)+1 := by omega
    calc
      (b-1)*L = ((b-2)+1)*L := congrArg (fun x => x*L) he
      _ = _ := by simp [Nat.add_mul]
  have htmul := Nat.mul_le_mul_right t (show 3 ≤ b by omega)
  have hbound : b*t ≥ 3*t := by simpa [Nat.mul_comm] using htmul
  simp only [Nat.mul_one] at hLmul
  omega


#print axioms quota_half
#print axioms quota_sum_bound
#print axioms forced_tokens

theorem forced_room (b t k h h1 L n B R m l : Nat)
    (hb : 3 ≤ b) (ht : 2 ≤ t) (hk : 1 ≤ k) (hh : h ≤ k)
    (hh1 : h1 ≤ h) (hL : 1 ≤ L) (hv : b*t + (b-1)*(k-1) ≤ n)
    (hB : B = n + (b-1)*L) (hcap : B ≤ (b-1)*h+h1)
    (hR : R+L=h1) (hm : (b-1)*(k-1) ≤ m) (hl : l ≤ k-1) :
    b+1+l ≤ m ∧ 2*(k-1) ≤ m := by
  have hmul := Nat.mul_le_mul_left (b-1) hh
  have hbmul : (b-1)*k = (b-1)*(k-1)+(b-1) := by
    have hk' : k = (k-1)+1 := by omega
    calc
      (b-1)*k = (b-1)*((k-1)+1) := congrArg (fun x => (b-1)*x) hk'
      _ = _ := by simp [Nat.mul_add]
  have hLmul := Nat.mul_le_mul_left (b-1) hL
  simp only [Nat.mul_one] at hLmul
  have htmul := Nat.mul_le_mul_left b ht
  have hkbound : b+1 ≤ k-1 := by omega
  have hm2 := Nat.mul_le_mul_right (k-1) (show 2 ≤ b-1 by omega)
  omega

theorem other_quota (R Q t : Nat) (hR : 2*t+1 ≤ R) (hQ : R ≤ 2*Q) : t ≤ Q-1 := by omega

theorem enough_extreme (L s neutral actual : Nat) (h : s+neutral ≤ L)
    (ha : L ≤ actual) : s ≤ actual-neutral := by omega

#print axioms forced_room
#print axioms other_quota
#print axioms enough_extreme
