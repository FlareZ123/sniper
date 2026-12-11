import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace FullereneRamanujan19

/-- Prime-power Ramanujan sum at an integer of exact p-adic valuation t.
    No primality hypothesis is needed for the algebraic recurrence below. -/
def ram (p : Int) : Nat → Nat → Int
  | 0, _ => 1
  | k+1, t => if k+1 ≤ t then p^k*(p-1) else if k=t then -p^k else 0

/-- Count of primitive solutions modulo p, for the split rank-16 form.
    Its nonzero gradient implies p^15 lifts per prescribed next digit. -/
def prim (p : Int) (t : Nat) : Int :=
  if t=0 then p^15-p^7 else p^15+(p-1)*p^7-1

/-- Abstract exact solution count, using the zero-vector and imprimitive
    recursion.  The prose argument establishes that actual congruence counts
    satisfy this recurrence for each prime, including two. -/
def cnt (p : Int) : Nat → Nat → Int
  | 0, _ => 1
  | 1, t => p^15 + p^7 * ram p 1 t
  | k+2, t => prim p t * p^(15*(k+1)) +
      if 2 ≤ t then p^16 * cnt p k (t-2) else 0

theorem ram_shift (p : Int) (k t : Nat) :
    ram p (k+3) (t+2) = p^2 * ram p (k+1) t := by
  have h1 : (k+3 ≤ t+2) ↔ (k+1 ≤ t) := by omega
  have h2 : (k+2=t+2) ↔ (k=t) := by omega
  simp only [ram,h1,h2,Int.pow_add]
  split
  · rw [Int.mul_comm (p^k) (p^2), Int.mul_assoc]
  · split <;> grind

theorem ram_vanish (p : Int) (k t : Nat) (ht : t<2) : ram p (k+3) t = 0 := by
  have h1 : ¬ k+3 ≤ t := by omega
  have h2 : k+2 ≠ t := by omega
  simp [ram,h1,h2]

/-- The exact one-step count difference is p^(7j) times the Ramanujan
    coefficient at p^j. This is equivalent to the full divisor expansion
    after dividing by p^(15j), and checks all p-adic valuation cases. -/
theorem count_difference (p : Int) (k t : Nat) :
    cnt p (k+1) t - p^15 * cnt p k t = p^(7*(k+1)) * ram p (k+1) t := by
  induction k using Nat.strongRecOn generalizing t with
  | ind k ih =>
    cases k with
    | zero => simp [cnt]; grind
    | succ k =>
      cases k with
      | zero =>
        cases t with
        | zero => simp [cnt, prim, ram]; grind
        | succ t =>
          cases t with
          | zero => simp [cnt, prim, ram]; grind
          | succ t =>
            simp [cnt,prim,ram]
            grind
      | succ k =>
        have hprev := ih k (by omega) (t-2)
        have e15 : 15*(k+2)=15*(k+1)+15 := by omega
        have e7 : 7*(k+3)=7*(k+1)+14 := by omega
        -- the two primitive contributions cancel, independently of t
        change cnt p (k+3) t - p^15*cnt p (k+2) t = _
        rw [cnt, cnt]
        rw [e15,Int.pow_add]
        by_cases ht : 2 ≤ t
        · obtain ⟨u, rfl⟩ : ∃ u : Nat, t=u+2 := ⟨t-2, by omega⟩
          have hu : 2 ≤ u+2 := by omega
          have hs : u+2-2=u := by omega
          simp only [ite_eq_left hu, hs] at *
          rw [ram_shift,e7,Int.pow_add]
          have hp : p^16=p^14*p^2 := by rw [←Int.pow_add]
          grind
        · have hz := ram_vanish p k t (by omega)
          rw [ite_eq_right ht,ite_eq_right ht,hz]
          grind

#print axioms ram_shift
#print axioms ram_vanish
#print axioms count_difference

end FullereneRamanujan19
