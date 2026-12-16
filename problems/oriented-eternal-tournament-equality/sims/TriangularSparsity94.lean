import Std

namespace TriangularSparsity94

-- All coordinates below are lifted integers. A triangle with lower bounds
-- (a,b,c) in the plane x+y+z=0 has capacity 1-a-b-c.
def pos (x : Int) : Int := max 0 x

def P (a b c : Int) : Int := pos a + pos b + pos c

def N (a b c : Int) : Int := P (-a) (-b) (-c)

def K (s a b c : Int) : Int := s - P a b c

theorem pos_sub_neg (x : Int) : pos x - pos (-x) = x := by
  unfold pos
  omega

theorem P_sub_N (a b c : Int) : P a b c - N a b c = a+b+c := by
  unfold N P
  have h1 := pos_sub_neg a
  have h2 := pos_sub_neg b
  have h3 := pos_sub_neg c
  omega

theorem K_dual (s t a b c : Int) (h : a+b+c = s-t) :
    K s a b c = t - N a b c := by
  have hp := P_sub_N a b c
  unfold K
  omega

theorem pos_nonneg (x : Int) : 0 ≤ pos x := by
  unfold pos
  omega

theorem pos_ge (x : Int) : x ≤ pos x := by
  unfold pos
  omega

theorem P_ge1 (a b c : Int) : a ≤ P a b c := by
  have := pos_ge a
  have := pos_nonneg b
  have := pos_nonneg c
  unfold P
  omega

theorem P_ge2 (a b c : Int) : b ≤ P a b c := by
  have := pos_nonneg a
  have := pos_ge b
  have := pos_nonneg c
  unfold P
  omega

theorem P_ge3 (a b c : Int) : c ≤ P a b c := by
  have := pos_nonneg a
  have := pos_nonneg b
  have := pos_ge c
  unfold P
  omega

theorem overlap_pair (s t a b c x y z g : Int) (h : a+b+c = s-t)
    (hl : x=g ∨ y=g ∨ z=g ∨ x= -g ∨ y= -g ∨ z= -g)
    (hs : x+y+z=0) :
    K s a b c + K s (a+x) (b+y) (c+z) ≤ s+t-g := by
  have h0 := K_dual s t a b c h
  have h1 := K_dual s t (a+x) (b+y) (c+z) (by omega)
  have p1 := P_ge1 a b c
  have p2 := P_ge2 a b c
  have p3 := P_ge3 a b c
  have q1 := P_ge1 (a+x) (b+y) (c+z)
  have q2 := P_ge2 (a+x) (b+y) (c+z)
  have q3 := P_ge3 (a+x) (b+y) (c+z)
  have n1 := P_ge1 (-a) (-b) (-c)
  have n2 := P_ge2 (-a) (-b) (-c)
  have n3 := P_ge3 (-a) (-b) (-c)
  have m1 := P_ge1 (-(a+x)) (-(b+y)) (-(c+z))
  have m2 := P_ge2 (-(a+x)) (-(b+y)) (-(c+z))
  have m3 := P_ge3 (-(a+x)) (-(b+y)) (-(c+z))
  unfold K N at *
  omega

-- Three intersections: the two possible elementary lattice cells.
theorem overlap_triple_A (s t a b c g : Int) (h : a+b+c=s-t)
    (hg : s ≤ g-1) :
    K s a b c + K s (a+1) (b-g) (c+g-1) +
      K s (a+g) (b+1-g) (c-1) ≤ s+t-g := by
  have := P_ge2 a b c
  have := P_ge3 (a+1) (b-g) (c+g-1)
  have := P_ge1 (a+g) (b+1-g) (c-1)
  unfold K
  omega

theorem overlap_triple_B (s t a b c g : Int) (h : a+b+c=s-t)
    (hg : t ≤ g-1) :
    K s a b c + K s (a+g-1) (b+1) (c-g) +
      K s (a+g) (b+1-g) (c-1) ≤ s+t-g := by
  rw [K_dual s t a b c h, K_dual s t (a+g-1) (b+1) (c-g) (by omega),
    K_dual s t (a+g) (b+1-g) (c-1) (by omega)]
  have := P_ge1 (-a) (-b) (-c)
  have := P_ge3 (-(a+g-1)) (-(b+1)) (-(c-g))
  have := P_ge2 (-(a+g)) (-(b+1-g)) (-(c-1))
  unfold N
  omega

-- Nonempty intersection forces its relative displacement into a bounded box.
theorem relative_bounds (s t a b c : Int) (h : a+b+c=s-t)
    (hk : 0 < K s a b c) :
    1-t ≤ a ∧ a ≤ s-1 ∧ 1-t ≤ b ∧ b ≤ s-1 ∧ 1-t ≤ c ∧ c ≤ s-1 := by
  have hd := K_dual s t a b c h
  have := P_ge1 a b c
  have := P_ge2 a b c
  have := P_ge3 a b c
  have := P_ge1 (-a) (-b) (-c)
  have := P_ge2 (-a) (-b) (-c)
  have := P_ge3 (-a) (-b) (-c)
  unfold K N at *
  omega

-- Lattice of the quotient map (a,b,c) ↦ g*a+b modulo g*(g-1)+1.
def lx (g i j : Int) := i+(g-1)*j
def ly (g i j : Int) := -g*i+j
def lz (g i j : Int) := (g-1)*i-g*j

theorem lattice_sum (g i j : Int) : lx g i j + ly g i j + lz g i j = 0 := by
  unfold lx ly lz
  grind

theorem lattice_coordinates (g a b c j : Int)
    (h : a+b+c=0) (hm : g*a+b=(g*(g-1)+1)*j) :
    ∃ i, a=lx g i j ∧ b=ly g i j ∧ c=lz g i j := by
  refine ⟨a-(g-1)*j, ?_, ?_, ?_⟩ <;> simp only [lx,ly,lz] <;> grind

theorem lattice_nonneg (g i j : Int) (hg : 2≤g) (hi : 0≤i) (hj : 0≤j)
    (hx : lx g i j ≤ 2*g-4) (hy : -2*g+4 ≤ ly g i j) : i≤1 ∧ j≤1 := by
  unfold lx ly at *
  have hj' : j≤1 := by
    by_cases h : j≤1
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 2≤j by omega) (show 0≤g-1 by omega)
      simp only [Int.mul_comm (g-1) 2] at hmul
      omega
  have hi' : i≤1 := by
    by_cases h : i≤1
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 2≤i by omega) (show 0≤g by omega)
      simp only [Int.mul_comm g 2, Int.neg_mul] at hmul hy
      omega
  exact ⟨hi',hj'⟩

theorem lattice_opposite (g i j : Int) (hg : 2≤g) (hi : 1≤i) (hj : j≤ -1) :
    2*g-1 ≤ lz g i j := by
  have h1 := Int.mul_le_mul_of_nonneg_left hi (show 0≤g-1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hj (show 0≤g by omega)
  simp only [Int.mul_one, Int.mul_neg] at h1 h2
  unfold lz
  omega

theorem lattice_neg_x (g i j : Int) : lx g (-i) (-j) = -lx g i j := by
  unfold lx
  simp [Int.mul_neg]
  omega
theorem lattice_neg_y (g i j : Int) : ly g (-i) (-j) = -ly g i j := by
  unfold ly
  simp [Int.mul_neg]
  omega
theorem lattice_neg_z (g i j : Int) : lz g (-i) (-j) = -lz g i j := by
  unfold lz
  simp [Int.mul_neg]
  omega

-- The only possible differences of two overlapping shifts in a box of
-- width <= 2g-4 are 0 and the six shortest nonzero lattice vectors.
theorem lattice_short (g i j : Int) (hg : 2≤g)
    (hx : -2*g+4 ≤ lx g i j ∧ lx g i j ≤ 2*g-4)
    (hy : -2*g+4 ≤ ly g i j ∧ ly g i j ≤ 2*g-4)
    (hz : -2*g+4 ≤ lz g i j ∧ lz g i j ≤ 2*g-4) :
    (i=0 ∧ j=0) ∨ (i=1 ∧ j=0) ∨ (i=0 ∧ j=1) ∨ (i=1 ∧ j=1) ∨
    (i= -1 ∧ j=0) ∨ (i=0 ∧ j= -1) ∨ (i= -1 ∧ j= -1) := by
  by_cases hi : 0≤i
  · by_cases hj : 0≤j
    · have h := lattice_nonneg g i j hg hi hj hx.2 hy.1
      omega
    · by_cases hi0 : i=0
      · have h := lattice_nonneg g (-i) (-j) hg (by omega) (by omega)
          (by rw [lattice_neg_x]; omega) (by rw [lattice_neg_y]; omega)
        omega
      · have h := lattice_opposite g i j hg (by omega) (by omega)
        omega
  · by_cases hj : j≤0
    · have h := lattice_nonneg g (-i) (-j) hg (by omega) (by omega)
        (by rw [lattice_neg_x]; omega) (by rw [lattice_neg_y]; omega)
      omega
    · have h := lattice_opposite g (-i) (-j) hg (by omega) (by omega)
      rw [lattice_neg_z] at h
      omega

theorem lattice_no_short_nonzero (g i j : Int) (hg : 3≤g)
    (hx : -g+1 ≤ lx g i j ∧ lx g i j ≤ g-1)
    (hy : -g+1 ≤ ly g i j ∧ ly g i j ≤ g-1)
    (hz : -g+1 ≤ lz g i j ∧ lz g i j ≤ g-1) : i=0 ∧ j=0 := by
  have h := lattice_short g i j (by omega) (by omega) (by omega) (by omega)
  rcases h with h | h | h | h | h | h | h
  · exact h
  all_goals
    obtain ⟨rfl,rfl⟩ := h
    simp [lx,ly,lz,Int.mul_neg] at hx hy hz
    omega

-- At most three overlapping shifts: coefficient ranges have width one,
-- and the two incomparable diagonal corners cannot coexist.
def shortCoeff (i j : Int) : Prop :=
  (i=0 ∧ j=0) ∨ (i=1 ∧ j=0) ∨ (i=0 ∧ j=1) ∨ (i=1 ∧ j=1) ∨
    (i= -1 ∧ j=0) ∨ (i=0 ∧ j= -1) ∨ (i= -1 ∧ j= -1)

theorem short_cell (a b c d : Int) (h1 : shortCoeff a b)
    (h2 : shortCoeff c d) (h3 : shortCoeff (a-c) (b-d))
    (h4 : a≠0 ∨ b≠0) (h5 : c≠0 ∨ d≠0) (h6 : a≠c ∨ b≠d) :
    let x := min 0 (min a c)
    let y := min 0 (min b d)
    (∀ i j, ((i=0 ∧ j=0) ∨ (i=a ∧ j=b) ∨ (i=c ∧ j=d)) →
      (i=x ∧ j=y) ∨ (i=x+1 ∧ j=y) ∨ (i=x+1 ∧ j=y+1)) ∨
    (∀ i j, ((i=0 ∧ j=0) ∨ (i=a ∧ j=b) ∨ (i=c ∧ j=d)) →
      (i=x ∧ j=y) ∨ (i=x ∧ j=y+1) ∨ (i=x+1 ∧ j=y+1)) := by
  unfold shortCoeff at h1 h2 h3
  rcases h1 with h1|h1|h1|h1|h1|h1|h1 <;>
    obtain ⟨rfl,rfl⟩ := h1 <;>
    rcases h2 with h2|h2|h2|h2|h2|h2|h2 <;>
    obtain ⟨rfl,rfl⟩ := h2 <;>
    simp at h3 h4 h5 h6 <;>
    dsimp <;>
    first | (left; intro i j hij; omega) | (right; intro i j hij; omega)

-- Arithmetic identity for the smallest lifted hull and the intersection.
theorem hull_intersection (a b c x y z : Int) :
    (1-a-b-c)+(1-x-y-z) =
      (1-min a x-min b y-min c z)+(1-max a x-max b y-max c z) := by omega

-- A pair of tight triangles implies their intersection is tight in the
-- single-component case; the hull count can always be bounded by its capacity.
theorem single_tight (s t h k nA nB nI nU : Int)
    (ha : nA=s) (hb : nB=t) (hcap : s+t=h+k)
    (hcount : nA+nB=nI+nU) (hu : nU≤h) (hi : nI≤k) : nI=k ∧ nU=h := by omega

-- The analogous saturation for several quotient overlap components.
theorem two_tight (s t g k l i j u : Int)
    (h : s+t=i+j+u) (h1 : i≤k) (h2 : j≤l) (hu : u≤g)
    (hcap : k+l≤s+t-g) : i=k ∧ j=l ∧ u=g := by omega

theorem three_tight (s t g k l m i j q u : Int)
    (h : s+t=i+j+q+u) (h1 : i≤k) (h2 : j≤l) (h3 : q≤m) (hu : u≤g)
    (hcap : k+l+m≤s+t-g) : i=k ∧ j=l ∧ q=m ∧ u=g := by omega

-- Orientation within one triangle is a partition by its decreased coordinate.
def forward (a b c : Int) : Prop :=
  (0≤a ∧ 0<b) ∨ (0<a ∧ 0≤c) ∨ (0<c ∧ 0≤b)

theorem forward_skew (a b c : Int) (h : a+b+c=0)
    (hn : a≠0 ∨ b≠0 ∨ c≠0) : forward a b c ↔ ¬ forward (-a) (-b) (-c) := by
  unfold forward
  omega

theorem sector_exclusive (a b c : Int) (h : a+b+c=0) :
    ¬ ((0≤a ∧ 0<b) ∧ (0<a ∧ 0≤c)) ∧
    ¬ ((0≤a ∧ 0<b) ∧ (0<c ∧ 0≤b)) ∧
    ¬ ((0<a ∧ 0≤c) ∧ (0<c ∧ 0≤b)) := by omega

-- In a simplex of capacity r the three outgoing sectors have total
-- capacity r-1: the key pigeonhole inequality for finding a defender.
theorem defender_count (r a b c x y z : Int) (h : a+b+c=r-1)
    (hx : x≤a) (hy : y≤b) (hz : z≤c) : x+y+z<r := by omega

-- A genuine closed family of exact single-guard placements. The following
-- generic theorem separates the exchange argument from lattice geometry.
def Closed (arc : Nat → Nat → Prop) (active : Nat → Prop) (g : Nat)
    (win : List Nat → Prop) : Prop :=
  ∀ C, win C → C.length = g ∧ C.Nodup ∧
    (∀ v ∈ C, active v) ∧
    (∀ a, active a → a ∉ C → ∃ v, v ∈ C ∧ arc v a ∧ win (a :: C.erase v))

-- Given a guard family whose only capacity violations after inserting an
-- unoccupied a are the tight sets containing a, it suffices to find a guard
-- in their common intersection with an arc into a.
def countIn (S : Nat → Bool) (C : List Nat) : Nat := (C.filter S).length

theorem count_erase (S : Nat → Bool) (C : List Nat) (v : Nat)
    (hv : v ∈ C) : countIn S C = countIn S (C.erase v) + (if S v then 1 else 0) := by
  induction C with
  | nil => simp at hv
  | cons b C ih =>
    by_cases he : b=v
    · subst b
      simp [countIn, List.filter_cons]
      split <;> simp
    · have hv' : v ∈ C := by
        rcases List.mem_cons.mp hv with h | h
        · exact False.elim (he h.symm)
        · exact h
      have hi := ih hv'
      simp only [countIn, List.erase_cons, beq_iff_eq, he, ite_false, List.filter_cons] at *
      split <;> simp_all <;> omega

theorem count_move (S : Nat → Bool) (C : List Nat) (a v : Nat)
    (hv : v ∈ C) :
    countIn S (a :: C.erase v) + (if S v then 1 else 0) =
      countIn S C + (if S a then 1 else 0) := by
  have he := count_erase S C v hv
  simp only [countIn, List.filter_cons] at *
  split <;> simp_all <;> omega

def Sparse (triangle : (Nat → Bool) → Prop) (cap : (Nat → Bool) → Nat)
    (C : List Nat) : Prop := ∀ S, triangle S → countIn S C ≤ cap S

def Tight (triangle : (Nat → Bool) → Prop) (cap : (Nat → Bool) → Nat)
    (C : List Nat) (a : Nat) (S : Nat → Bool) : Prop :=
  triangle S ∧ S a = true ∧ countIn S C = cap S

theorem sparse_move {triangle cap C a v} (hC : Sparse triangle cap C) (hv : v ∈ C)
    (ht : ∀ S, Tight triangle cap C a S → S v = true) :
    Sparse triangle cap (a :: C.erase v) := by
  intro S hs
  have hbound := hC S hs
  have hm := count_move S C a v hv
  by_cases ha : S a = true
  · by_cases hb : countIn S C = cap S
    · have h := ht S ⟨hs,ha,hb⟩
      simp [ha,h] at hm
      omega
    · simp [ha] at hm
      split at hm <;> omega
  · simp [ha] at hm
    split at hm <;> omega

theorem minimum_nat (P : Nat → Prop) (hex : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n≤m := by
  classical
  obtain ⟨n,hn⟩ := hex
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ m, m<n ∧ P m
    · obtain ⟨m,hm,hpm⟩ := h
      exact ih m hm hpm
    · refine ⟨n,hn,?_⟩
      intro m hpm
      by_cases hmn : n≤m
      · exact hmn
      · exact False.elim (h ⟨m,by omega,hpm⟩)

-- If the intersection component through a is tight and is a strictly
-- smaller triangle unless the first is contained in the second, the minimum
-- tight triangle through a is contained in ALL tight triangles through a.
theorem smallest_tight {triangle cap C a}
    (hinter : ∀ S T, Tight triangle cap C a S → Tight triangle cap C a T →
      (∀ x, S x = true → T x = true) ∨ ∃ U, Tight triangle cap C a U ∧ cap U < cap S)
    (hex : ∃ S, Tight triangle cap C a S) :
    ∃ S, Tight triangle cap C a S ∧
      ∀ T, Tight triangle cap C a T → ∀ x, S x = true → T x = true := by
  obtain ⟨S,hS⟩ := hex
  obtain ⟨n,⟨U,hU,hu⟩,hmin⟩ := minimum_nat
    (fun n => ∃ T, Tight triangle cap C a T ∧ cap T = n) ⟨cap S,S,hS,rfl⟩
  refine ⟨U,hU,?_⟩
  intro T hT
  rcases hinter U T hU hT with h | ⟨W,hW,hw⟩
  · exact h
  · have hh := hmin (cap W) ⟨W,hW,rfl⟩
    omega

-- Complete exchange theorem for exact placements, assuming the geometric
-- local conditions proved for triangular lattice quotients in the manuscript.
-- No choice of a particular guard is built into the statement.
theorem closed_sparse (arc : Nat → Nat → Prop) (active : Nat → Prop) (g : Nat)
    (triangle : (Nat → Bool) → Prop) (cap : (Nat → Bool) → Nat)
    (hinter : ∀ C a, Sparse triangle cap C → C.length=g → C.Nodup →
      (∀ S T, Tight triangle cap C a S → Tight triangle cap C a T →
        (∀ x, S x=true → T x=true) ∨ ∃ U, Tight triangle cap C a U ∧ cap U<cap S))
    (htight : ∀ C a S, Sparse triangle cap C → C.length=g → C.Nodup → a∉C →
      Tight triangle cap C a S → ∃ v, v∈C ∧ S v=true ∧ arc v a)
    (hfree : ∀ C a, Sparse triangle cap C → C.length=g → C.Nodup → a∉C →
      active a → ∃ v, v∈C ∧ arc v a) :
    Closed arc active g (fun C => C.length=g ∧ C.Nodup ∧
      (∀ v∈C, active v) ∧ Sparse triangle cap C) := by
  intro C hC
  obtain ⟨hl,hn,hact,hs⟩ := hC
  refine ⟨hl,hn,hact,?_⟩
  intro a ha han
  classical
  have hreply : ∃ v, v∈C ∧ arc v a ∧ ∀ T, Tight triangle cap C a T → T v=true := by
    by_cases h : ∃ S, Tight triangle cap C a S
    · obtain ⟨S,hS,hsub⟩ := smallest_tight (hinter C a hs hl hn) h
      obtain ⟨v,hv,hsv,hva⟩ := htight C a S hs hl hn han hS
      exact ⟨v,hv,hva,fun T hT => hsub T hT v hsv⟩
    · obtain ⟨v,hv,hva⟩ := hfree C a hs hl hn han ha
      exact ⟨v,hv,hva,fun T hT => False.elim (h ⟨T,hT⟩)⟩
  obtain ⟨v,hv,hva,hvT⟩ := hreply
  refine ⟨v,hv,hva,?_,?_,?_,sparse_move hs hv hvT⟩
  · have he := List.length_erase_of_mem hv
    have hp : C.length>0 := by cases C with
      | nil => simp at hv
      | cons x xs => simp
    simp only [List.length_cons]
    omega
  · apply List.nodup_cons.mpr
    exact ⟨fun h => han (List.mem_of_mem_erase h),hn.erase v⟩
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact ha
    · exact hact x (List.mem_of_mem_erase hx)

#print axioms K_dual
#print axioms overlap_pair
#print axioms overlap_triple_A
#print axioms overlap_triple_B
#print axioms relative_bounds
#print axioms lattice_coordinates
#print axioms lattice_short
#print axioms lattice_no_short_nonzero
#print axioms short_cell
#print axioms hull_intersection
#print axioms single_tight
#print axioms two_tight
#print axioms three_tight
#print axioms forward_skew
#print axioms sector_exclusive
#print axioms defender_count
#print axioms count_move
#print axioms smallest_tight
#print axioms closed_sparse

end TriangularSparsity94
