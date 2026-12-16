import Std

/-! Finite algebraic kernels for the local jet-path classification.
The manuscript establishes the formal-local coordinates, identifies the
completed local rings, and invokes the CM type/Artinian socle theorem.
These checks cover the support multiplication and exact first-unit
socle criterion at arbitrary finite path length. -/
namespace OdakeLocal72
set_option maxHeartbeats 10000000

section Nodes
variable {K : Type} [Lean.Grind.Field K]

def rNode (D x : K) : K := x*(x+D)
def rEdge (D x : K) : K := x*(x+D-1)

theorem racah_node_collision (D x y : K) :
    rNode D x = rNode D y ↔ x=y ∨ x+y+D=0 := by
  have h : rNode D x-rNode D y=(x-y)*(x+y+D) := by unfold rNode; grind
  constructor
  · intro he
    have hz : (x-y)*(x+y+D)=0 := by grind
    grind
  · intro he
    rcases he with he|he <;> grind

theorem racah_edge_collision (D x y : K) :
    rEdge D x = rEdge D y ↔ x=y ∨ x+y+D-1=0 := by
  have h : rEdge D x-rEdge D y=(x-y)*(x+y+D-1) := by unfold rEdge; grind
  constructor
  · intro he
    have hz : (x-y)*(x+y+D-1)=0 := by grind
    grind
  · intro he
    rcases he with he|he <;> grind

-- Multiplicative coordinate w: clearing the nonzero denominators
-- gives precisely the two-to-one reflection condition D*w*v=1.
theorem qracah_node_collision (D w v iw iv : K)
    (hw : w*iw=1) (hv : v*iv=1) :
    iw+D*w-1-D=iv+D*v-1-D ↔ w=v ∨ D*w*v=1 := by
  have h : w*v*((iw+D*w-1-D)-(iv+D*v-1-D)) = (w-v)*(D*w*v-1) := by grind
  have hwv : w*v≠0 := by grind
  constructor
  · intro he
    have hz : (w-v)*(D*w*v-1)=0 := by grind
    grind
  · intro he
    rcases he with he|he <;> grind

-- Fixed reflected node and edge have opposite integer parities.
theorem reflected_fixed_exclusive (m a b : Int) :
    ¬ (a+a=m ∧ b+b=m+1) := by omega

end Nodes

section Suffix
variable {K : Type} [Lean.Grind.CommRing K]

-- Step functions on a path, independent of path length.
def suffix (i v : Nat) (x : K) : K := if i≤v then x else 0

theorem suffix_product (i j v : Nat) (x y : K) :
    suffix i v x * suffix j v y = suffix (max i j) v (x*y) := by
  unfold suffix
  by_cases hi : i≤v <;> by_cases hj : j≤v
  · have hh : max i j≤v := Nat.max_le.mpr ⟨hi,hj⟩
    simp [hi,hj,hh] <;> grind
  · have hh : ¬ max i j≤v := by omega
    simp [hi,hj,hh] <;> grind
  · have hh : ¬ max i j≤v := by omega
    simp [hi,hj,hh] <;> grind
  · have hh : ¬ max i j≤v := by omega
    simp [hi,hj,hh] <;> grind

end Suffix

-- Over K[[z^2]], only z^0,z^1 survive after quotienting by z^2.
-- All b_i have strictly positive weight. A product b_i*b_j can
-- survive only as c_max(i,j), and only when r_min(i,j)=1.
def prodCoef (r : Nat→Nat) (i j h : Nat) : Rat :=
  if r (min i j)=1 ∧ h=max i j then 1 else 0

def sumQ : List Rat → Rat
  | [] => 0
  | x::xs => x+sumQ xs

theorem sumQ_zero {A : Type} (xs : List A) (f : A→Rat)
    (h : ∀ i, i ∈ xs → f i=0) : sumQ (xs.map f)=0 := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    simp only [List.map_cons,sumQ]
    rw [h i (by simp),ih (fun j hj => h j (List.mem_cons_of_mem _ hj))]
    grind

theorem sumQ_congr {A : Type} (xs : List A) (f g : A→Rat)
    (h : ∀ i, i ∈ xs → f i=g i) : sumQ (xs.map f)=sumQ (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    simp only [List.map_cons,sumQ]
    rw [h i (by simp),ih (fun j hj => h j (List.mem_cons_of_mem _ hj))]

theorem sumQ_single (xs : List Nat) (h : Nat) (x : Rat)
    (hn : xs.Nodup) (hm : h∈xs) :
    sumQ (xs.map (fun i => if i=h then x else 0))=x := by
  induction xs with
  | nil => simp at hm
  | cons i xs ih =>
    have ht := List.nodup_cons.mp hn
    simp only [List.map_cons,sumQ]
    by_cases he : i=h
    · subst i
      rw [sumQ_zero xs _ (fun j hj => by
        have hne : j≠h := by intro hh; subst j; exact ht.1 hj
        simp [hne])]
      grind
    · have htail : h∈xs := by
        rcases List.mem_cons.mp hm with hh|hh
        · exact False.elim (he hh.symm)
        · exact hh
      simp [he,ih ht.2 htail] <;> grind

/-- The first weight-one element detects every tail coefficient. -/
theorem first_unit_coefficient (r : Nat→Nat) (k i h : Nat)
    (hk : r k=1) (hfirst : ∀ t, t<k → r t≠1) (hh : k≤h) :
    prodCoef r i k h = if i=h then 1 else 0 := by
  unfold prodCoef
  by_cases hi : i<k
  · have hm : min i k=i := Nat.min_eq_left (by omega)
    have hne : i≠h := by omega
    simp [hm,hfirst i hi,hne]
  · have hki : k≤i := by omega
    have hm : min i k=k := Nat.min_eq_right hki
    have hM : max i k=i := Nat.max_eq_left hki
    rw [hm,hM,hk]
    by_cases he : i=h
    · simp [he]
    · have hn : h≠i := Ne.symm he
      simp [he,hn]

/-- Earlier b_i annihilate every b_j, because the smaller index has
weight different from one. -/
theorem prefix_annihilates (r : Nat→Nat) (k i j h : Nat)
    (hfirst : ∀ t, t<k → r t≠1) (hi : i<k) :
    prodCoef r i j h=0 := by
  have hm : min i j<k := by omega
  simp [prodCoef,hfirst _ hm]

def coeff (n : Nat) (r : Nat→Nat) (beta : Nat→Rat) (j h : Nat) : Rat :=
  sumQ ((List.range n).map (fun i => beta i * prodCoef r i j h))

theorem first_unit_detects (n : Nat) (r : Nat→Nat) (beta : Nat→Rat)
    (k h : Nat) (hk : r k=1) (hfirst : ∀ t, t<k → r t≠1)
    (hh : k≤h) (hn : h<n) : coeff n r beta k h=beta h := by
  unfold coeff
  rw [sumQ_congr (List.range n) _ (fun i => if i=h then beta h else 0) (fun i _ => by
    rw [first_unit_coefficient r k i h hk hfirst hh]
    by_cases he : i=h
    · simp [he]
    · simp [he])]
  exact sumQ_single _ h _ List.nodup_range (List.mem_range.mpr hn)

/-- Exact b-coordinate socle criterion; a and all c-coordinates
annihilate the radical automatically by the multiplication table. -/
theorem socle_iff_tail_zero (n : Nat) (r : Nat→Nat) (beta : Nat→Rat)
    (k : Nat) (hkn : k<n) (hk : r k=1) (hfirst : ∀ t, t<k → r t≠1) :
    (∀ j h, j<n → h<n → coeff n r beta j h=0) ↔
    (∀ i, k≤i → i<n → beta i=0) := by
  constructor
  · intro hs i hi hin
    rw [← first_unit_detects n r beta k i hk hfirst hi hin]
    exact hs k i hkn hin
  · intro ht j h _ _
    unfold coeff
    apply sumQ_zero
    intro i hi
    have hin : i<n := List.mem_range.mp hi
    by_cases hp : i<k
    · rw [prefix_annihilates r k i j h hfirst hp]; simp
    · rw [ht i (by omega) hin]; simp

theorem all_socle_without_unit (n : Nat) (r : Nat→Nat) (beta : Nat→Rat)
    (hfirst : ∀ t, t<n → r t≠1) :
    ∀ j h, j<n → h<n → coeff n r beta j h=0 := by
  intro j h _ _
  unfold coeff
  apply sumQ_zero
  intro i hi
  rw [prefix_annihilates r n i j h hfirst (List.mem_range.mp hi)]
  simp

-- Exact dimension arithmetic with zero-based first-unit index k;
-- k=n if no edge has weight one. Add a=1 for a loop, 0 for tangent.
theorem embedding_type (n k a : Nat) (_hk : k≤n) :
    (1+a+n+k) = (a+n+k)+1 := by omega

theorem tangent_gorenstein (n k : Nat) (_hn : 0<n) (hk : k≤n) :
    n+k=1 ↔ n=1 ∧ k=0 := by omega

theorem loop_gorenstein (n k : Nat) (hk : k≤n) :
    1+n+k=1 ↔ n=0 := by omega

#print axioms racah_node_collision
#print axioms racah_edge_collision
#print axioms qracah_node_collision
#print axioms reflected_fixed_exclusive
#print axioms suffix_product
#print axioms first_unit_coefficient
#print axioms prefix_annihilates
#print axioms first_unit_detects
#print axioms socle_iff_tail_zero
#print axioms all_socle_without_unit
#print axioms embedding_type
#print axioms tangent_gorenstein
#print axioms loop_gorenstein
end OdakeLocal72
