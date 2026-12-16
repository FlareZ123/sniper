import Std

/- Greedy nonzero residue certificate for arbitrary sparse ternary rows.
No primality assumption on the modulus. -/
namespace BeattyValuation54

theorem missing_residue (xs : List Nat) (p : Nat) (h : xs.length < p) :
    ∃ k : Nat, k < p ∧ k ∉ xs := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range p ⊆ xs := by
    intro k hk
    have hl := List.mem_range.mp hk
    apply Classical.byContradiction
    intro hm
    exact hn ⟨k, hl, hm⟩
  have := List.Nodup.length_le_of_subset List.nodup_range sub
  simp only [List.length_range] at this
  omega

def forbidden (p : Nat) (a b : Int) : Nat :=
  ((if a = 1 then -b else b) % (p : Int)).toNat

theorem avoid_one (p k : Nat) (a b : Int) (hp : 0 < p) (hk : k < p)
    (ha : a = 1 ∨ a = -1) (hne : k ≠ forbidden p a b) :
    (b + (k : Int) * a) % (p : Int) ≠ 0 := by
  intro hz
  have hn : (p : Int) ≠ 0 := by omega
  have hki : (k : Int) % (p : Int) = (k : Int) := Int.emod_eq_of_lt (by omega) (by omega)
  rcases ha with h | h <;> subst a
  · have hh : ((k : Int) - (-b)) % (p : Int) = 0 := by
      simpa [Int.add_comm] using hz
    have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr hh
    rw [hki] at he
    apply hne
    simp [forbidden, ← he]
  · have hh : (b - (k : Int)) % (p : Int) = 0 := by
      simpa [Int.sub_eq_add_neg] using hz
    have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr hh
    rw [hki] at he
    apply hne
    simp [forbidden, he]

def support {ι : Type} (r : ι → Int) (xs : List ι) : List ι :=
  xs.filter (fun x => r x != 0)

theorem avoid_row {ι : Type} (p : Nat) (xs : List ι) (r b : ι → Int)
    (hsize : (support r xs).length < p)
    (htern : ∀ x ∈ xs, r x = 0 ∨ r x = 1 ∨ r x = -1) :
    ∃ k : Nat, k < p ∧ ∀ x ∈ xs, r x ≠ 0 →
      (b x + (k : Int) * r x) % (p : Int) ≠ 0 := by
  let bad := (support r xs).map (fun x => forbidden p (r x) (b x))
  have hl : bad.length < p := by simpa [bad] using hsize
  obtain ⟨k, hk, hbad⟩ := missing_residue bad p hl
  refine ⟨k, hk, ?_⟩
  intro x hx hr
  have hm : x ∈ support r xs := by simp [support, hx, hr]
  have hne : k ≠ forbidden p (r x) (b x) := by
    intro he
    apply hbad
    exact List.mem_map.mpr ⟨x, hm, he.symm⟩
  have hsgn : r x = 1 ∨ r x = -1 := (htern x hx).resolve_left hr
  exact avoid_one p k (r x) (b x) (by omega) hk hsgn hne

def combination {ι : Type} : List (ι → Int) → List Nat → ι → Int
  | r :: rs, k :: ks, x => (k : Int) * r x + combination rs ks x
  | _, _, _ => 0

/-- In a sparse ternary matrix every column can be made nonzero modulo p,
provided p exceeds every row support and all initially untouched columns
already have nonzero offsets. -/
theorem sparse_avoid {ι : Type} (p : Nat) (xs : List ι)
    (rows : List (ι → Int)) (b : ι → Int)
    (hsize : ∀ r ∈ rows, (support r xs).length < p)
    (htern : ∀ r ∈ rows, ∀ x ∈ xs, r x = 0 ∨ r x = 1 ∨ r x = -1)
    (hinit : ∀ x ∈ xs, (∀ r ∈ rows, r x = 0) → b x % (p : Int) ≠ 0) :
    ∃ ks : List Nat, ks.length = rows.length ∧ (∀ k ∈ ks, k < p) ∧
      ∀ x ∈ xs, (b x + combination rows ks x) % (p : Int) ≠ 0 := by
  induction rows generalizing b with
  | nil =>
      refine ⟨[], rfl, by simp, ?_⟩
      intro x hx
      simpa [combination] using hinit x hx (by simp)
  | cons r rs ih =>
      have hr : r ∈ r :: rs := by simp
      obtain ⟨k, hk, hav⟩ := avoid_row p xs r b (hsize r hr) (htern r hr)
      let b' := fun x => b x + (k : Int) * r x
      have hs' : ∀ r' ∈ rs, (support r' xs).length < p := by
        intro r' h
        exact hsize r' (by simp [h])
      have ht' : ∀ r' ∈ rs, ∀ x ∈ xs, r' x = 0 ∨ r' x = 1 ∨ r' x = -1 := by
        intro r' h
        exact htern r' (by simp [h])
      have hi' : ∀ x ∈ xs, (∀ r' ∈ rs, r' x = 0) → b' x % (p : Int) ≠ 0 := by
        intro x hx hz
        by_cases he : r x = 0
        · have hz' : ∀ r' ∈ r :: rs, r' x = 0 := by
            intro r' hm
            rcases List.mem_cons.mp hm with h | h
            · simpa [h] using he
            · exact hz r' h
          simpa [b', he] using hinit x hx hz'
        · exact hav x hx he
      obtain ⟨ks, hlen, hks, hres⟩ := ih b' hs' ht' hi'
      refine ⟨k :: ks, by simp [hlen], ?_, ?_⟩
      · intro t ht
        rcases List.mem_cons.mp ht with h | h
        · simpa [h] using hk
        · exact hks t h
      · intro x hx
        simpa [b', combination, Int.add_assoc] using hres x hx

/-- Zero-offset version: every column is nonzero in some row. -/
theorem sparse_nonzero {ι : Type} (p : Nat) (xs : List ι)
    (rows : List (ι → Int))
    (hsize : ∀ r ∈ rows, (support r xs).length < p)
    (htern : ∀ r ∈ rows, ∀ x ∈ xs, r x = 0 ∨ r x = 1 ∨ r x = -1)
    (hcol : ∀ x ∈ xs, ∃ r ∈ rows, r x ≠ 0) :
    ∃ ks : List Nat, ks.length = rows.length ∧ (∀ k ∈ ks, k < p) ∧
      ∀ x ∈ xs, combination rows ks x % (p : Int) ≠ 0 := by
  have hinit : ∀ x ∈ xs, (∀ r ∈ rows, r x = 0) → (0 : Int) % (p : Int) ≠ 0 := by
    intro x hx hz
    obtain ⟨r, hr, hn⟩ := hcol x hx
    exact False.elim (hn (hz r hr))
  obtain ⟨ks, hl, hk, hf⟩ := sparse_avoid p xs rows (fun _ => 0) hsize htern hinit
  exact ⟨ks, hl, hk, by simpa using hf⟩

/-- Discrete distance of nonzero residues from either boundary. -/
theorem residue_margin (p : Nat) (a : Int) (hp : 0 < p)
    (ha : a % (p : Int) ≠ 0) :
    1 ≤ a % (p : Int) ∧ a % (p : Int) ≤ (p : Int) - 1 := by
  have h0 := Int.emod_nonneg a (b := (p : Int)) (by omega)
  have h1 := Int.emod_lt_of_pos a (b := (p : Int)) (by omega)
  omega

/-- Integer-scaled complementary-row margin: support entries are 1 or -1,
zeros have perturbation magnitude >=1, and all perturbations are <=k. -/
theorem complementary_margin (k a u : Int) (hk : 0 ≤ k)
    (ha : a = 0 ∨ a = 1 ∨ a = -1) (hu : -k ≤ u ∧ u ≤ k)
    (hz : a = 0 → u ≤ -1 ∨ 1 ≤ u) :
    let p := 2*(k+1)
    let w := a*(k+1)+u
    1 ≤ w % p ∧ w % p ≤ p-1 := by
  dsimp
  have hP : 0 < 2*(k+1) := by omega
  rcases ha with h | h | h <;> subst a
  · rcases hz rfl with h | h
    · have h' : (0*(k+1)+u) % (2*(k+1)) = u+2*(k+1) := by
        rw [Int.zero_mul, Int.zero_add]
        exact (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (by rw [show u-(u+2*(k+1)) = -(2*(k+1)) by omega]; exact Int.neg_emod_self _)).trans (Int.emod_eq_of_lt (by omega) (by omega))
      omega
    · rw [Int.zero_mul, Int.zero_add, Int.emod_eq_of_lt (by omega : 0 ≤ u) (by omega : u < 2*(k+1))]
      omega
  · rw [Int.one_mul, Int.emod_eq_of_lt (by omega : 0 ≤ k+1+u) (by omega : k+1+u < 2*(k+1))]
    omega
  · have h' : ((-1)*(k+1)+u) % (2*(k+1)) = k+1+u := by
      exact (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (by rw [show (-1)*(k+1)+u-(k+1+u) = -(2*(k+1)) by omega]; exact Int.neg_emod_self _)).trans (Int.emod_eq_of_lt (by omega) (by omega))
    omega

#print axioms missing_residue
#print axioms avoid_one
#print axioms avoid_row
#print axioms sparse_avoid
#print axioms sparse_nonzero
#print axioms residue_margin
#print axioms complementary_margin
end BeattyValuation54
