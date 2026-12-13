import Std

namespace ThreeStack

structure State where
  input : List Nat
  first : List Nat
  second : List Nat
  third : List Nat
  output : List Nat
  deriving Repr, DecidableEq

def mass (s : State) : Nat :=
  s.input.length + s.first.length + s.second.length + s.third.length + s.output.length

def progress (s : State) : Nat :=
  s.first.length + 2 * s.second.length + 3 * s.third.length + 4 * s.output.length

inductive Step : State → State → Prop where
  | push (xs first second third output x) :
      Step ⟨x :: xs, first, second, third, output⟩
           ⟨xs, x :: first, second, third, output⟩
  | transfer12 (input xs second third output x) :
      Step ⟨input, x :: xs, second, third, output⟩
           ⟨input, xs, x :: second, third, output⟩
  | transfer23 (input first xs third output x) :
      Step ⟨input, first, x :: xs, third, output⟩
           ⟨input, first, xs, x :: third, output⟩
  | emit (input first second xs output x)
      (h : x = output.length + 1) :
      Step ⟨input, first, second, x :: xs, output⟩
           ⟨input, first, second, xs, output ++ [x]⟩

@[simp] theorem mass_step {s t : State} (h : Step s t) : mass t = mass s := by
  cases h <;> simp [mass] <;> omega

@[simp] theorem progress_step {s t : State} (h : Step s t) :
    progress t = progress s + 1 := by
  cases h <;> simp [progress, List.length_append] <;> omega

theorem progress_le_four_mass (s : State) : progress s ≤ 4 * mass s := by
  simp [progress, mass]
  omega

inductive Run : State → Nat → State → Prop where
  | refl (s : State) : Run s 0 s
  | tail {s t u : State} {n : Nat} : Step s t → Run t n u → Run s (n + 1) u

theorem mass_run {s t : State} {n : Nat} (h : Run s n t) : mass t = mass s := by
  induction h with
  | refl => rfl
  | tail hstep hrun ih =>
      calc mass _ = mass _ := ih
           _ = mass _ := mass_step hstep

theorem progress_run {s t : State} {n : Nat} (h : Run s n t) :
    progress t = progress s + n := by
  induction h with
  | refl => simp
  | tail hstep hrun ih =>
      calc progress _ = progress _ + _ := ih
           _ = progress _ + (_ + 1) := by rw [progress_step hstep]; omega

theorem run_length_bound {s t : State} {n : Nat} (h : Run s n t) :
    n ≤ 4 * mass s - progress s := by
  have hp := progress_run h
  have hm := mass_run h
  have hb := progress_le_four_mass t
  rw [hm, hp] at hb
  omega

theorem run_length_bound_from_input {xs : List Nat} {t : State} {n : Nat}
    (h : Run ⟨xs, [], [], [], []⟩ n t) : n ≤ 4 * xs.length := by
  have hb := run_length_bound h
  simp [mass, progress] at hb
  omega

theorem run_length_eq_four_input {xs : List Nat} {t : State} {n : Nat}
    (h : Run ⟨xs, [], [], [], []⟩ n t)
    (ht : t.input = [] ∧ t.first = [] ∧ t.second = [] ∧ t.third = []) :
    n = 4 * xs.length := by
  have hp := progress_run h
  have hm := mass_run h
  have hfinal : progress t = 4 * mass t := by
    simp [progress, mass, ht]
  rw [hfinal, hm] at hp
  simp [progress, mass] at hp
  omega


theorem push_emit_commute (ys first second third output : List Nat) (x y : Nat)
    (hx : x = output.length + 1) :
    ∃ mid : State,
      Step ⟨ys, y :: first, second, x :: third, output⟩ mid ∧
      Step ⟨y :: ys, first, second, third, output ++ [x]⟩ mid := by
  refine ⟨⟨ys, y :: first, second, third, output ++ [x]⟩, ?_, ?_⟩
  · exact Step.emit ys (y :: first) second third output x hx
  · exact Step.push ys first second third (output ++ [x]) y

theorem transfer12_emit_commute (input xs second third output : List Nat) (x y : Nat)
    (hx : x = output.length + 1) :
    ∃ mid : State,
      Step ⟨input, xs, y :: second, x :: third, output⟩ mid ∧
      Step ⟨input, y :: xs, second, third, output ++ [x]⟩ mid := by
  refine ⟨⟨input, xs, y :: second, third, output ++ [x]⟩, ?_, ?_⟩
  · exact Step.emit input xs (y :: second) third output x hx
  · exact Step.transfer12 input xs second third (output ++ [x]) y

theorem transfer23_blocks_ready (third output : List Nat)
    (x y : Nat) (hx : x ≠ y) (hy : y = output.length + 1) :
    (x :: y :: third).head? ≠ some (output.length + 1) := by
  simp [hy]
  omega

end ThreeStack
