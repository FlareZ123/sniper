import Std

namespace PathBudget41

variable {V : Type}

-- A walk is represented by its starting vertex and list of later vertices.
def endpoint (x : V) : List V -> V
  | [] => x
  | y :: ys => endpoint y ys

def valid (R : V -> V -> Prop) (x : V) : List V -> Prop
  | [] => True
  | y :: ys => R x y /\ valid R y ys

def weight (w : V -> V -> Int) (x : V) : List V -> Int
  | [] => 0
  | y :: ys => w x y + weight w y ys

theorem endpoint_append (x : V) (xs ys : List V) :
    endpoint x (xs ++ ys) = endpoint (endpoint x xs) ys := by
  induction xs generalizing x with
  | nil => rfl
  | cons y xs ih => simp [endpoint, ih]

theorem valid_append (R : V -> V -> Prop) (x : V) (xs ys : List V) :
    valid R x (xs ++ ys) <-> valid R x xs /\ valid R (endpoint x xs) ys := by
  induction xs generalizing x with
  | nil => simp [valid, endpoint]
  | cons y xs ih => simp [valid, endpoint, ih, and_assoc]

theorem weight_append (w : V -> V -> Int) (x : V) (xs ys : List V) :
    weight w x (xs ++ ys) = weight w x xs + weight w (endpoint x xs) ys := by
  induction xs generalizing x with
  | nil => simp [weight, endpoint]
  | cons y xs ih => simp [weight, endpoint, ih, Int.add_assoc]

theorem telescope (R : V -> V -> Prop) (w : V -> V -> Int) (a : V -> Int)
    (h : forall x y, R x y -> w x y + a y <= a x)
    (x : V) (xs : List V) (hv : valid R x xs) :
    weight w x xs + a (endpoint x xs) <= a x := by
  induction xs generalizing x with
  | nil => simp [weight, endpoint]
  | cons y xs ih =>
    have he := h x y hv.1
    have ht := ih y hv.2
    simp only [weight, endpoint]
    omega

theorem split_mem (x : V) (xs : List V) (h : x ∈ xs) :
    exists pre post : List V, xs = pre ++ x :: post := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    rcases List.mem_cons.mp h with he | ht
    . subst y
      exact ⟨[], ys, rfl⟩
    . obtain ⟨pre, post, hsplit⟩ := ih ht
      exact ⟨y :: pre, post, by simp [hsplit]⟩

theorem endpoint_cycle (x : V) (pre : List V) : endpoint x (pre ++ [x]) = x := by
  rw [endpoint_append]
  rfl

-- Delete all cycles without reducing weight, under the feasible-potential
-- condition. Membership is preserved in the direction needed by the induction.
theorem simple_reduction (R : V -> V -> Prop) (w : V -> V -> Int) (a : V -> Int)
    (h : forall x y, R x y -> w x y + a y <= a x) :
    forall (n : Nat) (x : V) (xs : List V), xs.length = n -> valid R x xs ->
    exists ys : List V, valid R x ys /\ (x :: ys).Nodup /\
      endpoint x ys = endpoint x xs /\ weight w x xs <= weight w x ys /\
      (forall z, z ∈ ys -> z ∈ xs) := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro x xs hn hv
    classical
    by_cases hm : x ∈ xs
    . obtain ⟨pre, post, hp⟩ := split_mem x xs hm
      have heq : xs = (pre ++ [x]) ++ post := by simp [hp, List.append_assoc]
      have hlen : post.length < n := by simp [hp] at hn; omega
      rw [heq, valid_append, endpoint_cycle] at hv
      have hc := telescope R w a h x (pre ++ [x]) hv.1
      rw [endpoint_cycle] at hc
      obtain ⟨ys, hy, hnd, hend, hwt, hsub⟩ := ih post.length hlen x post rfl hv.2
      refine ⟨ys, hy, hnd, ?_, ?_, ?_⟩
      . rw [heq, endpoint_append, endpoint_cycle]
        exact hend
      . rw [heq, weight_append, endpoint_cycle]
        omega
      . intro z hz
        rw [hp, List.mem_append, List.mem_cons]
        exact Or.inr (Or.inr (hsub z hz))
    . cases xs with
      | nil => exact ⟨[], by trivial, by simp, rfl, Int.le_refl _, by simp⟩
      | cons y tail =>
        have hlen : tail.length < n := by simp at hn; omega
        obtain ⟨ys, hy, hnd, hend, hwt, hsub⟩ := ih tail.length hlen y tail rfl hv.2
        refine ⟨y :: ys, ⟨hv.1, hy⟩, ?_, ?_, ?_, ?_⟩
        . rw [List.nodup_cons]
          refine ⟨?_, hnd⟩
          intro hx
          apply hm
          rcases List.mem_cons.mp hx with he | ht
          . exact List.mem_cons.mpr (Or.inl he)
          . exact List.mem_cons.mpr (Or.inr (hsub x ht))
        . simpa [endpoint] using hend
        . simp only [weight]; omega
        . intro z hz
          rcases List.mem_cons.mp hz with he | ht
          . exact List.mem_cons.mpr (Or.inl he)
          . exact List.mem_cons.mpr (Or.inr (hsub z ht))

-- A positive reward budget on simple paths bounds all feasible-potential
-- path sums, even if a path has arbitrarily many repeated vertices.
theorem budget_bound (R : V -> V -> Prop) (w r : V -> V -> Int) (a D : V -> Int)
    (h : forall x y, R x y -> w x y + a y <= a x)
    (hr : forall x y, R x y -> w x y <= r x y)
    (hD : forall x xs, valid R x xs -> (x :: xs).Nodup -> weight r x xs <= D x)
    (x : V) (xs : List V) (hv : valid R x xs) : weight w x xs <= D x := by
  obtain ⟨ys, hy, hn, _, hw, _⟩ := simple_reduction R w a h xs.length x xs rfl hv
  have hm : forall (z : V) (zs : List V), valid R z zs -> weight w z zs <= weight r z zs := by
    intro z zs hzs
    induction zs generalizing z with
    | nil => simp [weight]
    | cons t ts ih =>
      have h1 := hr z t hzs.1
      have h2 := ih t hzs.2
      simp only [weight]; omega
  have h1 := hm x ys hy
  have h2 := hD x ys hy hn
  omega

-- Clipping a feasible nonnegative potential at height H adds at most the
-- target-local excess. This matches the continuum tail bound.
theorem clipped_slack (r K s H u v : Int)
    (hr0 : 0 <= r) (hrK : r <= K) (hs : 0 <= s)
    (hH : 0 <= H) (hu : 0 <= u) (hv : 0 <= v)
    (h : r + v - u <= s) :
    r + min v H - min u H <= s + min K (max 0 (v + K - H)) := by
  rw [Int.min_def v H, Int.min_def u H, Int.min_def K _, Int.max_def]
  split <;> split <;> split <;> split <;> omega

-- Stronger pointwise version: the new slack is at most the larger of the
-- old slack and a local excess, not their sum.
theorem clipped_slack_max (r K s H u v : Int)
    (hr0 : 0 <= r) (hrK : r <= K) (hs : 0 <= s)
    (hH : 0 <= H) (hu : 0 <= u) (hv : 0 <= v)
    (h : r + v - u <= s) :
    r + min v H - min u H <= max s (min K (max 0 (v + K - H))) := by
  rw [Int.min_def v H, Int.min_def u H, Int.min_def K _, Int.max_def 0 _, Int.max_def s _]
  split <;> split <;> split <;> split <;> split <;> omega

#print axioms telescope
#print axioms simple_reduction
#print axioms budget_bound
#print axioms clipped_slack
#print axioms clipped_slack_max
end PathBudget41
