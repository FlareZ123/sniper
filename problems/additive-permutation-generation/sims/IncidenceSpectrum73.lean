import Std

/-! Integer algebra of the exact incidence-Gram spectrum on {-r,...,r}.
The real spectral decomposition and dimension/orthogonality arguments are in
`incidence-spectrum-agent73.md`. Here we prove all-order eigenvector and
central-restriction equations using finite sums (not numerical eigenvalues). -/
namespace IncidenceSpectrum73

-- One-based prefix sum; the summand at zero is deliberately unused.
def ps : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => ps n f + f (n+1)

theorem ps_congr (n : Nat) (f g : Nat → Int)
    (h : ∀ j, 1 ≤ j → j ≤ n → f j = g j) : ps n f = ps n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [ps, ps, ih (fun j hj hj' => h j hj (by omega)), h (n+1) (by omega) (by omega)]

theorem ps_shift (n : Nat) (f : Nat → Int) :
    ps (n+1) f = f 1 + ps n (fun j => f (j+1)) := by
  induction n with
  | zero => simp [ps]
  | succ n ih =>
    rw [ps, ih, ps]
    omega

theorem ps_affine (n : Nat) (a b : Int) :
    2 * ps n (fun j => a + b * (j:Int)) =
      (n:Int) * (2*a + b*((n:Int)+1)) := by
  induction n with
  | zero => simp [ps]
  | succ n ih =>
    rw [ps]; push_cast
    grind

theorem ps_linear_moment (n : Nat) (a b : Int) :
    6 * ps n (fun j => (j:Int)*(a+b*(j:Int))) =
      (n:Int)*((n:Int)+1)*(3*a+b*(2*(n:Int)+1)) := by
  induction n with
  | zero => simp [ps]
  | succ n ih =>
    rw [ps]; push_cast
    grind

-- Matrix of size r, i=1..r; C_ij=1_{i+j>=r+1}, D_ii=2r+1-i.
-- Thus this is (D+t C) f, exactly; prefix difference is its C f row.
def op (r : Nat) (t : Int) (f : Nat → Int) (i : Nat) : Int :=
  (2*(r:Int)+1-(i:Int))*f i + t*(ps r f - ps (r-i) f)

def one : Nat → Int := fun _ => 1
def idx : Nat → Int := fun i => i

theorem ps_one (n : Nat) : ps n one = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [ps, one, ih, Int.natCast_succ]

theorem ps_idx (n : Nat) : 2*ps n idx = (n:Int)*((n:Int)+1) := by
  change 2 * ps n (fun j : Nat => (j:Int)) = _
  simpa using ps_affine n 0 1

theorem anti_constant (r i : Nat) (hi : i ≤ r) :
    op r 1 one i = (2*(r:Int)+1)*one i := by
  simp [op, ps_one, one, Int.ofNat_sub hi]
  grind

theorem symmetric_kernel (r i : Nat) (hi : i ≤ r) : op r (-2) idx i = 0 := by
  have h := ps_idx r
  have h' := ps_idx (r-i)
  rw [Int.ofNat_sub hi] at h'
  unfold op
  change (2*(r:Int)+1-(i:Int))*(i:Int) + (-2)*(ps r idx - ps (r-i) idx)=0
  grind

def affineEig (r : Nat) : Nat → Int := fun i => 2*(r:Int)+1-3*(i:Int)

theorem symmetric_affine (r i : Nat) (hi : i ≤ r) :
    op r (-2) (affineEig r) i = (2*(r:Int)+1)*affineEig r i := by
  have h := ps_affine r (2*(r:Int)+1) (-3)
  have h' := ps_affine (r-i) (2*(r:Int)+1) (-3)
  rw [Int.ofNat_sub hi] at h'
  have e : (fun j : Nat => 2*(r:Int)+1 + (-3)*(j:Int)) = affineEig r := by
    funext j; unfold affineEig; grind
  rw [e] at h h'
  unfold op
  simp only [affineEig]
  grind

-- Outer eigenvectors; symmetric ones are doubled to avoid fractions.
def antiLow (r : Nat) (i : Nat) : Int :=
  if i < r then -1 else (r:Int)-1

def antiHigh (r : Nat) (i : Nat) : Int :=
  if i = 1 then 2-(r:Int) else if i < r then 1 else 0

def symLow (r : Nat) (i : Nat) : Int :=
  if i < r then 2*((r:Int)+1-3*(i:Int)) else ((r:Int)-1)*((r:Int)-2)

def symHigh (r : Nat) (i : Nat) : Int :=
  if i = 1 then ((r:Int)-2)*((r:Int)-3)
  else if i < r then 2*(3*(i:Int)-2*(r:Int)) else 0

theorem antiLow_prefix (r k : Nat) (hk : k < r) : ps k (antiLow r) = -(k:Int) := by
  have e := ps_congr k (antiLow r) (fun _ => -1) (by
    intro j hj hj'; simp [antiLow, show j < r by omega])
  have h := ps_affine k (-1) 0
  simp at h
  rw [e]; omega

theorem antiLow_total (r : Nat) (hr : 1 ≤ r) : ps r (antiLow r) = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, r = k+1 := ⟨r-1, by omega⟩
  rw [ps, antiLow_prefix _ _ (by omega)]
  simp [antiLow, Int.natCast_succ]; omega

theorem anti_low_eigen (r i : Nat) (hr : 2 ≤ r) (hi : 1 ≤ i) (hi' : i ≤ r) :
    op r 1 (antiLow r) i = ((r:Int)+1)*antiLow r i := by
  rw [op, antiLow_total _ (by omega), antiLow_prefix _ _ (by omega), Int.ofNat_sub hi']
  by_cases h : i < r
  · simp [antiLow, h]; grind
  · have eq : i = r := by omega
    subst i; simp [antiLow]; grind

-- First-entry perturbation identity (one-based).
theorem ps_first_adjust (k : Nat) (f : Nat → Int) (a : Int) (hk : 1 ≤ k) :
    ps k (fun j => if j = 1 then a else f j) = ps k f + a-f 1 := by
  obtain ⟨m,rfl⟩ : ∃ m, k=m+1 := ⟨k-1,by omega⟩
  rw [ps_shift, ps_shift]
  have e := ps_congr m (fun j => if j+1=1 then a else f (j+1))
    (fun j => f (j+1)) (by intro j hj hj'; simp [show j ≠ 0 by omega])
  rw [e]; simp; omega

theorem antiHigh_prefix (r k : Nat) (hk : 1 ≤ k) (hk' : k < r) :
    ps k (antiHigh r) = (k:Int)+1-(r:Int) := by
  rw [ps_congr k (antiHigh r) (fun j => if j=1 then 2-(r:Int) else one j) (by
    intro j hj hj'; simp [antiHigh, one, show j<r by omega])]
  rw [ps_first_adjust _ _ _ hk, ps_one]; simp [one]; omega

theorem antiHigh_total (r : Nat) (hr : 2 ≤ r) : ps r (antiHigh r) = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, r=k+1 := ⟨r-1,by omega⟩
  rw [ps, antiHigh_prefix _ _ (by omega) (by omega)]
  simp [antiHigh, Int.natCast_succ]; omega

theorem anti_high_eigen (r i : Nat) (hr : 3 ≤ r) (hi : 1 ≤ i) (hi' : i ≤ r) :
    op r 1 (antiHigh r) i = (2*(r:Int))*antiHigh r i := by
  rw [op, antiHigh_total _ (by omega)]
  by_cases h : i < r
  · rw [antiHigh_prefix _ _ (by omega) (by omega), Int.ofNat_sub hi']
    by_cases h1 : i=1
    · subst i; simp [antiHigh] <;> grind
    · simp [antiHigh,h,h1]; grind
  · have eq : i=r := by omega
    subst i; simp [antiHigh, show r ≠ 1 by omega, ps] <;> grind

theorem symLow_prefix (r k : Nat) (hk : k < r) :
    ps k (symLow r) = (k:Int)*(2*(r:Int)-3*(k:Int)-1) := by
  have h := ps_affine k (2*((r:Int)+1)) (-6)
  have e := ps_congr k (symLow r) (fun j => 2*((r:Int)+1)+(-6)*(j:Int)) (by
    intro j hj hj'; simp [symLow, show j<r by omega]; grind)
  rw [← e] at h
  grind

theorem symLow_total (r : Nat) (hr : 1 ≤ r) : ps r (symLow r) = 0 := by
  obtain ⟨k,rfl⟩ : ∃ k, r=k+1 := ⟨r-1,by omega⟩
  rw [ps, symLow_prefix _ _ (by omega)]
  simp [symLow,Int.natCast_succ]; grind

theorem sym_low_eigen (r i : Nat) (hr : 3 ≤ r) (hi : 1 ≤ i) (hi' : i ≤ r) :
    op r (-2) (symLow r) i = ((r:Int)+1)*symLow r i := by
  rw [op, symLow_total _ (by omega), symLow_prefix _ _ (by omega), Int.ofNat_sub hi']
  by_cases h : i<r
  · simp [symLow,h]; grind
  · have e : i=r := by omega
    subst i; simp [symLow]; grind

theorem symHigh_prefix (r k : Nat) (hk : 1 ≤ k) (hk' : k < r) :
    ps k (symHigh r) = (k:Int)*(3*(k:Int)+3-4*(r:Int)) + ((r:Int)-2)*((r:Int)-3) - (6-4*(r:Int)) := by
  let f : Nat → Int := fun j => 2*(3*(j:Int)-2*(r:Int))
  have h := ps_affine k (-4*(r:Int)) 6
  have e : (fun j : Nat => -4*(r:Int)+6*(j:Int)) = f := by funext j; dsimp [f]; grind
  rw [e] at h
  rw [ps_congr k (symHigh r) (fun j => if j=1 then ((r:Int)-2)*((r:Int)-3) else f j) (by
    intro j hj hj'; simp [symHigh,f,show j<r by omega])]
  rw [ps_first_adjust _ _ _ hk]; dsimp [f]; grind

theorem symHigh_total (r : Nat) (hr : 2 ≤ r) : ps r (symHigh r) = 0 := by
  obtain ⟨k,rfl⟩ : ∃ k, r=k+1 := ⟨r-1,by omega⟩
  rw [ps, symHigh_prefix _ _ (by omega) (by omega)]
  simp [symHigh,Int.natCast_succ]; grind

theorem sym_high_eigen (r i : Nat) (hr : 4 ≤ r) (hi : 1 ≤ i) (hi' : i ≤ r) :
    op r (-2) (symHigh r) i = (2*(r:Int))*symHigh r i := by
  rw [op, symHigh_total _ (by omega)]
  by_cases h : i<r
  · rw [symHigh_prefix _ _ (by omega) (by omega), Int.ofNat_sub hi']
    by_cases h1 : i=1
    · subst i; simp [symHigh] <;> grind
    · simp [symHigh,h,h1]; grind
  · have e : i=r := by omega
    subst i; simp [symHigh,show r ≠ 1 by omega,ps] <;> grind

-- Padding by two zero endpoints reduces the central block by a shift of 3.
def embed (r : Nat) (f : Nat → Int) (j : Nat) : Int :=
  if j = 1 ∨ j = r+2 then 0 else f (j-1)

theorem embed_prefix (r k : Nat) (f : Nat → Int) (hk : k ≤ r) :
    ps (k+1) (embed r f) = ps k f := by
  rw [ps_shift]
  have e := ps_congr k (fun j => embed r f (j+1)) f (by
    intro j hj hj'; unfold embed
    rw [ite_eq_right (by omega : ¬ (j+1=1 ∨ j+1=r+2))]
    simp)
  rw [e]; simp [embed]

theorem embed_total (r : Nat) (f : Nat → Int) : ps (r+2) (embed r f) = ps r f := by
  rw [ps, embed_prefix r r f (by omega)]
  simp [embed]

theorem central_restriction (r i : Nat) (t : Int) (f : Nat → Int)
    (hi : 1 ≤ i) (hi' : i ≤ r) :
    op (r+2) t (embed r f) (i+1) = op r t f i + 3*f i := by
  unfold op
  rw [embed_total, show r+2-(i+1)=r-i+1 by omega,
    embed_prefix r (r-i) f (by omega)]
  have h : embed r f (i+1) = f i := by
    unfold embed; rw [ite_eq_right (by omega : ¬ (i+1=1 ∨ i+1=r+2))]; simp
  rw [h]; push_cast; grind

theorem central_endpoints (r : Nat) (t : Int) (f : Nat → Int) (h : ps r f = 0) :
    op (r+2) t (embed r f) 1 = 0 ∧ op (r+2) t (embed r f) (r+2) = 0 := by
  unfold op
  rw [embed_total, h, show r+2-1=r+1 by omega, embed_prefix r r f (by omega), h]
  simp [embed, ps]

-- Source-faithful literal edge predicate and its degree count.
def within (r a : Int) : Prop := -r ≤ a ∧ a ≤ r
def literalEdge (r a b c : Int) : Prop := within r a ∧ within r b ∧ within r c ∧ a+b+c=0

theorem literal_pair_iff (r a b : Int) (ha : within r a) (hb : within r b) :
    (∃ c, literalEdge r a b c) ↔ within r (a+b) := by
  constructor
  · rintro ⟨c, hc⟩; unfold literalEdge within at *; omega
  · intro h; exact ⟨-a-b, by unfold literalEdge within at *; omega⟩

theorem literal_unique (r a b c d : Int) (h : literalEdge r a b c) (h' : literalEdge r a b d) : c=d := by
  unfold literalEdge at *; omega

theorem literal_degree_length (r a : Int) (_ha : within r a) :
    min r (r-a) - max (-r) (-r-a) + 1 = 2*r+1 - (if a<0 then -a else a) := by
  by_cases h : a<0
  · simp [h, Int.min_eq_left (by omega : r ≤ r-a), Int.max_eq_right (by omega : -r ≤ -r-a)]; omega
  · simp [h, Int.min_eq_right (by omega : r-a ≤ r), Int.max_eq_left (by omega : -r-a ≤ -r)]; omega

-- Exact equivalence with the source's additive permutations on the signed interval.
def labelPerm (r : Int) (f : Int → Int) : Prop :=
  (∀ x, within r x → within r (f x)) ∧
  (∀ x y, within r x → within r y → f x = f y → x=y) ∧
  (∀ y, within r y → ∃ x, within r x ∧ f x=y)

def additive (r : Int) (f : Int → Int) : Prop :=
  labelPerm r f ∧ labelPerm r (fun x => x+f x)

def matching (r : Int) (f g : Int → Int) : Prop :=
  labelPerm r f ∧ labelPerm r g ∧ ∀ x, within r x → literalEdge r x (f x) (g x)

theorem neg_labelPerm (r : Int) (f : Int → Int) :
    labelPerm r f ↔ labelPerm r (fun x => -f x) := by
  constructor <;> rintro ⟨hm,hi,hs⟩ <;> refine ⟨?_,?_,?_⟩
  all_goals first
  | intro x hx; have h := hm x hx; unfold within at *; dsimp at *; omega
  | intro x y hx hy he; apply hi x y hx hy; dsimp at *; omega
  | intro y hy
    have hn : within r (-y) := by unfold within at *; omega
    obtain ⟨x,hx,he⟩ := hs (-y) hn
    exact ⟨x,hx,by dsimp at *; omega⟩

theorem additive_iff_matching (r : Int) (f : Int → Int) :
    additive r f ↔ matching r f (fun x => -(x+f x)) := by
  constructor
  · rintro ⟨hf,hs⟩
    have hg := (neg_labelPerm r (fun x => x+f x)).mp hs
    refine ⟨hf,hg,?_⟩
    intro x hx; refine ⟨hx,hf.1 x hx,hg.1 x hx,?_⟩; dsimp; omega
  · rintro ⟨hf,hg,_⟩
    exact ⟨hf,(neg_labelPerm r (fun x => x+f x)).mpr hg⟩

theorem matching_third_unique (r : Int) (f g : Int → Int) (h : matching r f g)
    (x : Int) (hx : within r x) : g x = -(x+f x) := by
  have he := h.2.2 x hx
  unfold literalEdge at he; omega

-- The two-dimensional symmetric even-sector determinant and gap bound.
theorem even_root_polynomial (r : Int) :
    9*(2*r+1)^2 - 24*r*(r+1) = 3*(2*r+1)^2+6 := by grind

theorem even_gap_square (n : Int) (h : 5 ≤ n) :
    3*n^2+6 ≤ (2*n-1)^2 := by
  have a : 0 ≤ (n-5)*(n+1) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms ps_affine
#print axioms ps_linear_moment
#print axioms anti_constant
#print axioms symmetric_kernel
#print axioms symmetric_affine
#print axioms anti_low_eigen
#print axioms anti_high_eigen
#print axioms sym_low_eigen
#print axioms sym_high_eigen
#print axioms central_restriction
#print axioms central_endpoints
#print axioms additive_iff_matching
#print axioms matching_third_unique
#print axioms literal_pair_iff
#print axioms literal_unique
#print axioms literal_degree_length
#print axioms even_root_polynomial
#print axioms even_gap_square

end IncidenceSpectrum73
