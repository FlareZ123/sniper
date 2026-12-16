import StructuredBiquadratic8
import OrientedRank8
open Lean.Grind Std
namespace GeneralBiquadratic8
open StructuredBiquadratic8 OrientedRank8
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Min-max obstruction for a positive diagonal, nonnegative off-diagonal
-- matrix with row sums of the off-diagonal part bounded by b<a.
theorem minmax_positive (a b m M : R) (ha : b<a) (_hb : 0<=b)
    (_hm : m<=M) (hM : 0<M)
    (hlo : 1<=a*m+b*M) (hhi : a*M+b*m<=1) : 0<m := by
  apply Classical.byContradiction
  intro h
  have hd : 0<a-b := by grind
  have hdiff : 0<M-m := by grind
  have hp := OrderedRing.mul_pos hd hdiff
  grind

theorem exists_min {n : Nat} (p : Vec R (n+1)) : exists i, forall j, p i<=p j := by
  induction n with
  | zero =>
    refine ⟨0, ?_⟩
    intro j
    have hj : j=0 := by omega
    rw [hj]
    grind
  | succ n ih =>
    obtain ⟨i, hi⟩ := ih (fun j : Fin (n+1) => p j.succ)
    by_cases h : p 0<=p i.succ
    · refine ⟨0, ?_⟩
      intro j
      refine Fin.cases ?_ (fun k => ?_) j
      · grind
      · have hk := hi k
        grind
    · refine ⟨i.succ, ?_⟩
      intro j
      refine Fin.cases ?_ (fun k => ?_) j
      · grind
      · exact hi k

theorem exists_max {n : Nat} (p : Vec R (n+1)) : exists i, forall j, p j<=p i := by
  obtain ⟨i, hi⟩ := exists_min (fun j => -p j)
  exact ⟨i, fun j => by have hj := hi j; grind⟩

theorem positive_solution {n : Nat} (a b : R) (g : Fin (n+1) -> Fin (n+1) -> R)
    (p : Vec R (n+1)) (ha : b<a) (hb : 0<=b)
    (hg : forall i j, 0<=g i j) (hs : forall i, vsum (g i)<=b)
    (he : forall i, a*p i + vsum (fun j => g i j*p j)=1) : forall i, 0<p i := by
  obtain ⟨i, hi⟩ := exists_min p
  obtain ⟨k, hk⟩ := exists_max p
  have ha0 : 0<=a := by grind
  have hmax : 0<p k := by
    apply Classical.byContradiction
    intro h
    have hp : forall j, p j<=0 := fun j => by have hj := hk j; grind
    have hsum : vsum (fun j => g k j*p j)<=0 := by
      rw [← vsum_zero (R:=R) (n+1)]
      apply vsum_mono
      intro j
      have hneg : 0<= -p j := by have h := hp j; grind
      have hprod := OrderedRing.mul_nonneg (hg k j) hneg
      grind
    have hprod := OrderedRing.mul_nonneg ha0 (by have h := hp k; grind : 0<= -p k)
    have hh := he k
    grind
  have hmin : 0<p i := by
    apply Classical.byContradiction
    intro hn
    have hi0 : p i<=0 := by grind
    have hbound1 : vsum (fun j => g i j*p j)<=p k*vsum (g i) := by
      rw [← vsum_scale]
      apply vsum_mono
      intro j
      have hdiff : 0<=p k-p j := by have h := hk j; grind
      have hprod := OrderedRing.mul_nonneg (hg i j) hdiff
      grind
    have hbound2 : p i*vsum (g k)<=vsum (fun j => g k j*p j) := by
      rw [← vsum_scale]
      apply vsum_mono
      intro j
      have hdiff : 0<=p j-p i := by have h := hi j; grind
      have hprod := OrderedRing.mul_nonneg (hg k j) hdiff
      grind
    have hprod1 := OrderedRing.mul_nonneg (by grind : 0<=p k) (by have h := hs i; grind : 0<=b-vsum (g i))
    have hprod2 := OrderedRing.mul_nonneg (by grind : 0<= -p i) (by have h := hs k; grind : 0<=b-vsum (g k))
    have hei := he i
    have hek := he k
    have h1 : 1<=a*p i+b*p k := by grind
    have h2 : a*p k+b*p i<=1 := by grind
    have h3 := minmax_positive a b (p i) (p k) ha hb (hi k) hmax h1 h2
    grind
  intro j
  have hj := hi j
  grind

-- The root increments are at least the parameter increments.
theorem geometric_increment (a b t d u v : R)
    (ha : 0<=a) (hb : 0<=b) (ht : 0<=t) (hd : 0<=d)
    (hu : 0<=u) (hv : 0<=v)
    (h1 : u*u=(a+t)*(b+t)) (h2 : v*v=(a+t+d)*(b+t+d)) : u+d<=v := by
  have hsum : 0<=a+b+2*t := by grind
  have hs := sq_nonneg (a-b)
  have he : (2*u)*(2*u)<=(a+b+2*t)*(a+b+2*t) := by grind
  have hle := (sq_le_sq_iff (2*u) (a+b+2*t) (by grind) hsum).mp he
  have hmul := OrderedRing.mul_nonneg hd (by grind : 0<=a+b+2*t-2*u)
  have hle2 : (u+d)*(u+d)<=v*v := by grind
  exact (sq_le_sq_iff (u+d) v (by grind) hv).mp hle2

-- Strict Jensen over two points for the geometric mean, via its exact
-- rank-one determinant identity. No division or analytic derivatives.
theorem geometric_mix (a b c d l m u v w : R)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d)
    (hl : 0<l) (hm : 0<m) (hu : 0<=u) (hv : 0<=v) (hw : 0<=w)
    (h1 : u*u=a*b) (h2 : v*v=c*d)
    (h3 : w*w=(l*a+m*c)*(l*b+m*d)) :
    l*u+m*v<=w ∧ (l*u+m*v=w ↔ a*d=b*c) := by
  have hx : 0<=a*d+b*c := by
    have hA := OrderedRing.mul_nonneg (by grind : 0<=a) (by grind : 0<=d)
    have hB := OrderedRing.mul_nonneg (by grind : 0<=b) (by grind : 0<=c)
    grind
  have hy : 0<=2*u*v := by have hp := OrderedRing.mul_nonneg hu hv; grind
  have hs := sq_nonneg (a*d-b*c)
  have hp0 : (u*v)*(u*v)=(a*d)*(b*c) := by
    calc
      (u*v)*(u*v) = (u*u)*(v*v) := by grind
      _ = (a*b)*(c*d) := by rw [h1,h2]
      _ = (a*d)*(b*c) := by grind
  have hsq : (2*u*v)*(2*u*v)<=(a*d+b*c)*(a*d+b*c) := by
    have he : (a*d+b*c)*(a*d+b*c)-(2*u*v)*(2*u*v)=(a*d-b*c)*(a*d-b*c) := by grind -mbtc
    grind -mbtc
  have hle := (sq_le_sq_iff (2*u*v) (a*d+b*c) hy hx).mp hsq
  have hlm := OrderedRing.mul_pos hl hm
  have hp := OrderedRing.mul_nonneg (by grind : 0<=l*m) (by grind : 0<=a*d+b*c-2*u*v)
  have hsum : 0<=l*u+m*v := by
    have hp1 := OrderedRing.mul_nonneg (by grind : 0<=l) hu
    have hp2 := OrderedRing.mul_nonneg (by grind : 0<=m) hv
    grind
  have hdet : w*w-(l*u+m*v)*(l*u+m*v)=l*m*(a*d+b*c-2*u*v) := by grind -mbtc
  have hle2 : (l*u+m*v)*(l*u+m*v)<=w*w := by grind -mbtc
  refine ⟨(sq_le_sq_iff _ _ hsum hw).mp hle2, ?_⟩
  constructor
  · intro he
    have heq : l*m*(a*d+b*c-2*u*v)=0 := by grind -mbtc
    have hz : a*d+b*c=2*u*v := by grind -mbtc
    have hzero : (a*d-b*c)*(a*d-b*c)=0 := by grind -mbtc
    grind
  · intro he
    have heq : (2*u*v)*(2*u*v)=(a*d+b*c)*(a*d+b*c) := by grind -mbtc
    have hl := (sq_le_sq_iff (2*u*v) (a*d+b*c) hy hx).mp (by grind)
    have hr := (sq_le_sq_iff (a*d+b*c) (2*u*v) hx hy).mp (by grind)
    have he2 : a*d+b*c=2*u*v := by grind
    have hs2 : (l*u+m*v)*(l*u+m*v)=w*w := by grind -mbtc
    have hL := (sq_le_sq_iff (l*u+m*v) w hsum hw).mp (by grind)
    have hR := (sq_le_sq_iff w (l*u+m*v) hw hsum).mp (by grind)
    grind

-- Interchange finite sums over possibly different index sizes.
theorem vsum_swap {m n : Nat} (f : Fin m -> Fin n -> R) :
    vsum (fun i => vsum (f i)) = vsum (fun j => vsum (fun i => f i j)) := by
  induction m with
  | zero =>
    simp only [vsum]
    rw [vsum_zero]
  | succ m ih =>
    simp only [vsum]
    rw [vsum_add, ih]

def bil {n : Nat} (M : Fin n -> Fin n -> R) (x y : Vec R n) : R :=
  vsum (fun i => vsum (fun j => M i j * x i * y j))

theorem bil_symm {n : Nat} (M : Fin n -> Fin n -> R) (hs : forall i j, M i j=M j i)
    (x y : Vec R n) : bil M x y=bil M y x := by
  unfold bil
  rw [vsum_swap]
  congr 1
  funext j
  congr 1
  funext i
  rw [hs i j]
  grind

theorem bil_solution {n : Nat} (M : Fin n -> Fin n -> R) (x p : Vec R n)
    (he : forall i, vsum (fun j => M i j*p j)=1) : bil M x p=vsum x := by
  unfold bil
  congr 1
  funext i
  have hfun : (fun j => M i j*x i*p j) = (fun j => x i*(M i j*p j)) := by
    funext j; grind
  rw [hfun, vsum_scale, he]
  grind

theorem bil_scale_left {n : Nat} (M : Fin n -> Fin n -> R) (a : R) (x y : Vec R n) :
    bil M (fun i => a*x i) y=a*bil M x y := by
  unfold bil
  have hf : (fun i => vsum (fun j => M i j*(a*x i)*y j)) =
      (fun i => a*vsum (fun j => M i j*x i*y j)) := by
    funext i
    rw [← vsum_scale]
    congr 1
    funext j; grind
  rw [hf, vsum_scale]

theorem bil_scale_right {n : Nat} (M : Fin n -> Fin n -> R) (a : R) (x y : Vec R n) :
    bil M x (fun i => a*y i)=a*bil M x y := by
  unfold bil
  have hf : (fun i => vsum (fun j => M i j*x i*(a*y j))) =
      (fun i => a*vsum (fun j => M i j*x i*y j)) := by
    funext i
    rw [← vsum_scale]
    congr 1
    funext j; grind
  rw [hf, vsum_scale]

theorem bil_add_left {n : Nat} (M : Fin n -> Fin n -> R) (x y z : Vec R n) :
    bil M (fun i => x i+y i) z=bil M x z+bil M y z := by
  unfold bil
  have hf : (fun i => vsum (fun j => M i j*(x i+y i)*z j)) =
      (fun i => vsum (fun j => M i j*x i*z j)+vsum (fun j => M i j*y i*z j)) := by
    funext i
    rw [← vsum_add]
    congr 1
    funext j; grind
  rw [hf, vsum_add]

theorem bil_add_right {n : Nat} (M : Fin n -> Fin n -> R) (x y z : Vec R n) :
    bil M x (fun i => y i+z i)=bil M x y+bil M x z := by
  unfold bil
  have hf : (fun i => vsum (fun j => M i j*x i*(y j+z j))) =
      (fun i => vsum (fun j => M i j*x i*y j)+vsum (fun j => M i j*x i*z j)) := by
    funext i
    rw [← vsum_add]
    congr 1
    funext j; grind
  rw [hf, vsum_add]

theorem quad_rankone {n : Nat} (M : Fin n -> Fin n -> R) (x : Vec R n) :
    quad (fun i j => M i j-1) x=quad M x-vsum x*vsum x := by
  unfold quad
  have he : (fun i => vsum (fun j => (M i j-1)*x i*x j)) =
      (fun i => vsum (fun j => M i j*x i*x j)+(-vsum x)*x i) := by
    funext i
    have hf : (fun j => (M i j-1)*x i*x j) =
        (fun j => M i j*x i*x j+(-x i)*x j) := by funext j; grind
    rw [hf, vsum_add, vsum_scale]
    grind
  rw [he, vsum_add, vsum_scale]
  grind

-- The rank-one subtraction test, in all finite dimensions, given a
-- strictly positive solution M p = 1. This includes the positive test
-- vector when the comparison matrix is not a Z-matrix.
theorem rankone_criterion {n : Nat} (M : Fin (n+1) -> Fin (n+1) -> R)
    (p : Vec R (n+1)) (hM : forall x, 0<=quad M x)
    (hS : forall i j, M i j=M j i) (hp : forall i, 0<p i)
    (he : forall i, vsum (fun j => M i j*p j)=1) :
    (forall x, 0<=quad (fun i j => M i j-1) x) ↔ vsum p<=1 := by
  let q := vsum p
  have hq : 0<q := by
    dsimp [q]
    simp only [vsum]
    have ht := vsum_nonneg (fun i : Fin n => p i.succ) (fun i => by have h := hp i.succ; grind)
    have h0 := hp 0
    grind
  have hpp : quad M p=q := bil_solution M p p he
  constructor
  · intro h
    have h1 := h p
    rw [quad_rankone, hpp] at h1
    change q<=1
    apply Classical.byContradiction
    intro hn
    have hprod := OrderedRing.mul_pos hq (by grind : 0<q-1)
    grind
  · intro h
    intro x
    let s := vsum x
    have hx : bil M x p=s := bil_solution M x p he
    have hpx : bil M p x=s := by rw [bil_symm M hS, hx]
    have h0 := hM (fun i => q*x i+(-s)*p i)
    change 0<=bil M (fun i => q*x i+(-s)*p i) (fun i => q*x i+(-s)*p i) at h0
    rw [bil_add_left, bil_add_right, bil_add_right, bil_scale_left, bil_scale_left, bil_scale_left, bil_scale_left,
      bil_scale_right, bil_scale_right, bil_scale_right, bil_scale_right, hx, hpx] at h0
    have hpp' : bil M p p=q := hpp
    rw [hpp'] at h0
    have hxx : bil M x x=quad M x := rfl
    rw [hxx] at h0
    have hx0 := hM x
    change q<=1 at h
    have hA : 0<=q*quad M x-s*s := by
      apply Classical.byContradiction
      intro hn
      have hp := OrderedRing.mul_pos hq (by grind : 0<s*s-q*quad M x)
      grind
    have hB := OrderedRing.mul_nonneg (by grind : 0<=1-q) hx0
    rw [quad_rankone]
    change 0<=quad M x-s*s
    grind

-- Entrywise upper comparison is valid against this rank-one class even
-- without a Z-matrix assumption.
theorem positive_rankone_comparison {n : Nat} (M G : Fin (n+1) -> Fin (n+1) -> R)
    (p : Vec R (n+1)) (hM : forall x, 0<=quad M x)
    (hS : forall i j, M i j=M j i) (hp : forall i, 0<p i)
    (he : forall i, vsum (fun j => M i j*p j)=1)
    (hentry : forall i j, G i j<=M i j-1) (hG : forall x, 0<=quad G x) :
    forall x, 0<=quad (fun i j => M i j-1) x := by
  have h1 : quad G p<=quad (fun i j => M i j-1) p := by
    unfold quad
    apply vsum_mono
    intro i
    apply vsum_mono
    intro j
    have hdiff : 0<=M i j-1-G i j := by have h := hentry i j; grind
    have hp1 := OrderedRing.mul_nonneg hdiff (by have h := hp i; grind : 0<=p i)
    have hp2 := OrderedRing.mul_nonneg hp1 (by have h := hp j; grind : 0<=p j)
    grind
  have h0 := hG p
  have hpp : quad M p=vsum p := bil_solution M p p he
  have hq : 0<vsum p := by
    simp only [vsum]
    have ht := vsum_nonneg (fun i : Fin n => p i.succ) (fun i => by have h := hp i.succ; grind)
    have h := hp 0
    grind
  rw [quad_rankone,hpp] at h1
  have hsum : vsum p<=1 := by
    apply Classical.byContradiction
    intro hn
    have hprod := OrderedRing.mul_pos hq (by grind : 0<vsum p-1)
    grind
  exact (rankone_criterion M p hM hS hp he).mpr hsum

-- Lower bound for every symmetric nonnegative matrix with bounded row sums.
-- This is the finite-dimensional coercivity step behind invertibility.
theorem nonnegative_matrix_lower {n : Nat} (C : Fin n -> Fin n -> R)
    (b : R) (x : Vec R n) (hC : forall i j, 0<=C i j)
    (hS : forall i j, C i j=C j i) (hs : forall i, vsum (C i)<=b) :
    -(b*normSq x)<=quad C x := by
  have hpt : forall i j, -(C i j*(x i*x i)+C i j*(x j*x j)) <= 2*(C i j*x i*x j) := by
    intro i j
    have hsq := sq_nonneg (x i+x j)
    have hp := OrderedRing.mul_nonneg (hC i j) hsq
    grind
  have hbound : vsum (fun i => vsum (fun j => -(C i j*(x i*x i)+C i j*(x j*x j)))) <=
      vsum (fun i => vsum (fun j => 2*(C i j*x i*x j))) := by
    apply vsum_mono
    intro i
    apply vsum_mono
    intro j
    exact hpt i j
  have hleft : vsum (fun i => vsum (fun j => -(C i j*(x i*x i)+C i j*(x j*x j)))) =
      (-1)*vsum (fun i => vsum (fun j => C i j*(x i*x i))) +
      (-1)*vsum (fun i => vsum (fun j => C i j*(x j*x j))) := by
    have hf : (fun i => vsum (fun j => -(C i j*(x i*x i)+C i j*(x j*x j)))) =
        (fun i => (-1)*vsum (fun j => C i j*(x i*x i)) + (-1)*vsum (fun j => C i j*(x j*x j))) := by
      funext i
      have hg : (fun j => -(C i j*(x i*x i)+C i j*(x j*x j))) =
          (fun j => (-1)*(C i j*(x i*x i))+(-1)*(C i j*(x j*x j))) := by
        funext j; grind
      rw [hg, vsum_add, vsum_scale, vsum_scale]
    rw [hf, vsum_add, vsum_scale, vsum_scale]
  have heq : vsum (fun i => vsum (fun j => C i j*(x j*x j))) =
      vsum (fun i => vsum (fun j => C i j*(x i*x i))) := by
    rw [vsum_swap]
    congr 1
    funext j
    congr 1
    funext i
    rw [hS i j]
  have hright : vsum (fun i => vsum (fun j => 2*(C i j*x i*x j)))=2*quad C x := by
    unfold quad
    have hf : (fun i => vsum (fun j => 2*(C i j*x i*x j))) =
        (fun i => 2*vsum (fun j => C i j*x i*x j)) := by
      funext i; rw [vsum_scale]
    rw [hf, vsum_scale]
  have hr : vsum (fun i => vsum (fun j => C i j*(x i*x i)))<=b*normSq x := by
    unfold normSq dot
    rw [← vsum_scale]
    apply vsum_mono
    intro i
    have hf : (fun j => C i j*(x i*x i))=(fun j => (x i*x i)*C i j) := by
      funext j; grind
    rw [hf, vsum_scale]
    have hdiff : 0<=b-vsum (C i) := by have h := hs i; grind
    have hp := OrderedRing.mul_nonneg (sq_nonneg (x i)) hdiff
    grind
  rw [hleft, heq, hright] at hbound
  grind

-- Elementary exact scalar decomposition of the reciprocal-asymmetry loss.
theorem defect_formula (s a t g d : R) (hs : 0<=s) (ht : 0<=t)
    (hg : 0<=g) (hg2 : g*g=(s+t)*(s+t)-a*a) (hd : d=s+t-g) :
    0<=d ∧ d*(s+t+g)=a*a := by
  have hle : g<=s+t := (sq_le_sq_iff g (s+t) hg (by grind)).mp (by have h := sq_nonneg a; grind)
  exact ⟨by grind, by grind⟩

#print axioms minmax_positive
#print axioms positive_solution
#print axioms geometric_increment
#print axioms geometric_mix
#print axioms rankone_criterion
#print axioms positive_rankone_comparison
#print axioms nonnegative_matrix_lower
#print axioms defect_formula
end GeneralBiquadratic8
