import Std

namespace NBLocalShares2

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

-- The endpoint inequality yields an incidence-weighted bound, before
-- replacing both endpoint caps by the maximum degree-independent cap.
theorem edge_refined (a s t w : Rat) (hw : w ≤ 1)
    (h : s+t ≤ (1+a)*w) :
    (1+a)*w*w ≤ (1+a)*w-(s+t)+(s+t)*w := by
  have hh := Rat.mul_le_mul_of_nonneg_right h (by grind : 0 ≤ 1-w)
  grind

theorem sum_edge_refined {I : Type} (xs : List I)
    (a : Rat) (s t w : I → Rat)
    (h : ∀ e ∈ xs, w e ≤ 1 ∧ s e+t e ≤ (1+a)*w e) :
    (1+a)*sumOn xs (fun e => w e*w e) ≤
      (1+a)*sumOn xs w-sumOn xs (fun e => s e+t e)+
        sumOn xs (fun e => (s e+t e)*w e) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons e xs ih =>
    have he := h e (by simp)
    have hh := edge_refined a (s e) (t e) (w e) he.1 he.2
    have htail := ih (fun f hf => h f (by simp [hf]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- Every vertex expected tree degree is >= 1. This also follows directly
-- from the endpoint energy inequality w >= s on each incidence.
theorem endpoint_ge_share (s t w : Rat)
    (_hs : 0 ≤ s) (hs1 : s < 1) (ht : 0 ≤ t) (ht1 : t < 1)
    (h : s+t-2*s*t ≤ w*(1-s*t)) : s ≤ w := by
  have hst := Rat.mul_le_mul_of_nonneg_right (by grind : s ≤ 1) ht
  have hpos : 0 < 1-s*t := by grind
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ 1-s) (by grind : 0 ≤ 1-s)
  have h2 := Rat.mul_nonneg ht h1
  have hh : s*(1-s*t) ≤ w*(1-s*t) := by grind
  exact Rat.le_of_mul_le_mul_right hh hpos

theorem vertex_weight (a av k : Rat) (hak : av ≤ a) (hk : 1 ≤ k) :
    av*k ≤ av+a*(k-1) := by
  have hh := Rat.mul_le_mul_of_nonneg_right hak (by grind : 0 ≤ k-1)
  grind

theorem sum_vertex_weight {I : Type} (xs : List I)
    (a : Rat) (av k : I → Rat)
    (h : ∀ v ∈ xs, av v ≤ a ∧ 1 ≤ k v) :
    sumOn xs (fun v => av v*k v) ≤ sumOn xs av+
      a*sumOn xs (fun v => k v-1) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons v xs ih =>
    have hv := h v (by simp)
    have hh := vertex_weight a (av v) (k v) hv.1 hv.2
    have htail := ih (fun u hu => h u (by simp [hu]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- The incidence weighted sum is bounded by the local maximum share
-- times the expected tree degree, then by the sum of local caps plus
-- global maximum share times n-2.
theorem refined_foster (a n z ws av : Rat)
    (he : (1+a)*z ≤ (1+a)*(n-1)-n+ws)
    (hv : ws ≤ av+a*(n-2)) :
    (1+a)*z ≤ a*(2*n-3)-1+av := by grind

-- a = 1/(D-1), local cap av_v <= D/((D-1)*deg(v)).
-- Multiplication form is exact over rational graph data.
theorem min_degree_bound (D a n z h : Rat)
    (hD : 1 ≤ D) (ha : a*(D-1)=1)
    (hh : (1+a)*z ≤ a*(2*n-3)-1+(1+a)*h) :
    D*(z-h) ≤ 2*n-D-2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hh (by grind : 0 ≤ D-1)
  have he : (D-1)*(1+a)=D := by grind
  have hl : (D-1)*((1+a)*z)=D*z := by
    calc
      (D-1)*((1+a)*z) = ((D-1)*(1+a))*z := by grind
      _ = D*z := by rw [he]
  have hr : (D-1)*(a*(2*n-3)-1+(1+a)*h)=2*n-D-2+D*h := by
    calc
      (D-1)*(a*(2*n-3)-1+(1+a)*h) = (a*(D-1))*(2*n-3)-(D-1)+((D-1)*(1+a))*h := by grind
      _ = _ := by rw [ha,he]; grind
  rw [hl,hr] at h1
  grind

theorem correction (D n N z h gap : Rat)
    (hD : 0 ≤ D) (hN : 0 < N)
    (hz : D*(z-h) ≤ 2*n-D-2)
    (hgap : N*gap ≤ N*(z-h)+(2*n-1)) :
    D*N*gap ≤ N*(2*n-D-2)+D*(2*n-1) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hgap hD
  have h2 := Rat.mul_le_mul_of_nonneg_left hz (by grind : 0 ≤ N)
  grind

theorem uniform_bound (D n N gap : Rat)
    (_hD : 0 ≤ D) (hn : 1 ≤ n) (hN : n*D ≤ N)
    (hg : D*N*gap ≤ N*(2*n-D-2)+D*(2*n-1)) :
    n*D*N*gap ≤ N*(2*n*n-D*n-1) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hg (by grind : 0 ≤ n)
  have h2 := Rat.mul_le_mul_of_nonneg_right hN (by grind : 0 ≤ 2*n-1)
  grind

-- Two-level port current lists with a distinguished current p, and
-- D-1 equal remaining ports. Cross-centered product identity.
theorem equal_other_ports (D B p q u v mu : Rat)
    (_hD : D > 1) (hmu : D*mu=B)
    (hp : p+(D-1)*u=B) (hq : q+(D-1)*v=B) :
    (D-1)*((p-mu)*(q-mu)+(D-1)*(u-mu)*(v-mu)) =
      D*(p-mu)*(q-mu) := by grind

-- Clique cap: direct port in two resistance networks. The port
-- correction for the target increment 1/D cancels in its numerator.
theorem cap_centered (D r s c p q : Rat)
    (hc : D*c=1)
    (hp : (D*r+s)*p=r+s)
    (hq : (D*r+s+D*c)*q=r+s+c) :
    D*(D*r+s)*p-(D*r+s)=(D-1)*s ∧
    D*(D*r+s+1)*q-(D*r+s+1)=(D-1)*s := by grind

-- Leaf expansion of an internal degree-D tree (I internal hubs,
-- L leaf caps, D+1 vertices per cap).
theorem tree_count (D I L n : Rat)
    (hL : L=(D-2)*I+2) (hn : n=I+(D+1)*L) :
    n=(D*D-D-1)*I+2*(D+1) := by grind

#print axioms edge_refined
#print axioms sum_edge_refined
#print axioms endpoint_ge_share
#print axioms vertex_weight
#print axioms sum_vertex_weight
#print axioms refined_foster
#print axioms min_degree_bound
#print axioms correction
#print axioms uniform_bound
#print axioms equal_other_ports
#print axioms cap_centered
#print axioms tree_count
end NBLocalShares2
