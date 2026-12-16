import Std

set_option maxHeartbeats 0
namespace ThresholdLiteral32

-- All four run sizes are positive. Their actual sizes are a+1,b+1,c+1,t+1.
inductive Vertex (a b c t : Nat) where
  | A : Fin (a+1) → Vertex a b c t
  | B : Fin (b+1) → Vertex a b c t
  | C : Fin (c+1) → Vertex a b c t
  | D : Fin (t+1) → Vertex a b c t
  deriving DecidableEq
variable {a b c t : Nat}

def block : Vertex a b c t → Nat
  | .A _ => 0
  | .B _ => 1
  | .C _ => 2
  | .D _ => 3

def Adj (u v : Vertex a b c t) : Prop :=
  u ≠ v ∧ (block u = 3 ∨ block v = 3 ∨
    (block u = 1 ∧ block v ≤ 1) ∨ (block v = 1 ∧ block u ≤ 1))
instance (u v : Vertex a b c t) : Decidable (Adj u v) := by unfold Adj; infer_instance

theorem adj_sym (u v : Vertex a b c t) : Adj u v ↔ Adj v u := by
  unfold Adj; grind

def zA : Vertex a b c t := .A ⟨0, by omega⟩
def zC : Vertex a b c t := .C ⟨0, by omega⟩
def zD : Vertex a b c t := .D ⟨0, by omega⟩

-- Reachability by a walk of exactly the indicated length in the creation graph.
inductive WalkLen : Vertex a b c t → Vertex a b c t → Nat → Prop where
  | zero (u) : WalkLen u u 0
  | step {u v w n} : Adj u v → WalkLen v w n → WalkLen u w (n+1)

def dist (u v : Vertex a b c t) : Nat :=
  if u=v then 0 else if Adj u v then 1 else 2

theorem walk_zero {u v : Vertex a b c t} (h : WalkLen u v 0) : u=v := by cases h; rfl

theorem walk_one {u v : Vertex a b c t} (h : WalkLen u v 1) : Adj u v := by
  cases h with
  | step he hp =>
    have heq := walk_zero hp
    subst_vars
    exact he

theorem distance_realized (u v : Vertex a b c t) : WalkLen u v (dist u v) := by
  unfold dist
  split
  · rename_i h; subst v; exact .zero u
  · rename_i huv
    split
    · rename_i h; exact .step h (.zero v)
    · rename_i hn
      have h1 : u ≠ (zD : Vertex a b c t) := by
        intro h; subst u; apply hn; exact ⟨huv, Or.inl rfl⟩
      have h2 : v ≠ (zD : Vertex a b c t) := by
        intro h; subst v; apply hn; exact ⟨huv, Or.inr (Or.inl rfl)⟩
      exact .step ⟨h1, Or.inr (Or.inl rfl)⟩ (.step ⟨Ne.symm h2, Or.inl rfl⟩ (.zero v))

theorem distance_minimal (u v : Vertex a b c t) (n : Nat) (h : WalkLen u v n) : dist u v ≤ n := by
  by_cases hn : n=0
  · subst n; have hu := walk_zero h; subst v; simp [dist]
  by_cases hn1 : n=1
  · subst n; have ha := walk_one h; simp [dist,ha.1,ha]
  unfold dist
  split <;> try omega
  split <;> omega

def ecc (u : Vertex a b c t) : Nat := if block u=3 then 1 else 2

theorem eccentricity_exact (u : Vertex a b c t) :
    (∀ v, dist u v ≤ ecc u) ∧ ∃ v, dist u v=ecc u := by
  constructor
  · intro v
    by_cases h : u=v
    · simp [dist,h,ecc]
    · by_cases hu : block u=3
      · have ha : Adj u v := ⟨h,Or.inl hu⟩
        simp [dist,h,ha,ecc,hu]
      · unfold dist ecc
        simp [h,hu]
        split <;> omega
  · cases u with
    | A i => exact ⟨zC, by simp [zC,dist,Adj,ecc,block]⟩
    | B i => exact ⟨zC, by simp [zC,dist,Adj,ecc,block]⟩
    | C i => exact ⟨zA, by simp [zA,dist,Adj,ecc,block]⟩
    | D i => exact ⟨zA, by simp [zA,dist,Adj,ecc,block]⟩

def maxEntry (u v : Vertex a b c t) : Nat :=
  if dist u v = max (ecc u) (ecc v) then dist u v else 0

def minEntry (u v : Vertex a b c t) : Nat :=
  if dist u v = min (ecc u) (ecc v) then dist u v else 0

-- These identities concern the literal distance and eccentricity, not a stipulated matrix.
theorem max_block_exact (u v : Vertex a b c t) :
  maxEntry u v = if u=v then 0 else
    if block u=3 ∧ block v=3 then 1 else
    if block u≠3 ∧ block v≠3 ∧ ¬ Adj u v then 2 else 0 := by
  by_cases h : u=v
  · simp [maxEntry,dist,h]
  · by_cases hu : block u=3 <;> by_cases hv : block v=3
    · have ha : Adj u v := ⟨h,Or.inl hu⟩
      simp [maxEntry,dist,h,ha,ecc,hu,hv]
    · have ha : Adj u v := ⟨h,Or.inl hu⟩
      simp [maxEntry,dist,h,ha,ecc,hu,hv]
    · have ha : Adj u v := ⟨h,Or.inr (Or.inl hv)⟩
      simp [maxEntry,dist,h,ha,ecc,hu,hv]
    · by_cases ha : Adj u v <;> simp [maxEntry,dist,h,ha,ecc,hu,hv]

theorem min_block_exact (u v : Vertex a b c t) :
  minEntry u v = if u=v then 0 else
    if block u=3 ∨ block v=3 then 1 else if ¬ Adj u v then 2 else 0 := by
  by_cases h : u=v
  · simp [minEntry,dist,h]
  · by_cases hu : block u=3 <;> by_cases hv : block v=3
    · have ha : Adj u v := ⟨h,Or.inl hu⟩
      simp [minEntry,dist,h,ha,ecc,hu,hv]
    · have ha : Adj u v := ⟨h,Or.inl hu⟩
      simp [minEntry,dist,h,ha,ecc,hu,hv]
    · have ha : Adj u v := ⟨h,Or.inr (Or.inl hv)⟩
      simp [minEntry,dist,h,ha,ecc,hu,hv]
    · by_cases ha : Adj u v <;> simp [minEntry,dist,h,ha,ecc,hu,hv]

#print axioms adj_sym
#print axioms distance_realized
#print axioms distance_minimal
#print axioms eccentricity_exact
#print axioms max_block_exact
#print axioms min_block_exact
end ThresholdLiteral32
