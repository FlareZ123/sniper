import Std

namespace Agent54

-- A binary projective basis is three nonzero 3-bit column vectors.
-- Pack (a,b,c) as 64*a + 8*b + c. The canonical basis (1,2,4) is 84.
def start : Nat := 84

def step (s : Nat) (t : Bool) : Nat :=
  let a := s / 64
  let b := s / 8 % 8
  let c := s % 8
  64*b + 8*c + (if t then a ^^^ b else a)

def reach : Nat → List Nat
  | 0 => [start]
  | n+1 => (reach n).flatMap (fun s => [step s false, step s true])

-- All 2^11 choices are included; this is kernel-reduced decidability,
-- not native_decide or an assumed external certificate.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_closed_walk_eleven : start ∉ reach 11 := by decide

-- Reverse chronological words enumerate the same set of all transition choices.
def run : List Bool → Nat
  | [] => start
  | t::ts => step (run ts) t

theorem run_mem_reach (w : List Bool) : run w ∈ reach w.length := by
  induction w with
  | nil => simp [run, reach]
  | cons t ts ih =>
    simp only [run, List.length_cons, reach]
    apply List.mem_flatMap.mpr
    refine ⟨run ts, ih, ?_⟩
    cases t <;> simp

theorem no_closed_word_eleven (w : List Bool) (h : w.length = 11) : run w ≠ start := by
  intro eq
  have hm := run_mem_reach w
  rw [h, eq] at hm
  exact no_closed_walk_eleven hm

#print axioms no_closed_word_eleven

end Agent54
