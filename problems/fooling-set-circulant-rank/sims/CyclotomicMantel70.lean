import Std

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

namespace CyclotomicMantel70

variable {V : Type} [DecidableEq V]

def degree (adj : V → V → Bool) (v : V) : List V → Nat
  | [] => 0
  | w :: ws => (if adj v w then 1 else 0) + degree adj v ws

def edges (adj : V → V → Bool) : List V → Nat
  | [] => 0
  | v :: vs => degree adj v vs + edges adj vs

 theorem degree_perm (adj : V → V → Bool) (v : V) {xs ys : List V}
    (h : xs.Perm ys) : degree adj v xs = degree adj v ys := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [degree, ih]
  | swap x y l => simp [degree]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

 theorem edges_perm (adj : V → V → Bool) (sym : ∀ x y, adj x y = adj y x)
    {xs ys : List V} (h : xs.Perm ys) : edges adj xs = edges adj ys := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [edges, degree_perm adj x h, ih]
  | swap x y l =>
    simp only [edges, degree]
    rw [sym x y]
    omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

 theorem degree_bound (adj : V → V → Bool) (u v : V)
    (sym : ∀ x y, adj x y = adj y x)
    (triangleFree : ∀ x y z, adj x y = true → adj y z = true → adj z x = true → False)
    (huv : adj u v = true) (xs : List V) :
    degree adj u xs + degree adj v xs ≤ xs.length := by
  induction xs with
  | nil => simp [degree]
  | cons w ws ih =>
    cases hu : adj u w <;> cases hv : adj v w
    · simp [degree, hu, hv]; omega
    · simp [degree, hu, hv]; omega
    · simp [degree, hu, hv]; omega
    · exact False.elim (triangleFree u v w huv hv (by rw [sym w u, hu]))

 theorem degree_eq_zero_or_neighbor (adj : V → V → Bool) (v : V) (xs : List V) :
    degree adj v xs = 0 ∨ ∃ w ∈ xs, adj v w = true := by
  induction xs with
  | nil => exact Or.inl rfl
  | cons w ws ih =>
    cases h : adj v w
    · rcases ih with h₀ | ⟨z, hz, haz⟩
      · exact Or.inl (by simp [degree, h, h₀])
      · exact Or.inr ⟨z, by simp [hz], haz⟩
    · exact Or.inr ⟨w, by simp, h⟩

-- Lists may repeat vertices: copies of one vertex have no edges to each other.
 theorem mantel (adj : V → V → Bool)
    (sym : ∀ x y, adj x y = adj y x)
    (triangleFree : ∀ x y z, adj x y = true → adj y z = true → adj z x = true → False)
    (xs : List V) : 4 * edges adj xs ≤ xs.length * xs.length := by
  cases xs with
  | nil => simp [edges]
  | cons v vs =>
    rcases degree_eq_zero_or_neighbor adj v vs with h | ⟨w, hw, hvw⟩
    · have ih := mantel adj sym triangleFree vs
      simp only [edges, h, Nat.zero_add, List.length_cons]
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega
    · let rest := vs.erase w
      have hp : vs.Perm (w :: rest) := List.perm_cons_erase hw
      have hlen : vs.length = rest.length + 1 := by
        simpa using hp.length_eq
      have he := edges_perm adj sym (hp.cons v)
      have hb := degree_bound adj v w sym triangleFree hvw rest
      have ih := mantel adj sym triangleFree rest
      rw [he]
      simp only [edges, degree, hvw, ite_true, List.length_cons, hlen]
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega
termination_by xs.length
 decreasing_by
  · simp
  · have hh := hp.length_eq
    simp at hh ⊢
    dsimp [rest] at hh
    omega

-- Integer vertex weights, implemented as a literal graph blow-up.
 def weightSum (weight : V → Nat) : List V → Nat
  | [] => 0
  | v :: vs => weight v + weightSum weight vs

 def weightedDegree (adj : V → V → Bool) (weight : V → Nat) (v : V) : List V → Nat
  | [] => 0
  | w :: ws => (if adj v w then weight w else 0) + weightedDegree adj weight v ws

 def weightedEdges (adj : V → V → Bool) (weight : V → Nat) : List V → Nat
  | [] => 0
  | v :: vs => weight v * weightedDegree adj weight v vs + weightedEdges adj weight vs

 def blowup (weight : V → Nat) : List V → List V
  | [] => []
  | v :: vs => List.replicate (weight v) v ++ blowup weight vs

 theorem length_blowup (weight : V → Nat) (xs : List V) :
    (blowup weight xs).length = weightSum weight xs := by
  induction xs with
  | nil => rfl
  | cons v vs ih => simp [blowup, weightSum, ih]

 theorem degree_replicate_prefix (adj : V → V → Bool) (v w : V) (k : Nat) (xs : List V) :
    degree adj v (List.replicate k w ++ xs) = (if adj v w then k else 0) + degree adj v xs := by
  induction k with
  | zero => simp [degree]
  | succ k ih =>
    rw [List.replicate_succ, List.cons_append, degree, ih]
    cases h : adj v w <;> simp [h] <;> omega

 theorem degree_blowup (adj : V → V → Bool) (weight : V → Nat) (v : V) (xs : List V) :
    degree adj v (blowup weight xs) = weightedDegree adj weight v xs := by
  induction xs with
  | nil => rfl
  | cons w ws ih => simp [blowup, weightedDegree, degree_replicate_prefix, ih]

 theorem edges_replicate_prefix (adj : V → V → Bool) (irr : ∀ v, adj v v = false)
    (v : V) (k : Nat) (xs : List V) :
    edges adj (List.replicate k v ++ xs) = k * degree adj v xs + edges adj xs := by
  induction k with
  | zero => simp [edges]
  | succ k ih =>
    rw [List.replicate_succ, List.cons_append, edges, degree_replicate_prefix, ih, irr v]
    simp [Nat.succ_mul]
    omega

 theorem edges_blowup (adj : V → V → Bool) (irr : ∀ v, adj v v = false)
    (weight : V → Nat) (xs : List V) :
    edges adj (blowup weight xs) = weightedEdges adj weight xs := by
  induction xs with
  | nil => rfl
  | cons v vs ih => simp [blowup, weightedEdges, edges_replicate_prefix adj irr, degree_blowup, ih]

 theorem weighted_mantel (adj : V → V → Bool) (irr : ∀ v, adj v v = false)
    (sym : ∀ x y, adj x y = adj y x)
    (triangleFree : ∀ x y z, adj x y = true → adj y z = true → adj z x = true → False)
    (weight : V → Nat) (xs : List V) :
    4 * weightedEdges adj weight xs ≤ weightSum weight xs * weightSum weight xs := by
  have h := mantel adj sym triangleFree (blowup weight xs)
  rw [edges_blowup adj irr, length_blowup] at h
  exact h

-- Prime-by-prime inequality behind lcm(d,e)lcm(e,f)lcm(f,d) <= n*d*e*f.
 theorem valuation_triangle (a b c N : Nat) (ha : a ≤ N) (hb : b ≤ N) (hc : c ≤ N) :
    max a b + max b c + max c a ≤ N + a + b + c := by
  simp only [Nat.max_def]
  split <;> split <;> split <;> omega

-- The strict arithmetic obstruction to three large-conductor edges.
 theorem conductor_triangle_impossible (A x y z : Nat) (hA : 0 < A)
    (hx : x ≤ 2*A) (hy : y ≤ 2*A) (hz : z ≤ 2*A)
    (hbig : 27*(A*A*A) ≤ x*y*z) : False := by
  have hxy := Nat.mul_le_mul hx hy
  have hxyz := Nat.mul_le_mul hxy hz
  have hpos : 0 < A*A*A := Nat.mul_pos (Nat.mul_pos hA hA) hA
  have h8 : (2*A)*(2*A)*(2*A) = 8*(A*A*A) := by
    ac_rfl
  rw [h8] at hxyz
  omega

-- Local algebra for the exact additive-separable classification over integers.
 theorem additive_cross_orientation (a b : Int)
    (h : (a+b-1)*(-1) = 0) (hcross : (a-1)*(b-1) = 0) :
    (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) := by
  have hsum : a+b=1 := by omega
  rcases Int.mul_eq_zero.mp hcross with h₁ | h₂
  · right; omega
  · left; omega

#print axioms weighted_mantel
#print axioms valuation_triangle
#print axioms conductor_triangle_impossible
#print axioms additive_cross_orientation

end CyclotomicMantel70
