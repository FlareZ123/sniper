import Std

set_option warningAsError true
namespace ConferenceHall78

def isum (l : List α) (f : α → Int) : Int := (l.map f).sum

@[simp] theorem isum_nil (f : α → Int) : isum [] f = 0 := rfl
@[simp] theorem isum_cons (a : α) (l : List α) (f : α → Int) :
    isum (a :: l) f = f a + isum l f := rfl

theorem isum_add (l : List α) (f g : α → Int) :
    isum l (fun x => f x + g x) = isum l f + isum l g := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [isum_cons, ih]; omega

theorem isum_sub (l : List α) (f g : α → Int) :
    isum l (fun x => f x - g x) = isum l f - isum l g := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [isum_cons, ih]; omega

theorem isum_const (l : List α) (c : Int) : isum l (fun _ => c) = (l.length : Int) * c := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [isum_cons, ih, List.length_cons, Int.natCast_succ]; rw [Int.add_mul]; omega

theorem isum_mono (l : List α) (f g : α → Int) (h : ∀ x ∈ l, f x ≤ g x) :
    isum l f ≤ isum l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [isum_cons]
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    omega

theorem isum_nonneg (l : List α) (f : α → Int) (h : ∀ x ∈ l, 0 ≤ f x) :
    0 ≤ isum l f := by
  have he := isum_mono l (fun _ => 0) f h
  simpa [isum_const] using he

theorem isum_zero_pointwise (l : List α) (f : α → Int)
    (hn : ∀ x ∈ l, 0 ≤ f x) (hs : isum l f = 0) : ∀ x ∈ l, f x = 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := hn a (by simp)
    have ht : ∀ x ∈ l, 0 ≤ f x := fun x hx => hn x (by simp [hx])
    have hsum := isum_nonneg l f ht
    simp only [isum_cons] at hs
    have haz : f a = 0 := by omega
    have htz : isum l f = 0 := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact haz
    · exact ih ht htz x hx

theorem integer_square_ge_self (z : Int) : 0 ≤ z*z-z := by
  by_cases h : z ≤ 0
  · have hsq := Int.mul_nonneg (show 0 ≤ -z by omega) (show 0 ≤ -z by omega)
    rw [Int.neg_mul_neg] at hsq
    omega
  · have hprod := Int.mul_nonneg (show 0 ≤ z by omega) (show 0 ≤ z-1 by omega)
    rw [Int.mul_sub, Int.mul_one] at hprod
    exact hprod

theorem integer_square_eq_self (z : Int) (h : z*z-z = 0) : z = 0 ∨ z = 1 := by
  have hp : z*(z-1) = 0 := by rw [Int.mul_sub, Int.mul_one]; exact h
  rcases Int.mul_eq_zero.mp hp with h | h
  · exact Or.inl h
  · exact Or.inr (by omega)

theorem sum_square_defect (l : List α) (z : α → Int) :
    0 ≤ isum l (fun x => z x * z x) - isum l z := by
  rw [← isum_sub]
  exact isum_nonneg _ _ (fun x _ => integer_square_ge_self (z x))

-- The Seidel residual equations, with m = conference parameter,
-- s = smaller Hall-rectangle side, w = larger side.
theorem rectangle_reduction (m s w : Int)
    (hm : 1 ≤ m) (hs : 2 ≤ s) (hsw : s ≤ w) (hHall : m+1 ≤ s+w)
    (hSpec : s+(s+3)*w ≤ 4*m+1) :
    (m = 3 ∧ s = 2 ∧ w = 2) ∨ (w = 3 ∧ m = s+2) := by
  have hpos : 0 < s-1 := by omega
  have hprod : (s-1)*(w-3) ≤ 0 := by
    rw [Int.sub_mul, Int.mul_sub, Int.one_mul]
    rw [Int.add_mul] at hSpec
    omega
  have hw : w ≤ 3 := by
    by_cases hn : w ≤ 3
    · exact hn
    · have hp := Int.mul_pos hpos (show 0 < w-3 by omega)
      omega
  by_cases he : w = 3
  · subst w
    simp only [Int.add_mul, Int.reduceMul] at hSpec
    right; omega
  · have hwe : w = 2 := by omega
    have hse : s = 2 := by omega
    subst w; subst s
    left; omega

theorem isum_append (a b : List α) (f : α → Int) :
    isum (a ++ b) f = isum a f + isum b f := by
  simp [isum, List.sum_append]

theorem isum_congr (l : List α) (f g : α → Int) (h : ∀ x ∈ l, f x = g x) :
    isum l f = isum l g := by
  apply Int.le_antisymm
  · exact isum_mono _ _ _ (fun x hx => Int.le_of_eq (h x hx))
  · exact isum_mono _ _ _ (fun x hx => Int.le_of_eq (h x hx).symm)

/-- The two small cases are eliminated at the level of arbitrary finite
integer residual rows. In the graph application, W is the larger Hall side,
U is the remaining vertices after removing S, x, y, and W. -/
theorem no_integer_rectangle (m s w : Int) (W U : List α) (z : α → Int)
    (hm : 1 ≤ m) (hs : 2 ≤ s) (hsw : s ≤ w) (hHall : m+1 ≤ s+w)
    (hW : (W.length : Int) = w) (hU : (U.length : Int) = 4*m+1-s-w-2)
    (hSum : isum (W ++ U) z = s*w)
    (hNorm : isum (W ++ U) (fun x => z x*z x) = (4*m+1)*w-(s+3)*w*w)
    (hOdd : w = 3 → ∀ x ∈ U, z x % 2 = 1)
    (hTwo : m = 3 → s = 2 → w = 2 → ∀ x ∈ W, z x = -1) : False := by
  have hNonneg := sum_square_defect (W ++ U) z
  rw [hSum, hNorm] at hNonneg
  have hprod : 0 ≤ (4*m+1-(s+3)*w-s)*w := by
    rw [Int.sub_mul, Int.sub_mul]
    omega
  have hSpec : s+(s+3)*w ≤ 4*m+1 := by
    by_cases h : s+(s+3)*w ≤ 4*m+1
    · exact h
    · have hneg : 4*m+1-(s+3)*w-s < 0 := by omega
      have hp := Int.mul_neg_of_neg_of_pos hneg (show 0 < w by omega)
      omega
  rcases rectangle_reduction m s w hm hs hsw hHall hSpec with ⟨hm3,hs2,hw2⟩ | ⟨hw3,hmS⟩
  · have hN : ∀ x ∈ W, z x*z x-z x = 2 := by
      intro x hx
      rw [hTwo hm3 hs2 hw2 x hx]
      decide
    have hWsum := isum_congr W (fun x => z x*z x-z x) (fun _ => 2) hN
    rw [isum_const, hW, hw2] at hWsum
    have hUsum := isum_nonneg U (fun x => z x*z x-z x) (fun x _ => integer_square_ge_self (z x))
    have hTotal : isum (W ++ U) (fun x => z x*z x-z x) = 2 := by
      rw [isum_sub, hNorm, hSum, hm3, hs2, hw2]
      decide
    rw [isum_append, hWsum] at hTotal
    omega
  · have hTotal : isum (W ++ U) (fun x => z x*z x-z x) = 0 := by
      rw [isum_sub, hNorm, hSum, hw3, hmS]
      simp only [Int.add_mul]
      omega
    have hZero := isum_zero_pointwise (W ++ U) (fun x => z x*z x-z x)
      (fun x _ => integer_square_ge_self (z x)) hTotal
    have hU1 : ∀ x ∈ U, z x = 1 := by
      intro x hx
      have he := hZero x (by simp [hx])
      have ho := hOdd hw3 x hx
      rcases integer_square_eq_self (z x) he with h | h
      · omega
      · exact h
    have hW0 : ∀ x ∈ W, 0 ≤ z x := by
      intro x hx
      have he := hZero x (by simp [hx])
      rcases integer_square_eq_self (z x) he with h | h <;> omega
    have hUsum := isum_congr U z (fun _ => 1) hU1
    rw [isum_const, Int.mul_one, hU, hw3, hmS] at hUsum
    have hWsum := isum_nonneg W z hW0
    rw [isum_append, hUsum, hw3] at hSum
    omega

theorem isum_mul_left (l : List α) (c : Int) (f : α → Int) :
    isum l (fun x => c*f x) = c*isum l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [isum_cons, ih, Int.mul_add]

theorem isum_mul_right (l : List α) (c : Int) (f : α → Int) :
    isum l (fun x => f x*c) = isum l f*c := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [isum_cons, ih, Int.add_mul]

theorem isum_swap (L : List α) (M : List β) (f : α → β → Int) :
    isum L (fun x => isum M (f x)) = isum M (fun y => isum L (fun x => f x y)) := by
  induction L with
  | nil => simp [isum_const]
  | cons a L ih => simp only [isum_cons, isum_add, ih]

theorem isum_delta [DecidableEq α] (L : List α) (a : α) (f : α → Int)
    (hn : L.Nodup) : isum L (fun x => if x = a then f x else 0) =
      if a ∈ L then f a else 0 := by
  induction L with
  | nil => simp
  | cons b L ih =>
    have hb := List.nodup_cons.mp hn
    simp only [isum_cons, ih hb.2, List.mem_cons]
    by_cases h : b = a
    · subst b; simp [hb.1]
    · have h' : a ≠ b := Ne.symm h
      simp [h,h']

theorem seidel_norm (V W : List α) (Q : α → α → Int)
    [DecidableEq α] (hW : W.Nodup)
    (hGram : ∀ a ∈ W, ∀ b ∈ W,
       isum V (fun i => Q i a * Q i b) = if a=b then (V.length : Int)-1 else -1) :
    isum V (fun i => isum W (Q i)*isum W (Q i)) =
       (V.length : Int)*(W.length : Int)-(W.length : Int)*(W.length : Int) := by
  calc
    isum V (fun i => isum W (Q i)*isum W (Q i)) =
      isum V (fun i => isum W (fun a => isum W (fun b => Q i a * Q i b))) := by
        apply isum_congr; intro i _
        simp only [isum_mul_left, isum_mul_right]
    _ = isum W (fun a => isum W (fun b => isum V (fun i => Q i a * Q i b))) := by
        rw [isum_swap V W]
        apply isum_congr; intro a _
        rw [isum_swap V W]
    _ = isum W (fun a => (V.length : Int) - (W.length : Int)) := by
        apply isum_congr; intro a ha
        calc
          isum W (fun b => isum V (fun i => Q i a * Q i b)) =
            isum W (fun b => (if b=a then (V.length : Int) else 0)-1) := by
              apply isum_congr; intro b hb
              rw [hGram a ha b hb]
              by_cases hab : a=b
              · subst b; simp
              · simp [hab, Ne.symm hab]
          _ = (V.length : Int)-(W.length : Int) := by
            rw [isum_sub, isum_delta W a _ hW, ite_eq_left ha, isum_const, Int.mul_one]
    _ = _ := by
      rw [isum_const, Int.mul_sub, Int.mul_comm (W.length : Int) (V.length : Int)]

theorem seidel_sum (V W : List α) (Q : α → α → Int)
    (hcol : ∀ a ∈ W, isum V (fun i => Q i a) = 0) :
    isum V (fun i => isum W (Q i)) = 0 := by
  rw [isum_swap V W]
  have he := isum_congr W (fun a => isum V (fun i => Q i a)) (fun _ => 0) hcol
  rw [he, isum_const, Int.mul_zero]

theorem isum_mod_two (L : List α) (f : α → Int)
    (h : ∀ a ∈ L, f a % 2 = 1) : isum L f % 2 = (L.length : Int) % 2 := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [isum_cons,List.length_cons,Int.natCast_succ]
    omega

theorem seidel_rectangle_impossible [DecidableEq α]
    (m : Int) (x y : α) (S W U : List α) (Q : α → α → Int)
    (hV : (x :: y :: (S ++ W ++ U)).Nodup)
    (hn : ((x :: y :: (S ++ W ++ U)).length : Int) = 4*m+1)
    (hm : 1 ≤ m) (hs : 2 ≤ (S.length : Int)) (hsw : S.length ≤ W.length)
    (hHall : m+1 ≤ (S.length : Int)+(W.length : Int))
    (hGram : ∀ a ∈ W, ∀ b ∈ W,
       isum (x::y::(S++W++U)) (fun i => Q i a*Q i b) = if a=b then 4*m else -1)
    (hCol : ∀ a ∈ W, isum (x::y::(S++W++U)) (fun i => Q i a) = 0)
    (hx : ∀ a ∈ W, Q x a = -1) (hy : ∀ a ∈ W, Q y a = 1)
    (hSW : ∀ a ∈ S, ∀ b ∈ W, Q a b = -1)
    (hOdd : ∀ a ∈ U, ∀ b ∈ W, Q a b % 2 = 1)
    (hDiag : ∀ a ∈ W, Q a a = 0)
    (hTwo : m=3 → S.length=2 → W.length=2 → ∀ a ∈ W, ∀ b ∈ W, a≠b → Q a b = -1) : False := by
  let V := x :: y :: (S ++ W ++ U)
  let s : Int := S.length
  let w : Int := W.length
  let z : α → Int := fun a => isum W (Q a)
  have hW : W.Nodup := by
    have ht := (List.nodup_cons.mp (List.nodup_cons.mp hV).2).2
    exact (List.nodup_append.mp (List.nodup_append.mp ht).1).2.1
  have hzx : z x = -w := by
    change isum W (Q x) = -w
    rw [isum_congr W (Q x) (fun _ => -1) hx,isum_const]
    simp [w]
  have hzy : z y = w := by
    change isum W (Q y) = w
    rw [isum_congr W (Q y) (fun _ => 1) hy,isum_const,Int.mul_one]
  have hzS : ∀ a ∈ S, z a = -w := by
    intro a ha
    change isum W (Q a) = -w
    rw [isum_congr W (Q a) (fun _ => -1) (hSW a ha),isum_const]
    simp [w]
  have hSsum : isum S z = -(s*w) := by
    rw [isum_congr S z (fun _ => -w) hzS,isum_const,Int.mul_neg]
  have hSsq : isum S (fun a => z a*z a) = s*(w*w) := by
    have he : ∀ a ∈ S, z a*z a = w*w := by
      intro a ha; rw [hzS a ha,Int.neg_mul_neg]
    rw [isum_congr S _ _ he,isum_const]
  have hSum := seidel_sum V W Q hCol
  change isum V z = 0 at hSum
  have hNorm := seidel_norm V W Q hW (by
    intro a ha b hb
    have h := hGram a ha b hb
    change isum V (fun i => Q i a * Q i b) = (if a=b then 4*m else -1) at h
    change (V.length : Int) = 4*m+1 at hn
    rw [hn]
    by_cases hab : a=b <;> simp [hab] at h ⊢ <;> omega)
  change isum V (fun a => z a*z a) = (V.length : Int)*w-w*w at hNorm
  change (V.length : Int) = 4*m+1 at hn
  rw [hn] at hNorm
  have hLen : (U.length : Int) = 4*m+1-s-w-2 := by
    simp only [V,List.length_cons,List.length_append,Int.natCast_succ,Int.natCast_add] at hn
    dsimp [s,w]
    omega
  have hSumR : isum (W++U) z = s*w := by
    simp only [V,isum_cons,isum_append,hzx,hzy,hSsum] at hSum ⊢
    omega
  have hNormR : isum (W++U) (fun a => z a*z a) = (4*m+1)*w-(s+3)*w*w := by
    simp only [V,isum_cons,isum_append,hzx,hzy,hSsq,Int.neg_mul_neg] at hNorm ⊢
    have he : (s+3)*w*w = s*(w*w)+3*(w*w) := by
      rw [Int.mul_assoc, Int.add_mul]
    rw [he]
    omega
  apply no_integer_rectangle m s w W U z hm hs (by omega) hHall rfl hLen hSumR hNormR
  · intro hw a ha
    change isum W (Q a) % 2 = 1
    rw [isum_mod_two W (Q a) (hOdd a ha)]
    change w % 2 = 1
    omega
  · intro hm3 hs2 hw2 a ha
    change isum W (Q a) = -1
    have he : ∀ b ∈ W, Q a b = (if b=a then 1 else 0)-1 := by
      intro b hb
      by_cases hab : a=b
      · subst b; rw [hDiag a ha]; simp
      · rw [hTwo hm3 (by omega) (by omega) a ha b hb hab]; simp [Ne.symm hab]
    rw [isum_congr W _ _ he,isum_sub,isum_delta W a _ hW,ite_eq_left ha,isum_const,Int.mul_one]
    omega

/- Exact finite graph model: V lists each vertex once; H has integer entries
0 and 1 and symmetric zero diagonal. The column-degree and common-neighbor
sums are precisely the SRG conditions. -/
def seidel [DecidableEq α] (H : α → α → Int) (i j : α) : Int :=
    2 * H i j - 1 + (if i=j then 1 else 0)

structure ConfData [DecidableEq α] (V : List α) (H : α → α → Int) (m : Int) : Prop where
  nodup : V.Nodup
  size : (V.length : Int) = 4*m+1
  entries : ∀ a ∈ V, ∀ b ∈ V, H a b = 0 ∨ H a b = 1
  symm : ∀ a ∈ V, ∀ b ∈ V, H a b = H b a
  diag : ∀ a ∈ V, H a a = 0
  deg : ∀ a ∈ V, isum V (fun i => H i a) = 2*m
  common : ∀ a ∈ V, ∀ b ∈ V, a≠b →
    isum V (fun i => H i a * H i b) = m-H a b

theorem conf_seidel_col [DecidableEq α] {V : List α} {H : α → α → Int} {m : Int}
    (D : ConfData V H m) (a : α) (ha : a ∈ V) :
    isum V (fun i => seidel H i a) = 0 := by
  unfold seidel
  rw [isum_add, isum_sub, isum_mul_left, D.deg a ha, isum_const, Int.mul_one,
    isum_delta V a (fun _ => 1) D.nodup, ite_eq_left ha, D.size]
  omega

theorem conf_dot [DecidableEq α] {V : List α} {H : α → α → Int} {m : Int}
    (D : ConfData V H m) (a b : α) (ha : a ∈ V) (hb : b ∈ V) :
    isum V (fun i => H i a * H i b) = if a=b then 2*m else m-H a b := by
  by_cases hab : a=b
  · subst b; simp only [ite_true]
    rw [isum_congr V _ (fun i => H i a) (by
      intro i hi; rcases D.entries i hi a ha with h | h <;> simp [h])]
    exact D.deg a ha
  · rw [ite_eq_right hab]; exact D.common a ha b hb hab

theorem conf_seidel_gram [DecidableEq α] {V : List α} {H : α → α → Int} {m : Int}
    (D : ConfData V H m) (a b : α) (ha : a ∈ V) (hb : b ∈ V) :
    isum V (fun i => seidel H i a * seidel H i b) = if a=b then 4*m else -1 := by
  have hExpand : ∀ i ∈ V, seidel H i a * seidel H i b =
       (4*(H i a * H i b)-2*H i a-2*H i b+1)
       + (if i=a then 2*H i b-1 else 0)
       + (if i=b then 2*H i a-1 else 0)
       + (if i=a then (if i=b then 1 else 0) else 0) := by
    intro i _; unfold seidel
    by_cases hia : i=a <;> by_cases hib : i=b <;> simp only [hia,hib,ite_true,ite_false] <;> grind
  rw [isum_congr V _ _ hExpand]
  simp only [isum_add,isum_sub,isum_mul_left,isum_const,Int.mul_one]
  rw [conf_dot D a b ha hb,D.deg a ha,D.deg b hb,D.size]
  rw [isum_delta V a _ D.nodup,ite_eq_left ha,
      isum_delta V b _ D.nodup,ite_eq_left hb,
      isum_delta V a _ D.nodup,ite_eq_left ha]
  by_cases hab : a=b
  · subst b; simp [D.diag a ha]; omega
  · simp [hab,D.symm a ha b hb]; omega

theorem conf_seidel_odd [DecidableEq α] {H : α → α → Int} {i j : α}
    (h : i ≠ j) : seidel H i j % 2 = 1 := by
  simp [seidel,h]

/- A rectangle with S on the x-exclusive side and W on the y-exclusive
side leaves room for at least one x-exclusive neighbor of every b in W.
More precisely the room also bounds the internal neighbors in W. -/
theorem conf_rectangle_degree [DecidableEq α]
    (m : Int) (x y b : α) (S W U : List α) (H : α → α → Int)
    (D : ConfData (x::y::(S++W++U)) H m)
    (hxy : H x y=0) (hb : b ∈ W)
    (hS : ∀ a ∈ S, H x a=1 ∧ H y a=0)
    (hW : ∀ a ∈ W, H x a=0 ∧ H y a=1)
    (hSW : ∀ a ∈ S, ∀ b ∈ W, H a b=0) :
    1 + (S.length : Int) + isum W (fun i => H i b) ≤ m := by
  let V := x::y::(S++W++U)
  have hxV : x ∈ V := by simp [V]
  have hyV : y ∈ V := by simp [V]
  have hbV : b ∈ V := by simp [V,hb]
  have hxy' := D.symm x hxV y hyV ▸ hxy
  have hbx : b ≠ x := by
    intro h; subst b
    have he := (hW x hb).2
    omega
  have hby : b ≠ y := by
    intro h; subst b
    have he := (hW y hb).2
    have hd := D.diag y hyV
    omega
  have hxyne : x ≠ y := by
    intro h; subst y
    have he := hW b hb
    omega
  let A : α → Int := fun i => H i x - H i x*H i y
  let B : α → Int := fun i => H i y - H i x*H i y
  have hAall : isum V A = m := by
    change isum V (fun i => H i x - H i x*H i y) = m
    rw [isum_sub,D.deg x hxV,D.common x hxV y hyV hxyne,hxy]
    omega
  have hdiff : isum V (fun i => H i b * (A i - B i)) = 1 := by
    calc
      _ = isum V (fun i => H i b*H i x-H i b*H i y) := by
        apply isum_congr; intro i _; dsimp [A,B]; grind
      _ = 1 := by
        rw [isum_sub,D.common b hbV x hxV hbx,D.common b hbV y hyV hby,
          D.symm b hbV x hxV,D.symm b hbV y hyV,(hW b hb).1,(hW b hb).2]
        omega
  have hAs : ∀ i ∈ S, A i=1 := by
    intro i hi
    have hiV : i ∈ V := by simp [V,hi]
    simp [A,D.symm i hiV x hxV,D.symm i hiV y hyV,(hS i hi).1,(hS i hi).2]
  have hAw : ∀ i ∈ W, A i=0 := by
    intro i hi
    have hiV : i ∈ V := by simp [V,hi]
    simp [A,D.symm i hiV x hxV,(hW i hi).1]
  have hBw : ∀ i ∈ W, B i=1 := by
    intro i hi
    have hiV : i ∈ V := by simp [V,hi]
    simp [B,D.symm i hiV x hxV,D.symm i hiV y hyV,(hW i hi).1,(hW i hi).2]
  have hAx : A x=0 := by simp [A,D.diag x hxV]
  have hAy : A y=0 := by simp [A,hxy']
  have hBx : B x=0 := by simp [B,hxy]
  have hBy : B y=0 := by simp [B,D.diag y hyV]
  have hAS := isum_congr S A (fun _ => 1) hAs
  rw [isum_const,Int.mul_one] at hAS
  have hAW := isum_congr W A (fun _ => 0) hAw
  rw [isum_const,Int.mul_zero] at hAW
  have hDS : isum S (fun i => H i b*(A i-B i)) = 0 := by
    rw [isum_congr S _ (fun _ => 0) (by intro i hi; simp [hSW i hi b hb]),isum_const,Int.mul_zero]
  have hDW : isum W (fun i => H i b*(A i-B i)) = -isum W (fun i => H i b) := by
    rw [isum_congr W _ (fun i => H i b*(-1)) (by intro i hi; simp [hAw i hi,hBw i hi]),isum_mul_right]
    omega
  have hDU : isum U (fun i => H i b*(A i-B i)) ≤ isum U A := by
    apply isum_mono; intro i hi
    have hiV : i ∈ V := by simp [V,hi]
    rcases D.entries i hiV b hbV with h0|h1 <;>
      rcases D.entries i hiV x hxV with hx0|hx1 <;>
      rcases D.entries i hiV y hyV with hy0|hy1 <;>
      (dsimp [A,B]; grind)
  simp only [V,isum_cons,isum_append,hAx,hAy,hAS,hAW] at hAall
  simp only [V,isum_cons,isum_append,hAx,hAy,hBx,hBy,Int.sub_self,Int.mul_zero,hDS,hDW] at hdiff
  omega

theorem isum_perm {L M : List α} (p : L.Perm M) (f : α → Int) : isum L f = isum M f := by
  induction p with
  | nil => rfl
  | cons a _ ih => simp only [isum_cons,ih]
  | swap a b l => simp only [isum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem ConfData.perm [DecidableEq α] {L M : List α} {H : α → α → Int} {m : Int}
    (D : ConfData L H m) (p : L.Perm M) : ConfData M H m := by
  constructor
  · exact p.nodup_iff.mp D.nodup
  · rw [← p.length_eq]; exact D.size
  · intro a ha b hb; exact D.entries a (p.mem_iff.mpr ha) b (p.mem_iff.mpr hb)
  · intro a ha b hb; exact D.symm a (p.mem_iff.mpr ha) b (p.mem_iff.mpr hb)
  · intro a ha; exact D.diag a (p.mem_iff.mpr ha)
  · intro a ha; rw [← isum_perm p]; exact D.deg a (p.mem_iff.mpr ha)
  · intro a ha b hb hab; rw [← isum_perm p]; exact D.common a (p.mem_iff.mpr ha) b (p.mem_iff.mpr hb) hab

theorem conf_exclusive_size [DecidableEq α]
    (m : Int) (x y : α) (S W U : List α) (H : α → α → Int)
    (D : ConfData (x::y::(S++W++U)) H m) (hxy : H x y=0)
    (hS : ∀ a ∈ S, H x a=1 ∧ H y a=0) : (S.length : Int) ≤ m := by
  let V := x::y::(S++W++U)
  have hxV : x ∈ V := by simp [V]
  have hyV : y ∈ V := by simp [V]
  have hxyne : x ≠ y := by
    have hn := (List.nodup_cons.mp D.nodup).1
    intro h; subst y; exact hn (by simp)
  let A : α → Int := fun i => H i x - H i x*H i y
  have hAall : isum V A = m := by
    change isum V (fun i => H i x-H i x*H i y) = m
    rw [isum_sub,D.deg x hxV,D.common x hxV y hyV hxyne,hxy]; omega
  have hAs : ∀ i ∈ S, A i=1 := by
    intro i hi; have hiV : i ∈ V := by simp [V,hi]
    simp [A,D.symm i hiV x hxV,D.symm i hiV y hyV,(hS i hi).1,(hS i hi).2]
  have hNonneg : ∀ i ∈ V, 0 ≤ A i := by
    intro i hi
    rcases D.entries i hi x hxV with h0|h1 <;>
      rcases D.entries i hi y hyV with hy0|hy1 <;> (dsimp [A]; grind)
  have hAS := isum_congr S A (fun _ => 1) hAs
  rw [isum_const,Int.mul_one] at hAS
  have hAW := isum_nonneg W A (fun i hi => hNonneg i (by simp [V,hi]))
  have hAU := isum_nonneg U A (fun i hi => hNonneg i (by simp [V,hi]))
  have hAx := hNonneg x hxV
  have hAy := hNonneg y hyV
  simp only [V,isum_cons,isum_append,hAS] at hAall
  omega

theorem swap_rectangle_perm (x y : α) (S W U : List α) :
    (x::y::(S++W++U)).Perm (y::x::(W++S++U)) := by
  exact (List.Perm.swap y x _).trans
    (List.Perm.cons y (List.Perm.cons x (List.perm_append_comm.append_right U)))

/-- Literal SRG-to-Hall obstruction, with the smaller side listed first.
No spectral assumptions are added to ConfData. -/
theorem conference_no_deficient_rectangle_sorted [DecidableEq α]
    (m : Int) (x y : α) (S W U : List α) (H : α → α → Int)
    (D : ConfData (x::y::(S++W++U)) H m) (hm : 1 ≤ m)
    (hxy : H x y=0)
    (hS : ∀ a ∈ S, H x a=1 ∧ H y a=0)
    (hW : ∀ a ∈ W, H x a=0 ∧ H y a=1)
    (hSW : ∀ a ∈ S, ∀ b ∈ W, H a b=0)
    (hsw : S.length ≤ W.length)
    (hHall : m+1 ≤ (S.length : Int)+(W.length : Int)) : False := by
  have hxV : x ∈ (x::y::(S++W++U)) := by simp
  have hyV : y ∈ (x::y::(S++W++U)) := by simp
  have hxy' := D.symm x hxV y hyV ▸ hxy
  have D' := D.perm (swap_rectangle_perm x y S W U)
  have hS' : ∀ a ∈ W, H y a=1 ∧ H x a=0 := fun a ha => And.symm (hW a ha)
  have hW' : ∀ a ∈ S, H y a=0 ∧ H x a=1 := fun a ha => And.symm (hS a ha)
  have hSW' : ∀ a ∈ W, ∀ b ∈ S, H a b=0 := by
    intro a ha b hb
    rw [D.symm a (by simp [ha]) b (by simp [hb]),hSW b hb a ha]
  have hsle := conf_exclusive_size m x y S W U H D hxy hS
  have hwle := conf_exclusive_size m y x W S U H D' hxy' hS'
  have hsne : S ≠ [] := by intro h; simp [h] at hHall; omega
  obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil S hsne
  have hdeg := conf_rectangle_degree m y x a W S U H D' hxy' ha hS' hW' hSW'
  have hNonneg : ∀ i ∈ S, 0 ≤ H i a := by
    intro i hi; rcases D.entries i (by simp [hi]) a (by simp [ha]) with h|h <;> omega
  have hSum := isum_nonneg S (fun i => H i a) hNonneg
  have hs : 2 ≤ (S.length : Int) := by omega
  have hnd := List.nodup_cons.mp D.nodup
  have hnd2 := List.nodup_cons.mp hnd.2
  have hnd3 := List.nodup_append.mp hnd2.2
  have hnd4 := List.nodup_append.mp hnd3.1
  have hxW : ∀ a ∈ W, x ≠ a := by
    intro a ha h; subst a; exact hnd.1 (by simp [ha])
  have hyW : ∀ a ∈ W, y ≠ a := by
    intro a ha h; subst a; exact hnd2.1 (by simp [ha])
  have hSWne : ∀ a ∈ S, ∀ b ∈ W, a ≠ b := hnd4.2.2
  have hUWne : ∀ a ∈ U, ∀ b ∈ W, a ≠ b := by
    intro a ha b hb h; exact hnd3.2.2 b (by simp [hb]) a ha h.symm
  apply seidel_rectangle_impossible m x y S W U (seidel H) D.nodup D.size hm hs hsw hHall
  · intro a ha b hb; exact conf_seidel_gram D a b (by simp [ha]) (by simp [hb])
  · intro a ha; exact conf_seidel_col D a (by simp [ha])
  · intro a ha; simp [seidel,(hW a ha).1,hxW a ha]
  · intro a ha; simp [seidel,(hW a ha).2,hyW a ha]
  · intro a ha b hb; simp [seidel,hSW a ha b hb,hSWne a ha b hb]
  · intro a ha b hb; exact conf_seidel_odd (hUWne a ha b hb)
  · intro a ha; simp [seidel,D.diag a (by simp [ha])]
  · intro hm3 hs2 hw2 a ha b hb hab
    have hdeg := conf_rectangle_degree m x y b S W U H D hxy hb hS hW hSW
    have hNonneg : ∀ i ∈ W, 0 ≤ H i b := by
      intro i hi; rcases D.entries i (by simp [hi]) b (by simp [hb]) with h|h <;> omega
    have hSum := isum_nonneg W (fun i => H i b) hNonneg
    have hZero : isum W (fun i => H i b) = 0 := by omega
    have hab0 := isum_zero_pointwise W (fun i => H i b) hNonneg hZero a ha
    simp [seidel,hab,hab0]

/-- The order of the two sides is irrelevant. -/
theorem conference_no_deficient_rectangle [DecidableEq α]
    (m : Int) (x y : α) (S W U : List α) (H : α → α → Int)
    (D : ConfData (x::y::(S++W++U)) H m) (hm : 1 ≤ m)
    (hxy : H x y=0)
    (hS : ∀ a ∈ S, H x a=1 ∧ H y a=0)
    (hW : ∀ a ∈ W, H x a=0 ∧ H y a=1)
    (hSW : ∀ a ∈ S, ∀ b ∈ W, H a b=0)
    (hHall : m+1 ≤ (S.length : Int)+(W.length : Int)) : False := by
  by_cases h : S.length ≤ W.length
  · exact conference_no_deficient_rectangle_sorted m x y S W U H D hm hxy hS hW hSW h hHall
  · have D' := D.perm (swap_rectangle_perm x y S W U)
    apply conference_no_deficient_rectangle_sorted m y x W S U H D' hm
    · rw [D.symm x (by simp) y (by simp)] at hxy; exact hxy
    · intro a ha; exact And.symm (hW a ha)
    · intro a ha; exact And.symm (hS a ha)
    · intro a ha b hb; rw [D.symm a (by simp [ha]) b (by simp [hb]),hSW b hb a ha]
    · omega
    · omega

#print axioms conference_no_deficient_rectangle
#print axioms conf_rectangle_degree
#print axioms conf_seidel_col
#print axioms conf_seidel_gram
#print axioms conf_seidel_odd
#print axioms seidel_rectangle_impossible
#print axioms seidel_norm
#print axioms seidel_sum
#print axioms no_integer_rectangle
#print axioms integer_square_ge_self
#print axioms isum_zero_pointwise
#print axioms sum_square_defect
#print axioms rectangle_reduction
end ConferenceHall78
