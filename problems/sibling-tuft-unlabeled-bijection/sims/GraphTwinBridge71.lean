import Std

namespace GraphTwinBridge71

-- Literal source predicates for simple graphs on n vertices.  A labeled
-- representative is used; all three statistics depend only on isomorphism.
structure Graph (n : Nat) where
  adj : Fin n → Fin n → Bool
  symm : ∀ x y, adj x y = adj y x
  loopless : ∀ x, adj x x = false

variable {n : Nat}

def closed (G : Graph n) (x y : Fin n) : Bool := x == y || G.adj x y

def trueTwin (G : Graph n) (x y : Fin n) : Prop := ∀ z, closed G x z = closed G y z

def falseTwin (G : Graph n) (x y : Fin n) : Prop := ∀ z, G.adj x z = G.adj y z

def trueTwinB (G : Graph n) (x y : Fin n) : Bool :=
  (List.finRange n).all fun z => closed G x z == closed G y z

def falseTwinB (G : Graph n) (x y : Fin n) : Bool :=
  (List.finRange n).all fun z => G.adj x z == G.adj y z

def trueClass (G : Graph n) (v : Fin n) : List (Fin n) := (List.finRange n).filter (trueTwinB G v)
def falseClass (G : Graph n) (v : Fin n) : List (Fin n) := (List.finRange n).filter (falseTwinB G v)

def neighbors (G : Graph n) (v : Fin n) : List (Fin n) := (List.finRange n).filter (G.adj v)
def degree (G : Graph n) (v : Fin n) : Nat := (neighbors G v).length

def leavesAt (G : Graph n) (v : Fin n) : List (Fin n) :=
  (List.finRange n).filter fun z => G.adj v z && degree G z == 1

-- These are exactly s(G)<=a, t(G)<=b, f(G)<=c in the manuscripts:
-- true/false classes include the vertex itself, hence the +1.
def SBound (G : Graph n) (a : Nat) : Prop := ∀ v, (trueClass G v).length ≤ a+1
def TBound (G : Graph n) (b : Nat) : Prop := ∀ v, (leavesAt G v).length ≤ b
def FBound (G : Graph n) (c : Nat) : Prop := ∀ v, (falseClass G v).length ≤ c+1

theorem trueTwinB_iff (G : Graph n) (x y : Fin n) : trueTwinB G x y=true ↔ trueTwin G x y := by
  simp [trueTwinB,trueTwin,List.all_eq_true]

theorem falseTwinB_iff (G : Graph n) (x y : Fin n) : falseTwinB G x y=true ↔ falseTwin G x y := by
  simp [falseTwinB,falseTwin,List.all_eq_true]

theorem true_twin_adj {G : Graph n} {u v : Fin n} (hne : u≠v) (h : trueTwin G u v) : G.adj u v=true := by
  have hh := h v
  simpa [closed,hne] using hh

theorem false_twin_nonadj {G : Graph n} {u v : Fin n} (h : falseTwin G u v) : G.adj u v=false := by
  simpa [G.loopless] using h v

theorem true_false_disjoint {G : Graph n} {u v w : Fin n} (huv : u≠v) (huw : u≠w)
    (ht : trueTwin G u v) (hf : falseTwin G u w) : False := by
  have huv' := true_twin_adj huv ht
  have huw' := false_twin_nonadj hf
  have hwv : G.adj w v=true := by rw [← hf v,huv']
  have hvw : G.adj v w=true := by rw [G.symm,hwv]
  have ht' := ht w
  simp [closed,huw,huw',hvw] at ht'

-- A true-twin quotient does not acquire spurious twins: equality of closed
-- quotient neighborhoods lifts to equality upstairs, and hence equal fibers.
theorem quotient_twin_free {m : Nat} {G : Graph n} {Q : Graph m} (pi : Fin n → Fin m)
    (surj : Function.Surjective pi)
    (lift : ∀ x y, closed G x y = closed Q (pi x) (pi y))
    (fiber : ∀ x y, trueTwin G x y → pi x=pi y) :
    ∀ x y, trueTwin Q x y → x=y := by
  intro x y h
  obtain ⟨u,hu⟩ := surj x
  obtain ⟨v,hv⟩ := surj y
  have huv : trueTwin G u v := by
    intro z
    rw [lift,lift,hu,hv,h (pi z)]
  have := fiber u v huv
  simpa [hu,hv] using this

theorem mem_trueClass (G : Graph n) (v w : Fin n) : w ∈ trueClass G v ↔ trueTwin G v w := by
  simp [trueClass,trueTwinB_iff]

theorem mem_falseClass (G : Graph n) (v w : Fin n) : w ∈ falseClass G v ↔ falseTwin G v w := by
  simp [falseClass,falseTwinB_iff]

theorem two_members_length {α : Type} {xs : List α} {x y : α} (hx : x∈xs) (hy : y∈xs) (hne : x≠y) : 2≤xs.length := by
  cases xs with
  | nil => simp at hx
  | cons a xs =>
    cases xs with
    | nil => simp at hx hy; exact False.elim (hne (hx.trans hy.symm))
    | cons b ys => simp

theorem sibling_zero (G : Graph n) : SBound G 0 ↔ ∀ u v, trueTwin G u v → u=v := by
  constructor
  · intro h u v ht
    by_cases he : u=v
    · exact he
    · have h1 : u ∈ trueClass G u := (mem_trueClass G u u).mpr (fun _ => rfl)
      have h2 := (mem_trueClass G u v).mpr ht
      have hl := two_members_length h1 h2 he
      have hb := h u
      omega
  · intro h v
    have hd : (trueClass G v).Nodup := (List.nodup_finRange n).filter _
    have hs : trueClass G v ⊆ [v] := by
      intro w hw
      have he := h v w ((mem_trueClass G v w).mp hw)
      simpa using he.symm
    have hh := List.Nodup.length_le_of_subset hd hs
    simpa using hh

theorem false_zero (G : Graph n) : FBound G 0 ↔ ∀ u v, falseTwin G u v → u=v := by
  constructor
  · intro h u v ht
    by_cases he : u=v
    · exact he
    · have h1 : u ∈ falseClass G u := (mem_falseClass G u u).mpr (fun _ => rfl)
      have h2 := (mem_falseClass G u v).mpr ht
      have hl := two_members_length h1 h2 he
      have hb := h u
      omega
  · intro h v
    have hd : (falseClass G v).Nodup := (List.nodup_finRange n).filter _
    have hs : falseClass G v ⊆ [v] := by
      intro w hw
      have he := h v w ((mem_falseClass G v w).mp hw)
      simpa using he.symm
    have hh := List.Nodup.length_le_of_subset hd hs
    simpa using hh

theorem mem_neighbors (G : Graph n) (u v : Fin n) : v ∈ neighbors G u ↔ G.adj u v=true := by simp [neighbors]

theorem mem_leavesAt (G : Graph n) (u v : Fin n) : v ∈ leavesAt G u ↔ G.adj u v=true ∧ degree G v=1 := by
  simp [leavesAt]

theorem leaf_has_neighbor {G : Graph n} {v : Fin n} (h : degree G v=1) : ∃ w, G.adj v w=true := by
  cases he : neighbors G v with
  | nil => simp [degree,he] at h
  | cons w ws =>
    exact ⟨w,(mem_neighbors G v w).mp (by rw [he]; simp)⟩

theorem tuft_zero (G : Graph n) : TBound G 0 ↔ ∀ v, degree G v≠1 := by
  constructor
  · intro h v hv
    obtain ⟨w,hw⟩ := leaf_has_neighbor hv
    have hw' : G.adj w v=true := (G.symm w v).trans hw
    have hm := (mem_leavesAt G w v).mpr ⟨hw',hv⟩
    have hl := h w
    have hz : leavesAt G w = [] := List.length_eq_zero_iff.mp (by omega)
    simp [hz] at hm
  · intro h v
    have he : leavesAt G v=[] := by
      apply List.eq_nil_iff_forall_not_mem.mpr
      intro w hw
      exact h w ((mem_leavesAt G v w).mp hw).2
    simp [he]

-- Literal zero-cap source theorem domains: connectedness and quotient by
-- graph isomorphism are additional external restrictions, not redefined.
theorem bipoint_domain (G : Graph n) :
    (SBound G 0 ∧ FBound G 0) ↔
    ((∀ u v, trueTwin G u v → u=v) ∧ (∀ u v, falseTwin G u v → u=v)) := by
  rw [sibling_zero,false_zero]

theorem leafless_point_distinguishing_domain (G : Graph n) :
    (SBound G 0 ∧ TBound G 0) ↔
    ((∀ u v, trueTwin G u v → u=v) ∧ (∀ v, degree G v≠1)) := by
  rw [sibling_zero,tuft_zero]

#print axioms true_false_disjoint
#print axioms quotient_twin_free
#print axioms sibling_zero
#print axioms false_zero
#print axioms tuft_zero
#print axioms bipoint_domain
#print axioms leafless_point_distinguishing_domain
end GraphTwinBridge71
