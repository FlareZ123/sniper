import Std
namespace PhaseGap59
abbrev Phase := Nat × Nat
def choices (ss : List (List Phase)) : List (List Phase) :=
  match ss with
  | [] => [[]]
  | s::rest => s.flatMap fun p => (choices rest).map (p :: ·)
def sizes (ss : List (List Phase)) : Nat :=
  ss.foldr (fun s n => s.length * n) 1
private theorem flatMap_const_len {α β : Type} (s : List α) (f : α → List β)
    (n : Nat) (h : ∀ a, (f a).length = n) :
    (s.flatMap f).length = s.length * n := by
  induction s with
  | nil => simp
  | cons a rest ih =>
    simp [List.flatMap_cons, h, ih, Nat.succ_mul, Nat.add_comm]
theorem choices_length (ss : List (List Phase)) : (choices ss).length = sizes ss := by
  induction ss with
  | nil => rfl
  | cons s rest ih =>
    unfold choices sizes
    simp only [List.foldr_cons]
    rw [flatMap_const_len s (fun p => (choices rest).map (p :: ·)) (sizes rest)]
    · rfl
    · intro a
      simpa using ih
def gaps (m : Nat) : List Phase → List Nat
  | p :: q :: rest => (p.2+q.1)%m :: gaps m (q::rest)
  | _ => []
theorem gaps_length (m : Nat) (ps : List Phase) :
    (gaps m ps).length = ps.length - 1 := by
  induction ps with
  | nil => rfl
  | cons p rest ih =>
    cases rest with
    | nil => rfl
    | cons q qs =>
      simp only [gaps, List.length_cons] at ih ⊢
      omega
theorem gaps_valid (m : Nat) (hm : 0 < m) (ps : List Phase) :
    ∀ x ∈ gaps m ps, x < m := by
  induction ps with
  | nil => simp [gaps]
  | cons p rest ih =>
    cases rest with
    | nil => simp [gaps]
    | cons q qs =>
      intro x hx
      simp only [gaps, List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact Nat.mod_lt _ hm
      · exact ih x hx
def frequency {α : Type} [DecidableEq α] (ls : List α) (x : α) : Nat :=
  (ls.filter (fun y => decide (y=x))).length
private theorem indicator_sum {α : Type} [DecidableEq α] (keys : List α) (x : α)
    (hn : keys.Nodup) :
    (keys.map (fun k => if x=k then 1 else 0)).sum = if x ∈ keys then 1 else 0 := by
  induction keys with
  | nil => simp
  | cons k ks ih =>
    have h := List.nodup_cons.mp hn
    simp only [List.map_cons, List.sum_cons, List.mem_cons]
    rw [ih h.2]
    by_cases e : x=k
    · subst k
      simp [h.1]
    · simp [e]
private theorem sum_add_maps {α : Type} (ks : List α) (f g : α → Nat) :
    (ks.map (fun k => f k+g k)).sum = (ks.map f).sum + (ks.map g).sum := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    omega
theorem frequencies_partition {α : Type} [DecidableEq α] (keys data : List α)
    (hn : keys.Nodup) (hc : ∀ x ∈ data, x ∈ keys) :
    (keys.map (frequency data)).sum = data.length := by
  induction data with
  | nil =>
    induction keys with
    | nil => rfl
    | cons k ks ih =>
      have h := ih (List.nodup_cons.mp hn).2 (by simp)
      simpa [frequency] using h
  | cons x xs ih =>
    have hx : x ∈ keys := hc x (by simp)
    have hxs : ∀ y ∈ xs, y ∈ keys := by
      intro y hy
      exact hc y (by simp [hy])
    have he : frequency (x::xs) = fun k => (if x=k then 1 else 0)+frequency xs k := by
      funext k
      unfold frequency
      by_cases h : x=k <;> simp [h,Nat.add_comm]
    rw [he,sum_add_maps,indicator_sum keys x hn,ih hxs]
    simp [hx,Nat.add_comm]
theorem phase_partition (m : Nat) (ss : List (List Phase)) (keys : List (List Nat))
    (hn : keys.Nodup) (hc : ∀ v ∈ (choices ss).map (gaps m), v ∈ keys) :
    (keys.map (frequency ((choices ss).map (gaps m)))).sum = sizes ss := by
  rw [frequencies_partition keys ((choices ss).map (gaps m)) hn hc, List.length_map, choices_length]
theorem sizes_bound (ss : List (List Phase)) (m : Nat)
    (h : ∀ s ∈ ss, s.length ≤ m) : sizes ss ≤ m^ss.length := by
  induction ss with
  | nil => simp [sizes]
  | cons s rest ih =>
    have hs := h s (by simp)
    have hr := ih (by intro x hx; exact h x (by simp [hx]))
    simp only [sizes,List.foldr_cons,List.length_cons,Nat.pow_succ]
    unfold sizes at hr
    simpa [Nat.mul_comm] using Nat.mul_le_mul hs hr
#print axioms choices_length
#print axioms gaps_length
#print axioms gaps_valid
#print axioms frequencies_partition
#print axioms phase_partition
#print axioms sizes_bound
end PhaseGap59
