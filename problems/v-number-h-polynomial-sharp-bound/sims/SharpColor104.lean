import Std

namespace SharpColor104

-- Exact source graph predicate, without cardinality or decidability assumptions.
def Indep {V : Type} (E : V -> V -> Prop) (U : V -> Prop) : Prop :=
  forall x y, U x -> U y -> Not (E x y)

def Closed {V : Type} (E : V -> V -> Prop) (U : V -> Prop) (x : V) : Prop :=
  U x \/ Exists (fun y => U y /\ E x y)

def Isolation {V : Type} (E : V -> V -> Prop) (U : V -> Prop) : Prop :=
  Indep E U /\ forall x y, E x y -> Closed E U x \/ Closed E U y

def Residual {V : Type} (E : V -> V -> Prop) (U : V -> Prop) (x y : V) : Prop :=
  E x y /\ Not (Closed E U x) /\ Not (Closed E U y)

theorem isolation_iff_open_cover {V : Type} (E : V -> V -> Prop)
    (sym : forall x y, E x y -> E y x) (U : V -> Prop) :
    Isolation E U <-> Indep E U /\ forall x y, E x y ->
      (Exists (fun z => U z /\ E x z)) \/ (Exists (fun z => U z /\ E y z)) := by
  constructor
  · intro h
    refine ⟨h.1, ?_⟩
    intro x y he
    rcases h.2 x y he with hx | hy
    · rcases hx with hx | hx
      · exact Or.inr ⟨x, hx, sym x y he⟩
      · exact Or.inl hx
    · rcases hy with hy | hy
      · exact Or.inl ⟨y, hy, he⟩
      · exact Or.inr hy
  · intro h
    refine ⟨h.1, ?_⟩
    intro x y he
    rcases h.2 x y he with hx | hy
    · exact Or.inl (Or.inr hx)
    · exact Or.inr (Or.inr hy)

theorem residual_extension {V : Type} (E : V -> V -> Prop)
    (sym : forall x y, E x y -> E y x) (U W : V -> Prop)
    (hu : Indep E U) (hw : Isolation (Residual E U) W)
    (out : forall x, W x -> Not (Closed E U x)) :
    Isolation E (fun x => U x \/ W x) := by
  refine ⟨?_, ?_⟩
  · intro x y hx hy he
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact hu x y hx hy he
    · exact out y hy (Or.inr ⟨x, hx, sym x y he⟩)
    · exact out x hx (Or.inr ⟨y, hy, he⟩)
    · exact hw.1 x y hx hy ⟨he, out x hx, out y hy⟩
  · intro x y he
    have liftU : forall z, Closed E U z -> Closed E (fun a => U a \/ W a) z := by
      intro z hz
      rcases hz with hz | ⟨w, hw, hzw⟩
      · exact Or.inl (Or.inl hz)
      · exact Or.inr ⟨w, Or.inl hw, hzw⟩
    have liftW : forall z, Closed (Residual E U) W z ->
        Closed E (fun a => U a \/ W a) z := by
      intro z hz
      rcases hz with hz | ⟨w, hw, hzw⟩
      · exact Or.inl (Or.inr hz)
      · exact Or.inr ⟨w, Or.inr hw, hzw.1⟩
    by_cases hx : Closed E U x
    · exact Or.inl (liftU x hx)
    by_cases hy : Closed E U y
    · exact Or.inr (liftU y hy)
    rcases hw.2 x y ⟨he, hx, hy⟩ with hx' | hy'
    · exact Or.inl (liftW x hx')
    · exact Or.inr (liftW y hy')

-- All arithmetic is in Z: no truncated subtraction in deficit accounting.
theorem packing_loss (d2 d5one d5many r : Int)
    (_h2 : 0 <= d2) (h1 : 0 <= d5one) (hm : 0 <= d5many)
    (hr : d2 + d5one + 2*d5many <= r) :
    2*d2 + d5one + 3*d5many <= 2*r := by omega

theorem packing_loss_root_edge (d2 d5one d5many r : Int)
    (_h2 : 0 <= d2) (h1 : 0 <= d5one) (hm : 0 <= d5many)
    (hr : d2 + d5one + 2*d5many + 1 <= r) :
    2*d2 + d5one + 3*d5many <= 2*r-2 := by omega

theorem bad_penalty (q2 q5 gain loss owners r x : Int)
    (hgain : 2*q2+q5 <= gain+2*owners)
    (hmax : gain <= loss) (hloss : loss <= 2*r)
    (hcharge : r+owners <= x) : 2*q2+q5 <= 2*x := by omega

theorem bad_deficit (k x dh nb p : Int)
    (hk : 3 <= k) (hx : 0 <= x) (hind : nb-x-p <= k*dh)
    (hp : p <= 2*x) : nb <= k*(x+dh) := by
  have h := Int.mul_nonneg (show 0 <= k-3 by omega) hx
  rw [Int.sub_mul] at h
  rw [Int.mul_add]
  omega

theorem good_region (k a m2 m5 nb x dh c w delta n : Int)
    (hk : 3 <= k) (ha : 0 <= a) (hm5 : 0 <= m5)
    (hn : n = a+2*m2+5*m5+nb)
    (hcount : m2+m5-a <= k*(c-w))
    (hbad : nb <= k*(x+dh))
    (hext : a+m5+2*(c-w)+x+dh <= delta) :
    n+(k-3)*(a+m5) <= k*delta := by
  have hmul := Int.mul_le_mul_of_nonneg_left hext (show 0 <= k by omega)
  have hmargin := Int.mul_nonneg (show 0 <= k-3 by omega)
    (show 0 <= a+m5 by omega)
  rw [Int.sub_mul] at hmargin
  simp only [Int.mul_add, Int.mul_sub] at hmul hmargin hcount hbad
  simp only [Int.mul_left_comm k 2] at hmul
  simp only [Int.sub_mul, Int.mul_add]
  omega

theorem pure_region (k d dh delta n p : Int)
    (hk : 0 <= k) (hind : n-(d+1)-p <= k*dh)
    (hext : d-1+dh <= delta) (hp : p <= 2*d)
    (hdegree : k+1 <= (k-3)*d) : n <= k*delta := by
  have hmul := Int.mul_le_mul_of_nonneg_left hext hk
  simp only [Int.mul_add, Int.mul_sub, Int.mul_one, Int.sub_mul] at hmul hdegree
  omega

theorem pure_degree_ge (k d : Int) (hk : 5 <= k) (hd : 3 <= d) :
    k+1 <= (k-3)*d := by
  have h := Int.mul_nonneg (show 0 <= k-5 by omega) (show 0 <= d-3 by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h
  rw [Int.sub_mul]
  omega

theorem pure_degree_four_color (d : Int) (hd : 5 <= d) :
    (4:Int)+1 <= (4-3)*d := by omega

theorem pure_four_pivot (dh delta n p : Int)
    (hind : n-5-p <= 4*dh) (hext : 3+dh <= delta) (hp : p <= 7) :
    n <= 4*delta := by omega

-- If the degree-four case is not settled by the preceding bound, the
-- replacement packing must preserve maximum weight and lie in the residual.
theorem repack_eq (p gain loss : Int) (hp : 8 <= p)
    (hpen : p <= gain) (hmax : gain <= loss) (hloss : loss <= 8) :
    gain = loss := by omega

theorem subcubic_large (n v k : Int)
    (hn : 8 <= n) (hk : 4 <= k) (hv : 3*v <= n+1) :
    n <= k*(n-2*v) := by
  have hd : 0 <= n-2*v := by omega
  have h := Int.mul_nonneg (show 0 <= k-4 by omega) hd
  rw [Int.sub_mul] at h
  omega

theorem source_bound (k n v : Int) (_hk : 0 <= k)
    (h : n <= k*(n-2*v)) : 2*k*v <= (k-1)*n := by
  rw [Int.mul_sub, Int.mul_left_comm k 2] at h
  rw [Int.sub_mul, Int.mul_assoc]
  omega

#print axioms isolation_iff_open_cover
#print axioms residual_extension
#print axioms packing_loss
#print axioms packing_loss_root_edge
#print axioms bad_penalty
#print axioms bad_deficit
#print axioms good_region
#print axioms pure_region
#print axioms pure_degree_ge
#print axioms pure_degree_four_color
#print axioms pure_four_pivot
#print axioms repack_eq
#print axioms subcubic_large
#print axioms source_bound

end SharpColor104
