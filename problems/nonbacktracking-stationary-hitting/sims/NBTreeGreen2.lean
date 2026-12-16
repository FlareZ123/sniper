import Std

namespace NBTreeGreen2

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

-- x and y are reciprocal vertex degrees, c the edge conductance.
-- On a tree, root diagonal x(1-x), neighbor potential xy.
theorem root_uniform (x y c : Rat) (hc : c*(1-x-y)=1) :
    c*(x*(1-x)-x*y)=x := by grind

-- Along a branch the incoming current at the child is I. The parent
-- potential is (1-x)*I (including the root), the child potential y*I.
-- The resistance formula makes their conductance-weighted drop exactly I.
theorem branch_drop (x y c I : Rat) (hc : c*(1-x-y)=1) :
    c*((1-x)*I-y*I)=I := by grind

-- The one-step matrix Q is annihilated by neighbor centering even with
-- arbitrary different neighbor reciprocal degrees.
theorem all_root_ports {I : Type} (xs : List I) (x : Rat) (y c : I → Rat)
    (h : ∀ i ∈ xs, c i*(1-x-y i)=1) :
    ∀ i ∈ xs, c i*(x*(1-x)-x*y i)=x := by
  intro i hi
  exact root_uniform x (y i) (c i) (h i hi)

-- Difference of conductances is the difference of reciprocal neighbor
-- degrees times the two conductances, with the appropriate sign.
theorem conductance_difference (x y z c e : Rat)
    (hc : c*(1-x-y)=1) (he : e*(1-x-z)=1) : c-e=c*e*(y-z) := by grind

-- Uniform branching conserves current over k children. We keep the
-- identity in multiplication form to avoid any division convention.
theorem sum_const (k : Nat) (a : Rat) : (List.replicate k a).sum = (k : Rat)*a := by
  induction k with
  | zero => simp
  | succ k ih =>
    simp [List.replicate_succ, ih, Rat.natCast_add]
    grind

-- The entire arbitrary finite next shell is generated from a list of
-- (number of children, per-child current) records.
def nextShell (xs : List (Nat × Rat)) : List Rat :=
  xs.flatMap (fun p => List.replicate p.1 p.2)

def parentShell (xs : List (Nat × Rat)) : List Rat :=
  xs.map (fun p => (p.1 : Rat)*p.2)

theorem shell_conserve (xs : List (Nat × Rat)) :
    (nextShell xs).sum = (parentShell xs).sum := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    simp [nextShell, parentShell, List.sum_append, sum_const] at *
    grind

theorem child_bound (k : Nat) (a M r : Rat) (ha : 0 ≤ a)
    (hk : r ≤ (k : Rat)) (hM : (k : Rat)*a ≤ M) : r*a ≤ M := by
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hk ha) hM

theorem shell_bound (xs : List (Nat × Rat)) (M r : Rat)
    (h : ∀ p ∈ xs, 0 ≤ p.2 ∧ r ≤ (p.1 : Rat) ∧ (p.1 : Rat)*p.2 ≤ M) :
    ∀ a ∈ nextShell xs, 0 ≤ a ∧ r*a ≤ M := by
  intro a ha
  simp only [nextShell, List.mem_flatMap] at ha
  obtain ⟨p,hp,ha⟩ := ha
  have he : a = p.2 := List.eq_of_mem_replicate ha
  rw [he]
  exact ⟨(h p hp).1,child_bound p.1 p.2 M r (h p hp).1 (h p hp).2.1 (h p hp).2.2⟩

-- For arbitrary frontier masses I_u with sum 1, each <= M, and
-- reciprocal degree <= a, the weighted second moment is <= a*M.
theorem frontier_moment {I : Type} (xs : List I) (f t : I → Rat) (M a : Rat)
    (_ha : 0 ≤ a) (hM : 0 ≤ M)
    (h : ∀ u ∈ xs, 0 ≤ f u ∧ f u ≤ M ∧ 0 ≤ t u ∧ t u ≤ a) :
    sumOn xs (fun u => f u*f u*t u) ≤ M*a*sumOn xs f := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons u xs ih =>
    have hu := h u (by simp)
    have h1 := Rat.mul_le_mul_of_nonneg_left hu.2.1 hu.1
    have h2 := Rat.mul_le_mul_of_nonneg_right h1 hu.2.2.1
    have h3 := Rat.mul_le_mul_of_nonneg_left hu.2.2.2 (Rat.mul_nonneg hu.1 hM)
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- A finite-list mean minimizes squared deviation. This is the exact
-- centering projection used on every neighbor star.
theorem variance_shift (xs : List Rat) (m r : Rat)
    (h : xs.sum = (xs.length : Rat)*m) :
    sumOn xs (fun x => (x-r)*(x-r)) =
      sumOn xs (fun x => (x-m)*(x-m)) + (xs.length : Rat)*(m-r)*(m-r) := by
  have aux : ∀ ys : List Rat,
      sumOn ys (fun x => (x-r)*(x-r)) =
      sumOn ys (fun x => (x-m)*(x-m)) +
      2*(m-r)*(ys.sum-(ys.length : Rat)*m) + (ys.length : Rat)*(m-r)*(m-r) := by
    intro ys
    induction ys with
    | nil => simp [sumOn] <;> grind
    | cons x ys ih =>
      simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
      grind
  have hh := aux xs
  rw [h] at hh
  grind

theorem variance_min (xs : List Rat) (m r : Rat)
    (h : xs.sum = (xs.length : Rat)*m) :
    sumOn xs (fun x => (x-m)*(x-m)) ≤ sumOn xs (fun x => (x-r)*(x-r)) := by
  have he := variance_shift xs m r h
  have hn : 0 ≤ (xs.length : Rat) := Rat.natCast_nonneg
  have hsq : 0 ≤ (m-r)*(m-r) := by
    by_cases h : 0 ≤ m-r
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ r-m := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hnn := Rat.mul_nonneg hn hsq
  grind

-- The midpoint variance bound gives the factor 1/4 exactly.
theorem midpoint_sq (x l h : Rat) (hl : l ≤ x) (hh : x ≤ h) :
    (2*x-l-h)*(2*x-l-h) ≤ (h-l)*(h-l) := by
  have hp := Rat.mul_nonneg (by grind : 0 ≤ x-l) (by grind : 0 ≤ h-x)
  grind

theorem popoviciu (xs : List Rat) (m l h : Rat)
    (hs : xs.sum = (xs.length : Rat)*m) (hb : ∀ x ∈ xs, l ≤ x ∧ x ≤ h) :
    4*sumOn xs (fun x => (x-m)*(x-m)) ≤ (xs.length : Rat)*(h-l)*(h-l) := by
  let r := (l+h)/2
  have he : 2*r=l+h := by simp [r]; grind
  have hh : ∀ ys : List Rat, (∀ x ∈ ys, l ≤ x ∧ x ≤ h) →
      4*sumOn ys (fun x => (x-r)*(x-r)) ≤ (ys.length : Rat)*(h-l)*(h-l) := by
    intro ys hy
    induction ys with
    | nil => simp [sumOn] <;> grind
    | cons x ys ih =>
      have hx := hy x (by simp)
      have hx' := midpoint_sq x l h hx.1 hx.2
      have ht := ih (fun z hz => hy z (by simp [hz]))
      simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
      grind
  have hmin := variance_min xs m r hs
  have hmul := Rat.mul_le_mul_of_nonneg_left hmin (by decide : (0 : Rat) ≤ 4)
  exact Rat.le_trans hmul (hh xs hb)

-- The local residual is a positive collection of outgoing frontier
-- currents minus the nonnegative excess at each boundary vertex.
theorem residual_difference (b e : Rat) (hb : 0 ≤ b) (he : 0 ≤ e) :
    (b-e)*(b-e) ≤ b*b+e*e := by
  have hbe := Rat.mul_nonneg hb he
  grind

-- Exact local boundary excess: if the outward conductances average
-- between the tree value and κ, its relative excess is bounded by κ-1.
theorem boundary_excess (k a S : Rat) (_hk : 1 ≤ k) (_ha : 0 ≤ a)
    (hlo : 1 ≤ a*S) (hhi : a*S ≤ k) : 0 ≤ a*S-1 ∧ a*S-1 ≤ k-1 := by grind

-- Cross terms in a centered star operator are controlled by the norm
-- of its diagonal and off-diagonal coefficient blocks.
theorem two_block_cauchy (a b x y : Rat) :
    (a*x+b*y)*(a*x+b*y) ≤ (a*a+b*b)*(x*x+y*y) := by
  have hs : 0 ≤ (a*y-b*x)*(a*y-b*x) := by
    by_cases h : 0 ≤ a*y-b*x
    · exact Rat.mul_nonneg h h
    · have hh := Rat.mul_nonneg (by grind : 0 ≤ b*x-a*y) (by grind : 0 ≤ b*x-a*y)
      grind
  grind

-- Cauchy with k outgoing frontier terms (collision bound). The usual
-- pairwise square argument is expressed over an arbitrary finite list.
theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg (by grind : 0 ≤ -x) (by grind : 0 ≤ -x)
    grind

theorem sum_sq_nonneg (xs : List Rat) (a : Rat) :
    0 ≤ sumOn xs (fun x => (a-x)*(a-x)) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih =>
    have h := sq_nonneg (a-x)
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem square_expansion (xs : List Rat) (a : Rat) :
    sumOn xs (fun x => (a-x)*(a-x)) =
      (xs.length : Rat)*a*a-2*a*xs.sum+sumOn xs (fun x => x*x) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih =>
    simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
    grind

theorem list_cauchy (xs : List Rat) :
    xs.sum*xs.sum ≤ (xs.length : Rat)*sumOn xs (fun x => x*x) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons a xs ih =>
    have hp := sum_sq_nonneg xs a
    rw [square_expansion] at hp
    simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
    grind

-- The boundary/collision inequalities sum to a norm bound without
-- requiring any regularity. Squared norms and inverse spectral gap
-- are kept in exact multiplication form here.
theorem local_residual {I : Type} (xs : List I) (b e t : I → Rat)
    (h : ∀ u ∈ xs, 0 ≤ b u ∧ 0 ≤ e u ∧ 0 ≤ t u) :
    sumOn xs (fun u => (b u-e u)*(b u-e u)*t u) ≤
      sumOn xs (fun u => b u*b u*t u)+sumOn xs (fun u => e u*e u*t u) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons u xs ih =>
    have hu := h u (by simp)
    have hx := Rat.mul_le_mul_of_nonneg_right (residual_difference (b u) (e u) hu.1 hu.2.1) hu.2.2
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- Complete local Laplacian rows of the truncated tree kernel.
-- The list is the literal star (no regularity hypothesis).
theorem sumOn_const {I : Type} (xs : List I) (a : Rat) :
    sumOn xs (fun _ => a) = (xs.length : Rat)*a := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih =>
    simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
    grind

theorem sumOn_congr {I : Type} (xs : List I) (f g : I → Rat)
    (h : ∀ i ∈ xs, f i=g i) : sumOn xs f=sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have he := h x (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    rw [he,ht]

theorem root_row {V : Type} (adj : List V) (x : Rat) (y c : V → Rat)
    (hx : (adj.length : Rat)*x=1)
    (hc : ∀ u ∈ adj, c u*(1-x-y u)=1) :
    sumOn adj (fun u => c u*(x*(1-x)-x*y u))=1 := by
  rw [sumOn_congr adj _ (fun _ => x) (all_root_ports adj x y c hc),sumOn_const,hx]

theorem internal_row {V : Type} (children : List V) (x y cp I J : Rat)
    (z c : V → Rat) (hx : ((children.length : Rat)+1)*x=1)
    (hI : (children.length : Rat)*J=I) (hp : cp*(1-x-y)=1)
    (hc : ∀ u ∈ children, c u*(1-x-z u)=1) :
    cp*(x*I-(1-y)*I)+sumOn children (fun u => c u*(x*I-z u*J))=0 := by
  have he : x*I=(1-x)*J := by grind
  have hs : ∀ u ∈ children, c u*(x*I-z u*J)=J := by
    intro u hu
    rw [he]
    exact branch_drop x (z u) (c u) J (hc u hu)
  rw [sumOn_congr children _ (fun _ => J) hs,sumOn_const,hI]
  grind

theorem sumOn_diff_mul {V : Type} (xs : List V) (c f : V → Rat) (a : Rat) :
    sumOn xs (fun u => c u*(a-f u)) = a*sumOn xs c-sumOn xs (fun u => c u*f u) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons u xs ih =>
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem boundary_row {V : Type} (other : List V) (x y cp I : Rat)
    (c f : V → Rat) (hp : cp*(1-x-y)=1) :
    cp*(x*I-(1-y)*I)+sumOn other (fun u => c u*(x*I-f u)) =
      I*(x*sumOn other c-1)-sumOn other (fun u => c u*f u) := by
  rw [sumOn_diff_mul]
  grind

theorem outside_row {V : Type} (adj : List V) (c f : V → Rat) :
    sumOn adj (fun u => c u*(0-f u)) = -sumOn adj (fun u => c u*f u) := by
  rw [sumOn_diff_mul]
  grind

-- All incoming frontier edges may collide at a vertex. The exact
-- collision parameter is (number of arriving edges)/vertex degree.
theorem collision_sum (xs : List (List Rat × Rat)) (xi : Rat)
    (h : ∀ p ∈ xs, 0 ≤ p.2 ∧ p.2*(p.1.length : Rat) ≤ xi) :
    sumOn xs (fun p => p.2*p.1.sum*p.1.sum) ≤
      xi*sumOn xs (fun p => sumOn p.1 (fun a => a*a)) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons p xs ih =>
    have hp := h p (by simp)
    have hc := list_cauchy p.1
    have h1 := Rat.mul_le_mul_of_nonneg_left hc hp.1
    have hn : 0 ≤ sumOn p.1 (fun a => a*a) := by
      have hh := sum_sq_nonneg p.1 0
      simp only [sumOn] at hh ⊢
      have he : ∀ a : Rat, (0-a)*(0-a)=a*a := by intro a; grind
      simpa only [he] using hh
    have h2 := Rat.mul_le_mul_of_nonneg_right hp.2 hn
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- Squared flow on a frontier fan: each edge current is c*I/d.
theorem fan_energy {V : Type} (xs : List V) (c : V → Rat) (k x I : Rat)
    (hk : 0 ≤ k) (hx : 0 ≤ x) (hI : 0 ≤ I)
    (hn : ((xs.length : Rat)+1)*x=1)
    (hc : ∀ u ∈ xs, 0 ≤ c u ∧ c u ≤ k) :
    sumOn xs (fun u => (c u*x*I)*(c u*x*I)) ≤ k*k*I*I*x := by
  have hb : ∀ ys : List V, (∀ u ∈ ys, 0 ≤ c u ∧ c u ≤ k) →
      sumOn ys (fun u => (c u*x*I)*(c u*x*I)) ≤ (ys.length : Rat)*(k*x*I)*(k*x*I) := by
    intro ys hy
    induction ys with
    | nil => simp [sumOn] <;> grind
    | cons u ys ih =>
      have hu := hy u (by simp)
      have hh := Rat.mul_le_mul_of_nonneg_right (Rat.mul_le_mul_of_nonneg_right hu.2 hx) hI
      have hcu := Rat.mul_nonneg (Rat.mul_nonneg hu.1 hx) hI
      have hku := Rat.mul_nonneg (Rat.mul_nonneg hk hx) hI
      have h1 := Rat.mul_le_mul_of_nonneg_left hh hcu
      have h2 := Rat.mul_le_mul_of_nonneg_right hh hku
      have ht := ih (fun v hv => hy v (by simp [hv]))
      simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
      grind
  have h := hb xs hc
  have hh : (xs.length : Rat)*x ≤ 1 := by grind
  have hnon := Rat.mul_nonneg (Rat.mul_nonneg (sq_nonneg k) (sq_nonneg I)) hx
  have hh' := Rat.mul_le_mul_of_nonneg_right hh hnon
  grind

-- Collect the separate exact estimates (norms are squared).
theorem collect_residual (r b e s M k xi : Rat)
    (hxi : 0 ≤ xi) (hr : r ≤ b+e)
    (hb : b ≤ xi*s) (he : e ≤ (k-1)*(k-1)*M)
    (hs : s ≤ k*k*M) :
    r ≤ ((k-1)*(k-1)+k*k*xi)*M := by
  have h := Rat.mul_le_mul_of_nonneg_left hs hxi
  grind

-- Arc-frontier factors. x=1/d_tail, y=1/d_head, C is the
-- conductance sum at the head. These exact identities identify the
-- bipartite signed arc projector after pushing the tree to the graph.
theorem arc_factor_sum (x y c C : Rat) (hc : c*(1-x-y)=1) :
    (1-x)*c+(y*(C-c)-1)=y*C := by grind

theorem arc_factor_diff (x y c C : Rat) (hc : c*(1-x-y)=1) :
    (1-x)*c-(y*(C-c)-1)=2+2*y*c-y*C := by grind

-- At an incoming arc, the expected outward factor minus the boundary
-- excess is exactly one, also when the head has nonuniform conductances.
theorem arc_factor_balance {V : Type} (other : List V) (x p : Rat) (c : V → Rat)
    (hp : p*(1-x)=x) :
    sumOn other (fun u => p*((1-x)*c u))-(x*sumOn other c-1)=1 := by
  have he : ∀ u ∈ other, p*((1-x)*c u)=x*c u := by
    intro u hu; grind
  rw [sumOn_congr other _ (fun u => x*c u) he]
  have hs : ∀ xs : List V, sumOn xs (fun u => x*c u)=x*sumOn xs c := by
    intro xs; induction xs with
    | nil => simp [sumOn] <;> grind
    | cons u xs ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind
  rw [hs]; grind

-- Exact identity controlling the arc-power majorant. The positive root
-- r of r^2-(rho+eps)r-eps*(1-rho)=0 lies at most 1+eps.
theorem root_upper (rho eps r : Rat) (hrho : rho ≤ 1) (heps : 0 ≤ eps)
    (hr : 0 ≤ r) (heq : r*r=(rho+eps)*r+eps*(1-rho)) : r ≤ 1+eps := by
  by_cases h : r ≤ 1+eps
  · exact h
  · have h1 : 0 < r-(1+eps) := by grind
    have h2 : 0 < r+1-rho := by grind
    have hprod := Rat.mul_pos h1 h2
    grind

-- For any scalar recurrence majorizing powers of the nonbacktracking
-- arc matrix, a positive characteristic root gives a geometric bound.
theorem recurrence_majorant (a : Nat → Rat) (rho eps r : Rat)
    (hrho : rho ≤ 1) (heps : 0 ≤ eps) (hr : 0 < r)
    (hcoef : 0 ≤ rho+eps) (heq : r*r=(rho+eps)*r+eps*(1-rho))
    (h0 : a 0 ≤ 1) (h1 : a 1 ≤ 1+eps)
    (hstep : ∀ j, a (j+2) ≤ (rho+eps)*a (j+1)+eps*(1-rho)*a j) :
    ∀ j, r*a j ≤ (1+eps)*r^j := by
  have hrup := root_upper rho eps r hrho heps (by grind) heq
  have hb : 0 ≤ eps*(1-rho) := Rat.mul_nonneg heps (by grind)
  have hz : r*a 0 ≤ (1+eps)*r^0 := by
    have hh := Rat.mul_le_mul_of_nonneg_left h0 (by grind : 0 ≤ r)
    simp; grind
  have hs : r*a 1 ≤ (1+eps)*r^1 := by
    have hh := Rat.mul_le_mul_of_nonneg_left h1 (by grind : 0 ≤ r)
    simp; grind
  have both : ∀ j, r*a j ≤ (1+eps)*r^j ∧ r*a (j+1) ≤ (1+eps)*r^(j+1) := by
    intro j; induction j with
    | zero => exact ⟨hz,hs⟩
    | succ j ih =>
      have h := Rat.mul_le_mul_of_nonneg_left (hstep j) (by grind : 0 ≤ r)
      have ha := Rat.mul_le_mul_of_nonneg_left ih.2 hcoef
      have hd := Rat.mul_le_mul_of_nonneg_left ih.1 hb
      have hp : (rho+eps)*((1+eps)*r^(j+1))+eps*(1-rho)*((1+eps)*r^j)=(1+eps)*r^(j+2) := by
        rw [show j+2=(j+1)+1 by omega, Rat.pow_succ, Rat.pow_succ]
        grind
      refine ⟨ih.2,?_⟩
      grind
  intro j; exact (both j).1

#print axioms root_uniform
#print axioms branch_drop
#print axioms all_root_ports
#print axioms conductance_difference
#print axioms shell_conserve
#print axioms shell_bound
#print axioms frontier_moment
#print axioms variance_shift
#print axioms variance_min
#print axioms popoviciu
#print axioms residual_difference
#print axioms boundary_excess
#print axioms two_block_cauchy
#print axioms list_cauchy
#print axioms local_residual
#print axioms root_row
#print axioms internal_row
#print axioms boundary_row
#print axioms outside_row
#print axioms collision_sum
#print axioms fan_energy
#print axioms collect_residual
#print axioms arc_factor_sum
#print axioms arc_factor_diff
#print axioms arc_factor_balance
#print axioms root_upper
#print axioms recurrence_majorant
end NBTreeGreen2
