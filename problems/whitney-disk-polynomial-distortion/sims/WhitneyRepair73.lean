import Std
namespace Whitney73

def ad (x y : Rat) : Rat := max (x-y) (y-x)

def Lip (k : Rat) (f : Rat → Rat) : Prop := ∀ x y, ad (f x) (f y) ≤ k * ad x y

theorem ad_le_iff (a b c : Rat) : ad a b ≤ c ↔ a-b ≤ c ∧ b-a ≤ c := by unfold ad; grind

theorem ad_nonneg (x y : Rat) : 0 ≤ ad x y := by unfold ad; grind

theorem ad_symm (x y : Rat) : ad x y = ad y x := by unfold ad; grind

theorem ad_tri (x y z : Rat) : ad x z ≤ ad x y + ad y z := by unfold ad; grind

theorem ad_zero (x : Rat) : ad x x = 0 := by unfold ad; grind

theorem ad_dist (a x y : Rat) : ad (ad x a) (ad y a) ≤ ad x y := by
  have h1 := ad_tri x y a
  have h2 := ad_tri y x a
  rw [ad_symm y x] at h2
  unfold ad at *
  grind

theorem lip_min (k : Rat) (f g : Rat → Rat) (hf : Lip k f) (hg : Lip k g) : Lip k (fun x => min (f x) (g x)) := by
  intro x y
  have h1 := hf x y
  have h2 := hg x y
  unfold ad at *
  grind

theorem lip_max (k : Rat) (f g : Rat → Rat) (hf : Lip k f) (hg : Lip k g) : Lip k (fun x => max (f x) (g x)) := by
  intro x y
  have h1 := hf x y
  have h2 := hg x y
  unfold ad at *
  grind

theorem lip_neg (k : Rat) (f : Rat → Rat) (hf : Lip k f) : Lip k (fun x => -f x) := by
  intro x y
  have h := hf x y
  unfold ad at *
  grind

theorem lip_cone (k p v : Rat) (hk : 0 ≤ k) : Lip k (fun x => v + k * ad x p) := by
  intro x y
  have h := ad_dist p x y
  have hxy : ad x p - ad y p ≤ ad x y := by unfold ad at *; grind
  have hyx : ad y p - ad x p ≤ ad x y := by unfold ad at *; grind
  have hm1 := Rat.mul_le_mul_of_nonneg_left hxy hk
  have hm2 := Rat.mul_le_mul_of_nonneg_left hyx hk
  apply (ad_le_iff _ _ _).mpr
  constructor <;> grind


-- A nonempty finite envelope: the seed is an actual sample, not a sentinel.
def cone (k : Rat) (p : Rat × Rat) (x : Rat) : Rat := p.2 + k * ad x p.1

def envelope (k : Rat) (p : Rat × Rat) (ps : List (Rat × Rat)) (x : Rat) : Rat :=
  match ps with
  | [] => cone k p x
  | q :: qs => min (cone k p x) (envelope k q qs x)

theorem envelope_lip (k : Rat) (hk : 0 ≤ k) (p : Rat × Rat) (ps : List (Rat × Rat)) :
    Lip k (envelope k p ps) := by
  induction ps generalizing p with
  | nil => exact lip_cone k p.1 p.2 hk
  | cons q qs ih =>
    exact lip_min k _ _ (lip_cone k p.1 p.2 hk) (ih q)

theorem envelope_le (k : Rat) (p : Rat × Rat) (ps : List (Rat × Rat)) (q : Rat × Rat)
    (hq : q ∈ p :: ps) (x : Rat) : envelope k p ps x ≤ cone k q x := by
  induction ps generalizing p with
  | nil => simp at hq; subst q; simp only [envelope]; grind
  | cons a as ih =>
    rcases List.mem_cons.mp hq with he | hm
    · subst q; simp only [envelope]; grind
    · have h := ih a hm
      simp only [envelope]
      grind

theorem envelope_attains (k : Rat) (p : Rat × Rat) (ps : List (Rat × Rat)) (x : Rat) :
    ∃ q ∈ p :: ps, envelope k p ps x = cone k q x := by
  induction ps generalizing p with
  | nil => exact ⟨p, by simp, rfl⟩
  | cons a as ih =>
    obtain ⟨q,hq,he⟩ := ih a
    by_cases h : cone k p x ≤ envelope k a as x
    · refine ⟨p, by simp, ?_⟩
      simp only [envelope, Rat.min_def, ite_eq_left h]
    · refine ⟨q, List.mem_cons.mpr (Or.inr hq), ?_⟩
      simp only [envelope, Rat.min_def, ite_eq_right h]
      exact he

def pos (x : Rat) : Rat := max x 0

def clamp (a u : Rat) : Rat := max (-a) (min a u)

theorem clamp_error (a g u : Rat) (ha : 0 ≤ a) :
    ad g (clamp a u) ≤ ad g u + pos (ad g 0 - a) := by
  unfold ad clamp pos
  grind

theorem clamp_lip (k : Rat) (a u : Rat → Rat) (ha : Lip k a) (hu : Lip k u) :
    Lip k (fun x => clamp (a x) (u x)) := by
  exact lip_max k _ _ (lip_neg k a ha) (lip_min k a u ha hu)

theorem clamp_zero (u : Rat) : clamp 0 u = 0 := by unfold clamp; grind

def rrErr (k : Rat) (p q : Rat × Rat) : Rat :=
  if k * ad p.1 q.1 < ad p.2 q.2 then ad p.2 q.2 else 0

def rlErr (k : Rat) (p : Rat × Rat) (z : Rat) : Rat :=
  if k * ad p.1 z < ad p.2 0 then ad p.2 0 else 0

theorem rr_nonneg (k : Rat) (p q : Rat × Rat) : 0 ≤ rrErr k p q := by
  unfold rrErr
  have h := ad_nonneg p.2 q.2
  split <;> grind

theorem rl_nonneg (k : Rat) (p : Rat × Rat) (z : Rat) : 0 ≤ rlErr k p z := by
  unfold rlErr
  have h := ad_nonneg p.2 0
  split <;> grind

theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem member_le_sum (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) (a : Rat) (ha : a ∈ xs) : a ≤ xs.sum := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (by simp [hy])
    simp only [List.sum_cons]
    rcases List.mem_cons.mp ha with he | hm
    · have hs := sum_nonneg xs ht
      grind
    · have hs := ih ht hm
      grind

theorem envelope_error (k : Rat) (hk : 0 ≤ k) (p q : Rat × Rat) (qs : List (Rat × Rat))
    (hp : p ∈ q :: qs) :
    ad p.2 (envelope k q qs p.1) ≤ ((q :: qs).map (rrErr k p)).sum := by
  obtain ⟨r, hr, he⟩ := envelope_attains k q qs p.1
  have he2 := envelope_le k q qs p hp p.1
  have hz := ad_zero p.1
  have hrbound : rrErr k p r ≤ ((q :: qs).map (rrErr k p)).sum := by
    apply member_le_sum
    · intro a ha
      obtain ⟨s, _, rfl⟩ := List.mem_map.mp ha
      exact rr_nonneg k p s
    · exact List.mem_map.mpr ⟨r, hr, rfl⟩
  have h1 : envelope k q qs p.1 ≤ p.2 := by unfold cone at he2; grind
  have h2 : ad p.2 (envelope k q qs p.1) = p.2 - envelope k q qs p.1 := by unfold ad; grind
  rw [h2, he]
  unfold cone
  have h3 : p.2 - (r.2 + k * ad p.1 r.1) ≤ rrErr k p r := by
    unfold rrErr
    have hb : p.2-r.2 ≤ ad p.2 r.2 := by unfold ad; grind
    have hn := Rat.mul_nonneg hk (ad_nonneg p.1 r.1)
    split <;> grind
  grind

-- A prescribed zero set consists of finitely many coordinates, plus any
-- additional boundary constraint already included in the radius function a.
-- At a sample, a is either large enough or is the cost to one zero location.
theorem repair_at_sample (k : Rat) (hk : 0 ≤ k) (q : Rat × Rat) (qs : List (Rat × Rat))
    (zs : List Rat) (a : Rat → Rat) (p : Rat × Rat) (hp : p ∈ q :: qs)
    (ha : 0 ≤ a p.1)
    (hw : ad p.2 0 ≤ a p.1 ∨ ∃ z ∈ zs, a p.1 = k * ad p.1 z) :
    ad p.2 (clamp (a p.1) (envelope k q qs p.1)) ≤
      ((q :: qs).map (rrErr k p)).sum + (zs.map (rlErr k p)).sum := by
  have hc := clamp_error (a p.1) p.2 (envelope k q qs p.1) ha
  have he := envelope_error k hk p q qs hp
  have hz_nonneg : ∀ b ∈ zs.map (rlErr k p), 0 ≤ b := by
    intro b hb
    obtain ⟨z, _, rfl⟩ := List.mem_map.mp hb
    exact rl_nonneg k p z
  have hb : pos (ad p.2 0 - a p.1) ≤ (zs.map (rlErr k p)).sum := by
    rcases hw with h | ⟨z,hz,heq⟩
    · have hsum := sum_nonneg _ hz_nonneg
      unfold pos
      grind
    · have hsum := member_le_sum _ hz_nonneg (rlErr k p z) (List.mem_map.mpr ⟨z,hz,rfl⟩)
      have hn := ad_nonneg p.2 0
      unfold pos rlErr at *
      rw [heq]
      by_cases hv : k * ad p.1 z < ad p.2 0
      · have hk : 0 ≤ k * ad p.1 z := by grind
        grind
      · grind
  grind

-- This is the finite rational Lipschitz-repair theorem used in the slice proof.
-- It permits repeated coordinates and conflicting prescribed sample values.
theorem finite_repair (k : Rat) (hk : 0 ≤ k) (q : Rat × Rat) (qs : List (Rat × Rat))
    (zs : List Rat) (a : Rat → Rat) (ha : Lip k a) (hz : ∀ z ∈ zs, a z = 0)
    (hn : ∀ x, 0 ≤ a x)
    (hw : ∀ p ∈ q :: qs, ad p.2 0 ≤ a p.1 ∨ ∃ z ∈ zs, a p.1 = k * ad p.1 z) :
    ∃ phi : Rat → Rat, Lip k phi ∧ (∀ z ∈ zs, phi z = 0) ∧
      (∀ p ∈ q :: qs, ad p.2 (phi p.1) ≤
      ((q :: qs).map (rrErr k p)).sum + (zs.map (rlErr k p)).sum) := by
  refine ⟨fun x => clamp (a x) (envelope k q qs x),
    clamp_lip k _ _ ha (envelope_lip k hk q qs), ?_, ?_⟩
  · intro z hzmem
    change clamp (a z) (envelope k q qs z) = 0
    rw [hz z hzmem]
    exact clamp_zero _
  · intro p hp
    exact repair_at_sample k hk q qs zs a p hp (hn p.1) (hw p hp)


-- Polynomial identities for the actual chord-square formula. The first is
-- the numerator in the mixed derivative of the positive chord slope.
def chordSq (h y : Rat) : Rat := -(y*y)/2 + 2*h*y - h*h

theorem mixed_slope_numerator (h y : Rat) :
    2 * chordSq h y - (2*h-y)*(y-h) = h*y := by unfold chordSq; grind

theorem opposite_slope_reflection (s : Rat) :
    chordSq 1 (4-s) = chordSq 1 s ∧ 2-(4-s) = -(2-s) := by
  unfold chordSq
  constructor <;> grind

theorem chord_difference (H s : Rat) :
    chordSq H s - chordSq 1 s = (H-1)*(2*s-H-1) := by unfold chordSq; grind

theorem quadratic_leading_coeff (U H : Rat) :
    (2*(H-1))*(2*(H-1)) + 2*U*U = 4*(H-1)*(H-1)+2*U*U := by grind

-- The right/right closeness forces a height separation, which is why its
-- sublevel estimate is linear rather than square-root.
theorem forced_height_gap (D U H e : Rat) (hD : 0 ≤ D)
    (he : e ≤ 1/2) (h1 : D ≤ U+H) (h2 : U ≤ 15*H+e*D) : D/32 ≤ H := by
  have h := Rat.mul_le_mul_of_nonneg_right he hD
  grind

-- Exact bookkeeping for the normalized bump's loss and the final two error
-- sums. These are inequalities over rationals, not floating-point tests.
theorem normalization_budget (alpha r loss J : Rat) (ha : r*alpha = 1/256)
    (hl : loss ≤ r*alpha/2) (hj : J ≥ 1/64-loss) : J ≥ 1/128 := by
  rw [ha] at hl
  have h1 : (1 : Rat)/256/2 = 1/512 := by grind
  rw [h1] at hl
  have h2 : (1 : Rat)/64 - 1/512 ≥ 1/128 := by decide +kernel
  grind

theorem slope_error_budget (a m T RR RL : Rat)
    (hm : 0 < m) (hT : 0 ≤ T) (ha : a = 17179869184*m*m)
    (hRR : a*RR ≤ 2147483648*m*m*T)
    (hRL : a*RL ≤ 65536*m*m*T) : RR+RL ≤ T/2 := by
  have hp : 0 < a := by
    have h := Rat.mul_pos (by decide : (0 : Rat) < 17179869184) hm
    have hh := Rat.mul_pos h hm
    grind
  have hR : a*RR ≤ a*(T/8) := by
    have hEq : a*(T/8) = 2147483648*m*m*T := by rw [ha]; grind
    rw [hEq]
    exact hRR
  have hL : a*RL ≤ a*(T/262144) := by
    have hEq : a*(T/262144) = 65536*m*m*T := by rw [ha]; grind
    rw [hEq]
    exact hRL
  have h1 := Rat.le_of_mul_le_mul_left hR hp
  have h2 := Rat.le_of_mul_le_mul_left hL hp
  grind

theorem recovery_bound (T K L err : Rat) (_hK : 0 < K)
    (h : T ≤ K*L+err) (he : err ≤ T/2) : T ≤ 2*K*L := by grind

#print axioms envelope_lip
#print axioms envelope_attains
#print axioms clamp_error
#print axioms finite_repair
#print axioms mixed_slope_numerator
#print axioms opposite_slope_reflection
#print axioms chord_difference
#print axioms quadratic_leading_coeff
#print axioms forced_height_gap
#print axioms normalization_budget
#print axioms slope_error_budget
#print axioms recovery_bound

end Whitney73
