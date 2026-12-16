import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace RankNineProfileDirector

/-- All weakly decreasing occupancy profiles, including trailing zeros. -/
def profiles : Nat → Nat → Nat → List (List Nat)
  | 0, s, _ => if s = 0 then [[]] else []
  | n+1, s, cap => if s > (n+1)*cap then [] else (List.range (min s cap + 1)).flatMap fun x =>
      (profiles n (s-x) x).map (fun p => x :: p)

def SortedCap (cap : Nat) : List Nat → Prop
  | [] => True
  | x :: xs => x ≤ cap ∧ SortedCap x xs

theorem sorted_sum_bound (p : List Nat) (cap : Nat) (h : SortedCap cap p) :
    p.sum ≤ p.length * cap := by
  induction p generalizing cap with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ cap ∧ SortedCap x xs := h
    have hb := ih x hx.2
    have hm := Nat.mul_le_mul_left xs.length hx.1
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem profiles_complete (p : List Nat) (cap : Nat) (h : SortedCap cap p) :
    p ∈ profiles p.length p.sum cap := by
  induction p generalizing cap with
  | nil => simp [profiles]
  | cons x xs ih =>
    have hx : x ≤ cap ∧ SortedCap x xs := h
    have hb := sorted_sum_bound (x::xs) cap h
    simp only [List.length_cons, List.sum_cons] at hb ⊢
    simp only [profiles, ite_eq_right (by omega : ¬ x + xs.sum > (xs.length+1)*cap)]
    apply List.mem_flatMap.mpr
    refine ⟨x, List.mem_range.mpr (by omega), ?_⟩
    apply List.mem_map.mpr
    refine ⟨xs, ?_, rfl⟩
    have he : x + xs.sum - x = xs.sum := by omega
    rw [he]
    exact ih x hx.2

/-- The arithmetic conditions for one A fiber of size x in a quotient. -/
def allowed (a b x h : Nat) (p : List Nat) : Bool :=
  ((p.map (fun z => x*z-h)).sum ≤ a*b-512) &&
  (List.range (p.length+1)).all (fun t =>
    ((p.reverse.take t).map (fun z => h-x*z)).sum ≤ (a-x)*(p.take t).sum)

def refutes (a b x h q : Nat) : Bool :=
  (profiles q b 5).all (fun p => !(allowed a b x h p))

/-- Lift the complete finite Boolean check to any sorted profile. -/
theorem refutes_sound (a b x h q : Nat) (p : List Nat)
    (cert : refutes a b x h q = true) (len : p.length = q) (sum : p.sum = b)
    (sorted : SortedCap 5 p) : allowed a b x h p = false := by
  have hm := profiles_complete p 5 sorted
  rw [len,sum] at hm
  have hn := List.all_eq_true.mp cert p hm
  cases ht : allowed a b x h p <;> simp_all

-- Each test is at the first prohibited x. The mathematical monotonicity
-- argument extends it to every larger x. All checks use kernel decide.
theorem f5_20 : refutes 20 27 11 32 16 = true := by decide
theorem f5_21 : refutes 21 26 13 32 16 = true := by decide
theorem f5_22 : refutes 22 25 14 32 16 = true := by decide
theorem f5_23 : refutes 23 24 15 32 16 = true := by decide
theorem f5_24 : refutes 24 23 14 32 16 = true := by decide
theorem f5_25 : refutes 25 22 14 32 16 = true := by decide
theorem f5_26 : refutes 26 21 14 32 16 = true := by decide
theorem f5_27 : refutes 27 20 14 32 16 = true := by decide

end RankNineProfileDirector
#print axioms RankNineProfileDirector.profiles_complete
#print axioms RankNineProfileDirector.refutes_sound
#print axioms RankNineProfileDirector.f5_20
#print axioms RankNineProfileDirector.f5_21
#print axioms RankNineProfileDirector.f5_22
#print axioms RankNineProfileDirector.f5_23
#print axioms RankNineProfileDirector.f5_24
#print axioms RankNineProfileDirector.f5_25
#print axioms RankNineProfileDirector.f5_26
#print axioms RankNineProfileDirector.f5_27
