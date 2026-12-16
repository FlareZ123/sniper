import SmoothTranslateIncidenceAgent84

namespace UnitBandAgent1
open SmoothTranslateIncidence (Point Line pairs count_le_one pairs_row_bound pairs_swap pairs_split)

/-- A line (A,B) represents y=(Ax+B)/d, with common positive denominator d. -/
def eval (l : Line) (x : Int) : Int := l.1*x+l.2
def gap (d : Int) (p : Point) (l : Line) : Int := eval l p.1-d*p.2
def below (d : Int) (p : Point) (l : Line) : Prop := 0 ≤ gap d p l
def near (d : Int) (p : Point) (l : Line) : Bool := decide (0 ≤ gap d p l ∧ gap d p l < d)
def prior (d : Int) (ls : List Line) (p : Point) (l : Line) : Bool :=
  ls.any (fun k => near d p k && decide (k.1 < l.1))
def lo (d : Int) (ls : List Line) (p : Point) (l : Line) : Bool := near d p l && !prior d ls p l
def hi (d : Int) (ls : List Line) (p : Point) (l : Line) : Bool := near d p l && prior d ls p l

/-- Distinct lines with the same slope must have intercept numerators separated by d. -/
def parallelSeparated (d : Int) (ls : List Line) : Prop :=
  ∀ l ∈ ls, ∀ k ∈ ls, l.1 = k.1 → l ≠ k → l.2+d ≤ k.2 ∨ k.2+d ≤ l.2

/-- Distinct slopes differ by at least 2 in unscaled coordinates. -/
def slopeSeparated (d : Int) (ls : List Line) : Prop :=
  ∀ l ∈ ls, ∀ k ∈ ls, k.1 < l.1 → k.1+2*d ≤ l.1

theorem near_spec {d : Int} {p : Point} {l : Line} (h : near d p l = true) :
    0 ≤ gap d p l ∧ gap d p l < d := of_decide_eq_true h

theorem near_same_slope {d : Int} {ls : List Line} {p : Point} {l k : Line}
    (hpar : parallelSeparated d ls) (hlmem : l ∈ ls) (hkmem : k ∈ ls)
    (hl : near d p l = true) (hk : near d p k = true) (ha : l.1 = k.1) : l = k := by
  by_cases heq : l = k
  · exact heq
  · have hl' := near_spec hl
    have hk' := near_spec hk
    rcases hpar l hlmem k hkmem ha heq with hs | hs <;>
      unfold gap eval at hl' hk' <;> rw [ha] at hl' <;> omega

theorem near_same_x {d : Int} {p q : Point} {l : Line} (hd : 0 < d)
    (hp : near d p l = true) (hq : near d q l = true) (hx : p.1 = q.1) : p = q := by
  have hp' := near_spec hp
  have hq' := near_spec hq
  unfold gap eval at hp' hq'
  rw [hx] at hp'
  have hy : p.2 = q.2 := by
    rcases Int.lt_trichotomy p.2 q.2 with h | h | h
    · have hdiff : 1 ≤ q.2-p.2 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hdiff (Int.le_of_lt hd)
      rw [Int.mul_one, Int.mul_sub] at hm
      omega
    · exact h
    · have hdiff : 1 ≤ p.2-q.2 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hdiff (Int.le_of_lt hd)
      rw [Int.mul_one, Int.mul_sub] at hm
      omega
  exact Prod.ext hx hy

/-- A larger-slope line charged at p has no later integer-lattice band point q
    in the rectangle, since the smaller-slope line would exclude q. -/
theorem no_right_band {d : Int} {p q : Point} {l k : Line} (hd : 0 < d)
    (hl : near d p l = true) (hk : near d p k = true)
    (hql : near d q l = true) (hqk : below d q k)
    (hsep : k.1+2*d ≤ l.1) (hx : p.1 ≤ q.1) : p = q := by
  by_cases heq : p.1 = q.1
  · exact near_same_x hd hl hql heq
  · have hl' := near_spec hl
    have hk' := near_spec hk
    have hq' := near_spec hql
    unfold below at hqk
    unfold gap eval at hl' hk' hq' hqk
    have hx' : 1 ≤ q.1-p.1 := by omega
    have hpos : 0 ≤ l.1-k.1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hx' hpos
    rw [Int.mul_one, Int.mul_sub, Int.sub_mul, Int.sub_mul] at hm
    omega

theorem lo_unique {d : Int} {ls : List Line} {p : Point} {l k : Line}
    (hpar : parallelSeparated d ls) (hlmem : l ∈ ls) (hkmem : k ∈ ls)
    (hl : lo d ls p l = true) (hk : lo d ls p k = true) : l = k := by
  have hl' := Bool.and_eq_true_iff.mp hl
  have hk' := Bool.and_eq_true_iff.mp hk
  rcases Int.lt_trichotomy l.1 k.1 with h | h | h
  · have hh : prior d ls p k = true := by
      unfold prior
      exact List.any_eq_true.mpr ⟨l, hlmem, Bool.and_eq_true_iff.mpr ⟨hl'.1, decide_eq_true h⟩⟩
    rw [hh] at hk'
    simp at hk'
  · exact near_same_slope hpar hlmem hkmem hl'.1 hk'.1 h
  · have hh : prior d ls p l = true := by
      unfold prior
      exact List.any_eq_true.mpr ⟨k, hkmem, Bool.and_eq_true_iff.mpr ⟨hk'.1, decide_eq_true h⟩⟩
    rw [hh] at hl'
    simp at hl'

theorem hi_unique {d : Int} {ps : List Point} {ls : List Line} {p q : Point} {l : Line}
    (hd : 0 < d) (hsep : slopeSeparated d ls)
    (hbelow : ∀ p ∈ ps, ∀ k ∈ ls, below d p k)
    (hlmem : l ∈ ls) (hp : p ∈ ps) (hq : q ∈ ps)
    (h1 : hi d ls p l = true) (h2 : hi d ls q l = true) : p = q := by
  have h1' := Bool.and_eq_true_iff.mp h1
  have h2' := Bool.and_eq_true_iff.mp h2
  rcases Int.le_total p.1 q.1 with h | h
  · obtain ⟨k, hkmem, hkk⟩ := List.any_eq_true.mp h1'.2
    have hk := Bool.and_eq_true_iff.mp hkk
    exact no_right_band hd h1'.1 hk.1 h2'.1 (hbelow q hq k hkmem) (hsep l hlmem k hkmem (of_decide_eq_true hk.2)) h
  · obtain ⟨k, hkmem, hkk⟩ := List.any_eq_true.mp h2'.2
    have hk := Bool.and_eq_true_iff.mp hkk
    exact (no_right_band hd h2'.1 hk.1 h1'.1 (hbelow p hp k hkmem) (hsep l hlmem k hkmem (of_decide_eq_true hk.2)) h).symm

/-- The non-arithmetic unit-band weight cap for a complete lower-halfplane rectangle. -/
theorem unit_band_weight_cap (d : Int) (ps : List Point) (ls : List Line)
    (hd : 0 < d) (hp : ps.Nodup) (hl : ls.Nodup)
    (hpar : parallelSeparated d ls) (hsep : slopeSeparated d ls)
    (hbelow : ∀ p ∈ ps, ∀ l ∈ ls, below d p l) :
    pairs ps ls (near d) ≤ ps.length + ls.length := by
  have hlo : pairs ps ls (lo d ls) ≤ ps.length := by
    apply pairs_row_bound
    intro p hp'
    exact count_le_one ls (lo d ls p) hl (fun l h1 k h2 h3 h4 => lo_unique hpar h1 h2 h3 h4)
  have hhi : pairs ps ls (hi d ls) ≤ ls.length := by
    rw [pairs_swap]
    apply pairs_row_bound
    intro l hl'
    exact count_le_one ps (fun p => hi d ls p l) hp (fun p h1 q h2 h3 h4 => hi_unique hd hsep hbelow hl' h1 h2 h3 h4)
  have hs : pairs ps ls (near d) = pairs ps ls (lo d ls) + pairs ps ls (hi d ls) := pairs_split ps ls (near d) (prior d ls)
  omega

/-- Every scaled line evaluation has exactly one integer ordinate in the half-open unit band. -/
theorem floor_band (n d : Int) (hd : 0 < d) : 0 ≤ n-d*(n/d) ∧ n-d*(n/d) < d := by
  have he := Int.emod_add_mul_ediv n d
  have hn := Int.emod_nonneg n (by omega : d ≠ 0)
  have hl := Int.emod_lt_of_pos n hd
  omega

/-- q real/rational slopes in [0,W) are represented by a common denominator d.
    Index each unit-band pair by (slope, intercept, abscissa). -/
def bandGridPair (d : Int) (q W : Nat) (a : Fin q → Int)
    (t : Fin q × Fin (W*q) × Fin q) : Point × Line :=
  let x := Int.ofNat t.2.2.val
  let l := (a t.1, d * Int.ofNat t.2.1.val)
  ((x, eval l x / d), l)

theorem band_grid_near (d : Int) (q W : Nat) (a : Fin q → Int)
    (hd : 0 < d) (t : Fin q × Fin (W*q) × Fin q) :
    near d (bandGridPair d q W a t).1 (bandGridPair d q W a t).2 = true := by
  apply decide_eq_true
  exact floor_band _ d hd

theorem band_grid_injective (d : Int) (q W : Nat) (a : Fin q → Int)
    (hd : 0 < d) (ha : Function.Injective a) : Function.Injective (bandGridPair d q W a) := by
  intro s t h
  have hs := congrArg (fun z : Point × Line => z.2.1) h
  have hb := congrArg (fun z : Point × Line => z.2.2) h
  have hx := congrArg (fun z : Point × Line => z.1.1) h
  dsimp [bandGridPair] at hs hb hx
  have hb' := Int.eq_of_mul_eq_mul_left (by omega : d ≠ 0) hb
  exact Prod.ext (ha hs) (Prod.ext (Fin.ext (by omega)) (Fin.ext (by omega)))

theorem band_grid_bounds (d : Int) (q W : Nat) (a : Fin q → Int)
    (hd : 0 < d) (ha : ∀ i, 0 ≤ a i ∧ a i < d * Int.ofNat W)
    (t : Fin q × Fin (W*q) × Fin q) :
    0 ≤ (bandGridPair d q W a t).1.2 ∧
      (bandGridPair d q W a t).1.2 < 2 * Int.ofNat (W*q) := by
  let x : Int := Int.ofNat t.2.2.val
  let b : Int := Int.ofNat t.2.1.val
  let A := a t.1
  have hx : 0 ≤ x := by dsimp [x]; omega
  have hxq : x ≤ Int.ofNat q := by dsimp [x]; have h := t.2.2.isLt; omega
  have hb : 0 ≤ b := by dsimp [b]; omega
  have hbq : b < Int.ofNat (W*q) := by dsimp [b]; have h := t.2.1.isLt; omega
  have hA : 0 ≤ A ∧ A < d * Int.ofNat W := ha t.1
  have hw : 0 ≤ d * Int.ofNat W := Int.mul_nonneg (Int.le_of_lt hd) (Int.natCast_nonneg W)
  have hm1 := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hA.2) hx
  have hm2 := Int.mul_le_mul_of_nonneg_left hxq hw
  have hm : A*x ≤ d*Int.ofNat (W*q) := by
    calc
      A*x ≤ (d * Int.ofNat W)*x := hm1
      _ ≤ (d * Int.ofNat W)*Int.ofNat q := hm2
      _ = d*Int.ofNat (W*q) := by rw [Int.mul_assoc]; exact congrArg (fun z : Int => d*z) (Int.ofNat_mul_ofNat W q)
  have hbm := Int.mul_lt_mul_of_pos_left hbq hd
  have hnum0 : 0 ≤ A*x+d*b := Int.add_nonneg (Int.mul_nonneg hA.1 hx) (Int.mul_nonneg (Int.le_of_lt hd) hb)
  have hnum : A*x+d*b < (2 * Int.ofNat (W*q))*d := by
    rw [Int.mul_comm (2 * Int.ofNat (W*q)) d, Int.mul_comm 2 (Int.ofNat (W*q)), ← Int.mul_assoc]
    omega
  change 0 ≤ (A*x+d*b)/d ∧ (A*x+d*b)/d < 2*Int.ofNat (W*q)
  exact ⟨Int.ediv_nonneg hnum0 (Int.le_of_lt hd), Int.ediv_lt_of_lt_mul hd hnum⟩

#print axioms band_grid_near
#print axioms band_grid_injective
#print axioms band_grid_bounds
#print axioms near_same_slope
#print axioms near_same_x
#print axioms no_right_band
#print axioms unit_band_weight_cap
#print axioms floor_band

end UnitBandAgent1
