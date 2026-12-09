import Std
open Lean.Grind Std
namespace SymmetricRank36
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A finite-coordinate Euclidean model over an ordered field.
abbrev Vec (R : Type) (n : Nat) := Fin n → R

def vsum : {n : Nat} → Vec R n → R
  | 0, _ => 0
  | n+1, f => f 0 + vsum (fun i : Fin n => f i.succ)

def dot {n : Nat} (x y : Vec R n) : R := vsum (fun i => x i * y i)
def normSq {n : Nat} (x : Vec R n) : R := dot x x
def zeroV {n : Nat} : Vec R n := fun _ => 0
def addV {n : Nat} (x y : Vec R n) : Vec R n := fun i => x i + y i
def scaleV {n : Nat} (a : R) (x : Vec R n) : Vec R n := fun i => a * x i
def subV {n : Nat} (x y : Vec R n) : Vec R n := addV x (scaleV (-1) y)

theorem sq_nonneg (a : R) : 0 ≤ a*a := by
  rcases (Std.le_total (a := (0 : R)) (b := a)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem vsum_add {n : Nat} (f g : Vec R n) :
    vsum (fun i => f i + g i) = vsum f + vsum g := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    rw [ih]
    grind

theorem vsum_scale {n : Nat} (a : R) (f : Vec R n) :
    vsum (fun i => a * f i) = a * vsum f := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    rw [ih]
    grind

theorem vsum_zero (n : Nat) : vsum (fun _ : Fin n => (0:R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [vsum, ih]; grind

theorem vsum_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i) : 0 ≤ vsum f := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    have ht := ih (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    grind

theorem vsum_eq_zero_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i)
    (hz : vsum f = 0) : ∀ i, f i = 0 := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    simp only [vsum] at hz
    have ht := vsum_nonneg (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    have h0 : f 0 = 0 := by grind
    have htail : vsum (fun i : Fin n => f i.succ) = 0 := by grind
    exact Fin.cases h0 (ih _ (fun i => h i.succ) htail)

theorem dot_comm {n : Nat} (x y : Vec R n) : dot x y = dot y x := by
  unfold dot
  congr 1
  funext i
  grind

theorem dot_add {n : Nat} (x y z : Vec R n) :
    dot (addV x y) z = dot x z + dot y z := by
  unfold dot addV
  have he : (fun i => (x i + y i) * z i) = (fun i => x i * z i + y i * z i) := by
    funext i; grind
  rw [he, vsum_add]

theorem dot_scale {n : Nat} (a : R) (x y : Vec R n) :
    dot (scaleV a x) y = a * dot x y := by
  unfold dot scaleV
  have he : (fun i => a * x i * y i) = (fun i => a * (x i * y i)) := by
    funext i; grind
  rw [he, vsum_scale]

theorem dot_add_right {n : Nat} (x y z : Vec R n) :
    dot x (addV y z) = dot x y + dot x z := by
  rw [dot_comm x (addV y z), dot_add, dot_comm y x, dot_comm z x]

theorem dot_scale_right {n : Nat} (a : R) (x y : Vec R n) :
    dot x (scaleV a y) = a * dot x y := by
  rw [dot_comm x (scaleV a y), dot_scale, dot_comm y x]

theorem dot_zero {n : Nat} (x : Vec R n) : dot zeroV x = 0 := by
  unfold dot zeroV
  have he : (fun i : Fin n => (0:R) * x i) = (fun _ => 0) := by funext i; grind
  rw [he, vsum_zero]

theorem norm_nonneg {n : Nat} (x : Vec R n) : 0 ≤ normSq x :=
  vsum_nonneg _ (fun i => sq_nonneg (x i))

theorem norm_zero {n : Nat} (x : Vec R n) (h : normSq x = 0) : x = zeroV := by
  have h' := vsum_eq_zero_nonneg (fun i => x i * x i) (fun i => sq_nonneg (x i)) h
  funext i
  have hi := h' i
  change x i = 0
  grind

theorem norm_pos {n : Nat} (x : Vec R n) (h : x ≠ zeroV) : 0 < normSq x := by
  have hn := norm_nonneg x
  have hz : normSq x ≠ 0 := fun h0 => h (norm_zero x h0)
  grind

theorem norm_scale {n : Nat} (a : R) (x : Vec R n) :
    normSq (scaleV a x) = a*a*normSq x := by
  unfold normSq
  rw [dot_scale, dot_scale_right]
  grind

theorem norm_add {n : Nat} (x y : Vec R n) :
    normSq (addV x y) = normSq x + 2*dot x y + normSq y := by
  unfold normSq
  rw [dot_add, dot_add_right, dot_add_right, dot_comm y x]
  grind

theorem norm_sub {n : Nat} (x y : Vec R n) :
    normSq (subV x y) = normSq x - 2*dot x y + normSq y := by
  unfold subV
  rw [norm_add, dot_scale_right, norm_scale]
  grind

theorem dot_sub {n : Nat} (x y z : Vec R n) :
    dot (subV x y) z = dot x z - dot y z := by
  unfold subV
  rw [dot_add, dot_scale]
  grind

-- A coordinate basis and finite sum identities used for dimension bounds.
def coord {n : Nat} (j : Fin n) : Vec R n := fun i => if i=j then 1 else 0

theorem vsum_delta {n : Nat} (f : Vec R n) (j : Fin n) :
    vsum (fun i => if i=j then f i else 0) = f j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [vsum, Fin.succ_ne_zero, vsum_zero]
      grind
    · simp only [vsum, Ne.symm (Fin.succ_ne_zero j), ite_false, Fin.succ_inj]
      rw [ih (fun i => f i.succ) j]
      grind

theorem dot_coord {n : Nat} (x : Vec R n) (j : Fin n) : dot x (coord j) = x j := by
  unfold dot coord
  have he : (fun i => x i * (if i=j then 1 else 0)) = (fun i => if i=j then x i else 0) := by
    funext i
    split <;> grind
  rw [he, vsum_delta]

theorem norm_coord {n : Nat} (j : Fin n) : normSq (coord (R:=R) j) = 1 := by
  unfold normSq
  rw [dot_coord]
  simp [coord]

theorem vsum_swap {m n : Nat} (f : Fin m → Fin n → R) :
    vsum (fun i => vsum (f i)) = vsum (fun j => vsum (fun i => f i j)) := by
  induction m with
  | zero => simp [vsum, vsum_zero]
  | succ m ih =>
    change vsum (f 0) + vsum (fun i : Fin m => vsum (f i.succ)) =
      vsum (fun j => f 0 j + vsum (fun i : Fin m => f i.succ j))
    rw [ih, vsum_add]

-- Finite linear combinations; recursion on the number of terms.
def vcomb {n : Nat} : {m : Nat} → (Fin m → Vec R n) → Vec R m → Vec R n
  | 0, _, _ => zeroV
  | m+1, e, c => addV (scaleV (c 0) (e 0)) (vcomb (fun i : Fin m => e i.succ) (fun i => c i.succ))

theorem dot_comb {m n : Nat} (e : Fin m → Vec R n) (c : Vec R m) (x : Vec R n) :
    dot (vcomb e c) x = vsum (fun i => c i * dot (e i) x) := by
  induction m with
  | zero => simp [vcomb, vsum, dot_zero]
  | succ m ih => simp only [vcomb, vsum, dot_add, dot_scale, ih]

theorem dot_comb_right {m n : Nat} (e : Fin m → Vec R n) (c : Vec R m) (x : Vec R n) :
    dot x (vcomb e c) = vsum (fun i => c i * dot x (e i)) := by
  rw [dot_comm x (vcomb e c), dot_comb]
  congr 1
  funext i
  rw [dot_comm]

-- Bessel's inequality for nonzero pairwise orthogonal vectors. No square-root axiom.
theorem bessel {m n : Nat} (e : Fin m → Vec R n)
    (hp : ∀ i, 0 < normSq (e i))
    (ho : ∀ i j, i ≠ j → dot (e i) (e j) = 0)
    (x : Vec R n) :
    vsum (fun i => dot x (e i)*dot x (e i)/normSq (e i)) ≤ normSq x := by
  let c : Vec R m := fun i => dot x (e i) / normSq (e i)
  let p := vcomb e c
  have hc : ∀ i, c i * normSq (e i) = dot x (e i) := by
    intro i
    have hn : normSq (e i) ≠ 0 := by have := hp i; grind
    exact Field.div_mul_cancel hn
  have hpi : ∀ i, dot p (e i) = dot x (e i) := by
    intro i
    dsimp [p]
    rw [dot_comb]
    have he : (fun j => c j * dot (e j) (e i)) = (fun j => if j=i then c j * normSq (e j) else 0) := by
      funext j
      by_cases hj : j=i
      · subst j; simp [normSq]
      · rw [ite_eq_right hj, ho j i hj]; grind
    rw [he, vsum_delta, hc]
  have hpx : dot p x = vsum (fun i => c i * dot x (e i)) := by
    rw [dot_comb]
    congr 1
    funext i
    rw [dot_comm]
  have hpp : normSq p = dot p x := by
    unfold normSq
    conv => lhs; rw [show p = vcomb e c from rfl, dot_comb_right]
    rw [hpx]
    congr 1
    funext i
    rw [hpi]
  have hnon := norm_nonneg (subV x p)
  rw [norm_sub, hpp, dot_comm x p, hpx] at hnon
  have hle : vsum (fun i => c i * dot x (e i)) ≤ normSq x := by grind
  have he : (fun i => c i * dot x (e i)) = (fun i => dot x (e i)*dot x (e i)/normSq (e i)) := by
    funext i
    dsimp [c]
    grind
  rw [he] at hle
  exact hle

-- A direct trace proof: no more nonzero orthogonal vectors than coordinates.
-- The sum of the coordinate-wise Bessel bounds gives m ≤ n (as a field inequality).
theorem vsum_le {n : Nat} (f g : Vec R n) (h : ∀ i, f i ≤ g i) : vsum f ≤ vsum g := by
  induction n with
  | zero => simp [vsum]
  | succ n ih =>
    simp only [vsum]
    have hh := h 0
    have ht := ih _ _ (fun i => h i.succ)
    grind

theorem orthogonal_count {m n : Nat} (e : Fin m → Vec R n)
    (hp : ∀ i, 0 < normSq (e i))
    (ho : ∀ i j, i ≠ j → dot (e i) (e j) = 0) : vsum (fun _ : Fin m => (1:R)) ≤ vsum (fun _ : Fin n => (1:R)) := by
  have hb : ∀ j : Fin n, vsum (fun i => (e i j)*(e i j)/normSq (e i)) ≤ (1:R) := by
    intro j
    have hh := bessel e hp ho (coord j)
    rw [norm_coord] at hh
    have he : (fun i => dot (coord j) (e i)*dot (coord j) (e i)/normSq (e i)) =
        (fun i => (e i j)*(e i j)/normSq (e i)) := by
      funext i
      rw [dot_comm (coord j) (e i), dot_coord]
    rw [he] at hh
    exact hh
  have hsum := vsum_le _ _ hb
  rw [vsum_swap] at hsum
  have he : (fun i => vsum (fun j => e i j * e i j / normSq (e i))) = (fun _ : Fin m => (1:R)) := by
    funext i
    have hn : normSq (e i) ≠ 0 := by have := hp i; grind
    have he' : (fun j => e i j * e i j / normSq (e i)) =
        (fun j => (1 / normSq (e i)) * (e i j * e i j)) := by
      funext j; grind
    rw [he', vsum_scale]
    change (1 / normSq (e i)) * normSq (e i) = 1
    exact Field.div_mul_cancel hn
  rw [he] at hsum
  exact hsum

-- Orthogonal basis completeness follows from the trace bound above.
theorem orthogonal_span {n : Nat} (e : Fin n → Vec R n)
    (hp : ∀ i, 0 < normSq (e i))
    (ho : ∀ i j, i ≠ j → dot (e i) (e j) = 0)
    (z : Vec R n) (hz : ∀ i, dot z (e i) = 0) : z = zeroV := by
  by_cases hn : z = zeroV
  · exact hn
  exfalso
  let f : Fin (n+1) → Vec R n := Fin.cases z e
  have hfp : ∀ i, 0 < normSq (f i) := by
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · exact norm_pos z hn
    · exact hp j
  have hfo : ∀ i j, i ≠ j → dot (f i) (f j) = 0 := by
    intro i j
    refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
    · intro h; exact False.elim (h rfl)
    · intro _; exact hz j
    · intro _; change dot (e i) z = 0; rw [dot_comm]; exact hz i
    · intro h; exact ho i j (fun he => h (congrArg Fin.succ he))
  have hh := orthogonal_count f hfp hfo
  change (1:R) + vsum (fun _ : Fin n => (1:R)) ≤ vsum (fun _ : Fin n => (1:R)) at hh
  grind

-- A complete orthogonal basis yields the exact norm identity.
theorem orthogonal_norm {n : Nat} (e : Fin n → Vec R n)
    (hp : ∀ i, 0 < normSq (e i))
    (ho : ∀ i j, i ≠ j → dot (e i) (e j) = 0)
    (z : Vec R n) : normSq z = vsum (fun i => dot z (e i)*dot z (e i)/normSq (e i)) := by
  let c : Vec R n := fun i => dot z (e i) / normSq (e i)
  let p := vcomb e c
  have hc : ∀ i, c i * normSq (e i) = dot z (e i) := by
    intro i
    have hn : normSq (e i) ≠ 0 := by have := hp i; grind
    exact Field.div_mul_cancel hn
  have hpi : ∀ i, dot p (e i) = dot z (e i) := by
    intro i
    dsimp [p]
    rw [dot_comb]
    have he : (fun j => c j * dot (e j) (e i)) = (fun j => if j=i then c j * normSq (e j) else 0) := by
      funext j
      by_cases hj : j=i
      · subst j; simp [normSq]
      · rw [ite_eq_right hj, ho j i hj]; grind
    rw [he, vsum_delta, hc]
  have hspan := orthogonal_span e hp ho (subV z p) (by intro i; rw [dot_sub, hpi]; grind)
  have hz : z = p := by
    funext j
    have hj := congrFun hspan j
    change z j + (-1:R) * p j = 0 at hj
    grind
  have hpp : normSq p = vsum (fun i => c i * dot z (e i)) := by
    unfold normSq
    conv => lhs; rw [show p = vcomb e c from rfl, dot_comb_right]
    congr 1
    funext i
    rw [hpi]
  have he : (fun i => c i * dot z (e i)) = (fun i => dot z (e i)*dot z (e i)/normSq (e i)) := by
    funext i; dsimp [c]; grind
  calc
    normSq z = normSq p := congrArg normSq hz
    _ = _ := by rw [hpp, he]

-- A convenient constructor for short orthogonal families.
def OrthFamily {m n : Nat} (e : Fin m → Vec R n) : Prop :=
  (∀ i, 0 < normSq (e i)) ∧ (∀ i j, i ≠ j → dot (e i) (e j) = 0)

theorem orth_empty (n : Nat) : OrthFamily (fun i : Fin 0 => (Fin.elim0 i : Vec R n)) := by
  constructor
  · intro i; exact Fin.elim0 i
  · intro i; exact Fin.elim0 i

theorem orth_cons {m n : Nat} (a : Vec R n) (e : Fin m → Vec R n)
    (ha : 0 < normSq a) (he : OrthFamily e) (hd : ∀ i, dot a (e i) = 0) :
    OrthFamily (Fin.cases a e) := by
  constructor
  · intro i; exact Fin.cases ha he.1 i
  · intro i j
    refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
    · intro h; exact False.elim (h rfl)
    · intro _; exact hd j
    · intro _; change dot (e i) a = 0; rw [dot_comm]; exact hd i
    · intro h; exact he.2 i j (fun h' => h (congrArg Fin.succ h'))

def pack5 {α : Type} (a b c d e : α) : Fin 5 → α :=
  Fin.cases a (Fin.cases b (Fin.cases c (Fin.cases d (Fin.cases e Fin.elim0))))

theorem orth_five {n : Nat} (a b c d e : Vec R n)
    (ha : 0 < normSq a) (hb : 0 < normSq b) (hc : 0 < normSq c)
    (hd : 0 < normSq d) (he : 0 < normSq e)
    (hab : dot a b = 0) (hac : dot a c = 0) (had : dot a d = 0) (hae : dot a e = 0)
    (hbc : dot b c = 0) (hbd : dot b d = 0) (hbe : dot b e = 0)
    (hcd : dot c d = 0) (hce : dot c e = 0) (hde : dot d e = 0) :
    OrthFamily (pack5 a b c d e) := by
  unfold pack5
  apply orth_cons a _ ha
  · apply orth_cons b _ hb
    · apply orth_cons c _ hc
      · apply orth_cons d _ hd
        · apply orth_cons e _ he (orth_empty n)
          intro i; exact Fin.elim0 i
        · intro i; exact Fin.cases hde (fun j => Fin.elim0 j) i
      · intro i; exact Fin.cases hcd (Fin.cases hce (fun j => Fin.elim0 j)) i
    · intro i; exact Fin.cases hbc (Fin.cases hbd (Fin.cases hbe (fun j => Fin.elim0 j))) i
  · intro i; exact Fin.cases hab (Fin.cases hac (Fin.cases had (Fin.cases hae (fun j => Fin.elim0 j)))) i

theorem norm_five (a b c d e z : Vec R 5) (hf : OrthFamily (pack5 a b c d e)) :
    normSq z = dot z a*dot z a/normSq a + dot z b*dot z b/normSq b +
      dot z c*dot z c/normSq c + dot z d*dot z d/normSq d + dot z e*dot z e/normSq e := by
  have h := orthogonal_norm (pack5 a b c d e) hf.1 hf.2 z
  change normSq z = dot z a*dot z a/normSq a + (dot z b*dot z b/normSq b +
      (dot z c*dot z c/normSq c + (dot z d*dot z d/normSq d + (dot z e*dot z e/normSq e + 0)))) at h
  grind

-- A concrete two-dimensional input plane. All linearity is by coordinate formulas.
abbrev Plane (R : Type) := R × R
def pzero : Plane R := (0,0)
def p1 : Plane R := (1,0)
def p2 : Plane R := (0,1)
def padd (x y : Plane R) : Plane R := (x.1+y.1, x.2+y.2)
def pscale (a : R) (x : Plane R) : Plane R := (a*x.1, a*x.2)
def pdot (x y : Plane R) : R := x.1*y.1+x.2*y.2
def pn (x : Plane R) : R := pdot x x

def lin2 {n : Nat} (a b : Vec R n) (x : Plane R) : Vec R n :=
  addV (scaleV x.1 a) (scaleV x.2 b)

def bil2 {n : Nat} (a b c d : Vec R n) (x y : Plane R) : Vec R n :=
  lin2 (lin2 a b y) (lin2 c d y) x

structure Coeff (R : Type) (n : Nat) where
  h : Vec R n
  e1 : Vec R n
  e2 : Vec R n
  f1 : Vec R n
  f2 : Vec R n
  w11 : Vec R n
  w12 : Vec R n
  w21 : Vec R n
  w22 : Vec R n

def Coeff.E {n : Nat} (d : Coeff R n) (y : Plane R) := lin2 d.e1 d.e2 y
def Coeff.F {n : Nat} (d : Coeff R n) (x : Plane R) := lin2 d.f1 d.f2 x
def Coeff.W {n : Nat} (d : Coeff R n) (x y : Plane R) := bil2 d.w11 d.w12 d.w21 d.w22 x y
def Coeff.eval {n : Nat} (d : Coeff R n) (u v : R) (x y : Plane R) :=
  addV (scaleV (u*v) d.h) (addV (scaleV u (d.E y)) (addV (scaleV v (d.F x)) (d.W x y)))

def Normal {n : Nat} (d : Coeff R n) (A B C D : R) : Prop :=
  ∀ (u v : R) (x y : Plane R), normSq (d.eval u v x y) =
    A*u*u*v*v + B*u*u*pn y + C*v*v*pn x + D*pn x*pn y

theorem dot_zero_right {n : Nat} (x : Vec R n) : dot x zeroV = 0 := by rw [dot_comm, dot_zero]
theorem norm_zeroV {n : Nat} : normSq (zeroV (R:=R) (n:=n)) = 0 := dot_zero _

theorem lin2_zero {n : Nat} (a b : Vec R n) : lin2 a b pzero = zeroV := by
  funext i; simp [lin2, pzero, addV, scaleV, zeroV]; grind

theorem lin2_add {n : Nat} (a b : Vec R n) (x y : Plane R) :
  lin2 a b (padd x y) = addV (lin2 a b x) (lin2 a b y) := by
  funext i; simp [lin2, padd, addV, scaleV]; grind

theorem lin2_scale {n : Nat} (a b : Vec R n) (k : R) (x : Plane R) :
  lin2 a b (pscale k x) = scaleV k (lin2 a b x) := by
  funext i; simp [lin2, pscale, addV, scaleV]; grind

theorem bil2_zero_left {n : Nat} (a b c d : Vec R n) (y : Plane R) :
  bil2 a b c d pzero y = zeroV := by unfold bil2; exact lin2_zero _ _
theorem bil2_zero_right {n : Nat} (a b c d : Vec R n) (x : Plane R) :
  bil2 a b c d x pzero = zeroV := by
  funext i; simp [bil2, lin2, pzero, addV, scaleV, zeroV]; grind

theorem bil2_add_left {n : Nat} (a b c d : Vec R n) (x x' y : Plane R) :
  bil2 a b c d (padd x x') y = addV (bil2 a b c d x y) (bil2 a b c d x' y) := by
  unfold bil2; exact lin2_add _ _ _ _
theorem bil2_add_right {n : Nat} (a b c d : Vec R n) (x y y' : Plane R) :
  bil2 a b c d x (padd y y') = addV (bil2 a b c d x y) (bil2 a b c d x y') := by
  funext i; simp [bil2, lin2, padd, addV, scaleV]; grind

theorem bil2_scale_left {n : Nat} (a b c d : Vec R n) (k : R) (x y : Plane R) :
  bil2 a b c d (pscale k x) y = scaleV k (bil2 a b c d x y) := by
  unfold bil2; exact lin2_scale _ _ _ _
theorem bil2_scale_right {n : Nat} (a b c d : Vec R n) (k : R) (x y : Plane R) :
  bil2 a b c d x (pscale k y) = scaleV k (bil2 a b c d x y) := by
  funext i; simp [bil2, lin2, pscale, addV, scaleV]; grind

-- Extract the coefficient equations by evaluations, rather than assuming them.
theorem norm_eval {n : Nat} (d : Coeff R n) (u v : R) (x y : Plane R) :
    normSq (d.eval u v x y) =
    u*u*v*v*normSq d.h + u*u*normSq (d.E y) + v*v*normSq (d.F x) + normSq (d.W x y) +
    2*u*u*v*dot d.h (d.E y) + 2*u*v*v*dot d.h (d.F x) +
    2*u*v*dot d.h (d.W x y) + 2*u*v*dot (d.E y) (d.F x) +
    2*u*dot (d.E y) (d.W x y) + 2*v*dot (d.F x) (d.W x y) := by
  simp only [Coeff.eval, norm_add, norm_scale, dot_add_right, dot_scale, dot_scale_right]
  grind

structure Equations {n : Nat} (d : Coeff R n) (A B C D : R) : Prop where
  hn : normSq d.h = A
  en : ∀ y, normSq (d.E y) = B*pn y
  fn : ∀ x, normSq (d.F x) = C*pn x
  wn : ∀ x y, normSq (d.W x y) = D*pn x*pn y
  he : ∀ y, dot d.h (d.E y) = 0
  hf : ∀ x, dot d.h (d.F x) = 0
  ew : ∀ x y, dot (d.E y) (d.W x y) = 0
  fw : ∀ x y, dot (d.F x) (d.W x y) = 0
  hw : ∀ x y, dot d.h (d.W x y) + dot (d.E y) (d.F x) = 0

theorem extract {n : Nat} (d : Coeff R n) (A B C D : R) (H : Normal d A B C D) : Equations d A B C D := by
  have ez : d.E pzero = zeroV := lin2_zero _ _
  have fz : d.F pzero = zeroV := lin2_zero _ _
  have wzl : ∀ y, d.W pzero y = zeroV := fun y => bil2_zero_left _ _ _ _ y
  have wzr : ∀ x, d.W x pzero = zeroV := fun x => bil2_zero_right _ _ _ _ x
  have pnz : pn (pzero (R:=R)) = 0 := by simp [pn, pdot, pzero]; grind
  have hn : normSq d.h = A := by
    have h := H 1 1 pzero pzero
    rw [norm_eval, ez, fz, wzl] at h
    simp only [norm_zeroV, dot_zero, dot_zero_right, pnz] at h
    grind
  have en : ∀ y, normSq (d.E y) = B*pn y := by
    intro y; have h := H 1 0 pzero y
    rw [norm_eval, fz, wzl] at h
    simp only [norm_zeroV, dot_zero, dot_zero_right, pnz] at h
    grind
  have fn : ∀ x, normSq (d.F x) = C*pn x := by
    intro x; have h := H 0 1 x pzero
    rw [norm_eval, ez, wzr] at h
    simp only [norm_zeroV, dot_zero, dot_zero_right, pnz] at h
    grind
  have wn : ∀ x y, normSq (d.W x y) = D*pn x*pn y := by
    intro x y; have h := H 0 0 x y
    rw [norm_eval] at h; grind
  have he : ∀ y, dot d.h (d.E y) = 0 := by
    intro y; have h := H 1 1 pzero y
    rw [norm_eval, fz, wzl, hn, en] at h
    simp only [norm_zeroV, dot_zero, dot_zero_right, pnz] at h
    grind
  have hf : ∀ x, dot d.h (d.F x) = 0 := by
    intro x; have h := H 1 1 x pzero
    rw [norm_eval, ez, wzr, hn, fn] at h
    simp only [norm_zeroV, dot_zero, dot_zero_right, pnz] at h
    grind
  have ew : ∀ x y, dot (d.E y) (d.W x y) = 0 := by
    intro x y; have h := H 1 0 x y
    rw [norm_eval, en, wn] at h; grind
  have fw : ∀ x y, dot (d.F x) (d.W x y) = 0 := by
    intro x y; have h := H 0 1 x y
    rw [norm_eval, fn, wn] at h; grind
  have hw : ∀ x y, dot d.h (d.W x y) + dot (d.E y) (d.F x) = 0 := by
    intro x y; have h := H 1 1 x y
    rw [norm_eval, hn, en, fn, wn, he, hf, ew, fw] at h
    grind
  exact ⟨hn,en,fn,wn,he,hf,ew,fw,hw⟩

-- Input polarization; useful for independently rotated bases.
theorem pn_add (x y : Plane R) : pn (padd x y) = pn x + 2*pdot x y + pn y := by
  simp [pn, pdot, padd]; grind

theorem E_dot {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D) (y y' : Plane R) :
    dot (d.E y) (d.E y') = B*pdot y y' := by
  have h := H.en (padd y y')
  change normSq (lin2 d.e1 d.e2 (padd y y')) = _ at h
  rw [lin2_add, norm_add, pn_add] at h
  change normSq (d.E y) + 2*dot (d.E y) (d.E y') + normSq (d.E y') = _ at h
  rw [H.en, H.en] at h
  grind

theorem F_dot {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D) (x x' : Plane R) :
    dot (d.F x) (d.F x') = C*pdot x x' := by
  have h := H.fn (padd x x')
  change normSq (lin2 d.f1 d.f2 (padd x x')) = _ at h
  rw [lin2_add, norm_add, pn_add] at h
  change normSq (d.F x) + 2*dot (d.F x) (d.F x') + normSq (d.F x') = _ at h
  rw [H.fn, H.fn] at h
  grind

theorem W_dot_left {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D) (x x' y : Plane R) :
    dot (d.W x y) (d.W x' y) = D*pdot x x'*pn y := by
  have h := H.wn (padd x x') y
  change normSq (bil2 d.w11 d.w12 d.w21 d.w22 (padd x x') y) = _ at h
  rw [bil2_add_left, norm_add, pn_add] at h
  change normSq (d.W x y) + 2*dot (d.W x y) (d.W x' y) + normSq (d.W x' y) = _ at h
  rw [H.wn, H.wn] at h
  grind

theorem W_dot_right {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D) (x y y' : Plane R) :
    dot (d.W x y) (d.W x y') = D*pn x*pdot y y' := by
  have h := H.wn x (padd y y')
  change normSq (bil2 d.w11 d.w12 d.w21 d.w22 x (padd y y')) = _ at h
  rw [bil2_add_right, norm_add, pn_add] at h
  change normSq (d.W x y) + 2*dot (d.W x y) (d.W x y') + normSq (d.W x y') = _ at h
  rw [H.wn, H.wn] at h
  grind

theorem E_skew {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D) (x y y' : Plane R) :
    dot (d.W x y) (d.E y') + dot (d.W x y') (d.E y) = 0 := by
  have h := H.ew x (padd y y')
  rw [dot_comm] at h
  change dot (bil2 d.w11 d.w12 d.w21 d.w22 x (padd y y')) (lin2 d.e1 d.e2 (padd y y')) = _ at h
  rw [bil2_add_right, lin2_add, dot_add, dot_add_right, dot_add_right] at h
  change dot (d.W x y) (d.E y) + dot (d.W x y) (d.E y') +
    (dot (d.W x y') (d.E y) + dot (d.W x y') (d.E y')) = 0 at h
  rw [dot_comm (d.W x y) (d.E y), dot_comm (d.W x y') (d.E y'), H.ew, H.ew] at h
  grind

theorem F_skew {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D) (x x' y : Plane R) :
    dot (d.W x y) (d.F x') + dot (d.W x' y) (d.F x) = 0 := by
  have h := H.fw (padd x x') y
  rw [dot_comm] at h
  change dot (bil2 d.w11 d.w12 d.w21 d.w22 (padd x x') y) (lin2 d.f1 d.f2 (padd x x')) = _ at h
  rw [bil2_add_left, lin2_add, dot_add, dot_add_right, dot_add_right] at h
  change dot (d.W x y) (d.F x) + dot (d.W x y) (d.F x') +
    (dot (d.W x' y) (d.F x) + dot (d.W x' y) (d.F x')) = 0 at h
  rw [dot_comm (d.W x y) (d.F x), dot_comm (d.W x' y) (d.F x'), H.fw, H.fw] at h
  grind

-- A unit vector in the kernel of any plane functional, and its orthogonal mate.
-- The explicit square-root hypothesis is valid over R, but does not posit a theorem
-- about SOS rank or any dimension argument.
def SquareRoots : Prop := ∀ a : R, 0 < a → ∃ r : R, r*r = a

theorem kernel_pair (hs : SquareRoots (R:=R)) (a b : R) :
    ∃ x1 x2 : Plane R, pn x1=1 ∧ pn x2=1 ∧ pdot x1 x2=0 ∧ a*x2.1+b*x2.2=0 := by
  by_cases hz : a=0 ∧ b=0
  · refine ⟨p1,p2,?_⟩
    simp [p1,p2,pn,pdot,hz.1,hz.2]; grind
  · have hna := sq_nonneg a
    have hnb := sq_nonneg b
    have hp : 0 < a*a+b*b := by
      by_cases ha : a=0
      · have hb : b≠0 := by grind
        have hn : b*b≠0 := by intro h; grind
        grind
      · have hn : a*a≠0 := by intro h; grind
        grind
    obtain ⟨r,hr⟩ := hs (a*a+b*b) hp
    have hrn : r ≠ 0 := by grind
    have ha := Field.div_mul_cancel (x:=a) hrn
    have hb := Field.div_mul_cancel (x:=b) hrn
    refine ⟨(a/r,b/r),(b/r,-(a/r)),?_⟩
    simp only [pn,pdot]
    constructor
    · have h : ((a/r)*(a/r)+(b/r)*(b/r))*(r*r) = r*r := by grind
      grind
    constructor
    · have h : ((b/r)*(b/r)+(-(a/r))*(-(a/r)))*(r*r) = r*r := by grind
      grind
    constructor <;> grind

theorem lin2_p1 {n : Nat} (a b : Vec R n) : lin2 a b p1 = a := by
  funext i; simp [lin2,p1,addV,scaleV]; grind

theorem lin2_p2 {n : Nat} (a b : Vec R n) : lin2 a b p2 = b := by
  funext i; simp [lin2,p2,addV,scaleV]; grind

theorem dot_lin2 {n : Nat} (a b z : Vec R n) (x : Plane R) :
  dot (lin2 a b x) z = x.1*dot a z+x.2*dot b z := by
  simp [lin2,dot_add,dot_scale]

theorem dot_lin2_right {n : Nat} (a b z : Vec R n) (x : Plane R) :
  dot z (lin2 a b x) = x.1*dot z a+x.2*dot z b := by
  simp [lin2,dot_add_right,dot_scale_right]

theorem E_repr {n : Nat} (d : Coeff R n) (y : Plane R) :
  d.E y = lin2 (d.E p1) (d.E p2) y := by
  unfold Coeff.E; rw [lin2_p1,lin2_p2]

theorem F_repr {n : Nat} (d : Coeff R n) (x : Plane R) :
  d.F x = lin2 (d.F p1) (d.F p2) x := by
  unfold Coeff.F; rw [lin2_p1,lin2_p2]

theorem W_repr_left {n : Nat} (d : Coeff R n) (x y : Plane R) :
  d.W x y = lin2 (d.W p1 y) (d.W p2 y) x := by
  unfold Coeff.W bil2; rw [lin2_p1,lin2_p2]

theorem W_repr_right {n : Nat} (d : Coeff R n) (x y : Plane R) :
  d.W x y = lin2 (d.W x p1) (d.W x p2) y := by
  unfold Coeff.W bil2
  rw [lin2_p1,lin2_p1,lin2_p2,lin2_p2]
  funext i; simp [lin2,addV,scaleV]; grind

-- Exactly the skew-projection reduction: a unit input kills an entire plane projection.
theorem E_kernel {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D)
    (hs : SquareRoots (R:=R)) :
    ∃ x1 x2 : Plane R, pn x1=1 ∧ pn x2=1 ∧ pdot x1 x2=0 ∧
      (∀ y z, dot (d.W x2 y) (d.E z)=0) := by
  let a := dot (d.W p1 p2) (d.E p1)
  let b := dot (d.W p2 p2) (d.E p1)
  obtain ⟨x1,x2,h1,h2,h12,hker⟩ := kernel_pair hs a b
  refine ⟨x1,x2,h1,h2,h12,?_⟩
  have h21 : dot (d.W x2 p2) (d.E p1)=0 := by
    rw [W_repr_left d x2 p2,dot_lin2]
    dsimp [a,b] at hker
    grind
  have h12' : dot (d.W x2 p1) (d.E p2)=0 := by
    have h := E_skew H x2 p1 p2; grind
  have h11 : dot (d.W x2 p1) (d.E p1)=0 := by rw [dot_comm,H.ew]
  have h22 : dot (d.W x2 p2) (d.E p2)=0 := by rw [dot_comm,H.ew]
  intro y z
  rw [W_repr_right d x2 y,E_repr d z,dot_lin2,dot_lin2_right,dot_lin2_right]
  grind

theorem F_kernel {n : Nat} {d : Coeff R n} {A B C D : R} (H : Equations d A B C D)
    (hs : SquareRoots (R:=R)) :
    ∃ y1 y2 : Plane R, pn y1=1 ∧ pn y2=1 ∧ pdot y1 y2=0 ∧
      (∀ x z, dot (d.W x y2) (d.F z)=0) := by
  let a := dot (d.W p2 p1) (d.F p1)
  let b := dot (d.W p2 p2) (d.F p1)
  obtain ⟨y1,y2,h1,h2,h12,hker⟩ := kernel_pair hs a b
  refine ⟨y1,y2,h1,h2,h12,?_⟩
  have h21 : dot (d.W p2 y2) (d.F p1)=0 := by
    rw [W_repr_right d p2 y2,dot_lin2]
    dsimp [a,b] at hker
    grind
  have h12' : dot (d.W p1 y2) (d.F p2)=0 := by
    have h := F_skew H p1 p2 y2; grind
  have h11 : dot (d.W p1 y2) (d.F p1)=0 := by rw [dot_comm,H.fw]
  have h22 : dot (d.W p2 y2) (d.F p2)=0 := by rw [dot_comm,H.fw]
  intro x z
  rw [W_repr_left d x y2,F_repr d z,dot_lin2,dot_lin2_right,dot_lin2_right]
  grind

theorem sq_pos (a : R) (h : a≠0) : 0 < a*a := by
  have hn := sq_nonneg a
  have hz : a*a ≠ 0 := by intro he; grind
  grind

theorem div_pos (a b : R) (ha : 0 < a) (hb : 0 < b) : 0 < a/b := by
  have hb' : b≠0 := by grind
  have hm := Field.div_mul_cancel (x:=a) hb'
  by_cases hp : 0 < a/b
  · exact hp
  · have hle : a/b ≤ 0 := by grind
    have ht := OrderedRing.mul_le_mul_of_nonneg_right hle (show 0 ≤ b by grind)
    grind

theorem div_nonneg (a b : R) (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a/b := by
  by_cases hz : a=0
  · rw [hz]; grind
  · have hp : 0 < a := by grind
    have hh := div_pos a b hp hb
    grind

theorem cauchy {n : Nat} (x y : Vec R n) :
  dot x y * dot x y ≤ normSq x * normSq y := by
  by_cases hz : normSq x = 0
  · have hx := norm_zero x hz
    rw [hx, dot_zero, norm_zeroV]; grind
  · have hpos : 0 < normSq x := by have := norm_nonneg x; grind
    let a := dot x y / normSq x
    have ha : a*normSq x = dot x y := Field.div_mul_cancel hz
    have hh := norm_nonneg (subV y (scaleV a x))
    rw [norm_sub, dot_scale_right, dot_comm y x, norm_scale] at hh
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right hh (show 0 ≤ normSq x by grind)
    have heq : (normSq y - 2*(a*dot x y)+a*a*normSq x)*normSq x = normSq x*normSq y-dot x y*dot x y := by grind
    rw [heq] at hmul
    grind

theorem eq_bound {n : Nat} {d : Coeff R n} {t : R} (H : Equations d t 1 1 1) (x y : Plane R) :
    dot (d.E y) (d.F x)*dot (d.E y) (d.F x) ≤ t*pn x*pn y := by
  have h := cauchy d.h (d.W x y)
  rw [H.hn,H.wn] at h
  have hh := H.hw x y
  grind

theorem disjoint_planes {n : Nat} {d : Coeff R n} {t : R} (H : Equations d t 1 1 1)
    (ht : t < 1) (x y : Plane R) (he : d.E y = d.F x) : d.E y=zeroV := by
  have he1 := H.en y
  have hf1 := H.fn x
  have he2 : normSq (d.E y) = normSq (d.F x) := congrArg normSq he
  have hb := eq_bound H x y
  rw [← he] at hb
  change normSq (d.E y)*normSq (d.E y) ≤ t*pn x*pn y at hb
  by_cases hz : normSq (d.E y)=0
  · exact norm_zero _ hz
  · have hp := sq_pos (normSq (d.E y)) hz
    have hh := OrderedRing.mul_lt_mul_of_pos_right ht hp
    have hx : pn x=normSq (d.E y) := by grind
    have hy : pn y=normSq (d.E y) := by grind
    rw [hx,hy] at hb
    have hb' : normSq (d.E y)*normSq (d.E y) ≤ t*(normSq (d.E y)*normSq (d.E y)) := by
      rw [show t*(normSq (d.E y)*normSq (d.E y))=t*normSq (d.E y)*normSq (d.E y) by grind]
      exact hb
    grind

theorem E_combo {n : Nat} (d : Coeff R n) (y1 y2 : Plane R) (y : Plane R) :
    d.E (padd (pscale y.1 y1) (pscale y.2 y2)) = lin2 (d.E y1) (d.E y2) y := by
  unfold Coeff.E; rw [lin2_add,lin2_scale,lin2_scale]; rfl

theorem F_combo {n : Nat} (d : Coeff R n) (x1 x2 : Plane R) (x : Plane R) :
    d.F (padd (pscale x.1 x1) (pscale x.2 x2)) = lin2 (d.F x1) (d.F x2) x := by
  unfold Coeff.F; rw [lin2_add,lin2_scale,lin2_scale]; rfl

-- The exact equations in the adapted input bases, mechanically extracted from Normal.
structure RotEq {n : Nat} (d : Coeff R n) (t : R) : Prop where
  hn : normSq d.h=t
  e1n : normSq d.e1=1
  e2n : normSq d.e2=1
  f1n : normSq d.f1=1
  f2n : normSq d.f2=1
  w11n : normSq d.w11=1
  w12n : normSq d.w12=1
  w21n : normSq d.w21=1
  w22n : normSq d.w22=1
  ee : dot d.e1 d.e2=0
  ff : dot d.f1 d.f2=0
  he1 : dot d.h d.e1=0
  he2 : dot d.h d.e2=0
  hf1 : dot d.h d.f1=0
  hf2 : dot d.h d.f2=0
  w22e1 : dot d.w22 d.e1=0
  w22e2 : dot d.w22 d.e2=0
  w22f1 : dot d.w22 d.f1=0
  w22f2 : dot d.w22 d.f2=0
  w12e2 : dot d.w12 d.e2=0
  w12f1 : dot d.w12 d.f1=0
  w12f2 : dot d.w12 d.f2=0
  w21e1 : dot d.w21 d.e1=0
  w21e2 : dot d.w21 d.e2=0
  w21f2 : dot d.w21 d.f2=0
  w11e1 : dot d.w11 d.e1=0
  w11f1 : dot d.w11 d.f1=0
  w12w22 : dot d.w12 d.w22=0
  w21w22 : dot d.w21 d.w22=0
  skE : dot d.w11 d.e2+dot d.w12 d.e1=0
  skF : dot d.w11 d.f2+dot d.w21 d.f1=0
  hw11 : dot d.w11 d.h+dot d.e1 d.f1=0
  hw12 : dot d.w12 d.h+dot d.e2 d.f1=0
  hw21 : dot d.w21 d.h+dot d.e1 d.f2=0
  hw22 : dot d.w22 d.h+dot d.e2 d.f2=0
  w11w12 : dot d.w11 d.w12=0
  sep : ∀ x y : Plane R, t<1 → lin2 d.e1 d.e2 y=lin2 d.f1 d.f2 x → lin2 d.e1 d.e2 y=zeroV

theorem rotate {n : Nat} (d : Coeff R n) (t : R) (H : Equations d t 1 1 1)
    (hs : SquareRoots (R:=R)) : ∃ d' : Coeff R n, RotEq d' t := by
  obtain ⟨x1,x2,hx1,hx2,hxx,hE⟩ := E_kernel H hs
  obtain ⟨y1,y2,hy1,hy2,hyy,hF⟩ := F_kernel H hs
  refine ⟨⟨d.h,d.E y1,d.E y2,d.F x1,d.F x2,d.W x1 y1,d.W x1 y2,d.W x2 y1,d.W x2 y2⟩,?_⟩
  constructor
  · exact H.hn
  · rw [H.en,hy1]; grind
  · rw [H.en,hy2]; grind
  · rw [H.fn,hx1]; grind
  · rw [H.fn,hx2]; grind
  · rw [H.wn,hx1,hy1]; grind
  · rw [H.wn,hx1,hy2]; grind
  · rw [H.wn,hx2,hy1]; grind
  · rw [H.wn,hx2,hy2]; grind
  · rw [E_dot H,hyy]; grind
  · rw [F_dot H,hxx]; grind
  · exact H.he y1
  · exact H.he y2
  · exact H.hf x1
  · exact H.hf x2
  · exact hE y2 y1
  · exact hE y2 y2
  · exact hF x2 x1
  · exact hF x2 x2
  · rw [dot_comm]; exact H.ew x1 y2
  · exact hF x1 x1
  · exact hF x1 x2
  · exact hE y1 y1
  · exact hE y1 y2
  · rw [dot_comm]; exact H.fw x2 y1
  · rw [dot_comm]; exact H.ew x1 y1
  · rw [dot_comm]; exact H.fw x1 y1
  · rw [W_dot_left H,hxx]; grind
  · rw [W_dot_right H,hyy]; grind
  · exact E_skew H x1 y1 y2
  · exact F_skew H x1 x2 y1
  · rw [dot_comm (d.W x1 y1) d.h]; exact H.hw x1 y1
  · rw [dot_comm (d.W x1 y2) d.h]; exact H.hw x1 y2
  · rw [dot_comm (d.W x2 y1) d.h]; exact H.hw x2 y1
  · rw [dot_comm (d.W x2 y2) d.h]; exact H.hw x2 y2
  · rw [W_dot_right H,hyy]; grind
  · intro x y ht he
    change lin2 (d.E y1) (d.E y2) y=lin2 (d.F x1) (d.F x2) x at he
    change lin2 (d.E y1) (d.E y2) y=zeroV
    rw [←E_combo,←F_combo] at he
    rw [←E_combo]
    exact disjoint_planes H ht _ _ he

-- End-to-end lower bound at the face A=0 in normalized coordinates.
theorem no_five_boundary_rot (d : Coeff R 5) (H : RotEq d 0) : False := by
  have hz : d.h=zeroV := norm_zero _ H.hn
  have c11 := H.hw11
  have c12 := H.hw12
  have c21 := H.hw21
  have c22 := H.hw22
  rw [hz,dot_zero_right] at c11 c12 c21 c22
  have c11' : dot d.e1 d.f1=0 := by grind
  have c12' : dot d.e2 d.f1=0 := by grind
  have c21' : dot d.e1 d.f2=0 := by grind
  have c22' : dot d.e2 d.f2=0 := by grind
  have hB := orth_five d.e1 d.e2 d.f1 d.f2 d.w22
    (by rw [H.e1n]; grind) (by rw [H.e2n]; grind) (by rw [H.f1n]; grind)
    (by rw [H.f2n]; grind) (by rw [H.w22n]; grind)
    H.ee c11' c21' (by rw [dot_comm]; exact H.w22e1)
    c12' c22' (by rw [dot_comm]; exact H.w22e2)
    H.ff (by rw [dot_comm]; exact H.w22f1) (by rw [dot_comm]; exact H.w22f2)
  have h12 := norm_five d.e1 d.e2 d.f1 d.f2 d.w22 d.w12 hB
  rw [H.w12n,H.e1n,H.e2n,H.f1n,H.f2n,H.w22n,H.w12e2,H.w12f1,H.w12f2,H.w12w22] at h12
  have hp : dot d.w12 d.e1*dot d.w12 d.e1=1 := by grind
  have h21 := norm_five d.e1 d.e2 d.f1 d.f2 d.w22 d.w21 hB
  rw [H.w21n,H.e1n,H.e2n,H.f1n,H.f2n,H.w22n,H.w21e1,H.w21e2,H.w21f2,H.w21w22] at h21
  have hq : dot d.w21 d.f1*dot d.w21 d.f1=1 := by grind
  have h11 := norm_five d.e1 d.e2 d.f1 d.f2 d.w22 d.w11 hB
  rw [H.w11n,H.e1n,H.e2n,H.f1n,H.f2n,H.w22n,H.w11e1,H.w11f1] at h11
  have hpe : dot d.w11 d.e2*dot d.w11 d.e2=1 := by have := H.skE; grind
  have hqf : dot d.w11 d.f2*dot d.w11 d.f2=1 := by have := H.skF; grind
  rw [hpe,hqf] at h11
  have hnn := sq_nonneg (dot d.w11 d.w22)
  grind

theorem no_five_boundary (d : Coeff R 5) (hs : SquareRoots (R:=R)) : ¬ Normal d 0 1 1 1 := by
  intro h
  obtain ⟨d',H⟩ := rotate d 0 (extract d 0 1 1 1 h) hs
  exact no_five_boundary_rot d' H

theorem sub_eq_zero {n : Nat} (x y : Vec R n) (h : subV x y=zeroV) : x=y := by
  funext i
  have hi := congrFun h i
  change x i + (-1:R)*y i=0 at hi
  grind

def reject2 {n : Nat} (e1 e2 z : Vec R n) : Vec R n :=
  subV z (lin2 e1 e2 (dot z e1,dot z e2))

theorem dot_reject {n : Nat} (e1 e2 z w : Vec R n) :
    dot (reject2 e1 e2 z) w = dot z w - dot z e1*dot e1 w - dot z e2*dot e2 w := by
  rw [reject2,dot_sub,dot_lin2]; grind

theorem dot_reject_right {n : Nat} (e1 e2 z w : Vec R n) :
    dot w (reject2 e1 e2 z) = dot w z - dot z e1*dot w e1 - dot z e2*dot w e2 := by
  rw [dot_comm w _,dot_reject,dot_comm z w,dot_comm e1 w,dot_comm e2 w]

theorem reject_orth1 {n : Nat} (e1 e2 z : Vec R n) (h1 : normSq e1=1) (h12 : dot e1 e2=0) :
    dot (reject2 e1 e2 z) e1=0 := by
  rw [dot_reject,dot_comm e2 e1,h12]; change dot z e1-dot z e1*normSq e1-dot z e2*0=0
  rw [h1]; grind

theorem reject_orth2 {n : Nat} (e1 e2 z : Vec R n) (h2 : normSq e2=1) (h12 : dot e1 e2=0) :
    dot (reject2 e1 e2 z) e2=0 := by
  rw [dot_reject,h12]; change dot z e2-dot z e1*0-dot z e2*normSq e2=0
  rw [h2]; grind

-- For t<1 the two image planes intersect only at zero. Orthogonalize their
-- four independent directions, and use the exact finite-coordinate dimension lemma.
theorem w22_parallel (d : Coeff R 5) (t : R) (H : RotEq d t) (ht0 : 0<t) (ht1 : t<1) :
    dot d.w22 d.h*dot d.w22 d.h=t ∧ d.w22=scaleV (dot d.w22 d.h/t) d.h := by
  let p := reject2 d.e1 d.e2 d.f1
  let q0 := reject2 d.e1 d.e2 d.f2
  have hpne : p≠zeroV := by
    intro hz
    have he := sub_eq_zero _ _ hz
    change d.f1=lin2 d.e1 d.e2 (dot d.f1 d.e1,dot d.f1 d.e2) at he
    have he' : lin2 d.e1 d.e2 (dot d.f1 d.e1,dot d.f1 d.e2)=lin2 d.f1 d.f2 p1 := by
      rw [lin2_p1]; exact he.symm
    have hz' := H.sep p1 (dot d.f1 d.e1,dot d.f1 d.e2) ht1 he'
    rw [hz'] at he
    have hn := H.f1n
    rw [he,norm_zeroV] at hn
    grind
  have hpp := norm_pos p hpne
  have hppne : normSq p≠0 := by grind
  let a := dot q0 p / normSq p
  let q := subV q0 (scaleV a p)
  have hqne : q≠zeroV := by
    intro hz
    have he := sub_eq_zero _ _ hz
    change q0=scaleV a p at he
    have hlin : lin2 d.e1 d.e2 (dot d.f2 d.e1-a*dot d.f1 d.e1,dot d.f2 d.e2-a*dot d.f1 d.e2)=lin2 d.f1 d.f2 (-a,1) := by
      funext i
      have hi := congrFun he i
      dsimp [q0,p,reject2,lin2,subV,addV,scaleV] at hi
      simp [lin2,addV,scaleV]
      grind
    have hz' := H.sep (-a,1) _ ht1 hlin
    rw [hz'] at hlin
    have hx := congrArg (fun z => dot z d.f2) hlin
    change dot zeroV d.f2 = dot (lin2 d.f1 d.f2 (-a,1)) d.f2 at hx
    rw [dot_zero,dot_lin2,H.ff] at hx
    change 0 = (-a)*0+1*normSq d.f2 at hx
    rw [H.f2n] at hx
    grind
  have hqq := norm_pos q hqne
  have hpe1 : dot p d.e1=0 := reject_orth1 _ _ _ H.e1n H.ee
  have hpe2 : dot p d.e2=0 := reject_orth2 _ _ _ H.e2n H.ee
  have hq0e1 : dot q0 d.e1=0 := reject_orth1 _ _ _ H.e1n H.ee
  have hq0e2 : dot q0 d.e2=0 := reject_orth2 _ _ _ H.e2n H.ee
  have hqe1 : dot q d.e1=0 := by dsimp [q]; rw [dot_sub,dot_scale,hq0e1,hpe1]; grind
  have hqe2 : dot q d.e2=0 := by dsimp [q]; rw [dot_sub,dot_scale,hq0e2,hpe2]; grind
  have hpq : dot p q=0 := by
    rw [dot_comm p q]; dsimp [q]; rw [dot_sub,dot_scale]
    change dot q0 p-a*normSq p=0
    have ha : a*normSq p=dot q0 p := Field.div_mul_cancel hppne
    grind
  have hhp : dot d.h p=0 := by dsimp [p]; rw [dot_reject_right,H.hf1,H.he1,H.he2]; grind
  have hhq0 : dot d.h q0=0 := by dsimp [q0]; rw [dot_reject_right,H.hf2,H.he1,H.he2]; grind
  have hhq : dot d.h q=0 := by rw [dot_comm]; dsimp [q]; rw [dot_sub,dot_scale,dot_comm q0 d.h,dot_comm p d.h,hhq0,hhp]; grind
  have hwp : dot d.w22 p=0 := by dsimp [p]; rw [dot_reject_right,H.w22f1,H.w22e1,H.w22e2]; grind
  have hwq0 : dot d.w22 q0=0 := by dsimp [q0]; rw [dot_reject_right,H.w22f2,H.w22e1,H.w22e2]; grind
  have hwq : dot d.w22 q=0 := by rw [dot_comm]; dsimp [q]; rw [dot_sub,dot_scale,dot_comm q0 d.w22,dot_comm p d.w22,hwq0,hwp]; grind
  have hb := orth_five d.h d.e1 d.e2 p q
    (by rw [H.hn]; exact ht0) (by rw [H.e1n]; grind) (by rw [H.e2n]; grind) hpp hqq
    H.he1 H.he2 hhp hhq H.ee (by rw [dot_comm]; exact hpe1)
    (by rw [dot_comm]; exact hqe1) (by rw [dot_comm]; exact hpe2) (by rw [dot_comm]; exact hqe2) hpq
  have hw := norm_five d.h d.e1 d.e2 p q d.w22 hb
  rw [H.w22n,H.hn,H.e1n,H.e2n,H.w22e1,H.w22e2,hwp,hwq] at hw
  have htne : t≠0 := by grind
  have hval : dot d.w22 d.h*dot d.w22 d.h/t=1 := by grind
  have hmul := Field.div_mul_cancel (x:=dot d.w22 d.h*dot d.w22 d.h) htne
  have hval' : dot d.w22 d.h*dot d.w22 d.h=t := by grind
  refine ⟨hval',?_⟩
  apply sub_eq_zero
  apply norm_zero
  rw [norm_sub,dot_scale_right,norm_scale,H.hn,H.w22n]
  have hdiv := Field.div_mul_cancel (x:=dot d.w22 d.h) htne
  grind


theorem no_five_interior_rot (d : Coeff R 5) (t : R) (H : RotEq d t)
    (ht0 : 0<t) (ht1 : t<1) : False := by
  obtain ⟨h22sq,h22par⟩ := w22_parallel d t H ht0 ht1
  let c1 := dot d.e1 d.f1
  let c2 := dot d.e2 d.f2
  have h22ne : dot d.w22 d.h≠0 := by grind
  have hcoefne : dot d.w22 d.h/t≠0 := by
    intro hz
    have he := Field.div_mul_cancel (x:=dot d.w22 d.h) (show t≠0 by grind)
    grind
  have h12h := H.w12w22
  have h21h := H.w21w22
  rw [h22par,dot_scale_right] at h12h h21h
  have h12h' : dot d.w12 d.h=0 := by grind
  have h21h' : dot d.w21 d.h=0 := by grind
  have h12ef : dot d.e2 d.f1=0 := by have := H.hw12; grind
  have h21ef : dot d.e1 d.f2=0 := by have := H.hw21; grind
  have h1sq : c1*c1≤t := by
    have hb := cauchy d.w11 d.h
    rw [H.w11n,H.hn] at hb
    have he := H.hw11
    dsimp [c1]; grind
  have h2sq : c2*c2=t := by have := H.hw22; dsimp [c2]; grind
  have hc1 : 0<1-c1*c1 := by grind
  have hc2 : 0<1-c2*c2 := by grind
  let g1 := subV d.f1 (scaleV c1 d.e1)
  let g2 := subV d.f2 (scaleV c2 d.e2)
  have g1n : normSq g1=1-c1*c1 := by
    dsimp [g1]; rw [norm_sub,dot_scale_right,norm_scale,H.f1n,H.e1n,dot_comm d.f1 d.e1]; grind
  have g2n : normSq g2=1-c2*c2 := by
    dsimp [g2]; rw [norm_sub,dot_scale_right,norm_scale,H.f2n,H.e2n,dot_comm d.f2 d.e2]; grind
  have h_g1 (z : Vec R 5) : dot z g1=dot z d.f1-c1*dot z d.e1 := by
    rw [dot_comm z g1]; dsimp [g1]; rw [dot_sub,dot_scale,dot_comm d.f1 z,dot_comm d.e1 z]
  have h_g2 (z : Vec R 5) : dot z g2=dot z d.f2-c2*dot z d.e2 := by
    rw [dot_comm z g2]; dsimp [g2]; rw [dot_sub,dot_scale,dot_comm d.f2 z,dot_comm d.e2 z]
  have h_e1g1 : dot d.e1 g1=0 := by
    rw [h_g1]; change c1-c1*normSq d.e1=0; rw [H.e1n]; grind
  have h_e2g2 : dot d.e2 g2=0 := by
    rw [h_g2]; change c2-c2*normSq d.e2=0; rw [H.e2n]; grind
  have h_e1g2 : dot d.e1 g2=0 := by rw [h_g2,h21ef,H.ee]; grind
  have h_e2g1 : dot d.e2 g1=0 := by rw [h_g1,h12ef,dot_comm d.e2 d.e1,H.ee]; grind
  have h_gg : dot g1 g2=0 := by
    rw [h_g2,dot_comm g1 d.f2,h_g1,dot_comm d.f2 d.f1,H.ff,dot_comm d.f2 d.e1,h21ef,dot_comm g1 d.e2,h_e2g1]
    grind
  have hb := orth_five d.h d.e1 d.e2 g1 g2 (by rw [H.hn];exact ht0)
    (by rw [H.e1n]; grind) (by rw [H.e2n]; grind) (by rw [g1n];exact hc1) (by rw [g2n];exact hc2)
    H.he1 H.he2 (by rw [h_g1,H.hf1,H.he1];grind) (by rw [h_g2,H.hf2,H.he2];grind)
    H.ee h_e1g1 h_e1g2 h_e2g1 h_e2g2 h_gg
  let p := dot d.w12 d.e1
  let q := dot d.w21 d.f1
  have hp0 := norm_five d.h d.e1 d.e2 g1 g2 d.w12 hb
  rw [H.w12n,H.hn,H.e1n,H.e2n,g1n,g2n,h12h',H.w12e2,h_g1,h_g2,H.w12f1,H.w12f2,H.w12e2] at hp0
  change 1=0*0/t+p*p/1+0*0/1+(0-c1*p)*(0-c1*p)/(1-c1*c1)+(0-c2*0)*(0-c2*0)/(1-c2*c2) at hp0
  have hc1ne : 1-c1*c1≠0 := by grind
  have hc2ne : 1-c2*c2≠0 := by grind
  have hp1 : 1=p*p+(c1*p)*(c1*p)/(1-c1*c1) := by grind
  have hm := Field.div_mul_cancel (x:=(c1*p)*(c1*p)) hc1ne
  have hp2 : p*p=1-c1*c1 := by grind
  have hq0 := norm_five d.h d.e1 d.e2 g1 g2 d.w21 hb
  rw [H.w21n,H.hn,H.e1n,H.e2n,g1n,g2n,h21h',H.w21e1,H.w21e2,h_g1,h_g2,H.w21e1,H.w21e2,H.w21f2] at hq0
  change 1=0*0/t+0*0/1+0*0/1+(q-c1*0)*(q-c1*0)/(1-c1*c1)+(0-c2*0)*(0-c2*0)/(1-c2*c2) at hq0
  have hq1 : q*q/(1-c1*c1)=1 := by grind
  have hmq := Field.div_mul_cancel (x:=q*q) hc1ne
  have hq2 : q*q=1-c1*c1 := by grind
  have h11 := norm_five d.h d.e1 d.e2 g1 g2 d.w11 hb
  rw [H.w11n,H.hn,H.e1n,H.e2n,g1n,g2n,H.w11e1,h_g1,h_g2,H.w11f1,H.w11e1] at h11
  have h11h : dot d.w11 d.h= -c1 := by have := H.hw11; dsimp [c1]; grind
  have h11e2 : dot d.w11 d.e2= -p := by have := H.skE; dsimp [p]; grind
  have h11f2 : dot d.w11 d.f2= -q := by have := H.skF; dsimp [q]; grind
  rw [h11h,h11e2,h11f2] at h11
  have h11' : 1=c1*c1/t+p*p+(q-c2*p)*(q-c2*p)/(1-c2*c2) := by grind
  have hne : q-c2*p≠0 := by
    intro hz
    have he : q*q=c2*c2*(p*p) := by grind
    have hh := OrderedRing.mul_lt_mul_of_pos_right ht1 (show 0<p*p by grind)
    grind
  have hpstrict := div_pos _ _ (sq_pos _ hne) hc2
  have htne : t≠0 := by grind
  have hratio := div_nonneg (c1*c1) t (sq_nonneg c1) ht0
  have hmul := Field.div_mul_cancel (x:=c1*c1) htne
  have hlt := OrderedRing.mul_le_mul_of_nonneg_right (show t≤1 by grind) hratio
  have hge : c1*c1≤c1*c1/t := by grind
  grind

theorem no_five_interior (d : Coeff R 5) (t : R) (hs : SquareRoots (R:=R))
    (ht0 : 0<t) (ht1 : t<1) : ¬ Normal d t 1 1 1 := by
  intro h
  obtain ⟨d',H⟩ := rotate d t (extract d t 1 1 1 h) hs
  exact no_five_interior_rot d' t H ht0 ht1

theorem no_five_below (d : Coeff R 5) (t : R) (hs : SquareRoots (R:=R))
    (ht0 : 0≤t) (ht1 : t<1) : ¬ Normal d t 1 1 1 := by
  by_cases hz : t=0
  · rw [hz]; exact no_five_boundary d hs
  · exact no_five_interior d t hs (by grind) ht1

#print axioms no_five_below

def pack3 {α : Type} (a b c : α) : Fin 3 → α :=
  Fin.cases a (Fin.cases b (Fin.cases c Fin.elim0))

def pack4 {α : Type} (a b c d : α) : Fin 4 → α :=
  Fin.cases a (pack3 b c d)

theorem orth_three {n : Nat} (a b c : Vec R n)
    (ha : 0 < normSq a) (hb : 0 < normSq b) (hc : 0 < normSq c)
    (hab : dot a b=0) (hac : dot a c=0) (hbc : dot b c=0) :
    OrthFamily (pack3 a b c) := by
  unfold pack3
  apply orth_cons a _ ha
  · apply orth_cons b _ hb
    · apply orth_cons c _ hc (orth_empty n)
      intro i; exact Fin.elim0 i
    · intro i; exact Fin.cases hbc (fun j => Fin.elim0 j) i
  · intro i; exact Fin.cases hab (Fin.cases hac (fun j => Fin.elim0 j)) i

theorem orth_four {n : Nat} (a b c d : Vec R n)
    (ha : 0 < normSq a) (hb : 0 < normSq b) (hc : 0 < normSq c) (hd : 0 < normSq d)
    (hab : dot a b=0) (hac : dot a c=0) (had : dot a d=0)
    (hbc : dot b c=0) (hbd : dot b d=0) (hcd : dot c d=0) :
    OrthFamily (pack4 a b c d) := by
  unfold pack4
  apply orth_cons a _ ha (orth_three b c d hb hc hd hbc hbd hcd)
  intro i; exact Fin.cases hab (Fin.cases hac (Fin.cases had (fun j => Fin.elim0 j))) i

theorem norm_three (a b c z : Vec R 3) (hf : OrthFamily (pack3 a b c)) :
    normSq z = dot z a*dot z a/normSq a + dot z b*dot z b/normSq b + dot z c*dot z c/normSq c := by
  have h := orthogonal_norm (pack3 a b c) hf.1 hf.2 z
  change normSq z = dot z a*dot z a/normSq a + (dot z b*dot z b/normSq b + (dot z c*dot z c/normSq c+0)) at h
  grind

theorem norm_four (a b c d z : Vec R 4) (hf : OrthFamily (pack4 a b c d)) :
    normSq z = dot z a*dot z a/normSq a + dot z b*dot z b/normSq b +
      dot z c*dot z c/normSq c + dot z d*dot z d/normSq d := by
  have h := orthogonal_norm (pack4 a b c d) hf.1 hf.2 z
  change normSq z = dot z a*dot z a/normSq a + (dot z b*dot z b/normSq b +
      (dot z c*dot z c/normSq c + (dot z d*dot z d/normSq d+0))) at h
  grind

theorem projection_residual_norm {n : Nat} (z h : Vec R n) (hn : normSq h≠0) :
    normSq (subV z (scaleV (dot z h / normSq h) h)) = normSq z-dot z h*dot z h/normSq h := by
  rw [norm_sub,dot_scale_right,norm_scale]
  have he := Field.div_mul_cancel (x:=dot z h) hn
  grind

theorem projection_parallel {n : Nat} (z h : Vec R n) (hn : normSq h≠0)
    (he : normSq z=dot z h*dot z h/normSq h) : z=scaleV (dot z h/normSq h) h := by
  apply sub_eq_zero
  apply norm_zero
  rw [projection_residual_norm _ _ hn,he]; grind

theorem no_three_rot (d : Coeff R 3) (t : R) (H : RotEq d t) (ht : 0<t) : False := by
  have hE := orth_three d.h d.e1 d.e2 (by rw [H.hn];exact ht) (by rw [H.e1n];grind) (by rw [H.e2n];grind) H.he1 H.he2 H.ee
  have hF := orth_three d.h d.f1 d.f2 (by rw [H.hn];exact ht) (by rw [H.f1n];grind) (by rw [H.f2n];grind) H.hf1 H.hf2 H.ff
  have h22 := norm_three d.h d.e1 d.e2 d.w22 hE
  rw [H.w22e1,H.w22e2] at h22
  have h22' : normSq d.w22=dot d.w22 d.h*dot d.w22 d.h/normSq d.h := by grind
  have hw22 := projection_parallel d.w22 d.h (by rw [H.hn];grind) h22'
  have h12 := norm_three d.h d.f1 d.f2 d.w12 hF
  rw [H.w12f1,H.w12f2] at h12
  have h12' : normSq d.w12=dot d.w12 d.h*dot d.w12 d.h/normSq d.h := by grind
  have hw12 := projection_parallel d.w12 d.h (by rw [H.hn];grind) h12'
  have h12x : dot d.w12 d.h≠0 := by intro hz; rw [hz,H.w12n] at h12'; grind
  have h22x : dot d.w22 d.h≠0 := by intro hz; rw [hz,H.w22n] at h22'; grind
  have h := H.w12w22
  rw [hw22,dot_scale_right] at h
  have htne : normSq d.h≠0 := by rw [H.hn]; grind
  have he := Field.div_mul_cancel (x:=dot d.w22 d.h) htne
  grind

theorem no_three (d : Coeff R 3) (t : R) (hs : SquareRoots (R:=R)) (ht : 0<t) : ¬ Normal d t 1 1 1 := by
  intro h; obtain ⟨d',H⟩ := rotate d t (extract d t 1 1 1 h) hs
  exact no_three_rot d' t H ht

-- Orthogonal decomposition of a vector lying in a unit orthogonal plane.
theorem plane_repr {n : Nat} (a b z : Vec R n) (ha : normSq a=1) (hb : normSq b=1)
    (hab : dot a b=0) (hz : normSq z=dot z a*dot z a+dot z b*dot z b) :
    z=lin2 a b (dot z a,dot z b) := by
  apply sub_eq_zero
  apply norm_zero
  rw [norm_sub,dot_lin2_right]
  unfold lin2
  rw [norm_add,norm_scale,norm_scale,dot_scale,dot_scale_right,ha,hb,hab,hz]
  simp only [Prod.fst,Prod.snd]
  grind

theorem no_four_above_rot (d : Coeff R 4) (t : R) (H : RotEq d t) (ht : 1<t) : False := by
  have ht0 : 0<t := by grind
  have htn : normSq d.h≠0 := by rw [H.hn];grind
  let g := subV d.w22 (scaleV (dot d.w22 d.h/normSq d.h) d.h)
  have hgne : g≠zeroV := by
    intro hz
    have he := congrArg normSq hz
    change normSq g=normSq zeroV at he
    rw [norm_zeroV] at he
    dsimp [g] at he
    rw [projection_residual_norm _ _ htn,H.hn,H.w22n] at he
    have hm := Field.div_mul_cancel (x:=dot d.w22 d.h*dot d.w22 d.h) (show t≠0 by grind)
    have hsq : dot d.w22 d.h*dot d.w22 d.h=t := by grind
    have hb := cauchy d.e2 d.f2
    rw [H.e2n,H.f2n] at hb
    have hw := H.hw22
    have heq : dot d.e2 d.f2*dot d.e2 d.f2=t := by grind
    rw [heq] at hb
    grind
  have hgp := norm_pos g hgne
  have hgh : dot d.h g=0 := by
    rw [dot_comm d.h g]; dsimp [g]; rw [dot_sub,dot_scale]
    change dot d.w22 d.h-dot d.w22 d.h/normSq d.h*normSq d.h=0
    rw [Field.div_mul_cancel htn]; grind
  have hge1 : dot d.e1 g=0 := by rw [dot_comm d.e1 g]; dsimp [g]; rw [dot_sub,dot_scale,H.w22e1,H.he1]; grind
  have hge2 : dot d.e2 g=0 := by rw [dot_comm d.e2 g]; dsimp [g]; rw [dot_sub,dot_scale,H.w22e2,H.he2]; grind
  have hgf1 : dot d.f1 g=0 := by rw [dot_comm d.f1 g]; dsimp [g]; rw [dot_sub,dot_scale,H.w22f1,H.hf1]; grind
  have hgf2 : dot d.f2 g=0 := by rw [dot_comm d.f2 g]; dsimp [g]; rw [dot_sub,dot_scale,H.w22f2,H.hf2]; grind
  have hE := orth_four d.h d.e1 d.e2 g (by rw [H.hn];exact ht0) (by rw [H.e1n];grind) (by rw [H.e2n];grind) hgp H.he1 H.he2 hgh H.ee hge1 hge2
  have hF := orth_four d.h d.f1 d.f2 g (by rw [H.hn];exact ht0) (by rw [H.f1n];grind) (by rw [H.f2n];grind) hgp H.hf1 H.hf2 hgh H.ff hgf1 hgf2
  have he1 := norm_four d.h d.f1 d.f2 g d.e1 hF
  rw [dot_comm d.e1 d.h,H.he1,hge1,H.f1n,H.f2n] at he1
  have he1' : normSq d.e1=dot d.e1 d.f1*dot d.e1 d.f1+dot d.e1 d.f2*dot d.e1 d.f2 := by grind
  have he1rep := plane_repr d.f1 d.f2 d.e1 H.f1n H.f2n H.ff he1'
  have hw12e1 : dot d.w12 d.e1=0 := by
    conv => lhs; rw [he1rep]
    rw [dot_lin2_right,H.w12f1,H.w12f2]; grind
  have hw11e2 : dot d.w11 d.e2=0 := by have := H.skE; grind
  have hW := orth_four d.e1 d.e2 d.w11 d.w12 (by rw [H.e1n];grind) (by rw [H.e2n];grind)
    (by rw [H.w11n];grind) (by rw [H.w12n];grind) H.ee (by rw [dot_comm];exact H.w11e1)
    (by rw [dot_comm];exact hw12e1) (by rw [dot_comm];exact hw11e2) (by rw [dot_comm];exact H.w12e2) H.w11w12
  have hht := norm_four d.e1 d.e2 d.w11 d.w12 d.h hW
  rw [H.hn,H.he1,H.he2,H.e1n,H.e2n,H.w11n,H.w12n,dot_comm d.h d.w11,dot_comm d.h d.w12] at hht
  have hf1 := norm_four d.h d.e1 d.e2 g d.f1 hE
  rw [H.f1n,H.e1n,H.e2n,dot_comm d.f1 d.h,H.hf1,hgf1,dot_comm d.f1 d.e1,dot_comm d.f1 d.e2] at hf1
  have hw11 := H.hw11
  have hw12 := H.hw12
  grind

theorem no_four_above (d : Coeff R 4) (t : R) (hs : SquareRoots (R:=R)) (ht : 1<t) : ¬ Normal d t 1 1 1 := by
  intro h; obtain ⟨d',H⟩ := rotate d t (extract d t 1 1 1 h) hs
  exact no_four_above_rot d' t H ht

#print axioms no_three
#print axioms no_four_above

-- Change the two line coordinates and the common output scale, leaving planes fixed.
def Coeff.rescale {n : Nat} (d : Coeff R n) (a b c : R) : Coeff R n :=
  ⟨scaleV (c*a*b) d.h,scaleV (c*a) d.e1,scaleV (c*a) d.e2,
   scaleV (c*b) d.f1,scaleV (c*b) d.f2,scaleV c d.w11,scaleV c d.w12,
   scaleV c d.w21,scaleV c d.w22⟩

theorem rescale_eval {n : Nat} (d : Coeff R n) (a b c u v : R) (x y : Plane R) :
    (d.rescale a b c).eval u v x y = scaleV c (d.eval (a*u) (b*v) x y) := by
  funext i
  simp [Coeff.rescale,Coeff.eval,Coeff.E,Coeff.F,Coeff.W,lin2,bil2,scaleV,addV]
  grind

theorem rescale_normal {n : Nat} (d : Coeff R n) (A B C D a b c : R) (H : Normal d A B C D) :
    Normal (d.rescale a b c) (A*a*a*b*b*c*c) (B*a*a*c*c) (C*b*b*c*c) (D*c*c) := by
  intro u v x y
  rw [rescale_eval,norm_scale,H]
  grind

theorem normalize {n : Nat} (d : Coeff R n) (A B C D : R) (H : Normal d A B C D)
    (hs : SquareRoots (R:=R)) (hB : 0<B) (hC : 0<C) (hD : 0<D) :
    ∃ d' : Coeff R n, Normal d' (A*D/(B*C)) 1 1 1 := by
  obtain ⟨a,ha⟩ := hs (D/B) (div_pos _ _ hD hB)
  obtain ⟨b,hb⟩ := hs (D/C) (div_pos _ _ hD hC)
  obtain ⟨c,hc⟩ := hs (1/D) (div_pos _ _ (by grind) hD)
  have hBne : B≠0 := by grind
  have hCne : C≠0 := by grind
  have hDne : D≠0 := by grind
  have ha' := Field.div_mul_cancel (x:=D) hBne
  have hb' := Field.div_mul_cancel (x:=D) hCne
  have hc' := Field.div_mul_cancel (x:=(1:R)) hDne
  have ha'' : B*a*a=D := by grind
  have hb'' : C*b*b=D := by grind
  have hc'' : D*c*c=1 := by grind
  have hA : A*a*a*b*b*c*c=A*D/(B*C) := by
    have hbc : B*C≠0 := by grind
    have hm := Field.div_mul_cancel (x:=A*D) hbc
    have h1 : (A*a*a*b*b*c*c)*(B*C)=A*D := by grind
    grind
  refine ⟨d.rescale a b c,?_⟩
  have hh := rescale_normal d A B C D a b c H
  rw [hA,show B*a*a*c*c=1 by grind,show C*b*b*c*c=1 by grind,hc''] at hh
  exact hh

theorem no_five_weights (d : Coeff R 5) (A B C D : R) (hs : SquareRoots (R:=R))
    (hA : 0≤A) (hB : 0<B) (hC : 0<C) (hD : 0<D) (hdet : A*D<B*C) : ¬ Normal d A B C D := by
  intro h
  obtain ⟨d',H⟩ := normalize d A B C D h hs hB hC hD
  have hbc := OrderedRing.mul_pos hB hC
  have had := OrderedRing.mul_nonneg hA (show 0≤D by grind)
  have ht0 := div_nonneg _ _ had hbc
  have ht1 : A*D/(B*C)<1 := by
    by_cases hn : A*D/(B*C)<1
    · exact hn
    · have h := OrderedRing.mul_le_mul_of_nonneg_right (show 1≤A*D/(B*C) by grind) (show 0≤B*C by grind)
      have he := Field.div_mul_cancel (x:=A*D) (show B*C≠0 by grind)
      grind
  exact no_five_below d' _ hs ht0 ht1 H

theorem no_four_weights (d : Coeff R 4) (A B C D : R) (hs : SquareRoots (R:=R))
    (hB : 0<B) (hC : 0<C) (hD : 0<D) (hdet : B*C<A*D) : ¬ Normal d A B C D := by
  intro h
  obtain ⟨d',H⟩ := normalize d A B C D h hs hB hC hD
  have hbc := OrderedRing.mul_pos hB hC
  have ht : 1<A*D/(B*C) := by
    by_cases hn : 1<A*D/(B*C)
    · exact hn
    · have hh := OrderedRing.mul_le_mul_of_nonneg_right (show A*D/(B*C)≤1 by grind) (show 0≤B*C by grind)
      have he := Field.div_mul_cancel (x:=A*D) (show B*C≠0 by grind)
      grind
  exact no_four_above d' _ hs ht H

#print axioms no_five_weights
#print axioms no_four_weights

-- A literal 3x3 source-coordinate model: arbitrary coefficient vector for each
-- of the nine products Xi*Yj, with no symmetry requirement on the summands.
abbrev Triple (R : Type) := R × Plane R

def tn (x : Triple R) : R := x.1*x.1+pn x.2
def tsum (x : Triple R) : R := x.1+x.2.1+x.2.2

def change3 (a b c : Triple R) (u : R) (x : Plane R) : Triple R :=
  (u*a.1+x.1*b.1+x.2*c.1,
   (u*a.2.1+x.1*b.2.1+x.2*c.2.1,u*a.2.2+x.1*b.2.2+x.2*c.2.2))

def Coeff.at3 {n : Nat} (d : Coeff R n) (x y : Triple R) := d.eval x.1 y.1 x.2 y.2

def Coeff.rebase {n : Nat} (d : Coeff R n) (a b c e f g : Triple R) : Coeff R n :=
  ⟨d.at3 a e,d.at3 a f,d.at3 a g,d.at3 b e,d.at3 c e,
   d.at3 b f,d.at3 b g,d.at3 c f,d.at3 c g⟩

theorem rebase_eval {n : Nat} (d : Coeff R n) (a b c e f g : Triple R) (u v : R) (x y : Plane R) :
    (d.rebase a b c e f g).eval u v x y = d.at3 (change3 a b c u x) (change3 e f g v y) := by
  funext i
  simp [Coeff.rebase,Coeff.at3,Coeff.eval,Coeff.E,Coeff.F,Coeff.W,lin2,bil2,scaleV,addV,change3]
  grind

def axis1 (s : R) : Triple R := (s,(s,s))
def axis2 (s : R) : Triple R := (s,(-s,0))
def axis3 (s : R) : Triple R := (s,(s,-2*s))

theorem orthonormal_change_norm (a b c u : R) (x : Plane R)
    (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) :
    tn (change3 (axis1 a) (axis2 b) (axis3 c) u x)=u*u+pn x := by
  simp [tn,pn,pdot,change3,axis1,axis2,axis3]
  grind

theorem orthonormal_change_sum (a b c u : R) (x : Plane R) (ha : 3*a*a=1) :
    tsum (change3 (axis1 a) (axis2 b) (axis3 c) u x)*
    tsum (change3 (axis1 a) (axis2 b) (axis3 c) u x)=3*u*u := by
  simp [tsum,change3,axis1,axis2,axis3]
  grind

-- The exact original monic counterexample is lambda=9.  Lambda>9 gives
-- a strictly positive definite counterexample with the same rank obstruction.
def monicFamily (lambda : R) (x y : Triple R) : R :=
  (lambda*tn x*tn y-tsum x*tsum x*tsum y*tsum y)/(lambda-1)

theorem monic_rebase {n : Nat} (d : Coeff R n) (lambda : R) (hs : SquareRoots (R:=R))
    (hl : 9≤lambda) (H : ∀ x y : Triple R, normSq (d.at3 x y)=monicFamily lambda x y) :
    ∃ d' : Coeff R n, Normal d' ((lambda-9)/(lambda-1)) (lambda/(lambda-1)) (lambda/(lambda-1)) (lambda/(lambda-1)) := by
  obtain ⟨a,ha⟩ := hs (1/3) (div_pos _ _ (by grind) (by grind))
  obtain ⟨b,hb⟩ := hs (1/2) (div_pos _ _ (by grind) (by grind))
  obtain ⟨c,hc⟩ := hs (1/6) (div_pos _ _ (by grind) (by grind))
  have h3 := Field.div_mul_cancel (x:=(1:R)) (show (3:R)≠0 by grind)
  have h2 := Field.div_mul_cancel (x:=(1:R)) (show (2:R)≠0 by grind)
  have h6 := Field.div_mul_cancel (x:=(1:R)) (show (6:R)≠0 by grind)
  have ha' : 3*a*a=1 := by grind
  have hb' : 2*b*b=1 := by grind
  have hc' : 6*c*c=1 := by grind
  refine ⟨d.rebase (axis1 a) (axis2 b) (axis3 c) (axis1 a) (axis2 b) (axis3 c),?_⟩
  intro u v x y
  rw [rebase_eval,H]
  unfold monicFamily
  rw [orthonormal_change_norm _ _ _ _ _ ha' hb' hc',orthonormal_change_norm _ _ _ _ _ ha' hb' hc']
  rw [show tsum (change3 (axis1 a) (axis2 b) (axis3 c) u x)*tsum (change3 (axis1 a) (axis2 b) (axis3 c) u x)*tsum (change3 (axis1 a) (axis2 b) (axis3 c) v y)*tsum (change3 (axis1 a) (axis2 b) (axis3 c) v y)=(tsum (change3 (axis1 a) (axis2 b) (axis3 c) u x)*tsum (change3 (axis1 a) (axis2 b) (axis3 c) u x))*(tsum (change3 (axis1 a) (axis2 b) (axis3 c) v y)*tsum (change3 (axis1 a) (axis2 b) (axis3 c) v y)) by grind]
  rw [orthonormal_change_sum _ _ _ _ _ ha',orthonormal_change_sum _ _ _ _ _ ha']
  grind

theorem monic_family_no_five (d : Coeff R 5) (lambda : R) (hs : SquareRoots (R:=R)) (hl : 9≤lambda) :
    ¬ (∀ x y : Triple R, normSq (d.at3 x y)=monicFamily lambda x y) := by
  intro h
  obtain ⟨d',H⟩ := monic_rebase d lambda hs hl h
  have hpos : 0<lambda-1 := by grind
  have hlpos : 0<lambda := by grind
  have hB := div_pos lambda (lambda-1) hlpos hpos
  have hA := div_nonneg (lambda-9) (lambda-1) (by grind) hpos
  have hdiff := div_pos 9 (lambda-1) (by grind) hpos
  have he : lambda/(lambda-1)-(lambda-9)/(lambda-1)=9/(lambda-1) := by grind
  have hdet := OrderedRing.mul_lt_mul_of_pos_right (show (lambda-9)/(lambda-1)<lambda/(lambda-1) by grind) hB
  exact no_five_weights d' _ _ _ _ hs hA hB hB hB hdet H

theorem triple_norm_nonneg (x : Triple R) : 0≤tn x := by
  have h1 := sq_nonneg x.1
  have h2 := sq_nonneg x.2.1
  have h3 := sq_nonneg x.2.2
  simp [tn,pn,pdot]; grind

theorem triple_sum_bound (x : Triple R) : tsum x*tsum x≤3*tn x := by
  have h1 := sq_nonneg (x.1-x.2.1)
  have h2 := sq_nonneg (x.1-x.2.2)
  have h3 := sq_nonneg (x.2.1-x.2.2)
  simp [tsum,tn,pn,pdot]; grind

theorem monic_family_psd (lambda : R) (hl : 9≤lambda) (x y : Triple R) : 0≤monicFamily lambda x y := by
  have h1 := triple_sum_bound x
  have h2 := triple_sum_bound y
  have hx := triple_norm_nonneg x
  have hy := triple_norm_nonneg y
  have hsy := sq_nonneg (tsum y)
  have hmul1 := OrderedRing.mul_le_mul_of_nonneg_right h1 hsy
  have hmul2 := OrderedRing.mul_le_mul_of_nonneg_right h2 (show 0≤3*tn x by grind)
  have hmul3 := OrderedRing.mul_le_mul_of_nonneg_right hl (OrderedRing.mul_nonneg hx hy)
  unfold monicFamily
  apply div_nonneg _ _ (by grind) (by grind)

def swap12 (x : Triple R) : Triple R := (x.2.1,(x.1,x.2.2))
def swap23 (x : Triple R) : Triple R := (x.1,(x.2.2,x.2.1))

theorem monic_family_symmetry (lambda : R) (x y : Triple R) :
    monicFamily lambda (swap12 x) y=monicFamily lambda x y ∧
    monicFamily lambda (swap23 x) y=monicFamily lambda x y ∧
    monicFamily lambda x (swap12 y)=monicFamily lambda x y ∧
    monicFamily lambda x (swap23 y)=monicFamily lambda x y := by
  simp [monicFamily,tn,tsum,pn,pdot,swap12,swap23]
  constructor <;> try grind

def std3 (i : Fin 3) : Triple R := Fin.cases (1,(0,0)) (Fin.cases (0,(1,0)) (Fin.cases (0,(0,1)) Fin.elim0)) i

theorem std3_norm_sum (i : Fin 3) : tn (std3 (R:=R) i)=1 ∧ tsum (std3 (R:=R) i)=1 := by
  refine Fin.cases ?_ (fun i => Fin.cases ?_ (fun i => Fin.cases ?_ (fun k => Fin.elim0 k) i) i) i
  · change tn ((1,(0,0)):Triple R)=1 ∧ tsum ((1,(0,0)):Triple R)=1
    simp [tn,tsum,pn,pdot]; grind
  · change tn ((0,(1,0)):Triple R)=1 ∧ tsum ((0,(1,0)):Triple R)=1
    simp [tn,tsum,pn,pdot]; grind
  · change tn ((0,(0,1)):Triple R)=1 ∧ tsum ((0,(0,1)):Triple R)=1
    simp [tn,tsum,pn,pdot]; grind

theorem monic_family_monic (lambda : R) (hl : 9≤lambda) (i j : Fin 3) : monicFamily lambda (std3 i) (std3 j)=1 := by
  obtain ⟨hi,his⟩ := std3_norm_sum (R:=R) i
  obtain ⟨hj,hjs⟩ := std3_norm_sum (R:=R) j
  unfold monicFamily
  rw [hi,his,hj,hjs]
  grind

#print axioms monic_family_no_five
#print axioms monic_family_psd
#print axioms monic_family_symmetry
#print axioms monic_family_monic
end SymmetricRank36
