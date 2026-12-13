import Std

namespace WidthDimension12

-- Dimension-independent algebra used in the rainbow-simplex proof.
-- Coordinates are assigned a winning row, using earliest-row tie breaking.
-- In a nonidentity determinant term the selected row ranks are a
-- permutation of the column-winning ranks, so some row rank decreases.

def cols (ps : List (Nat × Nat)) : Nat := (ps.map Prod.fst).sum
def rows (ps : List (Nat × Nat)) : Nat := (ps.map Prod.snd).sum

theorem rowSumMonotone (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, p.1 ≤ p.2) : cols ps ≤ rows ps := by
  induction ps with
  | nil => simp [cols, rows]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, q.1 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have := ih ht
    simp only [cols, rows, List.map_cons, List.sum_cons] at *
    omega

theorem noStrictIncreaseAtEqualSum (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, p.1 ≤ p.2) (he : cols ps = rows ps) :
    ∀ p ∈ ps, p.1 = p.2 := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, q.1 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have htail := rowSumMonotone ps ht
    unfold cols rows at htail
    have heq : p.1 = p.2 := by
      simp only [cols, rows, List.map_cons, List.sum_cons] at he
      omega
    have hte : cols ps = rows ps := by
      simp only [cols, rows, List.map_cons, List.sum_cons] at he
      unfold cols rows
      omega
    intro q hq
    rcases List.mem_cons.mp hq with hq | hq
    · simpa [hq] using heq
    · exact ih ht hte q hq

theorem rankDrop (ps : List (Nat × Nat)) (he : cols ps = rows ps)
    (hn : ∃ p ∈ ps, p.1 ≠ p.2) : ∃ p ∈ ps, p.2 < p.1 := by
  apply Classical.byContradiction
  intro h
  have hm : ∀ p ∈ ps, p.1 ≤ p.2 := by
    intro p hp
    apply Classical.byContradiction
    intro hle
    exact h ⟨p,hp,by omega⟩
  obtain ⟨p,hp,hnp⟩ := hn
  exact hnp (noStrictIncreaseAtEqualSum ps hm he p hp)

def leftProd (ps : List (Rat × Rat)) : Rat := (ps.map Prod.fst).prod
def rightProd (ps : List (Rat × Rat)) : Rat := (ps.map Prod.snd).prod

theorem productBounds (ps : List (Rat × Rat))
    (h : ∀ p ∈ ps, 0 ≤ p.1 ∧ p.1 ≤ p.2 ∧ 0 < p.2) :
    0 ≤ leftProd ps ∧ leftProd ps ≤ rightProd ps ∧ 0 < rightProd ps := by
  induction ps with
  | nil => simp [leftProd,rightProd] <;> decide
  | cons p ps ih =>
    obtain ⟨hp0,hp,hp2⟩ := h p (by simp)
    have ht : ∀ q ∈ ps, 0 ≤ q.1 ∧ q.1 ≤ q.2 ∧ 0 < q.2 := by
      intro q hq
      exact h q (by simp [hq])
    obtain ⟨h0,h1,h2⟩ := ih ht
    have hle1 := Rat.mul_le_mul_of_nonneg_left h1 hp0
    have hle2 := Rat.mul_le_mul_of_nonneg_right hp (by grind : 0 ≤ rightProd ps)
    change 0 ≤ p.1 * leftProd ps ∧ p.1 * leftProd ps ≤ p.2 * rightProd ps ∧ 0 < p.2 * rightProd ps
    exact ⟨Rat.mul_nonneg hp0 h0,by grind,Rat.mul_pos hp2 h2⟩

theorem strictProduct (ps : List (Rat × Rat))
    (h : ∀ p ∈ ps, 0 ≤ p.1 ∧ p.1 ≤ p.2 ∧ 0 < p.2)
    (hs : ∃ p ∈ ps, p.1 < p.2) : leftProd ps < rightProd ps := by
  induction ps with
  | nil => simp at hs
  | cons p ps ih =>
    obtain ⟨hp0,hp,hp2⟩ := h p (by simp)
    have ht : ∀ q ∈ ps, 0 ≤ q.1 ∧ q.1 ≤ q.2 ∧ 0 < q.2 := by
      intro q hq
      exact h q (by simp [hq])
    obtain ⟨h0,h1,h2⟩ := productBounds ps ht
    obtain ⟨q,hq,hqstrict⟩ := hs
    change p.1 * leftProd ps < p.2 * rightProd ps
    rcases List.mem_cons.mp hq with he | hm
    · subst q
      have hle := Rat.mul_le_mul_of_nonneg_left h1 hp0
      have hlt := Rat.mul_lt_mul_of_pos_right hqstrict h2
      grind
    · have htail := ih ht ⟨q,hm,hqstrict⟩
      have hle := Rat.mul_le_mul_of_nonneg_right hp h0
      have hlt := Rat.mul_lt_mul_of_pos_left htail hp2
      grind

-- Every subproduct of a list of winning magnitudes >= 1 is bounded by the
-- whole product. In the geometric proof each exterior minor has d-1
-- distinct columns, by determinant alternation, so it is such a subproduct.
theorem productAtLeastOne (xs : List Rat) (h : ∀ x ∈ xs, 1 ≤ x) : 1 ≤ xs.prod := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 1 ≤ y := by intro y hy; exact h y (by simp [hy])
    have htail := ih ht
    have hmul := Rat.mul_le_mul_of_nonneg_left htail (by grind : 0 ≤ x)
    simp only [List.prod_cons]
    grind

theorem subproductBound {xs ys : List Rat} (hsub : ys.Sublist xs)
    (h : ∀ x ∈ xs, 1 ≤ x) : ys.prod ≤ xs.prod := by
  induction hsub with
  | slnil => simp
  | cons x hs ih =>
    rename_i xs ys
    have hx := h x (by simp)
    have ht : ∀ y ∈ ys, 1 ≤ y := by intro y hy; exact h y (by simp [hy])
    have htail := ih ht
    have hprod := productAtLeastOne ys ht
    have hmul := Rat.mul_le_mul_of_nonneg_right hx (by grind : 0 ≤ ys.prod)
    simp only [List.prod_cons]
    grind
  | cons_cons x hs ih =>
    rename_i xs ys
    have hx := h x (by simp)
    have ht : ∀ y ∈ ys, 1 ≤ y := by intro y hy; exact h y (by simp [hy])
    have htail := ih ht
    simp only [List.prod_cons]
    exact Rat.mul_le_mul_of_nonneg_left htail (by grind)

theorem widthRatio (ms : List Rat) (h : ∀ m ∈ ms, 1 ≤ m)
    (w L : Rat) (hw : 0 ≤ w) (hmax : L ≤ ms.prod)
    (hdet : w*L=ms.prod) : 1 ≤ w := by
  have hp := productAtLeastOne ms h
  apply Classical.byContradiction
  intro hnot
  have hlt : w < 1 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hmax hw
  have h2 := Rat.mul_lt_mul_of_pos_right hlt (by grind : 0 < ms.prod)
  grind

-- Dimension-independent local Sperner parity, with literal vertex colors.
-- A decorated facet records the deleted color, not merely the face colors.
-- Duplicate colors therefore still count as separate geometric facets.

def deletions (xs : List Nat) : List (Nat × List Nat) :=
  match xs with
  | [] => []
  | x :: xs => (x,xs) :: (deletions xs).map (fun p => (p.1,x::p.2))

theorem deletionPerm (xs : List Nat) (p : Nat × List Nat)
    (hp : p ∈ deletions xs) : xs.Perm (p.1 :: p.2) := by
  induction xs generalizing p with
  | nil => simp [deletions] at hp
  | cons x xs ih =>
    simp only [deletions,List.mem_cons] at hp
    rcases hp with he | hm
    · subst p
      exact List.Perm.refl _
    · obtain ⟨q,hq,he⟩ := List.mem_map.mp hm
      subst p
      exact (List.Perm.cons x (ih q hq)).trans (List.Perm.swap q.1 x q.2)

theorem deletionFirsts (xs : List Nat) : (deletions xs).map Prod.fst = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [deletions,List.map_cons,List.map_map]
    change x :: (deletions xs).map Prod.fst = x :: xs
    rw [ih]

theorem permSum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y xs => simp only [List.sum_cons]; omega
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem deletionTarget (xs target : List Nat) (c : Nat)
    (h : xs.Perm (c::target)) (p : Nat × List Nat) (hp : p ∈ deletions xs) :
    p.2.Perm target ↔ p.1 = c := by
  have hd := deletionPerm xs p hp
  constructor
  · intro ht
    have he := permSum ((List.Perm.cons p.1 ht).symm.trans (hd.symm.trans h))
    simp only [List.sum_cons] at he
    omega
  · intro he
    have hh := hd.symm.trans h
    rw [he] at hh
    exact List.Perm.cons_inv hh

def faceCount (target xs : List Nat) : Nat :=
  (deletions xs).countP (fun p => decide (p.2.Perm target))

theorem faceCountExact (target xs : List Nat) (c : Nat)
    (h : xs.Perm (c::target)) : faceCount target xs = xs.count c := by
  unfold faceCount
  have hcong : (deletions xs).countP (fun p => decide (p.2.Perm target)) =
      (deletions xs).countP (fun p => p.1 == c) := by
    apply List.countP_congr
    intro p hp
    simpa using deletionTarget xs target c h p hp
  rw [hcong]
  have hm : ((deletions xs).map Prod.fst).count c = (deletions xs).countP (fun p => p.1 == c) := by
    rw [List.count_eq_countP,List.countP_map]
    rfl
  rw [deletionFirsts] at hm
  exact hm.symm

theorem localRainbowParity (target xs : List Nat) (extra : Nat)
    (ht : target.Nodup) (he : extra ∉ target)
    (hcolors : ∀ x ∈ xs, x ∈ extra::target) :
    faceCount target xs % 2 = 1 ↔ xs.Perm (extra::target) := by
  constructor
  · intro hodd
    have hpos : 0 < faceCount target xs := by omega
    unfold faceCount at hpos
    obtain ⟨p,hp,hperm⟩ := List.countP_pos_iff.mp hpos
    have htarget : p.2.Perm target := of_decide_eq_true hperm
    have hxs := (deletionPerm xs p hp).trans (List.Perm.cons p.1 htarget)
    have hcount := faceCountExact target xs p.1 hxs
    have hcp := hxs.count_eq p.1
    have hcIn := hcolors p.1 (hxs.mem_iff.mpr (by simp))
    rcases List.mem_cons.mp hcIn with hc | hc
    · simpa [hc] using hxs
    · have htwice : xs.count p.1 = 2 := by
        rw [hcp,List.count_cons,ht.count]
        simp [hc]
      omega
  · intro hxs
    have hcount := faceCountExact target xs extra hxs
    have hcp := hxs.count_eq extra
    have honce : xs.count extra = 1 := by
      rw [hcp,List.count_cons,ht.count]
      simp [he]
    omega

-- Interior faces occur twice. The parity of any selected color pattern on
-- the complete multiset of facets equals its parity on boundary facets.
theorem interiorCancellation {α : Type} (p : α → Bool)
    (allFaces boundary interior : List α)
    (h : allFaces.Perm (boundary ++ interior ++ interior)) :
    allFaces.countP p % 2 = boundary.countP p % 2 := by
  have hc := h.countP_eq p
  simp only [List.countP_append] at hc
  omega

-- Full finite-chain parity after recording all actual facets (multiplicity).
-- This is purely combinatorial. The geometric fact that interior facets
-- pair up in a common refinement is separately established in the paper.
def faceLists (xs : List Nat) : List (List Nat) := (deletions xs).map Prod.snd

theorem faceListsCount (target xs : List Nat) :
    (faceLists xs).countP (fun f => decide (f.Perm target)) = faceCount target xs := by
  unfold faceLists faceCount
  rw [List.countP_map]
  rfl

theorem localParitySum (target : List Nat) (extra : Nat) (cells : List (List Nat))
    (ht : target.Nodup) (he : extra ∉ target)
    (hc : ∀ cell ∈ cells, ∀ x ∈ cell, x ∈ extra::target) :
    (cells.map (faceCount target)).sum % 2 =
      cells.countP (fun cell => decide (cell.Perm (extra::target))) % 2 := by
  induction cells with
  | nil => simp
  | cons cell cells ih =>
    have hcell := hc cell (by simp)
    have htail : ∀ c ∈ cells, ∀ x ∈ c, x ∈ extra::target := by
      intro c hmem x hx
      exact hc c (by simp [hmem]) x hx
    have ih' := ih htail
    have hlocal := localRainbowParity target cell extra ht he hcell
    rw [List.countP_cons]
    simp only [List.map_cons,List.sum_cons]
    by_cases h : cell.Perm (extra::target)
    · have h1 := hlocal.mpr h
      simp [h]
      omega
    · have h0 : faceCount target cell % 2 = 0 := by
        have hn : faceCount target cell % 2 ≠ 1 := fun hh => h (hlocal.mp hh)
        omega
      simp [h]
      omega

theorem globalRainbowParity (target : List Nat) (extra : Nat)
    (cells boundary interior : List (List Nat))
    (ht : target.Nodup) (he : extra ∉ target)
    (hc : ∀ cell ∈ cells, ∀ x ∈ cell, x ∈ extra::target)
    (hfaces : (cells.flatMap faceLists).Perm (boundary ++ interior ++ interior)) :
    cells.countP (fun cell => decide (cell.Perm (extra::target))) % 2 =
      boundary.countP (fun f => decide (f.Perm target)) % 2 := by
  have hcancel := interiorCancellation (fun f => decide (f.Perm target)) _ _ _ hfaces
  rw [List.countP_flatMap] at hcancel
  have hf : (List.countP (fun f => decide (f.Perm target))) ∘ faceLists = faceCount target := by
    funext xs
    exact faceListsCount target xs
  rw [hf] at hcancel
  exact (localParitySum target extra cells ht he hc).symm.trans hcancel

-- Nonarchimedean norm arithmetic over an abstract commutative ring.
-- All hypotheses are explicit; no custom axioms are declared.
section Magnitudes
variable {K : Type} [Lean.Grind.CommRing K]
structure Magnitude (K : Type) [Lean.Grind.CommRing K] where
  n : K → Rat
  zero : n 0 = 0
  one : n 1 = 1
  nonneg : ∀ x, 0 ≤ n x
  neg : ∀ x, n (-x) = n x
  mul : ∀ x y, n (x*y) = n x*n y
  add_le : ∀ x y, n (x+y) ≤ max (n x) (n y)
variable (v : Magnitude K)
local notation "N" => v.n

theorem subBound (x y : K) : N (x-y) ≤ max (N x) (N y) := by
  have h : x-y=x+(-y) := by grind
  rw [h]
  simpa only [v.neg] using v.add_le x (-y)

theorem dominantSub (x y : K) (h : N y < N x) : N (x-y) = N x := by
  have h1 := subBound v x y
  have h2 := v.add_le (x-y) y
  have he : x-y+y=x := by grind
  rw [he] at h2
  grind

theorem dominantAdd (x y : K) (h : N y < N x) : N (x+y) = N x := by
  have hs := dominantSub v x (-y) (by rwa [v.neg])
  have he : x-(-y)=x+y := by grind
  rwa [he] at hs

theorem sumBound (xs : List K) (B : Rat) (hB : 0 ≤ B)
    (h : ∀ x ∈ xs, N x ≤ B) : N xs.sum ≤ B := by
  induction xs with
  | nil => simpa [v.zero]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, N y ≤ B := by intro y hy; exact h y (by simp [hy])
    have hh := v.add_le x xs.sum
    simp only [List.sum_cons]
    have := ih ht
    grind

theorem sumStrictBound (xs : List K) (B : Rat) (hB : 0 < B)
    (h : ∀ x ∈ xs, N x < B) : N xs.sum < B := by
  induction xs with
  | nil => simpa [v.zero]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, N y < B := by intro y hy; exact h y (by simp [hy])
    have hh := v.add_le x xs.sum
    simp only [List.sum_cons]
    have := ih ht
    grind

theorem uniqueDominantTerm (a : K) (others : List K) (ha : 0 < N a)
    (h : ∀ x ∈ others, N x < N a) : N (a+others.sum) = N a := by
  exact dominantAdd v a _ (sumStrictBound v others _ ha h)

theorem productNorm (xs : List K) : N xs.prod = (xs.map N).prod := by
  induction xs with
  | nil => simp [v.one]
  | cons x xs ih => simp only [List.prod_cons,List.map_cons,v.mul,ih]

-- Norm bound for the square root of the sum of squares of exterior minors.
-- This is valid even when their sum has nonarchimedean cancellation.
theorem squaredVectorBound (minors : List K) (l : K) (B : Rat) (hB : 0 ≤ B)
    (h : ∀ x ∈ minors, N x ≤ B) (hl : l*l=(minors.map (fun x => x*x)).sum) : N l ≤ B := by
  have hs : ∀ x ∈ minors.map (fun x => x*x), N x ≤ B*B := by
    intro x hx
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
    rw [← he,v.mul]
    have h1 := h y hy
    have h0 := v.nonneg y
    have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
    have h3 := Rat.mul_le_mul_of_nonneg_left h1 hB
    grind
  have hsum := sumBound v (minors.map (fun x => x*x)) (B*B) (Rat.mul_nonneg hB hB) hs
  rw [← hl,v.mul] at hsum
  apply Classical.byContradiction
  intro hnot
  have hlt : B < N l := by grind
  have hlpos : 0 < N l := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right (show B ≤ N l by grind) hB
  have h2 := Rat.mul_lt_mul_of_pos_left hlt hlpos
  grind

structure Point2 (K : Type) where
  x : K
  y : K

def area2 (a b c : Point2 K) : K := (b.x-a.x)*(c.y-a.y)-(b.y-a.y)*(c.x-a.x)

def color (p : Point2 K) : Nat :=
  if N p.x < 1 ∧ N p.y < 1 then 0 else
    if N p.y ≤ N p.x then 1 else 2

theorem colorZero (p : Point2 K) : color v p=0 ↔ N p.x<1 ∧ N p.y<1 := by
  unfold color
  split <;> simp_all
  split <;> simp_all

theorem colorOne (p : Point2 K) : color v p=1 ↔ 1≤N p.x ∧ N p.y≤N p.x := by
  unfold color
  split <;> rename_i h
  · simp; grind
  · split <;> simp_all <;> grind

theorem colorTwo (p : Point2 K) : color v p=2 ↔ 1≤N p.y ∧ N p.x<N p.y := by
  unfold color
  split <;> rename_i h
  · simp; grind
  · split <;> simp_all <;> grind

theorem planarRainbowDet (a b c : Point2 K)
    (ha : color v a=0) (hb : color v b=1) (hc : color v c=2) :
    N (area2 a b c)=N b.x*N c.y := by
  obtain ⟨hax,hay⟩ := (colorZero v a).mp ha
  obtain ⟨hbx,hby⟩ := (colorOne v b).mp hb
  obtain ⟨hcy,hcx⟩ := (colorTwo v c).mp hc
  have h1 := dominantSub v b.x a.x (by grind)
  have h2 := dominantSub v c.y a.y (by grind)
  have h3 : N (b.y-a.y) ≤ N b.x := by have := subBound v b.y a.y; grind
  have h4 : N (c.x-a.x) < N c.y := by have := subBound v c.x a.x; grind
  have hp := Rat.mul_le_mul_of_nonneg_right h3 (v.nonneg (c.x-a.x))
  have hq := Rat.mul_lt_mul_of_pos_left h4 (show 0<N b.x by grind)
  have hlt : N ((b.y-a.y)*(c.x-a.x)) < N ((b.x-a.x)*(c.y-a.y)) := by
    rw [v.mul,v.mul,h1,h2]
    grind
  unfold area2
  rw [dominantSub v _ _ hlt,v.mul,h1,h2]

def edge2 (p q : Point2 K) (l : K) : Prop :=
  l*l=(p.x-q.x)*(p.x-q.x)+(p.y-q.y)*(p.y-q.y)

theorem planarEdgeBound (p q : Point2 K) (l : K) (M : Rat) (hM : 0≤M)
    (hp : N p.x≤M ∧ N p.y≤M) (hq : N q.x≤M ∧ N q.y≤M)
    (hl : edge2 p q l) : N l≤M := by
  have hx := subBound v p.x q.x
  have hy := subBound v p.y q.y
  apply squaredVectorBound v [p.x-q.x,p.y-q.y] l M hM
  · intro x h
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
    rcases h with he|he <;> rw [he] <;> grind
  · unfold edge2 at hl
    simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
    grind

theorem planarRainbowWidth (a b c : Point2 K) (w l : K)
    (ha : color v a=0) (hb : color v b=1) (hc : color v c=2)
    (hl : edge2 a b l ∨ edge2 b c l ∨ edge2 c a l)
    (hw : area2 a b c=w*l ∨ area2 a b c= -(w*l)) : 1≤N w := by
  obtain ⟨hax,hay⟩ := (colorZero v a).mp ha
  obtain ⟨hbx,hby⟩ := (colorOne v b).mp hb
  obtain ⟨hcy,hcx⟩ := (colorTwo v c).mp hc
  let M := max (N b.x) (N c.y)
  have hM : 0≤M := by dsimp [M]; grind
  have hA : N a.x≤M ∧ N a.y≤M := by dsimp [M]; grind
  have hB : N b.x≤M ∧ N b.y≤M := by dsimp [M]; grind
  have hC : N c.x≤M ∧ N c.y≤M := by dsimp [M]; grind
  have hLen : N l≤M := by
    rcases hl with h|h|h
    · exact planarEdgeBound v a b l M hM hA hB h
    · exact planarEdgeBound v b c l M hM hB hC h
    · exact planarEdgeBound v c a l M hM hC hA h
  have hdet := planarRainbowDet v a b c ha hb hc
  have he : N (area2 a b c)=N w*N l := by
    rcases hw with h|h <;> rw [h] <;> simp only [v.neg,v.mul]
  have hbd1 := Rat.mul_le_mul_of_nonneg_right hbx (v.nonneg c.y)
  have hbd2 := Rat.mul_le_mul_of_nonneg_left hcy (v.nonneg b.x)
  have hLen' : N l ≤ N b.x*N c.y := by dsimp [M] at hLen; grind
  have hall : ∀ x ∈ [N b.x,N c.y], 1≤x := by
    intro x h
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
    rcases h with h|h <;> rw [h] <;> assumption
  have heq : N w*N l=N b.x*N c.y := he.symm.trans hdet
  exact widthRatio _ hall _ _ (v.nonneg w) (by simpa using hLen') (by simpa using heq)

-- Actual valuation colors of the literal polygon, including the equality tie.
theorem quadrilateralColors (t : K) :
    color v ⟨0,0⟩=0 ∧ color v ⟨1,0⟩=1 ∧
    (if 1≤N t then color v ⟨t,1⟩=1 ∧ color v ⟨0,t⟩=2
      else color v ⟨t,1⟩=2 ∧ color v ⟨0,t⟩=0) := by
  constructor
  · apply (colorZero v _).mpr; simp [v.zero]; decide
  constructor
  · apply (colorOne v _).mpr; simp [v.one,v.zero]; decide
  split <;> rename_i h
  · constructor
    · apply (colorOne v _).mpr; simp [v.one]; grind
    · apply (colorTwo v _).mpr; simp [v.zero]; grind
  · constructor
    · apply (colorTwo v _).mpr; simp [v.one]; grind
    · apply (colorZero v _).mpr; simp [v.zero]; grind

theorem scaledQuadrilateralColors (u : K) (hu : N u<1) :
    color v ⟨0,0⟩=0 ∧ color v ⟨u,0⟩=0 ∧
    color v ⟨1,u⟩=1 ∧ color v ⟨0,1⟩=2 := by
  constructor
  · apply (colorZero v _).mpr; simp [v.zero]; decide
  constructor
  · apply (colorZero v _).mpr; simp [v.zero]; grind
  constructor
  · apply (colorOne v _).mpr; simp [v.one]; grind
  · apply (colorTwo v _).mpr; simp [v.zero,v.one]; decide

end Magnitudes

-- Arithmetic identity for the original quadrilateral's area and convexity.
-- The signed doubled area is 1+t^2. The successive turn determinants are
-- 1, (t-1)^2+t, t^2, t; these are all positive for t>1.
theorem quadrilateralArea (t : Rat) :
    (1*1 - 0*t)+(t*t-1*0) = 1+t^2 := by grind

theorem quadrilateralTurns (t : Rat) (ht : 1 < t) :
    0 < (1 : Rat) ∧ 0 < (t-1)^2+t ∧ 0 < t^2 ∧ 0 < t := by
  have hp : 0 < t := by grind
  have hu : 0 < t-1 := by grind
  have hs : 0 < (t-1)*(t-1) := Rat.mul_pos hu hu
  have ht2 : 0 < t*t := Rat.mul_pos hp hp
  grind

#print axioms rowSumMonotone
#print axioms rankDrop
#print axioms strictProduct
#print axioms subproductBound
#print axioms widthRatio
#print axioms deletionPerm
#print axioms deletionFirsts
#print axioms faceCountExact
#print axioms localRainbowParity
#print axioms interiorCancellation
#print axioms faceListsCount
#print axioms localParitySum
#print axioms globalRainbowParity
#print axioms uniqueDominantTerm
#print axioms productNorm
#print axioms squaredVectorBound
#print axioms planarRainbowDet
#print axioms planarRainbowWidth
#print axioms quadrilateralColors
#print axioms scaledQuadrilateralColors
#print axioms quadrilateralArea
#print axioms quadrilateralTurns

end WidthDimension12
