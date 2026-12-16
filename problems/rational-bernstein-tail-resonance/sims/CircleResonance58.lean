import Std

/-! Exact discrete part of the antipodal construction and minimality.
The analytic circle Fourier expansion and norm estimates are not formalized. -/
namespace CircleResonance58
open Lean.Grind

section Ring
variable {R : Type} [CommRing R]

def rootProduct (z : R) (roots : List R) : R :=
  match roots with
  | [] => 1
  | r :: rs => (z-r) * rootProduct z rs

theorem rootProduct_zero_of_mem (z : R) (roots : List R) (h : z ∈ roots) :
    rootProduct z roots = 0 := by
  induction roots with
  | nil => simp at h
  | cons r rs ih =>
    simp only [List.mem_cons] at h
    rcases h with e | e
    · subst r
      simp only [rootProduct]
      grind
    · simp [rootProduct, ih e, Semiring.mul_zero]

def oddRoots (z : Nat → R) (K : Nat) : List R :=
  (List.range K).map (fun l => z (2*l+1))

omit [CommRing R] in
theorem oddRoots_length (z : Nat → R) (K : Nat) :
    (oddRoots z K).length = K := by simp [oddRoots]

theorem even_sign (l : Nat) : (-1 : R) ^ (2*l) = 1 := by
  induction l with
  | zero => simp [Semiring.pow_zero]
  | succ l ih =>
    have he : 2*(l+1) = 2*l+1+1 := by omega
    rw [he, Semiring.pow_succ, Semiring.pow_succ, ih]
    grind

-- j=m+K. The antipodal factor 1-(-1)^j kills even j;
-- the degree-K near polynomial kills all K odd j in [0,2K].
theorem antipodal_window (z : Nat → R) (K j : Nat) (hj : j ≤ 2*K) :
    (1 - (-1 : R)^j) * rootProduct (z j) (oddRoots z K) = 0 := by
  by_cases h : j % 2 = 0
  · have he : j = 2*(j/2) := by omega
    have hs : (-1 : R)^j = 1 := by
      calc
        (-1 : R)^j = (-1 : R)^(2*(j/2)) := congrArg (fun k : Nat => (-1 : R)^k) he
        _ = 1 := even_sign _
    rw [hs]
    grind
  · have he : j = 2*(j/2)+1 := by omega
    have hl : j/2 < K := by omega
    have hm : z j ∈ oddRoots z K := by
      unfold oddRoots
      apply List.mem_map.mpr
      exact ⟨j/2, List.mem_range.mpr hl, by rw [← he]⟩
    rw [rootProduct_zero_of_mem _ _ hm]
    grind

end Ring

section Field
variable {R : Type} [Field R]

def moment (atoms : List (R × R)) (m : Nat) : R :=
  match atoms with
  | [] => 0
  | (z,c) :: tail => c * z^m + moment tail m

def reweight (a : R) (atoms : List (R × R)) : List (R × R) :=
  atoms.map (fun x => (x.1, x.2 * (x.1-a)))

theorem reweight_length (a : R) (atoms : List (R × R)) :
    (reweight a atoms).length = atoms.length := by simp [reweight]

theorem reweight_roots (a : R) (atoms : List (R × R)) :
    (reweight a atoms).map Prod.fst = atoms.map Prod.fst := by
  simp [reweight, List.map_map, Function.comp_def]

-- Root elimination on arbitrary finite moments, not a bounded example.
theorem reweight_moment (a : R) (atoms : List (R × R)) (m : Nat) :
    moment (reweight a atoms) m = moment atoms (m+1) - a * moment atoms m := by
  induction atoms with
  | nil => simp [reweight, moment]; grind
  | cons x xs ih =>
    rcases x with ⟨z,c⟩
    simp only [reweight, List.map_cons, moment, Semiring.pow_succ] at *
    grind

theorem reweight_zero (a : R) (atoms : List (R × R))
    (ha : a ∉ atoms.map Prod.fst)
    (hz : ∀ x ∈ reweight a atoms, x.2 = 0) :
    ∀ x ∈ atoms, x.2 = 0 := by
  intro x hx
  have hw : (x.1, x.2 * (x.1-a)) ∈ reweight a atoms :=
    List.mem_map_of_mem hx
  have h := hz _ hw
  have hne : x.1 ≠ a := by
    intro eq
    apply ha
    rw [← eq]
    exact List.mem_map_of_mem hx
  change x.2 * (x.1-a) = 0 at h
  grind

theorem moment_zero_of_coefficients (atoms : List (R × R))
    (hz : ∀ x ∈ atoms, x.2 = 0) (m : Nat) : moment atoms m = 0 := by
  induction atoms with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨z,c⟩
    have hc : c = 0 := hz _ List.mem_cons_self
    have ht : ∀ x ∈ xs, x.2 = 0 := fun x hx => hz x (List.mem_cons_of_mem _ hx)
    simp [moment, hc, ih ht, Semiring.zero_mul, AddCommMonoid.zero_add]

-- Exact Vandermonde injectivity without determinants, by root elimination.
theorem consecutive_moments_injective (atoms : List (R × R))
    (hd : (atoms.map Prod.fst).Nodup)
    (hm : ∀ m < atoms.length, moment atoms m = 0) :
    ∀ x ∈ atoms, x.2 = 0 := by
  cases atoms with
  | nil => simp
  | cons x xs =>
    rcases x with ⟨a,c⟩
    have hn : a ∉ xs.map Prod.fst := (List.nodup_cons.mp hd).1
    have hd' : (xs.map Prod.fst).Nodup := (List.nodup_cons.mp hd).2
    have hw : ∀ m < (reweight a xs).length, moment (reweight a xs) m = 0 := by
      intro m h
      have hl : m < xs.length := by simpa [reweight_length] using h
      have h0 := hm m (by simp; omega)
      have h1 := hm (m+1) (by simp; omega)
      rw [reweight_moment]
      simp only [moment, Semiring.pow_succ] at h0 h1
      grind
    have hlen : (reweight a xs).length < ((a,c)::xs).length := by simp [reweight_length]
    have hz := consecutive_moments_injective (reweight a xs) (by rw [reweight_roots]; exact hd') hw
    have ht := reweight_zero a xs hn hz
    have hc := hm 0 (by simp)
    simp only [moment, Semiring.pow_zero, Semiring.mul_one, moment_zero_of_coefficients xs ht 0] at hc
    have hc' : c = 0 := by grind
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with eq | hy
    · subst y; exact hc'
    · exact ht y hy
termination_by atoms.length
decreasing_by simp_all [reweight_length]

-- If the shifted 2K+1 consecutive moments vanish and some coefficient
-- is nonzero, at least 2K+2 distinct nodes are necessary.
theorem minimal_nodes (atoms : List (R × R)) (K : Nat)
    (hd : (atoms.map Prod.fst).Nodup)
    (hm : ∀ m ≤ 2*K, moment atoms m = 0)
    (hnz : ∃ x ∈ atoms, x.2 ≠ 0) : 2*K+2 ≤ atoms.length := by
  by_cases h : 2*K+2 ≤ atoms.length
  · exact h
  · obtain ⟨x,hx,hx0⟩ := hnz
    exact False.elim (hx0 (consecutive_moments_injective atoms hd (fun m hm' => hm m (by omega)) x hx))
end Field

#print axioms antipodal_window
#print axioms oddRoots_length
#print axioms reweight_moment
#print axioms consecutive_moments_injective
#print axioms minimal_nodes
end CircleResonance58
