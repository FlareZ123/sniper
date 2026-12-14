import Std

namespace SharpCore58

-- A one-vertex deletion in an exactly saturated witness cannot lose two rank units.
theorem deletion_drop_impossible (q n k n' k' rho' : Int)
    (hk : k = n + 3*q) (hn : n' = n-1)
    (hr : 4*q-1 <= rho') (hdrop : k' <= k-2)
    (sharp : 3*rho' <= 4*(k'-n')) : False := by omega

-- Rows of the two consecutive-block even differences (the common t cancels).
def xRow (u v : Bool) : Fin 3 → Bool := fun i =>
  if i.val = 0 then u else if i.val = 1 then v else true
def yRow (v w : Bool) : Fin 3 → Bool := fun i =>
  if i.val = 0 then true else if i.val = 1 then v else w
def a (u v : Bool) := u ^^ v
def b (v : Bool) := !v
def c (v w : Bool) := v ^^ w

def det (u v w : Bool) : Bool := ((a u v && c v w) ^^ b v)
def radBad (u v w : Bool) : Bool :=
  [(true,false),(false,true),(true,true)].any fun (p,q) =>
    !( (p && a u v) ^^ (q && b v)) &&
    !( (p && b v) ^^ (q && c v w)) &&
    ([0,1,2] : List (Fin 3)).any (fun i => (p && xRow u v i) ^^ (q && yRow v w i))

theorem local_classification : ∀ u v w : Bool,
    (det u v w || radBad u v w) = !(u && !v && w) := by decide

-- Boundary endpoints for the matched edges of a single block.
def bit (x : Bool) : Nat := if x then 1 else 0
def par (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem parallel_edges (a b c : Nat) (u v w : Bool)
    (hab : a < b) (hbc : b < c)
    (h : par (a+bit u) (b+bit (!v)) (b+bit v) (c+bit (!w)) ∨
         par (a+bit u) (b+bit (!v)) (c+bit w) (a+bit (!u)) ∨
         par (b+bit v) (c+bit (!w)) (c+bit w) (a+bit (!u))) :
    a+1=b ∧ b+1=c ∧ u=true ∧ v=false ∧ w=true := by
  cases u <;> cases v <;> cases w <;> simp [par, bit] at * <;> omega

-- A loop in each of the first and second matched edges is a contiguous 111 block.
theorem two_loops (a b c : Nat) (u v w : Bool)
    (hab : a < b) (hbc : b < c)
    (h1 : a+bit u = b+bit (!v))
    (h2 : b+bit v = c+bit (!w)) :
    a+1=b ∧ b+1=c ∧ u=true ∧ v=true ∧ w=true := by
  cases u <;> cases v <;> cases w <;> simp [bit] at * <;> omega

theorem no_third_loop (a b c : Nat) (u w : Bool)
    (hab : a < b) (hbc : b < c) : c+bit w ≠ a+bit (!u) := by
  cases u <;> cases w <;> simp [bit] <;> omega

-- The residual code support-five classification: two generating supports of weights
-- 2 or 3, union 5, with a third XOR type of weight <=3 only if it exists.
theorem support_five (a b i : Nat) (ha : 2 <= a ∧ a <= 3)
    (hb : 2 <= b ∧ b <= 3) (hi : i <= a ∧ i <= b)
    (hu : a+b-i=5) :
    ((a=2 ∧ b=3 ∧ i=0) ∨ (a=3 ∧ b=2 ∧ i=0) ∨
     (a=3 ∧ b=3 ∧ i=1)) ∧ 3 < a+b-2*i := by omega

theorem support_six (a b i : Nat) (ha : a <= 3) (hb : b <= 3)
    (hu : a+b-i=6) : a=3 ∧ b=3 ∧ i=0 := by omega

#print axioms deletion_drop_impossible
#print axioms local_classification
#print axioms parallel_edges
#print axioms two_loops
#print axioms no_third_loop
#print axioms support_five
#print axioms support_six
end SharpCore58
