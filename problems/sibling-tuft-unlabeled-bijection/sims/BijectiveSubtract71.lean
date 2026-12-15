import SignedCancel71

namespace BijectiveSubtract71
open SignedCancel71 (iterate iterate_apply exists_first)

variable {α β : Type}

-- B,C indicate the boundary strata to be matched. The full bijection is f,g;
-- h,i give the lower-stratum bijection, extended arbitrarily elsewhere.
def next (f : α → β) (i : β → α) (x : α) : α := i (f x)

def walk (f : α → β) (i : β → α) (C : β → Bool) : Nat → α → β
  | 0, x => f x
  | n+1, x => if C (f x) then f x else walk f i C n (next f i x)

theorem lower_after {f : α → β} {i : β → α} {B : α → Bool} {C : β → Bool}
    (hi : ∀ y, C y=false → B (i y)=false)
    {x : α} {n : Nat}
    (hpre : ∀ j, j<n → C (f (iterate (next f i) j x))=false)
    (hn : 0<n) : B (iterate (next f i) n x)=false := by
  cases n with
  | zero => omega
  | succ n => exact hi _ (hpre n (by omega))

theorem prefix_distinct {f : α → β} {g : β → α} {h : α → β} {i : β → α}
    {B : α → Bool} {C : β → Bool}
    (hgf : ∀ x, g (f x)=x)
    (hiB : ∀ y, C y=false → B (i y)=false)
    (hhi : ∀ y, C y=false → h (i y)=y)
    {x : α} (hx : B x=true) {N : Nat}
    (hpre : ∀ j, j<N → C (f (iterate (next f i) j x))=false)
    {a b : Nat} (hab : a<b) (hb : b≤N) :
    iterate (next f i) a x ≠ iterate (next f i) b x := by
  induction a generalizing b with
  | zero =>
    intro he
    have hl := lower_after hiB (n:=b) (fun j hj => hpre j (by omega)) (by omega)
    change x=iterate (next f i) b x at he
    rw [← he,hx] at hl
    contradiction
  | succ a ih =>
    cases b with
    | zero => omega
    | succ b =>
      intro he
      change i (f (iterate (next f i) a x)) = i (f (iterate (next f i) b x)) at he
      have he' := congrArg h he
      rw [hhi _ (hpre a (by omega)), hhi _ (hpre b (by omega))] at he'
      have he'' := congrArg g he'
      rw [hgf,hgf] at he''
      exact ih (by omega) (by omega) he''

theorem exists_hit {f : α → β} {g : β → α} {h : α → β} {i : β → α}
    {B : α → Bool} {C : β → Bool}
    (hgf : ∀ x, g (f x)=x)
    (hiB : ∀ y, C y=false → B (i y)=false)
    (hhi : ∀ y, C y=false → h (i y)=y)
    (xs : List α) (hcover : ∀ x, x ∈ xs) {x : α} (hx : B x=true) :
    ∃ n, n≤xs.length ∧ C (f (iterate (next f i) n x))=true := by
  classical
  by_cases hh : ∃ n, n≤xs.length ∧ C (f (iterate (next f i) n x))=true
  · exact hh
  exfalso
  have hn : ∀ n, n≤xs.length → C (f (iterate (next f i) n x))=false := by
    intro n h
    by_cases htrue : C (f (iterate (next f i) n x))=true
    · exact False.elim (hh ⟨n,h,htrue⟩)
    · exact Bool.eq_false_iff.mpr htrue
  let ys := (List.range (xs.length+1)).map fun n => iterate (next f i) n x
  have hd : ys.Nodup := by
    unfold ys List.Nodup
    rw [List.pairwise_map,List.pairwise_iff_getElem]
    intro a b ha hb hab
    simp only [List.getElem_range]
    have hb' : b<xs.length+1 := by simpa using hb
    exact prefix_distinct hgf hiB hhi hx (N:=xs.length) (fun n h => hn n (by omega)) hab (by omega)
  have hs : ys ⊆ xs := fun _ _ => hcover _
  have hlen := List.Nodup.length_le_of_subset hd hs
  simp [ys] at hlen
  omega

theorem walk_of_hit (f : α → β) (i : β → α) (C : β → Bool) {x : α} {n fuel : Nat}
    (hf : n≤fuel)
    (hp : ∀ j, j<n → C (f (iterate (next f i) j x))=false)
    (he : C (f (iterate (next f i) n x))=true) :
    walk f i C fuel x=f (iterate (next f i) n x) := by
  induction n generalizing x fuel with
  | zero =>
    change C (f x)=true at he
    cases fuel <;> simp [walk,iterate,he]
  | succ n ih =>
    cases fuel with
    | zero => omega
    | succ fuel =>
      have h0 : C (f x)=false := hp 0 (by omega)
      simp only [walk,h0,Bool.false_eq_true,ite_false]
      have hp' : ∀ j, j<n → C (f (iterate (next f i) j (next f i x)))=false := by
        intro j hj
        rw [iterate_apply]; exact hp (j+1) (by omega)
      have he' : C (f (iterate (next f i) n (next f i x)))=true := by
        rw [iterate_apply]; exact he
      rw [ih (by omega) hp' he',iterate_apply]

-- Reverse path identities do not assume h,i are inverses outside the lower strata.
theorem reverse_prefix {f : α → β} {g : β → α} {h : α → β} {i : β → α}
    {C : β → Bool} (hgf : ∀ x, g (f x)=x)
    (hhi : ∀ y, C y=false → h (i y)=y)
    (x : α) (n k : Nat) (hk : k≤n)
    (hp : ∀ j, j<n → C (f (iterate (next f i) j x))=false) :
    iterate (next g h) k (f (iterate (next f i) n x)) = f (iterate (next f i) (n-k) x) := by
  induction k generalizing n with
  | zero => simp [iterate]
  | succ k ih =>
    cases n with
    | zero => omega
    | succ n =>
      rw [← iterate_apply (next g h) k]
      change iterate (next g h) k (h (g (f (i (f (iterate (next f i) n x)))))) = f (iterate (next f i) (n+1-(k+1)) x)
      rw [hgf,hhi _ (hp n (by omega)),ih n (by omega) (fun j hj => hp j (by omega))]
      congr 2 <;> omega

-- The output is on the other boundary, and the same bounded local procedure
-- with the two roles exchanged recovers the input.
theorem subtraction_forward {f : α → β} {g : β → α} {h : α → β} {i : β → α}
    {B : α → Bool} {C : β → Bool}
    (hgf : ∀ x, g (f x)=x)
    (hiB : ∀ y, C y=false → B (i y)=false)
    (hhi : ∀ y, C y=false → h (i y)=y)
    (xs : List α) (hcover : ∀ x, x ∈ xs) {x : α} (hx : B x=true)
    (fuel : Nat) (hf : xs.length≤fuel) :
    let y := walk f i C fuel x
    C y=true ∧ walk g h B fuel y=x := by
  obtain ⟨n,hn,he,hpre⟩ := exists_first (exists_hit hgf hiB hhi xs hcover hx)
  have hp : ∀ j, j<n → C (f (iterate (next f i) j x))=false := fun j hj => Bool.eq_false_iff.mpr (hpre j hj)
  have hw := walk_of_hit f i C (by omega : n≤fuel) hp he
  dsimp
  rw [hw]
  refine ⟨he,?_⟩
  have hrpre : ∀ j, j<n → B (g (iterate (next g h) j (f (iterate (next f i) n x))))=false := by
    intro j hj
    rw [reverse_prefix hgf hhi x n j (by omega) hp,hgf]
    exact lower_after hiB (fun z hz => hp z (by omega)) (by omega)
  have hrend : B (g (iterate (next g h) n (f (iterate (next f i) n x))))=true := by
    rw [reverse_prefix hgf hhi x n n (by omega) hp, Nat.sub_self]
    simpa [iterate,hgf] using hx
  rw [walk_of_hit g h B (by omega : n≤fuel) hrpre hrend, reverse_prefix hgf hhi x n n (by omega) hp, Nat.sub_self]
  simp [iterate,hgf]

-- Full and lower bijections are mathematical inputs, not cardinality oracles.
-- This is the finite bijective-subtraction theorem for arbitrary boundary sets.
theorem bijective_subtraction {f : α → β} {g : β → α} {h : α → β} {i : β → α}
    {B : α → Bool} {C : β → Bool}
    (hgf : ∀ x, g (f x)=x) (hfg : ∀ y, f (g y)=y)
    (hiB : ∀ y, C y=false → B (i y)=false)
    (hhC : ∀ x, B x=false → C (h x)=false)
    (hhi : ∀ y, C y=false → h (i y)=y)
    (hih : ∀ x, B x=false → i (h x)=x)
    (xs : List α) (hcover : ∀ x, x ∈ xs)
    (ys : List β) (hcover' : ∀ y, y ∈ ys) :
    let fuel := xs.length+ys.length
    (∀ x, B x=true → C (walk f i C fuel x)=true ∧ walk g h B fuel (walk f i C fuel x)=x) ∧
    (∀ y, C y=true → B (walk g h B fuel y)=true ∧ walk f i C fuel (walk g h B fuel y)=y) := by
  dsimp
  constructor
  · intro x hx
    exact subtraction_forward hgf hiB hhi xs hcover hx _ (by omega)
  · intro y hy
    exact subtraction_forward hfg hhC hih ys hcover' hy _ (by omega)

#print axioms prefix_distinct
#print axioms exists_hit
#print axioms walk_of_hit
#print axioms reverse_prefix
#print axioms subtraction_forward
#print axioms bijective_subtraction
end BijectiveSubtract71
