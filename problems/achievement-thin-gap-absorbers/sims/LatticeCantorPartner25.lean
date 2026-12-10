import Std

namespace LatticeCantorPartner25

-- The block consists of k copies of 2 and one copy of 3, in units of h.
def Has23 (k n : Nat) : Prop := ∃ j ≤ k, n = 2*j ∨ n = 2*j+3

def subsetSums : List Nat → List Nat
  | [] => [0]
  | a :: as => subsetSums as ++ (subsetSums as).map (fun x => a + x)

theorem twos_exact (k n : Nat) :
    n ∈ subsetSums (List.replicate k 2) ↔ ∃ j ≤ k, n = 2*j := by
  induction k generalizing n with
  | zero => simp [subsetSums]
  | succ k ih =>
    rw [List.replicate_succ, subsetSums, List.mem_append, List.mem_map]
    constructor
    · intro h
      rcases h with h | ⟨v,hv,heq⟩
      · obtain ⟨j,hj,h⟩ := (ih n).mp h
        exact ⟨j,by omega,h⟩
      · obtain ⟨j,hj,h⟩ := (ih v).mp hv
        exact ⟨j+1,by omega,by omega⟩
    · rintro ⟨j,hj,rfl⟩
      cases j with
      | zero => exact Or.inl ((ih 0).mpr ⟨0,by omega,by omega⟩)
      | succ j =>
        exact Or.inr ⟨2*j,(ih (2*j)).mpr ⟨j,by omega,rfl⟩,by omega⟩

theorem block23_exact (k n : Nat) :
    n ∈ subsetSums (3 :: List.replicate k 2) ↔ Has23 k n := by
  rw [subsetSums, List.mem_append, List.mem_map, twos_exact]
  constructor
  · intro h
    rcases h with ⟨j,hj,h⟩ | ⟨v,hv,heq⟩
    · exact ⟨j,hj,Or.inl h⟩
    · obtain ⟨j,hj,h⟩ := (twos_exact k v).mp hv
      exact ⟨j,hj,Or.inr (by omega)⟩
  · rintro ⟨j,hj,h⟩
    rcases h with h|h
    · exact Or.inl ⟨j,hj,h⟩
    · exact Or.inr ⟨2*j,(twos_exact k (2*j)).mpr ⟨j,hj,rfl⟩,by omega⟩

theorem central23 (k n : Nat) (_hk : 1 ≤ k) (hn : 2 ≤ n)
    (hu : n ≤ 2*k+1) : n ∈ subsetSums (3 :: List.replicate k 2) := by
  apply (block23_exact k n).mpr
  by_cases h : n%2 = 0
  · exact ⟨n/2,by omega,Or.inl (by omega)⟩
  · exact ⟨(n-3)/2,by omega,Or.inr (by omega)⟩

-- If t-r is a strict positive suffix record, then every future principal
-- gap G is both less than t-r and at most r. Thus G < t/2.
theorem suffix_peak (t r G : Rat) (hG1 : G < t-r) (hG2 : G ≤ r) :
    2*G < t := by grind

-- The choice of h in [2t/3,3t/4] permits a partner-tail mass S strictly
-- between the future principal-gap peak and both current gap bounds;
-- r+S is strictly larger than h. The allowed interval is genuinely open.
theorem admissible_tail (t r G h : Rat) (hr : 0 < r) (ht : r < t)
    (hG1 : G < t-r) (hG2 : G ≤ r) (hG0 : 0 ≤ G)
    (hh1 : (2/3)*t ≤ h) (hh2 : h ≤ (3/4)*t) :
    ∃ S : Rat, G < S ∧ h < r+S ∧ S < t-r ∧ S < h ∧ 0 < S := by
  have hp := suffix_peak t r G hG1 hG2
  have ha : G < h := by grind
  have hb : h-r < t-r := by grind
  have hc : h-r < h := by grind
  by_cases hlo : G ≤ h-r
  · by_cases hhi : t-r ≤ h
    · refine ⟨((h-r)+(t-r))/2, ?_⟩
      grind
    · refine ⟨((h-r)+h)/2, ?_⟩
      grind
  · by_cases hhi : t-r ≤ h
    · refine ⟨(G+(t-r))/2, ?_⟩
      grind
    · refine ⟨(G+h)/2, ?_⟩
      grind

-- For any finite consecutive grid of spacing h, the residual interval of
-- width R>=h bridges all adjacent grid cells.
theorem grid_cover (n : Nat) (h R z : Rat) (_hh : 0 ≤ h) (hR : h ≤ R)
    (hz : 0 ≤ z ∧ z ≤ (n : Rat)*h+R) :
    ∃ k : Nat, k ≤ n ∧ 0 ≤ z-(k : Rat)*h ∧ z-(k : Rat)*h ≤ R := by
  induction n generalizing z with
  | zero =>
    refine ⟨0, by omega, ?_, ?_⟩ <;> grind
  | succ n ih =>
    have he : ((n+1 : Nat) : Rat)*h = (n : Rat)*h+h := by
      simp [Rat.natCast_add,Rat.add_mul]
    rw [he] at hz
    by_cases h0 : z ≤ (n : Rat)*h+R
    · obtain ⟨k,hk,hz1,hz2⟩ := ih z ⟨hz.1,h0⟩
      exact ⟨k,by omega,hz1,hz2⟩
    · refine ⟨n+1,by omega,?_,?_⟩ <;> rw [he] <;> grind

-- The central interval formed by a block and its successor has enough
-- span to bridge every prefix gap of the inherited sequence.
theorem interval_span (L G h η r M S : Rat)
    (hslack : 6*h ≤ L-G) (hη : η ≤ h) (hMass : L ≤ M+S) :
    G+r ≤ M+S+r-4*h-2*η := by grind

theorem endpoint_shrink (h η oldη : Rat) (hη : η ≤ h)
    (hsmall : 3*h ≤ oldη) : 2*h+η ≤ oldη := by grind

-- A finite inherited block has all term-vs-tail deficits bounded by
-- G+r, where r is the removed infinite tail after the block.
theorem finite_deficit (a R r G : Rat) (hg : a-(R+r) ≤ G) :
    a ≤ R+(G+r) := by grind

-- Exact interval step for the inherited block.
theorem interval_step (a R z : Rat) (_ha : 0 ≤ a) (hR : a ≤ R)
    (hz : 0 ≤ z ∧ z ≤ a+R) :
    (0 ≤ z ∧ z ≤ R) ∨ (0 ≤ z-a ∧ z-a ≤ R) := by grind

def Slow (l : List Rat) (R : Rat) : Prop :=
  match l with
  | [] => 0 ≤ R
  | a :: as => 0 ≤ a ∧ a ≤ as.sum+R ∧ Slow as R

def PrefixFits (l : List Rat) (R z : Rat) : Prop :=
  match l with
  | [] => 0 ≤ z ∧ z ≤ R
  | a :: as => PrefixFits as R z ∨ PrefixFits as R (z-a)

theorem finite_hull_cover (l : List Rat) (R z : Rat)
    (h : Slow l R) (hz : 0 ≤ z ∧ z ≤ l.sum+R) : PrefixFits l R z := by
  induction l generalizing z with
  | nil => simpa [PrefixFits,Rat.zero_add] using hz
  | cons a l ih =>
    have hs : z ≤ a+(l.sum+R) := by simpa [Rat.add_assoc] using hz.2
    rcases interval_step a (l.sum+R) z h.1 h.2.1 ⟨hz.1,hs⟩ with h0|h1
    · exact Or.inl (ih z h.2.2 h0)
    · exact Or.inr (ih (z-a) h.2.2 h1)

-- A prefix supported on a lattice of spacing h and a tail shorter than h
-- have genuine holes between lattice cells, including when atoms repeat.
theorem lattice_hole (m k : Nat) (h S x : Rat) (hh : 0 < h)
    (hl : (m : Rat)*h+S < x) (hu : x < ((m+1 : Nat) : Rat)*h) :
    ¬ ((k : Rat)*h ≤ x ∧ x ≤ (k : Rat)*h+S) := by
  intro hx
  by_cases hk : k ≤ m
  · have hc : (k : Rat) ≤ (m : Rat) := by exact_mod_cast hk
    have hm := Rat.mul_le_mul_of_nonneg_right hc (by grind : 0 ≤ h)
    grind
  · have hk' : m+1 ≤ k := by omega
    have hc : ((m+1 : Nat) : Rat) ≤ (k : Rat) := by exact_mod_cast hk'
    have hm := Rat.mul_le_mul_of_nonneg_right hc (by grind : 0 ≤ h)
    grind

-- Simultaneous joint-tail bridge, merged principal gap, and partner grid
-- gap; the proof uses the strict inequalities from the chosen mass range.
theorem simultaneous (t r h S η : Rat) (_hη : 0 < η)
    (h1 : h+2*η ≤ r+S) (h2 : S < t-r) (h3 : S < h) :
    h ≤ r+S-2*η ∧ r+S < t ∧ S < h := by grind

end LatticeCantorPartner25

#print axioms LatticeCantorPartner25.twos_exact
#print axioms LatticeCantorPartner25.block23_exact
#print axioms LatticeCantorPartner25.central23
#print axioms LatticeCantorPartner25.suffix_peak
#print axioms LatticeCantorPartner25.admissible_tail
#print axioms LatticeCantorPartner25.grid_cover
#print axioms LatticeCantorPartner25.interval_span
#print axioms LatticeCantorPartner25.endpoint_shrink
#print axioms LatticeCantorPartner25.finite_deficit
#print axioms LatticeCantorPartner25.interval_step
#print axioms LatticeCantorPartner25.finite_hull_cover
#print axioms LatticeCantorPartner25.lattice_hole
#print axioms LatticeCantorPartner25.simultaneous
