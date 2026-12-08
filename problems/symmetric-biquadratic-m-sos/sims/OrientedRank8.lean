import StructuredBiquadratic8
open Lean.Grind Std
namespace OrientedRank8
open StructuredBiquadratic8
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- If the PSD comparison is saturated by a strictly positive vector,
-- every entry inequality is saturated, in any finite dimension.
theorem weighted_saturation {n : Nat} (G H : Fin n -> Fin n -> R)
    (p : Vec R n) (hp : forall i, 0 < p i)
    (hentry : forall i j, G i j <= H i j)
    (hG : 0 <= quad G p) (hH : quad H p = 0) : G = H := by
  let d : Fin n -> Fin n -> R := fun i j => (H i j-G i j)*p i*p j
  have hd : forall i j, 0 <= d i j := by
    intro i j
    have h1 : 0 <= H i j-G i j := by have := hentry i j; grind
    have h2 := OrderedRing.mul_nonneg h1 (by have := hp i; grind : 0 <= p i)
    exact OrderedRing.mul_nonneg h2 (by have := hp j; grind)
  have he : forall i, vsum (d i) =
      vsum (fun j => H i j*p i*p j) - vsum (fun j => G i j*p i*p j) := by
    intro i
    have hfun : d i = (fun j => H i j*p i*p j + (-1)*(G i j*p i*p j)) := by
      funext j; dsimp [d]; grind
    rw [hfun, vsum_add, vsum_scale]
    grind
  have hsum : vsum (fun i => vsum (d i)) = quad H p - quad G p := by
    unfold quad
    have hf : (fun i => vsum (d i)) = (fun i => vsum (fun j => H i j*p i*p j) + (-1)*vsum (fun j => G i j*p i*p j)) := by
      funext i; rw [he i]; grind
    rw [hf, vsum_add, vsum_scale]; grind
  have hnon : forall i, 0 <= vsum (d i) := fun i => vsum_nonneg _ (hd i)
  have htot := vsum_nonneg _ hnon
  have hzero : vsum (fun i => vsum (d i)) = 0 := by grind
  have hi := vsum_eq_zero_nonneg _ hnon hzero
  funext i j
  have hz := vsum_eq_zero_nonneg _ (hd i) (hi i) j
  change (H i j-G i j)*p i*p j=0 at hz
  have hpi : p i ≠ 0 := by have := hp i; grind
  have hpj : p j ≠ 0 := by have := hp j; grind
  grind

-- Multiplicative form of the four-point ratio compatibility equations.
theorem ratio_potential (a b c d e f : R)
    (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hd : 0<d) (_he : 0<e) (_hf : 0<f)
    (h1 : d*e=f*b) (h2 : a*c*b=f) (h3 : a*e=d*c) :
    d=a*b /\ e=b*c /\ f=a*b*c := by
  have hdc : (d*d-(a*b)*(a*b))*c=0 := by grind
  have hd2 : d*d=(a*b)*(a*b) := by grind
  have hab := OrderedRing.mul_nonneg (by grind : 0<=a) (by grind : 0<=b)
  have hd0 : 0<=d := by grind
  have hda : d<=a*b := (sq_le_sq_iff d (a*b) hd0 hab).mp (by grind)
  have had : a*b<=d := (sq_le_sq_iff (a*b) d hab hd0).mp (by grind)
  have hD : d=a*b := by grind
  have hE : e=b*c := by grind
  exact ⟨hD,hE,by grind⟩

-- A second-order nondegenerate recurrence has at most two free
-- initial coordinates. This is the kernel-dimension core for a cycle.
theorem recurrence_zero (m : Nat) (u a b c : Nat -> R)
    (h0 : u 0=0) (h1 : u 1=0)
    (hrec : forall i, i+2<m -> a i ≠ 0 /\ a i*u (i+2)+b i*u (i+1)+c i*u i=0) :
    forall j, j<m -> u j=0 := by
  have H : forall k, k+1<m -> u k=0 /\ u (k+1)=0 := by
    intro k
    induction k with
    | zero => intro _; exact ⟨h0,h1⟩
    | succ k ih =>
      intro hk
      have hprev := ih (by omega)
      have hr := hrec k (by omega)
      have hz : u (k+2)=0 := by grind
      exact ⟨hprev.2,hz⟩
  intro j hj
  cases j with
  | zero => exact h0
  | succ k => exact (H k (by omega)).2

theorem path_zero (m : Nat) (u a b c : Nat -> R)
    (h0 : u 0=0) (hfirst : a 0 ≠ 0 /\ a 0*u 1+b 0*u 0=0)
    (hrec : forall i, i+2<m -> a i ≠ 0 /\ a i*u (i+2)+b i*u (i+1)+c i*u i=0) :
    forall j, j<m -> u j=0 := by
  have h1 : u 1=0 := by grind
  exact recurrence_zero m u a b c h0 h1 hrec

theorem cycle9_nullity_bound (k a b : Nat) (hk : k<9)
    (ha1 : a<=k) (_ha2 : a<=9-k) (hb : b<=9-k) : a+b<=9 := by omega

-- Exact finite support, independently of numerical matrix calculations.
def independent (q : List Nat) (n : Nat) : Bool :=
  q.all (fun a => q.all (fun b => a == b || ((a+1)%n != b && (b+1)%n != a)))
def quads (n : Nat) : List (List Nat) :=
  (List.range n).flatMap (fun a => (List.range n).flatMap (fun b =>
    (List.range n).flatMap (fun c => (List.range n).filterMap (fun d =>
      if a<b && b<c && c<d && independent [a,b,c,d] n then some [a,b,c,d] else none))))

theorem quads9 : quads 9 = [[0,2,4,6],[0,2,4,7],[0,2,5,7],[0,3,5,7],
    [1,3,5,7],[1,3,5,8],[1,3,6,8],[1,4,6,8],[2,4,6,8]] := by decide

theorem quads8 : quads 8 = [[0,2,4,6],[1,3,5,7]] := by decide

theorem quads7 : quads 7 = [] := by decide

def cycquad (i : Nat) : List Nat := (List.range 9).filter (fun j => [i%9,(i+2)%9,(i+4)%9,(i+6)%9].contains j)

theorem cyclic_quads9 : ((List.range 9).map cycquad).all (fun q => (quads 9).contains q) = true /\
    (quads 9).all (fun q => ((List.range 9).map cycquad).contains q) = true := by decide

def shared (p q : List Nat) : Nat := (p.filter (fun x => q.contains x)).length

theorem packing9 : shared (cycquad 0) (cycquad 3) = 1 /\
    shared (cycquad 0) (cycquad 6) = 1 /\ shared (cycquad 3) (cycquad 6) = 1 := by decide

#print axioms weighted_saturation
#print axioms ratio_potential
#print axioms recurrence_zero
#print axioms path_zero
#print axioms cycle9_nullity_bound
#print axioms quads9
#print axioms quads8
#print axioms quads7
#print axioms cyclic_quads9
#print axioms packing9
end OrientedRank8
