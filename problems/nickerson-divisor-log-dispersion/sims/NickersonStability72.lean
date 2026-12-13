import Std

/-! Finite algebraic and counting kernels for the prime-layer stability proof.
The real logarithms, PNT, interval-count asymptotics and probabilistic
limits are supplied analytically in the manuscript. These declarations
have no unproved finite enumeration or prime-distribution premise. -/
namespace NickersonStability72

structure Change where
  sign : Int
  weight : Int
  cost : Int
  threshold : Int

def sumI : List Int -> Int
  | [] => 0
  | x :: xs => x + sumI xs

theorem sumI_add {A : Type} (xs : List A) (f g : A -> Int) :
    sumI (xs.map (fun x => f x + g x)) =
      sumI (xs.map f) + sumI (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,sumI,ih]; omega

theorem sumI_scale {A : Type} (xs : List A) (a : Int) (f : A -> Int) :
    sumI (xs.map (fun x => a * f x)) = a * sumI (xs.map f) := by
  induction xs with
  | nil => simp [sumI]
  | cons x xs ih => simp [sumI,ih,Int.mul_add]

/-- Exact per-increment decomposition around one common cost slope b.
The coefficient of the threshold-mass term vanishes in layer one when
weight=3, threshold=u and b=3*u. -/
theorem increment_identity (b w x q s : Int) :
    s * (w * x * x) =
      b * (s*x) + s * (w*(x-q)*x) + s * ((w*q-b)*x) := by
  grind

/-- Summing the identity is exact even for signed added/removed increments. -/
theorem signed_variance_decomposition (b : Int) (cs : List Change) :
    sumI (cs.map (fun c => c.sign*(c.weight*c.cost*c.cost))) =
      b * sumI (cs.map (fun c => c.sign*c.cost)) +
      sumI (cs.map (fun c => c.sign*(c.weight*(c.cost-c.threshold)*c.cost))) +
      sumI (cs.map (fun c => c.sign*((c.weight*c.threshold-b)*c.cost))) := by
  induction cs with
  | nil => simp [sumI]
  | cons c cs ih =>
    simp only [List.map_cons,sumI,ih]
    rw [increment_identity b c.weight c.cost c.threshold c.sign,Int.mul_add]
    omega

theorem first_layer_zero (u x s : Int) :
    s*((3*u-3*u)*x)=0 := by simp

structure Distance where
  mass : Nat
  distance : Nat

def sumN : List Nat -> Nat
  | [] => 0
  | x :: xs => x + sumN xs

theorem sumN_le {A : Type} (xs : List A) (f g : A -> Nat)
    (h : forall x, x ∈ xs -> f x <= g x) :
    sumN (xs.map f) <= sumN (xs.map g) := by
  induction xs with
  | nil => simp [sumN]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [List.map_cons,sumN]
    omega

theorem sumN_scale {A : Type} (xs : List A) (a : Nat) (f : A -> Nat) :
    sumN (xs.map (fun x => a*f x)) = a*sumN (xs.map f) := by
  induction xs with
  | nil => simp [sumN]
  | cons x xs ih => simp [sumN,ih,Nat.mul_add]

/-- Outside a delta-window, if mass is at most u+distance, its
mass budget is bounded by the distance budget after multiplication
by delta. No division or approximation occurs in this inequality. -/
theorem far_mass (u delta : Nat) (xs : List Distance)
    (hc : forall x, x ∈ xs -> x.mass <= u+x.distance)
    (hd : forall x, x ∈ xs -> delta <= x.distance) :
    delta * sumN (xs.map Distance.mass) <=
      (u+delta) * sumN (xs.map Distance.distance) := by
  rw [← sumN_scale, ← sumN_scale]
  apply sumN_le
  intro x hx
  calc
    delta*x.mass <= delta*(u+x.distance) := Nat.mul_le_mul_left _ (hc x hx)
    _ = u*delta+delta*x.distance := by rw [Nat.mul_add,Nat.mul_comm delta u]
    _ <= u*x.distance+delta*x.distance := Nat.add_le_add_right (Nat.mul_le_mul_left u (hd x hx)) _
    _ = (u+delta)*x.distance := by rw [Nat.add_mul]

/-- Large layers have threshold <= half the least possible mass,
so the total mass is at most twice the distance budget. -/
theorem tail_mass (xs : List Distance)
    (h : forall x, x ∈ xs -> x.mass <= 2*x.distance) :
    sumN (xs.map Distance.mass) <= 2*sumN (xs.map Distance.distance) := by
  rw [← sumN_scale]
  exact sumN_le xs _ _ h

theorem half_threshold (x q : Nat) (h : 2*q <= x) : x <= 2*(x-q) := by omega

/-- If all early increments cost at most cap and the late increments
have distance at least half their mass, the total mass obeys this
exact additive bound. -/
theorem prime_mass_cap (early late cap D : Nat)
    (he : early <= cap) (hl : late <= 2*D) : early+late <= cap+2*D := by omega

end NickersonStability72

#print axioms NickersonStability72.increment_identity
#print axioms NickersonStability72.signed_variance_decomposition
#print axioms NickersonStability72.first_layer_zero
#print axioms NickersonStability72.far_mass
#print axioms NickersonStability72.tail_mass
#print axioms NickersonStability72.half_threshold
#print axioms NickersonStability72.prime_mass_cap
