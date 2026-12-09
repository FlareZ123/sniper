import Std
namespace SurplusFour24

def dot : List Nat -> List Nat -> Nat
  | a::as, b::bs => a*b + dot as bs
  | _, _ => 0

def combine (u : Nat) : List Nat -> List Nat -> List Nat
  | a::as, b::bs => (u*a+b)::combine u as bs
  | _, _ => []

theorem dot_combine (u : Nat) (a b c : List Nat) (h : b.length = c.length) :
    dot a (combine u b c) = u * dot a b + dot a c := by
  induction a generalizing b c with
  | nil => simp [dot]
  | cons x xs ih =>
    cases b with
    | nil => cases c <;> simp_all [dot, combine]
    | cons y ys =>
      cases c with
      | nil => simp at h
      | cons z zs =>
        simp only [List.length_cons, Nat.succ.injEq] at h
        simp [dot, combine, ih ys zs h, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem sum_combine (u : Nat) (a b : List Nat) (h : a.length = b.length) :
    (combine u a b).sum = u*a.sum + b.sum := by
  induction a generalizing b with
  | nil => cases b <;> simp_all [combine]
  | cons x xs ih =>
    cases b with
    | nil => simp at h
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp [combine, ih ys h, Nat.mul_add, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem cap_scale (u d k0 : Nat) (a w w0 : List Nat)
    (hlen : w.length = w0.length) (h1 : dot a w = d) (h2 : dot a w0 <= k0) :
    dot a (combine u w w0) <= u*d + k0 := by
  rw [dot_combine u a w w0 hlen, h1]
  omega

theorem degree_scale (v d f0 : Nat) (a z z0 : List Nat)
    (hlen : z.length = z0.length) (h1 : dot a z = d) (h2 : f0 <= dot a z0) :
    v*d + f0 <= dot a (combine v z z0) := by
  rw [dot_combine v a z z0 hlen, h1]
  omega

theorem weight_sum_scale (u d q a k0 : Nat) (w w0 : List Nat)
    (hlen : w.length = w0.length) (h1 : w.sum = q*d+a)
    (h2 : w0.sum = q*k0 + a*k0/d) :
    (combine u w w0).sum = q*(u*d+k0) + u*a+a*k0/d := by
  rw [sum_combine u w w0 hlen, h1, h2]
  simp [Nat.mul_add, Nat.mul_left_comm, Nat.mul_assoc, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

structure Template where
  q : Nat
  a : Nat
  d : Nat
  w : List Nat
  rows : List (List Nat)
  z : List Nat
  ws : List (List Nat)
  zs : List (List Nat)

def cols (n : Nat) (rows : List (List Nat)) : List (List Nat) :=
  (List.range n).map (fun i => rows.map (fun r => r[i]?.getD 0))

def check (T : Template) : Bool :=
  let C := cols T.w.length T.rows
  T.d > 0 && T.a > 0 && T.a < T.d && T.w.length <= T.q+4 &&
  T.w.all (fun x => x > 0) && T.z.all (fun x => x > 0) &&
  T.rows.length == T.z.length &&
  T.rows.all (fun r => r.length == T.w.length && r.all (fun x => x <= 1)) &&
  T.w.sum == T.q*T.d+T.a && T.z.sum == T.q*T.d+T.a &&
  T.rows.all (fun r => dot r T.w == T.d) &&
  C.all (fun c => dot c T.z == T.d) &&
  T.ws.length == T.d && T.zs.length == T.d &&
  (List.range T.d).all (fun k0 =>
    let w0 := T.ws[k0]?.getD []
    w0.length == T.w.length && w0.sum == T.q*k0+T.a*k0/T.d &&
    T.rows.all (fun r => dot r w0 <= k0)) &&
  (List.range T.d).all (fun f0 =>
    let z0 := T.zs[f0]?.getD []
    z0.length == T.z.length && z0.sum == T.q*f0+(T.a*f0+T.d-1)/T.d &&
    C.all (fun c => f0 <= dot c z0))

def t1_4 : Template := {
  q := 1, a := 1, d := 4,
  w := [1, 1, 1, 1, 1],
  rows := [[0, 1, 1, 1, 1], [1, 0, 1, 1, 1], [1, 1, 0, 1, 1], [1, 1, 1, 0, 1], [1, 1, 1, 1, 0]],
  z := [1, 1, 1, 1, 1],
  ws := [[0, 0, 0, 0, 0], [0, 0, 0, 0, 1], [0, 0, 0, 0, 2], [0, 0, 0, 0, 3]],
  zs := [[0, 0, 0, 0, 0], [0, 0, 0, 1, 1], [0, 0, 1, 1, 1], [0, 1, 1, 1, 1]] }
theorem t1_4_checked : check t1_4 = true := by decide

def t2_5 : Template := {
  q := 1, a := 2, d := 5,
  w := [2, 2, 1, 1, 1],
  rows := [[0, 1, 1, 1, 1], [1, 0, 1, 1, 1], [1, 1, 0, 0, 1], [1, 1, 0, 1, 0], [1, 1, 1, 0, 0]],
  z := [2, 2, 1, 1, 1],
  ws := [[0, 0, 0, 0, 0], [0, 0, 0, 0, 1], [0, 0, 0, 0, 2], [1, 1, 0, 1, 1], [1, 1, 0, 1, 2]],
  zs := [[0, 0, 0, 0, 0], [0, 1, 0, 0, 1], [1, 1, 0, 0, 1], [0, 2, 1, 1, 1], [1, 2, 1, 1, 1]] }
theorem t2_5_checked : check t2_5 = true := by decide

def t3_5 : Template := {
  q := 1, a := 3, d := 5,
  w := [3, 2, 1, 1, 1],
  rows := [[0, 1, 1, 1, 1], [1, 1, 0, 0, 0], [1, 0, 0, 1, 1], [1, 0, 1, 0, 1], [1, 0, 1, 1, 0]],
  z := [3, 2, 1, 1, 1],
  ws := [[0, 0, 0, 0, 0], [0, 0, 0, 0, 1], [1, 1, 0, 0, 1], [1, 0, 1, 1, 1], [2, 1, 1, 1, 1]],
  zs := [[0, 0, 0, 0, 0], [1, 0, 0, 0, 1], [1, 1, 0, 1, 1], [2, 1, 0, 1, 1], [2, 2, 1, 1, 1]] }
theorem t3_5_checked : check t3_5 = true := by decide

def t3_4 : Template := {
  q := 1, a := 3, d := 4,
  w := [3, 1, 1, 1, 1],
  rows := [[0, 1, 1, 1, 1], [1, 0, 0, 0, 1], [1, 0, 0, 1, 0], [1, 0, 1, 0, 0], [1, 1, 0, 0, 0]],
  z := [3, 1, 1, 1, 1],
  ws := [[0, 0, 0, 0, 0], [0, 0, 0, 0, 1], [1, 0, 0, 1, 1], [2, 0, 1, 1, 1]],
  zs := [[0, 0, 0, 0, 0], [1, 0, 0, 0, 1], [2, 0, 0, 0, 2], [2, 1, 1, 1, 1]] }
theorem t3_4_checked : check t3_4 = true := by decide

def t4_5 : Template := {
  q := 1, a := 4, d := 5,
  w := [2, 1, 1, 2, 3],
  rows := [[0, 0, 0, 1, 1], [0, 1, 1, 0, 1], [1, 0, 0, 0, 1], [1, 0, 1, 1, 0], [1, 1, 0, 1, 0]],
  z := [1, 3, 1, 2, 2],
  ws := [[0, 0, 0, 0, 0], [0, 0, 0, 0, 1], [0, 0, 1, 1, 1], [0, 1, 1, 2, 1], [1, 1, 1, 2, 2]],
  zs := [[0, 0, 0, 0, 0], [0, 1, 0, 0, 1], [0, 1, 1, 1, 1], [0, 2, 1, 1, 2], [0, 2, 2, 2, 2]] }
theorem t4_5_checked : check t4_5 = true := by decide

def t1_5 : Template := {
  q := 2, a := 1, d := 5,
  w := [1, 1, 1, 2, 2, 4],
  rows := [[1, 1, 1, 1, 0, 0], [1, 1, 1, 0, 1, 0], [0, 1, 0, 1, 1, 0], [0, 0, 1, 1, 1, 0], [1, 0, 0, 0, 0, 1], [0, 0, 1, 0, 0, 1]],
  z := [1, 1, 3, 1, 3, 2],
  ws := [[0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 1], [0, 0, 0, 0, 2, 2], [0, 0, 0, 0, 3, 3], [0, 0, 0, 0, 4, 4]],
  zs := [[0, 0, 0, 0, 0, 0], [0, 0, 1, 0, 1, 1], [0, 1, 1, 1, 1, 1], [0, 1, 2, 1, 2, 1], [1, 1, 2, 1, 2, 2]] }
theorem t1_5_checked : check t1_5 = true := by decide

def t1_6 : Template := {
  q := 2, a := 1, d := 6,
  w := [1, 1, 1, 3, 3, 4],
  rows := [[1, 1, 1, 1, 0, 0], [1, 1, 1, 0, 1, 0], [0, 0, 0, 1, 1, 0], [1, 1, 0, 0, 0, 1], [1, 0, 1, 0, 0, 1], [0, 1, 1, 0, 0, 1]],
  z := [1, 1, 5, 2, 2, 2],
  ws := [[0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 1], [0, 0, 0, 0, 2, 2], [0, 0, 0, 0, 3, 3], [0, 0, 0, 0, 4, 4], [0, 0, 0, 0, 5, 5]],
  zs := [[0, 0, 0, 0, 0, 0], [0, 0, 1, 0, 1, 1], [0, 0, 2, 1, 1, 1], [0, 1, 3, 1, 1, 1], [1, 1, 3, 0, 2, 2], [1, 1, 4, 1, 2, 2]] }
theorem t1_6_checked : check t1_6 = true := by decide

def t1_7 : Template := {
  q := 2, a := 1, d := 7,
  w := [1, 1, 2, 3, 3, 5],
  rows := [[1, 1, 1, 1, 0, 0], [1, 1, 1, 0, 1, 0], [1, 0, 0, 1, 1, 0], [0, 1, 0, 1, 1, 0], [1, 1, 0, 0, 0, 1], [0, 0, 1, 0, 0, 1]],
  z := [1, 1, 3, 3, 2, 5],
  ws := [[0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 1], [0, 0, 0, 0, 2, 2], [0, 0, 0, 0, 3, 3], [0, 0, 0, 0, 4, 4], [0, 0, 0, 0, 5, 5], [0, 0, 0, 0, 6, 6]],
  zs := [[0, 0, 0, 0, 0, 0], [0, 0, 0, 1, 1, 1], [0, 0, 1, 1, 1, 2], [0, 1, 1, 2, 1, 2], [0, 1, 2, 2, 1, 3], [1, 1, 1, 3, 2, 3], [1, 1, 2, 3, 2, 4]] }
theorem t1_7_checked : check t1_7 = true := by decide

def t2_7 : Template := {
  q := 2, a := 2, d := 7,
  w := [1, 1, 2, 3, 4, 5],
  rows := [[1, 1, 1, 1, 0, 0], [1, 0, 1, 0, 1, 0], [0, 1, 1, 0, 1, 0], [0, 0, 0, 1, 1, 0], [1, 1, 0, 0, 0, 1], [0, 0, 1, 0, 0, 1]],
  z := [2, 1, 1, 5, 4, 3],
  ws := [[0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 1], [0, 0, 0, 0, 2, 2], [0, 0, 0, 0, 3, 3], [0, 1, 1, 2, 2, 3], [0, 1, 1, 2, 3, 4], [0, 1, 1, 2, 4, 5]],
  zs := [[0, 0, 0, 0, 0, 0], [0, 0, 0, 1, 1, 1], [1, 0, 0, 2, 1, 1], [1, 0, 1, 2, 2, 1], [1, 0, 1, 3, 3, 2], [1, 1, 1, 4, 3, 2], [2, 0, 2, 4, 4, 2]] }
theorem t2_7_checked : check t2_7 = true := by decide

def t1_8 : Template := {
  q := 2, a := 1, d := 8,
  w := [1, 2, 2, 3, 4, 5],
  rows := [[1, 1, 1, 1, 0, 0], [0, 1, 1, 0, 1, 0], [1, 0, 0, 1, 1, 0], [1, 1, 0, 0, 0, 1], [1, 0, 1, 0, 0, 1], [0, 0, 0, 1, 0, 1]],
  z := [1, 5, 3, 2, 2, 4],
  ws := [[0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 1], [0, 0, 0, 0, 2, 2], [0, 0, 0, 0, 3, 3], [0, 0, 0, 0, 4, 4], [0, 0, 0, 0, 5, 5], [0, 0, 0, 0, 6, 6], [0, 0, 0, 0, 7, 7]],
  zs := [[0, 0, 0, 0, 0, 0], [0, 0, 1, 1, 1, 0], [0, 1, 1, 1, 1, 1], [0, 2, 1, 1, 1, 2], [0, 3, 2, 1, 1, 2], [1, 2, 3, 2, 2, 1], [1, 3, 3, 2, 2, 2], [1, 4, 3, 2, 2, 3]] }
theorem t1_8_checked : check t1_8 = true := by decide

#print axioms t1_4_checked
#print axioms t2_5_checked
#print axioms t3_5_checked
#print axioms t3_4_checked
#print axioms t4_5_checked
#print axioms t1_5_checked
#print axioms t1_6_checked
#print axioms t1_7_checked
#print axioms t2_7_checked
#print axioms t1_8_checked
#print axioms dot_combine
#print axioms sum_combine
#print axioms cap_scale
#print axioms degree_scale
#print axioms weight_sum_scale
end SurplusFour24
