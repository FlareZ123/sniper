import Std

/-! Finite partition budgets for the uniform sparse reserve, allowing
row-sign pairs and collapsed singleton atoms. The gradient-rank and
compact minimax arguments are in the accompanying manuscript. -/
namespace UniformRowReserve35

def repeated (n : Nat) : Nat := if n >= 2 then n else 0
def within (n : Nat) : Nat := n * (n - 1)
def T (xs : List Nat) : Nat := (xs.map repeated).sum
def C (xs : List Nat) : Nat := (xs.map within).sum
def emptyRows (xs : List Nat) : Nat := (xs.filter (fun n => n == 0)).length
def angularSingles (N : Nat) (xs : List Nat) (sr : Nat) : Nat := N - (2*xs.sum + sr)
def admissible (N k : Nat) (xs : List Nat) (sr : Nat) : Prop :=
  2*xs.sum + sr <= N ∧ sr <= emptyRows xs ∧ (xs.all fun n => n <= k) ∧
  let b := angularSingles N xs sr
  -- Avoid truncated subtraction: move the within-row zero term left.
  (4*T xs + 3*b)^2 + 4*k*C xs <=
    k*(4*(T xs)^2 + 12*T xs + b^2 + 8*b + 4*T xs*b)

theorem sixteen_four_three : ∀ a b c d : Fin 4, ∀ sr : Fin 5,
    ¬ admissible 16 3 [a.val,b.val,c.val,d.val] sr.val := by
  unfold admissible T C repeated within emptyRows angularSingles
  decide

theorem twelve_four_two : ∀ a b c d : Fin 3, ∀ sr : Fin 5,
    ¬ admissible 12 2 [a.val,b.val,c.val,d.val] sr.val := by
  unfold admissible T C repeated within emptyRows angularSingles
  decide

theorem ten_four_one : ∀ a b c d : Fin 2, ∀ sr : Fin 5,
    ¬ admissible 10 1 [a.val,b.val,c.val,d.val] sr.val := by
  unfold admissible T C repeated within emptyRows angularSingles
  decide

theorem fourteen_four_two : ∀ a b c d : Fin 3, ∀ sr : Fin 5,
    ¬ admissible 14 2 [a.val,b.val,c.val,d.val] sr.val := by
  unfold admissible T C repeated within emptyRows angularSingles
  decide

theorem sixteen_five_two : ∀ a b c d e : Fin 3, ∀ sr : Fin 6,
    ¬ admissible 16 2 [a.val,b.val,c.val,d.val,e.val] sr.val := by
  unfold admissible T C repeated within emptyRows angularSingles
  decide

theorem trace_expansion (t c b : Int) :
  64*t + 36*b + 16*(t*(t-1)-c) + 16*t*b + 4*b*(b-1) =
  4*(4*t^2+12*t-4*c+b^2+8*b+4*t*b) := by grind

-- A star forest with six edges and at most seven used vertices
-- must be connected, hence one star. Its degree cannot be <=4.
theorem six_edge_star (v components degree : Nat) (hv : v <= 7)
    (hc : 1 <= components) (he : v = 6+components)
    (hd : components = 1 → degree = 6) (hmax : degree <= 4) : False := by
  have h : components = 1 := by omega
  have h' := hd h
  omega

theorem sparse_gradient_derivative (n p total : Int) :
    (n+16)*p-2*total+(16-n)*p = 32*p-2*total := by grind

theorem collapsed_nine (s : Nat) (hs : 2 <= s) : 18-s <= 16 := by omega

#print axioms sixteen_four_three
#print axioms twelve_four_two
#print axioms ten_four_one
#print axioms fourteen_four_two
#print axioms sixteen_five_two
#print axioms trace_expansion
#print axioms six_edge_star
#print axioms sparse_gradient_derivative
#print axioms collapsed_nine
end UniformRowReserve35
