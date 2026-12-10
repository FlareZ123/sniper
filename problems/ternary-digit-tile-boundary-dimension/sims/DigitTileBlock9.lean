import Std

namespace DigitTileBlock9

-- Literal reverse signed contact multigraph for D={-1,0,3k+1}.
def digits (k : Int) : List Int := [-1, 0, 3*k+1]
def pairList (k : Int) : List (Int × Int) :=
  (digits k).flatMap fun d => (digits k).map fun e => (d,e)
def rawLiteral (k v : Int) : List Int :=
  ((pairList k).filter fun de => (v+de.2-de.1) % 3 == 0).map
    fun de => (v+de.2-de.1)/3

def raw (k v : Int) : List Int :=
  if v % 3 = 0 then [v/3,v/3,v/3]
  else if v % 3 = 1 then [v/3+k+1,v/3,v/3-k]
  else [v/3+1,v/3+k+1,v/3-k]

def next (k v : Int) : List Int := (raw k v).filter (· != 0)

def valid (k v : Int) : Prop := v ≠ 0 ∧ -((3*k+2)/2) ≤ v ∧ v ≤ (3*k+2)/2

def bad (v : Int) : Prop := v = 1 ∨ v = -1

theorem raw_literal (k v : Int) : rawLiteral k v = raw k v := by
  have h0 : 0 ≤ v % 3 := Int.emod_nonneg _ (by decide)
  have h3 : v % 3 < 3 := Int.emod_lt_of_pos _ (by decide)
  have h : v % 3 = 0 ∨ v % 3 = 1 ∨ v % 3 = 2 := by omega
  have a : (v + -1 + 1) % 3 = v % 3 := by omega
  have b : (v + 1) % 3 = (v%3+1)%3 := by omega
  have c : (v + (3*k+1) + 1) % 3 = (v%3+2)%3 := by omega
  have d : (v + -1) % 3 = (v%3+2)%3 := by omega
  have e : (v + (3*k+1)) % 3 = (v%3+1)%3 := by omega
  have f : (v + -1 - (3*k+1)) % 3 = (v%3+1)%3 := by omega
  have g : (v - (3*k+1)) % 3 = (v%3+2)%3 := by omega
  rcases h with h | h | h <;>
    simp [rawLiteral, pairList, digits, raw, a,b,c,d,e,f,g,h, List.flatMap, List.filter, List.map] <;> omega

theorem next_valid (k v j : Int) (hk : 1 ≤ k) (hv : valid k v)
    (hj : j ∈ next k v) : valid k j := by
  simp only [next, List.mem_filter, bne_iff_ne] at hj
  unfold valid at hv ⊢
  refine ⟨hj.2, ?_⟩
  have h0 : 0 ≤ v % 3 := Int.emod_nonneg _ (by decide)
  have h3 : v % 3 < 3 := Int.emod_lt_of_pos _ (by decide)
  have h : v % 3 = 0 ∨ v % 3 = 1 ∨ v % 3 = 2 := by omega
  rcases h with h | h | h <;>
    simp [raw,h] at hj <;> omega

theorem step_dichotomy (k v j : Int) (hj : j ∈ next k v) :
    (-1 ≤ 3*j-v ∧ 3*j-v ≤ 1) ∨ 3*j-v ≤ -(3*k+1) ∨ 3*k+1 ≤ 3*j-v := by
  simp only [next, List.mem_filter, bne_iff_ne] at hj
  have h0 : 0 ≤ v % 3 := Int.emod_nonneg _ (by decide)
  have h3 : v % 3 < 3 := Int.emod_lt_of_pos _ (by decide)
  have h : v % 3 = 0 ∨ v % 3 = 1 ∨ v % 3 = 2 := by omega
  rcases h with h | h | h <;> simp [raw,h] at hj <;> omega

theorem degree_bad (k v : Int) (hk : 1 ≤ k) (hb : bad v) : (next k v).length = 2 := by
  have a : ((k+1 : Int) != 0) = true := by simpa using (show k+1 ≠ 0 by omega)
  have b : ((-k : Int) != 0) = true := by simpa using (show -k ≠ 0 by omega)
  have c : ((-1+k+1 : Int) != 0) = true := by simpa using (show -1+k+1 ≠ 0 by omega)
  have d : ((-1-k : Int) != 0) = true := by simpa using (show -1-k ≠ 0 by omega)
  rcases hb with h | h <;> subst v <;> simp [next,raw,List.filter,a,b,c,d]

theorem degree_good (k v : Int) (hk : 1 ≤ k) (hv : valid k v)
    (hb : ¬bad v) : (next k v).length = 3 := by
  unfold valid at hv
  unfold bad at hb
  have h0 : 0 ≤ v % 3 := Int.emod_nonneg _ (by decide)
  have h3 : v % 3 < 3 := Int.emod_lt_of_pos _ (by decide)
  have h : v % 3 = 0 ∨ v % 3 = 1 ∨ v % 3 = 2 := by omega
  rcases h with h | h | h
  · have a : (v/3 != 0) = true := by simpa using (show v/3 ≠ 0 by omega)
    simp [next,raw,h,List.filter,a]
  · have a : (v/3 != 0) = true := by simpa using (show v/3 ≠ 0 by omega)
    have b : (v/3+k+1 != 0) = true := by simpa using (show v/3+k+1 ≠ 0 by omega)
    have c : (v/3-k != 0) = true := by simpa using (show v/3-k ≠ 0 by omega)
    simp [next,raw,h,List.filter,a,b,c]
  · have a : (v/3+1 != 0) = true := by simpa using (show v/3+1 ≠ 0 by omega)
    have b : (v/3+k+1 != 0) = true := by simpa using (show v/3+k+1 ≠ 0 by omega)
    have c : (v/3-k != 0) = true := by simpa using (show v/3-k ≠ 0 by omega)
    simp [next,raw,h,List.filter,a,b,c]

def radius : Nat → Int
  | 0 => 1
  | n+1 => 3*radius n+1

theorem radius_pos (n : Nat) : 0 < radius n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [radius]; omega

theorem radius_mono (a b : Nat) (h : a ≤ b) : radius a ≤ radius b := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    omega
  | succ b ih =>
    by_cases h' : a = b+1
    · subst a; omega
    · have h'' : a ≤ b := by omega
      have p := ih h''
      have q := radius_pos b
      simp only [radius]; omega

theorem radius_closed (n : Nat) : 2*radius n+1 = (3:Int)^(n+1) := by
  induction n with
  | zero => decide
  | succ n ih => simp only [radius, Int.pow_succ] at *; omega

-- Reachability counts paths of precisely n edges; multiplicities are retained in count below.
def reach (k : Int) : Nat → Int → Int → Prop
  | 0,v,w => v = w
  | n+1,v,w => ∃ j, j ∈ next k v ∧ reach k n j w

theorem short_backwards (k : Int) (n : Nat) (v w : Int) (hk : 1 ≤ k)
    (hv : valid k v) (hw : bad w) (hpath : reach k n v w)
    (hsmall : 3*radius n < (3*k+1)-(3*k+2)/2) :
    -radius n ≤ v ∧ v ≤ radius n := by
  induction n generalizing v with
  | zero =>
    change v = w at hpath
    subst v
    simp only [radius]
    unfold bad at hw
    omega
  | succ n ih =>
    rcases hpath with ⟨j,hj,hp⟩
    have hjv := next_valid k v j hk hv hj
    have hn := radius_pos n
    have hsn : 3*radius n < (3*k+1)-(3*k+2)/2 := by
      simp only [radius] at hsmall
      omega
    have hb := ih j hjv hp hsn
    have hd := step_dichotomy k v j hj
    unfold valid at hv
    simp only [radius] at hsmall ⊢
    omega

theorem no_short_return (k : Int) (n : Nat) (v w : Int) (hk : 1 ≤ k)
    (hv : valid k v) (hb : bad v) (hw : bad w)
    (hpath : reach k (n+1) v w)
    (hsmall : 3*radius n < (3*k+1)-(3*k+2)/2) : False := by
  rcases hpath with ⟨j,hj,hp⟩
  have hjv := next_valid k v j hk hv hj
  have hbound := short_backwards k n j w hk hjv hw hp hsmall
  have hd := step_dichotomy k v j hj
  unfold bad at hb
  unfold valid at hv hjv
  omega

def count (k : Int) : Nat → Int → Nat
  | 0,_ => 1
  | n+1,v => ((next k v).map (count k n)).sum

theorem sum_ge (f : Int → Nat) (xs : List Int) (b : Nat)
    (h : ∀ j ∈ xs, b ≤ f j) : xs.length*b ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons j xs ih =>
    have hj := h j (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.succ_mul]
    omega

theorem sum_eq (f : Int → Nat) (xs : List Int) (b : Nat)
    (h : ∀ j ∈ xs, f j = b) : (xs.map f).sum = xs.length*b := by
  induction xs with
  | nil => simp
  | cons j xs ih =>
    have hj := h j (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.succ_mul]
    omega

theorem clean_count (k : Int) (n : Nat) (v : Int) (hk : 1 ≤ k)
    (hv : valid k v)
    (hc : ∀ t < n, ∀ w, reach k t v w → ¬bad w) : count k n v = 3^n := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih =>
    have hgood := hc 0 (by omega) v (by rfl)
    have hdeg := degree_good k v hk hv hgood
    have hchild : ∀ j ∈ next k v, count k n j = 3^n := by
      intro j hj
      apply ih j (next_valid k v j hk hv hj)
      intro t ht w hw
      apply hc (t+1) (by omega) w
      exact ⟨j,hj,hw⟩
    simp only [count, Nat.pow_succ]
    rw [sum_eq _ _ _ hchild, hdeg, Nat.mul_comm]

theorem block_count (k : Int) (r : Nat) (v : Int) (hk : 1 ≤ k)
    (hv : valid k v)
    (hsep : ∀ t < r, 3*radius t < (3*k+1)-(3*k+2)/2) :
    2*3^r ≤ count k (r+1) v := by
  induction r generalizing v with
  | zero =>
    have hchildren : ∀ j ∈ next k v, count k 0 j = 1 := fun _ _ => rfl
    change 2 ≤ ((next k v).map (count k 0)).sum
    have hdeg : 2 ≤ (next k v).length := by
      by_cases hb : bad v
      · rw [degree_bad k v hk hb]; decide
      · rw [degree_good k v hk hv hb]; decide
    rw [sum_eq (count k 0) _ _ hchildren, Nat.mul_one]
    exact hdeg
  | succ r ih =>
    by_cases hb : bad v
    · have hchild : ∀ j ∈ next k v, count k (r+1) j = 3^(r+1) := by
        intro j hj
        apply clean_count k (r+1) j hk (next_valid k v j hk hv hj)
        intro t ht w hp hw
        exact no_short_return k t v w hk hv hb hw ⟨j,hj,hp⟩ (hsep t ht)
      change 2*3^(r+1) ≤ ((next k v).map (count k (r+1))).sum
      rw [sum_eq _ _ _ hchild, degree_bad k v hk hb]
      omega
    · have hchild : ∀ j ∈ next k v, 2*3^r ≤ count k (r+1) j := by
        intro j hj
        apply ih j (next_valid k v j hk hv hj)
        intro t ht
        exact hsep t (by omega)
      have hs := sum_ge (count k (r+1)) (next k v) (2*3^r) hchild
      rw [degree_good k v hk hv hb] at hs
      change 2*3^(r+1) ≤ ((next k v).map (count k (r+1))).sum
      rw [Nat.pow_succ]
      omega

-- A threshold formulation not depending on a real logarithm implementation.
theorem literal_block_bound (k : Int) (r : Nat) (v : Int) (hk : 1 ≤ k)
    (hv : valid k v) (hr : r = 0 ∨ 3*radius (r-1) < (3*k+1)-(3*k+2)/2) :
    2*3^r ≤ count k (r+1) v := by
  apply block_count k r v hk hv
  intro t ht
  rcases hr with hz | hs
  · omega
  · have hm := radius_mono t (r-1) (by omega)
    omega

#print axioms raw_literal
#print axioms next_valid
#print axioms step_dichotomy
#print axioms degree_bad
#print axioms degree_good
#print axioms radius_closed
#print axioms no_short_return
#print axioms clean_count
#print axioms block_count
#print axioms literal_block_bound

end DigitTileBlock9
