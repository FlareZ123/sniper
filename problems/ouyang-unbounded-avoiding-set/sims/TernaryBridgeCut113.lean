import Std

namespace TernaryBridgeCut113

/-- The first crossing of a cost threshold by an integer-indexed path. -/
theorem first_cross (f : Nat → Nat) (L M : Nat)
    (h0 : f 0 ≤ M) (hL : M < f L) :
    ∃ i < L, f i ≤ M ∧ M < f (i+1) := by
  induction L with
  | zero => omega
  | succ L ih =>
    by_cases h : f L ≤ M
    · exact ⟨L, by omega, h, hL⟩
    · obtain ⟨i, hi, h1, h2⟩ := ih (by omega)
      exact ⟨i, by omega, h1, h2⟩

/-- Half-budget cut lemma. An expensive extra-hole jump implies that both
prefixes have seen a hole, so the seam costs Q+1 rather than one. -/
theorem balanced_cut (f g : Nat → Nat) (Q C L : Nat)
    (hL : 0 < L) (h0 : f 0 = 0) (hend : g (L-1) = 0)
    (hsum : ∀ i < L, f i + g i + 1 ≤ C)
    (hstep : ∀ i, i+1 < L →
       f (i+1) ≤ f i + 1 ∨
       (f (i+1) ≤ f i + Q + 1 ∧ f i + g i + Q + 1 ≤ C)) :
    ∃ i < L, f i ≤ C/2 ∧ g i ≤ C/2 := by
  by_cases h : f (L-1) ≤ C/2
  · exact ⟨L-1, by omega, h, by omega⟩
  · obtain ⟨i, hi, hlo, hhi⟩ := first_cross f (L-1) (C/2) (by omega) (by omega)
    have hb := hsum i (by omega)
    have hd := hstep i (by omega)
    refine ⟨i, by omega, hlo, ?_⟩
    rcases hd with hd | ⟨hd, he⟩ <;> omega

/-- The counts of holes and completed dirty gaps exclude their initial anchor. -/
theorem seam_cost (Q L p h lf lg pf pg hf hg ef eg m : Nat)
    (hlen : lf+lg+1=L) (hp : pf+pg+1=p) (hh : hf+hg=h)
    (hflagF : hf = pf + ef ∨ hf = pf + ef + 1)
    (hflagG : hg = pg + eg ∨ hg = pg + eg + 1)
    (hglobal : h = p+m)
    (hseen : pf+ef+pg+eg < h) :
    (L+Q*m = lf+Q*ef+lg+Q*eg+1) ∨
    (L+Q*m = lf+Q*ef+lg+Q*eg+1+Q) := by
  have hm : m = ef+eg ∨ m=ef+eg+1 := by
    rcases hflagF with ha | ha <;> rcases hflagG with hb | hb <;> omega
  rcases hm with hm | hm
  · left
    rw [hm, Nat.mul_add]
    omega
  · right
    rw [hm, Nat.mul_add, Nat.mul_add, Nat.mul_one]
    omega

/-- Sufficient signature for future left extensions: right flags and
whether the right flag already has an occupied left neighbor. -/
structure Sig where
  right : Nat → Prop
  sat : Nat → Prop

def Below (x y : Sig) : Prop :=
  (∀ i, x.right i → y.right i) ∧ (∀ i, x.sat i → y.sat i)

def Legal (off : Nat → Prop) (x : Sig) (l r : Prop) : Prop :=
  l → ((r → ∀ i, off i → ¬x.right i) ∧
       (∀ i j, off i → off j → x.right i → x.right j → i=j) ∧
       (∀ i, off i → x.right i → ¬x.sat i))

def shift (p : Nat → Prop) (b : Prop) : Nat → Prop
  | 0 => b
  | i+1 => p i

def next (off : Nat → Prop) (x : Sig) (l r : Prop) : Sig where
  right := shift x.right r
  sat := shift (fun i => x.sat i ∨ (l ∧ off i ∧ x.right i)) (l ∧ r)

/-- Subset dominance preserves legal continuations and their future
signature order. The algorithm also requires equal hole flag and phase. -/
theorem legal_mono (off : Nat → Prop) (x y : Sig) (l r : Prop)
    (hxy : Below x y) (hy : Legal off y l r) : Legal off x l r := by
  intro hl
  obtain ⟨h0,h1,h2⟩ := hy hl
  refine ⟨?_, ?_, ?_⟩
  · intro hr i hi hxi
    exact h0 hr i hi (hxy.1 i hxi)
  · intro i j hi hj hxi hxj
    exact h1 i j hi hj (hxy.1 i hxi) (hxy.1 j hxj)
  · intro i hi hxi hs
    exact h2 i hi (hxy.1 i hxi) (hxy.2 i hs)

theorem next_mono (off : Nat → Prop) (x y : Sig) (l r : Prop)
    (hxy : Below x y) : Below (next off x l r) (next off y l r) := by
  constructor
  · intro i hi
    cases i with
    | zero => exact hi
    | succ i => exact hxy.1 i hi
  · intro i hi
    cases i with
    | zero => exact hi
    | succ i =>
      rcases hi with hs | ⟨hl,ho,hr⟩
      · exact Or.inl (hxy.2 i hs)
      · exact Or.inr ⟨hl,ho,hxy.1 i hr⟩

/-- Cross-seam edges are between right flags of the first signature and
right flags of the reversed-and-swapped second signature. -/
def Cross (E : Nat → Nat → Prop) (x y : Sig) : Prop :=
  ∀ i j, E i j → x.right i → y.right j →
    ¬x.sat i ∧ ¬y.sat j ∧
    (∀ k, E i k → y.right k → k=j) ∧
    (∀ k, E k j → x.right k → k=i)

theorem cross_mono (E : Nat → Nat → Prop) (x x' y y' : Sig)
    (hx : Below x x') (hy : Below y y') (hc : Cross E x' y') : Cross E x y := by
  intro i j hij hi hj
  obtain ⟨hs,ht,hu,hv⟩ := hc i j hij (hx.1 i hi) (hy.1 j hj)
  exact ⟨fun h => hs (hx.2 i h), fun h => ht (hy.2 j h),
    fun k hk hr => hu k hk (hy.1 k hr), fun k hk hr => hv k hk (hx.1 k hr)⟩

/-- The literal edge convention is newest index zero and nonnegative label
offsets. A right flag at index i has a left neighbor at j<=i. -/
def Edge (lab A D : Nat → Prop) (i j : Nat) : Prop :=
  D i ∧ A j ∧ j ≤ i ∧ lab (i-j)

def Matching (lab A D : Nat → Prop) : Prop :=
  (∀ i j k, Edge lab A D i j → Edge lab A D i k → j=k) ∧
  (∀ i k j, Edge lab A D i j → Edge lab A D k j → i=k)

def literalSig (lab A D : Nat → Prop) : Sig where
  right := D
  sat := fun i => ∃ j, Edge lab A D i j

theorem edge_shift (lab A D : Nat → Prop) (l r : Prop) (i j : Nat) :
    Edge lab (shift A l) (shift D r) (i+1) (j+1) ↔ Edge lab A D i j := by
  unfold Edge
  simp only [shift]
  constructor <;> intro h <;> exact ⟨h.1,h.2.1,by omega,by simpa using h.2.2.2⟩

theorem edge_new_old (lab A D : Nat → Prop) (l r : Prop) (i : Nat) :
    Edge lab (shift A l) (shift D r) (i+1) 0 ↔ D i ∧ l ∧ lab (i+1) := by
  simp [Edge,shift]

theorem edge_new_new (lab A D : Nat → Prop) (l r : Prop) :
    Edge lab (shift A l) (shift D r) 0 0 ↔ r ∧ l ∧ lab 0 := by
  simp [Edge,shift]

theorem no_edge_old_left_from_new_right (lab A D : Nat → Prop) (l r : Prop) (i : Nat) :
    ¬ Edge lab (shift A l) (shift D r) 0 (i+1) := by
  intro h
  have h' := h.2.2.1
  omega

/-- The compressed update is exactly the literal saturation update. -/
theorem exact_saturation (lab A D : Nat → Prop) (l r : Prop) (hz : lab 0) (i : Nat) :
    (literalSig lab (shift A l) (shift D r)).sat i ↔
    (next (fun j => lab (j+1)) (literalSig lab A D) l r).sat i := by
  cases i with
  | zero =>
    change (∃ j, Edge lab (shift A l) (shift D r) 0 j) ↔ l ∧ r
    constructor
    · rintro ⟨j,h⟩
      cases j with
      | zero =>
        have h' := (edge_new_new lab A D l r).mp h
        exact ⟨h'.2.1,h'.1⟩
      | succ j => exact False.elim (no_edge_old_left_from_new_right lab A D l r j h)
    · rintro ⟨hl,hr⟩
      exact ⟨0,(edge_new_new lab A D l r).mpr ⟨hr,hl,hz⟩⟩
  | succ i =>
    change (∃ j, Edge lab (shift A l) (shift D r) (i+1) j) ↔
      (∃ j, Edge lab A D i j) ∨ (l ∧ lab (i+1) ∧ D i)
    constructor
    · rintro ⟨j,h⟩
      cases j with
      | zero =>
        have h' := (edge_new_old lab A D l r i).mp h
        exact Or.inr ⟨h'.2.1,h'.2.2,h'.1⟩
      | succ j => exact Or.inl ⟨j,(edge_shift lab A D l r i j).mp h⟩
    · rintro (⟨j,h⟩ | ⟨hl,ho,hd⟩)
      · exact ⟨j+1,(edge_shift lab A D l r i j).mpr h⟩
      · exact ⟨0,(edge_new_old lab A D l r i).mpr ⟨hd,hl,ho⟩⟩

/-- The append test is equivalent to literal matching after an extension,
assuming the previous word was already a matching and label zero is present. -/
theorem exact_append (lab A D : Nat → Prop) (l r : Prop) (hz : lab 0)
    (hm : Matching lab A D) :
    Matching lab (shift A l) (shift D r) ↔
      Legal (fun i => lab (i+1)) (literalSig lab A D) l r := by
  constructor
  · intro hn hl
    refine ⟨?_,?_,?_⟩
    · intro hr i hi hd
      have e0 := (edge_new_new lab A D l r).mpr ⟨hr,hl,hz⟩
      have ei := (edge_new_old lab A D l r i).mpr ⟨hd,hl,hi⟩
      have he := hn.2 0 (i+1) 0 e0 ei
      omega
    · intro i j hi hj hd he
      have ei := (edge_new_old lab A D l r i).mpr ⟨hd,hl,hi⟩
      have ej := (edge_new_old lab A D l r j).mpr ⟨he,hl,hj⟩
      have h := hn.2 (i+1) (j+1) 0 ei ej
      omega
    · intro i hi hd hs
      obtain ⟨j,hj⟩ := hs
      have ei := (edge_new_old lab A D l r i).mpr ⟨hd,hl,hi⟩
      have ej := (edge_shift lab A D l r i j).mpr hj
      have he := hn.1 (i+1) 0 (j+1) ei ej
      omega
  · intro hn
    constructor
    · intro i j k ej ek
      cases i with
      | zero =>
        have hj := ej.2.2.1
        have hk := ek.2.2.1
        omega
      | succ i =>
        cases j with
        | zero =>
          cases k with
          | zero => rfl
          | succ k =>
            obtain ⟨hd,hl,ho⟩ := (edge_new_old lab A D l r i).mp ej
            have hs := (hn hl).2.2 i ho hd
            exact False.elim (hs ⟨k,(edge_shift lab A D l r i k).mp ek⟩)
        | succ j =>
          cases k with
          | zero =>
            obtain ⟨hd,hl,ho⟩ := (edge_new_old lab A D l r i).mp ek
            have hs := (hn hl).2.2 i ho hd
            exact False.elim (hs ⟨j,(edge_shift lab A D l r i j).mp ej⟩)
          | succ k =>
            have h := hm.1 i j k ((edge_shift lab A D l r i j).mp ej) ((edge_shift lab A D l r i k).mp ek)
            omega
    · intro i k j ei ek
      cases j with
      | zero =>
        cases i with
        | zero =>
          cases k with
          | zero => rfl
          | succ k =>
            obtain ⟨hr,hl,_⟩ := (edge_new_new lab A D l r).mp ei
            obtain ⟨hd,_,ho⟩ := (edge_new_old lab A D l r k).mp ek
            exact False.elim ((hn hl).1 hr k ho hd)
        | succ i =>
          cases k with
          | zero =>
            obtain ⟨hr,hl,_⟩ := (edge_new_new lab A D l r).mp ek
            obtain ⟨hd,_,ho⟩ := (edge_new_old lab A D l r i).mp ei
            exact False.elim ((hn hl).1 hr i ho hd)
          | succ k =>
            obtain ⟨hd,hl,ho⟩ := (edge_new_old lab A D l r i).mp ei
            obtain ⟨he,_,hp⟩ := (edge_new_old lab A D l r k).mp ek
            have h := (hn hl).2.1 i k ho hp hd he
            omega
      | succ j =>
        cases i with
        | zero => exact False.elim (no_edge_old_left_from_new_right lab A D l r j ei)
        | succ i =>
          cases k with
          | zero => exact False.elim (no_edge_old_left_from_new_right lab A D l r j ek)
          | succ k =>
            have h := hm.2 i k j ((edge_shift lab A D l r i j).mp ei) ((edge_shift lab A D l r k j).mp ek)
            omega

/-- The same cut proof with either symbol cost 0 (hole-only objective) or
symbol cost 1 (length plus weighted extra holes). -/
theorem balanced_cut_weighted (f g : Nat → Nat) (W C L u : Nat)
    (_hu : u ≤ 1) (hL : 0 < L) (h0 : f 0 = 0) (hend : g (L-1) = 0)
    (hsum : ∀ i < L, f i + g i + u ≤ C)
    (hstep : ∀ i, i+1 < L →
       f (i+1) ≤ f i + u ∨
       (f (i+1) ≤ f i + W + u ∧ f i + g i + W + u ≤ C)) :
    ∃ i < L, f i ≤ C/2 ∧ g i ≤ C/2 := by
  by_cases h : f (L-1) ≤ C/2
  · exact ⟨L-1, by omega, h, by omega⟩
  · obtain ⟨i, hi, hlo, hhi⟩ := first_cross f (L-1) (C/2) (by omega) (by omega)
    have hb := hsum i (by omega)
    have hd := hstep i (by omega)
    refine ⟨i, by omega, hlo, ?_⟩
    rcases hd with hd | ⟨hd, he⟩ <;> omega

/-- Exact seam accounting, with the two hole flags represented by 0 or 1. -/
theorem seam_exact (Q L p h lf lg pf pg hf hg ef eg m bf bg : Nat)
    (hlen : lf+lg+1=L) (hp : pf+pg+1=p) (hh : hf+hg=h)
    (hflagF : hf = pf + ef + bf) (hflagG : hg = pg + eg + bg)
    (hglobal : h = p+m) (hb : bf+bg ≥ 1) (_hf1 : bf ≤ 1) (_hg1 : bg ≤ 1) :
    L+Q*m = lf+Q*ef+lg+Q*eg+1+Q*(bf+bg-1) := by
  have hm : m=ef+eg+(bf+bg-1) := by omega
  rw [hm, Nat.mul_add, Nat.mul_add]
  omega

/-- The verified T4 weighted Pareto envelope for arbitrary larger weights,
conditional on the three exact finite-search bounds. -/
theorem weighted_phase_one (W l m : Nat) (hW : 81 ≤ W) (hm : 4 ≤ m)
    (hcost : 424 ≤ l+81*m) : 4*W+100 ≤ l+W*m := by
  have h : W = 81+(W-81) := by omega
  rw [h, Nat.mul_add, Nat.add_mul]
  have hmul := Nat.mul_le_mul_left (W-81) hm
  rw [Nat.mul_comm (W-81) 4] at hmul
  omega

theorem weighted_phase_two (W l m : Nat) (hW : 81 ≤ W) (hm : 4 ≤ m)
    (hcost : 482 ≤ l+81*m) (hfour : m=4 → 206≤l) :
    min (4*W+206) (5*W+77) ≤ l+W*m := by
  by_cases h : m=4
  · have hh := hfour h
    rw [h, Nat.mul_comm W 4]
    exact Nat.le_trans (Nat.min_le_left _ _) (by omega)
  · have hm5 : 5 ≤ m := by omega
    have hw : W = 81+(W-81) := by omega
    have hmul := Nat.mul_le_mul_left (W-81) hm5
    rw [Nat.mul_comm (W-81) 5] at hmul
    apply Nat.le_trans (Nat.min_le_right _ _)
    rw [hw, Nat.mul_add, Nat.add_mul]
    omega

#print axioms balanced_cut_weighted
#print axioms seam_exact
#print axioms weighted_phase_one
#print axioms weighted_phase_two
#print axioms balanced_cut
#print axioms seam_cost
#print axioms legal_mono
#print axioms next_mono
#print axioms cross_mono
#print axioms exact_saturation
#print axioms exact_append

end TernaryBridgeCut113
