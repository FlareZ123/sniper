import Std

/-! Independent graph-metric and matrix core for the bipartite P15 middle-order
    certificate. No `sorry`, `native_decide`, or user axioms. The finite C++
    dynamic program and graph-path enumerations are separate proof obligations. -/
namespace Geo57

structure Metric (V : Type) where
  d : V → V → Nat
  self : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  tri : ∀ x y z, d x z ≤ d x y + d y z

structure Geod {V : Type} (M : Metric V) where
  v : Nat → V
  len : Nat
  unit : ∀ i, i < len → M.d (v i) (v (i+1)) = 1
  shortest : M.d (v 0) (v len) = len

variable {V : Type} {M : Metric V}

theorem subdist_le (p : Geod M) (i k : Nat) (h : i+k ≤ p.len) :
    M.d (p.v i) (p.v (i+k)) ≤ k := by
  induction k with
  | zero => simp [M.self]
  | succ k ih =>
    have h₀ : i+k ≤ p.len := by omega
    have h₁ := ih h₀
    have h₂ := p.unit (i+k) (by omega)
    have h₃ := M.tri (p.v i) (p.v (i+k)) (p.v (i+k+1))
    rw [h₂] at h₃
    simp only [Nat.add_assoc] at h₃ h₂ ⊢
    omega

theorem subdist_eq (p : Geod M) {i j : Nat} (hij : i ≤ j) (hj : j ≤ p.len) :
    M.d (p.v i) (p.v j) = j-i := by
  have h₁ := subdist_le p 0 i (by omega)
  have h₂ := subdist_le p i (j-i) (by omega)
  have h₃ := subdist_le p j (p.len-j) (by omega)
  simp only [Nat.zero_add] at h₁
  have e₂ : i+(j-i)=j := by omega
  have e₃ : j+(p.len-j)=p.len := by omega
  rw [e₂] at h₂
  rw [e₃] at h₃
  have h₄ := M.tri (p.v 0) (p.v i) (p.v p.len)
  have h₅ := M.tri (p.v i) (p.v j) (p.v p.len)
  rw [p.shortest] at h₄
  omega

-- A color is encoded by its residue modulo 2. A genuine graph metric has
-- geodesics between every pair; each edge flips color in a bipartite graph.
structure BipMetric (V : Type) extends Metric V where
  color : V → Nat
  small : ∀ x, color x < 2
  flip : ∀ x y, d x y = 1 → color x ≠ color y
  existsGeo : ∀ x y, ∃ p : Geod toMetric, p.v 0 = x ∧ p.v p.len = y

theorem colorAlong (B : BipMetric V) (p : Geod B.toMetric) (i : Nat)
    (hi : i ≤ p.len) : B.color (p.v i) = (B.color (p.v 0)+i)%2 := by
  induction i with
  | zero => have h := B.small (p.v 0); omega
  | succ i ih =>
    have h₁ := ih (by omega)
    have h₂ := B.flip (p.v i) (p.v (i+1)) (p.unit i (by omega))
    have h₃ := B.small (p.v i)
    have h₄ := B.small (p.v (i+1))
    omega

theorem colorDistance (B : BipMetric V) (x y : V) :
    B.color y = (B.color x+B.d x y)%2 := by
  obtain ⟨p,hx,hy⟩ := B.existsGeo x y
  have h := colorAlong B p p.len (by omega)
  have hlen := p.shortest
  rw [hx,hy] at h hlen
  rw [← hlen] at h
  exact h

theorem layerStep (B : BipMetric V) (root x y : V) (h : B.d x y = 1) :
    B.d root x+1=B.d root y ∨ B.d root y+1=B.d root x := by
  have h₁ := B.tri root x y
  have h₂ := B.tri root y x
  have h₃ := B.symm y x
  have hx := colorDistance B root x
  have hy := colorDistance B root y
  have hn := B.flip x y h
  omega

-- Actual shortest traces cannot visit a good BFS boundary three times.
theorem goodBoundary_three_impossible (B : BipMetric V) (p : Geod B.toMetric)
    (root : V) (t i j k : Nat) (hij : i < j) (hjk : j < k) (hk : k ≤ p.len)
    (hi : B.d root (p.v i)=t) (hj : B.d root (p.v j)=t)
    (hkt : B.d root (p.v k)=t)
    (good : B.d (p.v i) (p.v k) ≤ 2) : False := by
  have h₁ := subdist_eq p (i:=i) (j:=k) (by omega) hk
  have h₂ := layerStep B root (p.v i) (p.v (i+1)) (p.unit i (by omega))
  have h₃ := layerStep B root (p.v j) (p.v (j+1)) (p.unit j (by omega))
  have h₄ : j ≠ i+1 := by
    intro e; rw [← e,hj,hi] at h₂; omega
  have h₅ : k ≠ j+1 := by
    intro e; rw [← e,hkt,hj] at h₃; omega
  omega

theorem completeBoundary_no_long_cross (p : Geod M) {i j : Nat}
    (hij : i < j) (hj : j ≤ p.len) (edge : M.d (p.v i) (p.v j)=1) : j=i+1 := by
  have h := subdist_eq p (by omega : i ≤ j) hj
  omega

theorem throughRoot_arm_region (p : Geod M) {i r : Nat} (hi : i+1 ≤ r)
    (hr : r+1 ≤ p.len) :
    M.d (p.v i) (p.v (r+1)) = M.d (p.v i) (p.v (r-1))+2 := by
  have h₁ := subdist_eq p (i:=i) (j:=r+1) (by omega) hr
  have h₂ := subdist_eq p (i:=i) (j:=r-1) (by omega) (by omega)
  omega

theorem commonSecond_forbidden (p : Geod M) {r : Nat} (hr : 2 ≤ r)
    (hend : r+1 ≤ p.len) : M.d (p.v (r-2)) (p.v (r+1)) ≠ 1 := by
  have h := subdist_eq p (i:=r-2) (j:=r+1) (by omega) hend
  omega

-- The literal weighted Boolean-column model used by the affine DP.
def dot : List Nat → List Bool → Nat
  | w::ws, b::bs => (if b then w else 0)+dot ws bs
  | _, _ => 0

def disjoint : List Bool → List Bool → Prop
  | a::as, b::bs => (a=false ∨ b=false) ∧ disjoint as bs
  | _, _ => True

def omits (m : Nat) : List Nat → List Bool → Prop
  | w::ws, b::bs => (b=false ∧ m≤w) ∨ omits m ws bs
  | _, _ => False

def contains (m : Nat) : List Nat → List Bool → Prop
  | w::ws, b::bs => (b=true ∧ m≤w) ∨ contains m ws bs
  | _, _ => False

theorem dot_le (w : List Nat) (b : List Bool) : dot w b ≤ w.sum := by
  induction w generalizing b with
  | nil => simp [dot]
  | cons x xs ih =>
    cases b with
    | nil => simp [dot]
    | cons h t => cases h <;> simp [dot,List.sum_cons] <;> have := ih t <;> omega

theorem dot_disjoint_le (w : List Nat) (a b : List Bool) (h : disjoint a b) :
    dot w a + dot w b ≤ w.sum := by
  induction w generalizing a b with
  | nil => simp [dot]
  | cons x xs ih =>
    cases a with
    | nil => simp [dot]; exact dot_le (x::xs) b
    | cons a as =>
      cases b with
      | nil => simp [dot]; exact dot_le (x::xs) (a::as)
      | cons b bs =>
        simp [disjoint] at h
        have q := ih as bs h.2
        cases a <;> cases b <;> simp [dot,List.sum_cons] at ⊢ <;> simp at h <;> omega

theorem dot_omit (m : Nat) (w : List Nat) (a : List Bool) (h : omits m w a) :
    dot w a+m ≤ w.sum := by
  induction w generalizing a with
  | nil => simp [omits] at h
  | cons x xs ih =>
    cases a with
    | nil => simp [omits] at h
    | cons b bs =>
      simp only [omits] at h
      rcases h with h | h
      · have q := dot_le xs bs
        simp [dot,h.1,List.sum_cons]; omega
      · have q := ih bs h
        cases b <;> simp [dot,List.sum_cons] <;> omega

theorem dot_contains (m : Nat) (w : List Nat) (a : List Bool) (h : contains m w a) :
    m ≤ dot w a := by
  induction w generalizing a with
  | nil => simp [contains] at h
  | cons x xs ih =>
    cases a with
    | nil => simp [contains] at h
    | cons b bs =>
      simp only [contains] at h
      rcases h with h | h
      · simp [dot,h.1]; omega
      · have q := ih bs h
        cases b <;> simp [dot] <;> omega

theorem sum_le_mul (xs : List Nat) (m : Nat) (h : ∀ x ∈ xs, x≤m) :
    xs.sum≤xs.length*m := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have q := h x (by simp)
    have q' := ih (by intro y hy; exact h y (by simp [hy]))
    simp [List.sum_cons,Nat.succ_mul]; omega

-- Two disjoint columns, all nonempty and every input weight at least m.
-- The chosen minimum output is represented by t; no claim about its index.
theorem column_transition (S m x y t : Nat) (rest : List Nat)
    (hp : x+y≤S) (hr : ∀ z ∈ rest, z≤S) (ht : m≤t) :
    x+y+rest.sum ≤ (rest.length+1)*S ∧
    x+y+rest.sum-t ≤ rest.length*S+(S-m) := by
  have h := sum_le_mul rest S hr
  constructor
  · rw [Nat.add_mul]; simp; omega
  · by_cases hm : m≤S
    · omega
    · omega

-- Both row and column failures: each output is at most T, and two sum ≤ S.
theorem both_transition (S T x y : Nat) (rest : List Nat)
    (hp : x+y≤S) (hr : ∀ z ∈ rest, z≤T) :
    x+y+rest.sum≤S+rest.length*T := by
  have h := sum_le_mul rest T hr; omega

-- If a minimum output is removed, each remaining output is still ≤ T.
theorem residual_transition (T : Nat) (remaining : List Nat)
    (h : ∀ z ∈ remaining, z≤T) : remaining.sum≤remaining.length*T :=
  sum_le_mul remaining T h

-- Complete-cut monotonic substitution (cross-multiplied, no truncated
-- subtraction). A and B here are actual upper arm caps.
theorem twin_monotone (a b A B r s : Nat) (ha : a≤A) (hb : b≤B)
    (hr : r≤b) (hs : s≤a) :
    a*b+r*A+s*B ≤ A*B+r*a+s*b := by
  obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨v, rfl⟩ := Nat.exists_eq_add_of_le hb
  have h₁ := Nat.mul_le_mul_right u hr
  have h₂ := Nat.mul_le_mul_right v hs
  simp only [Nat.add_mul,Nat.mul_add]
  rw [Nat.mul_comm b u] at h₁
  omega

-- Pareto pruning: strict domination strictly decreases the complete-cut
-- objective since the opposite arm count is positive.
theorem pareto_strict (a h A H b : Nat) (ha : a≤A) (hh : h≤H)
    (hb : 0<b) (strict : a<A ∨ h<H) : a*b+h<A*b+H := by
  rcases strict with q | q
  · have := Nat.mul_lt_mul_of_pos_right q hb; omega
  · have := Nat.mul_le_mul_right b ha; omega

-- A scalar form of the exact root double-counting identity R+n=2g.
theorem root_feedback (n D R g K : Nat) (h : R+n=2*g) (cap : R≤n*D)
    (strict : n*D+n<2*K) : g<K := by omega

-- Distinguishes the formal extremal conclusion (including uniqueness) from
-- just an upper bound. `iso` is the canonical-isomorphism predicate.
theorem classification {G : Type} (g : G → Nat) (iso : G → Prop) (K : Nat)
    (attain : ∀ H, iso H → g H=K) (exclude : ∀ H, ¬ iso H → g H<K) :
    ∀ H, g H≤K ∧ (g H=K ↔ iso H) := by
  intro H
  by_cases h : iso H
  · have e := attain H h; simp [e,h]
  · have e := exclude H h; exact ⟨by omega, by simp [h,show g H≠K by omega]⟩

#print axioms subdist_eq
#print axioms colorDistance
#print axioms layerStep
#print axioms goodBoundary_three_impossible
#print axioms completeBoundary_no_long_cross
#print axioms throughRoot_arm_region
#print axioms commonSecond_forbidden
#print axioms dot_disjoint_le
#print axioms dot_omit
#print axioms dot_contains
#print axioms column_transition
#print axioms both_transition
#print axioms residual_transition
#print axioms twin_monotone
#print axioms pareto_strict
#print axioms root_feedback
#print axioms classification
end Geo57
