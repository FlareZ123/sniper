import Std

namespace A62Small37

/-! Small-field certificates for the literal 4-by-6 problem.
    GF(9) is represented by x+3y, with y^2=-1, x,y in F_3. -/

def add9 (a b : Nat) : Nat := (a%3+b%3)%3 + 3*((a/3+b/3)%3)
def mul9 (a b : Nat) : Nat := (a%3*(b%3)+2*(a/3)*(b/3))%3 +
  3*((a%3*(b/3)+(a/3)*(b%3))%3)
def neg9 (a : Nat) : Nat := mul9 2 a

def matrix9 : List (List Nat) := [
  [1,1,1,1,1,1],
  [3,7,8,6,4,5],
  [8,3,7,5,6,4],
  [7,8,3,4,5,6]]
def matrix11 : List (List Nat) := [
  [2,1,4,3,1,8],
  [9,1,10,9,4,1],
  [10,1,4,2,5,5],
  [7,1,2,5,7,8]]
def matrix11b : List (List Nat) := [
  [9,1,3,6,3,9],
  [6,1,3,8,4,7],
  [2,1,10,2,7,1],
  [8,1,6,9,9,7]]

def cols : List (List Nat) := (List.range 6).flatMap fun a =>
  ((List.range 6).filter (a < ·)).flatMap fun b =>
  ((List.range 6).filter (b < ·)).flatMap fun c =>
  ((List.range 6).filter (c < ·)).map fun d => [a,b,c,d]

def perms : List (List Nat) := (List.range 4).flatMap fun a =>
  ((List.range 4).filter (· != a)).flatMap fun b =>
  ((List.range 4).filter fun c => c != a && c != b).flatMap fun c =>
  ((List.range 4).filter fun d => d != a && d != b && d != c).map fun d => [a,b,c,d]

def inversions (perm : List Nat) : Nat :=
  ((List.range 4).flatMap fun i => (List.range 4).filter fun j =>
    i < j && perm[j]! < perm[i]!).length

def term (mul : Nat → Nat → Nat) (M : List (List Nat)) (cs perm : List Nat) : Nat :=
  (List.range 4).foldl (fun s i => mul s M[i]![cs[perm[i]!]!]!) 1

def minor (add mul : Nat → Nat → Nat) (neg : Nat → Nat) (signed : Bool)
    (M : List (List Nat)) (cs : List Nat) : Nat :=
  perms.foldl (fun s perm => add s (if signed && inversions perm % 2 == 1
    then neg (term mul M cs perm) else term mul M cs perm)) 0

def per9 := minor add9 mul9 neg9 false matrix9
def det9 := minor add9 mul9 neg9 true matrix9
def per11 (M : List (List Nat)) := minor (fun x y => (x+y)%11)
  (fun x y => (x*y)%11) (fun x => (11-x)%11) false M
def det11 (M : List (List Nat)) := minor (fun x y => (x+y)%11)
  (fun x y => (x*y)%11) (fun x => (11-x)%11) true M

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_cols : ∀ a b c d : Fin 6, a.val < b.val → b.val < c.val → c.val < d.val →
    [a.val,b.val,c.val,d.val] ∈ cols := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_perms : ∀ a b c d : Fin 4,
    a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    [a.val,b.val,c.val,d.val] ∈ perms := by decide

theorem enumeration_counts : cols.length = 15 ∧ perms.length = 24 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness9 : cols.map per9 = List.replicate 15 0 ∧
    (cols.map det9).all (· != 0) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness11 : cols.map (per11 matrix11) = List.replicate 15 0 ∧
    (cols.map (det11 matrix11)).all (· != 0) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness11b : cols.map (per11 matrix11b) = List.replicate 15 0 ∧
    (cols.map (det11 matrix11b)).all (· != 0) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem field9_closed : ∀ a b : Fin 9, add9 a.val b.val < 9 ∧ mul9 a.val b.val < 9 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem field9_laws : (∀ a b c : Fin 9,
    add9 (add9 a.val b.val) c.val = add9 a.val (add9 b.val c.val) ∧
    mul9 (mul9 a.val b.val) c.val = mul9 a.val (mul9 b.val c.val) ∧
    mul9 a.val (add9 b.val c.val) = add9 (mul9 a.val b.val) (mul9 a.val c.val)) ∧
    (∀ a b : Fin 9, add9 a.val b.val = add9 b.val a.val ∧ mul9 a.val b.val = mul9 b.val a.val) ∧
    (∀ a : Fin 9, add9 a.val 0 = a.val ∧ mul9 a.val 1 = a.val ∧
      add9 a.val (neg9 a.val) = 0 ∧ mul9 a.val 0 = 0 ∧
      (a.val ≠ 0 → ∃ b : Fin 9, mul9 a.val b.val = 1)) := by decide

#eval cols.map det9
#eval cols.map (det11 matrix11)
#print axioms all_cols
#print axioms all_perms
#print axioms enumeration_counts
#print axioms witness9
#print axioms witness11
#print axioms witness11b
#print axioms field9_closed
#print axioms field9_laws

end A62Small37
