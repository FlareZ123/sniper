import ThreeStack
namespace ThreeStack
def appendInput (s : State) (tail : List Nat) : State := { s with input := s.input ++ tail }
theorem step_appendInput {s t : State} {tail : List Nat} (h : Step s t) :
    Step (appendInput s tail) (appendInput t tail) := by
  cases h with
  | push xs first second third output x => simpa [appendInput] using (Step.push (xs ++ tail) first second third output x)
  | transfer12 input xs second third output x => simpa [appendInput] using (Step.transfer12 (input ++ tail) xs second third output x)
  | transfer23 input first xs third output x => simpa [appendInput] using (Step.transfer23 (input ++ tail) first xs third output x)
  | emit input first second xs output x hx => simpa [appendInput] using (Step.emit (input ++ tail) first second xs output x hx)
theorem run_appendInput {s t : State} {tail : List Nat} {n : Nat} (h : Run s n t) :
    Run (appendInput s tail) n (appendInput t tail) := by
  induction h with
  | refl s => exact Run.refl (appendInput s tail)
  | tail hstep hrun ih => exact Run.tail (step_appendInput hstep) ih
theorem run_trans {s t u : State} {n m : Nat} (h₁ : Run s n t) (h₂ : Run t m u) :
    Run s (n + m) u := by
  induction h₁ generalizing u m with
  | refl => simpa using h₂
  | tail hstep hrest ih => simpa [Nat.add_assoc, Nat.add_comm] using (Run.tail hstep (ih h₂))
def range1 : Nat → List Nat
  | 0 => []
  | n + 1 => range1 n ++ [n + 1]
theorem length_range1 (n : Nat) : (range1 n).length = n := by
  induction n with
  | zero => simp [range1]
  | succ n ih => simp [range1, ih]
def shiftState (m : Nat) (base : List Nat) (s : State) : State :=
  ⟨s.input.map (fun x => x + m), s.first.map (fun x => x + m), s.second.map (fun x => x + m),
   s.third.map (fun x => x + m), base ++ s.output.map (fun x => x + m)⟩
theorem step_shiftState {s t : State} {m : Nat} {base : List Nat} (hlen : base.length = m) (h : Step s t) :
    Step (shiftState m base s) (shiftState m base t) := by
  cases h with
  | push xs first second third output x =>
      simpa [shiftState, List.map_cons] using
        (Step.push (xs.map (fun x => x + m)) (first.map (fun x => x + m)) (second.map (fun x => x + m))
          (third.map (fun x => x + m)) (base ++ output.map (fun x => x + m)) (x + m))
  | transfer12 input xs second third output x =>
      simpa [shiftState, List.map_cons] using
        (Step.transfer12 (input.map (fun x => x + m)) (xs.map (fun x => x + m)) (second.map (fun x => x + m))
          (third.map (fun x => x + m)) (base ++ output.map (fun x => x + m)) (x + m))
  | transfer23 input first xs third output x =>
      simpa [shiftState, List.map_cons] using
        (Step.transfer23 (input.map (fun x => x + m)) (first.map (fun x => x + m)) (xs.map (fun x => x + m))
          (third.map (fun x => x + m)) (base ++ output.map (fun x => x + m)) (x + m))
  | emit input first second xs output x hx =>
      have hEmit : x + m = (base ++ output.map (fun x => x + m)).length + 1 := by
        simp [List.length_append, List.length_map, hlen]
        omega
      simpa [shiftState, List.map_cons] using
        (Step.emit (input.map (fun x => x + m)) (first.map (fun x => x + m)) (second.map (fun x => x + m))
          (xs.map (fun x => x + m)) (base ++ output.map (fun x => x + m)) (x + m) hEmit)
theorem run_shiftState {s t : State} {n m : Nat} {base : List Nat} (hlen : base.length = m) (h : Run s n t) :
    Run (shiftState m base s) n (shiftState m base t) := by
  induction h with
  | refl s => exact Run.refl (shiftState m base s)
  | tail hstep hrun ih => exact Run.tail (step_shiftState hlen hstep) ih
theorem range1_append_shift (m n : Nat) :
    range1 m ++ (range1 n).map (fun x => x + m) = range1 (m + n) := by
  induction n with
  | zero => simp [range1]
  | succ n ih =>
      rw [Nat.add_succ]
      simp only [range1, List.map_append, List.map_cons, List.map_nil]
      rw [← List.append_assoc, ih]
      simp [Nat.add_assoc, Nat.add_comm]
def Sorted3 (xs : List Nat) (n : Nat) : Prop :=
  ∃ steps, Run ⟨xs, [], [], [], []⟩ steps ⟨[], [], [], [], range1 n⟩
theorem directSum_sorted {α β : List Nat} {m n : Nat} (ha : Sorted3 α m) (hb : Sorted3 β n) :
    Sorted3 (α ++ β.map (fun x => x + m)) (m + n) := by
  rcases ha with ⟨aSteps, ha⟩
  rcases hb with ⟨bSteps, hb⟩
  let firstStart : State := ⟨α ++ β.map (fun x => x + m), [], [], [], []⟩
  let firstEnd : State := ⟨β.map (fun x => x + m), [], [], [], range1 m⟩
  have hfirst : Run firstStart aSteps firstEnd := by
    simpa [firstStart, firstEnd, appendInput] using (run_appendInput (tail := β.map (fun x => x + m)) ha)
  have hsecond : Run firstEnd bSteps ⟨[], [], [], [], range1 m ++ (range1 n).map (fun x => x + m)⟩ := by
    have hs := run_shiftState (m := m) (base := range1 m) (length_range1 m) hb
    simpa [firstEnd, shiftState, range1] using hs
  have htotal := run_trans hfirst hsecond
  refine ⟨aSteps + bSteps, ?_⟩
  simpa [firstStart, firstEnd, range1_append_shift] using htotal
theorem unsorted_directSum_has_unsorted_component {α β : List Nat} {m n : Nat}
    (h : ¬ Sorted3 (α ++ β.map (fun x => x + m)) (m + n)) :
    ¬ Sorted3 α m ∨ ¬ Sorted3 β n := by
  by_cases ha : Sorted3 α m
  · right
    intro hb
    exact h (directSum_sorted ha hb)
  · exact Or.inl ha
end ThreeStack
