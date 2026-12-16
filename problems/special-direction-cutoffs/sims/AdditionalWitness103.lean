import Lean
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace AdditionalWitness103
abbrev Row := Nat × Nat × Nat
-- t = p denotes infinity.
def values (p d : Nat) (r : Row) : List Nat :=
  (List.range p).map (fun x => (r.2.1*x^d+r.2.2)%p)
def varianceNumer (p d n : Nat) (r : Row) : Nat :=
  ((values p d r).map (fun z => (max z n-min z n)^2)).foldl (·+·) 0
def moments (p d n : Nat) (rs : List Row) : Bool :=
  rs.all (fun r => ((values p d r).foldl (·+·) 0 == p*n) && (0 < varianceNumer p d n r)) &&
  ((rs.map (varianceNumer p d n)).foldl (·+·) 0 == p*n*(p-n))
def coefficients (p d : Nat) (rs : List Row) : Bool :=
  (List.range (d+1)).all (fun j => (((rs.map (fun r => if r.1 == p then (if j == d then r.2.1 else 0) else r.2.1*r.1^j)).foldl (·+·) 0)%p == 0))
def constants (p n : Nat) (rs : List Row) : Bool :=
  ((rs.map (fun r => r.2.2)).foldl (·+·) 0)%p == ((rs.length-1)*n)%p

def rows12 : List Row := [(43, 1, 21), (30, 6, 21), (41, 37, 21), (34, 7, 21), (0, 11, 0), (32, 42, 21), (19, 6, 21), (6, 37, 21), (1, 6, 21), (23, 6, 21), (14, 8, 21), (7, 6, 21)]
theorem cert12 : (rows12.map Prod.fst).Nodup ∧ rows12.length = 12 ∧ moments 43 7 21 rows12 = true ∧ coefficients 43 7 rows12 = true ∧ constants 43 21 rows12 = true := by decide
#print axioms cert12
def rows14 : List Row := [(61, 6, 0), (0, 18, 30), (1, 52, 30), (60, 52, 30), (2, 9, 30), (59, 9, 30), (3, 57, 30), (58, 57, 30), (5, 57, 30), (56, 57, 30), (10, 56, 30), (51, 56, 30), (25, 4, 30), (36, 4, 30)]
theorem cert14 : (rows14.map Prod.fst).Nodup ∧ rows14.length = 14 ∧ moments 61 10 30 rows14 = true ∧ coefficients 61 10 rows14 = true ∧ constants 61 30 rows14 = true := by decide
#print axioms cert14
def rows16 : List Row := [(67, 5, 33), (1, 9, 33), (29, 60, 33), (37, 65, 33), (4, 41, 66), (49, 50, 0), (14, 43, 0), (6, 9, 33), (40, 60, 33), (21, 65, 33), (9, 7, 33), (60, 2, 33), (65, 58, 33), (15, 58, 33), (33, 7, 33), (19, 2, 33)]
theorem cert16 : (rows16.map Prod.fst).Nodup ∧ rows16.length = 16 ∧ moments 67 11 33 rows16 = true ∧ coefficients 67 11 rows16 = true ∧ constants 67 33 rows16 = true := by decide
#print axioms cert16
def rows17 : List Row := [(61, 1, 30), (0, 1, 30), (1, 30, 60), (13, 30, 0), (47, 30, 0), (3, 11, 30), (39, 11, 30), (19, 11, 30), (7, 50, 30), (30, 50, 30), (24, 50, 30), (28, 1, 30), (59, 1, 30), (35, 1, 30), (36, 50, 30), (41, 50, 30), (45, 50, 30)]
theorem cert17 : (rows17.map Prod.fst).Nodup ∧ rows17.length = 17 ∧ moments 61 15 30 rows17 = true ∧ coefficients 61 15 rows17 = true ∧ constants 61 30 rows17 = true := by decide
#print axioms cert17
def rows19 : List Row := [(0, 25, 60), (1, 31, 60), (13, 31, 60), (47, 31, 60), (2, 31, 60), (26, 31, 60), (33, 31, 60), (3, 25, 60), (39, 25, 60), (19, 25, 0), (8, 30, 0), (43, 30, 0), (10, 30, 0), (14, 31, 0), (60, 31, 0), (48, 31, 0), (36, 47, 0), (41, 47, 0), (45, 47, 0)]
theorem cert19 : (rows19.map Prod.fst).Nodup ∧ rows19.length = 19 ∧ moments 61 15 30 rows19 = true ∧ coefficients 61 15 rows19 = true ∧ constants 61 30 rows19 = true := by decide
#print axioms cert19
def rows20 : List Row := [(73, 5, 36), (0, 62, 36), (1, 62, 36), (8, 62, 36), (64, 62, 36), (3, 68, 36), (24, 68, 36), (46, 68, 36), (18, 5, 36), (71, 5, 36), (57, 5, 36), (21, 39, 72), (22, 39, 0), (30, 39, 0), (35, 62, 36), (61, 62, 36), (50, 62, 36), (43, 11, 36), (52, 11, 36), (51, 11, 36)]
theorem cert20 : (rows20.map Prod.fst).Nodup ∧ rows20.length = 20 ∧ moments 73 18 36 rows20 = true ∧ coefficients 73 18 rows20 = true ∧ constants 73 36 rows20 = true := by decide
#print axioms cert20
def rows21 : List Row := [(0, 32, 72), (1, 42, 72), (27, 42, 72), (46, 42, 72), (72, 42, 72), (2, 31, 72), (54, 31, 72), (19, 31, 72), (71, 31, 0), (18, 34, 0), (48, 34, 0), (25, 34, 0), (55, 34, 0), (20, 28, 0), (29, 28, 0), (44, 28, 0), (53, 28, 0), (26, 3, 36), (45, 3, 36), (28, 3, 36), (47, 3, 36)]
theorem cert21 : (rows21.map Prod.fst).Nodup ∧ rows21.length = 21 ∧ moments 73 18 36 rows21 = true ∧ coefficients 73 18 rows21 = true ∧ constants 73 36 rows21 = true := by decide
#print axioms cert21
end AdditionalWitness103
