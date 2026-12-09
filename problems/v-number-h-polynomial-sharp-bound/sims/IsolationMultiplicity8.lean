import Std

/- Finite charging and scalar consequences of the truncated multiplicity
   argument and the color-block averaging theorem. The graph-to-array bridge
   and real asymptotics are analytic. All declarations are checked by Lean. -/
namespace IsolationMultiplicity8

def totalBad (bad : List (List Nat)) (x : Nat) : Nat :=
  (bad.map fun row => row.count x).sum

theorem sum_map_add {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_indicator (xs : List Nat) (a : Nat) :
    (xs.map fun x => if a = x then 1 else 0).sum = xs.count a := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.count_cons, ih]
    by_cases h : a = x
    · subst x; simp; omega
    · have h' : x ≠ a := Ne.symm h
      simp [h, h']

theorem nodup_count_le_one (xs : List Nat) (a : Nat) (h : xs.Nodup) :
    xs.count a ≤ 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hn, hd⟩ := List.nodup_cons.mp h
    rw [List.count_cons]
    by_cases hx : x = a
    · subst x
      have hz := List.count_eq_zero.mpr hn
      simp [hz]
    · have hle := ih hd
      simp [hx]; exact hle

theorem sum_map_zero {α : Type} (xs : List α) :
    (xs.map fun _ => (0 : Nat)).sum = 0 := by
  induction xs <;> simp_all

theorem row_count_bound (xs row : List Nat) (h : xs.Nodup) :
    (xs.map fun x => row.count x).sum ≤ row.length := by
  induction row with
  | nil => simp only [List.count_nil, List.length_nil, Nat.le_zero]; exact sum_map_zero xs
  | cons a row ih =>
    have he : (xs.map fun x => (a :: row).count x) =
        xs.map (fun x => row.count x + if a = x then 1 else 0) := by
      apply List.map_congr_left
      intro x _
      rw [List.count_cons]
      by_cases hx : a = x
      · subst x; simp
      · simp [hx]
    rw [he, sum_map_add, sum_indicator, List.length_cons]
    have hc := nodup_count_le_one xs a h
    omega

-- Each owner provides ONE assigned edge. Its r-element truncated neighbor
-- set contains the owner. After removing the owner, the row contains at
-- most r-1 entries. Counting over distinct vertices bounds all bad charges.
theorem total_bad_bound (xs : List Nat) (bad : List (List Nat)) (r : Nat)
    (hxs : xs.Nodup) (hrow : ∀ row ∈ bad, row.length ≤ r-1) :
    (xs.map (totalBad bad)).sum ≤ (r-1)*bad.length := by
  induction bad with
  | nil =>
    change (xs.map fun _ => (0 : Nat)).sum ≤ (r-1)*0
    rw [sum_map_zero]; omega
  | cons row bad ih =>
    have h1 := row_count_bound xs row hxs
    have h2 := hrow row (by simp)
    have h3 := ih (fun row hm => hrow row (by simp [hm]))
    have he : xs.map (totalBad (row :: bad)) =
        xs.map (fun x => row.count x + totalBad bad x) := by
      apply List.map_congr_left
      intro x _
      simp [totalBad]
    rw [he, sum_map_add, List.length_cons, Nat.mul_add]
    omega

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hn hn
    grind

theorem multiplicity_discriminant (r n d q : Int)
    (h : r*n ≤ q*(d-q+2)+(11*r-2)*d) :
    4*r*n ≤ (d+22*r-2)^2-(22*r-2)^2+4 := by
  have hs := sq_nonneg (2*q-(d+2))
  have he : (2*q-(d+2))*(2*q-(d+2)) + 4*(q*(d-q+2)+(11*r-2)*d) =
      (d+22*r-2)^2-(22*r-2)^2+4 := by grind
  grind

theorem weighted_multiplicity_discriminant (r n d k q L T f : Int)
    (hq : 0 ≤ q) (hT : 0 ≤ T) (hL : T ≤ L)
    (hf : (L-T)*d+2*T*k ≤ f)
    (h1 : r*n-(16*r-2)*d ≤ q*(d-q+2))
    (h2 : r*n-(16*r-2)*d ≤ 2*q*(k-q+1)) :
    4*L*(L+T)*(r*n-(16*r-2)*d) ≤ (f+2*L)^2 := by
  have hLT : 0 ≤ L-T := by omega
  have hsum : 0 ≤ L+T := by omega
  have a := Int.mul_le_mul_of_nonneg_left h1 hLT
  have b := Int.mul_le_mul_of_nonneg_left h2 hT
  have c := Int.mul_le_mul_of_nonneg_left hf hq
  have hcomb : L*(r*n-(16*r-2)*d) ≤ q*(f+2*L-(L+T)*q) := by grind
  have hs4 : 0 ≤ 4*(L+T) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hcomb hs4
  have hs := sq_nonneg (f+2*L-2*(L+T)*q)
  have he : (f+2*L-2*(L+T)*q)*(f+2*L-2*(L+T)*q) +
      (4*(L+T))*(q*(f+2*L-(L+T)*q)) = (f+2*L)^2 := by grind
  grind

-- Per greedy block: t+1 neighbors, l distinct colors in the full center
-- neighborhood; there is at least one missing color, even across earlier blocks.
theorem color_block (k t l : Int) (ht : 1 ≤ t) (hl : l ≤ k-1) :
    k-2 ≤ k-(t+1)+(k-l)*(t-1) := by
  have h := Int.mul_nonneg (show 0 ≤ k-l-1 by omega) (show 0 ≤ t-1 by omega)
  grind

theorem color_deficit (k n d D s m i : Int)
    (hk : 4 ≤ k) (hD : D ≤ d) (hs : 0 ≤ s)
    (hn : n = 2*m+i+D+2*s)
    (ha : 2*m+i+(k-2)*s ≤ k*d) :
    n+(k-4)*s ≤ (k+1)*d ∧ n ≤ (k+1)*d := by
  have h := Int.mul_nonneg (show 0 ≤ k-4 by omega) hs
  grind

theorem color_bound (k n v d : Int) (_hk : 4 ≤ k) (hn : 0 ≤ n)
    (hd : d = n-2*v) (h : n ≤ (k+1)*d) :
    2*(k+1)*v ≤ k*n ∧
    2*(k+3)*k*n ≤ 2*(k+1)*(k+2)*n := by
  constructor
  · have he : (k+1)*(n-2*v) = n+k*n-2*(k+1)*v := by grind
    rw [hd, he] at h
    omega
  · have he : 2*(k+1)*(k+2)*n = 2*(k+3)*k*n+4*n := by grind
    omega

-- Fractional colors are scaled by a common denominator T. The center
-- belongs to sets of total weight T, so absent-neighbor mass is >= T.
theorem fractional_color_deficit (L T n d D s m i : Int)
    (hT : 0 ≤ T) (hD : D ≤ d) (_hs : 0 ≤ s) (_hSD : s ≤ D)
    (hn : n = 2*m+i+D+2*s)
    (ha : T*(2*m+i)+(L-2*T)*s ≤ L*d) :
    T*n+(L-4*T)*s ≤ (L+T)*d := by
  have h := Int.mul_le_mul_of_nonneg_left hD hT
  have he : T*n+(L-4*T)*s = (T*(2*m+i)+(L-2*T)*s)+T*D := by
    rw [hn]; grind
  have he2 : (L+T)*d = L*d+T*d := by grind
  rw [he, he2]
  omega

theorem fractional_color_high (L T n d s : Int)
    (hL : 4*T ≤ L) (hs : 0 ≤ s)
    (h : T*n+(L-4*T)*s ≤ (L+T)*d) : T*n ≤ (L+T)*d := by
  have hh := Int.mul_nonneg (show 0 ≤ L-4*T by omega) hs
  omega

theorem fractional_color_low (L T n d D s : Int)
    (_hT : 0 ≤ T) (hL : L ≤ 4*T) (hs : s ≤ D) (hD : D ≤ d)
    (h : T*n+(L-4*T)*s ≤ (L+T)*d) : T*n ≤ 5*T*d := by
  have hh := Int.mul_le_mul_of_nonneg_left (show s ≤ d by omega)
    (show 0 ≤ 4*T-L by omega)
  grind

-- L/T is a fractional chromatic number, A/B is lambda>1,
-- f=2*B*F, M is the sum of residual loads minus core order.
-- Both color-capacities apply to the same core Q.
theorem exact_transfer_combine (L T A B d k Q M f : Int)
    (hL : 0 ≤ L) (hB : 0 ≤ B) (hAB : B ≤ A)
    (hF : (A-B)*d+2*B*k ≤ f)
    (h1 : 2*M*T ≤ L*(d-Q)) (h2 : M*T ≤ L*(k-Q)) :
    2*A*M*T+L*(A+B)*Q ≤ L*f := by
  have h := Int.mul_le_mul_of_nonneg_left hF hL
  have h1' := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ A-B by omega)
  have h2' := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ 2*B by omega)
  grind

-- If the retained nonzero dual weights have large scaled targets, rounding
-- each down or up by at most 1 has a uniform multiplicative error 1+1/H.
theorem relative_rounding (H a T w : Int)
    (hH : 0 ≤ H) (ha : H*T ≤ a) (hw : T*w ≤ a+T) :
    H*T*w ≤ (H+1)*a := by
  have h := Int.mul_le_mul_of_nonneg_left hw hH
  grind

#print axioms fractional_color_deficit
#print axioms fractional_color_high
#print axioms fractional_color_low
#print axioms exact_transfer_combine
#print axioms relative_rounding

-- Exact graph-level source definitions, for arbitrary vertex types.
-- An isolating set covers every edge by a closed neighborhood endpoint.
-- The edge-ideal combinatorial witness uses the OPEN neighborhood cover.
section GraphWitness
variable {V : Type} (adj : V → V → Prop)

def Independent (S : V → Prop) : Prop :=
  ∀ u v, S u → S v → ¬ adj u v

def OpenNbr (S : V → Prop) (v : V) : Prop :=
  ∃ u, S u ∧ adj u v

def ClosedNbr (S : V → Prop) (v : V) : Prop :=
  S v ∨ OpenNbr adj S v

def Isolating (S : V → Prop) : Prop :=
  ∀ u v, adj u v → ClosedNbr adj S u ∨ ClosedNbr adj S v

def OpenCover (S : V → Prop) : Prop :=
  ∀ u v, adj u v → OpenNbr adj S u ∨ OpenNbr adj S v

theorem isolating_iff_open_cover (sym : ∀ u v, adj u v → adj v u)
    (S : V → Prop) : Isolating adj S ↔ OpenCover adj S := by
  constructor
  · intro h u v huv
    rcases h u v huv with hu | hv
    · rcases hu with hs | hn
      · exact Or.inr ⟨u, hs, huv⟩
      · exact Or.inl hn
    · rcases hv with hs | hn
      · exact Or.inl ⟨v, hs, sym u v huv⟩
      · exact Or.inr hn
  · intro h u v huv
    rcases h u v huv with hu | hv
    · exact Or.inl (Or.inr hu)
    · exact Or.inr (Or.inr hv)

theorem closed_union_left (U T : V → Prop) (v : V)
    (h : ClosedNbr adj U v) : ClosedNbr adj (fun x => U x ∨ T x) v := by
  rcases h with hu | hn
  · exact Or.inl (Or.inl hu)
  · obtain ⟨u, hu, ha⟩ := hn
    exact Or.inr ⟨u, Or.inl hu, ha⟩

theorem closed_union_right (U T : V → Prop) (v : V)
    (h : ClosedNbr adj T v) : ClosedNbr adj (fun x => U x ∨ T x) v := by
  rcases h with hu | hn
  · exact Or.inl (Or.inr hu)
  · obtain ⟨u, hu, ha⟩ := hn
    exact Or.inr ⟨u, Or.inr hu, ha⟩

-- Residual isolation extension; the hypothesis restricts every T vertex
-- to the complement of the closed neighborhood of U, exactly as in the
-- greedy-block witnesses. This proves independence AND isolation.
theorem residual_extension (sym : ∀ u v, adj u v → adj v u)
    (U T : V → Prop) (hu : Independent adj U) (ht : Independent adj T)
    (hsub : ∀ x, T x → ¬ ClosedNbr adj U x)
    (hi : ∀ x y, adj x y → ¬ ClosedNbr adj U x → ¬ ClosedNbr adj U y →
      ClosedNbr adj T x ∨ ClosedNbr adj T y) :
    Independent adj (fun x => U x ∨ T x) ∧
      Isolating adj (fun x => U x ∨ T x) := by
  constructor
  · intro x y hx hy ha
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact hu x y hx hy ha
    · exact hsub y hy (Or.inr ⟨x, hx, ha⟩)
    · exact hsub x hx (Or.inr ⟨y, hy, sym x y ha⟩)
    · exact ht x y hx hy ha
  · intro x y ha
    classical
    by_cases hx : ClosedNbr adj U x
    · exact Or.inl (closed_union_left adj U T x hx)
    · by_cases hy : ClosedNbr adj U y
      · exact Or.inr (closed_union_left adj U T y hy)
      · rcases hi x y ha hx hy with tx | ty
        · exact Or.inl (closed_union_right adj U T x tx)
        · exact Or.inr (closed_union_right adj U T y ty)

-- An independent dominating set X and an independent dominating set Y
-- of G-X provide two disjoint independent isolating sets. Disjointness
-- and existence of maximal independent sets are separate finite facts.
theorem two_isolators (X Y : V → Prop)
    (hx : Independent adj X) (hy : Independent adj Y)
    (hdx : ∀ v, ClosedNbr adj X v)
    (hdy : ∀ v, ¬ X v → ClosedNbr adj Y v) :
    (Independent adj X ∧ Isolating adj X) ∧
      (Independent adj Y ∧ Isolating adj Y) := by
  refine ⟨⟨hx, ?_⟩, ⟨hy, ?_⟩⟩
  · intro u v _
    exact Or.inl (hdx u)
  · intro u v ha
    classical
    by_cases hu : X u
    · have hv : ¬ X v := fun hv => hx u v hu hv ha
      exact Or.inr (hdy v hv)
    · exact Or.inl (hdy u hu)
end GraphWitness

#print axioms isolating_iff_open_cover
#print axioms residual_extension
#print axioms two_isolators
#print axioms sum_map_add
#print axioms sum_indicator
#print axioms nodup_count_le_one
#print axioms row_count_bound
#print axioms total_bad_bound
#print axioms multiplicity_discriminant
#print axioms weighted_multiplicity_discriminant
#print axioms color_block
#print axioms color_deficit
#print axioms color_bound
end IsolationMultiplicity8
