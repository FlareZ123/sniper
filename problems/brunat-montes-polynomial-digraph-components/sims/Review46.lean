import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace PolynomialGraphs46
abbrev C := Rat × Rat

def add (x y : C) : C := (x.1+y.1, x.2+y.2)
def sub (x y : C) : C := (x.1-y.1, x.2-y.2)
def mul (x y : C) : C := (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1)
def zero : C := (0,0)
def neg (x : C) : C := (-x.1,-x.2)

def norm (x : C) : Rat := x.1*x.1+x.2*x.2

theorem sq_nonneg (a : Rat) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -a := by grind
    have h'' := Rat.mul_nonneg h' h'
    grind

theorem norm_ne_zero {x : C} (h : x ≠ zero) : norm x ≠ 0 := by
  rcases x with ⟨a,b⟩
  simp [norm,zero] at *
  intro hz
  have ha := sq_nonneg a
  have hb := sq_nonneg b
  have h1 : a*a=0 := by grind
  have h2 : b*b=0 := by grind
  exact h ((Rat.mul_eq_zero.mp h1).elim id id) ((Rat.mul_eq_zero.mp h2).elim id id)

theorem linear_unique (a b x y : C) (ha : a ≠ zero)
    (hx : add (mul a x) b = zero) (hy : add (mul a y) b = zero) : x=y := by
  have hn := norm_ne_zero ha
  rcases a with ⟨ar,ai⟩
  rcases b with ⟨br,bi⟩
  rcases x with ⟨xr,xi⟩
  rcases y with ⟨yr,yi⟩
  simp [norm,add,mul,zero] at *
  constructor
  · change xr = yr
    have h : (ar*ar+ai*ai)*(xr-yr)=0 := by grind
    grind
  · change xi = yi
    have h : (ar*ar+ai*ai)*(xi-yi)=0 := by grind
    grind

structure Factor where
  c : C
  b : C
  d : C
  deriving DecidableEq, Repr, Inhabited

def val (f : Factor) (x y : C) : C := add (mul (add (mul f.c x) f.b) y) (add (mul f.b x) f.d)
def lead (f : Factor) (x : C) : C := add (mul f.c x) f.b

def factors : Fin 3 → Factor := fun i => (#[⟨(1,0),(-1,0),(-1,0)⟩,⟨(-1,4),(0,1),(1,0)⟩,⟨(-1,-4),(0,-1),(1,0)⟩] : Array Factor)[i.val]!

def Edge (F : Fin 3 → Factor) (x y : C) : Prop := ∃ j, val (F j) x y = zero

theorem val_symm (f : Factor) (x y : C) : val f x y = val f y x := by
  rcases f with ⟨⟨cr,ci⟩,⟨br,bi⟩,⟨dr,di⟩⟩
  rcases x with ⟨xr,xi⟩
  rcases y with ⟨yr,yi⟩
  simp [val,add,mul]
  constructor <;> grind

theorem Edge.symm {F : Fin 3 → Factor} {x y : C} (h : Edge F x y) : Edge F y x := by
  obtain ⟨j,hj⟩ := h
  exact ⟨j,(val_symm _ _ _).symm.trans hj⟩

inductive Reach (F : Fin 3 → Factor) (x : C) : C → Prop
  | refl : Reach F x x
  | step {y z : C} : Reach F x y → Edge F y z → Reach F x z

def Good (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n) : Prop :=
  (∀ i k, p i = p k → i=k) ∧
  (∀ i j, lead (F j) (p i) ≠ zero ∧ val (F j) (p i) (p (nb i j)) = zero ∧ nb i j ≠ i) ∧
  (∀ i j k, nb i j = nb i k → j=k) ∧
  (∀ i, i.val > 0 → ∃ j, (nb i j).val < i.val)

instance (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n) : Decidable (Good F p nb) := by
  unfold Good
  infer_instance

theorem all_roots (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n)
    (h : Good F p nb) (i : Fin n) (y : C) : Edge F (p i) y ↔ ∃ j, y = p (nb i j) := by
  constructor
  · rintro ⟨j,hj⟩
    refine ⟨j,?_⟩
    exact linear_unique (lead (F j) (p i)) (add (mul (F j).b (p i)) (F j).d) y (p (nb i j)) (h.2.1 i j).1 hj (h.2.1 i j).2.1
  · rintro ⟨j,rfl⟩
    exact ⟨j,(h.2.1 i j).2.1⟩

theorem no_loop (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n)
    (h : Good F p nb) (i : Fin n) : ¬ Edge F (p i) (p i) := by
  intro he
  obtain ⟨j,hj⟩ := (all_roots F p nb h i (p i)).mp he
  exact (h.2.1 i j).2.2 (h.1 _ _ hj.symm)

theorem distinct_roots (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n)
    (h : Good F p nb) (i : Fin n) (j k : Fin 3) : p (nb i j) = p (nb i k) → j=k :=
  fun he => h.2.2.1 i j k (h.1 _ _ he)

theorem reach_stays (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n)
    (h : Good F p nb) (i : Fin n) {y : C} (hr : Reach F (p i) y) : ∃ k, y = p k := by
  induction hr with
  | refl => exact ⟨i,rfl⟩
  | @step a b _ he ih =>
    obtain ⟨k,rfl⟩ := ih
    obtain ⟨j,hj⟩ := (all_roots F p nb h k b).mp he
    exact ⟨nb k j,hj⟩

theorem reach_all (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n)
    (h : Good F p nb) (r : Fin n) (hr : r.val=0) (i : Fin n) : Reach F (p r) (p i) := by
  if hi : i.val=0 then
    have e : i=r := Fin.ext (hi.trans hr.symm)
    rw [e]
    exact Reach.refl
  else
    obtain ⟨j,hj⟩ := h.2.2.2 i (by omega)
    have hp := reach_all F p nb h r hr (nb i j)
    exact Reach.step hp (Edge.symm ⟨j,(h.2.1 i j).2.1⟩)
termination_by i.val

theorem whole_component (F : Fin 3 → Factor) {n : Nat} (p : Fin n → C) (nb : Fin n → Fin 3 → Fin n)
    (h : Good F p nb) (r : Fin n) (hr : r.val=0) (y : C) : Reach F (p r) y ↔ ∃ i, y=p i := by
  constructor
  · exact reach_stays F p nb h r
  · rintro ⟨i,rfl⟩
    exact reach_all F p nb h r hr i

def authorFactors : Fin 3 → Factor := fun i => (#[⟨(-4,1),(-2,0),(-1,0)⟩,⟨(1,0),(-1,0),(-1,0)⟩,⟨(-5,4),(-2,1),(-1,0)⟩] : Array Factor)[i.val]!

def integer6 : Fin 6 → C := fun i => (#[(0,0),(-1,0),(0,1),(0,-1),((-2/5),(-1/5)),((-2/5),(1/5))] : Array C)[i.val]!
def integer6Nb : Fin 6 → Fin 3 → Fin 6 := fun i j => (#[#[1,2,3],#[0,4,5],#[3,0,4],#[2,5,0],#[5,1,2],#[4,3,1]] : Array (Array (Fin 6)))[i.val]![j.val]!
theorem integer6Good : Good factors integer6 integer6Nb := by decide +kernel
theorem integer6Whole (y : C) : Reach factors (integer6 0) y ↔ ∃ i, y = integer6 i := whole_component factors integer6 integer6Nb integer6Good 0 rfl y

def integer24 : Fin 24 → C := fun i => (#[((1/2),0),(-3,0),((-4/37),(13/37)),((-4/37),(-13/37)),((-18/65),(-1/65)),((-18/65),(1/65)),((-16/25),(-13/25)),((-18/29),(-13/29)),((-16/25),(13/25)),((-18/29),(13/29)),((-30/53),(1/53)),(-4,1),((-30/53),(-1/53)),(-4,-1),((-1/10),(3/10)),((-6/41),(13/41)),((-3/5),0),((-1/10),(-3/10)),((-6/41),(-13/41)),((-9/13),(6/13)),((8/13),(-1/13)),((-1/4),0),((-9/13),(-6/13)),((8/13),(1/13))] : Array C)[i.val]!
def integer24Nb : Fin 24 → Fin 3 → Fin 24 := fun i j => (#[#[1,2,3],#[0,4,5],#[6,0,7],#[8,9,0],#[10,1,11],#[12,13,1],#[2,10,14],#[15,16,2],#[3,17,12],#[18,3,16],#[4,6,19],#[20,21,4],#[5,22,8],#[23,5,21],#[22,23,6],#[7,20,22],#[21,7,9],#[19,8,20],#[9,19,23],#[17,18,10],#[11,15,17],#[16,11,13],#[14,12,15],#[13,14,18]] : Array (Array (Fin 24)))[i.val]![j.val]!
theorem integer24Good : Good factors integer24 integer24Nb := by decide +kernel
theorem integer24Whole (y : C) : Reach factors (integer24 0) y ↔ ∃ i, y = integer24 i := whole_component factors integer24 integer24Nb integer24Good 0 rfl y
theorem integerDisjoint : ∀ i j, integer6 i ≠ integer24 j := by decide +kernel

def author6 : Fin 6 → C := fun i => (#[(0,0),((-1/2),0),(-1,0),((-2/5),(-1/5)),((-1/3),0),((-2/5),(1/5))] : Array C)[i.val]!
def author6Nb : Fin 6 → Fin 3 → Fin 6 := fun i j => (#[#[1,2,3],#[0,4,5],#[3,0,4],#[2,5,0],#[5,1,2],#[4,3,1]] : Array (Array (Fin 6)))[i.val]![j.val]!
theorem author6Good : Good authorFactors author6 author6Nb := by decide +kernel
theorem author6Whole (y : C) : Reach authorFactors (author6 0) y ↔ ∃ i, y = author6 i := whole_component authorFactors author6 author6Nb author6Good 0 rfl y

def author24 : Fin 24 → C := fun i => (#[((1/2),0),((-32/65),(-4/65)),(-3,0),((-14/39),(-5/39)),((-49/145),(8/145)),((-18/61),(15/61)),((-50/109),(-15/109)),((-49/145),(-8/145)),((-19/25),(8/25)),((-50/109),(15/109)),((-14/39),(5/39)),((-5/7),0),((-5/13),0),((-26/53),(-15/53)),((-1/10),(1/5)),((-26/53),(15/53)),((-32/65),(4/65)),((-1/10),(-1/5)),((-3/11),0),((-4/7),0),((-18/61),(-15/61)),((-1/6),0),((-4/9),0),((-19/25),(-8/25))] : Array C)[i.val]!
def author24Nb : Fin 24 → Fin 3 → Fin 24 := fun i j => (#[#[1,2,3],#[0,4,5],#[6,0,7],#[8,9,0],#[10,1,11],#[12,13,1],#[2,10,14],#[15,16,2],#[3,17,12],#[18,3,16],#[4,6,19],#[20,21,4],#[5,22,8],#[23,5,21],#[22,23,6],#[7,20,22],#[21,7,9],#[19,8,20],#[9,19,23],#[17,18,10],#[11,15,17],#[16,11,13],#[14,12,15],#[13,14,18]] : Array (Array (Fin 24)))[i.val]![j.val]!
theorem author24Good : Good authorFactors author24 author24Nb := by decide +kernel
theorem author24Whole (y : C) : Reach authorFactors (author24 0) y ↔ ∃ i, y = author24 i := whole_component authorFactors author24 author24Nb author24Good 0 rfl y
theorem authorDisjoint : ∀ i j, author6 i ≠ author24 j := by decide +kernel

end PolynomialGraphs46

#print axioms PolynomialGraphs46.whole_component
#print axioms PolynomialGraphs46.author6Good
#print axioms PolynomialGraphs46.author24Good
#print axioms PolynomialGraphs46.integer6Good
#print axioms PolynomialGraphs46.integer24Good
#print axioms PolynomialGraphs46.authorDisjoint
#print axioms PolynomialGraphs46.integerDisjoint
