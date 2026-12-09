import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 1000000
namespace R32Agent49

-- Finite sums, allowing empty ranges and arbitrary integer coordinates.
def sumN (n : Nat) (f : Nat → Int) : Int :=
  match n with
  | 0 => 0
  | k+1 => sumN k f + f k

theorem sumN_congr (n : Nat) (f g : Nat → Int) (h : ∀ i < n, f i = g i) :
    sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mul (n : Nat) (a : Int) (f : Nat → Int) :
    sumN n (fun i => a * f i) = a * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih, Int.mul_add]

theorem sumN_swap (m n : Nat) (f : Nat → Nat → Int) :
    sumN m (fun y => sumN n (fun i => f y i)) =
    sumN n (fun i => sumN m (fun y => f y i)) := by
  induction m with
  | zero =>
    simp only [sumN]
    induction n with
    | zero => rfl
    | succ n ih => simp [sumN, ← ih]
  | succ m ih =>
    simp only [sumN]
    rw [ih, sumN_add]

theorem sumN_mod_congr (n : Nat) (p : Int) (f g : Nat → Int)
    (h : ∀ i < n, f i % p = g i % p) :
    sumN n f % p = sumN n g % p := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [Int.add_emod, Int.add_emod (sumN n g), ih (fun i hi => h i (by omega)), h n (by omega)]

theorem mod_mul_congr (a b c d p : Int) (h₁ : a%p=b%p) (h₂ : c%p=d%p) :
    (a*c)%p = (b*d)%p := by
  rw [Int.mul_emod, Int.mul_emod b, h₁, h₂]

-- If the row certificate holds, its weighted conditional incidence equations
-- imply the corresponding relation on the actual fibre-coordinate totals.
theorem incidence_row (m n : Nat) (p : Int) (D : Nat → Nat → Int)
    (w v t rhs : Nat → Int)
    (hrow : ∀ i < n, sumN m (fun y => w y * D y i) % p = v i % p)
    (heq : ∀ y < m, sumN n (fun i => D y i * t i) % p = rhs y % p) :
    sumN n (fun i => v i * t i) % p = sumN m (fun y => w y * rhs y) % p := by
  calc
    _ = sumN n (fun i => sumN m (fun y => w y * D y i) * t i) % p := by
      apply sumN_mod_congr
      intro i hi
      exact mod_mul_congr _ _ _ _ _ (hrow i hi).symm rfl
    _ = sumN n (fun i => sumN m (fun y => w y * (D y i * t i))) % p := by
      congr 1
      apply sumN_congr
      intro i _
      rw [← Int.mul_comm (t i), ← sumN_mul]
      apply sumN_congr
      intro y _
      ac_rfl
    _ = sumN m (fun y => sumN n (fun i => w y * (D y i * t i))) % p := by
      rw [sumN_swap]
    _ = sumN m (fun y => w y * rhs y) % p := by
      apply sumN_mod_congr
      intro y hy
      rw [sumN_mul]
      exact mod_mul_congr _ _ _ _ _ rfl (heq y hy)

-- Cyclic group-ring subset DP with no loss of multiplicity.
def shift (m x y : Nat) : Nat := (y + m - x%m)%m

def countCoeff (m : Nat) : List Nat → Nat → Nat → Nat
  | _, 0, y => if y=0 then 1 else 0
  | [], _+1, _ => 0
  | x::xs, k+1, y => countCoeff m xs (k+1) y + countCoeff m xs k (shift m x y)

def row (m : Nat) (f : Nat → Nat) : List Nat := (List.range m).map f

def rotate (m x : Nat) (a : List Nat) : List Nat :=
  a.drop (m-x%m) ++ a.take (m-x%m)

def zeroRow (m : Nat) : List Nat := row m (fun _ => 0)
def oneRow (m : Nat) : List Nat := row m (fun y => if y=0 then 1 else 0)

def tab (m R : Nat) : List Nat → List (List Nat)
  | [] => oneRow m :: List.replicate R (zeroRow m)
  | x::xs => let t := tab m R xs
             oneRow m :: List.zipWith (fun a b => List.zipWith (·+·) a (rotate m x b)) t.tail t

theorem row_get (m i : Nat) (f : Nat → Nat) (h : i < m) :
    (row m f)[i]? = some (f i) := by
  simp [row, h]

theorem rotate_row (m x : Nat) (f : Nat → Nat) (hm : 0 < m) :
    rotate m x (row m f) = row m (fun y => f (shift m x y)) := by
  have ha : x%m < m := Nat.mod_lt _ hm
  have hl : (row m f).length = m := by simp [row]
  have hd : ((row m f).drop (m-x%m)).length = x%m := by simp [hl]; omega
  have ht : ((row m f).take (m-x%m)).length = m-x%m := by simp [hl]
  unfold rotate
  apply List.ext_getElem?
  intro y
  by_cases hy : y < m
  · rw [row_get _ _ _ hy]
    by_cases h : y < x%m
    · rw [List.getElem?_append_left (by rw [hd]; exact h), List.getElem?_drop,
        row_get _ _ _ (by omega)]
      have hs : shift m x y = m-x%m+y := by
        unfold shift
        rw [Nat.mod_eq_of_lt (by omega)]
        omega
      rw [hs]
    · rw [List.getElem?_append_right (by rw [hd]; omega), hd,
        List.getElem?_take_of_lt (by omega), row_get _ _ _ (by omega)]
      have hs : shift m x y = y-x%m := by
        unfold shift
        have he : y+m-x%m = (y-x%m)+m := by omega
        rw [he, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      rw [hs]
  · rw [List.getElem?_eq_none (by simp [hd,ht]; omega), List.getElem?_eq_none (by simp [row]; omega)]

theorem row_zip (m : Nat) (f g : Nat → Nat) :
    List.zipWith (·+·) (row m f) (row m g) = row m (fun y => f y + g y) := by
  unfold row
  generalize List.range m = xs
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem tab_get (m R : Nat) (xs : List Nat) (k : Nat) (hk : k ≤ R) (hm : 0 < m) :
    (tab m R xs)[k]? = some (row m (countCoeff m xs k)) := by
  induction xs generalizing k with
  | nil =>
    cases k with
    | zero => rfl
    | succ k => simp [tab, countCoeff, zeroRow, List.getElem?_replicate_of_lt (show k < R by omega)]
  | cons x xs ih =>
    cases k with
    | zero => rfl
    | succ k =>
      simp only [tab, List.getElem?_cons_succ, List.getElem?_zipWith, List.getElem?_tail]
      rw [ih (k+1) hk, ih k (by omega)]
      simp only [Option.some.injEq]
      rw [rotate_row _ _ _ hm, row_zip]
      rfl

-- A list of indexed subset residues. Equal values are distinct choices.
def sumsC (m : Nat) : List Nat → Nat → List Nat
  | _, 0 => [0]
  | [], _+1 => []
  | x::xs, k+1 => sumsC m xs (k+1) ++ (sumsC m xs k).map (fun z => (x+z)%m)

theorem mod_shift_iff (m x z y : Nat) (hm : 0 < m) (hz : z < m) (hy : y < m) :
    (x+z)%m = y ↔ z = shift m x y := by
  have ha : x%m < m := Nat.mod_lt _ hm
  rw [Nat.add_mod_eq_sub, Nat.mod_eq_of_lt hz]
  unfold shift
  by_cases hxy : x%m ≤ y
  · have hh : y+m-x%m = (y-x%m)+m := by omega
    rw [hh, Nat.add_mod_right, Nat.mod_eq_of_lt (show y-x%m < m by omega)]
    by_cases h : x%m+z < m <;> simp only [h, ite_true, ite_false] <;> omega
  · rw [Nat.mod_eq_of_lt (show y+m-x%m < m by omega)]
    by_cases h : x%m+z < m <;> simp only [h, ite_true, ite_false] <;> omega

theorem sums_lt (m : Nat) (hm : 0 < m) (xs : List Nat) (k : Nat) :
    ∀ z ∈ sumsC m xs k, z < m := by
  induction xs generalizing k with
  | nil => cases k <;> simp [sumsC, hm]
  | cons x xs ih =>
    cases k with
    | zero => simp [sumsC, hm]
    | succ k =>
      intro z hz
      simp only [sumsC, List.mem_append, List.mem_map] at hz
      rcases hz with h | ⟨v, _, rfl⟩
      · exact ih _ _ h
      · exact Nat.mod_lt _ hm

theorem count_map_shift (m x y : Nat) (ls : List Nat) (hm : 0 < m) (hy : y < m)
    (h : ∀ z ∈ ls, z < m) :
    ((ls.map (fun z => (x+z)%m)).count y) = ls.count (shift m x y) := by
  induction ls with
  | nil => rfl
  | cons z zs ih =>
    simp only [List.map_cons, List.count_cons]
    rw [ih (fun v hv => h v (List.mem_cons_of_mem _ hv))]
    have he := mod_shift_iff m x z y hm (h z (List.mem_cons_self ..)) hy
    by_cases hz : (x+z)%m = y
    · have hzs := he.mp hz
      rw [hz, ← hzs]
      simp
    · have hzs : z ≠ shift m x y := fun h => hz (he.mpr h)
      simp [hz, hzs]

theorem countCoeff_correct (m : Nat) (hm : 0 < m) (xs : List Nat) (k y : Nat) (hy : y < m) :
    countCoeff m xs k y = (sumsC m xs k).count y := by
  induction xs generalizing k y with
  | nil =>
    cases k with
    | zero => by_cases h : y = 0 <;> simp [countCoeff, sumsC, h, eq_comm]
    | succ k => simp [countCoeff, sumsC]
  | cons x xs ih =>
    cases k with
    | zero => by_cases h : y = 0 <;> simp [countCoeff, sumsC, h, eq_comm]
    | succ k =>
      simp only [countCoeff, sumsC, List.count_append]
      rw [ih _ _ hy, ih _ _ (show shift m x y < m from Nat.mod_lt _ hm), count_map_shift _ _ _ _ hm hy (sums_lt _ hm _ _)]

theorem shift_lt (m x y : Nat) (hm : 0 < m) : shift m x y < m := Nat.mod_lt _ hm

theorem shift_add (m x y : Nat) (hm : 0 < m) (hy : y < m) :
    (x+shift m x y)%m = y :=
  (mod_shift_iff m x _ y hm (shift_lt m x y hm) hy).mpr rfl

theorem shift_comm (m x z y : Nat) (hm : 0 < m) (hy : y < m) :
    shift m x (shift m z y) = shift m z (shift m x y) := by
  let w := shift m x (shift m z y)
  have hw : w < m := shift_lt _ _ _ hm
  have h₁ : (x+w)%m = shift m z y := shift_add _ _ _ hm (shift_lt _ _ _ hm)
  have h₂ : (z+(x+w)%m)%m = y := by rw [h₁, shift_add _ _ _ hm hy]
  have h₃ : (x+(z+w)%m)%m = y := by
    rw [Nat.add_mod_mod] at h₂ ⊢
    rw [← Nat.add_assoc, Nat.add_comm x z, Nat.add_assoc]
    exact h₂
  have h₄ := (mod_shift_iff m x _ y hm (Nat.mod_lt _ hm) hy).mp h₃
  exact (mod_shift_iff m z w (shift m x y) hm hw (shift_lt _ _ _ hm)).mp h₄

theorem countCoeff_perm (m : Nat) (hm : 0 < m) {xs ys : List Nat} (h : xs.Perm ys)
    (k y : Nat) (hy : y < m) : countCoeff m xs k y = countCoeff m ys k y := by
  induction h generalizing k y with
  | nil => rfl
  | cons x _ ih =>
    cases k with
    | zero => rfl
    | succ k => simp only [countCoeff]; rw [ih _ _ hy, ih _ _ (shift_lt _ _ _ hm)]
  | swap x z xs =>
    cases k with
    | zero => rfl
    | succ k =>
      cases k with
      | zero => simp only [countCoeff]; omega
      | succ k =>
        simp only [countCoeff]
        rw [shift_comm m x z y hm hy]
        omega
  | trans _ _ ih ih' => exact (ih k y hy).trans (ih' k y hy)

-- A factor deletion can be checked using the full table and the recurrence
-- Q_k(y)=P_k(y)-Q_(k-1)(y-i).  Nat subtraction is exact for actual counts.
def divideRows (m i : Nat) (prev : List Nat) : List (List Nat) → List (List Nat)
  | [] => []
  | p::ps => let q := List.zipWith (·-·) p (rotate m i prev)
             q :: divideRows m i q ps

def divide (m i : Nat) (p : List (List Nat)) : List (List Nat) :=
  oneRow m :: divideRows m i (oneRow m) p.tail

theorem row_sub (m : Nat) (f g : Nat → Nat) :
    List.zipWith (·-·) (row m f) (row m g) = row m (fun y => f y - g y) := by
  unfold row
  generalize List.range m = xs
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

-- Recurrence on the remaining input rows, for all k >= start.
theorem divideRows_correct (m i : Nat) (hm : 0 < m) (xs : List Nat)
    (ps : List (List Nat)) (start : Nat)
    (hp : ∀ j < ps.length, ps[j]? = some (row m (countCoeff m (i::xs) (start+j+1)))) :
    ∀ j < ps.length, (divideRows m i (row m (countCoeff m xs start)) ps)[j]? =
      some (row m (countCoeff m xs (start+j+1))) := by
  induction ps generalizing start with
  | nil => simp
  | cons p ps ih =>
    have hp0 : p = row m (countCoeff m (i::xs) (start+1)) := by simpa using hp 0 (by simp)
    have hq : List.zipWith (·-·) p (rotate m i (row m (countCoeff m xs start))) =
        row m (countCoeff m xs (start+1)) := by
      rw [hp0, rotate_row _ _ _ hm, row_sub]
      unfold row
      apply List.map_congr_left
      intro y _
      simp [countCoeff]
    intro j hj
    cases j with
    | zero => simp [divideRows, hq]
    | succ j =>
      simp only [divideRows, List.getElem?_cons_succ, hq]
      have hp' : ∀ k < ps.length, ps[k]? = some (row m (countCoeff m (i::xs) (start+1+k+1))) := by
        intro k hk
        have h := hp (k+1) (by simp; omega)
        simp only [List.getElem?_cons_succ] at h
        simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h
      have hh := ih (start+1) hp' j (by simp at hj; omega)
      simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hh

theorem tab_length (m R : Nat) (xs : List Nat) : (tab m R xs).length = R+1 := by
  induction xs with
  | nil => simp [tab]
  | cons x xs ih => simp [tab, List.length_zipWith, ih]

theorem divide_get (m i R : Nat) (hm : 0 < m) {xs ys : List Nat} (h : xs.Perm (i::ys))
    (k : Nat) (hk : k ≤ R) : (divide m i (tab m R xs))[k]? = some (row m (countCoeff m ys k)) := by
  have hzero : row m (countCoeff m ys 0) = oneRow m := by
    unfold row oneRow
    apply List.map_congr_left
    intro y _
    cases ys <;> rfl
  cases k with
  | zero => simp [divide, hzero]
  | succ k =>
    have hp : ∀ j < (tab m R xs).tail.length,
        (tab m R xs).tail[j]? = some (row m (countCoeff m (i::ys) (0+j+1))) := by
      intro j hj
      rw [List.length_tail, tab_length] at hj
      rw [List.getElem?_tail, tab_get _ _ _ _ (by omega) hm]
      simp only [Nat.zero_add, Option.some.injEq]
      unfold row
      apply List.map_congr_left
      intro y hy
      exact countCoeff_perm m hm h _ _ (List.mem_range.mp hy)
    have hj : k < (tab m R xs).tail.length := by rw [List.length_tail, tab_length]; omega
    simpa [divide, hzero] using divideRows_correct m i hm ys (tab m R xs).tail 0 hp k hj

def labels (n : List Nat) : List Nat := n.zipIdx.flatMap (fun (c,i) => List.replicate c i)

-- Columns of D. Empty fibres have zero columns, not a fictional deleted index.
def incMat (n : List Nat) : List (List Nat) :=
  let m := n.length
  let P := tab m 31 (labels n)
  (List.range m).map fun i =>
    if n.getD i 0 = 0 then zeroRow m else
      rotate m i ((divide m i P).getD 31 (zeroRow m))

def entry (D : List (List Nat)) (y i : Nat) : Int := Int.ofNat ((D.getD i []).getD y 0)

-- The computed incidence column counts exactly the 32-subsets containing the
-- distinguished occurrence, provided ys consists of all other occurrences.
theorem incidence_column_correct (n : List Nat) (i y : Nat) (ys : List Nat)
    (hi : i < n.length) (hy : y < n.length) (hn : n.getD i 0 ≠ 0)
    (h : (labels n).Perm (i::ys)) :
    ((incMat n).getD i []).getD y 0 = (sumsC n.length ys 31).count (shift n.length i y) := by
  have hm : 0 < n.length := by omega
  have hc : (incMat n).getD i [] =
      rotate n.length i ((divide n.length i (tab n.length 31 (labels n))).getD 31 (zeroRow n.length)) := by
    unfold incMat
    dsimp only
    rw [List.getD_eq_getElem?_getD, List.getElem?_map]
    have he : (List.range n.length)[i]? = some i := by simp [hi]
    rw [he]
    have hne : n[i]?.getD 0 ≠ 0 := by simpa [List.getD_eq_getElem?_getD] using hn
    simp [hne]
  rw [hc]
  have hd : (divide n.length i (tab n.length 31 (labels n))).getD 31 (zeroRow n.length) =
      row n.length (countCoeff n.length ys 31) := by
    rw [List.getD_eq_getElem?_getD, divide_get _ _ _ hm h 31 (by decide)]
    rfl
  rw [hd]
  rw [rotate_row _ _ _ hm, List.getD_eq_getElem?_getD, row_get _ _ _ hy]
  simp only [Option.getD_some]
  exact countCoeff_correct _ hm _ _ _ (shift_lt _ _ _ hm)

theorem sumN_head (n : Nat) (f : Nat → Int) :
    sumN (n+1) f = f 0 + sumN n (fun i => f (i+1)) := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN] at ih ⊢; omega

def dotNat : List Int → List Nat → Int
  | [], _ => 0
  | _::_, [] => 0
  | w::ws, x::xs => w*(x:Int) + dotNat ws xs

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN,ih]

theorem dotNat_eq (w : List Int) (col : List Nat) :
    dotNat w col = sumN w.length (fun y => w.getD y 0 * (col.getD y 0 : Int)) := by
  induction w generalizing col with
  | nil => rfl
  | cons a w ih =>
    cases col with
    | nil => simp [dotNat,sumN_zero]
    | cons b col =>
      rw [List.length_cons, sumN_head]
      simp only [dotNat, ih, List.getD_cons_zero, List.getD_cons_succ]

-- Finite row certificates, computed from the exact group-ring DP above.
def checkRow (D : List (List Nat)) (w v : List Int) (p : Int) : Bool :=
  (List.range D.length).all (fun i =>
    dotNat w (D.getD i []) % p = v.getD i 0 % p)

def checkExact (D : List (List Nat)) (w v : List Int) : Bool :=
  (List.range D.length).all (fun i => dotNat w (D.getD i []) = v.getD i 0)

theorem checkRow_correct (D : List (List Nat)) (w v : List Int) (p : Int)
    (h : checkRow D w v p = true) : ∀ i < D.length,
    sumN w.length (fun y => w.getD y 0 * entry D y i) % p = v.getD i 0 % p := by
  intro i hi
  unfold checkRow at h
  have he := List.all_eq_true.mp h i (List.mem_range.mpr hi)
  simpa [dotNat_eq,entry] using he

theorem checkExact_correct (D : List (List Nat)) (w v : List Int)
    (h : checkExact D w v = true) : ∀ i < D.length,
    sumN w.length (fun y => w.getD y 0 * entry D y i) = v.getD i 0 := by
  intro i hi
  unfold checkExact at h
  have he := List.all_eq_true.mp h i (List.mem_range.mpr hi)
  simpa [dotNat_eq,entry] using he

def ordinaryN : List Nat := [4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3]
def ordinaryRows : List (List Int × List Int) := [([23,0,12,0,0,-12,0,0,0,-23,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,70,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-70,0,0]),([-23,0,0,23,12,0,0,0,0,0,-12,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,70,0,0,0,0,0,0,0,0,-70,0,0,0,0,0]),([47,-12,0,0,0,0,-23,0,-12,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,70,0,0,-70,0,0,0,0,0,0,0,0]),([-46,0,23,-12,12,12,0,0,0,-12,23,0,0,0,0,0,0,0,0,0,0],[0,-70,0,0,70,0,0,0,0,0,0,0,0,0,0,0,0,-70,0,0,70]),([12,0,0,-12,12,0,0,-35,0,0,23,0,0,0,0,0,0,0,0,0,0],[0,-70,0,0,0,0,0,70,0,0,0,0,0,0,-70,0,0,0,0,0,70]),([-70,0,12,-12,12,23,0,0,0,12,23,0,0,0,0,0,0,0,0,0,0],[0,-70,0,0,0,0,0,0,0,0,70,-70,0,0,0,0,0,0,0,0,70]),([24,0,0,-24,-11,0,0,0,0,0,11,0,0,0,0,0,0,0,0,0,0],[0,-70,0,0,0,0,0,0,-70,0,0,0,0,70,0,0,0,0,0,0,70]),([-46,-12,0,-12,12,0,12,0,23,0,23,0,0,0,0,0,0,0,0,0,0],[0,-70,0,0,0,-70,0,0,0,0,0,0,0,0,0,0,70,0,0,0,70]),([0,-23,0,-12,12,0,-12,0,12,0,23,0,0,0,0,0,0,0,0,0,0],[0,-70,-70,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,70])]
def nineN : List Nat := [8,7,7,7,7,7,7,7,7]
def nineRows : List (List Int × List Int) := [([-3,0,1,1,1,0,0,0,0],[0,-20,0,-20,20,-20,20,0,20]),([1,-1,-1,1,0,0,0,0,0],[0,0,-20,-20,-20,20,20,20,0]),([-1,1,0,1,-1,0,0,0,0],[0,20,20,-20,0,0,20,-20,-20])]
def finalData : List (List Nat × List Int × List Int × List Int) := [([4,0,3,1,3,0,1,0,3,1,3,0,1,0,3,2,3,0,1,0,3,3,3,0,1,0,3,1,3,0,2,0,3,1,3,0,1,0,3,2,3,0],[0,2,2,0,0,2,0,0,2,0,1,0,0,0,0,0,0,0,0,0,0,0,1,2,0,1,2,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0],[5,3,5,2,3,5,2,4,0,1,5,0,0,0,0,0,0,0,0,0,0,0,0,3,3,6,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[1635379406891186,228309495182380,629757319010618,442425741569801,1647757780502977,1514608802150220,1635379406891186,1906081302643702,714927914074492,442425741569801,1204147394427969,0,0,0,0,0,0,0,0,0,0,0,478025751246893,1810277813301992,1635379406891186,11193729106584,925426330162390,442425741569801,1021229819504100,656541987957222,1635379406891186,454804115181592,0,0,0,0,0,0,0,0,0,0]),([3,0,3,1,3,0,1,0,3,1,3,0,1,0,3,1,3,0,1,0,3,4,3,0,1,0,3,1,3,0,2,0,3,1,3,0,2,0,3,2,3,0],[0,2,1,0,0,1,0,0,2,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0],[1,5,5,3,1,5,1,5,4,2,4,0,0,0,0,0,0,0,0,0,0,0,3,3,3,5,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[1417143439176003,1885868778719241,663901040815515,660661709284984,558403601167555,1985224459385483,1417143439176003,1071856217309540,1480263207529610,660661709284984,915587321022490,0,0,0,0,0,0,0,0,0,0,0,1354023670822396,1736832929322369,1417143439176003,159105591131471,415509510752401,660661709284984,1828337947200559,1513259788311714,1417143439176003,1879727019737523,0,0,0,0,0,0,0,0,0,0])]
def largeK : Int := 2077805148460987
def totalN : Int := 1832624140942590534

def ordinaryTest : Bool :=
  let D := incMat ordinaryN
  ordinaryRows.all (fun (w,v) => checkExact D w v) &&
  (List.range 21).all (fun i => (List.range 21).all (fun y =>
    entry D y i % 3 = ((if y = (10*i)%21 then 1 else 0) - (if y = (21-(10*i)%21)%21 then 1 else 0) : Int) % 3))

def nineTest : Bool := let D := incMat nineN
                       nineRows.all (fun (w,v) => checkExact D w v)

def finalV : List Int := (List.range 42).map (fun i => if i=8 || i=16 then 1 else if i=2 || i=22 then -1 else 0)
def low (n : List Nat) (p : Int) (i : Nat) : Int := (n.getD i 0 : Int) * ((i : Int)%p)
def numer (D : List (List Nat)) (n : List Nat) (p : Int) (y : Nat) : Int :=
  (totalN/42*((y:Int)%p) - sumN 42 (fun i => entry D y i * low n p i)) % (p*p)
def firstTest (D : List (List Nat)) (n : List Nat) (p : Int) (w : List Int) : Bool :=
  (List.range 42).all (fun y => numer D n p y % p = 0) &&
  checkRow D w finalV p &&
  ((sumN 42 (fun i => finalV.getD i 0 * low n p i) + p * sumN 42 (fun y => w.getD y 0 * (numer D n p y / p))) % (p*p) = 0)
def finalTestOne (n : List Nat) (w3 w7 wK : List Int) : Bool :=
  let D := incMat n
  (n.sum=64) && ([2,8,16,22].all (fun i => n.getD i 0 = 3)) &&
  (sumN 42 (fun i => finalV.getD i 0 * (n.getD i 0 : Int) * (i : Int)) % 42 = 0) &&
  checkRow D wK finalV largeK && firstTest D n 3 w3 && firstTest D n 7 w7

def finalTest : Bool := finalData.all (fun (n,w3,w7,wK) => finalTestOne n w3 w7 wK)

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem nine_certificate : nineTest = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem ordinary_certificate : ordinaryTest = true := by decide +kernel

#print axioms ordinary_certificate
#print axioms nine_certificate
#print axioms incidence_row
#print axioms tab_get
#print axioms countCoeff_correct
#print axioms countCoeff_perm
#print axioms divideRows_correct
#print axioms incidence_column_correct
#print axioms checkRow_correct
end R32Agent49
