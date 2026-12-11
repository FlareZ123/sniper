import Std

namespace RankMarginal109

structure Arc where
  src : Nat
  dst : Nat
  mass : Nat

def total (es : List Arc) (f : Arc → Nat) : Nat := (es.map f).sum

def small (k : Nat) (e : Arc) := if e.dst - e.src < k then e.mass else 0
def large (k : Nat) (e : Arc) := if k ≤ e.dst - e.src then e.mass else 0
def countSmall (k : Nat) (e : Arc) := if e.dst - e.src < k then 1 else 0
def spanMass (e : Arc) := (e.dst - e.src) * e.mass

theorem total_le {es : List Arc} {f g : Arc → Nat}
    (h : ∀ e ∈ es, f e ≤ g e) : total es f ≤ total es g := by
  induction es with
  | nil => simp [total]
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun e he => h e (by simp [he]))
    simp [total] at *
    omega

theorem total_mul (es : List Arc) (f : Arc → Nat) (k : Nat) :
    total es (fun e => k * f e) = k * total es f := by
  induction es with
  | nil => simp [total]
  | cons a t ih => simp [total, Nat.mul_add] at *; rw [ih]

theorem total_add (es : List Arc) (f g : Arc → Nat) :
    total es (fun e => f e + g e) = total es f + total es g := by
  induction es with
  | nil => simp [total]
  | cons a t ih => simp [total] at *; omega

theorem total_congr {es : List Arc} {f g : Arc → Nat}
    (h : ∀ e ∈ es, f e = g e) : total es f = total es g := by
  apply Nat.le_antisymm
  · exact total_le (fun e he => Nat.le_of_eq (h e he))
  · exact total_le (fun e he => Nat.le_of_eq (h e he).symm)

theorem split_arc (k : Nat) (e : Arc) : e.mass = small k e + large k e := by
  unfold small large
  by_cases h : e.dst - e.src < k
  · simp [h, show ¬ k ≤ e.dst - e.src by omega]
  · simp [h, show k ≤ e.dst - e.src by omega]

theorem small_bound (k C : Nat) (e : Arc) (h : e.mass ≤ C) :
    small k e ≤ C * countSmall k e := by
  unfold small countSmall
  split <;> simp_all

theorem large_bound (k : Nat) (e : Arc) : k * large k e ≤ spanMass e := by
  unfold large spanMass
  split
  · rename_i h
    exact Nat.mul_le_mul_right e.mass h
  · simp

/-- Integer-scaled marginal-correction threshold estimate. The acyclic flow's
    rank-moment charge and geometric short-edge count are analytic hypotheses. -/
theorem marginal_threshold (es : List Arc) (N C k D : Nat)
    (hcap : ∀ e ∈ es, e.mass ≤ C)
    (hcount : total es (countSmall k) ≤ N * k)
    (hmoment : total es spanMass ≤ N * D) :
    k * total es (fun e => e.mass) ≤ k * (C * (N * k)) + N * D := by
  have hs : total es (small k) ≤ C * total es (countSmall k) := by
    rw [← total_mul]
    exact total_le (fun e he => small_bound k C e (hcap e he))
  have hs' : total es (small k) ≤ C * (N * k) :=
    Nat.le_trans hs (Nat.mul_le_mul_left C hcount)
  have hl : k * total es (large k) ≤ total es spanMass := by
    rw [← total_mul]
    exact total_le (fun e _ => large_bound k e)
  have hl' : k * total es (large k) ≤ N * D := Nat.le_trans hl hmoment
  have hsplit : total es (fun e => e.mass) = total es (small k) + total es (large k) := by
    rw [← total_add]
    exact total_congr (fun e _ => split_arc k e)
  rw [hsplit, Nat.mul_add]
  have hs'' := Nat.mul_le_mul_left k hs'
  omega

structure Vertex where
  rank : Nat
  outgoing : Nat
  incoming : Nat

def vtotal (vs : List Vertex) (f : Vertex → Nat) : Nat := (vs.map f).sum

def vpos (v : Vertex) := v.outgoing - v.incoming
def vneg (v : Vertex) := v.incoming - v.outgoing

theorem vtotal_le {vs : List Vertex} {f g : Vertex → Nat}
    (h : ∀ v ∈ vs, f v ≤ g v) : vtotal vs f ≤ vtotal vs g := by
  induction vs with
  | nil => simp [vtotal]
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp [vtotal] at *
    omega

theorem vtotal_mul (vs : List Vertex) (f : Vertex → Nat) (k : Nat) :
    vtotal vs (fun v => k * f v) = k * vtotal vs f := by
  induction vs with
  | nil => simp [vtotal]
  | cons a t ih => simp [vtotal, Nat.mul_add] at *; rw [ih]

/-- The nonnegative part of weighted net-inflow is bounded by the maximum
    rank times the total negative divergence. The unweighted sign balance is
    an analytic incidence identity, not assumed by this inequality. -/
theorem divergence_charge (vs : List Vertex) (N D : Nat)
    (hrank : ∀ v ∈ vs, v.rank ≤ N)
    (hdefect : vtotal vs vneg ≤ D) :
    vtotal vs (fun v => v.rank * vneg v) ≤ N * D := by
  have h : vtotal vs (fun v => v.rank * vneg v) ≤
      vtotal vs (fun v => N * vneg v) := by
    exact vtotal_le (fun v hv => Nat.mul_le_mul_right (vneg v) (hrank v hv))
  rw [vtotal_mul] at h
  exact Nat.le_trans h (Nat.mul_le_mul_left N hdefect)

theorem signed_weight_identity (v : Vertex) :
    v.rank * v.incoming + v.rank * vpos v =
      v.rank * v.outgoing + v.rank * vneg v := by
  have h : v.incoming + vpos v = v.outgoing + vneg v := by
    unfold vpos vneg
    omega
  simpa [Nat.mul_add] using congrArg (fun z => v.rank * z) h

#print axioms split_arc
#print axioms small_bound
#print axioms large_bound
#print axioms marginal_threshold
#print axioms divergence_charge
#print axioms signed_weight_identity

end RankMarginal109
