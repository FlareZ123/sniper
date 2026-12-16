import Std
namespace Q8Arithmetic106
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def weight (n x : Nat) : Nat := ((List.range n).filter (fun i => x.testBit i)).length

def even (x : Nat) : Bool := weight 8 x % 2 == 0

def code : List Nat := [0,15,51,60,85,90,102,105,150,153,165,170,195,204,240,255]

def neighbors (n x : Nat) : List Nat := (List.range n).map (fun i => x ^^^ (1 <<< i))

def towards (x y : Nat) : Bool := if even x then !code.contains x else code.contains y

def indegree (x : Nat) : Nat := ((neighbors 8 x).filter (fun y => towards y x)).length

def high : List Nat := (List.range 256).filter (fun x => 7 ≤ indegree x)

theorem lower_count : high.length = 144 := by decide

theorem code_valid : code.Nodup ∧ code.length = 16 ∧ ∀ x ∈ code, x < 256 ∧ even x = true := by decide

theorem orientation_check : ∀ (x : Fin 256) (i : Fin 8),
    let y := x.val ^^^ (1 <<< i.val)
    y < 256 ∧ towards x.val y = !(towards y x.val) := by decide

theorem degree_profile : ∀ x : Fin 256,
    indegree x.val = (if even x.val then if code.contains x.val then 8 else 0 else 7) := by decide

def order7 : List Nat := (List.range 8).flatMap (fun w =>
  (List.range 128).reverse.filter (fun x => weight 7 x == w))

def closed7 (x : Nat) : List Nat := x :: neighbors 7 x

def mask7 (x : Nat) : Nat := (closed7 x).foldl (fun acc y => acc ||| (1 <<< y)) 0

def boundary7 (m : Nat) : Nat := weight 128 ((order7.take m).foldl (fun acc x => acc ||| mask7 x) 0) - m

-- The exact checks use one prefix bitmask per m; no enumeration of 2^128 sets.
theorem harper5 : ∀ m : Fin 56, 5 ≤ m.val → 21 ≤ boundary7 m.val := by decide

theorem harper10 : ∀ m : Fin 56, 10 ≤ m.val → 28 ≤ boundary7 m.val := by decide

-- h is the number of high neighbors of a low vertex in the smaller parity class;
-- choosing one with minimum low-degree gives m*(8-h) <= 9.
theorem mixed_small (m h : Nat) (hm : 1 ≤ m) (hm9 : m ≤ 9) (hh : h ≤ 8)
    (hbudget : m * (8-h) ≤ 9) (hlocal : h*(h-1) ≤ 2*(h+m-1)) : m = 1 := by
  have hfinite : ∀ (a : Fin 10) (b : Fin 9), 1 ≤ a.val → a.val*(8-b.val) ≤ 9 →
      b.val*(b.val-1) ≤ 2*(b.val+a.val-1) → a.val = 1 := by decide
  exact hfinite ⟨m,by omega⟩ ⟨h,by omega⟩ hm hbudget hlocal

theorem one_defect (h : Nat) (hh : h ≤ 8) (hlocal : h*(h-1) ≤ 2*h) : h ≤ 3 := by
  have hfinite : ∀ a : Fin 9, a.val*(a.val-1) ≤ 2*a.val → a.val ≤ 3 := by decide
  exact hfinite ⟨h,by omega⟩ hlocal

theorem packing17 (p s : Nat) (hsize : 2*p+s=17) (hvol : 14*p+8*s ≤ 128) : 4 ≤ p ∧ p ≤ 8 := by omega

theorem packing18 (p s : Nat) (hsize : 2*p+s=18) (hvol : 14*p+8*s ≤ 128) : (p=8 ∧ s=2) ∨ (p=9 ∧ s=0) := by omega

#print axioms lower_count
#print axioms code_valid
#print axioms orientation_check
#print axioms degree_profile
#print axioms harper5
#print axioms harper10
#print axioms mixed_small
#print axioms one_defect
#print axioms packing17
#print axioms packing18
end Q8Arithmetic106
