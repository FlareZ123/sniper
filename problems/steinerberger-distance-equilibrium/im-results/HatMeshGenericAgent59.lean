import Std

namespace HatMeshGenericAgent59

/-- Precisely the elementary ordered-field laws used in the mesh argument.
    No analytic or geometric law is included. This is an explicit hypothesis
    rather than an axiom declaration; every ordered field supplies it. -/
structure MeshLaws (R : Type) [Zero R] [Add R] [Sub R] [Mul R] [Div R] [LT R] : Prop where
  add_assoc : ∀ a b c : R, (a+b)+c = a+(b+c)
  add_zero : ∀ a : R, a+0 = a
  zero_add : ∀ a : R, 0+a = a
  zero_mul : ∀ a : R, 0*a = 0
  mul_zero : ∀ a : R, a*0 = 0
  add_mul : ∀ a b c : R, (a+b)*c = a*c+b*c
  add_pos : ∀ a b : R, 0<a → 0<b → 0<a+b
  pos_ne_zero : ∀ a : R, 0<a → a≠0
  cancel_zero : ∀ a b : R, a=a+b → b=0
  mul_eq_zero : ∀ a b : R, a*b=0 → a=0 ∨ b=0
  sub_zero_iff : ∀ a b : R, a-b=0 ↔ a=b
  edge_identity : ∀ a b h : R, 0<h → b=a+h*((b-a)/h)
  zero_div : ∀ a : R, 0/a=0

variable {R : Type} [Zero R] [Add R] [Sub R] [Mul R] [Div R] [LT R]

def prefixLen (h : Nat → R) : Nat → R
  | 0 => 0
  | i+1 => prefixLen h i + h i

theorem prefix_pos (L : MeshLaws R) (h : Nat → R) (n : Nat)
    (hn : 0 < n) (hp : ∀ i < n, 0 < h i) : 0 < prefixLen h n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [prefixLen]
    have hp' := hp n (by omega)
    cases n with
    | zero => simpa [prefixLen, L.zero_add] using hp'
    | succ k =>
      exact L.add_pos _ _ (ih (by omega) (fun i hi => hp i (by omega))) hp'

/-- The actual weighted nodal equations are equivalent to constant potentials
    on a closed positively weighted mesh, over every scalar system satisfying
    the listed ordered-field laws. The omitted wrap-around hat equation then
    follows automatically from constancy. -/
theorem hat_zero_iff_constant (L : MeshLaws R) (N : Nat) (u h : Nat → R)
    (hN : 0 < N) (closed : u N = u 0) (pos : ∀ i < N, 0 < h i) :
    (∀ i, i+1 < N →
      (u (i+2)-u (i+1))/h (i+1) - (u (i+1)-u i)/h i = 0) ↔
    (∀ i ≤ N, u i = u 0) := by
  constructor
  · intro H
    let v : Nat → R := fun i => (u (i+1)-u i)/h i
    have hv : ∀ i < N, v i = v 0 := by
      intro i hi
      induction i with
      | zero => rfl
      | succ i ih =>
        have hsl : v (i+1)=v i := (L.sub_zero_iff _ _).mp (H i hi)
        exact hsl.trans (ih (by omega))
    have he : ∀ i ≤ N, u i = u 0 + prefixLen h i * v 0 := by
      intro i hi
      induction i with
      | zero => rw [prefixLen, L.zero_mul, L.add_zero]
      | succ i ih =>
        have edge := L.edge_identity (u i) (u (i+1)) (h i) (pos i (by omega))
        change u (i+1) = u i + h i * v i at edge
        rw [edge, hv i (by omega), ih (by omega), prefixLen, L.add_mul, L.add_assoc]
    have z : prefixLen h N * v 0 = 0 := by
      have HN := he N (by omega)
      rw [closed] at HN
      exact L.cancel_zero _ _ HN
    have hp := prefix_pos L h N hN pos
    have hz : v 0 = 0 := by
      rcases L.mul_eq_zero _ _ z with hz | hz
      · exact False.elim (L.pos_ne_zero _ hp hz)
      · exact hz
    intro i hi
    rw [he i hi, hz, L.mul_zero, L.add_zero]
  · intro H i hi
    rw [H i (by omega), H (i+1) (by omega), H (i+2) (by omega),
        (L.sub_zero_iff _ _).mpr rfl, L.zero_div, L.zero_div,
        (L.sub_zero_iff _ _).mpr rfl]

/-- A concrete kernel-checked instantiation; the generic theorem does not
    assume rational lengths or rational potentials. -/
theorem rationalLaws : MeshLaws Rat := by
  constructor
  · exact Rat.add_assoc
  · exact Rat.add_zero
  · exact Rat.zero_add
  · exact Rat.zero_mul
  · exact Rat.mul_zero
  · exact Rat.add_mul
  · intro a b ha hb; grind
  · intro a ha; grind
  · intro a b h; grind
  · intro a b h; exact Rat.mul_eq_zero.mp h
  · intro a b; constructor <;> intro H <;> grind
  · intro a b h hp
    have hn : h ≠ 0 := by grind
    rw [Rat.mul_comm h, Rat.div_mul_cancel hn]
    grind
  · intro a; simp [Rat.div_def, Rat.zero_mul]

#print axioms prefix_pos
#print axioms hat_zero_iff_constant
#print axioms rationalLaws

end HatMeshGenericAgent59
