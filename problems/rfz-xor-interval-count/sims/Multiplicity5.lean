import Std

namespace RFZ5

def multiplicity (s z : Nat) : Nat :=
  (List.range s).countP (fun x => decide ((x ^^^ z) < s))

-- Fixed XOR is an involution.
theorem xor_involution (x z : Nat) : (x ^^^ z) ^^^ z = x := by
  rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]

-- High/low decomposition; any shift by a full dyadic block commutes with XOR by a small number.
theorem xor_shift (x z k : Nat) (hz : z < 2^k) :
    (2^k + x) ^^^ z = 2^k + (x ^^^ z) := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  have hd : ((2^k+x) ^^^ z) / 2^k = 1 + (x ^^^ z) / 2^k := by
    rw [Nat.xor_div_two_pow, Nat.add_div_left _ hp, Nat.div_eq_of_lt hz, Nat.xor_zero]
    rw [Nat.xor_div_two_pow, Nat.div_eq_of_lt hz, Nat.xor_zero]
    omega
  have hr : ((2^k+x) ^^^ z) % 2^k = (x ^^^ z) % 2^k := by
    rw [Nat.xor_mod_two_pow, Nat.add_mod_left, Nat.xor_mod_two_pow]
  calc
    _ = 2^k*(((2^k+x) ^^^ z)/2^k) + ((2^k+x) ^^^ z)%2^k := (Nat.div_add_mod _ _).symm
    _ = _ := by
      rw [hd,hr,Nat.mul_add,Nat.mul_one,Nat.add_assoc,Nat.div_add_mod]

-- A complete dyadic block contributes every element, independently of the tail.
theorem peel (s z k : Nat) (hz : z < 2^k) :
    multiplicity (2^k+s) z = 2^k + multiplicity s z := by
  unfold multiplicity
  rw [List.range_add, List.countP_append, List.countP_map]
  have ha : (List.range (2^k)).countP (fun x => decide (x ^^^ z < 2^k+s)) = 2^k := by
    calc
      _ = (List.range (2^k)).length := by
        apply List.countP_eq_length.mpr
        intro x hx
        simp only [List.mem_range] at hx
        exact decide_eq_true (Nat.lt_of_lt_of_le (Nat.xor_lt_two_pow hx hz) (by omega))
      _ = _ := List.length_range
  have hb : (List.range s).countP ((fun x => decide (x ^^^ z < 2^k+s)) ∘ (2^k+·)) =
      (List.range s).countP (fun x => decide (x ^^^ z < s)) := by
    apply List.countP_congr
    intro x hx
    simp only [Function.comp_apply, xor_shift x z k hz, decide_eq_true_eq]
    omega
  rw [ha,hb]

theorem peel_all (q r z k : Nat) (hz : z < 2^k) :
    multiplicity (q*2^k+r) z = q*2^k + multiplicity r z := by
  induction q with
  | zero => simp
  | succ q ih =>
    have he : (q+1)*2^k+r = 2^k+(q*2^k+r) := by
      simp [Nat.add_mul, Nat.add_left_comm, Nat.add_comm]
    rw [he, peel _ _ _ hz, ih, Nat.succ_mul]
    omega

-- A positive highest bit toggles the two half-blocks.
theorem xor_high_low (x z k : Nat) (hx : x < 2^k) (hz : 2^k ≤ z) (hz' : z < 2^k+2^k) :
    2^k ≤ x ^^^ z ∧ x ^^^ z < 2^k+2^k := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  have hd : z / 2^k = 1 := by
    have he : z = 2^k+(z-2^k) := by omega
    conv => lhs; rw [he,Nat.add_div_left _ hp,Nat.div_eq_of_lt (by omega : z-2^k < 2^k)]
  have hdiv : (x ^^^ z) / 2^k = 1 := by
    rw [Nat.xor_div_two_pow, Nat.div_eq_of_lt hx, hd]
    decide
  have hr := Nat.mod_lt (x ^^^ z) hp
  have he := Nat.div_add_mod (x ^^^ z) (2^k)
  rw [hdiv,Nat.mul_one] at he
  omega

theorem xor_high_high (x z k : Nat) (hx : 2^k ≤ x) (hx' : x < 2^k+2^k)
    (hz : 2^k ≤ z) (hz' : z < 2^k+2^k) : x ^^^ z < 2^k := by
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  have one_div (a : Nat) (ha : 2^k ≤ a) (ha' : a < 2^k+2^k) : a / 2^k = 1 := by
    have he : a = 2^k+(a-2^k) := by omega
    conv => lhs; rw [he,Nat.add_div_left _ hp,Nat.div_eq_of_lt (by omega : a-2^k < 2^k)]
  have hd : (x ^^^ z) / 2^k = 0 := by
    rw [Nat.xor_div_two_pow, one_div x hx hx', one_div z hz hz']
    decide
  exact Nat.lt_of_div_eq_zero hp hd

-- Small remainder: no two low-half numbers have the required XOR.
theorem rem_small (r z k : Nat) (hr : r ≤ 2^k) (hz : 2^k ≤ z) (hz' : z < 2^k+2^k) :
    multiplicity r z = 0 := by
  unfold multiplicity
  apply List.countP_eq_zero.mpr
  intro x hx
  simp only [List.mem_range] at hx
  have H := (xor_high_low x z k (by omega) hz hz').1
  simp only [decide_eq_true_eq]
  omega

-- Count all low-half partners via a permutation on the whole high-half index set.
-- This avoids relying on the author's cumulative threshold theorem.
theorem xor_lower_index (x z k : Nat) (hx : x < 2^k) (hz : 2^k ≤ z) (hz' : z < 2^k+2^k) :
    x ^^^ z = 2^k + (x ^^^ (z-2^k)) := by
  have hz0 : z-2^k < 2^k := by omega
  have he : z = 2^k+(z-2^k) := by omega
  calc
    _ = (2^k+(z-2^k)) ^^^ x := by rw [← he,Nat.xor_comm]
    _ = 2^k + ((z-2^k) ^^^ x) := xor_shift _ _ _ hx
    _ = _ := by rw [Nat.xor_comm]

private theorem nodup_map_xor (xs : List Nat) (z : Nat) (hn : xs.Nodup) :
    (xs.map (fun x => x ^^^ z)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons,List.map_cons,List.mem_map] at *
    refine ⟨?_,ih hn.2⟩
    rintro ⟨y,hy,he⟩
    have H := congrArg (fun v => v ^^^ z) he
    rw [xor_involution, xor_involution] at H
    exact hn.1 (H ▸ hy)

theorem xor_perm (z k : Nat) (hz : z < 2^k) :
    ((List.range (2^k)).map (fun x => x ^^^ z)).Perm (List.range (2^k)) := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_xor _ _ List.nodup_range) List.nodup_range).mpr
  intro x
  simp only [List.mem_map,List.mem_range]
  constructor
  · rintro ⟨y,hy,rfl⟩
    exact Nat.xor_lt_two_pow hy hz
  · intro hx
    exact ⟨x ^^^ z,Nat.xor_lt_two_pow hx hz,xor_involution x z⟩

theorem range_lt (b v : Nat) (hv : v ≤ b) :
    (List.range b).countP (fun x => decide (x < v)) = v := by
  have he : b = v+(b-v) := by omega
  conv => lhs; rw [he,List.range_add,List.countP_append,List.countP_map]
  have ha : (List.range v).countP (fun x => decide (x < v)) = v := by
    rw [List.countP_eq_length.mpr (by intro x hx; simpa using List.mem_range.mp hx),List.length_range]
  have hb : (List.range (b-v)).countP ((fun x => decide (x < v)) ∘ (v+·)) = 0 := by
    apply List.countP_eq_zero.mpr
    simp
  rw [ha,hb,Nat.add_zero]

-- Large remainder: precisely v low-to-high and v high-to-low matches.
theorem rem_large (v z k : Nat) (hv : v ≤ 2^k) (hz : 2^k ≤ z) (hz' : z < 2^k+2^k) :
    multiplicity (2^k+v) z = 2*v := by
  unfold multiplicity
  rw [List.range_add,List.countP_append,List.countP_map]
  have hz0 : z-2^k < 2^k := by omega
  have ha : (List.range (2^k)).countP (fun x => decide (x ^^^ z < 2^k+v)) = v := by
    calc
      _ = (List.range (2^k)).countP (fun x => decide (x ^^^ (z-2^k) < v)) := by
        apply List.countP_congr
        intro x hx
        simp only [List.mem_range] at hx
        simp only [xor_lower_index x z k hx hz hz',decide_eq_true_eq]
        omega
      _ = _ := by
        have H := (xor_perm (z-2^k) k hz0).countP_eq (fun x => decide (x < v))
        simpa [List.countP_map,Function.comp_def,range_lt _ _ hv] using H
  have hb : (List.range v).countP ((fun x => decide (x ^^^ z < 2^k+v)) ∘ (2^k+·)) = v := by
    calc
      _ = (List.range v).length := by
        apply List.countP_eq_length.mpr
        intro x hx
        simp only [List.mem_range] at hx
        simp only [Function.comp_apply,decide_eq_true_eq]
        have H := xor_high_high (2^k+x) z k (by omega) (by omega) hz hz'
        omega
      _ = _ := List.length_range
  rw [ha,hb]
  omega

-- Exact multiplicity, for every natural s and every positive z.
theorem multiplicity_formula (s z : Nat) (hz : 0 < z) :
    let B := 2^z.log2
    let D := 2*B
    let u := s % D
    multiplicity s z = s-u+2*(u-B) := by
  dsimp
  let k := z.log2
  have hl : 2^k ≤ z := Nat.log2_self_le (by omega)
  have hh : z < 2^(k+1) := Nat.lt_log2_self
  have he : 2^(k+1) = 2*2^k := by rw [Nat.pow_succ,Nat.mul_comm]
  have hp : 0 < 2*2^k := Nat.mul_pos (by decide) (Nat.pow_pos (by decide))
  let u := s % (2*2^k)
  have hu : u < 2*2^k := Nat.mod_lt _ hp
  have hs : s = (s/(2*2^k))*(2*2^k)+u := by
    dsimp [u]; rw [Nat.mul_comm (s / (2*2^k))]; exact (Nat.div_add_mod _ _).symm
  have H := peel_all (s/(2*2^k)) u z (k+1) hh
  rw [he,← hs] at H
  have hs' : (s/(2*2^k))*(2*2^k) = s-u := by omega
  rw [hs'] at H
  change multiplicity s z = s-u+2*(u-2^k)
  rw [H]
  have hh' : z < 2^k+2^k := by rw [he] at hh; omega
  by_cases h : u ≤ 2^k
  · rw [rem_small _ _ _ h hl hh',Nat.sub_eq_zero_of_le h]
  · have H2 := rem_large (u-2^k) z k (by omega) hl hh'
    have H3 : 2^k+(u-2^k) = u := by omega
    rw [H3] at H2
    rw [H2]

theorem multiplicity_zero (s : Nat) : multiplicity s 0 = s := by
  unfold multiplicity
  simp only [Nat.xor_zero]
  exact range_lt s s (Nat.le_refl _)

-- The formal count is the actual number of ordered pairs, not just an algorithm.
def literalPairCount (s z : Nat) : Nat :=
  ((List.range s).map (fun x => (List.range s).countP (fun y => decide (x ^^^ y = z)))).sum

theorem literal_pairs (s z : Nat) : literalPairCount s z = multiplicity s z := by
  have row (x : Nat) : (List.range s).countP (fun y => decide (x ^^^ y = z)) =
      (if x ^^^ z < s then 1 else 0) := by
    have H : (List.range s).countP (fun y => decide (x ^^^ y = z)) = (List.range s).count (x ^^^ z) := by
      change _ = (List.range s).countP (fun y => y == (x ^^^ z))
      apply List.countP_congr
      intro y hy
      simp only [decide_eq_true_eq,beq_iff_eq]
      constructor
      · intro h
        have he := congrArg (fun v => x ^^^ v) h
        rw [← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor] at he
        exact he
      · intro h
        rw [h,← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
    rw [H,List.nodup_range.count]
    simp only [List.mem_range]
  unfold literalPairCount multiplicity
  rw [List.map_congr_left (g := fun x => if x ^^^ z < s then 1 else 0) (fun x _ => row x)]
  generalize List.range s = xs
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,List.countP_cons]
    by_cases h : x ^^^ z < s <;> simp [h,ih] <;> omega

-- The deficit from s is the distance to the nearest multiple of 2B.
theorem triangular_loss (s B : Nat) (hB : 0 < B) :
    let u := s % (2*B)
    s-u+2*(u-B) = s - min u (2*B-u) := by
  dsimp
  have hu : s % (2*B) < 2*B := Nat.mod_lt _ (by omega)
  have hus : s % (2*B) ≤ s := Nat.mod_le _ _
  by_cases h : s % (2*B) ≤ B
  · rw [Nat.sub_eq_zero_of_le h,Nat.min_eq_left (by omega)]
    omega
  · rw [Nat.min_eq_right (by omega)]
    omega

#print axioms literal_pairs
#print axioms triangular_loss
#print axioms multiplicity_formula
#print axioms multiplicity_zero

end RFZ5
