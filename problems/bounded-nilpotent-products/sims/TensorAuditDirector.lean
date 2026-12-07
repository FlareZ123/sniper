import Std
namespace TensorAuditDirector

-- A finite filtration with each quotient killed by I, expressed as a
-- scalar-action step. No ring or ideal laws beyond these hypotheses needed.
theorem filtration_annihilation {R M : Type} (act : R → M → M)
    (I : R → Prop) (F : Nat → M → Prop) (zero : M)
    (hzero : ∀ x, F 0 x → x = zero)
    (step : ∀ n a x, I a → F (n+1) x → F n (act a x))
    (xs : List R) (x : M) (hx : F xs.length x)
    (hI : ∀ a ∈ xs, I a) : xs.foldl (fun x a => act a x) x = zero := by
  induction xs generalizing x with
  | nil => exact hzero x hx
  | cons a xs ih =>
    simp only [List.foldl_cons]
    apply ih
    · exact step xs.length a x (hI a (by simp)) hx
    · intro b hb
      exact hI b (by simp [hb])

-- The q-page diagonal has columns j=q*i. Earlier differentials cannot
-- connect two supported columns.
theorem no_early_diagonal (q i j l : Nat) (hl : 0 < l) (hlt : l < q)
    (h : q*i = q*j+l) : False := by
  have h1 := congrArg (fun n : Nat => n % q) h
  simp [Nat.add_mod, Nat.mod_eq_of_lt hlt] at h1
  omega

-- F4, represented by binary polynomial residues modulo alpha^2+alpha+1.
abbrev F4 := Fin 4
abbrev Vec := Fin 16 → F4
def plus (a b : F4) : F4 := ⟨(a.val ^^^ b.val) % 4, by omega⟩
def timesAlpha (a : F4) : F4 := if a=0 then 0 else if a=1 then 2 else if a=2 then 3 else 1
def sum4 (xs : List F4) : F4 := xs.foldl plus 0
def perm (s : Fin 16) (g : Nat) : Fin 16 :=
  ⟨(List.range 4).foldl (fun acc i => if s.val.testBit i then acc ||| (1 <<< (i ^^^ g)) else acc) 0 % 16, by omega⟩
def vertical (v : Vec) : Vec := fun s =>
  plus (plus (v (perm s 1)) (timesAlpha (v (perm s 2)))) (plus (v s) (timesAlpha (v s)))
def horizontal (v : Vec) : Vec := fun s =>
  sum4 ((List.range 4).map fun i => if s.val.testBit i then 0 else v ⟨(s.val ||| (1 <<< i)) % 16, by omega⟩)
def basis (s : Fin 16) : Vec := fun t => if s=t then 1 else 0
def fromList (v : List F4) : Vec := fun s => v[s.val]?.getD 0

-- A literal fourfold tensor disk D_1 in characteristic two.
-- Horizontal degree is the number of bits in the subset of x factors.
def z3 : Vec := fromList [0,0,0,0,0,0,0,0,0,0,0,0,0,3,3,0]
def z2 : Vec := fromList [0,0,0,0,0,0,0,0,0,1,3,0,0,0,0,0]
def z1 : Vec := fromList [0,0,0,0,3,0,0,0,2,0,0,0,0,0,0,0]
theorem disk4_zigzag :
    (∀ s, vertical (basis 15) s = 0) ∧
    (∀ s, vertical z3 s = horizontal (basis 15) s) ∧
    (∀ s, vertical z2 s = horizontal z3 s) ∧
    (∀ s, vertical z1 s = horizontal z2 s) ∧
    (∀ s, horizontal z1 s = basis 0 s) := by decide

theorem disk4_basis_relations : ∀ (s t : Fin 16),
    vertical (vertical (basis s)) t = 0 ∧
    horizontal (horizontal (basis s)) t = 0 ∧
    vertical (horizontal (basis s)) t = horizontal (vertical (basis s)) t := by decide

#print axioms filtration_annihilation
#print axioms no_early_diagonal
#print axioms disk4_zigzag
#print axioms disk4_basis_relations
end TensorAuditDirector
