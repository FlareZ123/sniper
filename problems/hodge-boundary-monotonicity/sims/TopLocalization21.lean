import Std

/-! Rational scalar cores and exact five-vertex witness for the top-localization
    theorem. The Hilbert-valued projection and simplicial indexing are proved
    analytically in the manuscript, not claimed formalized here. -/
namespace TopLocalization21
set_option autoImplicit false


/-- Cross-multiplied spectral bound, with the upper co-degree factor. -/
theorem spectral_bound (p l m d b : Rat) (_hp : 0 < p) (hl : 0 < l)
    (hm : 0 < m) (hd : 1 <= d) (hb : l <= d*b)
    (h : p*l*l + m*b <= (p+1)*l*m) :
    p*d*l <= ((p+1)*d-1)*m := by
  have hd0 : 0 <= d := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right h hd0
  have h2 := Rat.mul_le_mul_of_nonneg_left hb (Rat.le_of_lt hm)
  have h3 : l*(p*d*l) <= l*(((p+1)*d-1)*m) := by grind
  exact Rat.le_of_mul_le_mul_left h3 hl

/-- If the upper-localization energy is at least the squared upper norm,
    exact adjacent monotonicity follows. -/
theorem spectral_exact (p l m : Rat) (hp : 0 < p) (hl : 0 < l)
    (_hm : 0 < m) (h : p*l*l + m*l <= (p+1)*l*m) : l <= m := by
  have h1 : (p*l)*l <= (p*l)*m := by grind
  exact Rat.le_of_mul_le_mul_left h1 (Rat.mul_pos hp hl)

/-- The linear diamond defect of a log mass. Bit masks identify subsets. -/
def defect (g : Nat -> Rat) (T i j : Nat) : Rat :=
  g (T - 2^i) + g (T - 2^j) - g T - g (T - 2^i - 2^j)

/-- A compatibility relation for the three tetrahedra 0123,0134,0234.
    It holds for every log mass (not just log-submodular ones). -/
theorem compatibility (g : Nat -> Rat) :
    defect g 15 1 3 - defect g 15 2 3 =
    defect g 27 1 3 - defect g 27 3 4 -
    defect g 29 2 3 + defect g 29 3 4 := by
  simp [defect] <;> grind

/-- If one factor has all the zero defects of the witness, its two
    coupled positive edges must vanish by the ultrametric inequality. -/
theorem factor_zero (g : Nat -> Rat)
    (h0 : defect g 15 1 2 = 0)
    (h1 : defect g 27 1 3 = 0) (h2 : defect g 27 3 4 = 0)
    (h3 : defect g 29 2 3 = 0) (h4 : defect g 29 3 4 = 0)
    (hpos : 0 <= defect g 15 1 3)
    (hu : defect g 15 1 3 <= defect g 15 1 2 ∨ defect g 15 2 3 <= defect g 15 1 2) :
    defect g 15 1 3 = 0 := by
  have hc := compatibility g
  have he : defect g 15 1 3 = defect g 15 2 3 := by grind
  grind

theorem sum_nonneg {A : Type} (fs : List A) (v : A -> Rat)
    (hn : forall a, a ∈ fs -> 0 <= v a) : 0 <= (fs.map v).sum := by
  induction fs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Rat.add_nonneg (hn x (by simp)) (ih (by intro a ha; exact hn a (by simp [ha])))

/-- The nonnegative finite-sum zero principle needed for the factorization obstruction. -/
theorem sum_zero_member {A : Type} (fs : List A) (v : A -> Rat)
    (hn : forall a, a ∈ fs -> 0 <= v a)
    (hz : (fs.map v).sum = 0) : forall a, a ∈ fs -> v a = 0 := by
  induction fs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 <= v x := hn x (by simp)
    have hn' : forall a, a ∈ xs -> 0 <= v a := by
      intro a ha
      exact hn a (by simp [ha])
    have hs := sum_nonneg xs v hn'
    simp only [List.map_cons, List.sum_cons] at hz
    have hx0 : v x = 0 := by grind
    have hs0 : (xs.map v).sum = 0 := by grind
    intro a ha
    rcases List.mem_cons.mp ha with h | h
    · simpa [h] using hx0
    · exact ih hn' hs0 a h

theorem sum_map_zero {A : Type} (fs : List A) : (fs.map (fun _ => (0 : Rat))).sum = 0 := by
  induction fs with
  | nil => rfl
  | cons g gs ih => simp only [List.map_cons, List.sum_cons]; rw [ih]; grind

/-- No finite family of nonnegative ultrametric defect factors can reproduce
    the five exact zeros and the positive edge of the witness. -/
theorem no_factorization (fs : List (Nat -> Rat))
    (hn : forall g, g ∈ fs -> forall T i j, (T = 15 ∨ T = 27 ∨ T = 29) -> i < j -> T.testBit i = true -> T.testBit j = true -> 0 <= defect g T i j)
    (hu : forall g, g ∈ fs -> defect g 15 1 3 <= defect g 15 1 2 ∨ defect g 15 2 3 <= defect g 15 1 2)
    (h0 : (fs.map (fun g => defect g 15 1 2)).sum = 0)
    (h1 : (fs.map (fun g => defect g 27 1 3)).sum = 0)
    (h2 : (fs.map (fun g => defect g 27 3 4)).sum = 0)
    (h3 : (fs.map (fun g => defect g 29 2 3)).sum = 0)
    (h4 : (fs.map (fun g => defect g 29 3 4)).sum = 0)
    (h5 : (fs.map (fun g => defect g 15 1 3)).sum = 1) : False := by
  have hz : forall g, g ∈ fs -> defect g 15 1 3 = 0 := by
    intro g hg
    exact factor_zero g
      (sum_zero_member fs (fun g => defect g 15 1 2) (fun g hg => hn g hg 15 1 2 (by decide) (by decide) (by decide) (by decide)) h0 g hg)
      (sum_zero_member fs (fun g => defect g 27 1 3) (fun g hg => hn g hg 27 1 3 (by decide) (by decide) (by decide) (by decide)) h1 g hg)
      (sum_zero_member fs (fun g => defect g 27 3 4) (fun g hg => hn g hg 27 3 4 (by decide) (by decide) (by decide) (by decide)) h2 g hg)
      (sum_zero_member fs (fun g => defect g 29 2 3) (fun g hg => hn g hg 29 2 3 (by decide) (by decide) (by decide) (by decide)) h3 g hg)
      (sum_zero_member fs (fun g => defect g 29 3 4) (fun g hg => hn g hg 29 3 4 (by decide) (by decide) (by decide) (by decide)) h4 g hg)
      (hn g hg 15 1 3 (by decide) (by decide) (by decide) (by decide)) (hu g hg)
  have he : fs.map (fun g => defect g 15 1 3) = fs.map (fun _ => (0 : Rat)) :=
    List.map_congr_left hz
  rw [he] at h5
  have hzero := sum_map_zero fs
  grind

/-- Exact integer log mass on all subsets of the five-vertex set.
    The small mass values on missing tetrahedra and outer layers give
    one full log-submodular extension. -/
def card (S : Nat) : Nat := ([0,1,2,3,4].filter (fun i => S.testBit i)).length

def exponent (S : Nat) : Int :=
  if S = 0 then -12
  else if card S = 1 then -4
  else if S = 31 then -20
  else if S = 23 || S = 30 then -5
  else (if S = 6 then 1 else 0) + (if S = 7 then 1 else 0) -
       (if S.testBit 0 && S.testBit 1 then 1 else 0)

def idefect (T i j : Nat) : Int :=
  exponent (T-2^i) + exponent (T-2^j) - exponent T - exponent (T-2^i-2^j)

def allDiamonds : List (Nat × Nat × Nat) :=
  (List.range 32).flatMap (fun T =>
    (List.range 5).flatMap (fun i =>
      (List.range 5).filterMap (fun j =>
        if i < j && T.testBit i && T.testBit j then some (T,i,j) else none)))

theorem full_log_submodular : allDiamonds.all (fun (T,i,j) => 0 <= idefect T i j) = true := by decide

theorem tetrahedron_defects :
    [idefect 15 0 1, idefect 15 0 2, idefect 15 0 3,
     idefect 15 1 2, idefect 15 1 3, idefect 15 2 3] = [1,0,0,0,1,1] ∧
    [idefect 27 0 1, idefect 27 0 3, idefect 27 0 4,
     idefect 27 1 3, idefect 27 1 4, idefect 27 3 4] = [1,0,0,0,0,0] ∧
    [idefect 29 0 2, idefect 29 0 3, idefect 29 0 4,
     idefect 29 2 3, idefect 29 2 4, idefect 29 3 4] = [0,0,0,0,0,0] := by decide

/-- Log-marginals of vertex 3: the containment representation would force
    equality of the three high events, contradicting the low union. -/
theorem marginal_obstruction :
    [exponent 11-exponent 3, exponent 13-exponent 5, exponent 25-exponent 17,
     exponent 27-exponent 19, exponent 29-exponent 21, exponent 15-exponent 7]
       = [0,0,0,0,0,-1] := by decide

/-- The lower-level threshold defect is a P4 and has an exact negative direction. -/
theorem path4_negative :
    let a : Rat := -2
    let b : Rat := 1
    let c : Rat := 1
    let d : Rat := -2
    b^2 + (a+c)^2 + (b+d)^2 + c^2 + 2*(a*b+b*c+c*d) = -2 := by grind

end TopLocalization21

#print axioms TopLocalization21.spectral_bound
#print axioms TopLocalization21.spectral_exact
#print axioms TopLocalization21.compatibility
#print axioms TopLocalization21.factor_zero
#print axioms TopLocalization21.no_factorization
#print axioms TopLocalization21.full_log_submodular
#print axioms TopLocalization21.tetrahedron_defects
#print axioms TopLocalization21.marginal_obstruction
#print axioms TopLocalization21.path4_negative
