import Std

/-! Independent finite arithmetic core for A105's progression tiling and
    density-zero witness extraction. No infinite descriptive-set or
    real-density theorem is asserted in this file. -/
namespace SumsetWitness95

/-- The selected AP tiles its entire residue chain, using Euclidean division. -/
theorem tile (x h L t : Nat) (hL : 0 < L) :
    ∃ j k : Nat, k < L ∧ x + t*h = (x+j*L*h)+k*h ∧ j*L ≤ t := by
  refine ⟨t/L,t%L,Nat.mod_lt _ hL,?_,?_⟩
  · have hd : t % L + L*(t/L) = t := Nat.mod_add_div t L
    have hm := congrArg (fun z : Nat => z*h) hd
    simp only [Nat.add_mul] at hm
    rw [Nat.mul_comm L (t/L)] at hm
    omega
  · have hd : t % L + L*(t/L) = t := Nat.mod_add_div t L
    rw [Nat.mul_comm]
    omega

/-- Each h-residue contributes at most floor(U/(Lh))+1 starts; the sum
    over all h residues has the required U/L+h bound. -/
theorem tile_count (U L h : Nat) (hL : 0 < L) (hh : 0 < h) :
    h*(U/(L*h)+1) ≤ U/L+h := by
  have hp : 0 < L*h := Nat.mul_pos hL hh
  have hd : U/(L*h)*(L*h) ≤ U := Nat.div_mul_le_self U (L*h)
  have he : (h*(U/(L*h)))*L = U/(L*h)*(L*h) := by ac_rfl
  have hq : h*(U/(L*h)) ≤ U/L := by
    apply (Nat.le_div_iff_mul_le hL).2
    rw [he]
    exact hd
  rw [Nat.mul_add, Nat.mul_one]
  omega

/-- Endpoint overshoot of a tile is bounded by the AP width. -/
theorem tile_overshoot (n start h L k : Nat) (hs : start < n) (hk : k < L) :
    start + k*h < n + (L-1)*h := by
  have hle : k ≤ L-1 := by omega
  have hm := Nat.mul_le_mul_right h hle
  omega

/-- No nonzero small difference vanishes modulo q. -/
theorem small_mod_nonzero (d q D : Int) (hq : 0 < q) (hD : D < q)
    (ha : -D ≤ d) (hb : d ≤ D) (hne : d ≠ 0) : d % q ≠ 0 := by
  intro he
  have hdiv := Int.emod_add_mul_ediv d q
  rcases Int.lt_trichotomy (d/q) 0 with hn | hz | hp
  · have h1 : d/q ≤ -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hq)
    rw [Int.mul_neg_one] at hm
    omega
  · rw [hz, Int.mul_zero] at hdiv
    omega
  · have h1 : 1 ≤ d/q := by omega
    have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hq)
    rw [Int.mul_one] at hm
    omega

/-- A zero-residue represented sum having a nonzero bounded displacement
    necessarily creates a false positive, if the support has isolated 0. -/
theorem gap_false_positive (R : Int → Prop) (q D l n y d : Int)
    (hq : 0 < q) (hD : D < q) (ha : -D ≤ d) (hb : d ≤ D) (hne : d ≠ 0)
    (hy : y % q = 0) (hl : l+D ≤ y) (hn : y < n-D)
    (hisol : ∀ e : Int, -D ≤ e → e ≤ D → e ≠ 0 → ¬ R (e%q)) :
    l ≤ y+d ∧ y+d < n ∧ (y+d)%q ≠ 0 ∧ ¬ R ((y+d)%q) := by
  have hm : (y+d)%q = d%q := by
    rw [Int.add_emod, hy, Int.zero_add, Int.emod_emod]
  refine ⟨by omega,by omega,?_,?_⟩ <;> rw [hm]
  · exact small_mod_nonzero d q D hq hD ha hb hne
  · exact hisol d ha hb hne

/-- Each AP of length L and step h can add at most L*p + (2L-1)
    new sums to the earlier universe (p elements), bounded here by a
    slightly larger expression. -/
theorem block_sum_cost (L h p : Nat) (hL : 1 ≤ L) (hp : p+2 ≤ h) :
    L*p+2*L ≤ (L-1)*h+p+2 := by
  have hm := Nat.mul_le_mul_left (L-1) hp
  have h1 : L = (L-1)+1 := by omega
  have he : L*p+2*L = (L-1)*(p+2)+p+2 := by
    calc
      L*p+2*L = L*(p+2) := by rw [Nat.mul_add, Nat.mul_comm L 2]
      _ = ((L-1)+1)*(p+2) := congrArg (fun z : Nat => z*(p+2)) h1
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]; omega
  rw [he]
  omega

/-- Cardinality of a nonempty integer progression is at most width+1. -/
theorem length_le_width (L h : Nat) (hL : 1 ≤ L) (hh : 1 ≤ h) :
    L ≤ (L-1)*h+1 := by
  have hm := Nat.mul_le_mul_left (L-1) hh
  rw [Nat.mul_one] at hm
  omega

/-- Summing individual stage cardinality bounds introduces at most the
    number of stages times the common budget. -/
theorem aggregate_budget (ps : List (Nat × Nat)) (B : Nat)
    (hp : ∀ p ∈ ps, p.1 ≤ p.2+B) :
    (ps.map Prod.fst).sum ≤ (ps.map Prod.snd).sum+ps.length*B := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hxy := hp p (by simp)
    have hi := ih (fun q hq => hp q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [Nat.add_mul, Nat.one_mul]
    omega

/-- Future progressions with h>D admit no nonzero difference of size ≤D
    within that block. -/
theorem no_small_within (a h j k D : Nat) (hh : D < h) (hjk : j < k) :
    a+j*h+D < a+k*h := by
  have hs : j+1 ≤ k := by omega
  have hm := Nat.mul_le_mul_right h hs
  rw [Nat.add_mul, Nat.one_mul] at hm
  omega

/-- A sufficiently separated future block cannot contribute a small
    difference with any earlier point. -/
theorem no_small_cross (a h j b M D : Nat) (ha : M+D < a) (hb : b ≤ M) :
    b+D < a+j*h := by omega

/-- Exact AP sum support: every pair of indices produces an index less
    than 2L-1, which supplies the self-block cardinality estimate. -/
theorem self_sum_index (a h L j k : Nat) (hj : j < L) (hk : k < L) :
    j+k < 2*L-1 ∧ (a+j*h)+(a+k*h) = 2*a+(j+k)*h := by
  constructor
  · omega
  · rw [Nat.add_mul]; omega

end SumsetWitness95
#print axioms SumsetWitness95.tile
#print axioms SumsetWitness95.tile_count
#print axioms SumsetWitness95.tile_overshoot
#print axioms SumsetWitness95.small_mod_nonzero
#print axioms SumsetWitness95.gap_false_positive
#print axioms SumsetWitness95.block_sum_cost
#print axioms SumsetWitness95.length_le_width
#print axioms SumsetWitness95.aggregate_budget
#print axioms SumsetWitness95.no_small_within
#print axioms SumsetWitness95.no_small_cross
#print axioms SumsetWitness95.self_sum_index
