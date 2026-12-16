import LocalPeeling15

namespace BiasedPeeling15
open LocalPeeling15
attribute [-simp] List.contains_eq_mem
set_option linter.unusedSimpArgs false

def RowMaxColAvg (M : Matrix) (A B : List Nat) (T S : Nat) : Prop :=
  ∃ rs : List Rect, Valid M A B rs ∧
    (∀ x, rowLoad rs x ≤ T) ∧
    (B.map (colLoad rs)).sum ≤ S * B.length

def RowAvgColAvg (M : Matrix) (A B : List Nat) (T S : Nat) : Prop :=
  ∃ rs : List Rect, Valid M A B rs ∧
    (A.map (rowLoad rs)).sum ≤ T * A.length ∧
    (B.map (colLoad rs)).sum ≤ S * B.length

theorem sum_bound (A : List Nat) (f : Nat → Nat) (T : Nat) (h : ∀ x, f x ≤ T) :
    (A.map f).sum ≤ T * A.length := by
  induction A with
  | nil => simp
  | cons a A ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ]
    have := h a
    omega

theorem sum_mono (A : List Nat) (f g : Nat → Nat) (h : ∀ x, f x ≤ g x) :
    (A.map f).sum ≤ (A.map g).sum := by
  induction A with
  | nil => simp
  | cons a A ih =>
    simp only [List.map_cons, List.sum_cons]
    have := h a
    omega

theorem sum_add (A : List Nat) (f g : Nat → Nat) :
    (A.map (fun x => f x + g x)).sum = (A.map f).sum + (A.map g).sum := by
  induction A with
  | nil => simp
  | cons a A ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem rowMaxColAvg_weaken {M : Matrix} {A B : List Nat} {T S T' S' : Nat}
    (h : RowMaxColAvg M A B T S) (ht : T ≤ T') (hs : S ≤ S') :
    RowMaxColAvg M A B T' S' := by
  obtain ⟨rs,hv,hr,hc⟩ := h
  exact ⟨rs,hv,fun x => Nat.le_trans (hr x) ht,
    Nat.le_trans hc (Nat.mul_le_mul_right _ hs)⟩

theorem part_implies_rowmax_colavg {M : Matrix} {A B : List Nat} {T : Nat}
    (h : HasPart M A B T) : RowMaxColAvg M A B T T := by
  obtain ⟨rs,hv,hb⟩ := h
  exact ⟨rs,hv,hb.1,sum_bound _ _ _ hb.2⟩

theorem good_rows {M : Matrix} {A B : List Nat} {rs : List Rect} {T S : Nat}
    (hv : Valid M A B rs) (hs : (B.map (colLoad rs)).sum ≤ S * B.length) :
    RowMaxColAvg M (good A (rowLoad rs) T) B T S := by
  refine ⟨restrictPart (good A (rowLoad rs) T) B rs,valid_restrict hv ?_ (fun _ h => h), ?_, ?_⟩
  · intro x hx
    rw [contains_good] at hx
    exact (Bool.and_eq_true_iff.mp hx).1
  · intro x
    rw [row_restrict]
    cases hx : (good A (rowLoad rs) T).contains x with
    | false => simp
    | true =>
      simp only [Bool.true_eq, ite_true]
      rw [contains_good] at hx
      exact of_decide_eq_true (Bool.and_eq_true_iff.mp hx).2
  · apply Nat.le_trans (sum_mono _ _ (colLoad rs) ?_) hs
    intro y
    rw [col_restrict]
    split <;> omega

theorem half_bad (A : List Nat) (f : Nat → Nat) (T : Nat) (ht : 0 < T)
    (hs : (A.map f).sum ≤ T * A.length) :
    2 * (bad A f (2*T)).length ≤ A.length := by
  have hz := Nat.le_trans (markov_list A f (2*T)) hs
  apply Nat.le_of_mul_le_mul_right (c := T) _ ht
  simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hz

theorem merge_rows {M : Matrix} {A B : List Nat} {f : Nat → Nat} {T L S U : Nat}
    (hg : RowMaxColAvg M (good A f T) B L S)
    (hb : RowMaxColAvg M (bad A f T) B L U) :
    RowMaxColAvg M A B L (S+U) := by
  obtain ⟨rg,vg,lg,sg⟩ := hg
  obtain ⟨rb,vb,lb,sb⟩ := hb
  refine ⟨rg++rb, ⟨?_,?_,?_⟩, ?_, ?_⟩
  · intro x y
    simp only [pairCount, List.countP_append]
    change pairCount rg x y + pairCount rb x y = _
    rw [vg.1,vb.1,contains_good,contains_bad]
    cases hx : A.contains x <;> cases hy : B.contains y <;>
      by_cases hf : f x ≤ T <;> simp [hx,hy,hf,Nat.not_lt_of_ge,Nat.lt_of_not_ge,Nat.not_le]
  · intro x hx
    have hg' : (good A f T).contains x = false := by simp [contains_good,hx]
    have hb' : (bad A f T).contains x = false := by simp [contains_bad,hx]
    simp only [rowLoad, List.countP_append]
    change rowLoad rg x + rowLoad rb x = 0
    rw [vg.2.1 x hg',vb.2.1 x hb']
  · intro y hy
    simp only [colLoad,List.countP_append]
    change colLoad rg y + colLoad rb y = 0
    rw [vg.2.2 y hy,vb.2.2 y hy]
  · intro x
    simp only [rowLoad,List.countP_append]
    change rowLoad rg x + rowLoad rb x ≤ L
    by_cases hf : f x ≤ T
    · have h : (bad A f T).contains x = false := by simp [contains_bad,Nat.not_lt_of_ge hf]
      rw [vb.2.1 x h,Nat.add_zero]
      exact lg x
    · have h : (good A f T).contains x = false := by simp [contains_good,hf]
      rw [vg.2.1 x h,Nat.zero_add]
      exact lb x
  · have he : colLoad (rg++rb) = fun y => colLoad rg y + colLoad rb y := by
      funext y
      simp [colLoad,List.countP_append]
    rw [he,sum_add,Nat.add_mul]
    omega

-- A macro-stage peels only the larger shore, retaining all smaller labels.
-- h bounds the number of large-shore halvings before the balanced terminal.
theorem macro_peel {M : Matrix} {B : List Nat} {T S : Nat} (ht : 0 < T)
    (oracle : ∀ A : List Nat, B.length < A.length → RowAvgColAvg M A B T S)
    (terminal : ∀ A : List Nat, A.length ≤ B.length → HasPart M A B T) :
    ∀ (h : Nat) (A : List Nat), A.length ≤ 2^h * B.length →
      RowMaxColAvg M A B (2*T) (h*S+T) := by
  intro h
  induction h with
  | zero =>
    intro A ha
    simp at ha
    have hp := part_implies_rowmax_colavg (terminal A ha)
    apply rowMaxColAvg_weaken hp <;> omega
  | succ h ih =>
    intro A ha
    by_cases hbal : A.length ≤ B.length
    · have hp := part_implies_rowmax_colavg (terminal A hbal)
      apply rowMaxColAvg_weaken hp <;> omega
    obtain ⟨rs,hv,hr,hc⟩ := oracle A (Nat.lt_of_not_ge hbal)
    let badA := bad A (rowLoad rs) (2*T)
    have hb : 2*badA.length ≤ A.length := half_bad A _ T ht hr
    have hprod : 2*badA.length ≤ 2*(2^h*B.length) := by
      exact Nat.le_trans hb (by simpa [Nat.pow_succ,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using ha)
    have hchild : badA.length ≤ 2^h*B.length := by omega
    have hgood := good_rows (T:=2*T) hv hc
    have hbad := ih badA hchild
    have hh := merge_rows hgood hbad
    simpa [Nat.succ_mul,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hh

-- A second peeling acts only on the small shore; the macro oracle already caps rows.
theorem good_cols {M : Matrix} {A B : List Nat} {rs : List Rect} {R T : Nat}
    (hv : Valid M A B rs) (hr : ∀ x, rowLoad rs x ≤ R) :
    ∃ qs, Valid M A (good B (colLoad rs) T) qs ∧
      (∀ x, rowLoad qs x ≤ R) ∧ (∀ y, colLoad qs y ≤ T) := by
  refine ⟨restrictPart A (good B (colLoad rs) T) rs, valid_restrict hv (fun _ h => h) ?_, ?_, ?_⟩
  · intro y hy
    rw [contains_good] at hy
    exact (Bool.and_eq_true_iff.mp hy).1
  · intro x
    rw [row_restrict]
    split
    · exact hr x
    · omega
  · intro y
    rw [col_restrict]
    cases hy : (good B (colLoad rs) T).contains y with
    | false => simp
    | true =>
      simp only [Bool.true_eq,ite_true]
      rw [contains_good] at hy
      exact of_decide_eq_true (Bool.and_eq_true_iff.mp hy).2

theorem merge_cols {M : Matrix} {A B : List Nat} {f : Nat → Nat} {T R L : Nat}
    (hg : ∃ rs, Valid M A (good B f T) rs ∧ (∀ x, rowLoad rs x ≤ R) ∧ (∀ y, colLoad rs y ≤ T))
    (hb : HasPart M A (bad B f T) L) :
    HasPart M A B (max (R+L) (max T L)) := by
  obtain ⟨rg,vg,lg,sg⟩ := hg
  obtain ⟨rb,vb,lb⟩ := hb
  refine ⟨rg++rb,⟨?_,?_,?_⟩,⟨?_,?_⟩⟩
  · intro x y
    simp only [pairCount,List.countP_append]
    change pairCount rg x y + pairCount rb x y = _
    rw [vg.1,vb.1,contains_good,contains_bad]
    cases hx : A.contains x <;> cases hy : B.contains y <;>
      by_cases hf : f y ≤ T <;> simp [hx,hy,hf,Nat.not_lt_of_ge,Nat.lt_of_not_ge,Nat.not_le]
  · intro x hx
    simp only [rowLoad,List.countP_append]
    change rowLoad rg x + rowLoad rb x = 0
    rw [vg.2.1 x hx,vb.2.1 x hx]
  · intro y hy
    have hg' : (good B f T).contains y = false := by simp [contains_good,hy]
    have hb' : (bad B f T).contains y = false := by simp [contains_bad,hy]
    simp only [colLoad,List.countP_append]
    change colLoad rg y + colLoad rb y = 0
    rw [vg.2.2 y hg',vb.2.2 y hb']
  · intro x
    simp only [rowLoad,List.countP_append]
    change rowLoad rg x + rowLoad rb x ≤ _
    have := lg x
    have := lb.1 x
    omega
  · intro y
    simp only [colLoad,List.countP_append]
    change colLoad rg y + colLoad rb y ≤ _
    by_cases hf : f y ≤ T
    · have h : (bad B f T).contains y = false := by simp [contains_bad,Nat.not_lt_of_ge hf]
      rw [vb.2.2 y h]
      have := sg y
      omega
    · have h : (good B f T).contains y = false := by simp [contains_good,hf]
      rw [vg.2.2 y h]
      have := lb.2 y
      omega

-- mu can be q*(1+ceil(log_2(p/q))) or another integer measure.
-- A 64-fold cardinality shrink must reduce mu at least eightfold.
def MeasureShrinks (mu : List Nat → Nat) : Prop :=
  (∀ B, B.length ≤ mu B) ∧
  ∀ B B' : List Nat, 64*B'.length ≤ B.length → 8*mu B' ≤ mu B

theorem small_peel {M : Matrix} {A : List Nat} {C : Nat} (hc : 0 < C)
    (mu : List Nat → Nat) (hm : MeasureShrinks mu)
    (oracle : ∀ (B : List Nat) (h : Nat), mu B ≤ 8^h →
      RowMaxColAvg M A B (C*2^h) (C*2^h)) :
    ∀ (h : Nat) (B : List Nat), mu B ≤ 8^h →
      HasPart M A B (128*(C*2^h)) := by
  intro h
  induction h with
  | zero =>
    intro B hB
    obtain ⟨rs,hv,hr,hs⟩ := oracle B 0 hB
    have hb : B.length ≤ 1 := Nat.le_trans (hm.1 B) hB
    refine ⟨rs,hv,⟨?_,?_⟩⟩
    · intro x
      have := hr x
      omega
    · intro y
      cases hy : B.contains y
      · rw [hv.2.2 y hy]; omega
      · have ht := sum_ge_of_mem B (colLoad rs) y (List.contains_iff_mem.mp hy)
        have hle := Nat.mul_le_mul_left (C*2^0) hb
        simp at hle hs ⊢
        omega
  | succ h ih =>
    intro B hB
    obtain ⟨rs,hv,hr,hs⟩ := oracle B (h+1) hB
    let R := C*2^(h+1)
    let T := 64*R
    let bg := good B (colLoad rs) T
    let bb := bad B (colLoad rs) T
    have hp : 0 < R := Nat.mul_pos hc (Nat.pow_pos (by decide))
    have hmark := Nat.le_trans (markov_list B (colLoad rs) T) hs
    have hbb : 64*bb.length ≤ B.length := by
      apply Nat.le_of_mul_le_mul_right (c:=R) _ hp
      simpa [T,R,bb,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hmark
    have hmu := hm.2 B bb hbb
    have hchild : mu bb ≤ 8^h := by
      have hz : 8*mu bb ≤ 8*8^h := Nat.le_trans hmu (by simpa [Nat.pow_succ,Nat.mul_comm] using hB)
      omega
    have hgood := good_cols (R:=R) (T:=T) hv hr
    have hbad := ih bb hchild
    apply bound_weaken (merge_cols hgood hbad)
    dsimp [R,T]
    rw [Nat.pow_succ,← Nat.mul_assoc C]
    omega

-- A concrete dyadic aspect measure, avoiding real logarithms.
def aspectMass (p q : Nat) : Nat := q * (2 + (p/q).log2)

theorem power_linear (k : Nat) : 8*(6+k+2) ≤ 2^(6+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 6+(k+1)=6+k+1 by omega, Nat.pow_succ]
    omega

theorem scale_inequality (j l : Nat) (hj : 6 ≤ j) (hl : 1 ≤ l) :
    8*(l+j+1) ≤ 2^j*l := by
  have hlin : 8*(j+2) ≤ 2^j := by
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hj
    rw [hk]
    exact power_linear k
  have hs : l+j+1 ≤ l*(j+2) := by
    have h := Nat.mul_le_mul_right (j+1) hl
    rw [show j+2=(j+1)+1 by omega, Nat.mul_add, Nat.mul_one]
    simp at h
    omega
  calc
    8*(l+j+1) ≤ 8*(l*(j+2)) := Nat.mul_le_mul_left _ hs
    _ = (8*(j+2))*l := by ac_rfl
    _ ≤ 2^j*l := Nat.mul_le_mul_right _ hlin

theorem aspect_shrinks (p q q' : Nat) (hh : 64*q' ≤ q) :
    8*aspectMass p q' ≤ aspectMass p q := by
  by_cases he : q'=0
  · simp [he,aspectMass]
  have hq' : 0 < q' := Nat.pos_of_ne_zero he
  have hq : 0 < q := by omega
  have hd : 64 ≤ q/q' := (Nat.le_div_iff_mul_le hq').2 hh
  have hdne : q/q' ≠ 0 := by omega
  let j := (q/q').log2
  let k := (p/q).log2
  let l := 2+k
  have hj : 6 ≤ j := (Nat.le_log2 hdne).2 (by simpa using hd)
  have hlow : 2^j*q' ≤ q := (Nat.le_div_iff_mul_le hq').1 (Nat.log2_self_le hdne)
  have hhigh : q < 2^(j+1)*q' := (Nat.div_lt_iff_lt_mul hq').1 Nat.lt_log2_self
  have hp : p < 2^(k+1)*q := (Nat.div_lt_iff_lt_mul hq).1 Nat.lt_log2_self
  have ht : p < 2^(k+j+2)*q' := by
    have hz : 2^(k+1)*q < 2^(k+1)*(2^(j+1)*q') := Nat.mul_lt_mul_of_pos_left hhigh (Nat.pow_pos (by decide : 0 < (2:Nat)))
    have heq : 2^(k+1)*(2^(j+1)*q') = 2^(k+j+2)*q' := by
      rw [← Nat.mul_assoc,← Nat.pow_add]
      congr 2
      omega
    rw [heq] at hz
    exact Nat.lt_trans hp hz
  have hdiv : p/q' < 2^(k+j+2) := (Nat.div_lt_iff_lt_mul hq').2 ht
  have hlog : (p/q').log2 < k+j+2 := by
    by_cases hn : p/q'=0
    · simp [hn]
    · exact (Nat.log2_lt hn).2 hdiv
  have hl : 1 ≤ l := by dsimp [l]; omega
  have hcomp : 2+(p/q').log2 ≤ l+j+1 := by dsimp [l]; omega
  calc
    8*aspectMass p q' = q'*(8*(2+(p/q').log2)) := by unfold aspectMass; ac_rfl
    _ ≤ q'*(8*(l+j+1)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hcomp)
    _ ≤ q'*(2^j*l) := Nat.mul_le_mul_left _ (scale_inequality j l hj hl)
    _ = (2^j*q')*l := by ac_rfl
    _ ≤ q*l := Nat.mul_le_mul_right _ hlow
    _ = aspectMass p q := rfl

theorem aspect_measure (p : Nat) : MeasureShrinks (fun B => aspectMass p B.length) := by
  constructor
  · intro B
    unfold aspectMass
    have h : 1 ≤ 2+(p/B.length).log2 := by omega
    simpa using Nat.mul_le_mul_left B.length h
  · intro B B' h
    exact aspect_shrinks p B.length B'.length h

theorem aspect_local_partition {M : Matrix} {A : List Nat} {C : Nat} (hc : 0 < C)
    (oracle : ∀ (B : List Nat) (h : Nat), aspectMass A.length B.length ≤ 8^h →
      RowMaxColAvg M A B (C*2^h) (C*2^h)) :
    ∀ (h : Nat) (B : List Nat), aspectMass A.length B.length ≤ 8^h →
      HasPart M A B (128*(C*2^h)) :=
  small_peel hc (fun B => aspectMass A.length B.length) (aspect_measure A.length) oracle

#print axioms aspect_local_partition

#print axioms aspect_shrinks
#print axioms aspect_measure

#print axioms macro_peel
#print axioms small_peel
#print axioms merge_rows
#print axioms merge_cols

end BiasedPeeling15
