import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000

namespace Antiblocking45

/-- The excluded fraction in successive truncations is strictly decreasing.
The numerator is an entirely integral inequality, equivalent to the ratio
comparison after cancelling the positive binomial coefficient. -/
theorem ratio_four (t : Nat) (ht : 2 ≤ t) :
    (t+3)*t^4 < (t-1)*(t+1)^4 := by
  obtain ⟨u, rfl⟩ : ∃ u : Nat, t = u+2 := ⟨t-2, by omega⟩
  have he : (u+1)*(u+3)^4 = (u+5)*(u+2)^4 + (2*u^3+10*u^2+13*u+1) := by grind
  change (u+2+3)*(u+2)^4 < (u+2-1)*(u+2+1)^4
  rw [show u+2+3 = u+5 by omega, show u+2-1 = u+1 by omega, show u+2+1 = u+3 by omega, he]
  omega

theorem ratio_all (d t : Nat) (hd : 4 ≤ d) (ht : 2 ≤ t) :
    (t+d-1)*t^d < (t-1)*(t+1)^d := by
  obtain ⟨n, rfl⟩ : ∃ n : Nat, d = n+4 := ⟨d-4, by omega⟩
  clear hd
  induction n with
  | zero => simpa using ratio_four t ht
  | succ n ih =>
    have hp : (t+(n+4+1)-1)*t < (t+(n+4)-1)*(t+1) := by
      have he : t+(n+4+1)-1 = t+n+4 := by omega
      have he' : t+(n+4)-1 = t+n+3 := by omega
      rw [he, he']
      grind
    have htpos : 0 < t := by omega
    have hpos : 0 < t^ (n+4) := Nat.pow_pos htpos
    have h := Nat.mul_lt_mul_of_pos_right hp hpos
    have h' := Nat.mul_lt_mul_of_pos_right ih (show 0 < t+1 by omega)
    have h'' : (t+(n+4+1)-1)*t^(n+4+1) < (t+(n+4)-1)*t^(n+4)*(t+1) := by
      rw [Nat.pow_succ]
      calc
        _ = ((t+(n+4+1)-1)*t)*t^(n+4) := by ac_rfl
        _ < _ := h
        _ = _ := by ac_rfl
    have hfin := Nat.lt_trans h'' h'
    rw [Nat.mul_assoc, ← Nat.pow_succ] at hfin
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hfin

-- A second proof of the literal unrestricted statement's failure.
def intervalCount (L s : Nat) := L*s+1

theorem interval_increase (L s : Nat) (hL : 2 ≤ L) :
    intervalCount L (s+1) * (s+1) > intervalCount L s * (s+2) := by
  have he : intervalCount L (s+1) * (s+1) + 1 = intervalCount L s * (s+2) + L := by
    grind [intervalCount]
  omega

-- The numerator of d! times the excluded fraction, with u=t-1.
def rising (u : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => rising u d * (u+d)

theorem rising_pos (u d : Nat) (hu : 0 < u) : 0 < rising u d := by
  induction d with
  | zero => simp [rising]
  | succ d ih =>
    rw [rising]
    exact Nat.mul_pos ih (by omega)

theorem rising_shift (u d : Nat) :
    u * rising (u+1) d = (u+d) * rising u d := by
  induction d with
  | zero => simp [rising]
  | succ d ih =>
    rw [rising, rising, ← Nat.mul_assoc, ih]
    grind

/-- Cross-multiplied decrease of excluded count divided by grid size.
The common positive factorial cancels, so no division is used. -/
theorem excluded_decreases (d u : Nat) (hd : 4 ≤ d) (hu : 1 ≤ u) :
    rising (u+1) d * (u+1)^d < rising u d * (u+2)^d := by
  have h := ratio_all d (u+1) hd (by omega)
  rw [show u+1+d-1 = u+d by omega, show u+1-1 = u by omega] at h
  have hp := rising_pos u d (by omega)
  have h' := Nat.mul_lt_mul_of_pos_right h hp
  apply Nat.lt_of_mul_lt_mul_left (a := u)
  calc
    u * (rising (u+1) d * (u+1)^d) = (u+d)*(u+1)^d*rising u d := by
      rw [← Nat.mul_assoc, rising_shift]
      ac_rfl
    _ < u*(u+2)^d*rising u d := h'
    _ = u*(rising u d*(u+2)^d) := by ac_rfl

-- Literal lattice points, not only a formula with preassigned counts.
def grid4 (s : Nat) : List (Nat × Nat × Nat × Nat) :=
  (List.range (s+1)).flatMap fun a =>
  (List.range (s+1)).flatMap fun b =>
  (List.range (s+1)).flatMap fun c =>
  (List.range (s+1)).map fun d => (a,b,c,d)

def inside4 (s : Nat) (p : Nat × Nat × Nat × Nat) : Prop :=
  p.1 ≤ s ∧ p.2.1 ≤ s ∧ p.2.2.1 ≤ s ∧ p.2.2.2 ≤ s ∧
  p.1+p.2.1+p.2.2.1+p.2.2.2 ≤ 3*s

def points4 (s : Nat) := (grid4 s).filter fun p =>
  p.1+p.2.1+p.2.2.1+p.2.2.2 ≤ 3*s

theorem mem_points4 (s : Nat) (p : Nat × Nat × Nat × Nat) :
    p ∈ points4 s ↔ inside4 s p := by
  rcases p with ⟨a,b,c,d⟩
  simp [points4, grid4, inside4, List.mem_filter, List.mem_flatMap, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨⟨a',ha,b',hb,c',hc,d',hd,rfl,rfl,rfl,rfl⟩,hs⟩
    exact ⟨by omega,by omega,by omega,by omega,hs⟩
  · rintro ⟨ha,hb,hc,hd,hs⟩
    exact ⟨⟨a,by omega,b,by omega,c,by omega,d,by omega,rfl,rfl,rfl,rfl⟩,hs⟩

theorem nodup_grid4 (s : Nat) : (grid4 s).Nodup := by
  unfold grid4
  rw [List.Nodup, List.pairwise_flatMap]
  constructor
  · intro a _
    rw [List.pairwise_flatMap]
    constructor
    · intro b _
      rw [List.pairwise_flatMap]
      constructor
      · intro c _
        exact List.Pairwise.map (fun d => (a,b,c,d)) (by intro x y h he; exact h (congrArg (fun p : Nat × Nat × Nat × Nat => p.2.2.2) he)) List.nodup_range
      · refine List.Pairwise.imp (l := List.range (s+1)) ?_ List.nodup_range
        intro c c' h x hx y hy he
        rcases List.mem_map.mp hx with ⟨u,_,rfl⟩
        rcases List.mem_map.mp hy with ⟨v,_,rfl⟩
        exact h (congrArg (fun p : Nat × Nat × Nat × Nat => p.2.2.1) he)
    · refine List.Pairwise.imp (l := List.range (s+1)) ?_ List.nodup_range
      intro b b' h x hx y hy he
      rcases List.mem_flatMap.mp hx with ⟨c,_,hx⟩
      rcases List.mem_flatMap.mp hy with ⟨c',_,hy⟩
      rcases List.mem_map.mp hx with ⟨u,_,rfl⟩
      rcases List.mem_map.mp hy with ⟨v,_,rfl⟩
      exact h (congrArg (fun p : Nat × Nat × Nat × Nat => p.2.1) he)
  · refine List.Pairwise.imp (l := List.range (s+1)) ?_ List.nodup_range
    intro a a' h x hx y hy he
    rcases List.mem_flatMap.mp hx with ⟨b,_,hx⟩
    rcases List.mem_flatMap.mp hy with ⟨b',_,hy⟩
    rcases List.mem_flatMap.mp hx with ⟨c,_,hx⟩
    rcases List.mem_flatMap.mp hy with ⟨c',_,hy⟩
    rcases List.mem_map.mp hx with ⟨u,_,rfl⟩
    rcases List.mem_map.mp hy with ⟨v,_,rfl⟩
    exact h (congrArg (fun p : Nat × Nat × Nat × Nat => p.1) he)

theorem nodup_points4 (s : Nat) : (points4 s).Nodup := by
  exact List.Pairwise.filter _ (nodup_grid4 s)

def count4 (s : Nat) := (points4 s).length

theorem actual_counts : count4 1 = 15 ∧ count4 2 = 76 ∧ count4 3 = 241 := by decide

theorem source_violation : count4 1 * 3^4 < count4 2 * 2^4 := by decide

theorem multiple_violation : count4 1 * 4^4 < count4 3 * 2^4 := by decide

#print axioms ratio_four
#print axioms ratio_all
#print axioms interval_increase
#print axioms rising_pos
#print axioms rising_shift
#print axioms excluded_decreases
#print axioms mem_points4
#print axioms nodup_grid4
#print axioms nodup_points4
#print axioms actual_counts
#print axioms source_violation
#print axioms multiple_violation

end Antiblocking45
