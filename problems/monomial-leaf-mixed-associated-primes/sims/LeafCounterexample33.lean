import Std

namespace LeafCounterexample33

-- Exact six-variable exponent vectors. No truncation in the definitions.
structure Mon where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  deriving DecidableEq, BEq

def coord (u : Mon) (i : Fin 6) : Nat :=
  match i.val with
  | 0 => u.a | 1 => u.b | 2 => u.c | 3 => u.d | 4 => u.e | _ => u.f

def plus (u v : Mon) : Mon :=
  ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d,u.e+v.e,u.f+v.f⟩

def le (u v : Mon) : Bool :=
  u.a<=v.a && u.b<=v.b && u.c<=v.c && u.d<=v.d && u.e<=v.e && u.f<=v.f

def divides (u v : Mon) : Prop := ∀ i, coord u i ≤ coord v i

theorem le_iff (u v : Mon) : le u v = true ↔ divides u v := by
  simp [le, divides, coord, Fin.forall_fin_succ, Bool.and_eq_true, and_assoc]

theorem coord_plus (u v : Mon) (i : Fin 6) :
    coord (plus u v) i = coord u i + coord v i := by
  unfold coord
  split <;> rfl

def I : List Mon := [⟨1,1,0,0,0,0⟩,⟨0,1,0,1,0,0⟩,⟨0,0,1,1,0,0⟩,
  ⟨1,0,1,0,1,0⟩,⟨1,0,0,1,1,0⟩,⟨0,0,1,0,0,1⟩,⟨0,0,0,0,1,1⟩]

def J : List Mon := [⟨1,1,1,0,0,0⟩,⟨0,1,0,1,0,0⟩,⟨0,0,1,1,0,0⟩,
  ⟨1,0,1,0,1,0⟩,⟨1,0,0,1,1,0⟩,⟨0,0,1,0,0,1⟩,⟨0,0,0,1,1,1⟩]

def products (A B C : List Mon) : List Mon :=
  A.flatMap fun a => B.flatMap fun b => C.map fun c => plus (plus a b) c

def member (A : List Mon) (u : Mon) : Bool := A.any fun g => le g u

theorem member_iff (A : List Mon) (u : Mon) :
  member A u = true ↔ ∃ g ∈ A, divides g u := by
  simp [member, List.any_eq_true, le_iff]

theorem products_iff (A B C : List Mon) (u : Mon) :
  member (products A B C) u = true ↔
    ∃ a ∈ A, ∃ b ∈ B, ∃ c ∈ C, divides (plus (plus a b) c) u := by
  rw [member_iff]
  constructor
  · rintro ⟨g, hg, hd⟩
    simp only [products, List.mem_flatMap, List.mem_map] at hg
    obtain ⟨a, ha, b, hb, c, hc, h⟩ := hg
    subst g
    exact ⟨a, ha, b, hb, c, hc, hd⟩
  · rintro ⟨a, ha, b, hb, c, hc, hd⟩
    refine ⟨plus (plus a b) c, ?_, hd⟩
    simp only [products, List.mem_flatMap, List.mem_map]
    exact ⟨a, ha, b, hb, c, hc, rfl⟩

-- J really is the intersection I ∩ (c,d), on every monomial.
theorem J_intersection (u : Mon) : member J u = true ↔
    member I u = true ∧ (0 < u.c ∨ 0 < u.d) := by
  simp [member, I, J, le, Bool.and_eq_true, Bool.or_eq_true]
  omega

def basis : Fin 6 → Mon := fun i =>
  match i.val with
  | 0 => ⟨1,0,0,0,0,0⟩ | 1 => ⟨0,1,0,0,0,0⟩ | 2 => ⟨0,0,1,0,0,0⟩
  | 3 => ⟨0,0,0,1,0,0⟩ | 4 => ⟨0,0,0,0,1,0⟩ | _ => ⟨0,0,0,0,0,1⟩

def inc (u : Mon) (i : Fin 6) : Mon := plus u (basis i)

theorem coord_basis : ∀ i j : Fin 6, coord (basis i) j = if j=i then 1 else 0 := by decide

theorem coord_inc (u : Mon) (i j : Fin 6) : coord (inc u i) j =
    coord u j + if j=i then 1 else 0 := by simp [inc, coord_plus, coord_basis]

def socle (A : List Mon) (u : Mon) : Prop :=
  member A u = false ∧ ∀ i, member A (inc u i) = true

def basisList : List Mon := [⟨1,0,0,0,0,0⟩,⟨0,1,0,0,0,0⟩,⟨0,0,1,0,0,0⟩,
  ⟨0,0,0,1,0,0⟩,⟨0,0,0,0,1,0⟩,⟨0,0,0,0,0,1⟩]

def socleB (A : List Mon) (u : Mon) : Bool :=
  !member A u && basisList.all fun b => member A (plus u b)

theorem socleB_iff (A : List Mon) (u : Mon) : socleB A u = true ↔ socle A u := by
  simp [socleB, socle, basisList, basis, inc, Bool.and_eq_true, Fin.forall_fin_succ]

theorem squarefree_I : ∀ g ∈ I, ∀ i, coord g i ≤ 1 := by
  intro g hg
  simp only [I, List.mem_cons, List.mem_nil_iff, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem squarefree_J : ∀ g ∈ J, ∀ i, coord g i ≤ 1 := by
  intro g hg
  simp only [J, List.mem_cons, List.mem_nil_iff, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem products_bound (A B C : List Mon)
    (ha : ∀ g ∈ A, ∀ i, coord g i ≤ 1) (hb : ∀ g ∈ B, ∀ i, coord g i ≤ 1)
    (hc : ∀ g ∈ C, ∀ i, coord g i ≤ 1) : ∀ g ∈ products A B C, ∀ i, coord g i ≤ 3 := by
  intro g hg i
  simp only [products, List.mem_flatMap, List.mem_map] at hg
  obtain ⟨a, hA, b, hB, c, hC, h⟩ := hg
  subst g
  have h1 := ha a hA i
  have h2 := hb b hB i
  have h3 := hc c hC i
  simp only [coord_plus]
  omega

-- No socle exponent can reach 3: increasing that coordinate cannot change
-- divisibility by any product of three squarefree generators.
theorem socle_bound (A : List Mon) (hA : ∀ g ∈ A, ∀ i, coord g i ≤ 3)
    (u : Mon) (hs : socle A u) : ∀ i, coord u i < 3 := by
  intro i
  by_cases h : coord u i < 3
  · exact h
  exfalso
  have hi : 3 ≤ coord u i := by omega
  obtain ⟨g, hg, hd⟩ := (member_iff _ _).mp (hs.2 i)
  have hd' : divides g u := by
    intro j
    by_cases hj : j = i
    · subst j; exact Nat.le_trans (hA g hg i) hi
    · have h' := hd j
      simpa [coord_inc, hj] using h'
  have ht := (member_iff _ _).mpr ⟨g, hg, hd'⟩
  rw [hs.1] at ht
  contradiction

-- The bounded tests are divided by the first coordinate, so each kernel
-- computation checks 3^5 = 243 cases. The entire 3^6 cube is covered.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem I_a0 : ∀ b c d e f : Fin 3,
    socleB (products I I I) ⟨0,b.val,c.val,d.val,e.val,f.val⟩ = false := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem I_a1 : ∀ b c d e f : Fin 3,
    socleB (products I I I) ⟨1,b.val,c.val,d.val,e.val,f.val⟩ = false := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem I_a2 : ∀ b c d e f : Fin 3,
    socleB (products I I I) ⟨2,b.val,c.val,d.val,e.val,f.val⟩ = false := by decide

theorem I_cube_no_socle (u : Mon) : ¬ socle (products I I I) u := by
  intro hs
  have h := socle_bound _ (products_bound I I I squarefree_I squarefree_I squarefree_I) u hs
  have ht : socleB (products I I I) u = true := (socleB_iff _ _).mpr hs
  have ha : u.a < 3 := h 0
  let b : Fin 3 := ⟨u.b, h 1⟩
  let c : Fin 3 := ⟨u.c, h 2⟩
  let d : Fin 3 := ⟨u.d, h 3⟩
  let e : Fin 3 := ⟨u.e, h 4⟩
  let f : Fin 3 := ⟨u.f, h 5⟩
  have ha' : u.a = 0 ∨ u.a = 1 ∨ u.a = 2 := by omega
  cases u with
  | mk A B C D E F =>
    simp only at ha'
    rcases ha' with rfl | rfl | rfl
    · exact Bool.noConfusion (ht.symm.trans (I_a0 b c d e f))
    · exact Bool.noConfusion (ht.symm.trans (I_a1 b c d e f))
    · exact Bool.noConfusion (ht.symm.trans (I_a2 b c d e f))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem J_a0 : ∀ b c d e f : Fin 3,
    socleB (products J J J) ⟨0,b.val,c.val,d.val,e.val,f.val⟩ = false := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem J_a1 : ∀ b c d e f : Fin 3,
    socleB (products J J J) ⟨1,b.val,c.val,d.val,e.val,f.val⟩ = false := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem J_a2 : ∀ b c d e f : Fin 3,
    socleB (products J J J) ⟨2,b.val,c.val,d.val,e.val,f.val⟩ = false := by decide

theorem J_cube_no_socle (u : Mon) : ¬ socle (products J J J) u := by
  intro hs
  have h := socle_bound _ (products_bound J J J squarefree_J squarefree_J squarefree_J) u hs
  have ht : socleB (products J J J) u = true := (socleB_iff _ _).mpr hs
  have ha : u.a < 3 := h 0
  let b : Fin 3 := ⟨u.b, h 1⟩
  let c : Fin 3 := ⟨u.c, h 2⟩
  let d : Fin 3 := ⟨u.d, h 3⟩
  let e : Fin 3 := ⟨u.e, h 4⟩
  let f : Fin 3 := ⟨u.f, h 5⟩
  have ha' : u.a = 0 ∨ u.a = 1 ∨ u.a = 2 := by omega
  cases u with
  | mk A B C D E F =>
    simp only at ha'
    rcases ha' with rfl | rfl | rfl
    · exact Bool.noConfusion (ht.symm.trans (J_a0 b c d e f))
    · exact Bool.noConfusion (ht.symm.trans (J_a1 b c d e f))
    · exact Bool.noConfusion (ht.symm.trans (J_a2 b c d e f))

def w : Mon := ⟨1,1,1,1,1,1⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem witness : socle (products I J J) w ∧ member (products I I J) w = true := by
  constructor
  · apply (socleB_iff _ _).mp
    decide
  · decide

-- Exact exponent-vector formulation of the original counterexample:
-- z*w is outside L^3, every old-variable multiple and its z-multiple
-- is in L^3, but neither old-ring cube has a maximal socle element.
theorem q310_counterexample :
    (∃ u : Mon, socle (products I J J) u ∧ member (products I I J) u = true) ∧
    (∀ u : Mon, ¬ socle (products I I I) u) ∧
    (∀ u : Mon, ¬ socle (products J J J) u) :=
  ⟨⟨w, witness⟩, I_cube_no_socle, J_cube_no_socle⟩

#print axioms le_iff
#print axioms products_iff
#print axioms J_intersection
#print axioms socle_bound
#print axioms I_cube_no_socle
#print axioms J_cube_no_socle
#print axioms witness
#print axioms q310_counterexample
end LeafCounterexample33
