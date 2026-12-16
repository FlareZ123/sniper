import Std
namespace GeometrySages15
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Lexicographic enumeration: prefix a label not occurring in the suffix.
def arrangements : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => [1,2,3,4,5].flatMap fun a => ((arrangements n).filter (fun w => !w.contains a)).map (a::·)
def vc (a b c : Nat) : Nat := 36*a+6*b+c
def inc (p : List Nat) : List Nat :=
  let q := [0] ++ p ++ [0]
  (List.range 5).map fun i => vc (q[i]!) (q[i+1]!) (q[i+2]!)

-- Explicit literals make later kernel reductions independent of the cost
-- of regenerating the entire seating table on every lookup.
def rows : Array (List Nat) := #[
  [8, 51, 94, 137, 174],
  [8, 51, 95, 142, 204],
  [8, 52, 99, 167, 138],
  [8, 52, 101, 177, 198],
  [8, 53, 105, 202, 132],
  [8, 53, 106, 207, 162],
  [9, 56, 124, 101, 174],
  [9, 56, 125, 106, 204],
  [9, 58, 134, 161, 102],
  [9, 58, 137, 176, 192],
  [9, 59, 140, 196, 96],
  [9, 59, 142, 206, 156],
  [10, 62, 159, 95, 138],
  [10, 62, 161, 105, 198],
  [10, 63, 164, 125, 102],
  [10, 63, 167, 140, 192],
  [10, 65, 176, 195, 90],
  [10, 65, 177, 200, 120],
  [11, 68, 195, 94, 132],
  [11, 68, 196, 99, 162],
  [11, 69, 200, 124, 96],
  [11, 69, 202, 134, 156],
  [11, 70, 206, 159, 90],
  [11, 70, 207, 164, 120],
  [13, 81, 58, 137, 174],
  [13, 81, 59, 142, 204],
  [13, 82, 63, 167, 138],
  [13, 82, 65, 177, 198],
  [13, 83, 69, 202, 132],
  [13, 83, 70, 207, 162],
  [15, 91, 118, 65, 174],
  [15, 91, 119, 70, 204],
  [15, 94, 133, 155, 66],
  [15, 94, 137, 175, 186],
  [15, 95, 139, 190, 60],
  [15, 95, 142, 205, 150],
  [16, 97, 153, 59, 138],
  [16, 97, 155, 69, 198],
  [16, 99, 163, 119, 66],
  [16, 99, 167, 139, 186],
  [16, 101, 175, 189, 54],
  [16, 101, 177, 199, 114],
  [17, 103, 189, 58, 132],
  [17, 103, 190, 63, 162],
  [17, 105, 199, 118, 60],
  [17, 105, 202, 133, 150],
  [17, 106, 205, 153, 54],
  [17, 106, 207, 163, 114],
  [19, 116, 52, 101, 174],
  [19, 116, 53, 106, 204],
  [19, 118, 62, 161, 102],
  [19, 118, 65, 176, 192],
  [19, 119, 68, 196, 96],
  [19, 119, 70, 206, 156],
  [20, 121, 82, 65, 174],
  [20, 121, 83, 70, 204],
  [20, 124, 97, 155, 66],
  [20, 124, 101, 175, 186],
  [20, 125, 103, 190, 60],
  [20, 125, 106, 205, 150],
  [22, 133, 152, 53, 102],
  [22, 133, 155, 68, 192],
  [22, 134, 157, 83, 66],
  [22, 134, 161, 103, 186],
  [22, 137, 175, 188, 48],
  [22, 137, 176, 193, 78],
  [23, 139, 188, 52, 96],
  [23, 139, 190, 62, 156],
  [23, 140, 193, 82, 60],
  [23, 140, 196, 97, 150],
  [23, 142, 205, 152, 48],
  [23, 142, 206, 157, 78],
  [25, 152, 51, 95, 138],
  [25, 152, 53, 105, 198],
  [25, 153, 56, 125, 102],
  [25, 153, 59, 140, 192],
  [25, 155, 68, 195, 90],
  [25, 155, 69, 200, 120],
  [26, 157, 81, 59, 138],
  [26, 157, 83, 69, 198],
  [26, 159, 91, 119, 66],
  [26, 159, 95, 139, 186],
  [26, 161, 103, 189, 54],
  [26, 161, 105, 199, 114],
  [27, 163, 116, 53, 102],
  [27, 163, 119, 68, 192],
  [27, 164, 121, 83, 66],
  [27, 164, 125, 103, 186],
  [27, 167, 139, 188, 48],
  [27, 167, 140, 193, 78],
  [29, 175, 188, 51, 90],
  [29, 175, 189, 56, 120],
  [29, 176, 193, 81, 54],
  [29, 176, 195, 91, 114],
  [29, 177, 199, 116, 48],
  [29, 177, 200, 121, 78],
  [31, 188, 51, 94, 132],
  [31, 188, 52, 99, 162],
  [31, 189, 56, 124, 96],
  [31, 189, 58, 134, 156],
  [31, 190, 62, 159, 90],
  [31, 190, 63, 164, 120],
  [32, 193, 81, 58, 132],
  [32, 193, 82, 63, 162],
  [32, 195, 91, 118, 60],
  [32, 195, 94, 133, 150],
  [32, 196, 97, 153, 54],
  [32, 196, 99, 163, 114],
  [33, 199, 116, 52, 96],
  [33, 199, 118, 62, 156],
  [33, 200, 121, 82, 60],
  [33, 200, 124, 97, 150],
  [33, 202, 133, 152, 48],
  [33, 202, 134, 157, 78],
  [34, 205, 152, 51, 90],
  [34, 205, 153, 56, 120],
  [34, 206, 157, 81, 54],
  [34, 206, 159, 91, 114],
  [34, 207, 163, 116, 48],
  [34, 207, 164, 121, 78]
]
def views : List Nat := [8, 9, 10, 11, 13, 15, 16, 17, 19, 20, 22, 23, 25, 26, 27, 29, 31, 32, 33, 34, 48, 51, 52, 53, 54, 56, 58, 59, 60, 62, 63, 65, 66, 68, 69, 70, 78, 81, 82, 83, 90, 91, 94, 95, 96, 97, 99, 101, 102, 103, 105, 106, 114, 116, 118, 119, 120, 121, 124, 125, 132, 133, 134, 137, 138, 139, 140, 142, 150, 152, 153, 155, 156, 157, 159, 161, 162, 163, 164, 167, 174, 175, 176, 177, 186, 188, 189, 190, 192, 193, 195, 196, 198, 199, 200, 202, 204, 205, 206, 207]

theorem rows_correct : rows.toList = (arrangements 5).map inc := by decide
theorem seat_count : rows.size = 120 := by decide
theorem view_count : views.length = 100 := by decide
theorem view_table_correct : views = (List.range 216).filter (fun v => rows.toList.any (fun r => r.contains v)) := by decide
theorem view_table_covers : rows.toList.all (fun r => r.all (fun v => views.contains v)) = true := by decide
theorem view_table_nodup : views.Nodup := by decide

def star (v : Nat) : List (List Nat) := rows.toList.filter fun r => r.contains v
def common (r s : List Nat) : List Nat := r.filter (fun v => s.contains v)
def endpoint (v : Nat) : Bool := v / 36 == 0 || v % 6 == 0
def repGraph (v : Nat) : List (Nat × Nat) :=
  let rs := star v
  (List.range 6).flatMap fun i => (List.range 6).filterMap fun j =>
    if i < j && (common (rs[i]!) (rs[j]!)).length == 2 then some (i,j) else none
def degree (E : List (Nat × Nat)) (i : Nat) : Nat :=
  (E.filter fun e => e.1 == i || e.2 == i).length
def expand (E : List (Nat × Nat)) (Q : List Nat) : List Nat :=
  (List.range 6).filter fun i => Q.contains i || E.any (fun e =>
    (e.1 == i && Q.contains e.2) || (e.2 == i && Q.contains e.1))
def connected (E : List (Nat × Nat)) : Bool :=
  ((List.range 5).foldl (fun Q _ => expand E Q) [0]).length == 6

theorem row_distinct : rows.toList.all (fun r => r.length == 5 && decide r.Nodup) = true := by decide

def geometryOK (v : Nat) : Bool :=
  let E := repGraph v
  let rs := star v
  let others := views.filter (· != v)
  rs.length == 6 &&
  (List.range 6).all (fun i => degree E i == (if endpoint v then 1 else 2)) &&
  (if endpoint v then E.length == 3 else E.length == 6 && connected E) &&
  others.all (fun w => (rs.filter (fun r => r.contains w)).length <= 2) &&
  (others.filter (fun w => (rs.filter (fun r => r.contains w)).length == 2)).length == E.length

-- Geometry checks are split into literal view-code batches.
def batch (n : Nat) := (views.drop (10*n)).take 10
theorem batches_cover : (List.range 10).flatMap batch = views := by decide
theorem geo0 : (batch 0).all geometryOK = true := by decide
theorem geo1 : (batch 1).all geometryOK = true := by decide
theorem geo2 : (batch 2).all geometryOK = true := by decide
theorem geo3 : (batch 3).all geometryOK = true := by decide
theorem geo4 : (batch 4).all geometryOK = true := by decide
theorem geo5 : (batch 5).all geometryOK = true := by decide
theorem geo6 : (batch 6).all geometryOK = true := by decide
theorem geo7 : (batch 7).all geometryOK = true := by decide
theorem geo8 : (batch 8).all geometryOK = true := by decide
theorem geo9 : (batch 9).all geometryOK = true := by decide

def overlap (i j : Nat) : Nat := (common rows[i]! rows[j]!).length
def others (i : Nat) := (List.range 120).filter (i < ·)
def rowPairStats (i : Nat) : Nat × Nat × Bool :=
  let d := others i |>.map (overlap i)
  ((d.filter (· == 2)).length, (d.filter (· > 0)).length, d.all (· <= 2))
theorem pairs0 : let q := (List.range 10).map (fun i => rowPairStats (0+i)); (q.map (·.1)).sum = 35 ∧ (q.map (·.2.1)).sum = 184 ∧ q.all (·.2.2) = true := by decide
theorem pairs1 : let q := (List.range 10).map (fun i => rowPairStats (10+i)); (q.map (·.1)).sum = 35 ∧ (q.map (·.2.1)).sum = 166 ∧ q.all (·.2.2) = true := by decide
theorem pairs2 : let q := (List.range 10).map (fun i => rowPairStats (20+i)); (q.map (·.1)).sum = 23 ∧ (q.map (·.2.1)).sum = 145 ∧ q.all (·.2.2) = true := by decide
theorem pairs3 : let q := (List.range 10).map (fun i => rowPairStats (30+i)); (q.map (·.1)).sum = 32 ∧ (q.map (·.2.1)).sum = 142 ∧ q.all (·.2.2) = true := by decide
theorem pairs4 : let q := (List.range 10).map (fun i => rowPairStats (40+i)); (q.map (·.1)).sum = 28 ∧ (q.map (·.2.1)).sum = 126 ∧ q.all (·.2.2) = true := by decide
theorem pairs5 : let q := (List.range 10).map (fun i => rowPairStats (50+i)); (q.map (·.1)).sum = 11 ∧ (q.map (·.2.1)).sum = 107 ∧ q.all (·.2.2) = true := by decide
theorem pairs6 : let q := (List.range 10).map (fun i => rowPairStats (60+i)); (q.map (·.1)).sum = 29 ∧ (q.map (·.2.1)).sum = 103 ∧ q.all (·.2.2) = true := by decide
theorem pairs7 : let q := (List.range 10).map (fun i => rowPairStats (70+i)); (q.map (·.1)).sum = 12 ∧ (q.map (·.2.1)).sum = 84 ∧ q.all (·.2.2) = true := by decide
theorem pairs8 : let q := (List.range 10).map (fun i => rowPairStats (80+i)); (q.map (·.1)).sum = 8 ∧ (q.map (·.2.1)).sum = 68 ∧ q.all (·.2.2) = true := by decide
theorem pairs9 : let q := (List.range 10).map (fun i => rowPairStats (90+i)); (q.map (·.1)).sum = 17 ∧ (q.map (·.2.1)).sum = 65 ∧ q.all (·.2.2) = true := by decide
theorem pairs10 : let q := (List.range 10).map (fun i => rowPairStats (100+i)); (q.map (·.1)).sum = 5 ∧ (q.map (·.2.1)).sum = 44 ∧ q.all (·.2.2) = true := by decide
theorem pairs11 : let q := (List.range 10).map (fun i => rowPairStats (110+i)); (q.map (·.1)).sum = 5 ∧ (q.map (·.2.1)).sum = 26 ∧ q.all (·.2.2) = true := by decide

#print axioms rows_correct
#print axioms view_table_correct
#print axioms row_distinct
#print axioms geo0
#print axioms geo1
#print axioms geo2
#print axioms geo3
#print axioms geo4
#print axioms geo5
#print axioms geo6
#print axioms geo7
#print axioms geo8
#print axioms geo9
#print axioms pairs0
#print axioms pairs1
#print axioms pairs2
#print axioms pairs3
#print axioms pairs4
#print axioms pairs5
#print axioms pairs6
#print axioms pairs7
#print axioms pairs8
#print axioms pairs9
#print axioms pairs10
#print axioms pairs11
end GeometrySages15
