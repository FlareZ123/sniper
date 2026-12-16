import Std

namespace NBEvenForest8

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

theorem sum_add {I : Type} (xs : List I) (f g : I → Rat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sum_scale {I : Type} (xs : List I) (a : Rat) (f : I → Rat) :
    sumOn xs (fun x => a*f x) = a*sumOn xs f := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sum_congr {I : Type} (xs : List I) (f g : I → Rat)
    (h : ∀ x ∈ xs, f x = g x) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem sum_mono {I : Type} (xs : List I) (f g : I → Rat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- A d-regular simple graph's subset boundary has size at least
-- s*(d+1-s) when 2*internal <= s*(s-1).
theorem simple_cut_bound (s d c inside : Rat)
    (hhand : d*s=2*inside+c) (hcomplete : 2*inside ≤ s*(s-1)) :
    s*(d+1-s) ≤ c := by grind

-- Cut parity in an even-regular graph; the handshaking equality is Nat.
theorem even_cut (d s c inside : Nat) (he : d % 2 = 0)
    (hh : d*s=2*inside+c) : c % 2 = 0 := by
  have h := congrArg (fun x : Nat => x % 2) hh
  simp [Nat.add_mod,Nat.mul_mod,he] at h
  omega

theorem even_positive_cut (d s c inside : Nat) (he : d % 2 = 0)
    (hh : d*s=2*inside+c) (hp : 0 < c) : 2 ≤ c := by
  have h := even_cut d s c inside he hh
  omega

-- A vertex can be the smaller-side endpoint of at most one incident
-- tree edge of size <= K when the two complementary branches are disjoint.
theorem smaller_side_unique (n a b K : Nat) (h : 2*K < n)
    (ha : a ≤ K) (hb : b ≤ K) (hd : (n-a)+(n-b) ≤ n-1) : False := by omega

-- Low-cut component charge.  alpha=delta/eps, where every incident
-- removed tree edge has cut size <= delta*d.  The graph facts are encoded
-- as the actual subset cut lower bound and incident-cut upper bound.
theorem block_charge (s q c d eps delta alpha : Rat)
    (hs : 1 ≤ s) (hq : 0 ≤ q) (hd : 0 < d)
    (he : 0 < eps) (he1 : eps < 1) (ha : 0 ≤ alpha)
    (hadef : eps*alpha=delta)
    (hc : s*(d+1-s) ≤ c) (hup : c ≤ delta*d*q) :
    (1-eps)*d*(1-alpha*q) ≤ s := by
  have hbig0 := Rat.mul_nonneg (by grind : 0 ≤ 1-eps) (by grind : 0 ≤ d)
  by_cases hlarge : (1-eps)*d ≤ s
  · have hprod := Rat.mul_nonneg ha hq
    have hb := Rat.mul_nonneg hbig0 hprod
    grind
  · have hsmall : s < (1-eps)*d := by grind
    have hgap : eps*d ≤ d+1-s := by grind
    have hepsd := Rat.mul_nonneg (by grind : 0 ≤ eps) (by grind : 0 ≤ d)
    have h1 := Rat.mul_le_mul_of_nonneg_right hs hepsd
    have h2 := Rat.mul_le_mul_of_nonneg_left hgap (by grind : 0 ≤ s)
    have h3 : eps*d ≤ delta*d*q := by grind
    have h4 : eps*d*1 ≤ eps*d*(alpha*q) := by grind
    have hpos := Rat.mul_pos he hd
    have h5 := Rat.le_of_mul_le_mul_left h4 hpos
    have h6 := Rat.mul_nonneg hbig0 (by grind : 0 ≤ alpha*q-1)
    grind

-- Remove all low fundamental-cut edges from a spanning tree.  In its
-- quotient tree there are k components and sum of quotient degrees=2(k-1).
-- The inequality is pointwise-summed, not an assumption of equal sizes.
theorem low_cut_count {I : Type} (xs : List I) (s q c : I → Rat)
    (n k d eps delta alpha : Rat)
    (hd : 0 < d) (he : 0 < eps) (he1 : eps < 1) (ha : 0 ≤ alpha)
    (hadef : eps*alpha=delta)
    (hs : ∀ x ∈ xs, 1 ≤ s x ∧ 0 ≤ q x ∧ s x*(d+1-s x) ≤ c x ∧ c x ≤ delta*d*q x)
    (hn : sumOn xs s=n) (hk : sumOn xs (fun _ => 1)=k)
    (hq : sumOn xs q=2*(k-1)) :
    (1-eps)*d*(k-2*alpha*(k-1)) ≤ n := by
  have hpoint := sum_mono xs (fun x => (1-eps)*d*(1-alpha*q x)) s
    (fun x hx => block_charge _ _ _ d eps delta alpha (hs x hx).1 (hs x hx).2.1 hd he he1 ha hadef (hs x hx).2.2.1 (hs x hx).2.2.2)
  have heq := sum_congr xs (fun x => 1-alpha*q x) (fun x => 1+(-alpha)*q x) (fun x _ => by grind)
  rw [sum_scale, heq, sum_add, sum_scale, hn, hk, hq] at hpoint
  grind

-- The deterministic count after discarding its favorable +2 alpha term.
theorem low_cut_relax (n k d eps alpha : Rat)
    (hd : 0 ≤ d) (he : eps ≤ 1) (ha : 0 ≤ alpha)
    (h : (1-eps)*d*(k-2*alpha*(k-1)) ≤ n) :
    (1-eps)*d*(1-2*alpha)*k ≤ n := by
  have h0 := Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 ≤ 1-eps) hd) ha
  grind

-- Endpoint leverage chord: w^2 lies below the secant on [b,1].
theorem leverage_chord (w b : Rat) (hb : b ≤ w) (hw : w ≤ 1) :
    w*w ≤ (1+b)*w-b := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ w-b) (by grind : 0 ≤ 1-w)
  grind

-- For actual d-regular graph, b=2/(d+1), Foster gives sum w=n-1,
-- and handshaking gives m=n*d/2.  This is the exact finite square bound.
theorem leverage_square_sum {I : Type} (es : List I) (w : I → Rat)
    (d n m b : Rat) (hd : 0 < d) (hb : b*(d+1)=2)
    (hf : sumOn es w=n-1) (hm : sumOn es (fun _ => 1)=m)
    (hhand : 2*m=n*d) (hw : ∀ e ∈ es, b ≤ w e ∧ w e ≤ 1) :
    (d+1)*sumOn es (fun e => w e*w e) ≤ 3*n-d-3 := by
  have hh := sum_mono es (fun e => w e*w e) (fun e => (1+b)*w e-b)
    (fun e he => leverage_chord _ _ (hw e he).1 (hw e he).2)
  have heq := sum_congr es (fun e => (1+b)*w e-b) (fun e => (1+b)*w e+(-b)*1)
    (fun _ _ => by grind)
  rw [heq,sum_add,sum_scale,sum_scale,hf,hm] at hh
  have hh2 := Rat.mul_le_mul_of_nonneg_left hh (by grind : 0 ≤ d+1)
  calc
    (d+1)*sumOn es (fun e => w e*w e) ≤ (d+1)*((1+b)*(n-1)+(-b)*m) := hh2
    _ = (d+1)*(n-1)+((d+1)*b)*(n-1-m) := by grind
    _ = 3*n-d-3 := by grind

-- Each 2-forest with c extension edges is counted c times by (tree,edge),
-- hence weighting every extension by 1/c counts the forest exactly once.
theorem forest_extension_count {I : Type} (fs : List I) (c inv : I → Rat)
    (h : ∀ x ∈ fs, c x*inv x=1) :
    sumOn fs (fun x => c x*inv x) = sumOn fs (fun _ => 1) := by
  exact sum_congr fs _ _ h

-- Known Richman-Shokrieh-Wu rooted two-forest identity, averaged over
-- sources, plus exact source-mixture Dirichlet variance and endpoint split.
-- W=sum edge leverage squared; A=average resistance; Z=mixed difference sum.
theorem forest_endpoint_identity (F W Z A S : Rat)
    (hF : 4*F=W+3*(Z+2*A)) (hS : 2*S=W+Z) :
    3*S=W+2*F-3*A := by grind

-- Asymptotic upper scalar combination. Here err is the excess in d*F/n
-- above 1/2+1/lambda; lambda >=1 is the edge connectivity lower bound.
-- We avoid inverses by setting beta=1/lambda and d*W<=3*n.
theorem final_coefficient (d n delta S W F A beta err : Rat)
    (hD : 0 ≤ d) (hA : 0 ≤ A)
    (hS : 3*S=W+2*F-3*A)
    (hW : d*W ≤ 3*n)
    (hF : d*F ≤ (1/2+beta+err)*n)
    (hDelta : d*delta ≤ d*S-n+2) :
    3*d*delta ≤ (1+2*beta+2*err)*n+6 := by
  have h0 := Rat.mul_nonneg hD hA
  have h1 := congrArg (fun x : Rat => d*x) hS
  have h2 := Rat.mul_le_mul_of_nonneg_left hF (by decide : (0 : Rat) ≤ 2)
  have h3 := Rat.mul_le_mul_of_nonneg_left hDelta (by decide : (0 : Rat) ≤ 3)
  grind

theorem even_final_coefficient (d n delta S W F A err : Rat)
    (hD : 0 ≤ d) (hA : 0 ≤ A)
    (hS : 3*S=W+2*F-3*A)
    (hW : d*W ≤ 3*n)
    (hF : d*F ≤ (1+err)*n)
    (hDelta : d*delta ≤ d*S-n+2) :
    3*d*delta ≤ (2+2*err)*n+6 := by
  have h := final_coefficient d n delta S W F A (1/2) err hD hA hS hW (by grind) hDelta
  grind

#print axioms simple_cut_bound
#print axioms even_cut
#print axioms even_positive_cut
#print axioms smaller_side_unique
#print axioms block_charge
#print axioms low_cut_count
#print axioms low_cut_relax
#print axioms leverage_chord
#print axioms leverage_square_sum
#print axioms forest_extension_count
#print axioms forest_endpoint_identity
#print axioms final_coefficient
#print axioms even_final_coefficient
end NBEvenForest8
