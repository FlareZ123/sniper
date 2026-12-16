import Std

set_option maxHeartbeats 1000000

namespace UniformWholeBlock29

-- Exact b-slot capacity and ordinary residual mass.
def capacity (b : Nat) (xs : List Nat) : Nat := (xs.map (· / b)).sum
def residual (b : Nat) (xs : List Nat) : Nat := (xs.map (· % b)).sum

theorem mass_decompose (b : Nat) (xs : List Nat) :
    xs.sum = b * capacity b xs + residual b xs := by
  induction xs with
  | nil => simp [capacity, residual]
  | cons x xs ih =>
    have hx := Nat.div_add_mod x b
    simp only [capacity, residual, List.map_cons, List.sum_cons, Nat.mul_add] at ih ⊢
    omega

theorem residual_bound (b : Nat) (hb : 0 < b) (xs : List Nat) :
    residual b xs <= (b-1)*xs.length := by
  induction xs with
  | nil => simp [residual]
  | cons x xs ih =>
    have hx := Nat.mod_lt x hb
    simp only [residual, List.map_cons, List.sum_cons, List.length_cons,
      Nat.mul_succ] at ih ⊢
    omega

theorem residual_max_all (b : Nat) (hb : 0 < b) (xs : List Nat)
    (h : residual b xs = (b-1)*xs.length) :
    ∀ x ∈ xs, x % b = b-1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := Nat.mod_lt x hb
    have hr := residual_bound b hb xs
    simp only [residual, List.map_cons, List.sum_cons, List.length_cons,
      Nat.mul_succ] at h hr
    have hx' : x % b = b-1 := by omega
    have heq : residual b xs = (b-1)*xs.length := by
      simp only [residual] at *; omega
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx'
    · exact ih heq y hy

-- A full block exchange has t+1 heavy slots, m-b units. At m≥(b-1)k+1
-- every positive content is visible on the whole-block joint diagonal.
theorem whole_capacity (b t m k : Nat) (hb : 2 <= b) (xs : List Nat)
    (hlen : xs.length <= k) (hm : (b-1)*k+1 <= m)
    (hs : xs.sum = b*t+m) : t+1 <= capacity b xs := by
  have hd := mass_decompose b xs
  have hr := residual_bound b (by omega) xs
  have hlen' := Nat.mul_le_mul_left (b-1) hlen
  by_cases hc : t+1 <= capacity b xs
  · exact hc
  · have hp := Nat.mul_le_mul_left b (show capacity b xs <= t by omega)
    omega

-- Removing one heavy and one unit slot loses one or two full quotas.
theorem div_sub_heavy (b A : Nat) (hb : 0 < b) (ha : b <= A) :
    (A-b)/b + 1 = A/b := by
  have hx : A-b+b = A := by omega
  have h := Nat.add_mul_div_left (A-b) 1 hb
  rw [Nat.mul_one, hx] at h
  exact h.symm

theorem div_sub_unit (b C : Nat) (hb : 2 <= b) (hc : 1 <= C) :
    (C-1)/b + (if C % b = 0 then 1 else 0) = C/b := by
  have hp : C-1+1 = C := by omega
  have hd := Nat.mod_add_div C b
  have hmod := Nat.mod_lt C (show 0<b by omega)
  by_cases hz : C % b = 0
  · have hq : 1 <= C/b := by
      by_cases hn : 1 <= C/b
      · exact hn
      · have he : C/b = 0 := Nat.eq_zero_of_le_zero (Nat.lt_succ_iff.mp (Nat.lt_of_not_ge hn))
        simp [hz, he] at hd
        omega
    have hm : b*(C/b-1)+b = b*(C/b) := by
      rw [← Nat.mul_succ]; congr 1; omega
    have hmul : (C/b-1)*b = b*(C/b-1) := Nat.mul_comm ..
    have hdiv : (C-1)/b = C/b-1 := (Nat.div_eq_iff (by omega)).2 (by omega)
    simp [hz, hdiv]; omega
  · have hmul : (C/b)*b = b*(C/b) := Nat.mul_comm ..
    have hdiv : (C-1)/b = C/b := (Nat.div_eq_iff (by omega)).2 (by omega)
    simp [hz, hdiv]

theorem reserve_loss (b A C : Nat) (xs : List Nat) (hb : 2 <= b)
    (ha : b <= A) (hc : 1 <= C) :
    capacity b ((A-b)::(C-1)::xs) + 1 + (if C % b = 0 then 1 else 0) =
      capacity b (A::C::xs) := by
  have hA := div_sub_heavy b A (by omega) ha
  have hC := div_sub_unit b C hb hc
  simp only [capacity, List.map_cons, List.sum_cons]
  omega

-- Exact exceptional boundary: if the direct transfer is not feasible, the
-- recipient has zero residue and all other labels have maximal residue.
theorem failed_reservation (b t m k A C : Nat) (xs : List Nat)
    (hb : 2 <= b) (hk : 3 <= k) (ha : b <= A) (hc : 1 <= C)
    (hlen : xs.length+2 <= k) (hm : (b-1)*k+1 <= m)
    (hs : A+C+xs.sum = b*t+m)
    (hf : capacity b ((A-b)::(C-1)::xs) < t) :
    capacity b (A::C::xs) = t+1 ∧ C % b = 0 ∧
      A % b = b-1 ∧ (∀ x ∈ xs, x % b = b-1) ∧
      xs.length+2 = k ∧ m = (b-1)*k+1 := by
  have hq := whole_capacity b t m k hb (A::C::xs) (by simpa using hlen) hm (by simp; omega)
  have hl := reserve_loss b A C xs hb ha hc
  have hz : C%b = 0 := by
    by_cases hn : C%b = 0
    · exact hn
    · rw [if_neg hn] at hl
      omega
  rw [if_pos hz] at hl
  have hQ : capacity b (A::C::xs) = t+1 := by omega
  have hmass := mass_decompose b (A::C::xs)
  rw [hQ, Nat.mul_succ] at hmass
  simp only [List.sum_cons, residual, List.map_cons, hz, List.sum_cons, Nat.zero_add] at hmass
  have hrem := residual_bound b (by omega) (A::xs)
  simp only [residual, List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ] at hrem
  have hlen' : xs.length+1 <= k-1 := by omega
  have hp := Nat.mul_le_mul_left (b-1) hlen'
  rw [Nat.mul_succ] at hp
  have hsplit : (b-1)*(k-1)+(b-1) = (b-1)*k := by
    rw [← Nat.mul_succ]; congr 1; omega
  have hR : residual b (A::xs) = (b-1)*(k-1) := by
    simp only [residual, List.map_cons, List.sum_cons]; omega
  have hm' : m = (b-1)*k+1 := by
    simp only [residual, List.map_cons, List.sum_cons] at hR
    omega
  have hlenEq : xs.length+2 = k := by
    by_cases hn : xs.length+2 = k
    · exact hn
    · have hs' : xs.length+1+1 <= k-1 := by omega
      have hm' := Nat.mul_le_mul_left (b-1) hs'
      simp only [Nat.mul_succ] at hm'
      simp only [residual, List.map_cons, List.sum_cons] at hR
      omega
  have hfull : residual b (A::xs) = (b-1)*(A::xs).length := by
    rw [hR]; simp only [List.length_cons]; congr 1; omega
  have hall := residual_max_all b (by omega) (A::xs) hfull
  exact ⟨hQ,hz,hall A (by simp), fun x hx => hall x (by simp [hx]),hlenEq,hm'⟩

-- If the donor and a third label both have maximal residue, moving a
-- (b-1)-token from the donor into that third label increases total capacity.
theorem subtract_max_residue (b A : Nat) (hb : 2 <= b) (hA : A % b = b-1) :
    (A-(b-1))/b = A/b := by
  have ha := Nat.mod_add_div A b
  have he : A-(b-1) = b*(A/b) := by omega
  rw [he, Nat.mul_div_cancel_left _ (by omega)]

theorem add_max_residue (b D : Nat) (hb : 2 <= b) (hD : D % b = b-1) :
    (D+(b-1))/b = D/b+1 := by
  have hd := Nat.mod_add_div D b
  have h := Nat.add_div (a:=D) (b:=b-1) (c:=b) (by omega)
  have hr : (b-1)/b=0 := Nat.div_eq_of_lt (by omega)
  have hm : (b-1)%b=b-1 := Nat.mod_eq_of_lt (by omega)
  have hge : b <= (b-1)+(b-1) := by omega
  simpa [hD, hr, hm, hge] using h

-- Universal two-step detour: reserve a third colour of maximal residue,
-- move donor→third, then third→recipient. Both actual reservations fit.
theorem detour_reservations (b t A C D : Nat) (xs : List Nat)
    (hb : 2 <= b) (ha : b <= A) (hc : 1 <= C) (hDpos : 1 <= D)
    (hQ : capacity b (A::C::D::xs)=t+1)
    (hA : A%b=b-1) (hC : C%b=0) (hD : D%b=b-1) :
    t <= capacity b ((A-b)::(D-1)::C::xs) ∧
    b <= D+(b-1) ∧
    t <= capacity b ((D+(b-1)-b)::(C-1)::(A-(b-1))::xs) := by
  have hQ' : capacity b (A::D::C::xs)=t+1 := by
    simp only [capacity, List.map_cons, List.sum_cons] at hQ ⊢; omega
  have h1 := reserve_loss b A D (C::xs) hb ha hDpos
  have hDne : D%b ≠ 0 := by omega
  rw [if_neg hDne,hQ'] at h1
  have hAq := subtract_max_residue b A hb hA
  have hDq := add_max_residue b D hb hD
  have hQ2 : capacity b ((D+(b-1))::C::(A-(b-1))::xs)=t+2 := by
    simp only [capacity, List.map_cons, List.sum_cons] at hQ ⊢
    omega
  have hDlarge : b <= D+(b-1) := by
    have h := Nat.mod_le D b
    omega
  have h2 := reserve_loss b (D+(b-1)) C ((A-(b-1))::xs) hb hDlarge hc
  rw [if_pos hC,hQ2] at h2
  exact ⟨by omega,hDlarge,by omega⟩

-- Exact donor and recipient profile after the detour; the third label is
-- restored. All three labels stay positive in this exceptional boundary.
theorem detour_counts (b A C D : Nat) (hb : 2 <= b) (ha : b <= A)
    (hc : 1 <= C) (hd : 1 <= D) :
    1 <= A-(b-1) ∧ 1 <= C+(b-1) ∧
    D+(b-1)-(b-1)=D := by omega

-- The repeated baseline stock can be below b*k by at most b-2, since
-- the total baseline and actual arity have equal residue modulo b-1.
theorem baseline_stock (b k n B : Nat) (hb : 2 <= b)
    (hB : B <= b*k) (hn : b*k <= n+(b-2))
    (hres : B % (b-1) = n % (b-1)) : B <= n := by
  have h1 := Nat.mod_add_div B (b-1)
  have h2 := Nat.mod_add_div n (b-1)
  by_cases h : B <= n
  · exact h
  · have hq : n/(b-1)+1 <= B/(b-1) := by
      by_cases hnq : n/(b-1)+1 <= B/(b-1)
      · exact hnq
      · have hm := Nat.mul_le_mul_left (b-1) (show B/(b-1) <= n/(b-1) by omega)
        omega
    have hm := Nat.mul_le_mul_left (b-1) hq
    rw [Nat.mul_succ] at hm
    omega

-- Large-multiplicity branch: not enough unmarked free vertices to
-- replace a whole block implies the old stock and covering conditions.
theorem many_blocks_stock (b k t m : Nat) (hb : 3 <= b) (hk : 3 <= k)
    (hm : (b-1)*k+1 <= m) (ht : t+1 <= m)
    (hsmall : m < t+b) :
    (b-1)*(k-1)+3 <= m ∧ 2*(k-1) <= m ∧
    b*k+b+2 <= b*t+m ∧ (2*b-1)*k < b*t+m-b-1 := by
  have hd : (b-1)*(k-1)+(b-1)=(b-1)*k := by
    rw [← Nat.mul_succ]; congr 1; omega
  have h2 := Nat.mul_le_mul_right (k-1) (show 2 <= b-1 by omega)
  have htk : k+2 <= t := by omega
  have hp := Nat.mul_le_mul_left b htk
  rw [Nat.mul_add] at hp
  have hb' : (2*b-1)*k = b*k + (b-1)*k := by
    rw [← Nat.add_mul]; congr 1; omega
  omega

#print axioms mass_decompose
#print axioms residual_bound
#print axioms residual_max_all
#print axioms whole_capacity
#print axioms reserve_loss
#print axioms failed_reservation
#print axioms detour_reservations
#print axioms detour_counts
#print axioms baseline_stock
#print axioms many_blocks_stock

end UniformWholeBlock29
