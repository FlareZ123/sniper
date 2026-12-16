import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def moore (k : Nat) : Nat := 3 * 2^k - 2
def cycleBall (l k : Nat) : Nat :=
  ((List.range l).map fun j =>
    let d := min j (l-j)
    if d ≤ k then 2^(k-d) else 0).sum
def ucDef (l k t : Nat) : Nat :=
  if t ≤ k then moore (k-t) - cycleBall l (k-t) else 0
def ucCost (l t : Nat) : Nat :=
  ((List.range 5).map fun k => ucDef l k t).sum
theorem ucTable :
  (List.range' 3 6).map (fun l => (List.range 3).map (ucCost l)) =
  [[22,8,2], [15,5,1], [8,2,0], [5,1,0], [2,0,0], [1,0,0]] := by decide
def pen (t s : Nat) : Int :=
  (16 : Int) * t + 4 * s - (if t=1 ∧ s=0 then 10 else 0) - (if t=0 ∧ s=1 then 9 else 0)
def lower (n tx sx ty sy : Nat) : Int :=
  let ax := max (14*tx+10*sx) (56-n-(2*ty+sy))
  let ay := max (14*ty+10*sy) (56-n-(2*tx+sx))
  (7 : Int)*(ax+ay) - pen tx sx - pen ty sy
def profiles : List (Nat × Nat) :=
  ((List.range 4).flatMap fun t => (List.range 7).map fun s => (t,s)).filter
    fun p => 2*p.1+p.2 ≤ 6
theorem profiles_count : profiles.length = 16 := by decide
def bounds (n : Nat) : List Int :=
  profiles.flatMap fun p => profiles.map fun q => lower n p.1 p.2 q.1 q.2
theorem all44 : (bounds 44).all (fun v => 162 ≤ v) = true := by decide
theorem all46 : (bounds 46).all (fun v => 138 ≤ v) = true := by decide
theorem attains44 : (bounds 44).contains 162 = true := by decide
theorem attains46 : (bounds 46).contains 138 = true := by decide
theorem valid_profile (t s : Nat) (h : 2*t+s ≤ 6) : (t,s) ∈ profiles := by
  simp [profiles, List.mem_filter, List.mem_flatMap, List.mem_map, List.mem_range]
  omega
theorem bound_of_valid44 (tx sx ty sy : Nat) (hx : 2*tx+sx ≤ 6) (hy : 2*ty+sy ≤ 6) :
    (162 : Int) ≤ lower 44 tx sx ty sy := by
  have hmem : lower 44 tx sx ty sy ∈ bounds 44 := by
    simp only [bounds, List.mem_flatMap, List.mem_map]
    exact ⟨(tx,sx), valid_profile tx sx hx, (ty,sy), valid_profile ty sy hy, rfl⟩
  have h := List.all_eq_true.mp all44 _ hmem
  simpa using h
theorem bound_of_valid46 (tx sx ty sy : Nat) (hx : 2*tx+sx ≤ 6) (hy : 2*ty+sy ≤ 6) :
    (138 : Int) ≤ lower 46 tx sx ty sy := by
  have hmem : lower 46 tx sx ty sy ∈ bounds 46 := by
    simp only [bounds, List.mem_flatMap, List.mem_map]
    exact ⟨(tx,sx), valid_profile tx sx hx, (ty,sy), valid_profile ty sy hy, rfl⟩
  have h := List.all_eq_true.mp all46 _ hmem
  simpa using h
theorem other_orders :
  ([48,50,52,54] : List Nat).map (fun n => (bounds n).min?) =
    [some 112, some 84, some 56, some 28] := by decide
#print axioms ucTable
#print axioms profiles_count
#print axioms all44
#print axioms all46
#print axioms attains44
#print axioms attains46
#print axioms valid_profile
#print axioms bound_of_valid44
#print axioms bound_of_valid46
#print axioms other_orders
