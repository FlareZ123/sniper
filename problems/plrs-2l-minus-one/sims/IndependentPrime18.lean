import Std

namespace IndependentPrime18

def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_scale (f : Nat → Int) (c : Int) (n : Nat) :
    sumN (fun i => c * f i) n = c * sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN,ih,Int.mul_add]

theorem sumN_congr (f g : Nat → Int) (n : Nat) (h : ∀ i, i < n → f i = g i) :
    sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem point_mass (a n : Nat) (v : Int) :
    sumN (fun i => if i = a then v else 0) n = if a < n then v else 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN, ih]
    by_cases h : a < n
    · have h' : n ≠ a := by omega
      have h'' : a < n+1 := by omega
      simp [h,h',h'']
    · by_cases h' : n = a
      · subst a
        simp
      · have h'' : ¬ a < n+1 := by omega
        simp [h,h',h'']

def selector (q a i : Nat) : Int := if i = a then (q : Int) else 0

theorem selector_eval (q a : Nat) (ha : a < q) (f : Nat → Int) :
    sumN (fun i => selector q a i * f i) q = (q : Int) * f a := by
  have h : ∀ i, selector q a i * f i = if i = a then (q : Int)*f a else 0 := by
    intro i
    by_cases hi : i = a <;> simp [selector,hi]
  rw [sumN_congr _ _ _ (fun i _ => h i), point_mass]
  simp [ha]

def gridSum : List Nat → (List Nat → Int) → Int
  | [], f => f []
  | q :: qs, f => sumN (fun i => gridSum qs (fun xs => f (i::xs))) q

def mass : List (Nat × Nat) → Int
  | [] => 1
  | (q,_) :: ps => (q : Int) * mass ps

def selectWeight : List (Nat × Nat) → List Nat → Int
  | [], [] => 1
  | (q,a)::ps, i::is => selector q a i * selectWeight ps is
  | _, _ => 0

def sizes (ps : List (Nat × Nat)) := ps.map Prod.fst

def chosen (ps : List (Nat × Nat)) := ps.map Prod.snd

theorem grid_scale (qs : List Nat) (f : List Nat → Int) (c : Int) :
    gridSum qs (fun is => c * f is) = c * gridSum qs f := by
  induction qs generalizing f with
  | nil => rfl
  | cons q qs ih =>
    simp only [gridSum]
    rw [sumN_congr _ _ _ (fun i _ => ih (fun xs => f (i::xs))),sumN_scale]

theorem exact_selection (ps : List (Nat × Nat)) (f : List Nat → Int)
    (h : ∀ p ∈ ps, p.2 < p.1) :
    gridSum (sizes ps) (fun is => selectWeight ps is * f is) = mass ps * f (chosen ps) := by
  induction ps generalizing f with
  | nil => simp [sizes,chosen,gridSum,selectWeight,mass]
  | cons p ps ih =>
    obtain ⟨q,a⟩ := p
    have ha : a < q := h (q,a) (by simp)
    have ht : ∀ p ∈ ps, p.2 < p.1 := fun p hp => h p (by simp [hp])
    change sumN (fun i => gridSum (sizes ps) (fun xs => selectWeight ((q,a)::ps) (i::xs)*f (i::xs))) q =
      (q:Int)*mass ps * f (a::chosen ps)
    have hh : ∀ i, gridSum (sizes ps) (fun xs => selectWeight ((q,a)::ps) (i::xs)*f (i::xs)) =
        selector q a i * (mass ps * f (i::chosen ps)) := by
      intro i
      simp only [selectWeight,Int.mul_assoc]
      rw [grid_scale, ih (fun xs => f (i::xs)) ht]
    rw [sumN_congr _ _ _ (fun i _ => hh i), selector_eval _ _ ha]
    simp [Int.mul_assoc]

theorem exact_normalization (ps : List (Nat × Nat)) (h : ∀ p ∈ ps, p.2 < p.1) :
    gridSum (sizes ps) (selectWeight ps) = mass ps := by
  have hh := exact_selection ps (fun _ => 1) h
  simpa using hh

theorem graph_size_gate (n k e : Int) (hk : 0 ≤ k)
    (h : n*n ≤ k*n + 2*k*e) (hnk : k ≤ n) :
    (n-k)*(n-k) ≤ 2*k*e := by
  have hm := Int.mul_nonneg hk (show 0 ≤ n-k by omega)
  have he : (n-k)*(n-k) = n*n-k*n-k*(n-k) := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
    rw [Int.mul_comm n k]
  omega

theorem mass_threshold (K M scale : Int) (hK : K = scale*(M+1))
    : scale*M-K ≤ -scale := by
  rw [hK,Int.mul_add]
  simp
  omega

#print axioms point_mass
#print axioms selector_eval
#print axioms exact_selection
#print axioms exact_normalization
#print axioms graph_size_gate
#print axioms mass_threshold
end IndependentPrime18
