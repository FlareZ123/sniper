import Std

namespace CzechStrip45

def A : List (List Nat) :=
  [[1,0,1,1,1,0,0], [1,1,0,1,0,1,0], [0,0,1,0,1,1,0],
   [1,1,1,0,0,0,1], [0,0,1,1,0,0,1], [0,1,0,0,1,0,1],
   [1,0,0,0,0,1,1], [0,0,1,1,0,1,0]]
def w : List Nat := [2,3,4,5,6,7,8]
def z : List Nat := [4,8,6,2,5,7,3,0]
def U : List Nat := [0,0,0,1,1,1,1]
def V : List Nat := [0,1,1,1,1,1,1]
def E : List Nat := [0,0,0,0,0,0,1]
def dot (a b : List Nat) : Nat := (List.zipWith (· * ·) a b).sum
def cols (M : List (List Nat)) : List (List Nat) :=
  (List.range 7).map (fun i => M.map (fun r => r[i]!))
def add (a b : List Nat) : List Nat := List.zipWith (· + ·) a b
def scale (k : Nat) (a : List Nat) : List Nat := a.map (k * ·)
def W (j : Nat) : List Nat :=
  if j = 1 then E else if j % 2 = 0 then scale (j/2) U
  else add (scale ((j-3)/2) U) V

def stocks : List (List Nat) := [
 [0,0,0,0,0,0,0,0], [0,0,0,0,1,1,1,0], [0,1,1,0,1,1,1,0],
 [0,2,1,1,1,2,0,0], [0,3,2,1,1,2,0,0], [1,2,2,1,2,2,1,0],
 [1,3,2,1,2,3,1,0], [1,4,3,1,2,3,1,0], [1,5,3,2,2,4,0,0],
 [2,4,3,1,3,4,2,0], [2,5,4,1,3,4,2,0], [2,6,4,2,3,5,1,0],
 [3,6,4,1,4,5,2,0], [3,6,5,2,4,5,2,0], [3,7,5,2,4,6,2,0],
 [4,7,5,2,4,6,3,0], [4,7,5,2,4,7,3,1]]

theorem primitive : w.sum = 35 ∧ z.sum = 35 ∧
    A.map (fun r => dot r w) = [17,17,17,17,17,17,17,16] ∧
    (cols A).map (fun c => dot c z) = List.replicate 7 17 := by decide

def weightCheck (j : Nat) : Bool :=
  (W j).length == 7 && (A.all (fun r => dot r (W j) ≤ j)) &&
  (W j).sum == (2*j - (if j = 1 then 1 else 0))
def stockCheck (j : Nat) : Bool :=
  let t := stocks[j]!
  t.length == 8 && (cols A).all (fun c => j ≤ dot c t) &&
    t.sum == 2*j + (if j = 0 then 0 else 1)

theorem residuesWeight : (List.range 17).all weightCheck = true := by decide
theorem residuesStock : (List.range 17).all stockCheck = true := by decide

theorem dot_add_scale (a b c : List Nat) (u : Nat)
    (hab : a.length = b.length) (hbc : b.length = c.length) :
    dot a (add (scale u b) c) = u * dot a b + dot a c := by
  induction a generalizing b c with
  | nil => simp [dot, add, scale]
  | cons x xs ih =>
    cases b with
    | nil => simp at hab
    | cons y ys =>
      cases c with
      | nil => simp at hbc
      | cons t ts =>
        simp only [List.length_cons, Nat.add_right_cancel_iff] at hab hbc
        have h := ih ys ts hab hbc
        simp [dot, add, scale] at h ⊢
        rw [h]
        simp [Nat.mul_add, Nat.mul_left_comm, Nat.mul_comm, Nat.mul_assoc]
        omega

theorem capacity_scale (u a b j : Nat) (ha : a ≤ 17) (hb : b ≤ j) :
    u*a+b ≤ 17*u+j := by
  have h := Nat.mul_le_mul_left u ha
  omega

theorem stock_scale (v a b j : Nat) (ha : 17 ≤ a) (hb : j ≤ b) :
    17*v+j ≤ v*a+b := by
  have h := Nat.mul_le_mul_left v ha
  omega

theorem noSlackOne (d : List Nat) (h : d.length = 7) :
    dot [4,8,6,2,5,7,3] d ≠ 1 := by
  rcases d with _ | ⟨a,d⟩ <;> simp at h
  rcases d with _ | ⟨b,d⟩ <;> simp at h
  rcases d with _ | ⟨c,d⟩ <;> simp at h
  rcases d with _ | ⟨e,d⟩ <;> simp at h
  rcases d with _ | ⟨f,d⟩ <;> simp at h
  rcases d with _ | ⟨g,d⟩ <;> simp at h
  rcases d with _ | ⟨i,d⟩ <;> simp at h
  subst d
  simp [dot]
  omega

#print axioms primitive
#print axioms residuesWeight
#print axioms residuesStock
#print axioms dot_add_scale
#print axioms capacity_scale
#print axioms stock_scale
#print axioms noSlackOne
end CzechStrip45
