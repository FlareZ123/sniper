import RotationDiscrepancy81

/-! Literal ordered-dart model. Every vertex has exactly 2*half v
incidences, indexed by its specified cyclic order; an edge is an orbit
of the fixed-point-free reversal. No compatibility between rotations
at different vertices is assumed. The finite connected Euler-tour
bridge is given separately in the manuscript. -/
namespace RotationModel3
open RotationDiscrepancy81

abbrev Darts {V : Type} (half : V -> Nat) := Sigma (fun v => Fin (2*half v))

def pairIx {n : Nat} (i : Fin (2*n)) : Fin (2*n) :=
  if h : i.val % 2 = 0 then
    ⟨i.val+1, by have := i.isLt; omega⟩
  else ⟨i.val-1, by have := i.isLt; omega⟩

theorem pairIx_invol {n : Nat} (i : Fin (2*n)) : pairIx (pairIx i) = i := by
  apply Fin.ext
  unfold pairIx
  split <;> rename_i h
  all_goals simp only
  all_goals split <;> simp_all <;> omega

theorem pairIx_free {n : Nat} (i : Fin (2*n)) : pairIx i ≠ i := by
  intro h
  have hv := congrArg Fin.val h
  unfold pairIx at hv
  split at hv <;> simp_all <;> omega

def localPair {V : Type} {half : V -> Nat} (d : Darts half) : Darts half :=
  ⟨d.1, pairIx d.2⟩

theorem localPair_invol {V : Type} {half : V -> Nat} (d : Darts half) :
    localPair (localPair d) = d := by
  cases d with
  | mk v i => simp [localPair, pairIx_invol]

theorem localPair_free {V : Type} {half : V -> Nat} (d : Darts half) :
    localPair d ≠ d := by
  cases d with
  | mk v i =>
    simp [localPair, pairIx_free]

def atDart {V : Type} {half : V -> Nat} (v : V) (pos : 0 < half v) (i : Nat) : Darts half :=
  ⟨v, ⟨i % (2*half v), Nat.mod_lt _ (by omega)⟩⟩

theorem mod_even_next (n k : Nat) (hn : 0 < n) :
    (2*k) % (2*n) % 2 = 0 ∧ (2*k+1) % (2*n) = (2*k) % (2*n)+1 := by
  have h := Nat.mod_mod_of_dvd (2*k) (Nat.dvd_mul_right 2 n)
  have h0 : (2*k) % (2*n) % 2 = 0 := by omega
  have hlt : (2*k) % (2*n) < 2*n := Nat.mod_lt _ (by omega)
  have hs : (2*k) % (2*n)+1 < 2*n := by omega
  refine ⟨h0, ?_⟩
  rw [← Nat.mod_add_mod, Nat.mod_eq_of_lt hs]

theorem pair_periodic {V : Type} {half : V -> Nat} (v : V) (pos : 0 < half v) (k : Nat) :
    localPair (atDart (half:=half) v pos (2*k)) = atDart v pos (2*k+1) := by
  have hh := mod_even_next (half v) k pos
  simp [localPair, atDart, pairIx, hh.1, hh.2]

def signInt (b : Bool) : Int := if b then 1 else -1

theorem sign_cancel (b : Bool) : signInt b + signInt (!b) = 0 := by cases b <;> decide

theorem sign_unit (b : Bool) : -1 ≤ signInt b ∧ signInt b ≤ 1 := by cases b <;> decide

def localSigns {V : Type} {half : V -> Nat} (s : Darts half -> Bool)
    (v : V) (pos : 0 < half v) (i : Nat) : Int := signInt (s (atDart v pos i))

def GoodOrientation {V : Type} {half : V -> Nat} (rev : Darts half -> Darts half)
    (s : Darts half -> Bool) : Prop :=
  (∀ d, s (rev d) = !s d) ∧
  (∀ v (h : 0 < half v), pref (localSigns s v h) (2*half v) = 0) ∧
  (∀ v (h : 0 < half v) (i len : Nat),
    -2 ≤ segment (localSigns s v h) i len ∧ segment (localSigns s v h) i len ≤ 2)

/-- Every cyclic rotation is included; bounds even hold for segments
longer than one revolution. Isolates have no darts and balance vacuous. -/
theorem ordered_dart_orientation {V : Type} {half : V -> Nat}
    (rev : Darts half -> Darts half)
    (revInv : ∀ d, rev (rev d) = d) (revFree : ∀ d, rev d ≠ d) :
    ∃ s : Darts half -> Bool, GoodOrientation rev s := by
  let step : Bool -> Darts half -> Darts half := fun b d => if b then rev d else localPair d
  have hi : ∀ b d, step b (step b d) = d := by
    intro b d
    cases b <;> simp [step, revInv, localPair_invol]
  have hf : ∀ b d, step b d ≠ d := by
    intro b d
    cases b <;> simp [step, revFree, localPair_free]
  obtain ⟨s, hs⟩ := two_involutions_bipartite step hi hf
  have he : ∀ d, s (rev d) = !s d := by intro d; exact hs true d
  have hp : ∀ d, s (localPair d) = !s d := by intro d; exact hs false d
  have hc : ∀ v (pos : 0 < half v) k,
      localSigns s v pos (2*k) + localSigns s v pos (2*k+1) = 0 := by
    intro v pos k
    unfold localSigns
    rw [← pair_periodic v pos k, hp]
    exact sign_cancel _
  refine ⟨s, he, ?_, ?_⟩
  · intro v pos
    exact prefix_even _ (hc v pos) (half v)
  · intro v pos i len
    exact segment_bound _ (hc v pos) (fun _ => sign_unit _) i len


abbrev K5D := Darts (fun (_ : Fin 5) => 2)
def kd (v : Fin 5) (i : Fin 4) : K5D := ⟨v,i⟩

-- Rows are the actual local neighbor orders in the manuscript.
def k5Rev (d : K5D) : K5D :=
  let tbl : Array (Array (Fin 5 × Fin 4)) := #[
    #[(1,0),(3,0),(2,0),(4,0)],
    #[(0,0),(3,1),(2,2),(4,1)],
    #[(0,2),(3,2),(1,2),(4,2)],
    #[(0,1),(1,1),(2,1),(4,3)],
    #[(0,3),(1,3),(2,3),(3,3)]]
  let z := tbl[d.1.val]![d.2.val]!
  kd z.1 z.2

theorem k5RevInv (d : K5D) : k5Rev (k5Rev d) = d := by
  have h : ∀ (v : Fin 5) (i : Fin 4), k5Rev (k5Rev (kd v i)) = kd v i := by decide
  exact h d.1 d.2

theorem k5RevFree (d : K5D) : k5Rev d ≠ d := by
  have h : ∀ (v : Fin 5) (i : Fin 4), k5Rev (kd v i) ≠ kd v i := by decide
  exact h d.1 d.2

theorem k5RevSimple : ∀ (v : Fin 5) (i : Fin 4), (k5Rev (kd v i)).1 ≠ v := by decide

theorem k5RevDistinct : ∀ (v : Fin 5) (i j : Fin 4),
    (k5Rev (kd v i)).1 = (k5Rev (kd v j)).1 -> i = j := by decide

def AtMostOne (s : K5D -> Bool) : Prop :=
  ∀ (v : Fin 5) (i l : Nat),
    -1 ≤ segment (localSigns s v (by decide)) i l ∧
    segment (localSigns s v (by decide)) i l ≤ 1

theorem pair_one (x y : Bool) (h : -1 ≤ signInt x + signInt y ∧ signInt x + signInt y ≤ 1) :
    x = !y := by cases x <;> cases y <;> simp_all [signInt]

theorem phase_k5 (s : K5D -> Bool) (h : AtMostOne s) (v : Fin 5) : s (kd v 0) = s (kd v 2) := by
  have h0 := h v 0 2
  have h1 := h v 1 2
  have a : s (kd v 0) = !s (kd v 1) := by
    apply pair_one
    simpa [segment, localSigns, atDart, kd] using h0
  have b : s (kd v 1) = !s (kd v 2) := by
    apply pair_one
    simpa [segment, localSigns, atDart, kd] using h1
  rw [a,b]
  simp

theorem k5_no_one (s : K5D -> Bool) (edge : ∀ d, s (k5Rev d) = !s d) : ¬ AtMostOne s := by
  intro h
  have e01 : s (kd 1 0) = !s (kd 0 0) := edge (kd 0 0)
  have e02 : s (kd 2 0) = !s (kd 0 2) := edge (kd 0 2)
  have e12 : s (kd 2 2) = !s (kd 1 2) := edge (kd 1 2)
  rw [← phase_k5 s h 0] at e02
  rw [← phase_k5 s h 2, ← phase_k5 s h 1] at e12
  exact odd_triangle_phase (s (kd 2 0)) (s (kd 1 0)) (s (kd 0 0)) ⟨e12,e01,by rw [e02]; simp⟩

theorem k5_sharp : (∃ s : K5D -> Bool, GoodOrientation k5Rev s) ∧
    (∀ s : K5D -> Bool, (∀ d, s (k5Rev d) = !s d) -> ¬ AtMostOne s) :=
  ⟨ordered_dart_orientation k5Rev k5RevInv k5RevFree, k5_no_one⟩

-- Scaled discrepancy for the interval from selected index a to selected
-- index b, inclusive. q is the common cyclic wrap correction (0 or 1)
-- in the index and position differences; this identity is unconditional.
theorem selected_interval_error (n k a b x y q : Int) :
    n*(b-a+q*k+1)-k*(y-x+q*n+1) =
      n-k+(k*x-n*a)-(k*y-n*b) := by
  simp only [Int.mul_add, Int.mul_sub]
  rw [show n*(q*k) = k*(q*n) by ac_rfl]
  omega

-- The second order places position x at (k*x) mod n, which is also
-- the residue of the first-order error k*x-n*a.
theorem selected_residue (n k a x : Int) :
    (k*x-n*a) % n = (k*x) % n := by
  rw [Int.sub_emod, Int.mul_comm n a, Int.mul_emod_left]
  simp

-- Every selected position in a lifted range of width delta<n lies
-- in the corresponding circular arc of length delta, in grid units.
theorem modular_arc (n lo hi r : Int) (hl : lo ≤ r) (hh : r ≤ hi)
    (hw : hi-lo < n) :
    (r % n - lo % n) % n = r-lo := by
  rw [← Int.sub_emod]
  exact Int.emod_eq_of_lt (by omega) (by omega)

-- If the entire selected set is in a lifted arc of width delta<n,
-- the open complement contains n-delta-1 unselected grid positions.
-- Combining that actual interval's discrepancy with the first-order
-- extremal selected-to-selected interval gives the sharp asymptotic.
theorem multiplier_error (n k delta D : Int) (hn : 0 < n) (hk : 0 ≤ k)
    (_hdelta : 0 ≤ delta) (first : n+delta-k ≤ D)
    (second : delta < n -> k*(n-delta)-k ≤ D) :
    2*k*n ≤ (k+1)*(D+k) := by
  rw [Int.mul_assoc 2 k n]
  by_cases hd : delta < n
  · have h1 : k*(n+delta) ≤ k*(D+k) :=
      Int.mul_le_mul_of_nonneg_left (by omega) hk
    have h2 := second hd
    simp only [Int.mul_add, Int.mul_sub, Int.add_mul, Int.one_mul] at h1 h2 ⊢
    omega
  · have h1 : n+n ≤ D+k := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 hk
    simp only [Int.mul_add, Int.add_mul, Int.one_mul] at h2 ⊢
    omega

theorem prefix_round_segment (a : Nat → Int) (q : Int)
    (h : ∀ i, -q < pref a i ∧ pref a i < q) (i l : Nat) :
    -2*q < segment a i l ∧ segment a i l < 2*q := by
  rw [segment_prefix]
  have := h i
  have := h (i+l)
  omega

#print axioms prefix_round_segment
#print axioms ordered_dart_orientation
#print axioms k5_sharp
#print axioms k5RevSimple
#print axioms k5RevDistinct
#print axioms selected_interval_error
#print axioms selected_residue
#print axioms modular_arc
#print axioms multiplier_error
end RotationModel3
