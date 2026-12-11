import Std

namespace CosetParity49

def bx (a b : Bool) : Bool := a != b

def bxsum : List Bool → Bool
  | [] => false
  | a :: as => bx a (bxsum as)

@[simp] theorem bx_false (a : Bool) : bx a false = a := by cases a <;> decide
@[simp] theorem false_bx (a : Bool) : bx false a = a := by cases a <;> decide

theorem bx_assoc (a b c : Bool) : bx (bx a b) c = bx a (bx b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem bx_shuffle (a b c d : Bool) : bx (bx a b) (bx c d) = bx (bx a c) (bx b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem bx_cancel_cross (a b c : Bool) : bx (bx a b) (bx a c) = bx b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem bx_cancel_edge (a b c : Bool) : bx (bx (bx a b) c) a = bx b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem bx_comm (a b : Bool) : bx a b = bx b a := by cases a <;> cases b <;> decide

-- The XOR of two row sums is the row sum of their edgewise differences.
theorem sum_xor_map {A : Type} (f g : A → Bool) (l : List A) :
    bxsum (l.map fun p => bx (f p) (g p)) = bx (bxsum (l.map f)) (bxsum (l.map g)) := by
  induction l with
  | nil => rfl
  | cons p ps ih => simp only [List.map_cons, bxsum, ih, bx_shuffle]

section Algebra
variable {G : Type} (z : G) (add : G → G → G)
variable (hzero : ∀ a, add a z = a)
variable (hcomm : ∀ a b, add a b = add b a)
variable (hself : ∀ a, add a a = z)

def gsum : List G → G
  | [] => z
  | a :: as => add a (gsum as)

variable (b : G → G → Bool)
variable (bzero : ∀ a, b a z = false)
variable (badd : ∀ a x y, b a (add x y) = bx (b a x) (b a y))
variable (bsym : ∀ a c, b a c = b c a)

include badd bsym in
theorem badd_left (x y v : G) : b (add x y) v = bx (b x v) (b y v) := by
  rw [bsym (add x y) v, badd, bsym v x, bsym v y]

include bzero badd in
theorem bsum (a : G) (l : List G) : b a (gsum z add l) = bxsum (l.map (b a)) := by
  induction l with
  | nil => exact bzero a
  | cons x l ih => simp [gsum, badd, bxsum, ih]

-- A single edge's change after two isotropic translations.
include badd bsym in
theorem isotropic_edge (y x v w : G) (hiso : b x w = false) :
    bx (b (add y x) (add v w)) (b y v) = bx (b x v) (b y w) := by
  rw [badd_left add b badd bsym, badd, badd, hiso, bx_false]
  rw [bx_cancel_edge]
  exact bx_comm (b y w) (b x v)

-- Actual row, with the distinguished vertex excluded from l.
-- The two omitted diagonal cross terms cancel by symmetry.
include bzero badd bsym in
theorem isotropic_row (y x : G) (l : List (G × G))
    (hiso : ∀ p ∈ l, b x p.2 = false) :
    bx (bxsum (l.map fun p => b (add y x) (add p.1 p.2)))
       (bxsum (l.map fun p => b y p.1)) =
    bx (b x (add y (gsum z add (l.map Prod.fst))))
       (b y (add x (gsum z add (l.map Prod.snd)))) := by
  rw [← sum_xor_map]
  have he : l.map (fun p => bx (b (add y x) (add p.1 p.2)) (b y p.1)) =
      l.map (fun p => bx (b x p.1) (b y p.2)) := by
    apply List.map_congr_left
    intro p hp
    exact isotropic_edge add b badd bsym y x p.1 p.2 (hiso p hp)
  rw [he, sum_xor_map, badd, badd, bsym x y, bx_cancel_cross]
  simp only [bsum z add b bzero badd, List.map_map, Function.comp_def]

-- XOR of B over every crossing edge, each unordered pair counted once.
def crossSum (b : G → G → Bool) : List (G × Bool) → Bool
  | [] => false
  | p :: ps => bx (bxsum ((ps.filter fun q => p.2 != q.2).map fun q => b p.1 q.1)) (crossSum b ps)

def side (c : Bool) (l : List (G × Bool)) : List G :=
  (l.filter fun p => p.2 == c).map Prod.fst

include bzero badd bsym in
theorem cut_character (l : List (G × Bool)) :
    crossSum b l = b (gsum z add (side false l)) (gsum z add (side true l)) := by
  induction l with
  | nil => simp [crossSum, side, gsum, bzero]
  | cons p ps ih =>
    rcases p with ⟨x,c⟩
    cases c
    · simp [crossSum, side, gsum, ih, badd_left add b badd bsym, bsum z add b bzero badd, List.map_map, Function.comp_def]
    · simp [crossSum, side, gsum, ih, badd, bsum z add b bzero badd, List.map_map, Function.comp_def, bsym]

-- Construct a translation with total zero and any prescribed even bit pattern.
def selected (v : G) (ds : List Bool) := ds.map fun d => if d then v else z

include hzero hcomm hself in
theorem selected_sum (v : G) (ds : List Bool) :
    gsum z add (selected z v ds) = if bxsum ds then v else z := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    simp only [selected, List.map_cons, gsum, bxsum] at ih ⊢
    rw [ih]
    have hh (a c : Bool) :
        add (if a then v else z) (if c then v else z) =
          if bx a c then v else z := by
      cases a <;> cases c <;> simp [bx, hzero, hcomm z v, hself]
    exact hh d (bxsum ds)

-- Let ell be the total pairing against the isotropic subspace.  The
-- linearized parity change has row ell(x_i) XOR g_i(sum x_j).
def linearRows (ell : G → Bool) (pairs : List ((G → Bool) × G)) : List Bool :=
  let total := gsum z add (pairs.map Prod.snd)
  pairs.map fun p => bx (ell p.2) (p.1 total)

include hzero hcomm hself in
theorem even_right_inverse (ell : G → Bool) (v : G)
    (h0 : ell z = false) (hv : ell v = true)
    (pairs : List ((G → Bool) × Bool))
    (hz : ∀ p ∈ pairs, p.1 z = false)
    (he : bxsum (pairs.map Prod.snd) = false) :
    linearRows z add ell (pairs.map fun p => (p.1, if p.2 then v else z)) = pairs.map Prod.snd := by
  unfold linearRows
  have ht : gsum z add ((pairs.map fun p => (p.1, if p.2 then v else z)).map Prod.snd) = z := by
    simp only [List.map_map, Function.comp_def]
    have hh := selected_sum z add hzero hcomm hself v (pairs.map Prod.snd)
    rw [he] at hh
    simpa [selected, List.map_map, Function.comp_def] using hh
  rw [ht]
  simp only [List.map_map, Function.comp_def]
  apply List.map_congr_left
  intro p hp
  rw [hz p hp]
  cases hd : p.2 <;> simp [h0, hv]

-- If the total pairing vanishes identically, only evaluations of the
-- single common sum remain. This is precisely the low-rank alternative.
theorem zero_total_rows (ell : G → Bool) (h0 : ∀ x, ell x = false)
    (pairs : List ((G → Bool) × G)) :
    linearRows z add ell pairs =
      pairs.map (fun p => p.1 (gsum z add (pairs.map Prod.snd))) := by
  simp [linearRows, h0]

end Algebra

#print axioms isotropic_edge
#print axioms isotropic_row
#print axioms cut_character
#print axioms selected_sum
#print axioms even_right_inverse
#print axioms zero_total_rows

end CosetParity49
