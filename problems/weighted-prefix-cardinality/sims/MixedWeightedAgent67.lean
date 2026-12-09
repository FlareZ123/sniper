import Std

namespace MixedWeightedAgent67

def geom (birth demand : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => 3 * geom birth demand n + birth n - demand (n+1)
def ordinary (birth demand : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => ordinary birth demand n + birth n - demand (n+1)
def stock (birth demand : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => stock birth demand n + geom birth demand n

theorem geom_ordinary (birth demand : Nat → Int) (n : Nat) :
    geom birth demand n = ordinary birth demand n + 2 * stock birth demand n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [geom, ordinary, stock]; omega

theorem stock_nonneg (birth demand : Nat → Int) (n : Nat)
    (h : ∀ j < n, 0 ≤ geom birth demand j) : 0 ≤ stock birth demand n := by
  induction n with
  | zero => simp [stock]
  | succ n ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hn := h n (by omega)
    simp only [stock]; omega

theorem stock_positive (birth demand : Nat → Int) (n j : Nat)
    (hj : j < n) (hp : 0 < geom birth demand j)
    (h : ∀ i < n, 0 ≤ geom birth demand i) : 0 < stock birth demand n := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hn := h n (by omega)
    simp only [stock]
    by_cases he : j = n
    · subst j
      have hprev := stock_nonneg birth demand n (fun i hi => h i (by omega))
      omega
    · have hprev := ih (by omega) (fun i hi => h i (by omega))
      omega

theorem bounded_deficit (birth demand : Nat → Int)
    (hdef : ∀ n, -2 ≤ ordinary birth demand n)
    (hlead : ∀ n, (∀ j ≤ n, geom birth demand j = 0) → birth n - demand (n+1) ≥ 0) :
    ∀ n, 0 ≤ geom birth demand n := by
  have all_nonneg : ∀ n j, j ≤ n → 0 ≤ geom birth demand j := by
    intro n
    induction n with
    | zero =>
      intro j hj
      have he : j = 0 := by omega
      subst j
      simp [geom]
    | succ n ih =>
      intro j hj
      by_cases hjn : j ≤ n
      · exact ih j hjn
      have he : j = n+1 := by omega
      subst j
      by_cases hz : ∀ j ≤ n, geom birth demand j = 0
      · have hb := hlead n hz
        have hn := hz n (by omega)
        simp only [geom]; omega
      · have he : ∃ j ≤ n, geom birth demand j ≠ 0 := by
          classical
          apply Classical.byContradiction
          intro hno
          apply hz
          intro i hi
          apply Classical.byContradiction
          intro hne
          exact hno ⟨i,hi,hne⟩
        obtain ⟨j,hj,hne⟩ := he
        have hn : ∀ i < n+1, 0 ≤ geom birth demand i := fun i hi => ih i (by omega)
        have hp : 0 < geom birth demand j := by have := hn j (by omega); omega
        have hs := stock_positive birth demand (n+1) j (by omega) hp hn
        have hd := hdef (n+1)
        have hr := geom_ordinary birth demand (n+1)
        omega
  intro n
  exact all_nonneg n n (by omega)

theorem rank_two_step (oldActual oldVirtual born taken want r1 mass r2 q2 H : Int)
    (hp : oldVirtual ≤ oldActual)
    (ha : r2 = oldActual + born - taken)
    (hv : q2 = oldVirtual + born - want)
    (hm : mass = 2*r1 + 4*q2 + 8*H)
    (hH : 0 ≤ H)
    (hg : taken ≤ want ∨ mass = 2*r1 + 4*r2) : q2 ≤ r2 := by
  rcases hg with h | h <;> omega

theorem rank_two_three_step (oldActual oldVirtual r2old q2old born taken want
    r1 mass actual virtual H q2 q3 : Int)
    (hp : oldVirtual ≤ oldActual) (h2 : q2old ≤ r2old)
    (ha : actual = oldActual + 4*born + 8*r2old - taken)
    (hv : virtual = oldVirtual + 4*born + 8*q2old - want)
    (hv' : virtual = 4*q2 + 8*q3)
    (hm : mass = 2*r1 + 4*q2 + 8*H)
    (hH : q3 ≤ H)
    (hg : taken ≤ want ∨ mass = 2*r1 + actual) : virtual ≤ actual := by
  rcases hg with h | h <;> omega

theorem negative_capacity (r1 actual2 virtual2 cap used wanted t mass H : Int)
    (ha : actual2 = cap-used) (hv : virtual2 = cap-wanted)
    (hm : mass = 2*r1 + 4*virtual2 + 8*H)
    (hl : 2*r1 + 4*actual2 ≤ mass) (hn : H < 0) :
    t < used + (t-wanted) := by omega

abbrev Word := List Bool

def marker (t : Nat) : Word := true :: List.replicate t false
def twoRow (s d : Nat) : Word := (true :: List.replicate s false) ++ (true :: List.replicate d false)

theorem two_row_prefix (s d e : Nat) (h : d ≤ e) : twoRow s d <+: twoRow s e := by
  refine ⟨List.replicate (e-d) false, ?_⟩
  simp only [twoRow, List.cons_append, List.append_assoc, List.replicate_append_replicate]
  rw [Nat.add_sub_of_le h]

theorem marker_prefix (t s d : Nat) (h : t ≤ s) : marker t <+: twoRow s d := by
  refine ⟨List.replicate (s-t) false ++ (true :: List.replicate d false), ?_⟩
  simp only [marker, twoRow, List.cons_append, ← List.append_assoc, List.replicate_append_replicate]
  rw [Nat.add_sub_of_le h]

def incomparable (u v : Word) : Prop := ¬ u <+: v ∧ ¬ v <+: u

theorem row_bound (t : Nat) (rs : List (Nat × Nat))
    (hp : (marker t :: rs.map (fun p => twoRow p.1 p.2)).Pairwise incomparable) :
    rs.length ≤ t := by
  have h := List.pairwise_cons.mp hp
  have hn : (rs.map Prod.fst).Nodup := by
    apply List.pairwise_map.mpr
    apply (List.pairwise_map.mp h.2).imp
    intro a b hab he
    have hl : a.2 ≤ b.2 ∨ b.2 ≤ a.2 := by omega
    rcases hl with h1 | h2
    · apply hab.1
      rw [he]
      exact two_row_prefix _ _ _ h1
    · apply hab.2
      rw [he]
      exact two_row_prefix _ _ _ h2
  have hs : rs.map Prod.fst ⊆ List.range t := by
    intro s hmem
    obtain ⟨p,hp',he⟩ := List.mem_map.mp hmem
    apply List.mem_range.mpr
    apply Nat.lt_of_not_ge
    intro ht
    have hpre : marker t <+: twoRow p.1 p.2 := marker_prefix t p.1 p.2 (by omega)
    exact (h.1 _ (List.mem_map.mpr ⟨p,hp',rfl⟩)).1 hpre
  have hb := List.Nodup.length_le_of_subset hn hs
  simpa using hb

#print axioms geom_ordinary
#print axioms bounded_deficit
#print axioms rank_two_step
#print axioms rank_two_three_step
#print axioms negative_capacity
#print axioms row_bound
end MixedWeightedAgent67
