import Std

namespace RainbowThree16

-- The two nonbackground parity bits; the third bit is fixed by degree parity.
def X (a b : Fin 4) : Fin 4 := ⟨(a.val ^^^ b.val) % 4, by omega⟩

 theorem xor_assoc : ∀ a b c : Fin 4, X (X a b) c = X a (X b c) := by decide
 theorem xor_zero : ∀ a : Fin 4, X a 0 = a := by decide
 theorem zero_xor : ∀ a : Fin 4, X 0 a = a := by decide
 theorem xor_cancel : ∀ a b : Fin 4, X a (X a b) = b := by decide
 theorem xor_self : ∀ a : Fin 4, X a a = 0 := by decide

-- For one rainbow triangle, t is its nonzero port parity. At an even hub,
-- the two private neighbors occupy the other two nonzero parity vectors.
def oneEven (s p : Fin 4) : Prop :=
  ∃ t : Fin 4, t ≠ 0 ∧ p = X s t ∧ (p = 0 ∨ p = t)

def oneOdd (s p : Fin 4) : Prop :=
  ∃ t : Fin 4, t ≠ 0 ∧ p = X s t

 theorem single_even : ∀ s p : Fin 4,
     oneEven s p ↔ (s = 0 ∧ p ≠ 0) ∨ (s ≠ 0 ∧ p = 0) := by unfold oneEven; decide
 theorem single_odd : ∀ s p : Fin 4, oneOdd s p ↔ p ≠ s := by unfold oneOdd; decide

def wordXor : List (Fin 4) → Fin 4
  | [] => 0
  | t :: ts => X t (wordXor ts)

 theorem pair_nonzero : ∀ s : Fin 4, ∃ a b : Fin 4,
   a ≠ 0 ∧ b ≠ 0 ∧ X a b = s := by decide

 theorem any_sum (n : Nat) (s : Fin 4) : ∃ ts : List (Fin 4),
     ts.length = n + 2 ∧ (∀ t ∈ ts, t ≠ 0) ∧ wordXor ts = s := by
  induction n generalizing s with
  | zero =>
    obtain ⟨a,b,ha,hb,hs⟩ := pair_nonzero s
    refine ⟨[a,b], rfl, ?_, ?_⟩
    · intro t ht
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
      rcases ht with rfl | rfl <;> assumption
    · simpa only [wordXor, xor_zero] using hs
  | succ n ih =>
    obtain ⟨ts,hl,hn,hs⟩ := ih (X 1 s)
    refine ⟨1 :: ts, ?_, ?_, ?_⟩
    · simp [hl]
    · intro t ht
      rcases List.mem_cons.mp ht with rfl | ht
      · decide
      · exact hn t ht
    · simp only [wordXor, hs, xor_cancel]

 theorem repeat_pair (t : Fin 4) (ts : List (Fin 4)) :
     wordXor (t :: t :: ts) = wordXor ts := by
  simp only [wordXor, xor_cancel]

 theorem odd_uniform (n : Nat) (t : Fin 4) :
     wordXor (List.replicate (2*n+1) t) = t := by
  induction n with
  | zero => simp [wordXor, xor_zero]
  | succ n ih =>
    have he : 2*(n+1)+1 = (2*n+1)+1+1 := by omega
    rw [he, List.replicate_succ, List.replicate_succ, repeat_pair, ih]

 theorem even_uniform (n : Nat) (t : Fin 4) :
     wordXor (List.replicate (2*n) t) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : 2*(n+1) = 2*n+1+1 := by omega
    rw [he, List.replicate_succ, List.replicate_succ, repeat_pair, ih]

def feasible (e : Bool) (k : Nat) (s p : Fin 4) : Prop :=
  ∃ ts : List (Fin 4), ts.length = k ∧ (∀ t ∈ ts, t ≠ 0) ∧
    p = X s (wordXor ts) ∧ (e = true → p = 0 ∨ ∀ t ∈ ts, t = p)

 theorem zero_even_many (k : Nat) (s : Fin 4) (hk : k ≥ 2) : feasible true k s 0 := by
  obtain ⟨ts,hl,hn,hs⟩ := any_sum (k-2) s
  exact ⟨ts,by omega,hn,by rw [hs,xor_self],fun _ => Or.inl rfl⟩

 theorem odd_degree_many (k : Nat) (s p : Fin 4) (hk : k ≥ 2) : feasible false k s p := by
  obtain ⟨ts,hl,hn,hs⟩ := any_sum (k-2) (X s p)
  exact ⟨ts,by omega,hn,by rw [hs,xor_cancel],fun h => False.elim (by cases h)⟩

 theorem even_degree_nonzero_even_k (n : Nat) (s p : Fin 4)
      (hp : p ≠ 0) : feasible true (2*n) s p ↔ s = p := by
  constructor
  · rintro ⟨ts,hl,hn,he,hf⟩
    have hu := (hf rfl).resolve_left hp
    have hr := List.eq_replicate_iff.mpr ⟨hl,hu⟩
    rw [hr,even_uniform,xor_zero] at he
    exact he.symm
  · intro h
    refine ⟨List.replicate (2*n) p,by simp,?_,?_,?_⟩
    · intro t ht; exact (List.mem_replicate.mp ht).2 ▸ hp
    · rw [even_uniform,xor_zero,h]
    · exact fun _ => Or.inr (fun t ht => (List.mem_replicate.mp ht).2)

 theorem even_degree_nonzero_odd_k (n : Nat) (s p : Fin 4)
      (hp : p ≠ 0) : feasible true (2*n+1) s p ↔ s = 0 := by
  constructor
  · rintro ⟨ts,hl,hn,he,hf⟩
    have hu := (hf rfl).resolve_left hp
    have hr := List.eq_replicate_iff.mpr ⟨hl,hu⟩
    rw [hr,odd_uniform] at he
    have hc : ∀ a b : Fin 4, b = X a b → a = 0 := by decide
    exact hc s p he
  · intro h
    refine ⟨List.replicate (2*n+1) p,by simp,?_,?_,?_⟩
    · intro t ht; exact (List.mem_replicate.mp ht).2 ▸ hp
    · rw [odd_uniform,h,zero_xor]
    · exact fun _ => Or.inr (fun t ht => (List.mem_replicate.mp ht).2)

-- If two free vertices each forbid at most one core parity, any target sum is possible.
 theorem two_three_sets : ∀ a b s : Fin 4, ∃ u v : Fin 4,
     u ≠ a ∧ v ≠ b ∧ X u v = s := by decide

-- All possible marker profiles, including two-edge paths with one marker at each end.
def states : List (Fin 4 × Nat × Nat) :=
  [(0,2,0),(0,0,2),(0,2,2),(1,0,1),(1,2,1),(2,1,0),(2,1,2),(2,3,0),(3,1,1)]
def delta (a b : Nat) : Nat := max a b - min a b
 theorem factor_core : ∀ x ∈ states, ∀ y ∈ states,
     x.1 ≠ y.1 → Nat.gcd (delta x.2.1 y.2.1) (delta x.2.2 y.2.2) = 1 := by decide

-- Hub marker profile, private marker profile and whether odd total difference is needed.
def privateChecks : List (Nat × Nat × Nat × Nat × Bool) :=
  [(2,0,1,1,false),(2,0,0,1,false),(0,2,1,1,false),(0,2,1,0,false),
   (2,2,1,0,false),(2,2,0,1,false),(0,1,1,1,false),(0,1,1,0,false),
   (2,1,1,1,false),(2,1,1,0,false),(2,1,0,1,true),
   (1,0,1,1,false),(1,0,0,1,false),(1,2,1,1,false),(1,2,0,1,false),
   (1,2,1,0,true),(3,0,1,1,false),(3,0,0,1,false),
   (1,1,1,0,false),(1,1,0,1,false),(0,3,1,1,false),(0,3,1,0,false)]
 theorem factor_private : ∀ x ∈ privateChecks,
    let g := Nat.gcd (delta x.1 x.2.2.1) (delta x.2.1 x.2.2.2.1)
    g = 1 ∨ (x.2.2.2.2 = true ∧ g = 2) := by decide

 theorem long_path_core : ∀ x ∈ ([(0,0,2),(1,0,1),(1,0,3),(2,1,0),(2,1,2),(3,1,1)] : List (Fin 4 × Nat × Nat)),
    ∀ y ∈ ([(0,0,2),(1,0,1),(1,0,3),(2,1,0),(2,1,2),(3,1,1)] : List (Fin 4 × Nat × Nat)),
    x.1 ≠ y.1 → Nat.gcd (delta x.2.1 y.2.1) (delta x.2.2 y.2.2) = 1 := by decide

#print axioms single_even
#print axioms single_odd
#print axioms zero_even_many
#print axioms odd_degree_many
#print axioms even_degree_nonzero_even_k
#print axioms even_degree_nonzero_odd_k
#print axioms two_three_sets
#print axioms factor_core
#print axioms factor_private
#print axioms long_path_core
end RainbowThree16
