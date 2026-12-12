import Std

set_option warningAsError true
set_option linter.unusedSectionVars false

namespace PaleyFocusedDirector

/-- Boundary projection saturation: if `u=d` then every forbidden direction
    contains a point of A and every U-difference is forbidden. `missing`,
    `extra`, and `allowed` count respectively unused quotient slots,
    excess collisions over k-1, and allowed-direction pairs. -/
theorem saturation (d u missing extra allowed : Nat)
    (hu : u = d) (h : 2 * (missing + extra + allowed) = (u-d)*(u-1)) :
    missing = 0 ∧ extra = 0 ∧ allowed = 0 := by
  subst u
  simp at h
  omega

/-- Number of nonsquare unpaired points is at least three, at the exact
    focused-arc boundary. `s` and `h` count the symmetric and its nonsquare
    part; each forbidden origin line contains one U-point or a S-pair. -/
theorem three_radials (d s h bU : Nat) (hd : 5 ≤ d)
    (hs : s + 1 = d) (hh : h ≤ s) (hb : 2*bU + h = 2*d) : 3 ≤ bU := by
  omega

section Algebra
variable {M : Type} [Mul M] [One M]
variable [Std.Associative (α := M) (· * ·)]
variable [Std.Commutative (α := M) (· * ·)]
variable [Std.LawfulIdentity (α := M) (· * ·) 1]

private theorem left_one (a : M) : 1 * a = a :=
  Std.LawfulLeftIdentity.left_id _
private theorem right_one (a : M) : a * 1 = a :=
  Std.LawfulRightIdentity.right_id _

private theorem perm_prod {l k : List M} (h : l.Perm k) : l.prod = k.prod := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [List.prod_cons, ih]
  | swap x y l => simp only [List.prod_cons]; ac_rfl
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-- A common indexing of three products, with each point contributing one. -/
private theorem three_products {D : Type} (l : List D) (f g h : D → M)
    (hp : ∀ x ∈ l, f x * g x * h x = 1) :
    (l.map f).prod * (l.map g).prod * (l.map h).prod = 1 := by
  induction l with
  | nil => simp only [List.map_nil, List.prod_nil, left_one]
  | cons x l ih =>
    have hx : f x * g x * h x = 1 := hp x (by simp)
    have ht := ih (fun y hy => hp y (by simp [hy]))
    simp only [List.map_cons, List.prod_cons]
    calc
      (f x * (l.map f).prod) * (g x * (l.map g).prod) * (h x * (l.map h).prod) =
          (f x * g x * h x) * ((l.map f).prod * (l.map g).prod * (l.map h).prod) := by ac_rfl
      _ = 1 := by rw [hx, ht, left_one]

/-- Abstract exact product-of-directions contradiction. The three exceptional
    triangle directions contribute (-1,1,1); all other common directions and
    all other points contribute 1 in triples. The three concurrent principal
    tangent directions would likewise contribute 1. The input permutations
    express the focused-arc incidence, not an assumed conclusion. -/
theorem no_three_concurrent {D P : Type}
    (dirs : List D) (pts : List P) (f g h : D → M)
    (tA tB tC diag vert horiz : D) (a b c : P → D) (negOne : M)
    (hne : negOne ≠ 1)
    (hd : ∀ x ∈ dirs, f x * g x * h x = 1)
    (hp : ∀ x ∈ pts, f (a x) * g (b x) * h (c x) = 1)
    (hf : f diag = negOne) (hg : g vert = 1) (hh : h horiz = 1)
    (pa : (tA :: pts.map a).Perm (diag :: dirs))
    (pb : (tB :: pts.map b).Perm (vert :: dirs))
    (pc : (tC :: pts.map c).Perm (horiz :: dirs)) :
    f tA * g tB * h tC ≠ 1 := by
  have ea := perm_prod (pa.map f)
  have eb := perm_prod (pb.map g)
  have ec := perm_prod (pc.map h)
  simp only [List.map_cons, List.prod_cons, List.map_map, Function.comp_def] at ea eb ec
  have ep := three_products pts (fun x => f (a x)) (fun x => g (b x)) (fun x => h (c x)) hp
  have ed := three_products dirs f g h hd
  intro ht
  apply hne
  calc
    negOne = (f diag * g vert * h horiz) *
        ((dirs.map f).prod * (dirs.map g).prod * (dirs.map h).prod) := by
          rw [hf, hg, hh, ed]; simp only [right_one]
    _ = (f diag * (dirs.map f).prod) * (g vert * (dirs.map g).prod) *
        (h horiz * (dirs.map h).prod) := by ac_rfl
    _ = (f tA * (pts.map fun x => f (a x)).prod) *
        (g tB * (pts.map fun x => g (b x)).prod) *
        (h tC * (pts.map fun x => h (c x)).prod) := by rw [← ea, ← eb, ← ec]
    _ = (f tA * g tB * h tC) *
        ((pts.map fun x => f (a x)).prod * (pts.map fun x => g (b x)).prod *
         (pts.map fun x => h (c x)).prod) := by ac_rfl
    _ = 1 := by rw [ht, ep, left_one]
end Algebra

#print axioms saturation
#print axioms three_radials
#print axioms no_three_concurrent
end PaleyFocusedDirector
