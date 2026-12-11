import Std

namespace PalisAlignedBlock92

-- All finite digit words over {0,...,b-1}.
def words (b : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range b).flatMap (fun d => (words b n).map (List.cons d))

theorem sum_map_const {α : Type} (l : List α) (a : Nat) :
    (l.map (fun _ => a)).sum = l.length*a := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem words_length (b n : Nat) : (words b n).length = b^n := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words, List.length_flatMap]
    simp [ih, sum_map_const, Nat.pow_succ, Nat.mul_comm]

def Legal (b : Nat) (xs : List Nat) : Prop := ∀ d ∈ xs, d < b

theorem words_complete (b : Nat) (xs : List Nat) (h : Legal b xs) :
    xs ∈ words b xs.length := by
  induction xs with
  | nil => simp [words]
  | cons d ds ih =>
    have hd : d < b := h d (by simp)
    have ht : Legal b ds := by
      intro e he
      exact h e (by simp [he])
    simp only [List.length_cons, words, List.mem_flatMap, List.mem_range, List.mem_map]
    exact ⟨d,hd,ds,ih ht,rfl⟩

theorem paired_legal (xs ys : List Nat) (hx : Legal 2 xs) (hy : Legal 2 ys) :
    Legal 3 (List.zipWith (·+·) xs ys) := by
  induction xs generalizing ys with
  | nil => simp [Legal]
  | cons x xs ih =>
    cases ys with
    | nil => simp [Legal]
    | cons y ys =>
      have hxt : Legal 2 xs := by intro d hd; exact hx d (by simp [hd])
      have hyt : Legal 2 ys := by intro d hd; exact hy d (by simp [hd])
      intro d hd
      simp only [List.zipWith_cons_cons, List.mem_cons] at hd
      rcases hd with h | h
      · have hx0 := hx x (by simp)
        have hy0 := hy y (by simp)
        omega
      · exact ih ys hxt hyt d h

theorem paired_code (M : Nat) (xs ys : List Nat)
    (hx : Legal 2 xs) (hy : Legal 2 ys) (hxl : xs.length = M) (hyl : ys.length = M) :
    List.zipWith (·+·) xs ys ∈ words 3 M := by
  have h := words_complete 3 _ (paired_legal xs ys hx hy)
  simpa [List.length_zipWith, hxl, hyl] using h

-- A code list for the distinct offsets: M paired ternary choices,
-- L additional choices in factor one and L+1 in factor two.
def codes (M L : Nat) : List (List Nat × List Nat × List Nat) :=
  (words 3 M).flatMap (fun a => (words 2 L).flatMap (fun b =>
    (words 2 (L+1)).map (fun c => (a,b,c))))

theorem codes_length (M L : Nat) : (codes M L).length = 3^M * 2^(2*L+1) := by
  simp only [codes,List.length_flatMap,List.length_map,words_length,sum_map_const]
  rw [show 2*L+1 = L+(L+1) by omega, Nat.pow_add 2 L (L+1)]

theorem codes_complete (M L : Nat) (a b c d : List Nat)
    (ha : Legal 2 a) (hb : Legal 2 b) (hc : Legal 2 c) (hd : Legal 2 d)
    (hal : a.length = M) (hbl : b.length = M)
    (hcl : c.length = L) (hdl : d.length = L+1) :
    (List.zipWith (·+·) a b,c,d) ∈ codes M L := by
  simp only [codes,List.mem_flatMap,List.mem_map]
  exact ⟨_,paired_code M a b ha hb hal hbl,_,hcl ▸ words_complete 2 c hc,
    _,hdl ▸ words_complete 2 d hd,rfl⟩

-- The two widths differ by an invariant e throughout the aligned block.
theorem equal_removed (x y e : Rat) : (x+e)-(y+e)=x-y := by grind

-- After the correction block, both widths have exactly the same scale.
theorem restore_scale (rM rL t sPow W : Rat)
    (hW : W=1+t*rM) (hs : (1+t)*sPow=W*rL) :
    (rM+t*rM)*sPow=(rM*rL)*W := by grind

-- Denominator-cleared constants used in the explicit family.
theorem fixed_constants :
    2*6^6 > 5^7 ∧
    11^8 < 30*10^7 ∧
    11*5 < 2*30 ∧
    2*4^6 < 12*3^6 := by decide

-- An elementary power inequality, avoiding any approximation to exp(-1).
theorem binomial_lower (a k : Nat) : (a+1)^(k+1) ≥ a^k*(a+k+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have heq : (a+k+1)*(a+1)=a*(a+k+2)+(k+1) := by grind
    have hl : a*(a+k+2) ≤ (a+k+1)*(a+1) := by omega
    calc
      a^(k+1)*(a+(k+1)+1) = a^k*(a*(a+k+2)) := by
        rw [Nat.pow_succ a k, Nat.mul_assoc, show a+(k+1)+1=a+k+2 by omega]
      _ ≤ a^k*((a+k+1)*(a+1)) := Nat.mul_le_mul_left _ hl
      _ = (a^k*(a+k+1))*(a+1) := by rw [Nat.mul_assoc]
      _ ≤ (a+1)^(k+1)*(a+1) := Nat.mul_le_mul_right _ ih
      _ = (a+1)^((k+1)+1) := (Nat.pow_succ (a+1) (k+1)).symm

theorem half_power (n : Nat) (hn : 2 ≤ n) : 2*(n-1)^n < n^n := by
  obtain ⟨k,hk⟩ : ∃ k, n=k+1 := ⟨n-1,by omega⟩
  have hkpos : 0<k := by omega
  subst n
  simp only [Nat.add_sub_cancel]
  have h := binomial_lower k k
  have hp : 0<k^k := Nat.pow_pos hkpos
  calc
    2*k^(k+1) = k^k*(2*k) := by rw [Nat.pow_succ]; ac_rfl
    _ < k^k*(k+k+1) := Nat.mul_lt_mul_of_pos_left (by omega) hp
    _ ≤ (k+1)^(k+1) := h

#print axioms words_length
#print axioms words_complete
#print axioms paired_code
#print axioms codes_length
#print axioms codes_complete
#print axioms equal_removed
#print axioms restore_scale
#print axioms fixed_constants
#print axioms binomial_lower
#print axioms half_power
end PalisAlignedBlock92
