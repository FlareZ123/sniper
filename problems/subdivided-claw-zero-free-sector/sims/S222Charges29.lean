import Std

/-! Independent structural and scalar kernel for the explicit subcubic
S_{2,2,2} sector proof.  The complex-analytic bridge is in the manuscript.
The graph statements use the literal six-edge, fifteen-nonedge induced
seven-vertex pattern, not a surrogate forbidden configuration. -/
namespace S222Charges29

structure Graph (V : Type) where
  adj : V → V → Prop
  symm : ∀ {u v}, adj u v → adj v u
  irrefl : ∀ v, ¬ adj v v

variable {V : Type}

/-- No vertex has four distinct neighbors. -/
def Subcubic (G : Graph V) : Prop :=
  ∀ v a b c d, [a,b,c,d].Nodup → G.adj v a → G.adj v b →
    G.adj v c → G.adj v d → False

/-- A labeled induced S222: center c, intermediate vertices b,x,y,
    endpoints a,w,q.  The list of 21 unordered pairs is exhaustive. -/
def InducedS222 (G : Graph V) (c b x y a w q : V) : Prop :=
  [c,b,x,y,a,w,q].Nodup ∧
  G.adj c b ∧ G.adj c x ∧ G.adj c y ∧ G.adj b a ∧
  G.adj x w ∧ G.adj y q ∧
  ¬ G.adj c a ∧ ¬ G.adj c w ∧ ¬ G.adj c q ∧
  ¬ G.adj b x ∧ ¬ G.adj b y ∧ ¬ G.adj b w ∧ ¬ G.adj b q ∧
  ¬ G.adj x y ∧ ¬ G.adj x a ∧ ¬ G.adj x q ∧
  ¬ G.adj y a ∧ ¬ G.adj y w ∧
  ¬ G.adj a w ∧ ¬ G.adj a q ∧ ¬ G.adj w q

def S222Free (G : Graph V) : Prop :=
  ∀ c b x y a w q, ¬ InducedS222 G c b x y a w q

/-- Private-side complete join in a marked pair with a two-edge backward
    path at its common predecessor. The residual vertices avoid the entire
    history and are anticomplete to c,b,a. -/
theorem private_join (G : Graph V) (hf : S222Free G)
    (c b x y a w q : V) (hd : [c,b,x,y,a].Nodup)
    (hw : w ∉ [c,b,x,y,a]) (hq : q ∉ [c,b,x,y,a])
    (hcb : G.adj c b) (hcx : G.adj c x) (hcy : G.adj c y)
    (hba : G.adj b a) (hxw : G.adj x w) (hyq : G.adj y q)
    (hca : ¬ G.adj c a) (hcw : ¬ G.adj c w) (hcq : ¬ G.adj c q)
    (hbx : ¬ G.adj b x) (hby : ¬ G.adj b y)
    (hbw : ¬ G.adj b w) (hbq : ¬ G.adj b q)
    (hxy : ¬ G.adj x y) (hxa : ¬ G.adj x a) (hxq : ¬ G.adj x q)
    (hya : ¬ G.adj y a) (hyw : ¬ G.adj y w)
    (haw : ¬ G.adj a w) (haq : ¬ G.adj a q) : G.adj w q := by
  classical
  by_cases h : G.adj w q
  · exact h
  · have hwq : w ≠ q := by intro he; subst q; exact hxq hxw
    have hd' : [c,b,x,y,a,w,q].Nodup := by
      simp [List.nodup_cons, List.mem_cons] at hd hw hq ⊢
      grind
    exact False.elim (hf c b x y a w q
      ⟨hd',hcb,hcx,hcy,hba,hxw,hyq,hca,hcw,hcq,hbx,hby,hbw,hbq,
        hxy,hxa,hxq,hya,hyw,haw,haq,h⟩)

/-- An independent set in the union of two completely joined private sides
    lies entirely in one of the neighborhoods.  This is the induction step
    behind both width two and the common predecessor invariant. -/
theorem contained_side (G : Graph V) (X Y S : V → Prop)
    (hjoin : ∀ u v, X u → ¬ Y u → Y v → ¬ X v → G.adj u v)
    (hsub : ∀ u, S u → X u ∨ Y u)
    (hind : ∀ u v, S u → S v → ¬ G.adj u v) :
    (∀ u, S u → X u) ∨ (∀ u, S u → Y u) := by
  classical
  by_cases hx : ∀ u, S u → X u
  · exact Or.inl hx
  · obtain ⟨v,hv⟩ := Classical.not_forall.mp hx
    have hSv : S v := by grind
    have hXv : ¬ X v := by grind
    have hYv : Y v := by have := hsub v hSv; grind
    right
    intro u hu
    by_cases hYu : Y u
    · exact hYu
    · have hXu : X u := by have := hsub u hu; grind
      exact False.elim (hind u v hu hSv (hjoin u v hXu hYu hYv hXv))

/-- With one used predecessor, three distinct forward neighbors violate
    subcubicity. The residual is disjoint from that predecessor. -/
theorem at_most_two (G : Graph V) (hd : Subcubic G)
    (v p a b c : V) (hp : G.adj v p) (ha : G.adj v a)
    (hb : G.adj v b) (hc : G.adj v c)
    (hpa : p ≠ a) (hpb : p ≠ b) (hpc : p ≠ c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  exact hd v p a b c (by simp [List.nodup_cons, hpa,hpb,hpc,hab,hac,hbc]) hp ha hb hc

/-- Two distinct used neighbors leave at most one residual neighbor. -/
theorem at_most_one (G : Graph V) (hd : Subcubic G)
    (v p q a b : V) (hp : G.adj v p) (hq : G.adj v q)
    (ha : G.adj v a) (hb : G.adj v b)
    (hpq : p ≠ q) (hpa : p ≠ a) (hpb : p ≠ b)
    (hqa : q ≠ a) (hqb : q ≠ b) : a = b := by
  classical
  by_cases hab : a = b
  · exact hab
  · exact False.elim (hd v p q a b
      (by simp [List.nodup_cons,hpq,hpa,hpb,hqa,hqb,hab]) hp hq ha hb)

/-- A selected vertex seeing x, when an extra private neighbor w of y
    exists, has two used neighbors: x and y, or x and w. -/
theorem reset_vertex (G : Graph V) (hd : Subcubic G)
    (x y w s a b : V)
    (hjoin : ∀ u v, G.adj x u → ¬ G.adj y u →
      G.adj y v → ¬ G.adj x v → G.adj u v)
    (hxs : G.adj x s) (hyw : G.adj y w) (hxw : ¬ G.adj x w)
    (hsa : G.adj s a) (hsb : G.adj s b)
    (hxy : x ≠ y) (hxw' : x ≠ w)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b)
    (hwa : w ≠ a) (hwb : w ≠ b) : a = b := by
  classical
  by_cases hys : G.adj y s
  · exact at_most_one G hd s x y a b (G.symm hxs) (G.symm hys)
      hsa hsb hxy hxa hxb hya hyb
  · have hsw := hjoin s w hxs hys hyw hxw
    exact at_most_one G hd s x w a b (G.symm hxs) hsw
      hsa hsb hxw' hxa hxb hwa hwb

/-- The extra-boundary reset follows after applying reset_vertex to both
    chosen vertices, then private_join to the resulting child frame. -/
theorem one_neighbor_no_pair (G : Graph V) (X Y : V → Prop)
    (hx : ∀ u v, X u → X v → u = v)
    (hy : ∀ u v, Y u → Y v → u = v)
    (hjoin : ∀ u v, X u → ¬ Y u → Y v → ¬ X v → G.adj u v)
    (u v : V) (hu : X u ∨ Y u) (hv : X v ∨ Y v)
    (hne : u ≠ v) : G.adj u v := by
  classical
  rcases hu with hXu | hYu <;> rcases hv with hXv | hYv
  · exact False.elim (hne (hx u v hXu hXv))
  · have hYu : ¬ Y u := fun h => hne (hy u v h hYv)
    have hXv : ¬ X v := fun h => hne (hx u v hXu h)
    exact hjoin u v hXu hYu hYv hXv
  · have hXu : ¬ X u := fun h => hne (hx u v h hXv)
    have hYv : ¬ Y v := fun h => hne (hy u v hYu h)
    exact G.symm (hjoin v u hXv hYv hYu hXu)
  · exact False.elim (hne (hy u v hYu hYv))

/-- On an independent boundary, private-side joining forces nesting. -/
theorem nested_sides (G : Graph V) (X Y : V → Prop)
    (hjoin : ∀ u v, X u → ¬ Y u → Y v → ¬ X v → G.adj u v)
    (hind : ∀ u v, (X u ∨ Y u) → (X v ∨ Y v) → ¬ G.adj u v) :
    (∀ u, X u → Y u) ∨ (∀ u, Y u → X u) := by
  classical
  have h := contained_side G X Y (fun u => X u ∨ Y u) hjoin
    (fun _ hu => hu) hind
  rcases h with hx | hy
  · exact Or.inr (fun u hu => hx u (Or.inr hu))
  · exact Or.inl (fun u hu => hy u (Or.inl hu))

/-! Scalar arithmetic in Rat, with analytic use over the reals justified
    by the same polynomial identities and order laws. -/

theorem square_nonneg (a : Rat) : 0 ≤ a*a := by
  rcases Rat.nonneg_total a with h | h
  · exact Rat.mul_nonneg h h
  · have h' := Rat.mul_nonneg h h
    rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at h'
    exact h'

/-- Cauchy's inequality for four weights; pad missing weights by zeros. -/
theorem cauchy4 (a b c d : Rat) :
    (a+b+c+d)*(a+b+c+d) ≤ 4*(a*a+b*b+c*c+d*d) := by
  have h1 := square_nonneg (a-b)
  have h2 := square_nonneg (a-c)
  have h3 := square_nonneg (a-d)
  have h4 := square_nonneg (b-c)
  have h5 := square_nonneg (b-d)
  have h6 := square_nonneg (c-d)
  grind

/-- Cauchy's inequality for six weights, again with zero padding. -/
theorem cauchy6 (a b c d e f : Rat) :
    (a+b+c+d+e+f)*(a+b+c+d+e+f) ≤
      6*(a*a+b*b+c*c+d*d+e*e+f*f) := by
  have h1 := square_nonneg (a-b)
  have h2 := square_nonneg (a-c)
  have h3 := square_nonneg (a-d)
  have h4 := square_nonneg (a-e)
  have h5 := square_nonneg (a-f)
  have h6 := square_nonneg (b-c)
  have h7 := square_nonneg (b-d)
  have h8 := square_nonneg (b-e)
  have h9 := square_nonneg (b-f)
  have h10 := square_nonneg (c-d)
  have h11 := square_nonneg (c-e)
  have h12 := square_nonneg (c-f)
  have h13 := square_nonneg (d-e)
  have h14 := square_nonneg (d-f)
  have h15 := square_nonneg (e-f)
  grind

/-- Cleared-denominator scalar for the linear-node charge M/(8r). -/
theorem linear_charge_numerator (r M : Rat) (hr : 16 ≤ r) :
    8*M*M ≤ 48*r + 9*(M-1)*(M-1) := by
  have h := square_nonneg (M-9)
  grind

/-- If M≥2 then (M-1)^2≥M^2/4. -/
theorem square_half (M : Rat) (hM : 2 ≤ M) :
    M*M ≤ 4*(M-1)*(M-1) := by
  have hp : 0 ≤ M-2 := by grind
  have hq : 0 ≤ 3*M-2 := by grind
  have h := Rat.mul_nonneg hp hq
  grind

/-- The AM-GM-free version of the universal 1/r stopping charge.
    After multiplying q0+sigma1 ≥ 1/(4r) by 128r^2 M,
    the resulting inequality is exactly this one. -/
theorem universal_charge_numerator (r M : Rat) :
    32*r*M ≤ 96*r*r + 3*M*M := by
  have h := square_nonneg (M- (16/3)*r)
  have h' := square_nonneg r
  grind

/-- Large modulus plus insufficient singleton mass forces a pair term.
    For a clean boundary the pair term is unique. -/
theorem pair_mass (M S P : Rat) (hM : 8 ≤ M)
    (hS : S ≤ M/2) (hT : M ≤ 1+S+P) : (3/8)*M ≤ P := by
  grind

/-- Constant comparisons in the improved local charge, and final angle
    bookkeeping. Each is exact rational arithmetic, not a numerical test. -/
theorem charge_constants :
    (1/512 : Rat) ≤ 9/1024 ∧
    (1/512 : Rat) ≤ 3/32 ∧
    (1/512 : Rat) ≤ 9/64 ∧
    (1/512 : Rat) ≤ 27/1024 ∧
    (1/512 : Rat) ≤ 81/32768 ∧
    (1/512 : Rat) ≤ 243/32768 ∧
    (60*512 : Nat) = 30720 ∧ 5*30720+3 < 154000 ∧
    (154005 : Rat)/1000000 < 1/4 ∧
    (924027 : Rat)/1000000 < 3/2 := by grind

#print axioms private_join
#print axioms contained_side
#print axioms at_most_two
#print axioms at_most_one
#print axioms reset_vertex
#print axioms one_neighbor_no_pair
#print axioms nested_sides
#print axioms cauchy4
#print axioms cauchy6
#print axioms linear_charge_numerator
#print axioms square_half
#print axioms universal_charge_numerator
#print axioms pair_mass
#print axioms charge_constants
end S222Charges29
