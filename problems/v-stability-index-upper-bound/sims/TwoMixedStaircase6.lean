import Std

/-! Discrete core of the two-mixed Artinian staircase bound.
No external axioms. The algebraic bridge from monomial products to the
cap model is proved in the accompanying manuscript, not asserted here. -/

namespace TwoMixedStaircase6

abbrev Caps (n : Nat) := Fin n → Nat

def total : (n : Nat) → Caps n → Nat
  | 0, _ => 0
  | n+1, f => f 0 + total n (fun i => f i.succ)

def overlap {n : Nat} (a b : Caps n) : Caps n :=
  fun i => min (a i) (b i)

def unite {n : Nat} (a b : Caps n) : Caps n :=
  fun i => max (a i) (b i)

def increment {n : Nat} (a b : Caps n) : Caps n :=
  fun i => b i - a i

theorem total_mono {n : Nat} (a b : Caps n)
    (h : ∀ i, a i ≤ b i) : total n a ≤ total n b := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total]
    exact Nat.add_le_add (h 0) (ih _ _ (fun i => h i.succ))

theorem total_overlap_increment {n : Nat} (a b : Caps n) :
    total n (overlap a b) + total n (increment a b) = total n b := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total, overlap, increment]
    have h := ih (fun i => a i.succ) (fun i => b i.succ)
    change total n (fun i => min (a i.succ) (b i.succ)) +
      total n (fun i => b i.succ - a i.succ) = total n (fun i => b i.succ) at h
    have h0 : min (a 0) (b 0) + (b 0 - a 0) = b 0 := by
      rw [Nat.min_def]
      split <;> omega
    omega

theorem total_unite_increment {n : Nat} (a b : Caps n) :
    total n (unite a b) = total n a + total n (increment a b) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total, unite, increment]
    have h := ih (fun i => a i.succ) (fun i => b i.succ)
    change total n (fun i => max (a i.succ) (b i.succ)) =
      total n (fun i => a i.succ) + total n (fun i => b i.succ - a i.succ) at h
    have h0 : max (a 0) (b 0) = a 0 + (b 0 - a 0) := by
      rw [Nat.max_def]
      split <;> omega
    omega

theorem total_unite_le {n : Nat} (env a b : Caps n)
    (h : ∀ i, a i ≤ env i) :
    total n (unite env b) ≤ total n env + total n (increment a b) := by
  rw [total_unite_increment]
  have hi := total_mono (increment env b) (increment a b) (fun i => by
    simp only [increment]
    have hh := h i
    omega)
  omega

/-- Ceiling caps represented by natural division. The exponent data and
residues are nonnegative, and d>0, r<d are imposed by the application. -/
def cap (d r u v s t : Nat) : Nat :=
  (u*s + v*t + (d-1-r)) / d

theorem cap_mono {d r u v s t s' t' : Nat}
    (hs : s ≤ s') (ht : t ≤ t') :
    cap d r u v s t ≤ cap d r u v s' t' := by
  unfold cap
  exact Nat.div_le_div_right (Nat.add_le_add
    (Nat.add_le_add (Nat.mul_le_mul_left u hs) (Nat.mul_le_mul_left v ht))
    (Nat.le_refl _))

theorem meet_cap_le {d r u v s t s' t' : Nat} :
    cap d r u v (min s s') (min t t') ≤
      min (cap d r u v s t) (cap d r u v s' t') := by
  exact Nat.le_min.mpr ⟨cap_mono (Nat.min_le_left _ _) (Nat.min_le_left _ _),
    cap_mono (Nat.min_le_right _ _) (Nat.min_le_right _ _)⟩

/-- Two distinct exceptional coordinates imply feasibility of their meet.
The numerical cap inequality is supplied by monotonicity of the ceilings. -/
theorem meet_feasible {n : Nat} (q a b m : Caps n)
    {i j : Fin n} (hne : i ≠ j)
    (ha : ∀ l, l ≠ i → a l ≤ q l)
    (hb : ∀ l, l ≠ j → b l ≤ q l)
    (hm : ∀ l, m l ≤ min (a l) (b l)) :
    ∀ l, m l ≤ q l := by
  intro l
  by_cases hli : l = i
  · subst l
    exact Nat.le_trans (Nat.le_trans (hm i) (Nat.min_le_right _ _)) (hb i hne)
  · exact Nat.le_trans (Nat.le_trans (hm l) (Nat.min_le_left _ _)) (ha l hli)

/-- Directed cap increments are bounded by directed count increments.
For consecutive staircase states the meet has length s+t'. The penalty
is 0 for augmentation witnesses and 1 for strict-gain ascent blockers. -/
theorem directed_step {n : Nat} (a b m : Caps n)
    (s s' t' gamma penalty : Nat)
    (hm : ∀ i, m i ≤ min (a i) (b i))
    (hMeet : s+t' ≤ total n m + gamma)
    (hGain : total n b + gamma + penalty ≤ s'+t') :
    s + total n (increment a b) + penalty ≤ s' := by
  have hO := total_mono m (overlap a b) (fun i => hm i)
  have hI := total_overlap_increment a b
  omega

/-- A list of staircase cap vectors with the stated directed step bound. -/
def Good {n : Nat} (penalty : Nat) (s : Nat) (a : Caps n) :
    List (Nat × Caps n) → Prop
  | [] => True
  | (s',b)::rest =>
      s + total n (increment a b) + penalty ≤ s' ∧
        Good penalty s' b rest

def endS {n : Nat} (s : Nat) : List (Nat × Caps n) → Nat
  | [] => s
  | (s',_)::rest => endS s' rest

def envelope {n : Nat} (env : Caps n) :
    List (Nat × Caps n) → Caps n
  | [] => env
  | (_,b)::rest => envelope (unite env b) rest

/-- Telescope the directed cap contraction along a staircase. -/
theorem envelope_budget {n : Nat} (penalty : Nat)
    (rest : List (Nat × Caps n)) (s : Nat) (a env : Caps n)
    (ha : ∀ i, a i ≤ env i)
    (hg : Good penalty s a rest) :
    total n (envelope env rest) + s + penalty*rest.length ≤
      total n env + endS s rest := by
  induction rest generalizing s a env with
  | nil => simp [envelope, endS]
  | cons hd rest ih =>
    rcases hd with ⟨s', b⟩
    simp only [Good] at hg
    have h1 := total_unite_le env a b ha
    have h2 := ih s' b (unite env b) (fun i => Nat.le_max_right _ _) hg.2
    have h3 := hg.1
    simp only [envelope, endS, List.length_cons, Nat.mul_succ]
    omega

/-- Envelope bound including the initial gain budget. -/
theorem initial_gain_budget {n : Nat} (penalty : Nat)
    (rest : List (Nat × Caps n)) (s t gamma : Nat) (a : Caps n)
    (hg : Good penalty s a rest)
    (hFirst : total n a + gamma + penalty ≤ s+t) :
    total n (envelope a rest) + gamma + penalty*(rest.length+1) ≤
      endS s rest + t := by
  have h := envelope_budget penalty rest s a a (fun _ => Nat.le_refl _) hg
  rw [Nat.mul_succ]
  omega

/-- If every pure coordinate is exhausted somewhere, the socle power
is bounded by the sum of the two largest mixed counts plus one. -/
theorem descent_power_bound {n : Nat}
    (rest : List (Nat × Caps n)) (s t gamma k : Nat) (a q : Caps n)
    (hg : Good 0 s a rest)
    (hFirst : total n a + gamma ≤ s+t)
    (hQ : ∀ i, q i ≤ envelope a rest i)
    (hk : k = total n q + gamma + 1) :
    k ≤ endS s rest + t + 1 := by
  have h := initial_gain_budget 0 rest s t gamma a hg (by omega)
  have hq := total_mono q (envelope a rest) hQ
  simp at h
  omega

theorem total_add_one {n : Nat} (q : Caps n) :
    total n (fun i => q i + 1) = total n q + n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total]
    have h := ih (fun i => q i.succ)
    omega

/-- For ascent every blocked coordinate requires a distinct strict-gain
state. The union of caps contains q+1, and one unit per state is saved. -/
theorem ascent_power_bound {n : Nat}
    (rest : List (Nat × Caps n)) (s t gamma k : Nat) (a q : Caps n)
    (hg : Good 1 s a rest)
    (hFirst : total n a + gamma + 1 ≤ s+t)
    (hQ : ∀ i, q i + 1 ≤ envelope a rest i)
    (hLen : rest.length+1 = n)
    (hk : k = total n q + gamma + 1) :
    k + 2*n ≤ endS s rest + t + 1 := by
  have h := initial_gain_budget 1 rest s t gamma a hg hFirst
  have hq := total_mono (fun i => q i + 1) (envelope a rest) hQ
  rw [total_add_one] at hq
  rw [hLen, Nat.one_mul] at h
  omega

theorem uniform_threshold (R s t gamma Q k : Nat)
    (hs : s ≤ R) (ht : t ≤ R) (hQ : Q+gamma ≤ s+t)
    (hk : k = Q+gamma+1) : k ≤ 2*R+1 := by omega

theorem ascent_threshold (B k n : Nat)
    (hn : 2 ≤ n) (h : k+2*n ≤ B+1) : k+3 ≤ B := by omega

#print axioms total_mono
#print axioms total_overlap_increment
#print axioms total_unite_increment
#print axioms total_unite_le
#print axioms cap_mono
#print axioms meet_cap_le
#print axioms meet_feasible
#print axioms directed_step
#print axioms envelope_budget
#print axioms initial_gain_budget
#print axioms descent_power_bound
#print axioms total_add_one
#print axioms ascent_power_bound
#print axioms uniform_threshold
#print axioms ascent_threshold

end TwoMixedStaircase6
