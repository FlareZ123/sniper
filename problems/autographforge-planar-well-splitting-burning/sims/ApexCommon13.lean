import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ApexCommon13

-- Literal 37-vertex graph. 0,...,35 encode (i,j) as 6*i+j; 36 is apex.
def vertices : List Nat := List.range 37
def boundary (u : Nat) : Bool :=
  u / 6 == 0 || u / 6 == 5 || u % 6 == 0 || u % 6 == 5

def ad (u v : Nat) : Nat := u-v+ (v-u)
def edge (u v : Nat) : Bool :=
  if u >= 37 || v >= 37 then false
  else if u == 36 then v < 36 && boundary v
  else if v == 36 then u < 36 && boundary u
  else ad (u/6) (v/6) + ad (u%6) (v%6) == 1

-- Explicit walks of length at most k, not distances assumed from an embedding.
def walkLE : Nat → Nat → Nat → Bool
  | 0, u, v => u == v
  | k+1, u, v => walkLE k u v || vertices.any (fun w => edge u w && walkLE k w v)

-- Semantic walks with exactly n edges; each intermediate vertex belongs to the graph.
inductive Walk : Nat → Nat → Nat → Prop where
  | nil (u : Nat) : Walk 0 u u
  | cons {k u w v : Nat} (hw : w∈vertices) (h : edge u w=true)
      (rest : Walk k w v) : Walk (k+1) u v

def Within (k u v : Nat) : Prop := ∃ l, l≤k ∧ Walk l u v

theorem walkLE_iff (k u v : Nat) : walkLE k u v = true ↔ Within k u v := by
  induction k generalizing u v with
  | zero =>
    constructor
    · intro h
      have he : u=v := by simpa [walkLE] using h
      subst v
      exact ⟨0,Nat.le_refl _,Walk.nil u⟩
    · rintro ⟨l,hl,h⟩
      have hz : l=0 := by omega
      subst l
      cases h
      simp [walkLE]
  | succ k ih =>
    constructor
    · intro h
      simp only [walkLE,Bool.or_eq_true,List.any_eq_true,Bool.and_eq_true] at h
      rcases h with h | ⟨w,hw,he,hp⟩
      · obtain ⟨l,hl,h⟩ := (ih u v).mp h
        exact ⟨l,by omega,h⟩
      · obtain ⟨l,hl,h⟩ := (ih w v).mp hp
        exact ⟨l+1,by omega,Walk.cons hw he h⟩
    · rintro ⟨l,hl,h⟩
      simp only [walkLE,Bool.or_eq_true,List.any_eq_true,Bool.and_eq_true]
      cases h with
      | nil u => exact Or.inl ((ih u u).mpr ⟨0,by omega,Walk.nil u⟩)
      | @cons l u w v hw he rest =>
        exact Or.inr ⟨w,hw,he,(ih w v).mpr ⟨l,by omega,rest⟩⟩

def ball (u r : Nat) : List Nat := vertices.filter (walkLE r u)

def validCover : Bool := vertices.all fun v =>
  walkLE 2 36 v || walkLE 1 14 v || walkLE 0 21 v

def strictIgnitions : Bool :=
  !walkLE 1 36 14 && !walkLE 2 36 21 && !walkLE 1 14 21

theorem literal_radius : vertices.all (walkLE 3 36) = true := by decide

theorem literal_burning_cover : validCover = true := by decide

theorem literal_unburned_ignitions : strictIgnitions = true := by decide

theorem literal_boundary_count : ((List.range 36).filter boundary).length = 20 := by decide

theorem literal_edges_count : (vertices.flatMap fun u => vertices.filter fun v => u<v && edge u v).length = 80 := by decide

theorem no_loop : vertices.all (fun u => !edge u u) = true := by decide

theorem symmetric_edges : vertices.all (fun u => vertices.all (fun v => edge u v == edge v u)) = true := by decide

-- A second proof of b >= 3, not needed for either strict inequality.
theorem no_two_round_cover : vertices.all (fun u => vertices.all (fun v =>
    !(vertices.all (fun w => walkLE 1 u w || walkLE 0 v w)))) = true := by decide

theorem radius_semantic : ∀ v∈vertices, Within 3 36 v := by
  intro v hv
  exact (walkLE_iff 3 36 v).mp (List.all_eq_true.mp literal_radius v hv)

theorem burning_semantic : ∀ v∈vertices,
    Within 2 36 v ∨ Within 1 14 v ∨ Within 0 21 v := by
  intro v hv
  have h := List.all_eq_true.mp literal_burning_cover v hv
  simp only [Bool.or_eq_true] at h
  rcases h with (h|h)|h
  · exact Or.inl ((walkLE_iff 2 36 v).mp h)
  · exact Or.inr (Or.inl ((walkLE_iff 1 14 v).mp h))
  · exact Or.inr (Or.inr ((walkLE_iff 0 21 v).mp h))

theorem unburned_semantic : ¬ Within 1 36 14 ∧ ¬ Within 2 36 21 ∧ ¬ Within 1 14 21 := by
  have h := literal_unburned_ignitions
  simp only [strictIgnitions,Bool.and_eq_true] at h
  exact ⟨fun hp => by have := (walkLE_iff 1 36 14).mpr hp; simp_all,
    fun hp => by have := (walkLE_iff 2 36 21).mpr hp; simp_all,
    fun hp => by have := (walkLE_iff 1 14 21).mpr hp; simp_all⟩

#print axioms walkLE_iff
#print axioms radius_semantic
#print axioms burning_semantic
#print axioms unburned_semantic
#print axioms literal_radius
#print axioms literal_burning_cover
#print axioms literal_unburned_ignitions
#print axioms literal_boundary_count
#print axioms literal_edges_count
#print axioms no_loop
#print axioms symmetric_edges
#print axioms no_two_round_cover
end ApexCommon13
