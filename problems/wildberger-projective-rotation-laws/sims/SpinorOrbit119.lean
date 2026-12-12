import Std
namespace SpinorOrbit119
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

-- The exact orbit-fiber argument, for an arbitrary group action and homomorphism.
class Gp (G : Type) where
  one : G
  mul : G → G → G
  inv : G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

local infixr:70 " ⬝ " => Gp.mul
local notation "ι" => Gp.inv
local notation "𝟙" => Gp.one
class Action (G X : Type) [Gp G] where
  act : G → X → X
  act_one : ∀ x, act 𝟙 x=x
  act_mul : ∀ g h x, act (g⬝h) x=act g (act h x)
local infixr:65 " •₀ " => Action.act
structure Hom (G A : Type) [Gp G] [Gp A] where
  f : G → A
  map_one : f 𝟙=𝟙
  map_mul : ∀ g h, f (g⬝h)=f g⬝f h

variable {G A X : Type} [Gp G] [Gp A] [Action G X]

theorem hom_inv (chi : Hom G A) (g : G) : chi.f (ι g)=ι (chi.f g) := by
  have h : chi.f (ι g) ⬝ chi.f g = 𝟙 := by
    rw [←chi.map_mul,Gp.inv_mul,chi.map_one]
  calc
    chi.f (ι g) = chi.f (ι g) ⬝ (chi.f g ⬝ ι (chi.f g)) := by rw [Gp.mul_inv,Gp.mul_one]
    _ = (chi.f (ι g) ⬝ chi.f g) ⬝ ι (chi.f g) := (Gp.assoc _ _ _).symm
    _ = ι (chi.f g) := by rw [h,Gp.one_mul]

-- If x is a subgroup and the action is conjugation, stabilizer = normalizer.
-- No finiteness or abelianity assumption is needed for the equivalence.
theorem kernel_orbit_iff (chi : Hom G A) (g h : G) (x : X) :
    (∃ k : G, chi.f k=𝟙 ∧ k •₀ (g •₀ x)=h •₀ x) ↔
    (∃ n : G, n •₀ x=x ∧ chi.f n=ι (chi.f h)⬝chi.f g) := by
  constructor
  · rintro ⟨k,hk,hact⟩
    refine ⟨ι h⬝k⬝g, ?_, ?_⟩
    · rw [Action.act_mul,Action.act_mul,hact,←Action.act_mul,Gp.inv_mul,Action.act_one]
    · rw [chi.map_mul,chi.map_mul,hk,Gp.one_mul,hom_inv]
  · rintro ⟨n,hn,hchi⟩
    refine ⟨h⬝n⬝ι g, ?_, ?_⟩
    · rw [chi.map_mul,chi.map_mul,hchi,hom_inv]
      rw [Gp.assoc (ι (chi.f h)) (chi.f g) (ι (chi.f g)),Gp.mul_inv,Gp.mul_one,Gp.mul_inv]
    · rw [Action.act_mul,Action.act_mul,←Action.act_mul (ι g) g x,Gp.inv_mul,Action.act_one,hn]

-- Local rank-one argument: any intertwiner between matrices with an
-- irreducible source characteristic polynomial is either zero or invertible.
variable {F : Type} [Lean.Grind.Field F]
structure V (F : Type) where
  x : F
  y : F
@[ext] theorem V.ext' (u v : V F) (hx : u.x=v.x) (hy : u.y=v.y) : u=v := by
  cases u; cases v; simp_all
structure Mat (F : Type) where
  a : F
  b : F
  c : F
  d : F
@[ext] theorem Mat.ext' (u v : Mat F) (ha : u.a=v.a) (hb : u.b=v.b) (hc : u.c=v.c) (hd : u.d=v.d) : u=v := by
  cases u; cases v; simp_all

def zeroV : V F := ⟨0,0⟩
def zeroM : Mat F := ⟨0,0,0,0⟩
def smul (k : F) (v : V F) : V F := ⟨k*v.x,k*v.y⟩
def mulV (m : Mat F) (v : V F) : V F := ⟨m.a*v.x+m.b*v.y,m.c*v.x+m.d*v.y⟩
def mulM (m n : Mat F) : Mat F :=
  ⟨m.a*n.a+m.b*n.c,m.a*n.b+m.b*n.d,m.c*n.a+m.d*n.c,m.c*n.b+m.d*n.d⟩
def det (m : Mat F) : F := m.a*m.d-m.b*m.c
def trace (m : Mat F) : F := m.a+m.d

theorem mulV_assoc (m n : Mat F) (v : V F) : mulV (mulM m n) v=mulV m (mulV n v) := by
  apply V.ext' <;> simp [mulV,mulM] <;> grind

theorem mulV_zero (m : Mat F) : mulV m zeroV=zeroV := by
  apply V.ext' <;> simp [mulV,zeroV] <;> grind

theorem kernel_stable (g q j : Mat F) (h : mulM q g=mulM g j) (v : V F)
    (hv : mulV g v=zeroV) : mulV g (mulV j v)=zeroV := by
  rw [←mulV_assoc,←h,mulV_assoc,hv,mulV_zero]

theorem characteristic_root (j : Mat F) (v : V F) (hv : v≠zeroV) (k : F)
    (h : mulV j v=smul k v) : k*k-trace j*k+det j=0 := by
  have hx := congrArg V.x h
  have hy := congrArg V.y h
  simp [mulV,smul] at hx hy
  have Hx : (k*k-trace j*k+det j)*v.x=0 := by simp [trace,det]; grind
  have Hy : (k*k-trace j*k+det j)*v.y=0 := by simp [trace,det]; grind
  by_cases hx0 : v.x=0
  · have hy0 : v.y≠0 := by
      intro hy0; apply hv; exact V.ext' _ _ hx0 hy0
    grind
  · grind

theorem row_kernel (a b : F) (h : a≠0 ∨ b≠0) (u : V F)
    (hu : a*u.x+b*u.y=0) : ∃ k : F, u=smul k (⟨-b,a⟩ : V F) := by
  by_cases ha : a=0
  · have hb : b≠0 := by grind
    refine ⟨u.x*(-b)⁻¹,?_⟩
    have hb' : -b≠0 := by grind
    have H := Lean.Grind.Field.mul_inv_cancel hb'
    apply V.ext' <;> simp [smul] <;> grind
  · refine ⟨u.y*a⁻¹,?_⟩
    have H := Lean.Grind.Field.mul_inv_cancel ha
    apply V.ext' <;> simp [smul] <;> grind

theorem singular_kernel_line (g : Mat F) (h0 : g≠zeroM) (hd : det g=0) :
    ∃ v : V F, v≠zeroV ∧ mulV g v=zeroV ∧
      ∀ u : V F, mulV g u=zeroV → ∃ k : F, u=smul k v := by
  by_cases h : g.a≠0 ∨ g.b≠0
  · let v : V F := ⟨-g.b,g.a⟩
    refine ⟨v,?_,?_,?_⟩
    · intro he; have ha := congrArg V.y he; have hb := congrArg V.x he
      simp [v,zeroV] at ha hb; grind
    · apply V.ext' <;> simp [v,mulV,zeroV,det] at hd ⊢ <;> grind
    · intro u hu; have hh := congrArg V.x hu
      simp [mulV,zeroV] at hh
      exact row_kernel g.a g.b h u hh
  · have ha : g.a=0 := by grind
    have hb : g.b=0 := by grind
    have hcd : g.c≠0 ∨ g.d≠0 := by
      by_cases hc : g.c=0
      · right
        intro hd0
        apply h0
        apply Mat.ext' <;> simp [zeroM,ha,hb,hc,hd0]
      · exact Or.inl hc
    let v : V F := ⟨-g.d,g.c⟩
    refine ⟨v,?_,?_,?_⟩
    · intro he; have hc := congrArg V.y he; have hd' := congrArg V.x he
      simp [v,zeroV] at hc hd'; grind
    · apply V.ext' <;> simp [v,mulV,zeroV,ha,hb] <;> grind
    · intro u hu; have hh := congrArg V.y hu
      simp [mulV,zeroV] at hh
      exact row_kernel g.c g.d hcd u hh

theorem nonzero_intertwiner_invertible (g q j : Mat F) (hg : g≠zeroM)
    (h : mulM q g=mulM g j) (hirr : ∀ k : F, k*k-trace j*k+det j≠0) : det g≠0 := by
  intro hd
  obtain ⟨v,hv,hker,hline⟩ := singular_kernel_line g hg hd
  have hstable := kernel_stable g q j h v hker
  obtain ⟨k,hk⟩ := hline (mulV j v) hstable
  exact hirr k (characteristic_root j v hv k hk)

-- If a nonzero singular intertwiner exists, the stable kernel gives a
-- specific root; this includes ramified/repeated-root reductions.
theorem singular_intertwiner_root (g q j : Mat F) (hg : g≠zeroM)
    (h : mulM q g=mulM g j) (hd : det g=0) :
    ∃ k : F, k*k-trace j*k+det j=0 := by
  obtain ⟨v,hv,hker,hline⟩ := singular_kernel_line g hg hd
  have hstable := kernel_stable g q j h v hker
  obtain ⟨k,hk⟩ := hline (mulV j v) hstable
  exact ⟨k,characteristic_root j v hv k hk⟩

#print axioms hom_inv
#print axioms kernel_orbit_iff
#print axioms kernel_stable
#print axioms characteristic_root
#print axioms singular_kernel_line
#print axioms nonzero_intertwiner_invertible
#print axioms singular_intertwiner_root
end SpinorOrbit119
