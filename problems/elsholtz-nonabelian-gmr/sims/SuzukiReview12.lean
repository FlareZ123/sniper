import Std
open Lean.Grind

namespace SuzukiReview12
section Field
variable {F : Type} [Field F]
variable (phi : F → F)
variable (ha : ∀ a b, phi (a+b)=phi a+phi b)
variable (hm : ∀ a b, phi (a*b)=phi a*phi b)
variable (h1 : phi 1=1)
variable (hc : (1:F)+1=0)

abbrev U (F : Type) := F × F

def mul (x y : U F) : U F := (x.1+y.1, x.2+y.2+phi x.1*y.1)
def inv (x : U F) : U F := (x.1,x.2+phi x.1*x.1)
def tor (s : F) (x : U F) : U F := (s*x.1,s*phi s*x.2)
def j (x : U F) : F := x.2/(x.1*phi x.1)

include ha in
theorem assoc (x y z : U F) : mul phi (mul phi x y) z = mul phi x (mul phi y z) := by
  rcases x with ⟨x,a⟩; rcases y with ⟨y,b⟩; rcases z with ⟨z,c⟩
  simp [mul,ha,Prod.mk.injEq]
  grind

include ha in
include ha in
theorem phi0 : phi 0 = 0 := by
  have h := ha 0 0
  grind

include ha in
theorem identity (x : U F) : mul phi (0,0) x = x ∧ mul phi x (0,0) = x := by
  rcases x with ⟨x,y⟩
  simp [mul,phi0 phi ha,Prod.mk.injEq]
  grind

include hc in
theorem inverse (x : U F) : mul phi x (inv phi x) = (0,0) ∧ mul phi (inv phi x) x = (0,0) := by
  rcases x with ⟨x,y⟩
  simp [mul,inv,Prod.mk.injEq]
  grind

include hm in
theorem tor_mul (s : F) (x y : U F) : tor phi s (mul phi x y) = mul phi (tor phi s x) (tor phi s y) := by
  rcases x with ⟨x,a⟩; rcases y with ⟨y,b⟩
  simp [mul,tor,hm,Prod.mk.injEq]
  grind

include hm in
theorem tor_comp (s t : F) (x : U F) : tor phi s (tor phi t x) = tor phi (s*t) x := by
  rcases x with ⟨x,y⟩
  simp [tor,hm,Prod.mk.injEq]
  grind

include h1 in
theorem tor_ident (x : U F) : tor phi 1 x = x := by
  rcases x with ⟨x,y⟩
  simp [tor,h1,Prod.mk.injEq]
  grind

include hm h1 in
theorem phi_ne_zero (s : F) (hs : s ≠ 0) : phi s ≠ 0 := by
  intro h
  have h' := hm s (1/s)
  have he : s*(1/s)=1 := by grind
  rw [he,h1,h] at h'
  grind [Field.zero_ne_one]

include hm h1 in
theorem orbit_invariant (s : F) (x : U F) (hs : s ≠ 0) (hx : x.1 ≠ 0) :
    j phi (tor phi s x) = j phi x := by
  have hs' := phi_ne_zero phi hm h1 s hs
  have hx' := phi_ne_zero phi hm h1 x.1 hx
  simp [j,tor,hm]
  grind

-- Conjugate torus word evaluated on the fixed point (1,z).
def orbitPoint (v w z : F) : U F :=
  mul phi (1,z) (tor phi v (mul phi (inv phi (1,z)) (tor phi w (1,z))))

include hm h1 hc in
theorem orbit_formula (v w z : F) : orbitPoint phi v w z =
    (1+v*(1+w), (1+v*phi v+(v*w)*phi (v*w))*z + (v*phi v+v)*(1+w)) := by
  simp [orbitPoint,mul,inv,tor,hm,h1,Prod.mk.injEq]
  grind

-- Five invariant numerators with common denominator C*D. This avoids any
-- division assumptions being hidden in computations over characteristic two.
def p (s : F) : F := 1+s+s*s
def b (s r : F) : F := (1+s)*(1+r)
def d (s r : F) : F := p s*p r
def n (s r : F) : F := p (s*r)
def scaled (s r z : F) (i : Fin 5) : F :=
  match i.val with
  | 0 => s*r*d s r*z
  | 1 => s*r*d s r*z+b s r*d s r
  | 2 => s*r*d s r*z+b s r*s*r*d s r
  | 3 => s*r*n s r*z+s*b s r*s*r
  | _ => s*r*n s r*z+r*b s r*s*r

include hc in
theorem slope_delta (s r : F) : d s r+n s r=(s+r)*b s r := by
  simp [d,n,p,b]
  grind

-- Each of the two same-slope blocks is already separated for every z.
theorem block1 (s r z : F) (hs : s ≠ 0) (hr : r ≠ 0) (hb : b s r ≠ 0) (hd : d s r ≠ 0) (hh : s*r ≠ 1) :
    scaled s r z 0 ≠ scaled s r z 1 ∧ scaled s r z 0 ≠ scaled s r z 2 ∧ scaled s r z 1 ≠ scaled s r z 2 := by
  have hbd : b s r*d s r ≠ 0 := by intro h; rcases Field.of_mul_eq_zero h with h|h <;> contradiction
  have hsr : s*r ≠ 0 := by intro h; rcases Field.of_mul_eq_zero h with h|h <;> contradiction
  have hbsd : b s r*s*r*d s r ≠ 0 := by
    intro h
    have he : (b s r*d s r)*(s*r)=0 := by grind
    rcases Field.of_mul_eq_zero he with h|h <;> contradiction
  have hdiff : b s r*d s r ≠ b s r*s*r*d s r := by
    intro h
    have he : (b s r*d s r)*(1-s*r)=0 := by grind
    rcases Field.of_mul_eq_zero he with h|h <;> grind
  simp [scaled]
  grind

theorem block2 (s r z : F) (hs : s ≠ 0) (hr : r ≠ 0) (hb : b s r ≠ 0) (hsr : s ≠ r) :
    scaled s r z 3 ≠ scaled s r z 4 := by
  have h3 : (3:Fin 5).val=3 := rfl
  have h4 : (4:Fin 5).val=4 := rfl
  simp [scaled,h3,h4]
  intro h
  have he : (((s-r)*b s r)*s)*r=0 := by grind
  rcases Field.of_mul_eq_zero he with h|h
  · rcases Field.of_mul_eq_zero h with h|h
    · rcases Field.of_mul_eq_zero h with h|h <;> grind
    · contradiction
  · contradiction

-- Opposite-slope equations cannot agree at two distinct z.
include hc in
theorem distinct_slopes (s r : F) (hs : s ≠ 0) (hr : r ≠ 0) (hb : b s r ≠ 0) (hsr : s ≠ r) :
    s*r*d s r ≠ s*r*n s r := by
  intro he
  have hs' : s*r ≠ 0 := by intro h; rcases Field.of_mul_eq_zero h with h|h <;> contradiction
  have hdn : s*r*(d s r-n s r)=0 := by grind
  have hdn' : d s r=n s r := by rcases Field.of_mul_eq_zero hdn with h|h <;> grind
  have hh : (s+r)*b s r=0 := by have h := slope_delta hc s r; grind
  rcases Field.of_mul_eq_zero hh with h|h <;> grind

include hc in
theorem cross_unique (s r z z' : F) (i k : Fin 5) (hi : i.val < 3) (hk : k.val ≥ 3)
    (hs : s ≠ 0) (hr : r ≠ 0) (hb : b s r ≠ 0) (hsr : s ≠ r)
    (h : scaled s r z i = scaled s r z k) (h' : scaled s r z' i = scaled s r z' k) : z=z' := by
  have hd := distinct_slopes hc s r hs hr hb hsr
  have hi' : i=0 ∨ i=1 ∨ i=2 := by omega
  have hk' : k=3 ∨ k=4 := by omega
  have h3 : (3:Fin 5).val=3 := rfl
  have h4 : (4:Fin 5).val=4 := rfl
  have he : (s*r*d s r-s*r*n s r)*(z-z')=0 := by
    rcases hi' with hi'|hi'|hi' <;> subst i <;> rcases hk' with hk'|hk' <;> subst k <;>
      simp [scaled,h3,h4] at h h' <;> grind
  rcases Field.of_mul_eq_zero he with he|he <;> grind

include hm h1 in
theorem phi_inv (s : F) (hs : s ≠ 0) : phi (1/s) = 1/phi s := by
  have h := hm s (1/s)
  have he : s*(1/s)=1 := by grind
  rw [he,h1] at h
  have hs' := phi_ne_zero phi hm h1 s hs
  grind

def representatives (s z : F) (i : Fin 5) : U F :=
  match i.val with
  | 0 => (1,z)
  | 1 => orbitPoint phi s (1/s) z
  | 2 => orbitPoint phi (1/s) s z
  | 3 => orbitPoint phi s s z
  | _ => orbitPoint phi (1/s) (1/s) z

include ha hm h1 hc in
theorem scaled_bridge (s z : F) (hs : s ≠ 0) (i : Fin 5) :
    scaled s (phi s) z i * ((representatives phi s z i).1 * phi (representatives phi s z i).1) =
      s*phi s*d s (phi s)*(representatives phi s z i).2 := by
  have hs' := phi_ne_zero phi hm h1 s hs
  have hp := phi_inv phi hm h1 s hs
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have h3 : (3:Fin 5).val=3 := rfl
  have h4 : (4:Fin 5).val=4 := rfl
  rcases hi with hi|hi|hi|hi|hi <;> subst i <;>
    simp [scaled,representatives,h3,h4,orbit_formula phi hm h1 hc,ha,hm,h1,hp,d,n,p,b] <;> grind

include ha hm h1 hc in
theorem first_coordinates (s z : F) (hs : s ≠ 0) (hp : p s ≠ 0) (i : Fin 5) : (representatives phi s z i).1 ≠ 0 := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have h3 : (3:Fin 5).val=3 := rfl
  have h4 : (4:Fin 5).val=4 := rfl
  rcases hi with hi|hi|hi|hi|hi <;> subst i <;>
    simp [representatives,h3,h4,orbit_formula phi hm h1 hc,p] at hp ⊢ <;> grind [Field.zero_ne_one]

end Field

-- Independent literal 3x3 matrix enumeration mod 3.
abbrev M3 := Fin 3 → Fin 3 → Fin 3

def m3 (A B : M3) : M3 := fun i j => A i 0*B 0 j + A i 1*B 1 j + A i 2*B 2 j
def one3 : M3 := fun i j => if i=j then 1 else 0
def a3 : M3 := fun i j => if i=j ∨ i.val+1=j.val then 1 else 0
def b3 : M3 := fun i j => a3 j i
def pow3 (A : M3) (n : Fin 3) : M3 := if n=0 then one3 else if n=1 then A else m3 A A
def rep3 (i : Fin 5) : M3 := match i.val with
  | 0 => one3
  | 1 => m3 b3 a3
  | 2 => m3 b3 (m3 a3 a3)
  | 3 => m3 (m3 b3 b3) a3
  | _ => m3 (m3 b3 b3) (m3 a3 a3)
def word3 (i : Fin 5) (r s : Fin 3) : M3 := m3 (m3 (pow3 a3 r) (rep3 i)) (pow3 b3 s)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem psl3_words : ∀ i j : Fin 5, ∀ r s u v : Fin 3,
    i≠j ∨ r≠u ∨ s≠v → ∃ k l : Fin 3, word3 i r s k l ≠ word3 j u v k l := by decide

#print axioms assoc
#print axioms inverse
#print axioms tor_mul
#print axioms orbit_invariant
#print axioms orbit_formula
#print axioms block1
#print axioms block2
#print axioms cross_unique
#print axioms scaled_bridge
#print axioms first_coordinates
#print axioms psl3_words
end SuzukiReview12
