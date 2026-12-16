import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace HighIsolate7

def pop (x : Nat) := (List.range 8).foldl (fun s i => s + if x.testBit i then 1 else 0) 0
def mult (S : List Nat) (v : Nat) := (S.filter (fun x => pop (x ^^^ v) == 1)).length
def doubleCount (S : List Nat) := ((List.range 256).filter (fun v => mult S v >= 2)).length
def delta (S : List Nat) := 8 * S.length - 2 * doubleCount S
def cover (S : List Nat) (v : Nat) := mult S v > 0
def closedHole (S : List Nat) (v : Nat) : Bool :=
  (List.range 8).all (fun i => decide (mult S (v ^^^ (2^i)) > 0))
def ball : List Nat := [1,2,4,8,16,32,64,128]
def modified : List Nat := [7,2,4,8,16,32,64,128]
def spanPairs : List Nat := [0,3,12,15,48,51,60,63]

theorem ball_counts : doubleCount ball = 29 ∧ delta ball = 6 := by decide_cbv
theorem modified_counts : doubleCount modified = 24 ∧ delta modified = 16 := by decide_cbv
theorem modified_closure : !modified.contains 1 = true ∧ closedHole modified 1 = true := by decide_cbv
theorem span_counts : doubleCount spanPairs = 24 ∧ delta spanPairs = 16 := by decide_cbv

def f (s : Nat) := if s <= 1 then 0 else if s == 4 then 8 else 1 + s*(s-1)/2
theorem split_8 : f 2 + f 6 + 8 = 26 ∧ f 3 + f 5 + 8 = 23 ∧ f 4 + f 4 + 8 = 24 := by decide
-- Arithmetic gates of the analytic kernel classification; t >= u*(8-u).
theorem small_kernel_slice (u t : Nat) (hu : 1 <= u) (hut : 2*u <= t) (ht : t <= 12) (h : u*(8-u) <= t) : u=1 ∨ u=2 ∨ u=6 := by
  have hu' : u <= 6 := by omega
  have hc : u=1 ∨ u=2 ∨ u=3 ∨ u=4 ∨ u=5 ∨ u=6 := by omega
  rcases hc with h1 | h2 | h3 | h4 | h5 | h6 <;> subst u <;> omega

theorem odd_s9_impossible (delta t : Nat) (hd : delta <= 12) (ht : t <= delta)
    (hclass : t = 8 ∨ t = 12) (h12 : t ≠ 12) (h8 : t = 8 → 14 <= delta) : False := by omega

theorem s10_impossible (delta t : Nat) (hd : delta <= 4) (ht : t <= delta)
    (hgap : t = 0 ∨ 8 <= t) (hzero : t ≠ 0) : False := by omega

theorem s11_impossible (delta t : Nat) (hd : delta = 0) (ht : t <= delta) (hzero : t ≠ 0) : False := by omega

theorem weight4_centers (x y z : Nat) (hs : x+y+z=17) (hx : 56 <= 4*x) (hz : z<=1) (h7 : 8 <= 2*y+8*z) : z=1 ∧ y<=2 := by omega

theorem weight4_capacity (a : Nat) (ha : a<=13) (h : 69<=5*a) : False := by omega

#print axioms ball_counts
#print axioms modified_counts
#print axioms modified_closure
#print axioms span_counts
#print axioms split_8
#print axioms small_kernel_slice
#print axioms odd_s9_impossible
#print axioms s10_impossible
#print axioms s11_impossible
#print axioms weight4_centers
#print axioms weight4_capacity
end HighIsolate7
