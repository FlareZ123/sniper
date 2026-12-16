import Std

/-! Finite incidence and rational algebra for the refined equal-hazard proof.
The analytic probability, exponential integrals, Jensen/entropy limits, and
real-valued instantiations are proved in the accompanying manuscript, not
claimed to be kernel-checked here. -/
namespace RefinedHazard7

abbrev rs (xs : List A) (f : A → Rat) : Rat := (xs.map f).sum

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem rs_add (xs : List A) (f g : A → Rat) :
    rs xs (fun x => f x + g x) = rs xs f + rs xs g := by
  induction xs with
  | nil => simp [rs] <;> grind
  | cons a xs ih => simp only [rs, List.map_cons, List.sum_cons] at *; grind

theorem rs_mul (xs : List A) (c : Rat) (f : A → Rat) :
    rs xs (fun x => c * f x) = c * rs xs f := by
  induction xs with
  | nil => simp [rs]
  | cons a xs ih => simp only [rs, List.map_cons, List.sum_cons] at *; grind

theorem rs_const (xs : List A) (c : Rat) :
    rs xs (fun _ => c) = (xs.length : Rat) * c := by
  induction xs with
  | nil => simp [rs]
  | cons a xs ih => simp only [rs, List.map_cons, List.sum_cons, List.length_cons] at *; grind

theorem rs_nonneg (xs : List A) (f : A → Rat) (h : ∀ x ∈ xs, 0 ≤ f x) :
    0 ≤ rs xs f := by
  induction xs with
  | nil => simp [rs]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [rs, List.map_cons, List.sum_cons] at *
    exact Rat.add_nonneg ha ht

theorem rs_le (xs : List A) (f g : A → Rat) (h : ∀ x ∈ xs, f x ≤ g x) :
    rs xs f ≤ rs xs g := by
  induction xs with
  | nil => simp [rs]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [rs, List.map_cons, List.sum_cons] at *
    grind

theorem rs_congr (xs : List A) (f g : A → Rat) (h : ∀ x ∈ xs, f x = g x) :
    rs xs f = rs xs g := Rat.le_antisymm
      (rs_le xs f g (fun x hx => by rw [h x hx]; exact Rat.le_refl))
      (rs_le xs g f (fun x hx => by rw [h x hx]; exact Rat.le_refl))

theorem rs_filter (xs : List A) (p : A → Bool) (f : A → Rat) :
    rs (xs.filter p) f = rs xs (fun x => if p x then f x else 0) := by
  induction xs with
  | nil => simp [rs]
  | cons a xs ih => cases h : p a <;> simp [rs, h] at * <;> grind

theorem rs_flat (xs : List A) (f : A → List B) (g : B → Rat) :
    rs (xs.flatMap f) g = rs xs (fun x => rs (f x) g) := by
  induction xs with
  | nil => simp [rs]
  | cons a xs ih => simp [rs, List.flatMap_cons, List.map_append, List.sum_append, ih]

theorem rs_swap (xs : List A) (ys : List B) (f : A → B → Rat) :
    rs xs (fun x => rs ys (fun y => f x y)) = rs ys (fun y => rs xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [rs, rs_const]
  | cons a xs ih =>
    have h : (fun y => rs (a :: xs) (fun x => f x y)) =
        (fun y => f a y + rs xs (fun x => f x y)) := by funext y; simp [rs]
    rw [h, rs_add]
    simp only [rs, List.map_cons, List.sum_cons] at *
    rw [ih]

/-- Cauchy's inequality for any literal list of rational weights. -/
theorem list_cauchy (xs : List Rat) :
    xs.sum * xs.sum ≤ (xs.length : Rat) * rs xs (fun x => x*x) := by
  induction xs with
  | nil => simp [rs]
  | cons x xs ih =>
    by_cases hz : xs.length = 0
    · have hnil := List.length_eq_zero_iff.mp hz
      simp [hnil, rs] <;> grind
    · let n : Rat := (xs.length : Rat)
      let s : Rat := xs.sum
      let z : Rat := rs xs (fun y => y*y)
      have hn : 0 < n := by
        have hn' : 0 < xs.length := by omega
        exact Rat.natCast_pos.mpr hn'
      have hn0 : 0 ≤ n := by grind
      have hnp : 0 ≤ n+1 := by grind
      have hih : s*s ≤ n*z := ih
      have hsq := sq_nonneg (n*x-s)
      have hp := Rat.mul_nonneg hnp ((Rat.le_iff_sub_nonneg _ _).mp hih)
      have he : n*((n+1)*(x*x+z)-(x+s)*(x+s)) =
          (n*x-s)*(n*x-s)+(n+1)*(n*z-s*s) := by grind
      have hnn : 0 ≤ n*((n+1)*(x*x+z)-(x+s)*(x+s)) := by
        rw [he]; exact Rat.add_nonneg hsq hp
      have hle : n*((x+s)*(x+s)) ≤ n*((n+1)*(x*x+z)) := by grind
      have hfin := Rat.le_of_mul_le_mul_left hle hn
      simpa [n,s,z,rs,List.length_cons] using hfin

/-- The Cauchy inequality for an indexed list. -/
theorem cauchy_map (xs : List A) (f : A → Rat) :
    rs xs f * rs xs f ≤ (xs.length : Rat) * rs xs (fun x => f x * f x) := by
  simpa [rs,List.map_map,Function.comp_def] using list_cauchy (xs.map f)

/-- Edges/vertices are enumerated by lists with an actual Bool incidence
matrix. Uniformity is the number of literal incident vertices per edge. -/
def deg (E : List B) (I : B → A → Bool) (v : A) : Nat :=
    (E.filter fun e => I e v).length

def adj (V : List A) (E : List B) (I : B → A → Bool) (v : A) : List A :=
    (E.filter fun e => I e v).flatMap (fun e => V.filter (I e))

theorem adj_length (V : List A) (E : List B) (I : B → A → Bool) (k : Nat)
    (hk : ∀ e ∈ E, (V.filter (I e)).length = k) (v : A) :
    (adj V E I v).length = k * deg E I v := by
  unfold adj deg
  rw [List.length_flatMap]
  let F := E.filter (fun e => I e v)
  change (F.map (fun e => (V.filter (I e)).length)).sum = k * F.length
  have hmap : F.map (fun e => (V.filter (I e)).length) = F.map (fun _ => k) := by
    apply List.map_congr_left
    intro e he
    exact hk e (List.mem_filter.mp he).1
  rw [hmap]
  induction F with
  | nil => simp
  | cons e es ih => simp only [List.map_cons, List.sum_cons, List.length_cons]; rw [ih,Nat.mul_add,Nat.mul_one]; omega

/-- Triple incidence count, exact for every list enumeration. -/
theorem adj_total (V : List A) (E : List B) (I : B → A → Bool) (k : Nat)
    (hk : ∀ e ∈ E, (V.filter (I e)).length = k) (f : A → Rat) :
    rs V (fun v => rs (adj V E I v) f) =
      (k : Rat) * rs V (fun u => (deg E I u : Rat) * f u) := by
  have h1 : (fun v => rs (adj V E I v) f) =
      (fun v => rs E (fun e => if I e v then rs (V.filter (I e)) f else 0)) := by
    funext v
    simp only [adj, rs_flat, rs_filter]
  rw [h1, rs_swap]
  have h2 : rs E (fun e => rs V (fun v => if I e v then rs (V.filter (I e)) f else 0)) =
      rs E (fun e => (k : Rat) * rs (V.filter (I e)) f) := by
    apply rs_congr
    intro e he
    rw [← rs_filter, rs_const, hk e he]
  rw [h2, rs_mul]
  have h3 : rs E (fun e => rs (V.filter (I e)) f) =
      rs V (fun u => (deg E I u : Rat) * f u) := by
    have heq : (fun e => rs (V.filter (I e)) f) =
        (fun e => rs V (fun u => if I e u then f u else 0)) := by
      funext e; exact rs_filter _ _ _
    rw [heq, rs_swap]
    apply rs_congr
    intro u hu
    rw [← rs_filter, rs_const]
    rfl
  rw [h3]

/-- A local rate deficit bounded by the degree error and neighbor slots. -/
theorem local_sq (a d k b x s z : Rat)
    (ha : 0 < a) (_hd : 0 ≤ d) (hk : 0 ≤ k)
    (hb : 0 ≤ b) (hb1 : b ≤ 1) (hx : 0 ≤ x)
    (hs : 0 ≤ s) (hz : 0 ≤ z) (hdef : b ≤ x+s)
    (hcs : s*s ≤ k*d*z) (hlarge : 2*a < d → 1 ≤ x) :
    b*b ≤ 2*x*x + 4*k*a*z := by
  have hp0 : 0 ≤ 4*k*a*z := by
    exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat) ≤ 4) hk) (by grind)) hz
  by_cases hl : 2*a < d
  · have hh := hlarge hl
    have hbx : b ≤ x := by grind
    have hsum : 0 ≤ x+b := Rat.add_nonneg hx hb
    have hmul := Rat.mul_nonneg ((Rat.le_iff_sub_nonneg _ _).mp hbx) hsum
    have hxx := sq_nonneg x
    grind
  · have hdd : d ≤ 2*a := by grind
    have hkp : 0 ≤ k*z := Rat.mul_nonneg hk hz
    have hmul := Rat.mul_le_mul_of_nonneg_right hdd hkp
    have hxb : 0 ≤ x+s+b := by grind
    have hmul2 := Rat.mul_nonneg ((Rat.le_iff_sub_nonneg _ _).mp hdef) hxb
    have hsq := sq_nonneg (x-s)
    grind

/-- The summed square-loss inequality. Hypotheses encode the pointwise
cap-loss estimate and its scalar rational denominator inequality; unlike
an inequality on arbitrary aggregate totals, adjacency is literal. -/
theorem total_square_loss (V : List A) (E : List B) (I : B → A → Bool)
    (k : Nat) (a : Rat) (b x w : A → Rat)
    (ha : 0 < a) (hk : ∀ e ∈ E, (V.filter (I e)).length = k)
    (hb : ∀ v ∈ V, 0 ≤ b v ∧ b v ≤ 1)
    (hx : ∀ v ∈ V, 0 ≤ x v) (hw : ∀ u ∈ V, 0 ≤ w u)
    (hdef : ∀ v ∈ V, b v ≤ x v + rs (adj V E I v) w)
    (hlarge : ∀ v ∈ V, 2*a < (deg E I v : Rat) → 1 ≤ x v)
    (hweight : ∀ v ∈ V, a*(deg E I v : Rat)*(w v*w v) ≤ x v*x v) :
    rs V (fun v => b v*b v) ≤ (2+4*(k:Rat)*(k:Rat))*rs V (fun v => x v*x v) := by
  have hloc : ∀ v ∈ V, b v*b v ≤ 2*x v*x v + 4*(k:Rat)*a*rs (adj V E I v) (fun u => w u*w u) := by
    intro v hv
    have hadj : ∀ u ∈ adj V E I v, u ∈ V := by
      intro u hu
      obtain ⟨e,he,hu'⟩ := List.mem_flatMap.mp hu
      exact (List.mem_filter.mp hu').1
    have hnon := rs_nonneg (adj V E I v) w (fun u hu => hw u (hadj u hu))
    have hsqnon := rs_nonneg (adj V E I v) (fun u => w u*w u) (fun u _ => sq_nonneg _)
    have hcs := cauchy_map (adj V E I v) w
    rw [adj_length V E I k hk v] at hcs
    have hcast : ((k * deg E I v : Nat) : Rat) = (k:Rat)*(deg E I v:Rat) := by simp
    rw [hcast] at hcs
    exact local_sq a (deg E I v:Rat) (k:Rat) (b v) (x v) _ _ ha Rat.natCast_nonneg Rat.natCast_nonneg
      (hb v hv).1 (hb v hv).2 (hx v hv) hnon hsqnon (hdef v hv) hcs (hlarge v hv)
  have hsum := rs_le V _ _ hloc
  rw [rs_add] at hsum
  have hfirst : rs V (fun v => 2*x v*x v) = 2*rs V (fun v => x v*x v) := by
    have hh : (fun v => 2*x v*x v) = (fun v => 2*(x v*x v)) := by funext v; grind
    rw [hh,rs_mul]
  rw [hfirst,rs_mul,adj_total V E I k hk] at hsum
  have hwgt := rs_le V (fun v => a*(deg E I v:Rat)*(w v*w v)) (fun v => x v*x v) hweight
  have hwgt2 : a*rs V (fun v => (deg E I v:Rat)*(w v*w v)) ≤ rs V (fun v => x v*x v) := by
    have hh : (fun v => a*(deg E I v:Rat)*(w v*w v)) =
        (fun v => a*((deg E I v:Rat)*(w v*w v))) := by funext v; grind
    rw [hh,rs_mul] at hwgt
    exact hwgt
  have hconst : 0 ≤ 4*(k:Rat)*(k:Rat) := by
    have hk0 : 0 ≤ (k:Rat) := Rat.natCast_nonneg
    exact Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat) ≤ 4) hk0) hk0
  have hfin := Rat.mul_le_mul_of_nonneg_left hwgt2 hconst
  grind

/-- The scalar weight premise for the cap bound, with denominators cleared.
Here d>=a>0, x*a=d-a, w*a*d=d-a. -/
theorem scalar_weight (a d x w : Rat) (ha : 0 < a) (hd : a ≤ d)
    (hx : a*x = d-a) (hw : a*d*w = d-a) :
    a*d*(w*w) ≤ x*x := by
  have hdp : 0 < d := by grind
  have hda : 0 ≤ d-a := by grind
  have hprod : 0 ≤ (d-a)*(x*x) := Rat.mul_nonneg hda (sq_nonneg x)
  have he : d*w = x := by
    have hh : a*(d*w)=a*x := by grind
    have hle1 := Rat.le_of_mul_le_mul_left (show a*(d*w) ≤ a*x by rw [hh]; exact Rat.le_refl) ha
    have hle2 := Rat.le_of_mul_le_mul_left (show a*x ≤ a*(d*w) by rw [hh]; exact Rat.le_refl) ha
    exact Rat.le_antisymm hle1 hle2
  have he2 : d*(a*d*(w*w)) = a*(x*x) := by grind
  have hle : d*(a*d*(w*w)) ≤ d*(x*x) := by grind
  exact Rat.le_of_mul_le_mul_left hle hdp

/-- Exponent bookkeeping for a finite-stage bootstrap. The t=1 weight
is worst, and each higher outside size gains a nonnegative amount. -/
theorem bootstrap_exponent (g b b0 c t eta : Rat)
    (ht : 1 ≤ t) (hstep : 0 ≤ b-c*(b-b0))
    (h1 : g+(b-c*(b-b0))*(-1) ≤ -eta) :
    g+(b-c*(b-b0))*(-t) ≤ -eta := by
  have hprod := Rat.mul_nonneg ((Rat.le_iff_sub_nonneg _ _).mp ht) hstep
  grind

/-- Exact scaled entropy identity when all singleton jump entropy is kept.
J is integral (T-s)B(s); no singleton time term has yet been discarded. -/
theorem direct_entropy_identity (k N Q b T J : Rat) :
    (N-Q-b)*k*T + (N-Q)+(k-1)*b -
      k*(N-(T+1)*Q-(b*T-J)) =
      k*N*T-N*(k-1)+(k-1)*Q+(k-1)*b-k*J := by grind

/-- Given the entropy cancellation L>=J-E2 and -log(1-p)>=p,
the final lower pressure has no first-order singleton mass loss. -/
theorem pressure_lower (k N p b T J L E E2 ell m F : Rat)
    (hk : 2 ≤ k) (_hN : 0 ≤ N) (_hp : 0 ≤ p) (hp1 : p ≤ 1)
    (hb : 0 ≤ b) (hm0 : 0 ≤ m) (hm : k*m=N*(1-p)-b)
    (hell : p ≤ ell) (hL : J-E2 ≤ L)
    (hF : k*F ≥ k*N*T-N*(k-1)+(k-1)*N*p+(k-1)*b-k*J+k*L-k*E+k*m*ell) :
    k*F ≥ k*N*T-N*(k-1)+k*N*p-N*p*p-k*E-k*E2 := by
  have hkp : 0 ≤ k := by grind
  have hkm : 0 ≤ k*m := Rat.mul_nonneg hkp hm0
  have hmul := Rat.mul_nonneg hkm ((Rat.le_iff_sub_nonneg _ _).mp hell)
  have hbl := Rat.mul_nonneg hb (show 0 ≤ k-1-p by grind)
  have hLmul := Rat.mul_le_mul_of_nonneg_left hL hkp
  have he : k*m*p = N*(1-p)*p-b*p := by grind
  grind

end RefinedHazard7

#print axioms RefinedHazard7.list_cauchy
#print axioms RefinedHazard7.adj_length
#print axioms RefinedHazard7.adj_total
#print axioms RefinedHazard7.local_sq
#print axioms RefinedHazard7.total_square_loss
#print axioms RefinedHazard7.scalar_weight
#print axioms RefinedHazard7.bootstrap_exponent
#print axioms RefinedHazard7.direct_entropy_identity
#print axioms RefinedHazard7.pressure_lower
