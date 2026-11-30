import Std

namespace TorusGossip
abbrev V := Fin 25
abbrev Round := List (V × V)
abbrev Schedule := List Round

def adj (u v : V) : Bool :=
  let x := u.val % 5
  let y := u.val / 5
  let a := v.val % 5
  let b := v.val / 5
  ((x == a) && (((y+1)%5 == b) || ((b+1)%5 == y))) ||
  ((y == b) && (((x+1)%5 == a) || ((a+1)%5 == x)))

def used : Round → List V
  | [] => []
  | (u,v)::rs => u::v::used rs

def Legal (r : Round) : Prop := (used r).Nodup ∧ r.all (fun e => adj e.1 e.2) = true
instance (r : Round) : Decidable (Legal r) := inferInstanceAs (Decidable ((used r).Nodup ∧ r.all (fun e => adj e.1 e.2) = true))

def Valid : Schedule → Prop
  | [] => True
  | r::rs => Legal r ∧ Valid rs
instance decValid (s : Schedule) : Decidable (Valid s) := match s with
  | [] => isTrue True.intro
  | r::rs => @instDecidableAnd (Legal r) (Valid rs) (inferInstance : Decidable (Legal r)) (decValid rs)

def partner : Round → V → Option V
  | [], _ => none
  | (a,b)::rs, v => if a=v then some b else if b=v then some a else partner rs v

-- The schedule list is in reverse chronological order. Duplicates in
-- a knowledge list do not affect its set of members.
def know : Schedule → V → List V
  | [], v => [v]
  | r::rs, v => match partner r v with
    | none => know rs v
    | some u => know rs v ++ know rs u

def Complete (s : Schedule) : Prop := ∀ v w : V, w ∈ know s v

theorem used_length (r : Round) : (used r).length = 2*r.length := by
  induction r with
  | nil => rfl
  | cons e rs ih => rcases e with ⟨a,b⟩; simp [used, ih]; omega

theorem idle_exists {r : Round} (h : Legal r) : ∃ v : V, v ∉ used r := by
  have upper : (used r).length ≤ 25 := by
    have H := h.1.length_le_of_subset (show used r ⊆ List.finRange 25 from fun v _ => List.mem_finRange v)
    simpa using H
  apply Classical.byContradiction
  intro hn
  have sub : List.finRange 25 ⊆ used r := by
    intro v _
    apply Classical.byContradiction
    intro hv
    exact hn ⟨v,hv⟩
  have lower : 25 ≤ (used r).length := by
    simpa using (List.nodup_finRange 25).length_le_of_subset sub
  have E := used_length r
  omega

theorem partner_none {r : Round} {v : V} (h : v ∉ used r) : partner r v = none := by
  induction r with
  | nil => rfl
  | cons e rs ih =>
    rcases e with ⟨a,b⟩
    simp [used] at h
    have h1 : a ≠ v := Ne.symm h.1
    have h2 : b ≠ v := Ne.symm h.2.1
    simp [partner,h1,h2,ih h.2.2]

theorem know_length (s : Schedule) (v : V) : (know s v).length ≤ 2^s.length := by
  induction s generalizing v with
  | nil => simp [know]
  | cons r rs ih =>
    simp only [know, List.length_cons, Nat.pow_succ]
    split
    · have H := ih v; omega
    · next u _ => rw [List.length_append]; have H := ih v; have I := ih u; omega

theorem complete_length {s : Schedule} (h : Complete s) (v : V) : 25 ≤ (know s v).length := by
  have sub : List.finRange 25 ⊆ know s v := fun w _ => h v w
  simpa using (List.nodup_finRange 25).length_le_of_subset sub

theorem no_at_most_five {s : Schedule} (hv : Valid s) (hc : Complete s) : 6 ≤ s.length := by
  cases s with
  | nil => have H := complete_length hc (0 : V); simp [know] at H
  | cons r rs =>
    obtain ⟨v,hi⟩ := idle_exists hv.1
    have H := complete_length hc v
    have E : know (r::rs) v = know rs v := by simp [know,partner_none hi]
    rw [E] at H
    have B := know_length rs v
    apply Classical.byContradiction
    intro hn
    have len : rs.length ≤ 4 := by simp at hn; omega
    have powle : 2^rs.length ≤ 16 := by
      have := Nat.pow_le_pow_right (by decide : 0 < 2) len
      exact this
    omega

def witness : Schedule := [
  [(0,1),(3,4),(5,6),(7,12),(8,9),(10,11),(13,14),(15,16),(17,22),(18,19),(20,21),(23,24)],
  [(0,4),(1,6),(2,3),(5,9),(8,13),(10,15),(11,12),(14,19),(16,21),(17,18),(20,24),(22,23)],
  [(0,20),(1,2),(3,4),(5,10),(6,11),(7,8),(9,14),(12,13),(15,19),(16,17),(21,22),(23,24)],
  [(0,5),(1,21),(2,22),(3,23),(4,9),(7,8),(10,15),(11,16),(12,17),(13,18),(14,19),(20,24)],
  [(0,4),(1,6),(3,8),(5,9),(7,12),(10,11),(13,14),(15,20),(16,21),(17,22),(18,19),(23,24)],
  [(0,1),(2,7),(3,4),(5,10),(6,11),(8,13),(9,14),(12,17),(15,16),(18,23),(19,24),(20,21)]
]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_valid : Valid witness := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_complete : Complete witness := by
  have H : (List.finRange 25).all (fun v => (List.finRange 25).all (fun w => decide (w ∈ know witness v))) = true := by decide
  intro v w
  have Hv := (List.all_eq_true.mp H) v (List.mem_finRange v)
  exact of_decide_eq_true ((List.all_eq_true.mp Hv) w (List.mem_finRange w))

theorem exact_six : (∃ s : Schedule, Valid s ∧ Complete s ∧ s.length = 6) ∧
  (∀ s : Schedule, Valid s → Complete s → 6 ≤ s.length) :=
  ⟨⟨witness,witness_valid,witness_complete,rfl⟩,fun _ => no_at_most_five⟩
#print axioms exact_six
end TorusGossip
