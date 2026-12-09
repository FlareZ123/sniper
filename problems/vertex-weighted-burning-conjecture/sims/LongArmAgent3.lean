import Std

namespace LongArmAgent3

abbrev Tip := Nat × Bool × Bool
inductive Center where
  | core (i : Nat)
  | arm (i : Nat) (side : Bool) (depth : Nat)

def gap (i j : Nat) : Nat := (i-j)+(j-i)
def offset (t : Bool) : Nat := if t then 1 else 0

def dist (r : Nat) (c : Center) (p : Tip) : Nat :=
  match c with
  | .core i => gap i p.1 + r + offset p.2.2
  | .arm i a d =>
    if i = p.1 ∧ a = p.2.1 then gap d (r+offset p.2.2)
    else d + gap i p.1 + r + offset p.2.2

def Valid : Center → Prop
  | .core _ => True
  | .arm _ _ d => 0 < d

def ball (r q : Nat) (c : Center) (U : List Tip) :=
  U.filter (fun p => decide (dist r c p ≤ q))

theorem gap_zero (a b : Nat) (h : gap a b = 0) : a = b := by
  unfold gap at h
  omega

theorem gap_one (a b : Nat) (h : gap a b ≤ 1) : a = b ∨ a+1 = b ∨ b+1 = a := by
  unfold gap at h
  omega

theorem small_ball_capacity (r q : Nat) (c : Center) (U : List Tip)
    (hc : Valid c) (hU : U.Nodup) (hq : q ≤ r) : (ball r q c U).length ≤ 2 := by
  have hn : (ball r q c U).Nodup := hU.filter _
  cases c with
  | core i =>
    have hs : ball r q (.core i) U ⊆ [(i,false,false),(i,true,false)] := by
      intro p hp
      rcases p with ⟨j,a,b⟩
      simp only [ball, List.mem_filter, dist] at hp
      have hdist := of_decide_eq_true hp.2
      have hg : gap i j = 0 := by omega
      have eq := gap_zero i j hg
      subst j
      cases b <;> cases a <;> simp_all [offset, gap] <;> omega
    have hl := hn.length_le_of_subset hs
    simpa using hl
  | arm i a d =>
    have hd : 0 < d := hc
    have hs : ball r q (.arm i a d) U ⊆ [(i,a,false),(i,a,true)] := by
      intro p hp
      rcases p with ⟨j,b,t⟩
      simp only [ball, List.mem_filter, dist] at hp
      by_cases he : i = j ∧ a = b
      · obtain ⟨rfl,rfl⟩ := he
        cases t <;> simp
      · simp [he] at hp
        omega
    have hl := hn.length_le_of_subset hs
    simpa using hl

theorem next_ball_capacity (r q : Nat) (c : Center) (U : List Tip)
    (hc : Valid c) (hU : U.Nodup) (hq : q ≤ r+1) : (ball r q c U).length ≤ 8 := by
  have hn : (ball r q c U).Nodup := hU.filter _
  cases c with
  | core i =>
    have hs : ball r q (.core i) U ⊆
      [(i,false,false),(i,false,true),(i,true,false),(i,true,true),
       (i-1,false,false),(i-1,true,false),(i+1,false,false),(i+1,true,false)] := by
      intro p hp
      rcases p with ⟨j,a,b⟩
      simp only [ball, List.mem_filter, dist] at hp
      have hdist := of_decide_eq_true hp.2
      have hg : gap i j ≤ 1 := by omega
      rcases gap_one i j hg with e | e | e
      · subst j
        cases a <;> cases b <;> simp
      · have ho : offset b = 0 := by
          unfold gap at hdist
          omega
        have ej : j = i+1 := by omega
        subst j
        cases b <;> cases a <;> simp_all [offset]
      · have ho : offset b = 0 := by
          unfold gap at hdist
          omega
        have ej : j = i-1 := by omega
        subst j
        cases b <;> cases a <;> simp_all [offset]
    have hl := hn.length_le_of_subset hs
    simpa using hl
  | arm i a d =>
    have hd : 0 < d := hc
    have hs : ball r q (.arm i a d) U ⊆
      [(i,false,false),(i,false,true),(i,true,false),(i,true,true)] := by
      intro p hp
      rcases p with ⟨j,b,t⟩
      simp only [ball, List.mem_filter, dist] at hp
      by_cases he : i = j ∧ a = b
      · obtain ⟨rfl,rfl⟩ := he
        cases a <;> cases t <;> simp
      · simp [he] at hp
        have hg : gap i j = 0 := by omega
        have ej := gap_zero i j hg
        subst j
        cases b <;> cases t <;> simp
    have hl := hn.length_le_of_subset hs
    simp at hl
    omega

theorem zero_ball_capacity (r : Nat) (c : Center) (U : List Tip)
    (hr : 0 < r) (hc : Valid c) (hU : U.Nodup) : (ball r 0 c U).length ≤ 1 := by
  have hn : (ball r 0 c U).Nodup := hU.filter _
  cases c with
  | core i =>
    have hs : ball r 0 (.core i) U ⊆ [] := by
      intro p hp
      rcases p with ⟨j,a,b⟩
      simp only [ball, List.mem_filter, dist] at hp
      have hd := of_decide_eq_true hp.2
      omega
    have hl : (ball r 0 (.core i) U).length ≤ 0 := hn.length_le_of_subset hs
    omega
  | arm i a d =>
    have hd : 0 < d := hc
    have hs : ball r 0 (.arm i a d) U ⊆ [(i,a,decide (d ≠ r))] := by
      intro p hp
      rcases p with ⟨j,b,t⟩
      simp only [ball, List.mem_filter, dist] at hp
      by_cases he : i = j ∧ a = b
      · obtain ⟨rfl,rfl⟩ := he
        simp [gap, offset] at hp
        cases t <;> simp_all <;> omega
      · simp [he] at hp
        omega
    have hl := hn.length_le_of_subset hs
    simpa using hl

-- Generic union capacity: overlapping balls do not increase the sum bound.
theorem union_capacity {α β : Type} (f : α → List β) (L : List α) (K : Nat)
    (h : ∀ a ∈ L, (f a).length ≤ K) : (L.flatMap f).length ≤ K*L.length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have hL : ∀ b ∈ L, (f b).length ≤ K := fun b hb => h b (by simp [hb])
    have ht := ih hL
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

abbrev Slot := Nat × Center
def slotBall (r : Nat) (U : List Tip) (s : Slot) := ball r s.1 s.2 U

theorem grouped_capacity (r : Nat) (U : List Tip) (z s e : List Slot)
    (hr : 0 < r) (hU : U.Nodup)
    (hz : ∀ p ∈ z, p.1 = 0 ∧ Valid p.2)
    (hs : ∀ p ∈ s, p.1 ≤ r ∧ Valid p.2)
    (he : ∀ p ∈ e, p.1 ≤ r+1 ∧ Valid p.2)
    (cover : U ⊆ (z ++ s ++ e).flatMap (slotBall r U)) :
    U.length ≤ z.length + 2*s.length + 8*e.length := by
  have h0 := union_capacity (slotBall r U) z 1 (by
    intro p hp
    obtain ⟨hq,hv⟩ := hz p hp
    simp only [slotBall, hq]
    exact zero_ball_capacity r p.2 U hr hv hU)
  have h1 := union_capacity (slotBall r U) s 2 (by
    intro p hp
    obtain ⟨hq,hv⟩ := hs p hp
    exact small_ball_capacity r p.1 p.2 U hv hU hq)
  have h2 := union_capacity (slotBall r U) e 8 (by
    intro p hp
    obtain ⟨hq,hv⟩ := he p hp
    exact next_ball_capacity r p.1 p.2 U hv hU hq)
  have h := hU.length_le_of_subset cover
  simp only [List.flatMap_append,List.length_append] at h
  simp only [Nat.one_mul] at h0
  omega

-- The exact integer parameter identity driving the obstruction.
theorem square_identity (r t : Nat) :
    ((2*r+3)*((r+1)*(r+1)*t))*((2*r+3)*t) =
      ((r+1)*((2*r+3)*t))*((r+1)*((2*r+3)*t)) := by
  simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem deficit_identity (r t : Nat) :
    4*((r+1)*(r+1)*t) = (2*r+1)*((2*r+3)*t)+t := by
  have h : 4*((r+1)*(r+1)) = (2*r+1)*(2*r+3)+1 := by
    grind
  rw [← Nat.mul_assoc 4 ((r+1)*(r+1)) t, h, Nat.add_mul, Nat.mul_assoc, Nat.one_mul]

theorem lower_extra (r t delta : Nat) (h : 4*((r+1)*(r+1)*t) ≤
    (2*r+1)*((2*r+3)*t)+8*delta) : t ≤ 8*delta := by
  rw [deficit_identity] at h
  omega

#print axioms zero_ball_capacity
#print axioms grouped_capacity
#print axioms small_ball_capacity
#print axioms next_ball_capacity
#print axioms square_identity
#print axioms lower_extra
end LongArmAgent3
