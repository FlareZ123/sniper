import Std

set_option warningAsError true

namespace DualHexMetric44

/-- The three undirected edge directions of the triangular tiling. The edge
    IDs below encode the endpoints (a,b)--(a+1,b), (a,b)--(a,b+1),
    and (a+1,b)--(a,b+1), respectively. -/
inductive Dir where
  | h | v | d
  deriving DecidableEq, Repr

structure Edge where
  dir : Dir
  a : Int
  b : Int
  deriving DecidableEq, Repr

structure Face where
  up : Bool
  a : Int
  b : Int
  deriving DecidableEq, Repr

def U (a b : Int) : Face := ⟨true,a,b⟩
def D (a b : Int) : Face := ⟨false,a,b⟩

/-- U(a,b) has vertices (a,b),(a+1,b),(a,b+1);
    D(a,b) has vertices (a+1,b+1),(a+1,b),(a,b+1). -/
def edges (f : Face) : List Edge :=
  if f.up then [⟨.h,f.a,f.b⟩,⟨.v,f.a,f.b⟩,⟨.d,f.a,f.b⟩]
  else [⟨.h,f.a,f.b+1⟩,⟨.v,f.a+1,f.b⟩,⟨.d,f.a,f.b⟩]

abbrev Pt := Int × Int

def vertices (f : Face) : List Pt :=
  if f.up then [(f.a,f.b),(f.a+1,f.b),(f.a,f.b+1)]
  else [(f.a+1,f.b+1),(f.a+1,f.b),(f.a,f.b+1)]

def endpoints (e : Edge) : Pt × Pt :=
  match e.dir with
  | .h => ((e.a,e.b),(e.a+1,e.b))
  | .v => ((e.a,e.b),(e.a,e.b+1))
  | .d => ((e.a+1,e.b),(e.a,e.b+1))

def pairOf (e : Edge) (p q : Pt) : Prop := endpoints e = (p,q) ∨ endpoints e = (q,p)

/-- Edge IDs are not artificial adjacency labels: they represent exactly the
    unordered pairs of different vertices of each triangular face. -/
theorem edge_pair_iff (f : Face) (p q : Pt) :
    (p ≠ q ∧ p ∈ vertices f ∧ q ∈ vertices f) ↔
    ∃ e, e ∈ edges f ∧ pairOf e p q := by
  obtain ⟨t,a,b⟩ := f
  obtain ⟨x,y⟩ := p
  obtain ⟨u,v⟩ := q
  cases t <;> simp [vertices,edges,pairOf,endpoints] <;> constructor
  case false.mp =>
    rintro ⟨hne,hp,hq⟩
    rcases hp with hp|hp|hp <;> rcases hq with hq|hq|hq <;> omega
  case true.mp =>
    rintro ⟨hne,hp,hq⟩
    rcases hp with hp|hp|hp <;> rcases hq with hq|hq|hq <;> omega
  case false.mpr =>
    intro h
    rcases h with (h|h)|(h|h)|(h|h) <;> omega
  case true.mpr =>
    intro h
    rcases h with (h|h)|(h|h)|(h|h) <;> omega

/-- Distinct edge IDs cannot encode the same unordered pair. -/
theorem edge_pair_injective (e f : Edge) (p q : Pt)
    (he : pairOf e p q) (hf : pairOf f p q) : e=f := by
  obtain ⟨r,a,b⟩ := e
  obtain ⟨s,c,d⟩ := f
  obtain ⟨x,y⟩ := p
  obtain ⟨u,v⟩ := q
  cases r <;> cases s <;> simp [pairOf,endpoints] at he hf ⊢ <;> omega

/-- Actual dual adjacency: different triangular faces share an undirected edge. -/
def Adj (f g : Face) : Prop := f ≠ g ∧ ∃ e, e ∈ edges f ∧ e ∈ edges g

/-- The actual dual graph relation is equivalent to sharing two vertices. -/
theorem adj_iff_two_vertices (f g : Face) : Adj f g ↔
    f ≠ g ∧ ∃ p q : Pt, p ≠ q ∧ p ∈ vertices f ∧ q ∈ vertices f ∧
      p ∈ vertices g ∧ q ∈ vertices g := by
  constructor
  · rintro ⟨h,e,hf,hg⟩
    let p := (endpoints e).1
    let q := (endpoints e).2
    have hp : pairOf e p q := Or.inl (by simp [p,q])
    obtain ⟨hne,hp1,hq1⟩ := (edge_pair_iff f p q).mpr ⟨e,hf,hp⟩
    obtain ⟨_,hp2,hq2⟩ := (edge_pair_iff g p q).mpr ⟨e,hg,hp⟩
    exact ⟨h,p,q,hne,hp1,hq1,hp2,hq2⟩
  · rintro ⟨h,p,q,hne,hp1,hq1,hp2,hq2⟩
    obtain ⟨e,he,hpe⟩ := (edge_pair_iff f p q).mp ⟨hne,hp1,hq1⟩
    obtain ⟨e',he',hpe'⟩ := (edge_pair_iff g p q).mp ⟨hne,hp2,hq2⟩
    have heq := edge_pair_injective e e' p q hpe hpe'
    exact ⟨h,e,he,heq ▸ he'⟩

theorem adj_symm {f g : Face} (h : Adj f g) : Adj g f := by
  obtain ⟨hne,e,hf,hg⟩ := h
  exact ⟨Ne.symm hne,e,hg,hf⟩

theorem adj_U_D (a b c d : Int) :
    Adj (U a b) (D c d) ↔
    (c=a ∧ d=b) ∨ (c=a-1 ∧ d=b) ∨ (c=a ∧ d=b-1) := by
  simp [Adj, U, D, edges]
  omega

theorem not_adj_U_U (a b c d : Int) : ¬ Adj (U a b) (U c d) := by
  simp [Adj, U, edges]

theorem not_adj_D_D (a b c d : Int) : ¬ Adj (D a b) (D c d) := by
  simp [Adj, D, edges]

def gauge (a b : Int) : Int := max (max a (-a)) (max (max b (-b)) (max (a+b) (-(a+b))))

theorem gauge_le_iff (a b n : Int) : gauge a b ≤ n ↔
    a ≤ n ∧ -a ≤ n ∧ b ≤ n ∧ -b ≤ n ∧ a+b ≤ n ∧ -(a+b) ≤ n := by
  simp [gauge, Int.max_le]

theorem gauge_nonneg (a b : Int) : 0 ≤ gauge a b := by
  have h := (gauge_le_iff a b _).mp (Int.le_refl _)
  omega

theorem gauge_triangle (a b c d : Int) : gauge (a+c) (b+d) ≤ gauge a b + gauge c d := by
  have h := (gauge_le_iff a b _).mp (Int.le_refl _)
  have k := (gauge_le_iff c d _).mp (Int.le_refl _)
  apply (gauge_le_iff _ _ _).mpr
  omega

theorem gauge_zero_iff (a b : Int) : gauge a b = 0 ↔ a=0 ∧ b=0 := by
  constructor
  · intro h
    have hh := (gauge_le_iff a b 0).mp (by omega)
    omega
  · rintro ⟨rfl,rfl⟩
    decide

/-- Three times the developed barycenter coordinates in the triangular frame. -/
def center (f : Face) : Int × Int :=
  if f.up then (3*f.a+1, 3*f.b+1) else (3*f.a+2,3*f.b+2)

/-- The declared center is the sum of the three vertex vectors, hence three
    times the true barycenter in lattice coordinates. -/
theorem center_is_vertex_sum (f : Face) :
    center f = ((vertices f).map Prod.fst |>.sum, (vertices f).map Prod.snd |>.sum) := by
  obtain ⟨t,a,b⟩ := f
  cases t <;> simp [center,vertices] <;> omega

def disp (f g : Face) : Int × Int :=
  ((center g).1-(center f).1, (center g).2-(center f).2)

/-- Six times the H/2 gauge is used for integer-scaled centers: H=2*gauge
    in the unscaled coordinates, so 3*H = 2*gauge(disp). -/
def norm3 (f g : Face) : Int := 2*gauge (disp f g).1 (disp f g).2

theorem norm3_triangle (f g h : Face) : norm3 f h ≤ norm3 f g + norm3 g h := by
  have ht := gauge_triangle (disp f g).1 (disp f g).2 (disp g h).1 (disp g h).2
  simp only [disp] at ht
  simp only [norm3,disp]
  have h1 : (center g).1 - (center f).1 + ((center h).1 - (center g).1) = (center h).1 - (center f).1 := by omega
  have h2 : (center g).2 - (center f).2 + ((center h).2 - (center g).2) = (center h).2 - (center f).2 := by omega
  rw [h1,h2] at ht
  omega

theorem norm3_self (f : Face) : norm3 f f = 0 := by
  simp [norm3,disp,gauge]

theorem norm3_symm (f g : Face) : norm3 f g = norm3 g f := by
  unfold norm3 disp
  have h : ∀ a b : Int, gauge (-a) (-b) = gauge a b := by
    intro a b
    apply Int.le_antisymm
    · have h := (gauge_le_iff a b _).mp (Int.le_refl _)
      apply (gauge_le_iff _ _ _).mpr; omega
    · have h := (gauge_le_iff (-a) (-b) _).mp (Int.le_refl _)
      apply (gauge_le_iff _ _ _).mpr; omega
  have h1 : (center f).1-(center g).1 = -((center g).1-(center f).1) := by omega
  have h2 : (center f).2-(center g).2 = -((center g).2-(center f).2) := by omega
  rw [h1,h2,h]

theorem adj_norm3 {f g : Face} (h : Adj f g) : norm3 f g = 4 := by
  obtain ⟨t,a,b⟩ := f
  obtain ⟨s,c,d⟩ := g
  cases t <;> cases s
  · exact False.elim (not_adj_D_D a b c d h)
  · rw [norm3_symm]
    have h' := (adj_U_D c d a b).mp (adj_symm h)
    rcases h' with ⟨rfl,rfl⟩|⟨ha,rfl⟩|⟨rfl,hb⟩ <;>
      simp [norm3,disp,center,gauge, *] <;> omega
  · have h' := (adj_U_D a b c d).mp h
    rcases h' with ⟨rfl,rfl⟩|⟨hc,rfl⟩|⟨rfl,hd⟩ <;>
      simp [norm3,disp,center,gauge, *] <;> omega
  · exact False.elim (not_adj_U_U a b c d h)

/-- The two-step displacement in the actual edge-sharing dual tiling. -/
theorem two_adj_norm3 {f g h : Face} (e1 : Adj f g) (e2 : Adj g h) : norm3 f h ≤ 6 := by
  obtain ⟨t,a,b⟩ := f
  obtain ⟨s,c,d⟩ := g
  obtain ⟨r,x,y⟩ := h
  cases t <;> cases s <;> cases r
  · exact False.elim (not_adj_D_D a b c d e1)
  · exact False.elim (not_adj_D_D a b c d e1)
  · have h1 := (adj_U_D c d a b).mp (adj_symm e1)
    have h2 := (adj_U_D c d x y).mp e2
    rcases h1 with ⟨ha,hb⟩|⟨ha,hb⟩|⟨ha,hb⟩ <;>
      rcases h2 with ⟨hx,hy⟩|⟨hx,hy⟩|⟨hx,hy⟩ <;>
      simp only [norm3,disp,center, Bool.false_eq_true, ite_false] <;>
      unfold gauge <;> omega
  · exact False.elim (not_adj_U_U c d x y e2)
  · exact False.elim (not_adj_D_D c d x y e2)
  · have h1 := (adj_U_D a b c d).mp e1
    have h2 := (adj_U_D x y c d).mp (adj_symm e2)
    rcases h1 with ⟨hc,hd⟩|⟨hc,hd⟩|⟨hc,hd⟩ <;>
      rcases h2 with ⟨hx,hy⟩|⟨hx,hy⟩|⟨hx,hy⟩ <;>
      simp only [norm3,disp,center, ite_true] <;>
      unfold gauge <;> omega
  · exact False.elim (not_adj_U_U a b c d e1)
  · exact False.elim (not_adj_U_U a b c d e1)

/-- Edge-by-edge dual paths, not a path relation defined using the norm. -/
inductive Walk : Face → Face → Nat → Prop where
  | nil (f : Face) : Walk f f 0
  | cons {f g h : Face} {n : Nat} : Adj f g → Walk g h n → Walk f h (n+1)

theorem walk_append {f g h : Face} {m n : Nat} (w : Walk f g m) (z : Walk g h n) :
    Walk f h (m+n) := by
  induction w with
  | nil => simpa using z
  | @cons f g h m e w ih =>
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using Walk.cons e (ih z)

/-- All honeycomb paths satisfy the optimal paired-step norm bound, with
    an extra 1/3 for an odd number of graph edges. -/
theorem walk_norm_bound {f g : Face} {n : Nat} (w : Walk f g n) :
    norm3 f g ≤ 3*(n : Int) + ((n % 2 : Nat) : Int) := by
  match w with
  | .nil f => simp [norm3_self]
  | .cons e (.nil _) => simpa using (Int.le_of_eq (adj_norm3 e))
  | .cons e (.cons e' w') =>
    have ih := walk_norm_bound w'
    have h2 := two_adj_norm3 e e'
    rename_i g f mid n h
    have hh := norm3_triangle f h g
    omega

/-- A nonzero triangular-lattice direction. -/
def Step (x y : Int) : Prop :=
  (x=1 ∧ y=0) ∨ (x= -1 ∧ y=0) ∨ (x=0 ∧ y=1) ∨
  (x=0 ∧ y= -1) ∨ (x=1 ∧ y= -1) ∨ (x= -1 ∧ y=1)

theorem realize_step (a b x y : Int) (h : Step x y) :
    ∃ f, Adj (U a b) f ∧ Adj f (U (a+x) (b+y)) := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · refine ⟨D a b, (adj_U_D _ _ _ _).mpr (by omega), adj_symm ((adj_U_D _ _ _ _).mpr (by omega))⟩
  · refine ⟨D (a-1) b, (adj_U_D _ _ _ _).mpr (by omega), adj_symm ((adj_U_D _ _ _ _).mpr (by omega))⟩
  · refine ⟨D a b, (adj_U_D _ _ _ _).mpr (by omega), adj_symm ((adj_U_D _ _ _ _).mpr (by omega))⟩
  · refine ⟨D a (b-1), (adj_U_D _ _ _ _).mpr (by omega), adj_symm ((adj_U_D _ _ _ _).mpr (by omega))⟩
  · refine ⟨D a (b-1), (adj_U_D _ _ _ _).mpr (by omega), adj_symm ((adj_U_D _ _ _ _).mpr (by omega))⟩
  · refine ⟨D (a-1) b, (adj_U_D _ _ _ _).mpr (by omega), adj_symm ((adj_U_D _ _ _ _).mpr (by omega))⟩

theorem gauge_descent (a b : Int) (hn : 0 < gauge a b) :
    ∃ x y, Step x y ∧ gauge (a-x) (b-y) = gauge a b - 1 := by
  by_cases ha : 0 < a
  · by_cases hb : 0 ≤ b
    · refine ⟨1,0,by simp [Step],?_⟩
      unfold gauge
      omega
    · refine ⟨1,-1,by simp [Step],?_⟩
      unfold gauge
      omega
  · by_cases ha' : a < 0
    · by_cases hb : b ≤ 0
      · refine ⟨-1,0,by simp [Step],?_⟩
        unfold gauge
        omega
      · refine ⟨-1,1,by simp [Step],?_⟩
        unfold gauge
        omega
    · by_cases hb : b > 0
      · refine ⟨0,1,by simp [Step],?_⟩
        unfold gauge
        omega
      · refine ⟨0,-1,by simp [Step],?_⟩
        unfold gauge at hn ⊢
        omega

theorem gauge_scale3 (a b : Int) : gauge (3*a) (3*b) = 3*gauge a b := by
  unfold gauge
  omega

theorem norm3_U_U (a b c d : Int) : norm3 (U a b) (U c d) = 6*gauge (c-a) (d-b) := by
  have h1 : (3*c+1)-(3*a+1)=3*(c-a) := by omega
  have h2 : (3*d+1)-(3*b+1)=3*(d-b) := by omega
  simp [norm3,disp,center,U,h1,h2,gauge_scale3]
  omega

private theorem exact_U_walk_aux (n : Nat) : ∀ a b c d : Int,
    gauge (c-a) (d-b) = (n : Int) → Walk (U a b) (U c d) (2*n) := by
  induction n with
  | zero =>
    intro a b c d h
    have hh := (gauge_zero_iff (c-a) (d-b)).mp (by omega)
    have hc : c=a := by omega
    have hd : d=b := by omega
    subst c; subst d
    exact Walk.nil _
  | succ n ih =>
    intro a b c d h
    obtain ⟨x,y,hxy,heq⟩ := gauge_descent (c-a) (d-b) (by omega)
    obtain ⟨f,e,e'⟩ := realize_step a b x y hxy
    have h1 : c-(a+x)=(c-a)-x := by omega
    have h2 : d-(b+y)=(d-b)-y := by omega
    have w := ih (a+x) (b+y) c d (by rw [h1,h2,heq,h]; omega)
    have ww := Walk.cons e (Walk.cons e' w)
    simpa [Nat.mul_succ, Nat.add_assoc] using ww

/-- Full semantic metric theorem on the actual triangular-face dual graph:
    for every two same-type upward faces an optimal path exists, and no
    path of any length is shorter. -/
theorem exact_U_distance (a b c d : Int) :
    let n := (gauge (c-a) (d-b)).toNat
    Walk (U a b) (U c d) (2*n) ∧
      ∀ m : Nat, Walk (U a b) (U c d) m → 2*n ≤ m := by
  dsimp
  have h := gauge_nonneg (c-a) (d-b)
  have he := Int.toNat_of_nonneg h
  constructor
  · exact exact_U_walk_aux _ a b c d he.symm
  · intro m w
    have hb := walk_norm_bound w
    rw [norm3_U_U] at hb
    omega

/-- Four sign-quadrant formulas for the gauge. -/
theorem gauge_pp (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) : gauge a b = a+b := by
  unfold gauge; omega

theorem gauge_nn (a b : Int) (ha : a ≤ 0) (hb : b ≤ 0) : gauge a b = -a-b := by
  unfold gauge; omega

theorem gauge_pn (a b : Int) (ha : 0 ≤ a) (hb : b ≤ 0) : gauge a b = max a (-b) := by
  unfold gauge; omega

theorem gauge_np (a b : Int) (ha : a ≤ 0) (hb : 0 ≤ b) : gauge a b = max (-a) b := by
  unfold gauge; omega

def udMin (a b : Int) : Int := min (gauge a b) (min (gauge (a+1) b) (gauge a (b+1)))

theorem udMin_nonneg (a b : Int) : 0 ≤ udMin a b := by
  have h := gauge_nonneg a b
  have h1 := gauge_nonneg (a+1) b
  have h2 := gauge_nonneg a (b+1)
  unfold udMin
  omega

/-- The distance to the closest upward neighbor of a downward face has
    EXACT error 1/3 (in absolute value) relative to the H norm. -/
theorem ud_discrepancy (a b : Int) :
    let L := 6*udMin a b+3
    let H := 2*gauge (3*a+1) (3*b+1)
    L-H = 1 ∨ L-H = -1 := by
  dsimp
  unfold udMin
  by_cases ha : 0 ≤ a
  · by_cases hb : 0 ≤ b
    · rw [gauge_pp a b ha hb, gauge_pp (a+1) b (by omega) hb,
        gauge_pp a (b+1) ha (by omega), gauge_pp (3*a+1) (3*b+1) (by omega) (by omega)]
      omega
    · rw [gauge_pn a b ha (by omega), gauge_pn (a+1) b (by omega) (by omega),
        gauge_pn a (b+1) ha (by omega), gauge_pn (3*a+1) (3*b+1) (by omega) (by omega)]
      omega
  · by_cases hb : 0 ≤ b
    · rw [gauge_np a b (by omega) hb, gauge_np (a+1) b (by omega) hb,
        gauge_np a (b+1) (by omega) (by omega), gauge_np (3*a+1) (3*b+1) (by omega) (by omega)]
      omega
    · rw [gauge_nn a b (by omega) (by omega), gauge_nn (a+1) b (by omega) (by omega),
        gauge_nn a (b+1) (by omega) (by omega), gauge_nn (3*a+1) (3*b+1) (by omega) (by omega)]
      omega

theorem norm3_U_D (a b c d : Int) :
    norm3 (U a b) (D c d) = 2*gauge (3*(c-a)+1) (3*(d-b)+1) := by
  have h1 : (3*c+2)-(3*a+1) = 3*(c-a)+1 := by omega
  have h2 : (3*d+2)-(3*b+1) = 3*(d-b)+1 := by omega
  simp [norm3,disp,center,U,D,h1,h2]

private theorem ud_min_witness (a b : Int) :
    udMin a b = gauge a b ∨ udMin a b = gauge (a+1) b ∨ udMin a b = gauge a (b+1) := by
  unfold udMin
  omega

/-- The exact cross-type shortest path in the honeycomb graph, with
    an exact absolute discrepancy of one in tripled norm units. -/
theorem exact_U_D_distance (a b c d : Int) :
    let n := 2*(udMin (c-a) (d-b)).toNat+1
    Walk (U a b) (D c d) n ∧
      (∀ m : Nat, Walk (U a b) (D c d) m → n ≤ m) ∧
      ((3*(n : Int)-norm3 (U a b) (D c d) = 1) ∨
        (3*(n : Int)-norm3 (U a b) (D c d) = -1)) := by
  dsimp
  have hnon := udMin_nonneg (c-a) (d-b)
  have he := Int.toNat_of_nonneg hnon
  have herr := ud_discrepancy (c-a) (d-b)
  dsimp at herr
  rw [← norm3_U_D a b c d] at herr
  have h1 : c+1-a=(c-a)+1 := by omega
  have h2 : d+1-b=(d-b)+1 := by omega
  constructor
  · rcases ud_min_witness (c-a) (d-b) with h|h|h
    · rw [h]
      have w := (exact_U_distance a b c d).1
      have ed := (adj_U_D c d c d).mpr (by omega)
      exact walk_append w (Walk.cons ed (Walk.nil _))
    · rw [h,← h1]
      have w := (exact_U_distance a b (c+1) d).1
      have ed := (adj_U_D (c+1) d c d).mpr (by omega)
      exact walk_append w (Walk.cons ed (Walk.nil _))
    · rw [h,← h2]
      have w := (exact_U_distance a b c (d+1)).1
      have ed := (adj_U_D c (d+1) c d).mpr (by omega)
      exact walk_append w (Walk.cons ed (Walk.nil _))
  · constructor
    · intro m w
      have hb := walk_norm_bound w
      rcases herr with hh|hh <;> omega
    · rcases herr with hh|hh <;> omega

/-- The half-turn around (1/2,1/2) of the triangular coordinate cell
    exchanges the two face types. -/
def flip (f : Face) : Face := ⟨!f.up,-f.a,-f.b⟩

theorem flip_involutive (f : Face) : flip (flip f) = f := by
  obtain ⟨t,a,b⟩ := f
  cases t <;> simp [flip]

theorem flip_adj {f g : Face} (h : Adj f g) : Adj (flip f) (flip g) := by
  obtain ⟨t,a,b⟩ := f
  obtain ⟨s,c,d⟩ := g
  cases t <;> cases s
  · exact False.elim (not_adj_D_D a b c d h)
  · have hh := (adj_U_D c d a b).mp (adj_symm h)
    exact (adj_U_D (-a) (-b) (-c) (-d)).mpr (by omega)
  · have hh := (adj_U_D a b c d).mp h
    exact adj_symm ((adj_U_D (-c) (-d) (-a) (-b)).mpr (by omega))
  · exact False.elim (not_adj_U_U a b c d h)

theorem flip_walk {f g : Face} {n : Nat} (w : Walk f g n) : Walk (flip f) (flip g) n := by
  induction w with
  | nil f => exact Walk.nil _
  | cons h w ih => exact Walk.cons (flip_adj h) ih

theorem norm3_flip (f g : Face) : norm3 (flip f) (flip g) = norm3 f g := by
  obtain ⟨t,a,b⟩ := f
  obtain ⟨s,c,d⟩ := g
  cases t <;> cases s <;> simp [flip,norm3,disp,center,gauge] <;> omega

theorem norm3_D_D (a b c d : Int) : norm3 (D a b) (D c d) = 6*gauge (c-a) (d-b) := by
  have h1 : (3*c+2)-(3*a+2)=3*(c-a) := by omega
  have h2 : (3*d+2)-(3*b+2)=3*(d-b) := by omega
  simp [norm3,disp,center,D,h1,h2,gauge_scale3]
  omega

/-- The honeycomb's graph metric is within 1/3 of the hexagonal norm for
    ALL pairs of barycenters. This states existence of a shortest walk and
    compares its length to the norm calculated from the actual vertices. -/
theorem exact_all_pair_error (f g : Face) : ∃ n : Nat, Walk f g n ∧
    (∀ m : Nat, Walk f g m → n ≤ m) ∧
    (if f.up = g.up then 3*(n : Int) = norm3 f g
     else 3*(n : Int)-norm3 f g=1 ∨ 3*(n : Int)-norm3 f g= -1) := by
  obtain ⟨t,a,b⟩ := f
  obtain ⟨s,c,d⟩ := g
  cases t <;> cases s
  · have hh := exact_U_distance (-a) (-b) (-c) (-d)
    dsimp at hh
    let n := 2*(gauge (-c-(-a)) (-d-(-b))).toNat
    have w : Walk (D a b) (D c d) n := by
      simpa [flip,U,D,n] using flip_walk hh.1
    have hg : gauge (-c-(-a)) (-d-(-b)) = gauge (c-a) (d-b) := by unfold gauge; omega
    have hn := gauge_nonneg (c-a) (d-b)
    have he := Int.toNat_of_nonneg hn
    refine ⟨n,w,?_,?_⟩
    · intro m wm
      have ww := flip_walk wm
      have wu : Walk (U (-a) (-b)) (U (-c) (-d)) m := by simpa [flip,U,D] using ww
      exact hh.2 m wu
    · change 3*(n : Int) = norm3 (D a b) (D c d)
      rw [norm3_D_D]
      dsimp [n]; rw [hg]; omega
  · have hh := exact_U_D_distance (-a) (-b) (-c) (-d)
    dsimp at hh
    let n := 2*(udMin (-c-(-a)) (-d-(-b))).toNat+1
    have w : Walk (D a b) (U c d) n := by
      simpa [flip,U,D,n] using flip_walk hh.1
    refine ⟨n,w,?_,?_⟩
    · intro m wm
      have ww := flip_walk wm
      have wu : Walk (U (-a) (-b)) (D (-c) (-d)) m := by simpa [flip,U,D] using ww
      exact hh.2.1 m wu
    · change 3*(n : Int)-norm3 (D a b) (U c d) = 1 ∨
        3*(n : Int)-norm3 (D a b) (U c d) = -1
      have h := norm3_flip (D a b) (U c d)
      change norm3 (U (-a) (-b)) (D (-c) (-d)) = norm3 (D a b) (U c d) at h
      rw [← h]
      exact hh.2.2
  · have hh := exact_U_D_distance a b c d
    dsimp at hh
    exact ⟨_,hh.1,hh.2.1,hh.2.2⟩
  · have hh := exact_U_distance a b c d
    dsimp at hh
    refine ⟨_,hh.1,hh.2,?_⟩
    change 3*((2*(gauge (c-a) (d-b)).toNat : Nat) : Int) = norm3 (U a b) (U c d)
    rw [norm3_U_U]
    have h := Int.toNat_of_nonneg (gauge_nonneg (c-a) (d-b))
    omega

/-- Mechanical balanced-word scheduling: at every prefix, the cumulative
    count of the first generator is floor(j*p/(p+q)); the scaled discrepancy
    from the corresponding straight-line interpolation is strictly below
    the total number of generator moves. -/
theorem balance_rounding (p q j : Nat) (h : 0 < p+q) :
    let k := j*p/(p+q)
    k*(p+q) ≤ j*p ∧ j*p-k*(p+q) < p+q := by
  dsimp
  have hdiv := Nat.mod_add_div (j*p) (p+q)
  have hrem := Nat.mod_lt (j*p) h
  rw [Nat.mul_comm (p+q) (j*p/(p+q))] at hdiv
  omega

#print axioms edge_pair_iff
#print axioms edge_pair_injective
#print axioms adj_iff_two_vertices
#print axioms adj_U_D
#print axioms not_adj_U_U
#print axioms not_adj_D_D
#print axioms center_is_vertex_sum
#print axioms gauge_triangle
#print axioms norm3_triangle
#print axioms adj_norm3
#print axioms two_adj_norm3
#print axioms walk_norm_bound
#print axioms realize_step
#print axioms gauge_descent
#print axioms exact_U_distance
#print axioms ud_discrepancy
#print axioms exact_U_D_distance
#print axioms flip_adj
#print axioms flip_walk
#print axioms exact_all_pair_error
#print axioms balance_rounding

end DualHexMetric44
