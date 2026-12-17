import Std

/- Exact F_4 arithmetic and the four-variable polynomial sum identity.
The graph/linear-algebra separation argument is recorded in prose. -/
namespace Agent89.FourField
abbrev F := Fin 4

def add (a b : F) : F := Fin.ofNat 4 (Nat.xor a.val b.val)
def mul (a b : F) : F :=
  if a=0 ∨ b=0 then 0 else if a=1 then b else if b=1 then a else
  if a=b then (if a=2 then 3 else 2) else 1
infixl:65 " +₄ " => add
infixl:70 " *₄ " => mul

theorem add_self : ∀ a : F, a+₄a=0 := by decide
theorem nonzero_inverse : ∀ a : F, a≠0 → ∃ b : F, a*₄b=1 := by decide
theorem add_assoc : ∀ a b c : F, (a+₄b)+₄c=a+₄(b+₄c) := by decide
theorem add_comm : ∀ a b : F, a+₄b=b+₄a := by decide
theorem add_zero : ∀ a : F, a+₄0=a := by decide
theorem zero_add : ∀ a : F, 0+₄a=a := by decide
theorem mul_assoc : ∀ a b c : F, (a*₄b)*₄c=a*₄(b*₄c) := by decide
theorem mul_comm : ∀ a b : F, a*₄b=b*₄a := by decide
theorem mul_one : ∀ a : F, a*₄1=a := by decide
theorem one_mul : ∀ a : F, 1*₄a=a := by decide
theorem mul_zero : ∀ a : F, a*₄0=0 := by decide
theorem zero_mul : ∀ a : F, 0*₄a=0 := by decide
theorem mul_add : ∀ a b c : F, a*₄(b+₄c)=(a*₄b)+₄(a*₄c) := by decide
theorem add_mul : ∀ a b c : F, (a+₄b)*₄c=(a*₄c)+₄(b*₄c) := by decide
theorem add_left_comm (a b c : F) : a+₄(b+₄c)=b+₄(a+₄c) := by
  rw [← add_assoc, add_comm a b, add_assoc]

theorem mul_left_comm (a b c : F) : a*₄(b*₄c)=b*₄(a*₄c) := by
  rw [← mul_assoc, mul_comm a b, mul_assoc]

def pow (a : F) : Nat → F
  | 0 => 1
  | n+1 => pow a n *₄ a

theorem pow_add (a : F) (m n : Nat) : pow a (m+n)=pow a m *₄ pow a n := by
  induction n with
  | zero => simp [pow, mul_one]
  | succ n ih =>
    change pow a (m+n)*₄a = pow a m*₄(pow a n*₄a)
    rw [ih, mul_assoc]

def sumF (f : F → F) : F := f 0 +₄ f 1 +₄ f 2 +₄ f 3

theorem sumF_add (f g : F → F) : sumF (fun x => f x +₄ g x)=sumF f +₄ sumF g := by
  simp only [sumF, add_comm, add_left_comm]

theorem sumF_mul_left (a : F) (f : F → F) : sumF (fun x => a*₄f x)=a*₄sumF f := by
  simp only [sumF, mul_add]

theorem sumF_mul_right (a : F) (f : F → F) : sumF (fun x => f x*₄a)=sumF f*₄a := by
  simp only [sumF, add_mul]

theorem sumF_zero : sumF (fun _ => 0)=0 := by decide

theorem sumF_low (n : Nat) (hn : n<3) : sumF (fun x => pow x n)=0 := by
  have h : n=0 ∨ n=1 ∨ n=2 := by omega
  rcases h with h|h|h <;> subst n <;> decide

def gridSum (f : F → F → F → F → F) : F :=
  sumF (fun a => sumF (fun b => sumF (fun c => sumF (fun d => f a b c d))))

theorem gridSum_add (f g : F → F → F → F → F) :
    gridSum (fun a b c d => f a b c d +₄ g a b c d) = gridSum f +₄ gridSum g := by
  simp only [gridSum, sumF_add]

theorem gridSum_zero : gridSum (fun _ _ _ _ => 0)=0 := by
  simp only [gridSum, sumF_zero]

theorem gridSum_separable (k : F) (f g h i : F → F) :
    gridSum (fun a b c d => k*₄(f a*₄(g b*₄(h c*₄i d)))) =
    k*₄(sumF f*₄(sumF g*₄(sumF h*₄sumF i))) := by
  simp only [gridSum, sumF_mul_left, sumF_mul_right]

structure Mon where
  coeff : F
  a : Nat
  b : Nat
  c : Nat
  d : Nat

def degree (p : Mon) : Nat := p.a+p.b+p.c+p.d

def evalMon (p : Mon) (a b c d : F) : F :=
  p.coeff*₄(pow a p.a*₄(pow b p.b*₄(pow c p.c*₄pow d p.d)))

def monMul (p q : Mon) : Mon :=
  ⟨p.coeff*₄q.coeff,p.a+q.a,p.b+q.b,p.c+q.c,p.d+q.d⟩

theorem degree_mul (p q : Mon) : degree (monMul p q)=degree p+degree q := by
  simp only [degree, monMul]
  omega

theorem evalMon_mul (p q : Mon) (a b c d : F) :
    evalMon (monMul p q) a b c d=evalMon p a b c d*₄evalMon q a b c d := by
  simp only [evalMon, monMul, pow_add, mul_assoc, mul_left_comm]

theorem gridSum_mon_low (p : Mon) (hp : degree p<12) : gridSum (evalMon p)=0 := by
  unfold evalMon
  rw [gridSum_separable]
  have he : p.a<3 ∨ p.b<3 ∨ p.c<3 ∨ p.d<3 := by
    unfold degree at hp
    omega
  rcases he with h|h|h|h
  · simp [sumF_low _ h, zero_mul, mul_zero]
  · simp [sumF_low _ h, zero_mul, mul_zero]
  · simp [sumF_low _ h, zero_mul, mul_zero]
  · simp [sumF_low _ h, mul_zero]

def evalPoly : List Mon → F → F → F → F → F
  | [], _, _, _, _ => 0
  | p::ps, a,b,c,d => evalMon p a b c d +₄ evalPoly ps a b c d

theorem gridSum_poly_low (ps : List Mon) (hp : ∀ p∈ps, degree p<12) :
    gridSum (evalPoly ps)=0 := by
  induction ps with
  | nil => exact gridSum_zero
  | cons p ps ih =>
    change gridSum (fun a b c d => evalMon p a b c d +₄ evalPoly ps a b c d)=0
    rw [gridSum_add, gridSum_mon_low p (hp p (by simp)), ih]
    · decide
    · intro q hq; exact hp q (by simp [hq])

-- Polynomial multiplication and affine-product expansion.
def polyMul (ps qs : List Mon) : List Mon :=
  ps.flatMap (fun p => qs.map (monMul p))

theorem evalPoly_append (ps qs : List Mon) (a b c d : F) :
    evalPoly (ps++qs) a b c d=evalPoly ps a b c d+₄evalPoly qs a b c d := by
  induction ps with
  | nil => simp only [List.nil_append, evalPoly, zero_add]
  | cons p ps ih => simp only [List.cons_append, evalPoly, ih, add_assoc]

theorem evalPoly_monMul (p : Mon) (qs : List Mon) (a b c d : F) :
    evalPoly (qs.map (monMul p)) a b c d=evalMon p a b c d*₄evalPoly qs a b c d := by
  induction qs with
  | nil => simp only [List.map_nil, evalPoly, mul_zero]
  | cons q qs ih => simp only [List.map_cons, evalPoly, evalMon_mul, ih, mul_add]

theorem evalPoly_mul (ps qs : List Mon) (a b c d : F) :
    evalPoly (polyMul ps qs) a b c d=evalPoly ps a b c d*₄evalPoly qs a b c d := by
  induction ps with
  | nil => simp only [polyMul, List.flatMap_nil, evalPoly, zero_mul]
  | cons p ps ih =>
    change evalPoly (qs.map (monMul p) ++ polyMul ps qs) a b c d = _
    rw [evalPoly_append, evalPoly_monMul, ih]
    simp only [evalPoly, add_mul]

theorem degree_polyMul (ps qs : List Mon) (n m : Nat)
    (hp : ∀ p∈ps, degree p≤n) (hq : ∀ q∈qs, degree q≤m) :
    ∀ r∈polyMul ps qs, degree r≤n+m := by
  intro r hr
  unfold polyMul at hr
  obtain ⟨p,hp',hr⟩ := List.mem_flatMap.mp hr
  obtain ⟨q,hq',heq⟩ := List.mem_map.mp hr
  rw [← heq, degree_mul]
  exact Nat.add_le_add (hp p hp') (hq q hq')

structure Affine where
  k : F
  a : F
  b : F
  c : F
  d : F

def evalAff (p : Affine) (a b c d : F) : F :=
  p.k+₄(p.a*₄a+₄(p.b*₄b+₄(p.c*₄c+₄p.d*₄d)))

def affPoly (p : Affine) : List Mon :=
  [⟨p.k,0,0,0,0⟩,⟨p.a,1,0,0,0⟩,⟨p.b,0,1,0,0⟩,⟨p.c,0,0,1,0⟩,⟨p.d,0,0,0,1⟩]

theorem evalAff_poly (p : Affine) (a b c d : F) :
    evalPoly (affPoly p) a b c d=evalAff p a b c d := by
  simp only [affPoly, evalPoly, evalMon, pow, one_mul, mul_one, add_zero, evalAff]

theorem degree_affPoly (p : Affine) : ∀ r∈affPoly p, degree r≤1 := by
  intro r hr
  simp only [affPoly, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with h|h|h|h|h <;> subst r <;> simp [degree]

def affProduct : List Affine → List Mon
  | [] => [⟨1,0,0,0,0⟩]
  | p::ps => polyMul (affPoly p) (affProduct ps)

def evalProduct : List Affine → F → F → F → F → F
  | [], _,_,_,_ => 1
  | p::ps, a,b,c,d => evalAff p a b c d *₄ evalProduct ps a b c d

theorem evalAffProduct (ps : List Affine) (a b c d : F) :
    evalPoly (affProduct ps) a b c d=evalProduct ps a b c d := by
  induction ps with
  | nil => simp only [affProduct, evalPoly, evalMon, pow, mul_one, add_zero, evalProduct]
  | cons p ps ih => simp only [affProduct, evalPoly_mul, evalAff_poly, ih, evalProduct]

theorem degree_affProduct (ps : List Affine) : ∀ r∈affProduct ps, degree r≤ps.length := by
  induction ps with
  | nil =>
    intro r hr
    simp only [affProduct, List.mem_cons, List.not_mem_nil, or_false] at hr
    subst r
    decide
  | cons p ps ih =>
    intro r hr
    have h := degree_polyMul (affPoly p) (affProduct ps) 1 ps.length (degree_affPoly p) ih r hr
    simp only [List.length_cons]
    omega

-- The central identity needed for the eight-label impossibility.
theorem product_sum_zero (ps : List Affine) (h : ps.length<12) :
    gridSum (evalProduct ps)=0 := by
  have hh : ∀ r∈affProduct ps, degree r<12 := by
    intro r hr
    exact Nat.lt_of_le_of_lt (degree_affProduct ps r hr) h
  have he : evalPoly (affProduct ps)=evalProduct ps := by
    funext a b c d
    exact evalAffProduct ps a b c d
  rw [← he]
  exact gridSum_poly_low _ hh

def delta (a b c d : F) : F := if a=0 ∧ b=0 ∧ c=0 ∧ d=0 then 1 else 0

theorem gridSum_delta : gridSum delta=1 := by decide

theorem no_small_delta_product (ps : List Affine) (h : ps.length<12) :
    evalProduct ps ≠ delta := by
  intro he
  have hz := product_sum_zero ps h
  rw [he, gridSum_delta] at hz
  exact (by decide : (1:F)≠0) hz

#print axioms product_sum_zero
#print axioms no_small_delta_product
end Agent89.FourField
