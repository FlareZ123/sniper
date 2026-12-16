import Std

/-! Algebraic kernels for the local completed multiplier algebra.
The formal curve normalization, implicit series parameters and commutative
algebra theorems are not assumed as imported Lean facts. -/
namespace MultiplierLocal145
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

/-- The order-two source identity for a single matrix entry. -/
theorem closure_entry (p m d a B R0 R1 Rm : K)
    (hr0 : R0 = -p*m) (hr1 : R1 = p+m) (hrm : Rm = p*m*B)
    (diag : Bool) (hd : diag=true → d=0 ∧ a=B)
    (hoff : diag=false → d=p ∨ d=m ∨ a=0) :
    d*d*a = a*R0+d*a*R1+(if diag then Rm else 0) := by
  cases diag with
  | false =>
    rcases hoff rfl with he | he | he <;> simp only [Bool.false_eq_true, ite_false] <;> grind
  | true =>
    obtain ⟨h0,h1⟩ := hd rfl
    simp only [ite_true]
    grind

/-- Telescoping differences give the unique suffix decomposition of a tuple
on a path. -/
def partialDiff (F : Nat → K) : Nat → K
  | 0 => F 0
  | n+1 => partialDiff F n + (F (n+1)-F n)

theorem telescope_path (F : Nat → K) (n : Nat) : partialDiff F n = F n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [partialDiff, ih]; grind

/-- A suffix generator is zero before its edge and a pure power thereafter. -/
def suffix (i r : Nat) (z : K) (j : Nat) : K := if i≤j then z^r else 0

theorem suffix_zero_before (i r j : Nat) (z : K) (h : j<i) : suffix i r z j = 0 := by
  have hn : ¬ i≤j := by omega
  simp [suffix, hn]

theorem suffix_on (i r j : Nat) (z : K) (h : i≤j) : suffix i r z j = z^r := by
  simp [suffix,h]

/-- Nested supports multiply by the earlier suffix's power. This supplies
all ordinary-path multiplication relations and the special-endpoint ones. -/
theorem suffix_mul (i k r s j : Nat) (z : K) (h : i≤k) :
    suffix i r z j * suffix k s z j = z^r * suffix k s z j := by
  by_cases hk : k≤j
  · have hi : i≤j := by omega
    simp [suffix,hi,hk]
  · simp [suffix,hk]; grind

theorem pow_add' (z : K) (r s : Nat) : z^(r+s) = z^r*z^s := by
  induction s with
  | zero => simp; grind
  | succ s ih => rw [Nat.add_succ, Semiring.pow_succ, ih, Semiring.pow_succ]; grind

theorem even_power (z : K) (a : Nat) : z^(2*a) = (z*z)^a := by
  induction a with
  | zero => simp; grind
  | succ a ih =>
    have he : 2*(a+1) = 2*a+2 := by omega
    rw [he, pow_add', ih]
    have hz : z^2=z*z := by grind
    rw [hz, Semiring.pow_succ]

theorem odd_power (z : K) (a : Nat) : z^(2*a+1) = (z*z)^a*z := by
  rw [Semiring.pow_succ, even_power]

/-- Multiplication by the global even parameter x=z^2. -/
theorem suffix_even (i r j a : Nat) (z : K) :
    suffix i (2*a+r) z j = (z*z)^a*suffix i r z j := by
  by_cases h : i≤j
  · simp only [suffix,h,ite_true]; rw [pow_add',even_power]
  · simp [suffix,h]; grind

theorem suffix_odd (i r j a : Nat) (z : K) :
    suffix i ((2*a+1)+r) z j = (z*z)^a*suffix i (r+1) z j := by
  have he : (2*a+1)+r = 2*a+(r+1) := by omega
  rw [he, suffix_even]

/-- Unit-multiplication lemma used in the reduction modulo x+g_p. -/
theorem unit_cancel_zero (g h inv : K) (hu : inv*(1+g)=1) (hz : (1+g)*h=0) : h=0 := by
  calc
    h = (inv*(1+g))*h := by rw [hu]; grind
    _ = inv*((1+g)*h) := by grind
    _ = 0 := by rw [hz]; grind

/-- If g=g_p has order-one suffix, then modulo the reduction parameter
x+g the paired suffix h_j vanishes for every j>=p. -/
theorem special_reduce (x g b h inv : K)
    (hx : x+g=0) (h1 : g*b=h) (h2 : g*h=x*b) (hu : inv*(1+g)=1) : h=0 := by
  apply unit_cancel_zero g h inv hu
  grind

theorem special_reduce_products (x g b h inv : K)
    (hx : x+g=0) (h1 : g*b=h) (h2 : g*h=x*b) (hu : inv*(1+g)=1) :
    h=0 ∧ g*b=0 ∧ x*b=0 := by
  have h0 := special_reduce x g b h inv hx h1 h2 hu
  grind

/-- In particular g_p^2 and x^2 vanish in the parameter quotient. -/
theorem special_reduce_square (x g h inv : K)
    (hx : x+g=0) (h1 : g*g=h) (h2 : g*h=x*g) (hu : inv*(1+g)=1) :
    h=0 ∧ g*g=0 ∧ x*g=0 ∧ x*x=0 := by
  obtain ⟨h0,hg,hxg⟩ := special_reduce_products x g g h inv hx h1 h2 hu
  grind

/-- Higher powers of x annihilate every positive-degree generator as soon
as x times that generator is zero. -/
theorem higher_zero (x b : K) (a : Nat) (ha : 0<a) (h : x*b=0) : x^a*b=0 := by
  cases a with
  | zero => omega
  | succ a => rw [Semiring.pow_succ]; grind

/-- A repeated-root loop uses the odd global generator t=z^(2r+1).
Its product with another odd term is an even power. -/
theorem loop_square (z : K) (r : Nat) : (z^(2*r+1))*(z^(2*r+1))=(z*z)^(2*r+1) := by
  rw [←pow_add']
  have he : (2*r+1)+(2*r+1)=2*(2*r+1) := by omega
  rw [he,even_power]

end Ring

section Orbit

/-- Quotient of an integer translation orbit by a reflection fixing a vertex. -/
def rayVertex (n : Int) : Int := max n (-n)

theorem vertex_reflect (n : Int) : rayVertex (-n)=rayVertex n := by
  simp [rayVertex, Int.max_def]; split <;> split <;> omega

theorem vertex_adjacent (n : Int) :
    rayVertex (n+1)=rayVertex n+1 ∨ rayVertex (n+1)=rayVertex n-1 := by
  simp only [rayVertex, Int.max_def]
  split <;> split <;> omega

theorem vertex_unique_fixed (n : Int) : n = -n ↔ n=0 := by omega

/-- Quotient by a reflection fixing the central edge. There is exactly one
loop, represented by the step -1 -> 0. -/
def rayEdge (n : Int) : Int := max n (-n-1)

theorem edge_reflect (n : Int) : rayEdge (-n-1)=rayEdge n := by
  simp only [rayEdge, Int.max_def]; split <;> split <;> omega

theorem edge_unique_loop (n : Int) : rayEdge (n+1)=rayEdge n ↔ n= -1 := by
  simp only [rayEdge, Int.max_def]; split <;> split <;> omega

theorem edge_adjacent (n : Int) (h : n≠ -1) :
    rayEdge (n+1)=rayEdge n+1 ∨ rayEdge (n+1)=rayEdge n-1 := by
  simp only [rayEdge, Int.max_def]; split <;> split <;> omega

theorem no_edge_fixed_vertex (n : Int) : n≠ -n-1 := by omega

end Orbit

section Counts

/-- p is the first multiplicity-one edge, or s+1 if no such edge exists.
The suffix generators h_p,...,h_s are precisely the decomposable ones. -/
theorem tangent_embedding (s p : Nat) (hp : 1≤p) (hs : p≤s+1) :
    1+2*s-(s+1-p)=s+p := by omega

theorem loop_embedding (s p : Nat) (hp : 1≤p) (hs : p≤s+1) :
    2+2*s-(s+1-p)=s+p+1 := by omega

theorem tangent_type_one (s p : Nat) (hp : 1≤p) (hp' : p≤s+1) :
    s+p-1=1 ↔ s=1 ∧ p=1 := by omega

theorem loop_type_one (s p : Nat) (hp : 1≤p) (hp' : p≤s+1) :
    s+p=1 ↔ s=0 := by omega

end Counts

end MultiplierLocal145

#print axioms MultiplierLocal145.closure_entry
#print axioms MultiplierLocal145.telescope_path
#print axioms MultiplierLocal145.suffix_mul
#print axioms MultiplierLocal145.even_power
#print axioms MultiplierLocal145.odd_power
#print axioms MultiplierLocal145.suffix_even
#print axioms MultiplierLocal145.suffix_odd
#print axioms MultiplierLocal145.unit_cancel_zero
#print axioms MultiplierLocal145.special_reduce
#print axioms MultiplierLocal145.special_reduce_products
#print axioms MultiplierLocal145.special_reduce_square
#print axioms MultiplierLocal145.higher_zero
#print axioms MultiplierLocal145.loop_square
#print axioms MultiplierLocal145.vertex_reflect
#print axioms MultiplierLocal145.vertex_adjacent
#print axioms MultiplierLocal145.vertex_unique_fixed
#print axioms MultiplierLocal145.edge_reflect
#print axioms MultiplierLocal145.edge_unique_loop
#print axioms MultiplierLocal145.edge_adjacent
#print axioms MultiplierLocal145.no_edge_fixed_vertex
#print axioms MultiplierLocal145.tangent_embedding
#print axioms MultiplierLocal145.loop_embedding
#print axioms MultiplierLocal145.tangent_type_one
#print axioms MultiplierLocal145.loop_type_one
