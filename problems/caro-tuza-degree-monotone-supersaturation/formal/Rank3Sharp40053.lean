import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace Rank3Sharp40053

-- Algebra behind the offset cancellation in the incidence lower bound.
theorem offset_expansion (M u z c L k t m q : Int) (ht : t = k+m+L) :
    t*(M*M+(u-z)*M+z*z-u*z+c-L) - k*(M*M+(u+1)*M+q)
      - m*t - m*(M+z)*(M+z) =
    L*(M*M-t) - (t+2*m)*z*M + (t-m)*z*z - t*u*z +
      ((t-k)*u-k)*M + t*c-k*q-m*t := by
  subst t
  grind

theorem square_completion (A B z : Int) :
    3*A*(3*A*z*z-4*B*z)+4*B*B = (3*A*z-2*B)*(3*A*z-2*B) := by
  grind

theorem near_excess (h d : Int) : 2*d*(2*h-d) ≤ 2*h*h := by
  have hn : 0 ≤ (h-d)*(h-d) := by
    by_cases hp : 0 ≤ h-d
    · exact Int.mul_nonneg hp hp
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have he : 2*h*h-2*d*(2*h-d)=2*((h-d)*(h-d)) := by grind
  omega

-- Uniform quantitative estimates. h=3k/16 is treated by integer scaling.
theorem no_disjoint_positive (k D t a b c d : Int)
    (hk : k ≥ 400) (hD : D ≥ 2*k-5) (ht : t ≤ 3*k+5)
    (hdeg : a+b+c+d ≤ t+6)
    (h1 : 16*(a+b) > 16*D-3*k) (h2 : 16*(c+d) > 16*D-3*k) : False := by omega

theorem at_most_one_near (k D t a b : Int)
    (hk : k ≥ 400) (hD : D ≥ 2*k-5) (ht : t ≤ 3*k+5)
    (hdeg : a+b ≤ t+1)
    (h1 : 16*a > 16*D-6*k) (h2 : 16*b > 16*D-6*k) : False := by omega

theorem high_count_bound (k t H : Int)
    (hk : k ≥ 400) (ht : t ≤ 3*k+5) (hH : 3*k*H ≤ 32*t) : H ≤ 32 := by
  apply Int.le_of_not_gt
  intro hn
  have h : 33 ≤ H := by omega
  have h' := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ 3*k by omega)
  have he : 3*k*33 = 99*k := by grind
  rw [he] at h'
  omega

theorem star_far_bound (k t a Z excess : Int)
    (hk : k ≥ 400) (ht : t ≤ 3*k+5) (ha : a ≥ 0)
    (hZ : Z ≤ t-a+465) (he : excess ≤ Z) : excess ≤ 5*k := by omega

theorem star_near_bound (k t D a Z excess : Int)
    (hk : k ≥ 400) (ht : t ≤ 3*k+5) (hD : D ≥ 2*k-5)
    (ha : 16*a > 16*D-3*k) (hZ : Z ≤ t-a+465)
    (he : excess ≤ 2*Z) : excess ≤ 5*k := by omega

theorem triangle_bound (k t D Z e16 : Int)
    (hk : k ≥ 400) (ht : t ≤ 3*k+5) (hD : D ≥ 2*k-5)
    (hZ : Z ≤ t+3) (he : e16 ≤ 32*Z-3*(16*D-3*k)) : e16 ≤ 80*k := by omega

theorem quadratic_contradiction (k W : Int) (hk : k ≥ 400)
    (hlo : W ≥ -23*k) (hhi : 128*W ≤ -9*k*k+640*k) : False := by
  have hp : 0 < k*(9*k-3584) := Int.mul_pos (by omega) (by omega)
  have he : k*(9*k-3584)=9*k*k-3584*k := by grind
  have hp2 : 0 < 9*k*k-3584*k := he ▸ hp
  have hhi2 : 128*W ≤ -(9*k*k)+640*k := by
    have he2 : -9*k*k = -(9*k*k) := by grind
    rw [← he2]
    exact hhi
  omega

-- If three triangle edges are present, any unordered edge meeting all three is a triangle edge.
def joins (a b x y : Nat) : Prop := (a=x ∧ b=y) ∨ (a=y ∧ b=x)
def meets (a b x y : Nat) : Prop := a=x ∨ a=y ∨ b=x ∨ b=y

theorem meets_triangle (a b c x y : Nat)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (_hxy : x ≠ y)
    (h1 : meets x y a b) (h2 : meets x y a c) (h3 : meets x y b c) :
    joins x y a b ∨ joins x y a c ∨ joins x y b c := by
  unfold meets at *
  unfold joins
  grind

-- A pairwise-intersecting family of loopless edges is a star or triangle.
def incident (e : Nat × Nat) (v : Nat) : Prop := e.1 = v ∨ e.2 = v

theorem intersecting_family (es : List (Nat × Nat))
    (simple : ∀ e ∈ es, e.1 ≠ e.2)
    (pairwise : ∀ e ∈ es, ∀ f ∈ es, meets e.1 e.2 f.1 f.2) :
    (∃ v, ∀ e ∈ es, incident e v) ∨
    (∃ a b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      ∀ e ∈ es, joins e.1 e.2 a b ∨ joins e.1 e.2 a c ∨ joins e.1 e.2 b c) := by
  classical
  by_cases hn : es = []
  · subst es
    exact Or.inl ⟨0, by simp⟩
  obtain ⟨e, he⟩ : ∃ e, e ∈ es := by
    cases es with
    | nil => simp at hn
    | cons e rest => exact ⟨e, by simp⟩
  let a := e.1
  let b := e.2
  have hab : a ≠ b := simple e he
  by_cases ha : ∀ f ∈ es, incident f a
  · exact Or.inl ⟨a,ha⟩
  obtain ⟨f,hf⟩ := Classical.not_forall.mp ha
  have hfmem : f ∈ es := Classical.byContradiction (by intro h; exact hf (by intro h'; contradiction))
  have hfa : ¬ incident f a := by intro h; exact hf (fun _ => h)
  have hfb : incident f b := by
    have h := pairwise e he f hfmem
    unfold incident at *
    unfold meets at h
    dsimp [a,b] at *
    grind
  let c := if f.1 = b then f.2 else f.1
  have hfc : joins f.1 f.2 b c := by
    unfold c joins
    unfold incident at hfb
    split <;> grind
  have hac : a ≠ c := by
    unfold incident at hfa
    unfold joins at hfc
    grind
  have hbc : b ≠ c := by
    have h := simple f hfmem
    unfold joins at hfc
    grind
  by_cases hb : ∀ g ∈ es, incident g b
  · exact Or.inl ⟨b,hb⟩
  obtain ⟨g,hg⟩ := Classical.not_forall.mp hb
  have hgmem : g ∈ es := Classical.byContradiction (by intro h; exact hg (by intro h'; contradiction))
  have hgb : ¬ incident g b := by intro h; exact hg (fun _ => h)
  have hgc : joins g.1 g.2 a c := by
    have h1 := pairwise e he g hgmem
    have h2 := pairwise f hfmem g hgmem
    unfold joins at hfc ⊢
    unfold meets at h1 h2
    unfold incident at hgb
    dsimp [a,b] at *
    grind
  refine Or.inr ⟨a,b,c,hab,hac,hbc,?_⟩
  intro x hx
  have h1 := pairwise x hx e he
  have h2 := pairwise x hx f hfmem
  have h3 := pairwise x hx g hgmem
  have hxy := simple x hx
  apply meets_triangle a b c x.1 x.2 hab hac hbc hxy
  · exact h1
  · unfold meets at h3 ⊢
    unfold joins at hgc
    grind
  · unfold meets at h2 ⊢
    unfold joins at hfc
    grind

-- Concentrating a fixed total deficit in one of three factors minimizes their product.
theorem product_deficit (B x y z : Int)
    (hB : B ≥ 0) (hx : x ≥ 0) (hy : y ≥ 0) (hz : z ≥ 0)
    (hs : x+y+z ≤ B) :
    B*B*(B-x-y-z) ≤ (B-x)*(B-y)*(B-z) := by
  have h1 : 0 ≤ x*y*(B-z) := Int.mul_nonneg (Int.mul_nonneg hx hy) (by omega)
  have h2 : 0 ≤ B*z*(x+y) := Int.mul_nonneg (Int.mul_nonneg hB hz) (by omega)
  have he : (B-x)*(B-y)*(B-z)-B*B*(B-x-y-z) = x*y*(B-z)+B*z*(x+y) := by grind
  omega

-- Finite exact offset classification after t<=k+7.
def vals : List Int := [-4,-3,-2,-1,0,1,2,3,4]
def triples : List (Int × Int × Int) := vals.flatMap (fun x => vals.flatMap (fun y => vals.map (fun z => (x,y,z))))
def K (u : Int) : Int := if u=0 then 2 else if u=1 then 5 else 6
def check (u : Int) (v : Int × Int × Int) : Bool :=
  let (x,y,z) := v
  let d := x*x+y*y+z*z-K u
  if x<y && y<z && x+y+z=u && d≤14 then
    d≥0 && d % 2 == 0 && d != 2 &&
      (d != 0 || (x=(-1) && ((u=0 && y=0 && z=1) || (u=1 && y=0 && z=2) || (u=2 && y=1 && z=2)))) &&
      (d=0 || z+1≤d) &&
      (d=0 || z+1 != d || (u=2 && d=4 && x=(-1) && y=0 && z=3))
  else true

theorem distinct_offsets_checked : ([0,1,2] : List Int).all (fun u => triples.all (check u)) = true := by decide

#print axioms offset_expansion
#print axioms square_completion
#print axioms near_excess
#print axioms no_disjoint_positive
#print axioms at_most_one_near
#print axioms high_count_bound
#print axioms star_far_bound
#print axioms star_near_bound
#print axioms triangle_bound
#print axioms quadratic_contradiction
#print axioms meets_triangle
#print axioms intersecting_family
#print axioms product_deficit
#print axioms distinct_offsets_checked
end Rank3Sharp40053
