import Std

namespace WeightedDivisor86

/-- Weighted face and relative layer. The order function is deliberately an
    option: semigroup gaps are not order zero. -/
def Face (ord : Nat → Option Nat) (s v w j : Nat) : Prop :=
  v ≤ s ∧ ∃ q, ord (s-v) = some q ∧ j ≤ q+w

def Layer (ord : Nat → Option Nat) (s v w j : Nat) : Prop :=
  v ≤ s ∧ ∃ q, ord (s-v) = some q ∧ j = q+w

theorem relative_layer (ord : Nat → Option Nat) (s v w j : Nat) :
    Layer ord s v w j ↔ Face ord s v w j ∧ ¬ Face ord s v w (j+1) := by
  constructor
  · rintro ⟨hv,q,hq,hj⟩
    refine ⟨⟨hv,q,hq,by omega⟩,?_⟩
    rintro ⟨_,r,hr,hjr⟩
    rw [hq] at hr
    injection hr with h
    omega
  · rintro ⟨⟨hv,q,hq,hj⟩,hn⟩
    refine ⟨hv,q,hq,?_⟩
    by_cases h : j = q+w
    · exact h
    · exact False.elim (hn ⟨hv,q,hq,by omega⟩)

theorem remove_face (ord : Nat → Option Nat) (s v w g z j : Nat)
    (step : ∀ n q, ord n = some q → ∃ r, ord (n+g) = some r ∧ q+z ≤ r)
    (h : Face ord s (v+g) (w+z) j) : Face ord s v w j := by
  rcases h with ⟨hv,q,hq,hj⟩
  obtain ⟨r,hr,hqr⟩ := step _ _ hq
  refine ⟨by omega,r,?_,by omega⟩
  have he : s-v = (s-(v+g))+g := by omega
  rwa [he]

theorem weighted_boundary (ord : Nat → Option Nat) (s v w g z j q r : Nat)
    (hv : v+g ≤ s) (hr : ord (s-v) = some r)
    (hj : j = q+(w+z)) : Layer ord s v w j ↔ r = q+z := by
  constructor
  · rintro ⟨_,a,ha,he⟩
    rw [hr] at ha
    injection ha with hh
    omega
  · intro he
    exact ⟨by omega,r,hr,by omega⟩

theorem weighted_cone (ord : Nat → Option Nat) (s v w g z j : Nat)
    (hv : v+g ≤ s)
    (step : ∀ q, ord (s-v) = some q ↔ ∃ r,
       ord (s-(v+g)) = some r ∧ q = r+z) :
    Face ord s v w j ↔ Face ord s (v+g) (w+z) j := by
  constructor
  · rintro ⟨_,q,hq,hj⟩
    obtain ⟨r,hr,he⟩ := (step q).mp hq
    exact ⟨hv,r,hr,by omega⟩
  · rintro ⟨_,r,hr,hj⟩
    exact ⟨by omega,r+z,(step (r+z)).mpr ⟨r,hr,rfl⟩,by omega⟩

variable {V : Type}

/-- Literal weighted factorizations as lists of generator indices. -/
def value (g : V → Nat) (xs : List V) : Nat := (xs.map g).sum

def weight (w : V → Nat) (xs : List V) : Nat := (xs.map w).sum

theorem sum_ge (g w : V → Nat) (j s : Nat) (xs : List V)
    (h : ∀ x ∈ xs, s*w x ≤ j*g x) :
    s*weight w xs ≤ j*value g xs := by
  induction xs with
  | nil => simp [weight,value]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [weight,value,List.map_cons,List.sum_cons,Nat.mul_add] at *
    omega

theorem sum_lt (g w : V → Nat) (j s : Nat) (xs : List V)
    (hne : xs ≠ []) (h : ∀ x ∈ xs, j*g x < s*w x) :
    j*value g xs < s*weight w xs := by
  cases xs with
  | nil => exact False.elim (hne rfl)
  | cons a xs =>
    have ha := h a (by simp)
    have ht := sum_ge w g s j xs (fun x hx => Nat.le_of_lt (h x (by simp [hx])))
    simp only [weight,value,List.map_cons,List.sum_cons,Nat.mul_add] at *
    omega

theorem high_has_low (g w : V → Nat) (j s : Nat) (xs : List V)
    (hs : 0 < s) (hv : value g xs = s) (hw : j < weight w xs) :
    ∃ x ∈ xs, j*g x < s*w x := by
  classical
  apply Classical.byContradiction
  intro hn
  have h := sum_ge g w j s xs (fun x hx => Nat.le_of_not_gt (fun hl => hn ⟨x,hx,hl⟩))
  rw [hv,Nat.mul_comm j s] at h
  exact (Nat.not_lt_of_ge h) (Nat.mul_lt_mul_of_pos_left hw hs)

theorem exact_not_all_low (g w : V → Nat) (j s : Nat) (xs : List V)
    (hs : 0 < s) (hv : value g xs = s) (hw : weight w xs = j) :
    ¬ (∀ x ∈ xs, j*g x < s*w x) := by
  intro h
  have hne : xs ≠ [] := by
    intro he
    simp [he,value] at hv
    omega
  have hl := sum_lt g w j s xs hne h
  rw [hv,hw,Nat.mul_comm j s] at hl
  omega

/-- Every vertex cover of C5 contains one of the five triangles in the
    deletion of a vertex from the minimal RP2 triangulation. -/
theorem five_cycle_cover (a b c d e : Prop)
    (h1 : a ∨ b) (h2 : b ∨ c) (h3 : c ∨ d) (h4 : d ∨ e) (h5 : e ∨ a) :
    (a ∧ b ∧ d) ∨ (b ∧ c ∧ e) ∨ (c ∧ d ∧ a) ∨
    (d ∧ e ∧ b) ∨ (e ∧ a ∧ c) := by
  classical
  by_cases a <;> by_cases b <;> by_cases c <;> by_cases d <;> by_cases e <;> simp_all

def HighEdge (g w : Fin 5 → Nat) (s j : Nat) (a b : Fin 5) : Prop :=
  ∃ xs : List (Fin 5), (∀ x ∈ xs, x=a ∨ x=b) ∧ value g xs=s ∧ j<weight w xs

def ExactTriangle (g w : Fin 5 → Nat) (s j : Nat) (a b c : Fin 5) : Prop :=
  ∃ xs : List (Fin 5), (∀ x ∈ xs, x=a ∨ x=b ∨ x=c) ∧ value g xs=s ∧ weight w xs=j

theorem edge_low {g w : Fin 5 → Nat} {s j : Nat} {a b : Fin 5}
    (hs : 0<s) (h : HighEdge g w s j a b) : j*g a<s*w a ∨ j*g b<s*w b := by
  obtain ⟨xs,hm,hv,hw⟩ := h
  obtain ⟨x,hx,hl⟩ := high_has_low g w j s xs hs hv hw
  rcases hm x hx with rfl | rfl
  · exact Or.inl hl
  · exact Or.inr hl

theorem triangle_not_low {g w : Fin 5 → Nat} {s j : Nat} {a b c : Fin 5}
    (hs : 0<s) (h : ExactTriangle g w s j a b c) :
    ¬ (j*g a<s*w a ∧ j*g b<s*w b ∧ j*g c<s*w c) := by
  rintro ⟨ha,hb,hc⟩
  obtain ⟨xs,hm,hv,hw⟩ := h
  apply exact_not_all_low g w j s xs hs hv hw
  intro x hx
  rcases hm x hx with rfl | rfl | rfl
  · exact ha
  · exact hb
  · exact hc

/-- The arithmetic obstruction itself, using exact list semantics.
    No finite bound on generator values, target or weights is assumed. -/
theorem rp2_exclusion (g w : Fin 5 → Nat) (s j : Nat) (hs : 0<s)
    (e01 : HighEdge g w s j 0 1) (e12 : HighEdge g w s j 1 2)
    (e23 : HighEdge g w s j 2 3) (e34 : HighEdge g w s j 3 4)
    (e40 : HighEdge g w s j 4 0)
    (t013 : ExactTriangle g w s j 0 1 3)
    (t124 : ExactTriangle g w s j 1 2 4)
    (t230 : ExactTriangle g w s j 2 3 0)
    (t341 : ExactTriangle g w s j 3 4 1)
    (t402 : ExactTriangle g w s j 4 0 2) : False := by
  rcases five_cycle_cover _ _ _ _ _ (edge_low hs e01) (edge_low hs e12)
      (edge_low hs e23) (edge_low hs e34) (edge_low hs e40) with h | h | h | h | h
  · exact triangle_not_low hs t013 h
  · exact triangle_not_low hs t124 h
  · exact triangle_not_low hs t230 h
  · exact triangle_not_low hs t341 h
  · exact triangle_not_low hs t402 h

/-- One step of the defect telescoping identity; the rank-nullity
    equations are the hypotheses, not a purported formalization of LES. -/
theorem cancellation_step (dimA dimB rk death birth : Nat)
    (hA : dimA = rk+birth) (hB : dimB = rk+death) :
    dimB+birth = dimA+death := by omega

/-- The order definition for arbitrary (not bounded) factorizations. -/
def MaxWeight (g w : V → Nat) (n q : Nat) : Prop :=
  (∃ xs : List V, value g xs = n ∧ weight w xs = q) ∧
  ∀ ys : List V, value g ys = n → weight w ys ≤ q

theorem value_replicate (g : V → Nat) (p : V) (k : Nat) :
    value g (List.replicate k p) = k*g p := by
  induction k with
  | zero => simp [value]
  | succ k ih =>
    simp only [List.replicate_succ,value,List.map_cons,List.sum_cons,Nat.succ_mul] at *
    omega

theorem value_append (g : V → Nat) (xs ys : List V) :
    value g (xs++ys) = value g xs + value g ys := by
  simp [value,List.sum_append]

def deficit (g w : V → Nat) (p : V) (xs : List V) : Nat :=
  w p * value g xs - g p * weight w xs

/-- A minimal-deficit residue witness realizes every sufficiently large
    member of the residue with the exact maximum weight. -/
theorem best_residue_translate (g w : V → Nat) (p : V) (base : List V)
    (hp : 0<g p) (density : ∀ x, g p*w x ≤ w p*g x)
    (best : ∀ ys : List V, value g ys % g p = value g base % g p →
       deficit g w p base ≤ deficit g w p ys) (k : Nat) :
    MaxWeight g w (value g base+k*g p) (weight w base+k*w p) := by
  refine ⟨⟨base++List.replicate k p,?_,?_⟩,?_⟩
  · rw [value_append,value_replicate]
  · change value w (base++List.replicate k p) = value w base+k*w p
    rw [value_append,value_replicate]
  · intro ys hy
    have hr : value g ys % g p = value g base % g p := by
      rw [hy,Nat.add_mul_mod_self_right]
    have hb := best ys hr
    have hbase := sum_ge g w (w p) (g p) base (fun x _ => density x)
    have hys := sum_ge g w (w p) (g p) ys (fun x _ => density x)
    unfold deficit at hb
    have he : w p * value g ys = w p * value g base + g p*(k*w p) := by
      rw [hy,Nat.mul_add]
      have ht : w p*(k*g p) = g p*(k*w p) := by
        simp [Nat.mul_comm,Nat.mul_left_comm]
      rw [ht]
    apply Nat.le_of_mul_le_mul_left (c := g p) _ hp
    rw [Nat.mul_add]
    omega

/-- Two natural values in the same residue, ordered, differ by a
    nonnegative multiple of the modulus. -/
theorem same_residue_translate (a x y : Nat) (_ha : 0<a) (hxy : x≤y)
    (hr : x%a=y%a) : ∃ k : Nat, y=x+k*a := by
  have hd : x/a ≤ y/a := Nat.div_le_div_right hxy
  refine ⟨y/a-x/a,?_⟩
  have hx := Nat.mod_add_div x a
  have hy := Nat.mod_add_div y a
  rw [←Nat.mul_comm a (y/a-x/a),Nat.mul_sub_left_distrib]
  have hm := Nat.mul_le_mul_left a hd
  omega

/-- At the first value attaining the minimal deficit, no preceding
    factorization can give the same order after adding the pivot. -/
theorem first_residue_no_predecessor (g w : V → Nat) (p : V) (base : List V)
    (hp : 0<g p)
    (first : ∀ ys : List V, value g ys % g p = value g base % g p →
       deficit g w p ys ≤ deficit g w p base → value g base ≤ value g ys) :
    ¬ ∃ ys : List V, value g ys+g p=value g base ∧
       weight w ys+w p=weight w base := by
  rintro ⟨ys,hv,hw⟩
  have hr : value g ys % g p = value g base % g p := by
    rw [←hv]
    have hh := Nat.add_mul_mod_self_right (value g ys) 1 (g p)
    simpa using hh.symm
  have he : deficit g w p ys = deficit g w p base := by
    unfold deficit
    rw [←hv,←hw,Nat.mul_add,Nat.mul_add,Nat.mul_comm (w p) (g p)]
    omega
  have hf := first ys hr (Nat.le_of_eq he)
  omega

end WeightedDivisor86

#print axioms WeightedDivisor86.relative_layer
#print axioms WeightedDivisor86.remove_face
#print axioms WeightedDivisor86.weighted_boundary
#print axioms WeightedDivisor86.weighted_cone
#print axioms WeightedDivisor86.sum_ge
#print axioms WeightedDivisor86.sum_lt
#print axioms WeightedDivisor86.high_has_low
#print axioms WeightedDivisor86.exact_not_all_low
#print axioms WeightedDivisor86.five_cycle_cover
#print axioms WeightedDivisor86.rp2_exclusion
#print axioms WeightedDivisor86.cancellation_step

#print axioms WeightedDivisor86.best_residue_translate
#print axioms WeightedDivisor86.same_residue_translate
#print axioms WeightedDivisor86.first_residue_no_predecessor
