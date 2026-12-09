import Std

namespace CubicM2Review87

-- Finite graph on a literal finite list of vertices; symmetry and looplessness
-- are stored separately, and the independent-set and complement clique tests
-- are the same Boolean recursion, not a surrogate polynomial condition.
structure Graph (n : Nat) where
  adj : Fin n → Fin n → Bool
  sym : ∀ a b, adj a b = adj b a
  loopless : ∀ a, adj a a = false

def complement {n : Nat} (G : Graph n) : Graph n where
  adj a b := if a = b then false else !G.adj a b
  sym := by
    intro a b
    by_cases h : a = b
    · subst b; simp
    · simp [h, Ne.symm h, G.sym a b]
  loopless := by intro a; simp

def powerset {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::xs => let ss := powerset xs; ss ++ ss.map (a::·)

def allPairs {α : Type} (f : α → α → Bool) : List α → Bool
  | [] => true
  | a::xs => xs.all (f a) && allPairs f xs

def independent {n : Nat} (G : Graph n) (xs : List (Fin n)) : Bool :=
  allPairs (fun a b => !G.adj a b) xs

def clique {n : Nat} (G : Graph n) (xs : List (Fin n)) : Bool := allPairs G.adj xs

theorem complement_clique {n : Nat} (G : Graph n) (xs : List (Fin n))
    (h : xs.Nodup) : clique (complement G) xs = independent G xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.nodup_cons] at h
    unfold clique independent at *
    simp only [allPairs, ih h.2]
    have he : xs.all ((complement G).adj a) = xs.all (fun b => !G.adj a b) := by
      apply Bool.eq_iff_iff.mpr
      simp only [List.all_eq_true]
      constructor <;> intro H b hb
      · have hn : a ≠ b := by intro eq; apply h.1; simpa [eq] using hb
        simpa [complement, hn] using H b hb
      · have hn : a ≠ b := by intro eq; apply h.1; simpa [eq] using hb
        simpa [complement, hn] using H b hb
    rw [he]

def mulLinear (p : List Int) : List Int := (p++[0]).zipWith (·+·) (0::p)
def coeffs (n b p : Int) : List Int := [1,n,2*n-3+b,n-2+2*b+p,b+2*p,p]

theorem factorCoefficients (n b p : Int) :
  mulLinear (mulLinear [1,n-2,b,p]) = coeffs n b p := by
  simp [mulLinear, coeffs]
  omega

def delta (n b p : Int) (i : Nat) : Int := (coeffs n b p).getD (i+1) 0 - (coeffs n b p).getD i 0

def valley (n b p : Int) : Prop :=
  ∃ i j : Nat, i<j ∧ j<5 ∧ delta n b p i < 0 ∧ 0 < delta n b p j

def unimodal (n b p : Int) : Prop :=
  ∃ k : Nat, k≤5 ∧ (∀ i, i<k → 0≤delta n b p i) ∧
    (∀ i, k≤i → i<5 → delta n b p i≤0)

-- First negative difference, or the endpoint if none exists.
theorem firstCut (f : Nat → Int) (N : Nat) :
    ∃ k, k ≤ N ∧ (∀ i, i < k → 0 ≤ f i) ∧ (k = N ∨ f k < 0) := by
  induction N with
  | zero => exact ⟨0, by omega, by intro i hi; omega, Or.inl rfl⟩
  | succ N ih =>
    rcases ih with ⟨k,hk,hup,hend⟩
    rcases hend with h|h
    · subst k
      by_cases hn : f N < 0
      · exact ⟨N, by omega, hup, Or.inr hn⟩
      · refine ⟨N+1, by omega, ?_, Or.inl rfl⟩
        intro i hi
        by_cases he : i=N
        · simpa [he] using Int.le_of_not_gt hn
        · exact hup i (by omega)
    · exact ⟨k,by omega,hup,Or.inr h⟩

-- A finite sequence is weakly unimodal iff there is no strict adjacent descent
-- followed by a strict adjacent ascent. Here the exact length is six.
theorem noValley_iff_unimodal (n b p : Int) : ¬valley n b p ↔ unimodal n b p := by
  constructor
  · intro hn
    rcases firstCut (delta n b p) 5 with ⟨k,hk,hup,hend⟩
    refine ⟨k,hk,hup,?_⟩
    intro i hik hi
    rcases hend with h|h
    · omega
    · by_cases he : i=k
      · simpa [he] using Int.le_of_lt h
      · by_cases hpos : delta n b p i ≤ 0
        · exact hpos
        · exact False.elim (hn ⟨k,i,by omega,hi,h,by omega⟩)
  · intro ⟨k,hk,hup,hdown⟩ ⟨i,j,hij,hj,hd,ha⟩
    by_cases h : i<k
    · have := hup i h; omega
    · have := hdown j (by omega) hj; omega

-- Formalize the exact scalar step: the graph-to-shadow bounds enter as explicit
-- hypotheses; the theorem does not pretend to prove the external FFK theorem.
theorem positive_b_implies_unimodal (n b p : Int) (hn : 5≤n) (hb : 0≤b) (hp : 0<p) : unimodal n b p := by
  apply (noValley_iff_unimodal n b p).mp
  intro ⟨i,j,hij,hj,hd,ha⟩
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  have hj' : j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with h|h|h|h <;> rcases hj' with z|z|z|z <;>
    subst i <;> subst j <;> simp [delta, coeffs] at hd ha <;> omega

theorem negative_b_valley (n D p : Int) (hn : 5≤n) (_hD : 0<D) (hDn : D≤n-3) (hDp : D≤p)
  (hv : valley n (-D) p) : p-D≤n-2 ∧ p≤n+D-2 := by
  rcases hv with ⟨i,j,hij,hj,hd,ha⟩
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  have hj' : j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with h|h|h|h <;> rcases hj' with z|z|z|z <;>
    subst i <;> subst j <;> simp [delta, coeffs] at hd ha <;> omega

-- A2,A3,A4 are the exact colored colex shadow functions, with their finite
-- arithmetic facts checked in CubicMultiplicityTwo.lean by the Director.
theorem threshold_of_shadows
    (A2 A3 A4 : Int → Int) (n b p : Int)
    (hn : 5≤n) (hn130 : n≤130) (hp : 1≤p)
    (h2 : A2 p≤2*n-3+b) (h3 : A3 p≤n-2+2*b+p) (h4 : A4 p≤b+2*p)
    (cap : ∀ z, 577≤z → 133≤A2 z)
    (steep : ∀ z, 1≤z → z≤576 → z+1<A2 z+A3 z)
    (tail : ∀ z, 1≤z → z≤127 → z≤A4 z)
    (unique : ∀ z, 1≤z → z≤255 → A4 z<2*z → A4 z≤z+128 → z=132)
    (v132 : A4 132=260)
    (hnu : ¬unimodal n b p) : n=130 ∧ b= -4 ∧ p=132 := by
  have hb : b<0 := by
    apply Classical.byContradiction
    intro h
    exact hnu (positive_b_implies_unimodal n b p hn (by omega) (by omega))
  let D := -b
  have hD : 0<D := by dsimp [D]; omega
  have heq : b= -D := by dsimp [D]; omega
  rw [heq] at h2 h3 h4 hnu
  have hDn : D≤n-3 := by
    apply Classical.byContradiction
    intro h
    have hpp : p≤576 := by
      apply Classical.byContradiction
      intro hpp
      have := cap p (by omega)
      omega
    have := steep p hp hpp
    omega
  have hDp : D≤p := by
    apply Classical.byContradiction
    intro h
    have := tail p hp (by omega)
    omega
  have hv : valley n (-D) p := by
    apply Classical.byContradiction
    intro h
    exact hnu ((noValley_iff_unimodal n (-D) p).mp h)
  obtain ⟨hvd,hvp⟩ := negative_b_valley n D p hn hD hDn hDp hv
  have p132 : p=132 := unique p hp (by omega) (by omega) (by omega)
  rw [p132,v132] at h4
  omega

-- The witness has exact residual at -1; no stronger multiplicity is allowed.
theorem witness130 : coeffs 130 (-4) 132 = [1,130,253,252,260,132] ∧
  1-(130-2)+(-4: Int)-132 ≠ 0 ∧ valley 130 (-4) 132 := by
  refine ⟨by decide, by decide, 2,3,by decide,by decide,by decide,by decide⟩

#print axioms complement_clique
#print axioms factorCoefficients
#print axioms noValley_iff_unimodal
#print axioms positive_b_implies_unimodal
#print axioms negative_b_valley
#print axioms threshold_of_shadows
#print axioms witness130
end CubicM2Review87
