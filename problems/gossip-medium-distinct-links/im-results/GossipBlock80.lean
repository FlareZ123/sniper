import Std

/-! Seeded block collision proof for synchronous one-port full-duplex gossip.
The round function is an involution, with fixed points for idle vertices.
A history always has two binary choices, including the duplicate stay if idle.
The lemma controls DISTINCT (location, seed) pairs even if the graph has many
unseeded degree-two vertices. No graph library or numerical axioms are used. -/
namespace GossipBlock80

abbrev V (n : Nat) := Fin n
abbrev Round (n : Nat) := V n → V n
abbrev Schedule (n : Nat) := List (Round n)
abbrev Pairs (n : Nat) := List (V n × V n)

def valid (s : Schedule n) : Prop := ∀ r ∈ s, ∀ v, r (r v) = v

-- A duplicate-free list with the same membership as the input.
def uniq [DecidableEq α] : List α → List α
  | [] => []
  | x :: xs => if x ∈ xs then uniq xs else x :: uniq xs

theorem mem_uniq [DecidableEq α] (l : List α) (x : α) : x ∈ uniq l ↔ x ∈ l := by
  induction l with
  | nil => simp [uniq]
  | cons a l ih =>
    by_cases h : a ∈ l
    · simp [uniq,h,ih]
      intro hx
      subst x
      exact h
    · simp [uniq,h,ih]

theorem uniq_sublist [DecidableEq α] (l : List α) : List.Sublist (uniq l) l := by
  induction l with
  | nil => exact List.Sublist.slnil
  | cons a l ih =>
    by_cases h : a ∈ l
    · simpa [uniq,h] using List.Sublist.cons a ih
    · simpa [uniq,h] using List.Sublist.cons_cons a ih

theorem uniq_nodup [DecidableEq α] (l : List α) : (uniq l).Nodup := by
  induction l with
  | nil => simp [uniq]
  | cons a l ih =>
    by_cases h : a ∈ l
    · simpa [uniq,h] using ih
    · simp [uniq,h,List.nodup_cons,mem_uniq,ih]

theorem uniq_length [DecidableEq α] (l : List α) : (uniq l).length ≤ l.length := (uniq_sublist l).length_le

theorem uniq_lt_of_duplicate [DecidableEq α] (l : List α) (h : ¬ l.Nodup) : (uniq l).length < l.length := by
  induction l with
  | nil => simp at h
  | cons a l ih =>
    by_cases ha : a ∈ l
    · have hle := uniq_length l
      simp [uniq,ha]
      omega
    · have hn : ¬ l.Nodup := by simpa [List.nodup_cons,ha] using h
      have := ih hn
      simp [uniq,ha]
      omega

-- All binary-history endpoints, counted with multiplicity. The first subtree
-- is the wait choice, the second is the move (which may also be a wait).
def histories : Schedule n → V n → List (V n)
  | [], v => [v]
  | r :: rs, v => histories rs v ++ histories rs (r v)

theorem histories_length (s : Schedule n) (v : V n) : (histories s v).length = 2^s.length := by
  induction s generalizing v with
  | nil => simp [histories]
  | cons r rs ih =>
    simp [histories,ih,Nat.pow_succ]
    omega

theorem stay_mem (s : Schedule n) (v : V n) : v ∈ histories s v := by
  induction s with
  | nil => simp [histories]
  | cons r rs ih => exact List.mem_append.mpr (Or.inl ih)

-- The all-wait history and the one-move histories are a genuine sublist with
-- multiplicities, even when some move is a fixed point or repeated neighbor.
def spokes : Schedule n → V n → List (V n)
  | [], v => [v]
  | r :: rs, v => spokes rs v ++ [r v]

theorem spokes_length (s : Schedule n) (v : V n) : (spokes s v).length = s.length + 1 := by
  induction s with
  | nil => rfl
  | cons r rs ih => simp [spokes,ih,Nat.add_comm]

theorem spokes_sublist (s : Schedule n) (v : V n) : List.Sublist (spokes s v) (histories s v) := by
  induction s with
  | nil => exact List.Sublist.refl _
  | cons r rs ih =>
    exact List.Sublist.append ih (List.singleton_sublist.mpr (stay_mem rs (r v)))

theorem spokes_mem (s : Schedule n) (v w : V n) : w ∈ spokes s v → w = v ∨ ∃ r ∈ s, w = r v := by
  induction s with
  | nil => simp [spokes]
  | cons r rs ih =>
    intro hw
    rcases List.mem_append.mp hw with hh | hh
    · rcases ih hh with h | ⟨q,hq,he⟩
      · exact Or.inl h
      · exact Or.inr ⟨q,List.mem_cons_of_mem _ hq,he⟩
    · exact Or.inr ⟨r,by simp,by simpa using hh⟩

-- N lists all nontrivial possible neighbors of v during the block. The list
-- need not be duplicate-free; only its cardinal upper bound is used.
theorem low_degree_collision (s : Schedule n) (v : V n) (N : List (V n))
    (hd : N.length < s.length)
    (hn : ∀ r ∈ s, r v = v ∨ r v ∈ N) :
    (uniq (histories s v)).length < 2^s.length := by
  have hnot : ¬ (histories s v).Nodup := by
    intro h
    have hsp := (spokes_sublist s v).nodup h
    have hs : spokes s v ⊆ v :: N := by
      intro w hw
      rcases spokes_mem s v w hw with h | ⟨r,hr,he⟩
      · simp [h]
      · rcases hn r hr with h | h
        · simp [he,h]
        · exact List.mem_cons_of_mem _ (he ▸ h)
    have hb := hsp.length_le_of_subset hs
    simp only [spokes_length,List.length_cons] at hb
    omega
  have hh := uniq_lt_of_duplicate (histories s v) hnot
  simpa [histories_length] using hh

theorem histories_append (s t : Schedule n) (v w : V n) :
    w ∈ histories (s++t) v ↔ ∃ z, z ∈ histories s v ∧ w ∈ histories t z := by
  induction s generalizing v with
  | nil => simp [histories]
  | cons r rs ih =>
    simp only [List.cons_append,histories,List.mem_append,ih]
    constructor
    · intro h
      rcases h with ⟨z,hz,hw⟩ | ⟨z,hz,hw⟩
      · exact ⟨z,Or.inl hz,hw⟩
      · exact ⟨z,Or.inr hz,hw⟩
    · intro h
      rcases h with ⟨z,hz,hw⟩
      rcases hz with hz | hz
      · exact Or.inl ⟨z,hz,hw⟩
      · exact Or.inr ⟨z,hz,hw⟩

theorem histories_reverse (s : Schedule n) (hv : valid s) (v w : V n) :
    w ∈ histories s v ↔ v ∈ histories s.reverse w := by
  induction s generalizing v w with
  | nil => simp [histories,eq_comm]
  | cons r rs ih =>
    have ht : valid rs := fun q hq => hv q (List.mem_cons_of_mem _ hq)
    have hr : ∀ x, r (r x) = x := hv r (by simp)
    simp only [histories,List.mem_append,List.reverse_cons,histories_append]
    constructor
    · intro h
      rcases h with h | h
      · exact ⟨v,(ih ht v w).mp h,by simp⟩
      · exact ⟨r v,(ih ht (r v) w).mp h,by simp [hr]⟩
    · intro h
      rcases h with ⟨z,hz,hvz⟩
      simp only [List.mem_singleton] at hvz
      rcases hvz with h | h
      · subst z; exact Or.inl ((ih ht v w).mpr hz)
      · have he : z = r v := by rw [h,hr]
        rw [he] at hz
        exact Or.inr ((ih ht (r v) w).mpr hz)

-- Exact set semantics for arbitrary initial location-rumor pairs.
def advance (s : Schedule n) (X : Pairs n) : Pairs n :=
  uniq (X.flatMap (fun p => (uniq (histories s p.1)).map (fun v => (v,p.2))))

theorem mem_advance (s : Schedule n) (X : Pairs n) (v u : V n) :
    (v,u) ∈ advance s X ↔ ∃ z, (z,u) ∈ X ∧ v ∈ histories s z := by
  simp only [advance,mem_uniq,List.mem_flatMap,List.mem_map,Prod.mk.injEq]
  constructor
  · intro h
    rcases h with ⟨⟨z,w⟩,hp,x,hx,hxv,hwu⟩
    simp only at hx hwu
    subst x; subst w
    exact ⟨z,hp,hx⟩
  · intro h
    rcases h with ⟨z,hp,hv⟩
    exact ⟨(z,u),hp,v,hv,rfl,rfl⟩

theorem advance_nodup (s : Schedule n) (X : Pairs n) : (advance s X).Nodup := uniq_nodup _

def initial (S : List (V n)) : Pairs n := S.map (fun v => (v,v))
def state (s : Schedule n) (S : List (V n)) : Pairs n := advance s (initial S)

theorem mem_state (s : Schedule n) (S : List (V n)) (v u : V n) :
    (v,u) ∈ state s S ↔ u ∈ S ∧ v ∈ histories s u := by
  simp only [state,mem_advance,initial,List.mem_map,Prod.mk.injEq]
  constructor
  · intro h
    rcases h with ⟨z,⟨w,hw,h1,h2⟩,hv⟩
    subst z; subst u
    exact ⟨hw,hv⟩
  · intro h
    exact ⟨u,⟨u,h.1,rfl,rfl⟩,h.2⟩

theorem state_nodup (s : Schedule n) (S : List (V n)) : (state s S).Nodup := advance_nodup _ _

theorem state_append_length (s t : Schedule n) (S : List (V n)) :
    (state (s++t) S).length = (advance t (state s S)).length := by
  have he (v u : V n) : (v,u) ∈ state (s++t) S ↔ (v,u) ∈ advance t (state s S) := by
    simp only [mem_state,mem_advance,histories_append]
    constructor
    · intro h; rcases h with ⟨hu,z,hz,hv⟩; exact ⟨z,⟨hu,hz⟩,hv⟩
    · intro h; rcases h with ⟨z,⟨hu,hz⟩,hv⟩; exact ⟨hu,z,hz,hv⟩
  apply Nat.le_antisymm
  · apply (state_nodup _ _).length_le_of_subset
    intro p hp; exact (he p.1 p.2).mp hp
  · apply (advance_nodup _ _).length_le_of_subset
    intro p hp; exact (he p.1 p.2).mpr hp

def contributions (s : Schedule n) (X : Pairs n) : Nat :=
  (X.map (fun p => (uniq (histories s p.1)).length)).sum

theorem advance_upper (s : Schedule n) (X : Pairs n) :
    (advance s X).length ≤ contributions s X := by
  have h := uniq_length (X.flatMap (fun p => (uniq (histories s p.1)).map (fun v => (v,p.2))))
  simpa [advance,contributions,List.length_flatMap] using h

def highPairs (X : Pairs n) (H : List (V n)) : Pairs n := X.filter (fun p => decide (p.1 ∈ H))
def lowPairs (X : Pairs n) (H : List (V n)) : Pairs n := X.filter (fun p => decide (p.1 ∉ H))

theorem high_low (X : Pairs n) (H : List (V n)) :
    (highPairs X H).length + (lowPairs X H).length = X.length := by
  induction X with
  | nil => rfl
  | cons p X ih =>
    by_cases h : p.1 ∈ H <;> simp [highPairs,lowPairs,h] at ih ⊢ <;> omega

theorem contributions_growth (s : Schedule n) (X : Pairs n) : contributions s X ≤ 2^s.length * X.length := by
  induction X with
  | nil => simp [contributions]
  | cons p X ih =>
    have hp := uniq_length (histories s p.1)
    rw [histories_length] at hp
    simp only [contributions,List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ] at ih ⊢
    omega

theorem contributions_loss (s : Schedule n) (X : Pairs n) (H : List (V n))
    (hN : ∀ v ∉ H, ∃ N : List (V n), N.length < s.length ∧ ∀ r ∈ s, r v = v ∨ r v ∈ N) :
    contributions s X + (lowPairs X H).length ≤ 2^s.length * X.length := by
  induction X with
  | nil => simp [contributions,lowPairs]
  | cons p X ih =>
    simp only [contributions,List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ] at ih ⊢
    by_cases hp : p.1 ∈ H
    · have hb := uniq_length (histories s p.1)
      rw [histories_length] at hb
      simp [lowPairs,hp] at ih ⊢
      omega
    · obtain ⟨N,hn,hm⟩ := hN p.1 hp
      have hb := low_degree_collision s p.1 N hn hm
      simp [lowPairs,hp] at ih ⊢
      omega

theorem high_state_upper (s : Schedule n) (S H : List (V n)) (hv : valid s) :
    (highPairs (state s S) H).length ≤ H.length * 2^s.length := by
  let B : Pairs n := H.flatMap (fun v => (histories s.reverse v).map (fun u => (v,u)))
  have sub : highPairs (state s S) H ⊆ B := by
    intro p hp
    have h := List.mem_filter.mp hp
    have hs := (mem_state s S p.1 p.2).mp h.1
    have hh : p.1 ∈ H := of_decide_eq_true h.2
    have hr := (histories_reverse s hv p.2 p.1).mp hs.2
    exact List.mem_flatMap.mpr ⟨p.1,hh,List.mem_map.mpr ⟨p.2,hr,rfl⟩⟩
  have hn : (highPairs (state s S) H).Nodup := List.filter_sublist.nodup (state_nodup s S)
  have h := hn.length_le_of_subset sub
  have hc (l : List (V n)) : (l.map (fun _ => 2^s.length)).sum = l.length * 2^s.length := by
    induction l with
    | nil => simp
    | cons a l ih => simp [ih,Nat.succ_mul,Nat.add_comm]
  have hB : B.length = H.length * 2^s.length := by
    simpa [B,List.length_flatMap,histories_length] using hc H
  rw [hB] at h
  exact h

-- Exact integer mass bound (one block). Dividing by 2^(prefix length+block
-- length) gives Z_(t+k) <= Z_t - 2^(-k)(Z_t-|H|).
theorem seeded_block_loss (s t : Schedule n) (S H : List (V n)) (hv : valid s)
    (hN : ∀ v ∉ H, ∃ N : List (V n), N.length < t.length ∧ ∀ r ∈ t, r v = v ∨ r v ∈ N) :
    (state (s++t) S).length + (state s S).length ≤
      2^t.length * (state s S).length + H.length * 2^s.length := by
  rw [state_append_length]
  have h1 := advance_upper t (state s S)
  have h2 := contributions_loss t (state s S) H hN
  have h3 := high_low (state s S) H
  have h4 := high_state_upper s S H hv
  omega

theorem seeded_growth (s t : Schedule n) (S : List (V n)) :
    (state (s++t) S).length ≤ 2^t.length * (state s S).length := by
  rw [state_append_length]
  exact Nat.le_trans (advance_upper t _) (contributions_growth t _)

-- Integer telescoping lemma for common-denominator normalized masses.
-- K=2^k; M is a lower bound for all scaled masses; H is the scaled high
-- vertex count. The inequality is the exact scaled form of seeded_block_loss.
theorem telescope_loss (z : Nat → Nat) (N K M H : Nat) (hMH : H ≤ M)
    (hmin : ∀ i ≤ N, M ≤ z i)
    (hstep : ∀ i < N, K*z (i+1) + z i ≤ K*z i + H) :
    N*(M-H) + K*z N ≤ K*z 0 := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hi := ih (fun i hi => hmin i (by omega)) (fun i hi => hstep i (by omega))
    have hs := hstep N (by omega)
    have hm := hmin N (by omega)
    rw [Nat.succ_mul]
    omega

#print axioms low_degree_collision
#print axioms histories_reverse
#print axioms mem_state
#print axioms seeded_block_loss
#print axioms seeded_growth
#print axioms telescope_loss
end GossipBlock80
