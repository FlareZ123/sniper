import Std
namespace TwoBases62

theorem xor_flat_length (bad stencil : List Nat) :
    (bad.flatMap (fun b => stencil.map (fun s => b ^^^ s))).length = bad.length * stencil.length := by
  induction bad with
  | nil => simp
  | cons b bs ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_map, List.length_cons]
    rw [ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

/-- A forbidden translate is the XOR of a bad row and a stencil point.
    Counting all pairs gives a good translate in the finite binary cube. -/
theorem exists_good_translate (d : Nat) (bad stencil : List Nat)
    (h : bad.length * stencil.length < 2^d) :
    ∃ x : Nat, x < 2^d ∧ ∀ s ∈ stencil, x ^^^ s ∉ bad := by
  classical
  apply Classical.byContradiction
  intro hn
  let forbidden := bad.flatMap (fun b => stencil.map (fun s => b ^^^ s))
  have hs : List.range (2^d) ⊆ forbidden := by
    intro x hx
    have hx' := List.mem_range.mp hx
    have hex : ∃ s ∈ stencil, x ^^^ s ∈ bad := by
      apply Classical.byContradiction
      intro hno
      apply hn
      refine ⟨x, hx', ?_⟩
      intro s hs hb
      exact hno ⟨s, hs, hb⟩
    obtain ⟨s, hs, hb⟩ := hex
    apply List.mem_flatMap.mpr
    refine ⟨x ^^^ s, hb, List.mem_map.mpr ⟨s, hs, ?_⟩⟩
    rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
  have hlen : forbidden.length = bad.length * stencil.length := xor_flat_length bad stencil
  have hcount := List.Nodup.length_le_of_subset List.nodup_range hs
  rw [List.length_range, hlen] at hcount
  omega

/-- The selected rows stay in the binary cube. -/
theorem translate_inside {d x s : Nat} (hx : x < 2^d) (hs : s < 2^d) :
    x ^^^ s < 2^d := Nat.xor_lt_two_pow hx hs

/-- Exact four-bit block tests. A test set spans after any one mask is removed. -/
def masks : List Nat := [3,7,11,12,13,14]
def xorSpan : List Nat → List Nat
  | [] => [0]
  | a::as => let q := xorSpan as; q ++ q.map (fun x => a ^^^ x)
theorem each_deleted_block_spans : ∀ s : Fin 16,
    masks.contains s.val = true →
    (List.range 16).all ((xorSpan (masks.filter fun x => x != s.val)).contains) = true := by decide

/-- A sum of a function supported at one member of a nodup index list. -/
theorem sum_single {ι F : Type} [DecidableEq ι] [Zero F] [Add F]
    (za : ∀ a : F, 0+a=a) (az : ∀ a : F, a+0=a)
    (L : List ι) (hn : L.Nodup) (j : ι) (hj : j ∈ L) (f : ι → F)
    (hf : ∀ i ∈ L, i≠j → f i=0) : (L.map f).sum = f j := by
  induction L with
  | nil => simp at hj
  | cons i is ih =>
    have hni := List.nodup_cons.mp hn
    simp only [List.map_cons, List.sum_cons]
    by_cases h : i=j
    · subst i
      have hz : (is.map f).sum = 0 := by
        have hs : ∀ x ∈ is, f x=0 := by
          intro x hx
          exact hf x (List.mem_cons_of_mem j hx) (by intro he; subst x; exact hni.1 hx)
        clear ih hj hf hni hn
        induction is with
        | nil => rfl
        | cons a as iha =>
          simp only [List.map_cons, List.sum_cons]
          rw [hs a (by simp), iha (fun x hx => hs x (by simp [hx])), za]
      rw [hz, az]
    · have hjs : j ∈ is := by simpa [List.mem_cons, Ne.symm h] using hj
      rw [hf i (by simp) h, ih hni.2 hjs (fun x hx hn => hf x (List.mem_cons_of_mem i hx) hn), za]

/-- The star/one-hot minor is nonsingular over every field (indeed, the
    proof uses only additive identities and absence of zero divisors).
    Row p has only its pivot nonzero; row i≠p has only pivot i and possibly p. -/
theorem star_minor_kernel {ι F : Type} [DecidableEq ι] [Zero F] [Add F] [Mul F]
    (za : ∀ a : F, 0+a=a) (az : ∀ a : F, a+0=a)
    (zm : ∀ a : F, 0*a=0) (mz : ∀ a : F, a*0=0)
    (nd : ∀ a b : F, a*b=0 → a=0 ∨ b=0)
    (L : List ι) (hn : L.Nodup) (p : ι) (hp : p ∈ L)
    (M : ι → ι → F) (c : ι → F)
    (diag : ∀ i ∈ L, M i i≠0)
    (zeros : ∀ i ∈ L, ∀ j ∈ L, j≠i → j≠p → M i j=0)
    (eqs : ∀ i ∈ L, (L.map (fun j => M i j*c j)).sum=0) :
    ∀ i ∈ L, c i=0 := by
  have ep : M p p*c p=0 := by
    rw [← sum_single za az L hn p hp (fun j => M p j*c j)]
    · exact eqs p hp
    · intro j hj hne
      rw [zeros p hp j hj hne hne, zm]
  have cp : c p=0 := (nd _ _ ep).resolve_left (diag p hp)
  intro i hi
  have ei : M i i*c i=0 := by
    rw [← sum_single za az L hn i hi (fun j => M i j*c j)]
    · exact eqs i hi
    · intro j hj hne
      by_cases hjp : j=p
      · rw [hjp, cp, mz]
      · rw [zeros i hi j hj hne hjp, zm]
  exact (nd _ _ ei).resolve_left (diag i hi)

/-- Dimension of the projection of ker M onto active columns, together
    with two disjoint spanning sets avoiding one active column. -/
theorem critical_dimension_impossible (k ell p a b : Nat)
    (hproj : p+ell=k) (hiso : 2*p≤k)
    (ha : ell≤a) (hb : ell≤b) (hdisj : a+b+1≤k) : False := by omega

/-- Enough surplus rows for removal of all nonisotropic X vectors and a
    damaged row in the critical ambient dimension, for t>=3. -/
theorem critical_row_surplus (n : Nat) : 2*(2*(4*(n+3)+1)+1) < 2^(4*(n+3)) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have he : 4*(n+1+3)=4*(n+3)+4 := by omega
    change 2*(2*(4*(n+1+3)+1)+1) < 2^(4*(n+1+3))
    rw [he,Nat.pow_add]
    change 2*(2*(4*(n+1+3)+1)+1) < 2^(4*(n+3))*16
    omega

/-- The two stars have at most 2(d+1) points and t>=3 has spare tests. -/
theorem test_surplus (t : Nat) (ht : 3≤t) : 4*t+3≤6*t := by omega

theorem one_bad_row_avoided (n : Nat) : 2*(4*(n+3)+1)<2^(4*(n+3)) := by
  have h := critical_row_surplus n
  omega

#print axioms xor_flat_length
#print axioms exists_good_translate
#print axioms translate_inside
#print axioms each_deleted_block_spans
#print axioms sum_single
#print axioms star_minor_kernel
#print axioms critical_dimension_impossible
#print axioms critical_row_surplus
#print axioms test_surplus
#print axioms one_bad_row_avoided
end TwoBases62
