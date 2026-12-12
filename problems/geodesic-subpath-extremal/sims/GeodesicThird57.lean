import GeodesicMiddle57

/-! Graph-metric third-layer eligibility and literal missing-incidence budget.
    The third-layer C++ computation uses these bounds, not a fully formalized
    enumeration of finite graphs. -/
namespace Geo57Third
open Geo57

variable {V : Type} {M : Metric V}

def eligible (M : Metric V) (x y z : V) : Prop :=
  (∃ t, M.d x t = 1 ∧ M.d t z = 1) ∧
  ∀ u, M.d y u = 1 → M.d u z ≠ 1

theorem eligible_disjoint (x y z : V) :
    ¬ (eligible M x y z ∧ eligible M y x z) := by
  intro h
  obtain ⟨t, h₁, h₂⟩ := h.2.1
  exact h.1.2 t h₁ h₂

-- A vertex three steps down the actual x-arm is reached in two steps
-- from x, and no neighbor of the other first neighbor y can reach it.
theorem third_arm_eligible (p : Geod M) {r : Nat} (hr : 3≤r)
    (hend : r+1≤p.len) :
    eligible M (p.v (r-1)) (p.v (r+1)) (p.v (r-3)) := by
  have d₁ := subdist_eq p (i:=r-2) (j:=r-1) (by omega) (by omega)
  have d₂ := subdist_eq p (i:=r-3) (j:=r-2) (by omega) (by omega)
  have d₃ := subdist_eq p (i:=r-3) (j:=r+1) (by omega) hend
  rw [M.symm (p.v (r-2)) (p.v (r-1))] at d₁
  rw [M.symm (p.v (r-3)) (p.v (r-2))] at d₂
  rw [M.symm (p.v (r-3)) (p.v (r+1))] at d₃
  constructor
  · exact ⟨p.v (r-2), by omega, by omega⟩
  · intro u hu h'
    have ht := M.tri (p.v (r+1)) u (p.v (r-3))
    omega

def countTrue : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0)+countTrue bs

def countFalse : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 0 else 1)+countFalse bs

def avoids : List Bool → List Bool → Prop
  | x::xs, y::ys => (x=true → y=false) ∧ avoids xs ys
  | [], [] => True
  | _, _ => False

theorem forbidden_count (forbidden column : List Bool)
    (h : avoids forbidden column) : countTrue forbidden ≤ countFalse column := by
  induction forbidden generalizing column with
  | nil => cases column <;> simp [avoids,countTrue,countFalse] at *
  | cons x xs ih =>
    cases column with
    | nil => simp [avoids] at h
    | cons y ys =>
      have ht := ih ys h.2
      cases x <;> cases y <;> simp [avoids,countTrue,countFalse] at h ⊢ <;> omega

-- Tag 0 = not used, 1 = eligible only on x arm, 2 = eligible only on y.
-- Each actual column is tagged at most once, by eligible_disjoint above.
structure TaggedColumn where
  bits : List Bool
  tag : Nat

def tagged (t : Nat) (cs : List TaggedColumn) : Nat :=
  (cs.filter fun c => c.tag == t).length

def missing (cs : List TaggedColumn) : Nat :=
  (cs.map fun c => countFalse c.bits).sum

theorem joint_missing_budget (X Y : List Bool) (cs : List TaggedColumn)
    (hx : ∀ c ∈ cs, c.tag=1 → avoids Y c.bits)
    (hy : ∀ c ∈ cs, c.tag=2 → avoids X c.bits) :
    countTrue Y * tagged 1 cs + countTrue X * tagged 2 cs ≤ missing cs := by
  induction cs with
  | nil => simp [tagged,missing]
  | cons c cs ih =>
    have h₁ : ∀ c ∈ cs, c.tag=1 → avoids Y c.bits := by
      intro z hz h; exact hx z (by simp [hz]) h
    have h₂ : ∀ c ∈ cs, c.tag=2 → avoids X c.bits := by
      intro z hz h; exact hy z (by simp [hz]) h
    have q := ih h₁ h₂
    by_cases h : c.tag=1
    · have h' : c.tag≠2 := by omega
      have z := forbidden_count Y c.bits (hx c (by simp) h)
      simp [tagged,missing,h,Nat.mul_succ] at q ⊢
      omega
    · by_cases h' : c.tag=2
      · have z := forbidden_count X c.bits (hy c (by simp) h')
        simp [tagged,missing,h',Nat.mul_succ] at q ⊢
        omega
      · simp [tagged,missing,h,h'] at q ⊢
        omega

theorem dot_complement (w : List Nat) (b : List Bool)
    (hl : w.length=b.length) : dot w b + dot w (b.map not)=w.sum := by
  induction w generalizing b with
  | nil => cases b <;> simp [dot] at *
  | cons x xs ih =>
    cases b with
    | nil => simp at hl
    | cons y ys =>
      have h : xs.length=ys.length := by simpa using hl
      have q := ih ys h
      cases y <;> simp [dot,List.sum_cons] <;> omega

theorem missing_weight (w : List Nat) (b : List Bool) (m : Nat)
    (hl : w.length=b.length) (h : ∀ x ∈ w, m≤x) :
    m*countFalse b ≤ dot w (b.map not) := by
  induction w generalizing b with
  | nil => cases b <;> simp [dot,countFalse] at *
  | cons x xs ih =>
    cases b with
    | nil => simp at hl
    | cons y ys =>
      have hlen : xs.length=ys.length := by simpa using hl
      have htail : ∀ x ∈ xs, m≤x := by intro z hz; exact h z (by simp [hz])
      have hx := h x (by simp)
      have q := ih ys hlen htail
      cases y <;> simp [dot,countFalse,Nat.mul_add] <;> omega

theorem weighted_deficit (w : List Nat) (b : List Bool) (m : Nat)
    (hl : w.length=b.length) (h : ∀ x ∈ w, m≤x) :
    dot w b + m*countFalse b ≤ w.sum := by
  have h₁ := dot_complement w b hl
  have h₂ := missing_weight w b m hl h
  omega

theorem matrix_weighted_deficit (w : List Nat) (cs : List (List Bool)) (m : Nat)
    (hl : ∀ b ∈ cs, w.length=b.length) (h : ∀ x ∈ w, m≤x) :
    (cs.map (dot w)).sum + m*(cs.map countFalse).sum ≤ cs.length*w.sum := by
  induction cs with
  | nil => simp
  | cons b bs ih =>
    have h₁ := weighted_deficit w b m (hl b (by simp)) h
    have h₂ := ih (by intro c hc; exact hl c (by simp [hc]))
    simp [List.sum_cons,Nat.mul_add,Nat.succ_mul]
    omega

#print axioms eligible_disjoint
#print axioms third_arm_eligible
#print axioms forbidden_count
#print axioms joint_missing_budget
#print axioms dot_complement
#print axioms missing_weight
#print axioms weighted_deficit
#print axioms matrix_weighted_deficit
end Geo57Third
