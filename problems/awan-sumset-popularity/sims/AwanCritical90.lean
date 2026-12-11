import AwanDifference90

namespace AwanCritical90
open AwanDifference90

/-- The weight bound for the negative tail. -/
theorem neg_weight_bound (x y : List Nat) (hl : x.length = y.length) :
    (neg (diff x y)).sum ≤ y.sum := by
  induction x generalizing y with
  | nil => simp [neg, diff]
  | cons a x ih =>
    cases y with
    | nil => simp at hl
    | cons b y =>
      have ht : x.length = y.length := by simpa using hl
      have h := ih y ht
      have hab : (-((a : Int) - (b : Int))).toNat ≤ b := by omega
      simp only [neg, diff, List.zipWith_cons_cons, List.map_cons, List.sum_cons] at h ⊢
      omega

/-- Translate a labeled tail by the base element. -/
theorem sumAt_translate (x : List Nat) (b : List Int) (a : Int)
    (hl : x.length = b.length) :
    sumAt x (b.map (fun z => z + a)) = sumAt x b + (x.sum : Int) * a := by
  induction x generalizing b with
  | nil => simp [sumAt, dot]
  | cons c x ih =>
    cases b with
    | nil => simp at hl
    | cons z b =>
      have ht : x.length = b.length := by simpa using hl
      have h := ih b ht
      simp only [sumAt, dot, List.map_cons, List.zipWith_cons_cons, List.sum_cons, Int.natCast_add] at h ⊢
      rw [h]
      change (c : Int) * (z + a) + ((List.zipWith Int.mul (List.map (fun n : Nat => (n : Int)) x) b).sum + (x.sum : Int)*a) =
        (c : Int) * z + (List.zipWith Int.mul (List.map (fun n : Nat => (n : Int)) x) b).sum + ((c : Int) + (x.sum : Int))*a
      rw [Int.mul_add, Int.add_mul]
      omega

def actual (a : Int) (b : List Int) : List Int := a :: b.map (fun z => z+a)

theorem sumAt_actual (x0 : Nat) (x : List Nat) (a : Int) (b : List Int)
    (hl : x.length = b.length) :
    sumAt (x0::x) (actual a b) = sumAt x b + ((x0::x).sum : Int)*a := by
  have h := sumAt_translate x b a hl
  simp only [actual, sumAt, dot, List.map_cons, List.zipWith_cons_cons, List.sum_cons, Int.natCast_add] at h ⊢
  rw [h, Int.add_mul]
  change (x0 : Int)*a + ((List.zipWith Int.mul (List.map (fun n : Nat => (n : Int)) x) b).sum + (x.sum : Int)*a) =
    (List.zipWith Int.mul (List.map (fun n : Nat => (n : Int)) x) b).sum + ((x0 : Int)*a+(x.sum : Int)*a)
  omega

/-- Exact mixed-sumset membership in tail coordinates, including r=0 or s=0.
The capacities are separate positive and negative sums, not a single l1 bound. -/
theorem mixed_tail_event (a : Int) (b : List Int) (r s : Nat) (t : Int) :
    (∃ x y : List Nat, x.length = (actual a b).length ∧ y.length = (actual a b).length ∧
       x.sum = r ∧ y.sum = s ∧ sumAt x (actual a b) - sumAt y (actual a b) = t) ↔
    (∃ z : List Int, z.length = b.length ∧ (pos z).sum ≤ r ∧ (neg z).sum ≤ s ∧
       dot z b = t - ((r : Int) - (s : Int))*a) := by
  constructor
  · rintro ⟨x,y,hx,hy,hxr,hys,he⟩
    cases x with
    | nil => simp [actual] at hx
    | cons x0 x =>
      cases y with
      | nil => simp [actual] at hy
      | cons y0 y =>
        have hxl : x.length = b.length := by simpa [actual] using hx
        have hyl : y.length = b.length := by simpa [actual] using hy
        have hxy := hxl.trans hyl.symm
        have hzp := weight_bound x y hxy
        have hzn := neg_weight_bound x y hxy
        have hr : x.sum ≤ r := by simp only [List.sum_cons] at hxr; omega
        have hs : y.sum ≤ s := by simp only [List.sum_cons] at hys; omega
        have hzl : (diff x y).length = b.length := by simp [diff,List.length_zipWith,hxl,hyl]
        rw [sumAt_actual x0 x a b hxl, sumAt_actual y0 y a b hyl, hxr, hys] at he
        refine ⟨diff x y,hzl,Nat.le_trans hzp hr,Nat.le_trans hzn hs,?_⟩
        rw [dot_diff x y b hxy, Int.sub_mul]
        omega
  · rintro ⟨z,hzl,hzp,hzn,hz⟩
    let x := pos z
    let y := neg z
    let x0 := r - x.sum
    let y0 := s - y.sum
    have hxl : x.length = b.length := by simpa [x,pos] using hzl
    have hyl : y.length = b.length := by simpa [y,neg] using hzl
    have hxr : (x0::x).sum = r := by simp [x0,x,List.sum_cons]; omega
    have hys : (y0::y).sum = s := by simp [y0,y,List.sum_cons]; omega
    have hxy : diff x y = z := split_signed z
    refine ⟨x0::x,y0::y,by simp [actual,hxl],by simp [actual,hyl],hxr,hys,?_⟩
    rw [sumAt_actual x0 x a b hxl, sumAt_actual y0 y a b hyl,hxr,hys]
    have he := dot_diff x y b (hxl.trans hyl.symm)
    rw [hxy,hz,Int.sub_mul] at he
    omega

/-- In the equal-fold case, distinct full compositions are exactly a nonzero
signed tail (the omitted coordinate is forced by the total mass). -/
theorem equal_tail_nonzero_event (a : Int) (b : List Int) (h : Nat) (t : Int) :
    (∃ x y : List Nat, x.length = (actual a b).length ∧ y.length = (actual a b).length ∧
       x.sum = h ∧ y.sum = h ∧ x ≠ y ∧ sumAt x (actual a b) - sumAt y (actual a b) = t) ↔
    (∃ z : List Int, z.length = b.length ∧ (pos z).sum ≤ h ∧ (neg z).sum ≤ h ∧
       (∃ u ∈ z, u ≠ 0) ∧ dot z b = t) := by
  classical
  constructor
  · rintro ⟨x,y,hx,hy,hxr,hys,hne,he⟩
    cases x with
    | nil => simp [actual] at hx
    | cons x0 x =>
      cases y with
      | nil => simp [actual] at hy
      | cons y0 y =>
        have hxl : x.length = b.length := by simpa [actual] using hx
        have hyl : y.length = b.length := by simpa [actual] using hy
        have hxy := hxl.trans hyl.symm
        have hzp := weight_bound x y hxy
        have hzn := neg_weight_bound x y hxy
        have hr : x.sum ≤ h := by simp only [List.sum_cons] at hxr; omega
        have hs : y.sum ≤ h := by simp only [List.sum_cons] at hys; omega
        have hzl : (diff x y).length = b.length := by simp [diff,List.length_zipWith,hxl,hyl]
        have hnon : ∃ u ∈ diff x y, u ≠ 0 := by
          apply Classical.byContradiction
          intro H
          have heq : x = y := (diff_zero_iff x y hxy).mp (by
            intro u hu
            apply Classical.byContradiction
            intro hnu
            exact H ⟨u,hu,hnu⟩)
          subst y
          simp only [List.sum_cons] at hxr hys
          have hh : x0 = y0 := by omega
          exact hne (by rw [hh])
        rw [sumAt_actual x0 x a b hxl,sumAt_actual y0 y a b hyl,hxr,hys] at he
        refine ⟨diff x y,hzl,Nat.le_trans hzp hr,Nat.le_trans hzn hs,hnon,?_⟩
        rw [dot_diff x y b hxy]
        omega
  · rintro ⟨z,hzl,hzp,hzn,hnon,hz⟩
    let x := pos z
    let y := neg z
    let x0 := h - x.sum
    let y0 := h - y.sum
    have hxl : x.length = b.length := by simpa [x,pos] using hzl
    have hyl : y.length = b.length := by simpa [y,neg] using hzl
    have hxr : (x0::x).sum = h := by simp [x0,x,List.sum_cons]; omega
    have hys : (y0::y).sum = h := by simp [y0,y,List.sum_cons]; omega
    have hxy : diff x y = z := split_signed z
    have hne : x0::x ≠ y0::y := by
      intro heq
      have ht : x=y := (List.cons.inj heq).2
      have hh := (diff_zero_iff x y (hxl.trans hyl.symm)).mpr ht
      rw [hxy] at hh
      obtain ⟨u,hu,hu0⟩ := hnon
      exact hu0 (hh u hu)
    refine ⟨x0::x,y0::y,by simp [actual,hxl],by simp [actual,hyl],hxr,hys,hne,?_⟩
    rw [sumAt_actual x0 x a b hxl,sumAt_actual y0 y a b hyl,hxr,hys]
    have he := dot_diff x y b (hxl.trans hyl.symm)
    rw [hxy,hz] at he
    omega

/-- Pivot-first version of the exact affine section: the last coordinate in
geometric notation can be put first without changing the set of sums. -/
theorem pivot_mixed_event (a L : Int) (b : List Int) (r s : Nat) (t : Int) :
    (∃ x y : List Nat, x.length = (actual a (L::b)).length ∧ y.length = (actual a (L::b)).length ∧
       x.sum = r ∧ y.sum = s ∧ sumAt x (actual a (L::b)) - sumAt y (actual a (L::b)) = t) ↔
    (∃ z : List Int, z.length = b.length ∧ ∃ w : Int,
       w.toNat + (pos z).sum ≤ r ∧ (-w).toNat + (neg z).sum ≤ s ∧
       w*L = t - ((r : Int) - (s : Int))*a - dot z b) := by
  rw [mixed_tail_event]
  constructor
  · rintro ⟨z,hzl,hzp,hzn,hz⟩
    cases z with
    | nil => simp at hzl
    | cons w z =>
      have hl : z.length = b.length := by simpa using hzl
      simp only [pos, neg, List.map_cons, List.sum_cons] at hzp hzn
      simp only [dot, List.zipWith_cons_cons, List.sum_cons] at hz
      exact ⟨z,hl,w,hzp,hzn,by change w*L = t - ((r:Int)-(s:Int))*a - dot z b; unfold dot; change w*L + _ = _ at hz; omega⟩
  · rintro ⟨z,hl,w,hp,hn,he⟩
    refine ⟨w::z,by simp [hl],by simpa [pos,List.sum_cons] using hp,by simpa [neg,List.sum_cons] using hn,?_⟩
    simp only [dot,List.zipWith_cons_cons,List.sum_cons]
    unfold dot at he
    change w*L + _ = _
    omega

/-- Removing the capacity bounds, the unique possible pivot coordinate exists
exactly for the corresponding congruence. -/
theorem pivot_congruence (L T : Int) (b z : List Int) :
    (∃ w : Int, w*L = T - dot z b) ↔ L ∣ T - dot z b := by
  constructor
  · rintro ⟨w,h⟩
    exact ⟨w,by rw [← h,Int.mul_comm]⟩
  · rintro ⟨w,h⟩
    exact ⟨w,by rw [h,Int.mul_comm]⟩

theorem pivot_unique (L w v : Int) (hL : L ≠ 0) (h : w*L = v*L) : w=v := by
  have hz : (w-v)*L=0 := by rw [Int.sub_mul,h,Int.sub_self]
  rcases Int.mul_eq_zero.mp hz with he|he
  · omega
  · exact False.elim (hL he)

/-- Tail vector minus an integer multiple of a unit-residue vector. -/
def submul (z c : List Int) (t : Int) := List.zipWith (fun x y => x-t*y) z c

theorem dot_submul (z c b : List Int) (t : Int) (hl : z.length = c.length) :
    dot (submul z c t) b = dot z b - t*dot c b := by
  induction z generalizing c b with
  | nil =>
    cases c with
    | nil => simp [dot,submul]
    | cons c cs => simp at hl
  | cons z zs ih =>
    cases c with
    | nil => simp at hl
    | cons c cs =>
      have ht : zs.length = cs.length := by simpa using hl
      cases b with
      | nil => simp [dot,submul]
      | cons b bs =>
        have h := ih cs bs ht
        simp only [submul,dot,List.zipWith_cons_cons,List.sum_cons] at h ⊢
        rw [h]
        change (z-t*c)*b + ((List.zipWith Int.mul zs bs).sum - t*(List.zipWith Int.mul cs bs).sum) =
          z*b + (List.zipWith Int.mul zs bs).sum - t*(c*b+(List.zipWith Int.mul cs bs).sum)
        rw [Int.sub_mul, Int.mul_assoc, Int.mul_add]
        omega

/-- The affine fiber is precisely the congruence-kernel coset T*c+Lambda.
A unit-residue vector c is enough; existence follows from primitivity. -/
theorem affine_coset (L T : Int) (z c b : List Int) (hl : z.length = c.length)
    (hc : L ∣ dot c b - 1) :
    (L ∣ T-dot z b) ↔ (L ∣ dot (submul z c T) b) := by
  rw [dot_submul z c b T hl]
  obtain ⟨u,hu⟩ := hc
  have he : T*dot c b = T + L*(T*u) := by
    have h : dot c b = 1+L*u := by omega
    rw [h,Int.mul_add,Int.mul_one,← Int.mul_assoc T L u,Int.mul_comm T L,Int.mul_assoc]
  rw [he]
  constructor
  · rintro ⟨v,hv⟩
    refine ⟨-v-T*u,?_⟩
    rw [Int.mul_sub,Int.mul_neg]
    omega
  · rintro ⟨v,hv⟩
    refine ⟨-v-T*u,?_⟩
    rw [Int.mul_sub,Int.mul_neg]
    omega

/-- A fixed prefix produces a single inclusive integer interval of pivot
coordinates. This is the basis of the exact residue-interval union algorithm. -/
theorem pivot_interval (w : Int) (P N r s : Nat) :
    (w.toNat + P ≤ r ∧ (-w).toNat + N ≤ s) ↔
    (P ≤ r ∧ N ≤ s ∧ -((s : Int) - (N : Int)) ≤ w ∧
       w ≤ (r : Int) - (P : Int)) := by
  omega

/-- Scaling all gaps by a common gcd scales the signed dot product. -/
theorem dot_scale_gaps (z b : List Int) (d : Int) :
    dot z (b.map (fun v => d*v)) = d*dot z b := by
  induction z generalizing b with
  | nil => simp [dot]
  | cons u z ih =>
    cases b with
    | nil => simp [dot]
    | cons v b =>
      have h := ih b
      simp only [dot,List.map_cons,List.zipWith_cons_cons,List.sum_cons] at h ⊢
      rw [h]
      change u*(d*v)+d*(List.zipWith Int.mul z b).sum = d*(u*v+(List.zipWith Int.mul z b).sum)
      rw [Int.mul_add,← Int.mul_assoc u d v,Int.mul_comm u d,Int.mul_assoc]

/-- A block of L consecutive integer labels contains all residue classes;
this elementary identity avoids an assumption of random independent residues. -/
theorem residue_block (L j r : Int) (hL : 0 < L) (hr : 0 ≤ r ∧ r < L) :
    (j*L+r)%L = r := by
  rw [Int.add_emod,Int.mul_emod,Int.emod_self,Int.mul_zero,Int.zero_emod,Int.zero_add,
    Int.emod_emod,Int.emod_eq_of_lt hr.1 hr.2]

#print axioms neg_weight_bound
#print axioms sumAt_translate
#print axioms mixed_tail_event
#print axioms equal_tail_nonzero_event
#print axioms pivot_mixed_event
#print axioms pivot_congruence
#print axioms pivot_unique
#print axioms dot_submul
#print axioms affine_coset
#print axioms pivot_interval
#print axioms dot_scale_gaps
#print axioms residue_block
end AwanCritical90
