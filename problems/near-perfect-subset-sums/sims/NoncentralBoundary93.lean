import NoncentralGap93

namespace Boundary93
open Tail93

-- The endpoint can be pushed one integer beyond the earlier factorization.
theorem plotkin_factor_plus (m w : Int) :
    (m - 2*w + 3)*(w*w-m) - w*(w-1)*(w-1) =
      (m-3*w+1)*(w*w-w-2-m) + w*(w-6)+2 := by grind

theorem large_region_plus (m w K : Int) (hw : 6 ≤ w)
    (hlo : 3*w ≤ m) (hhi : m ≤ w*w-w-2)
    (hmean : (m-w+2)*(m-w+1) ≤ K*(w-1)*w)
    (hplot : K*(w*w-m) ≤ m*(w-1)) : False := by
  have hD : 0 < w*w-m := by omega
  have hw' : 0 < (w-1)*w := Int.mul_pos (by omega) (by omega)
  have hprod : 0 ≤ (m-3*w+1)*(w*w-w-2-m) :=
    Int.mul_nonneg (by omega) (by omega)
  have hpos : 0 ≤ w*(w-6) := Int.mul_nonneg (by omega) (by omega)
  have hfac := plotkin_factor_plus m w
  have hmid : w*(w-1)*(w-1) < (m-2*w+3)*(w*w-m) := by omega
  have hcomp : 0 ≤ (w-2)*(w-1) := Int.mul_nonneg (by omega) (by omega)
  have hmpos : 0 < m := by omega
  have h1 := Int.mul_lt_mul_of_pos_left hmid hmpos
  have h2 := Int.mul_nonneg hcomp (Int.le_of_lt hD)
  have h3 := Int.mul_le_mul_of_nonneg_right hmean (Int.le_of_lt hD)
  have h4 := Int.mul_le_mul_of_nonneg_right hplot (Int.le_of_lt hw')
  grind

-- An efficient exact evaluator, proved equal to Pascal recursion.
def fastChoose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (n-k)*fastChoose n k/(k+1)

theorem fastChoose_eq (n k : Nat) : fastChoose n k = choose n k := by
  induction k with
  | zero => cases n <;> rfl
  | succ k ih =>
    simp only [fastChoose,ih]
    have h := choose_adjacent n k
    have h' : (n-k)*choose n k = (k+1)*choose n (k+1) := by
      by_cases hk : k ≤ n
      · have hk' : n-k+k=n := by omega
        have he : (n-k)*choose n k+k*choose n k=n*choose n k := by
          rw [← Nat.add_mul,hk']
        omega
      · have he : n*choose n k ≤ k*choose n k := Nat.mul_le_mul_right _ (by omega)
        have h0 : n-k=0 := by omega
        rw [h0,Nat.zero_mul]
        omega
    rw [h',Nat.mul_div_cancel_left _ (by omega)]

-- Ceiling of the exact mean fibre size.
def minK (r m : Nat) : Nat :=
  ((m-r)*(m-r-1)+(r+1)*(r+2)-1)/((r+1)*(r+2))

theorem minK_le (r m K : Nat)
    (hmean : (m-r)*(m-r-1) ≤ K*(r+1)*(r+2)) : minK r m ≤ K := by
  unfold minK
  apply (Nat.div_le_iff_le_mul (by exact Nat.mul_pos (by omega) (by omega))).2
  have h1 : (m-r)*(m-r-1)+(r+1)*(r+2) ≤ K*(r+1)*(r+2)+(r+1)*(r+2) := Nat.add_le_add_right hmean _
  grind

-- All of these tests are necessary, and evaluated with unbounded naturals.
def coarsePass (r m : Nat) : Bool :=
  let t := m%(r+1)
  decide (minK r m*((r+2)^2-m) ≤ m*(r+1)) &&
  (if m < 3*(r+1) then decide (minK r m ≤ 2) else true) &&
  decide ((t+1)*fastChoose m r ≤ (r+1)*m*fastChoose m t)

def residual (r m : Nat) : Bool :=
  (r==4 && m==12) || (r==5 && m==14) || (r==6 && m==17)

def scan : Bool := (List.range 31).all (fun r => (List.range 96).all (fun m =>
  if 4 ≤ r ∧ 2*r+2 ≤ m ∧ m < 3*(r+2) then !coarsePass r m || residual r m else true))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem scan_ok : scan = true := by decide

theorem small_residual (r m : Nat) (hr : 4 ≤ r) (hr' : r < 31)
    (hlo : 2*r+2 ≤ m) (hhi : m < 3*(r+2)) (hp : coarsePass r m = true) :
    (r=4 ∧ m=12) ∨ (r=5 ∧ m=14) ∨ (r=6 ∧ m=17) := by
  have h := List.all_eq_true.mp scan_ok r (List.mem_range.mpr hr')
  have h' := List.all_eq_true.mp h m (List.mem_range.mpr (by omega))
  simp [hr,hlo,hhi,hp,residual] at h'
  simpa [or_assoc] using h'

theorem passes_of_bounds (r m K : Nat)
    (hmean : (m-r)*(m-r-1) ≤ K*(r+1)*(r+2))
    (hplot : K*((r+2)^2-m) ≤ m*(r+1))
    (hthree : m < 3*(r+1) → K ≤ 2)
    (hmatch : let t := m%(r+1); (t+1)*choose m r ≤ (r+1)*m*choose m t) :
    coarsePass r m = true := by
  have hk := minK_le r m K hmean
  have h1 := Nat.le_trans (Nat.mul_le_mul_right ((r+2)^2-m) hk) hplot
  have h2 : m < 3*(r+1) → minK r m ≤ 2 := fun h => Nat.le_trans hk (hthree h)
  by_cases h : m < 3*(r+1)
  · simp [coarsePass,fastChoose_eq,h,h1,h2 h,hmatch]
  · simp [coarsePass,fastChoose_eq,h,h1,hmatch]

theorem pow2_bound (N e b : Nat) (hd : 2^e ∣ N)
    (hnd : N % (2^(b+1)) ≠ 0) : 2^e ≤ 2^b := by
  by_cases h : e ≤ b
  · exact Nat.pow_le_pow_right (by decide : 0 < 2) h
  · exact False.elim (hnd (Nat.dvd_iff_mod_eq_zero.mp (Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hd)))

theorem residual4 (e : Nat) (hd : 2^e ∣ choose 12 4)
    (hm : 3*choose 12 4 ≤ 5*2^e*choose 12 2) : False := by
  rw [← fastChoose_eq 12 4] at hd hm
  rw [← fastChoose_eq 12 2] at hm
  have h0 : fastChoose 12 4=495 := by decide
  have h1 : fastChoose 12 2=66 := by decide
  rw [h0,h1] at hm
  rw [h0] at hd
  have h := pow2_bound 495 e 0 hd (by decide)
  omega

theorem residual5 (e : Nat) (hd : 2^e ∣ choose 14 5)
    (hm : 3*choose 14 5 ≤ 6*2^e*choose 14 2) : False := by
  rw [← fastChoose_eq 14 5] at hd hm
  rw [← fastChoose_eq 14 2] at hm
  have h0 : fastChoose 14 5=2002 := by decide
  have h1 : fastChoose 14 2=91 := by decide
  rw [h0,h1] at hm
  rw [h0] at hd
  have h := pow2_bound 2002 e 1 hd (by decide)
  omega

theorem residual6 (e : Nat) (hd : 2^e ∣ choose 17 6)
    (hm : 4*choose 17 6 ≤ 7*2^e*choose 17 3) : False := by
  rw [← fastChoose_eq 17 6] at hd hm
  rw [← fastChoose_eq 17 3] at hm
  have h0 : fastChoose 17 6=12376 := by decide
  have h1 : fastChoose 17 3=680 := by decide
  rw [h0,h1] at hm
  rw [h0] at hd
  have h := pow2_bound 12376 e 3 hd (by decide)
  omega

-- The sharper matching premise uses the actual q-primary torsion size.
-- It is a q-power dividing the group order and at most m when q is prime.
theorem gap_all (r m K : Nat) (hr : 4 ≤ r)
    (hlo : 2*r+2 ≤ m) (hhi : m ≤ r*r+3*r)
    (hmean : (m-r)*(m-r-1) ≤ K*(r+1)*(r+2))
    (hplot : K*((r+2)^2-m) ≤ m*(r+1))
    (hthree : m < 3*(r+1) → K ≤ 2)
    (hmatch : let q := m/(r+1); let t := m%(r+1);
      (q=2 ∨ q=3) → ∃ e : Nat, q^e ≤ m ∧ q^e ∣ choose m r ∧
          (t+1)*choose m r ≤ (r+1)*q^e*choose m t) : False := by
  have hc : let q := m/(r+1); let t := m%(r+1);
      (q=2 ∨ q=3) → (t+1)*choose m r ≤ (r+1)*m*choose m t := by
    dsimp only
    intro hq
    obtain ⟨e,he,_,hm⟩ := hmatch hq
    have h := Nat.mul_le_mul_right (choose m (m%(r+1))) (Nat.mul_le_mul_left (r+1) he)
    exact Nat.le_trans hm h
  by_cases hlarge : 3*(r+2) ≤ m
  · have hm : (m:Int) ≤ ((r:Int)+2)^2-((r:Int)+2)-2 := by grind
    apply large_region_plus (m:Int) ((r:Int)+2) (K:Int) (by omega) (by omega) (by simpa [Int.pow_succ] using hm)
    · grind
    · grind
  · have hsmall : m < 3*(r+2) := by omega
    by_cases hrbig : 31 ≤ r
    · have hq : m+1 ≤ r*r+3*r := by
        have h : 0 ≤ ((r:Int)-31)*(r:Int) := Int.mul_nonneg (by omega) (by omega)
        grind
      exact noncentral_gap r m K hrbig hlo hq hmean hplot hthree hc
    · have hq : m/(r+1)=2 ∨ m/(r+1)=3 := by
        have hqlo : 2 ≤ m/(r+1) := (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
        have hqhi : m/(r+1)<4 := (Nat.div_lt_iff_lt_mul (by omega)).2 (by omega)
        omega
      have hp := passes_of_bounds r m K hmean hplot hthree (hc hq)
      rcases small_residual r m hr (by omega) hlo hsmall hp with h4 | h5 | h6
      · obtain ⟨rfl,rfl⟩ := h4
        obtain ⟨e,_,hd,hm⟩ := hmatch (by decide)
        exact residual4 e hd hm
      · obtain ⟨rfl,rfl⟩ := h5
        obtain ⟨e,_,hd,hm⟩ := hmatch (by decide)
        exact residual5 e hd hm
      · obtain ⟨rfl,rfl⟩ := h6
        obtain ⟨e,_,hd,hm⟩ := hmatch (by decide)
        exact residual6 e hd hm

#print axioms plotkin_factor_plus
#print axioms large_region_plus
#print axioms fastChoose_eq
#print axioms minK_le
#print axioms scan_ok
#print axioms small_residual
#print axioms passes_of_bounds
#print axioms pow2_bound
#print axioms residual4
#print axioms residual5
#print axioms residual6
#print axioms gap_all

end Boundary93
