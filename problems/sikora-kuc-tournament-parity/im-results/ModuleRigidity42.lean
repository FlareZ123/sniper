import Std

/-! Arithmetic and Boolean cores for the module/co-occurrence rigidity proof.
The graph-theoretic hypotheses (positive support construction, carousel deletion,
clone correspondence, and the support identity) are established in prose. -/
namespace ModuleRigidity42

theorem module_size_bound (s cap d1 d2 : Int)
    (h1 : -cap ≤ d1) (h2 : d2 ≤ cap)
    (hd : d2 - d1 = 2 * (s - 1)) : s ≤ cap + 1 := by omega

theorem even_module_size (s d1 d2 : Int)
    (h1 : -1 ≤ d1) (h2 : d2 ≤ 1)
    (hd : d2 - d1 = 2 * (s - 1)) : s ≤ 2 := by omega

theorem odd_module_size (s d1 d2 : Int)
    (h1 : 0 ≤ d1) (h2 : d2 ≤ 0)
    (hd : d2 - d1 = 2 * (s - 1)) : s ≤ 1 := by omega

theorem clone_degree_eq (c a b : Nat)
    (h1 : c + 2*a ≤ c + a+b) (h2 : c + 2*b ≤ c+a+b) : a = b := by omega

theorem transfer_one (c a b : Nat) :
    c+2*a+2*b ≤ c+3*a+b ∨ c+2*a+2*b ≤ c+a+3*b := by omega

theorem clone_sign_eq (d a b : Int)
    (ha : a = -1 ∨ a = 1) (hb : b = -1 ∨ b = 1)
    (h1 : -1 ≤ d+2*a) (h2 : d+2*a ≤ 1)
    (h3 : -1 ≤ d+2*b) (h4 : d+2*b ≤ 1) : a=b := by omega

theorem balanced_row (d a b : Int)
    (he : ∃ k : Int, d=2*k) (ha : a = -1 ∨ a=1) (hb : b = -1 ∨ b=1)
    (hp : 0 < d-a) (hn : d-b < 0) : d=0 := by omega

def bit (b : Bool) : Nat := if b then 1 else 0

theorem hamming_atom (a b : Bool) :
    bit a + bit b = 2 * bit (a && b) + bit (a != b) := by
  cases a <;> cases b <;> decide

theorem hamming_triangle_atom (a b c : Bool) :
    bit (a != c) ≤ bit (a != b) + bit (b != c) := by
  cases a <;> cases b <;> cases c <;> decide

def hamming (a b : List Bool) : Nat := ((a.zip b).map (fun p => bit (p.1 != p.2))).sum

theorem hamming_triangle (a b c : List Bool)
    (hab : a.length = b.length) (hbc : b.length = c.length) :
    hamming a c ≤ hamming a b + hamming b c := by
  induction a generalizing b c with
  | nil => simp [hamming]
  | cons x xs ih =>
    cases b with
    | nil => simp at hab
    | cons y ys =>
      cases c with
      | nil => simp at hbc
      | cons z zs =>
        simp only [List.length_cons, Nat.succ.injEq] at hab hbc
        have h := ih ys zs hab hbc
        have h' := hamming_triangle_atom x y z
        simp [hamming] at h ⊢
        omega

#print axioms module_size_bound
#print axioms even_module_size
#print axioms odd_module_size
#print axioms clone_degree_eq
#print axioms transfer_one
#print axioms clone_sign_eq
#print axioms balanced_row
#print axioms hamming_atom
#print axioms hamming_triangle_atom
#print axioms hamming_triangle

end ModuleRigidity42
