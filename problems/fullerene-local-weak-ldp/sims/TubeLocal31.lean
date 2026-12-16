import Std

set_option warningAsError true

namespace TubeLocal31

abbrev Vertex := Int × Nat
abbrev Relation := Vertex → Vertex → Prop

/-- An undirected n-cycle on labels 0,...,n-1. -/
def cyc (n a b : Nat) : Prop :=
  a < n ∧ b < n ∧ (a+1=b ∨ b+1=a ∨ (a=0 ∧ b+1=n) ∨ (b=0 ∧ a+1=n))

def ring (u v : Vertex) : Prop := u.1 = v.1 ∧ cyc 10 u.2 v.2

def stitch (u v : Vertex) : Prop :=
  u.1+1=v.1 ∧ u.2<10 ∧ v.2<10 ∧ u.2=v.2+1 ∧ v.2%2=0

def tube : Relation := fun u v => ring u v ∨ stitch u v ∨ stitch v u

def center (j : Int) (u v : Vertex) : Prop :=
  u.1=j ∧ v.1=j ∧ cyc 5 u.2 v.2

def spoke (j : Int) (b : Nat) (u v : Vertex) : Prop :=
  u.1=j ∧ v.1=(if b=0 then j+1 else j-1) ∧ u.2<5 ∧ v.2=2*u.2+b

def left : Relation := fun u v =>
  (0≤u.1 ∧ 0≤v.1 ∧ tube u v) ∨ center (-1) u v ∨
    spoke (-1) 0 u v ∨ spoke (-1) 0 v u

def finite (k : Int) : Relation := fun u v =>
  (u.1≤k ∧ v.1≤k ∧ left u v) ∨ center (k+1) u v ∨
    spoke (k+1) 1 u v ∨ spoke (k+1) 1 v u

/-- Each edge moves at most one layer. -/
def Bounded (R : Relation) : Prop :=
  ∀ u v, R u v → u.1-1 ≤ v.1 ∧ v.1≤u.1+1

theorem tube_bounded : Bounded tube := by
  intro u v h
  simp only [tube, ring, stitch] at h
  rcases h with h | h | h <;> omega

theorem left_bounded : Bounded left := by
  intro u v h
  simp only [left] at h
  rcases h with h | h | h | h
  · exact tube_bounded u v h.2.2
  · simp [center] at h; omega
  · simp [spoke] at h; omega
  · simp [spoke] at h; omega

theorem finite_bounded (k : Int) : Bounded (finite k) := by
  intro u v h
  simp only [finite] at h
  rcases h with h | h | h | h
  · exact left_bounded u v h.2.2
  · simp [center] at h; omega
  · simp [spoke] at h; omega
  · simp [spoke] at h; omega

/-- Exact-length walks, with no graph-connectivity assumption. -/
inductive Walk (R : Relation) (u : Vertex) : Nat → Vertex → Prop
  | zero : Walk R u 0 u
  | snoc : Walk R u n v → R v w → Walk R u (n+1) w

theorem walk_bound {R : Relation} (hR : Bounded R) {u v : Vertex} {n : Nat}
    (h : Walk R u n v) : u.1-(n:Int)≤v.1 ∧ v.1≤u.1+(n:Int) := by
  induction h with
  | zero => simp
  | @snoc n v w hw he ih =>
    have hb := hR v w he
    omega

def Ball (R : Relation) (u : Vertex) (r : Nat) (v : Vertex) : Prop :=
  ∃ n ≤ r, Walk R u n v

def InSlab (u : Vertex) (r : Nat) (v : Vertex) : Prop :=
  u.1-(r:Int) ≤ v.1 ∧ v.1 ≤ u.1+(r:Int)

theorem walk_transfer {R S : Relation} {u : Vertex} {r : Nat}
    (hR : Bounded R)
    (ha : ∀ v w, InSlab u r v → InSlab u r w → (R v w → S v w))
    {n : Nat} {v : Vertex} (h : Walk R u n v) (hn : n≤r) : Walk S u n v := by
  induction h with
  | zero => exact Walk.zero
  | @snoc n v w hw he ih =>
    have hv := walk_bound hR hw
    have hb := hR v w he
    have hvr : InSlab u r v := by unfold InSlab; omega
    have hwr : InSlab u r w := by unfold InSlab; omega
    exact Walk.snoc (ih (by omega)) (ha v w hvr hwr he)

/-- Edge agreement on the radius-r layer slab implies literal equality
    of the two rooted induced balls, not only agreement of path counts. -/
theorem slab_ball {R S : Relation} {u : Vertex} {r : Nat}
    (hR : Bounded R) (hS : Bounded S)
    (ha : ∀ v w, InSlab u r v → InSlab u r w → (R v w ↔ S v w)) :
    (∀ v, Ball R u r v ↔ Ball S u r v) ∧
    (∀ v w, Ball R u r v → Ball R u r w → (R v w ↔ S v w)) := by
  constructor
  · intro v
    constructor
    · rintro ⟨n, hn, hw⟩
      exact ⟨n, hn, walk_transfer hR (fun a b ha1 hb1 => (ha a b ha1 hb1).mp) hw hn⟩
    · rintro ⟨n, hn, hw⟩
      exact ⟨n, hn, walk_transfer hS (fun a b ha1 hb1 => (ha a b ha1 hb1).mpr) hw hn⟩
  · intro v w hv hw
    rcases hv with ⟨nv, hn, hp⟩
    rcases hw with ⟨nw, hm, hq⟩
    have hvb := walk_bound hR hp
    have hwb := walk_bound hR hq
    apply ha
    · unfold InSlab; omega
    · unfold InSlab; omega

/-- Removing the far cap does not change edges in the remaining layers. -/
theorem finite_left_agree (k : Int) (u v : Vertex) (hu : u.1≤k) (hv : v.1≤k) :
    finite k u v ↔ left u v := by
  simp only [finite, hu, hv, true_and, center, spoke, ite_eq_right (by decide : ¬ (1:Nat)=0)]
  constructor
  · intro h
    rcases h with h | h | h | h <;> first | exact h | omega
  · intro h; exact Or.inl h

/-- The left cap is invisible in all nonnegative layers. -/
theorem left_tube_agree (u v : Vertex) (hu : 0≤u.1) (hv : 0≤v.1) :
    left u v ↔ tube u v := by
  simp only [left, hu, hv, true_and, center, spoke]
  constructor
  · intro h
    rcases h with h | h | h | h <;> first | exact h | omega
  · intro h; exact Or.inl h

theorem left_ball (k : Int) (u : Vertex) (r : Nat) (h : u.1+(r:Int)≤k) :
    (∀ v, Ball (finite k) u r v ↔ Ball left u r v) ∧
    (∀ v w, Ball (finite k) u r v → Ball (finite k) u r w →
      (finite k v w ↔ left v w)) := by
  apply slab_ball (finite_bounded k) left_bounded
  intro v w hv hw
  unfold InSlab at hv hw
  exact finite_left_agree k v w (by omega) (by omega)

theorem middle_ball (k : Int) (u : Vertex) (r : Nat)
    (hl : (r:Int)≤u.1) (hr : u.1+(r:Int)≤k) :
    (∀ v, Ball (finite k) u r v ↔ Ball tube u r v) ∧
    (∀ v w, Ball (finite k) u r v → Ball (finite k) u r w →
      (finite k v w ↔ tube v w)) := by
  apply slab_ball (finite_bounded k) tube_bounded
  intro v w hv hw
  unfold InSlab at hv hw
  exact (finite_left_agree k v w (by omega) (by omega)).trans
    (left_tube_agree v w (by omega) (by omega))

/-- The three regions partition all ring levels, with disjoint end
    collars when k>=2r. The count 2*(10r+5) includes central pentagons. -/
theorem three_regions (k j r : Nat) (_hj : j≤k) (hk : 2*r≤k) :
    (j<r ∨ (r≤j ∧ j+r≤k) ∨ k<j+r) ∧ ¬(j<r ∧ k<j+r) := by omega

theorem collar_mass (k r : Nat) (hk : 2*r≤k) :
    10*(k+1)+10 = (10*(k+1-2*r)) + 2*(10*r+5) := by omega

/-- Actual vertices of the finite tube: the two centers and k+1 decagons. -/
def Valid (k : Int) (u : Vertex) : Prop :=
  ((u.1 = -1 ∨ u.1 = k+1) ∧ u.2<5) ∨ (0≤u.1 ∧ u.1≤k ∧ u.2<10)

def reflect (k : Int) (u : Vertex) : Vertex :=
  (k-u.1, if u.1 = -1 ∨ u.1=k+1 then 4-u.2 else 9-u.2)

theorem cyc_reflect (n a b : Nat) (ha : a<n) (hb : b<n) :
    cyc n (n-1-a) (n-1-b) ↔ cyc n a b := by
  unfold cyc; omega

theorem valid_reflect (k : Int) (_hk : 0≤k) (u : Vertex) (hu : Valid k u) :
    Valid k (reflect k u) := by
  unfold Valid at *
  unfold reflect
  dsimp
  split <;> omega

theorem reflect_involution (k : Int) (_hk : 0≤k) (u : Vertex) (hu : Valid k u) :
    reflect k (reflect k u) = u := by
  unfold Valid at hu
  unfold reflect
  apply Prod.ext
  · omega
  · dsimp
    split <;> split <;> omega

/-- The tube formula is invariant under reversal of layers and labels. -/
def flip (a : Int) (u : Vertex) : Vertex := (a-u.1, 9-u.2)

theorem tube_flip (a : Int) (u v : Vertex) (hu : u.2<10) (hv : v.2<10) :
    tube (flip a u) (flip a v) ↔ tube u v := by
  simp only [tube, ring, stitch, flip]
  rw [show cyc 10 (9-u.2) (9-v.2) ↔ cyc 10 u.2 v.2 from cyc_reflect 10 u.2 v.2 hu hv]
  by_cases h : cyc 10 u.2 v.2 <;> simp [h] <;> omega

theorem tube_translate (a : Int) (u v : Vertex) :
    tube (a+u.1,u.2) (a+v.1,v.2) ↔ tube u v := by
  simp only [tube, ring, stitch]
  by_cases h : cyc 10 u.2 v.2 <;> simp [h] <;> omega

theorem cyc_rotate (a b : Nat) (ha : a<10) (hb : b<10) :
    cyc 10 ((a+2)%10) ((b+2)%10) ↔ cyc 10 a b := by
  unfold cyc; omega

theorem tube_rotate (u v : Vertex) (hu : u.2<10) (hv : v.2<10) :
    tube (u.1,(u.2+2)%10) (v.1,(v.2+2)%10) ↔ tube u v := by
  simp only [tube, ring, stitch]
  rw [cyc_rotate u.2 v.2 hu hv]
  by_cases h : cyc 10 u.2 v.2 <;> simp [h] <;> omega

/-- Formula for two vertices in ring layers. -/
theorem finite_ring_ring (k : Int) (u v : Vertex)
    (hu : 0≤u.1 ∧ u.1≤k) (hv : 0≤v.1 ∧ v.1≤k) :
    finite k u v ↔ tube u v :=
  (finite_left_agree k u v hu.2 hv.2).trans (left_tube_agree u v hu.1 hv.1)

/-- Formula for vertices of the two cap centers. -/
theorem finite_centers (k : Int) (hk : 0≤k) (u v : Vertex)
    (hu : u.1 = -1 ∨ u.1=k+1) (hv : v.1 = -1 ∨ v.1=k+1) :
    finite k u v ↔ u.1=v.1 ∧ cyc 5 u.2 v.2 := by
  unfold finite left center spoke
  rcases hu with hu|hu <;> rcases hv with hv|hv <;>
    by_cases h : cyc 5 u.2 v.2 <;> simp [hu,hv,h,tube,ring,stitch] <;> omega

/-- Formula for one center vertex and one ring vertex. -/
theorem finite_center_ring (k : Int) (hk : 0≤k) (u v : Vertex)
    (hu : u.1 = -1 ∨ u.1=k+1) (hv : 0≤v.1 ∧ v.1≤k) :
    finite k u v ↔
      (u.1 = -1 ∧ v.1=0 ∧ u.2<5 ∧ v.2=2*u.2) ∨
      (u.1 = k+1 ∧ v.1=k ∧ u.2<5 ∧ v.2=2*u.2+1) := by
  unfold finite left center spoke
  rcases hu with hu|hu <;> simp [hu,tube,ring,stitch] <;> omega

theorem cyc_symm (n a b : Nat) : cyc n a b ↔ cyc n b a := by
  unfold cyc; omega

theorem tube_symm (u v : Vertex) : tube u v ↔ tube v u := by
  unfold tube ring
  rw [cyc_symm 10 u.2 v.2]
  constructor <;> intro h <;> rcases h with h|h|h
  · exact Or.inl ⟨h.1.symm,h.2⟩
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)
  · exact Or.inl ⟨h.1.symm,h.2⟩
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)

theorem finite_symm (k : Int) (u v : Vertex) : finite k u v ↔ finite k v u := by
  unfold finite left center
  rw [tube_symm u v, cyc_symm 5 u.2 v.2]
  simp only [and_left_comm, or_comm]

/-- Reversal really preserves every edge type on the valid finite graph. -/
theorem finite_reflect (k : Int) (hk : 0≤k) (u v : Vertex)
    (hu : Valid k u) (hv : Valid k v) :
    finite k (reflect k u) (reflect k v) ↔ finite k u v := by
  unfold Valid at hu hv
  rcases hu with ⟨huc,hul⟩|⟨hu0,huk,hul⟩ <;>
    rcases hv with ⟨hvc,hvl⟩|⟨hv0,hvk,hvl⟩
  · have hu' : (reflect k u).1 = -1 ∨ (reflect k u).1=k+1 := by unfold reflect; omega
    have hv' : (reflect k v).1 = -1 ∨ (reflect k v).1=k+1 := by unfold reflect; omega
    rw [finite_centers k hk _ _ hu' hv', finite_centers k hk u v huc hvc]
    simp [reflect,huc,hvc]
    rw [show cyc 5 (4-u.2) (4-v.2) ↔ cyc 5 u.2 v.2 from cyc_reflect 5 u.2 v.2 hul hvl]
    by_cases h : cyc 5 u.2 v.2 <;> simp [h] <;> omega
  · have hu' : (reflect k u).1 = -1 ∨ (reflect k u).1=k+1 := by unfold reflect; omega
    have hv' : 0≤(reflect k v).1 ∧ (reflect k v).1≤k := by unfold reflect; omega
    rw [finite_center_ring k hk _ _ hu' hv', finite_center_ring k hk u v huc ⟨hv0,hvk⟩]
    have hv'' : ¬ (v.1 = -1 ∨ v.1 = k+1) := by omega
    simp [reflect,huc,hv'']; omega
  · have hv' : (reflect k v).1 = -1 ∨ (reflect k v).1=k+1 := by unfold reflect; omega
    have hu' : 0≤(reflect k u).1 ∧ (reflect k u).1≤k := by unfold reflect; omega
    rw [finite_symm k (reflect k u) (reflect k v), finite_symm k u v,
      finite_center_ring k hk _ _ hv' hu', finite_center_ring k hk v u hvc ⟨hu0,huk⟩]
    have hu'' : ¬ (u.1 = -1 ∨ u.1 = k+1) := by omega
    simp [reflect,hvc,hu'']; omega
  · have hu' : 0≤(reflect k u).1 ∧ (reflect k u).1≤k := by unfold reflect; omega
    have hv' : 0≤(reflect k v).1 ∧ (reflect k v).1≤k := by unfold reflect; omega
    rw [finite_ring_ring k _ _ hu' hv', finite_ring_ring k u v ⟨hu0,huk⟩ ⟨hv0,hvk⟩]
    have hu'' : ¬ (u.1 = -1 ∨ u.1 = k+1) := by omega
    have hv'' : ¬ (v.1 = -1 ∨ v.1 = k+1) := by omega
    simpa [reflect,hu'',hv'',flip] using tube_flip k u v hul hvl

#print axioms tube_bounded
#print axioms left_bounded
#print axioms finite_bounded
#print axioms walk_bound
#print axioms walk_transfer
#print axioms slab_ball
#print axioms finite_left_agree
#print axioms left_tube_agree
#print axioms left_ball
#print axioms middle_ball
#print axioms three_regions
#print axioms collar_mass
#print axioms cyc_reflect
#print axioms valid_reflect
#print axioms reflect_involution
#print axioms tube_flip
#print axioms tube_translate
#print axioms cyc_rotate
#print axioms tube_rotate
#print axioms finite_reflect

end TubeLocal31
