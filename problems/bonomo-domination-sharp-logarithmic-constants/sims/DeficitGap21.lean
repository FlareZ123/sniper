import Std
namespace DeficitGap21

-- The literal bipartite graph: columns, one hub, and one vertex per row.
abbrev V (m n : Nat) := Sum (Fin m) (Option (Fin n))

def Adj {m n : Nat} (inc : Fin n → Fin m → Bool) : V m n → V m n → Bool
  | .inl _, .inr none => true
  | .inr none, .inl _ => true
  | .inl c, .inr (some e) => inc e c
  | .inr (some e), .inl c => inc e c
  | _, _ => false

theorem adj_symm {m n} (inc : Fin n → Fin m → Bool) (u v : V m n) :
    Adj inc u v = Adj inc v u := by
  cases u with
  | inl c => cases v with
    | inl d => rfl
    | inr e => cases e <;> rfl
  | inr e => cases e <;> cases v with
    | inl c => rfl
    | inr d => cases d <;> rfl

theorem adj_loopless {m n} (inc : Fin n → Fin m → Bool) (v : V m n) :
    Adj inc v v = false := by
  cases v with
  | inl c => rfl
  | inr e => cases e <;> rfl

def colWeight {m : Nat} (x : Fin m → Nat) : Nat :=
  ((List.finRange m).map x).sum

def rowMass {m n : Nat} (inc : Fin n → Fin m → Bool) (x : Fin m → Nat)
    (e : Fin n) : Nat :=
  ((List.finRange m).map (fun c => if inc e c then x c else 0)).sum

def openMass {m n : Nat} (inc : Fin n → Fin m → Bool) (f : V m n → Nat) : V m n → Nat
  | .inl c => f (.inr none) +
      ((List.finRange n).map (fun e => if inc e c then f (.inr (some e)) else 0)).sum
  | .inr none => colWeight (fun c => f (.inl c))
  | .inr (some e) => rowMass inc (fun c => f (.inl c)) e

def vertices (m n : Nat) : List (V m n) :=
  (List.finRange m).map Sum.inl ++
    [.inr none] ++ (List.finRange n).map (fun e => .inr (some e))

@[simp] theorem sum_zero_map {α : Type} (l : List α) :
    (l.map (fun _ => (0 : Nat))).sum = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

theorem openMass_semantics {m n} (inc : Fin n → Fin m → Bool) (f : V m n → Nat) (v : V m n) :
    openMass inc f v = ((vertices m n).map (fun u => if Adj inc v u then f u else 0)).sum := by
  cases v with
  | inl c => simp [openMass,vertices,Adj,List.map_map,Function.comp_def] <;> rfl
  | inr e => cases e with
    | none => simp [openMass,vertices,Adj,colWeight,List.map_map,Function.comp_def]
    | some e => simp [openMass,vertices,Adj,rowMass,List.map_map,Function.comp_def] <;> rfl

def weight {m n : Nat} (f : V m n → Nat) : Nat :=
  colWeight (fun c => f (.inl c)) + f (.inr none) +
    ((List.finRange n).map (fun e => f (.inr (some e)))).sum

def Weak {m n : Nat} (inc : Fin n → Fin m → Bool) (k : Nat) (f : V m n → Nat) : Prop :=
  ∀ v, f v = 0 → k ≤ openMass inc f v

def Closed {m n : Nat} (inc : Fin n → Fin m → Bool) (k : Nat) (f : V m n → Nat) : Prop :=
  ∀ v, k ≤ f v + openMass inc f v

def Total {m n : Nat} (inc : Fin n → Fin m → Bool) (k : Nat) (f : V m n → Nat) : Prop :=
  ∀ v, k ≤ openMass inc f v

def deficient {m n : Nat} (inc : Fin n → Fin m → Bool) (k : Nat) (x : Fin m → Nat) : List (Fin n) :=
  (List.finRange n).filter (fun e => decide (rowMass inc x e < k))

theorem deficient_mem {m n} (inc : Fin n → Fin m → Bool) (k : Nat) (x : Fin m → Nat) (e : Fin n) :
    e ∈ deficient inc k x ↔ rowMass inc x e < k := by simp [deficient]

theorem count_le_weight {α : Type} (l : List α) (p : α → Bool) (a : α → Nat)
    (h : ∀ e ∈ l, p e = true → 0 < a e) : (l.filter p).length ≤ (l.map a).sum := by
  induction l with
  | nil => simp
  | cons e l ih =>
    have ht := ih (fun d hd => h d (by simp [hd]))
    by_cases he : p e = true
    · have hp := h e (by simp) he
      simp [he]
      omega
    · simp [he]
      omega

theorem deficit_requires_weight {m n} (inc : Fin n → Fin m → Bool) (k : Nat) (f : V m n → Nat)
    (hf : Weak inc k f ∨ Closed inc k f ∨ Total inc k f) :
    (deficient inc k (fun c => f (.inl c))).length ≤
      ((List.finRange n).map (fun e => f (.inr (some e)))).sum := by
  apply count_le_weight
  intro e _ he
  have hd : rowMass inc (fun c => f (.inl c)) e < k := of_decide_eq_true he
  have hmass : openMass inc f (.inr (some e)) < k := hd
  rcases hf with hw | hc | ht
  · by_cases hz : f (.inr (some e)) = 0
    · have hh := hw (.inr (some e)) hz
      omega
    · omega
  · have hh := hc (.inr (some e))
    omega
  · have hh := ht (.inr (some e))
    omega

-- This is the deterministic transfer from the random incidence property,
-- not a statement assuming the desired graph optimum.
theorem common_integer_lower {m n} (inc : Fin n → Fin m → Bool) (k W : Nat)
    (hbad : ∀ x : Fin m → Nat, (∀ c, x c ≤ k) → colWeight x ≤ W →
       W < (deficient inc k x).length)
    (f : V m n → Nat) (hcap : ∀ v, f v ≤ k)
    (hf : Weak inc k f ∨ Closed inc k f ∨ Total inc k f) :
    W < weight f := by
  by_cases hn : weight f ≤ W
  · have hcol : colWeight (fun c => f (.inl c)) ≤ W := by
      unfold weight at hn
      omega
    have h := hbad (fun c => f (.inl c)) (fun c => hcap (.inl c)) hcol
    have hrow := deficit_requires_weight inc k f hf
    unfold weight at hn
    omega
  · omega

-- Exact fractional witness after multiplying every label by denominator r.
def scaledWitness {m n : Nat} (k r : Nat) : V m n → Nat
  | .inl _ => k
  | .inr none => k*r
  | .inr (some _) => 0

def rowDegree {m n : Nat} (inc : Fin n → Fin m → Bool) (e : Fin n) : Nat :=
  ((List.finRange m).filter (inc e)).length

theorem weighted_indicator_sum {α : Type} (l : List α) (p : α → Bool) (k : Nat) :
    (l.map (fun x => if p x then k else 0)).sum = k*(l.filter p).length := by
  induction l with
  | nil => simp
  | cons x l ih => cases h : p x <;> simp [h,ih,Nat.mul_add] <;> omega

theorem sum_const {α : Type} (l : List α) (k : Nat) :
    (l.map (fun _ => k)).sum = k*l.length := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih,Nat.mul_add]; omega

theorem scaled_total_feasible {m n} (inc : Fin n → Fin m → Bool) (k r : Nat)
    (hr : r ≤ m) (hdeg : ∀ e, rowDegree inc e = r) :
    ∀ v : V m n, k*r ≤ openMass inc (scaledWitness k r) v := by
  intro v
  cases v with
  | inl c => simp [openMass,scaledWitness]
  | inr a => cases a with
    | none =>
      simp only [openMass,colWeight,scaledWitness,sum_const,List.length_finRange]
      exact Nat.mul_le_mul_left k hr
    | some e =>
      simp only [openMass,rowMass,scaledWitness,weighted_indicator_sum]
      exact Nat.le_of_eq (congrArg (fun z => k*z) (hdeg e).symm)

theorem scaled_weight {m n : Nat} (k r : Nat) :
    weight (scaledWitness (m:=m) (n:=n) k r) = k*m + k*r := by
  simp [weight,colWeight,scaledWitness,sum_const]

-- If t labels equal one and s labels are positive, every other positive
-- label is at least two; hence 2s <= weight+t.
theorem repeated_support (l : List Nat) :
    2*(l.filter (fun a => decide (0<a))).length ≤ l.sum +
      (l.filter (fun a => decide (a=1))).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    by_cases h0 : a = 0
    · simp [h0,ih]
    · by_cases h1 : a = 1
      · simp [h1]; omega
      · have ha : 2 ≤ a := by omega
        simp [show 0<a by omega,h1]
        omega

theorem sparse_support_regime (w s t : Nat) (h : 2*s ≤ w+t) (ht : 2*t ≤ w) : 4*s ≤ 3*w := by omega

-- Hybrid integer row k*f(v)+t*openMass(v) >= k*t, 1<=t<=k.
def Hybrid {m n : Nat} (inc : Fin n → Fin m → Bool) (k t : Nat) (f : V m n → Nat) : Prop :=
  ∀ v, k*t ≤ k*f v + t*openMass inc f v

theorem hybrid_implies_weak {m n} (inc : Fin n → Fin m → Bool) (k t : Nat)
    (ht : 0 < t) (f : V m n → Nat) (hf : Hybrid inc k t f) : Weak inc k f := by
  intro v hv
  have h := hf v
  rw [hv, Nat.mul_zero, Nat.zero_add, Nat.mul_comm k t] at h
  exact Nat.le_of_mul_le_mul_left h ht

theorem scaled_cap {m n : Nat} (k r : Nat) (hr : 0 < r) (v : V m n) :
    scaledWitness (m:=m) (n:=n) k r v ≤ k*r := by
  cases v with
  | inl c =>
    exact Nat.le_mul_of_pos_right k hr
  | inr e => cases e <;> simp [scaledWitness]

theorem hybrid_fractional_witness {m n} (inc : Fin n → Fin m → Bool) (k t r : Nat)
    (hr : r ≤ m) (hdeg : ∀ e, rowDegree inc e = r) :
    ∀ v : V m n, k*t*r ≤ k*scaledWitness k r v + t*openMass inc (scaledWitness k r) v := by
  intro v
  have h := Nat.mul_le_mul_left t (scaled_total_feasible inc k r hr hdeg v)
  have he : k*t*r = t*(k*r) := by ac_rfl
  rw [he]
  omega

#print axioms adj_symm
#print axioms adj_loopless
#print axioms openMass_semantics
#print axioms deficit_requires_weight
#print axioms common_integer_lower
#print axioms scaled_total_feasible
#print axioms scaled_weight
#print axioms repeated_support
#print axioms sparse_support_regime
#print axioms hybrid_implies_weak
#print axioms scaled_cap
#print axioms hybrid_fractional_witness
end DeficitGap21
