import Std

namespace MeteredSaturated

def park (q : List Nat) : Nat → Option Nat
  | 0 => if 0 ∈ q then none else some 0
  | p+1 => if p+1 ∈ q then park q p else some (p+1)

def project (L : Nat) (q : List Nat) : List Nat := q.map (fun x => min x L)

def next (t : Nat) (q : List Nat) (y : Nat) : List Nat :=
  (if q.length < t then q else q.drop 1) ++ [y]

theorem mem_project (L p : Nat) (q : List Nat) (hp : p < L) :
    p ∈ project L q ↔ p ∈ q := by
  simp only [project, List.mem_map]
  constructor
  · rintro ⟨x, hx, e⟩
    have ex : x = p := by omega
    simpa [ex] using hx
  · intro hm
    exact ⟨p, hm, Nat.min_eq_left (Nat.le_of_lt hp)⟩

theorem park_project (q : List Nat) (L p : Nat) (hp : p < L) :
    park (project L q) p = park q p := by
  induction p with
  | zero => simp [park, mem_project L 0 q hp]
  | succ p ih =>
    simp only [park, mem_project L (p+1) q hp]
    rw [ih (by omega)]

theorem park_some_le (q : List Nat) (p y : Nat) (h : park q p = some y) : y ≤ p := by
  induction p with
  | zero => simp [park] at h; omega
  | succ p ih =>
    simp only [park] at h
    split at h
    · exact Nat.le_trans (ih h) (Nat.le_succ p)
    · have : p+1 = y := Option.some.inj h
      omega

theorem park_some_free (q : List Nat) (p y : Nat) (h : park q p = some y) : y ∉ q := by
  induction p with
  | zero => simp only [park] at h; split at h <;> simp_all
  | succ p ih =>
    simp only [park] at h
    split at h
    · exact ih h
    · simpa [← Option.some.inj h] using ‹p+1 ∉ q›

theorem project_next (t L : Nat) (q : List Nat) (y : Nat) :
    project L (next t q y) = next t (project L q) (min y L) := by
  simp only [project, next, List.length_map, List.map_append, List.map_cons, List.map_nil]
  split <;> simp

def isOutside (L : Nat) (o : Option Nat) : Bool :=
  match o with
  | none => false
  | some y => decide (L ≤ y)

theorem outside_or_spill (q : List Nat) (L : Nat) (hL : 0 < L) (j : Nat) :
    isOutside L (park q (L+j)) = false → park q (L+j) = park q (L-1) := by
  induction j with
  | zero =>
    rw [Nat.add_zero]
    have e : L - 1 + 1 = L := by omega
    have he : park q L = (if L ∈ q then park q (L-1) else some L) := by
      conv => lhs; rw [← e, park]
      simp only [e]
    rw [he]
    by_cases hm : L ∈ q <;> simp [hm, isOutside]
  | succ j ih =>
    rw [Nat.add_succ, park]
    by_cases hm : L+j+1 ∈ q
    · simp [hm]; exact ih
    · simp [hm, isOutside, show L ≤ L+j+1 by omega]

theorem notOutside_mem (q : List Nat) (L x : Nat) (hx : L ≤ x)
    (h : isOutside L (park q x) = false) : x ∈ q := by
  by_cases hn : x ∈ q
  · exact hn
  exfalso
  cases x with
  | zero => simp [park, hn, isOutside] at h; omega
  | succ x => simp [park, hn, isOutside, hx] at h

theorem outside_occupied_spill (q : List Nat) (L j : Nat)
    (hall : ∀ x, L ≤ x → x ≤ L+j → x ∈ q) (hL : 0 < L) :
    isOutside L (park q (L+j)) = false := by
  induction j with
  | zero =>
    have e : L-1+1 = L := by omega
    have he : park q L = park q (L-1) := by
      conv => lhs; rw [← e, park]
      simp only [e, hall L (by omega) (by omega), ite_true]
    rw [Nat.add_zero, he]
    cases hp : park q (L-1) with
    | none => rfl
    | some y => have hy := park_some_le q (L-1) y hp; simp [isOutside]; omega
  | succ j ih =>
    rw [Nat.add_succ, park, ite_eq_left (hall (L+j+1) (by omega) (by omega))]
    exact ih (fun x hx hxx => hall x hx (by omega))

def outsideList (L d : Nat) := List.range' L d

def outsideActive (L : Nat) (q : List Nat) := q.filter (fun x => decide (L ≤ x))

def spillCount (q : List Nat) (L d : Nat) :=
    (outsideList L d).countP (fun x => !isOutside L (park q x))

theorem outsideActive_subset (q : List Nat) (L d : Nat)
    (hq : ∀ x ∈ q, x < L+d) : outsideActive L q ⊆ outsideList L d := by
  intro x hx
  simp [outsideActive, List.mem_filter] at hx
  exact List.mem_range'_1.mpr ⟨hx.2, hq x hx.1⟩

theorem outside_capacity (q : List Nat) (L d : Nat) (hn : q.Nodup)
    (hq : ∀ x ∈ q, x < L+d) : (outsideActive L q).length ≤ d := by
  have hn' : (outsideActive L q).Nodup := List.Nodup.sublist List.filter_sublist hn
  simpa [outsideList] using hn'.length_le_of_subset (outsideActive_subset q L d hq)

theorem spill_le (q : List Nat) (L d : Nat) : spillCount q L d ≤ (outsideActive L q).length := by
  rw [spillCount, List.countP_eq_length_filter]
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist (List.nodup_range' (s:=L) (n:=d)))
  intro x hx
  simp [List.mem_filter] at hx
  have hm := notOutside_mem q L x hx.1.1 hx.2
  simp [outsideActive, List.mem_filter, hm, hx.1.1]

theorem full_outside_mem (q : List Nat) (L d : Nat) (hn : q.Nodup)
    (hq : ∀ x ∈ q, x < L+d) (hfull : (outsideActive L q).length = d) :
    ∀ x ∈ outsideList L d, x ∈ q := by
  intro x hx
  by_cases hm : x ∈ q
  · exact hm
  exfalso
  have hs : outsideActive L q ⊆ (outsideList L d).filter (· != x) := by
    intro y hy
    have hsub := outsideActive_subset q L d hq hy
    have hyq := (List.mem_filter.mp hy).1
    have hne : y ≠ x := by intro e; exact hm (e ▸ hyq)
    simp [List.mem_filter, hsub, hne]
  have hn' : (outsideActive L q).Nodup := List.Nodup.sublist List.filter_sublist hn
  have hlen := hn'.length_le_of_subset hs
  have hle := List.countP_le_length (l:=outsideList L d) (p:=(· != x))
  have hlt : (outsideList L d).countP (· != x) < (outsideList L d).length := by
    apply Nat.lt_of_le_of_ne hle
    intro e
    have hh := (List.countP_eq_length.mp e) x hx
    simp at hh
  rw [List.countP_eq_length_filter] at hlt
  simp [outsideList] at hlt
  simp [outsideList] at hlen
  omega

theorem full_spill (q : List Nat) (L d : Nat) (hL : 0<L) (hn : q.Nodup)
    (hq : ∀ x ∈ q, x < L+d) (hfull : (outsideActive L q).length = d) :
    spillCount q L d = d := by
  have hmem := full_outside_mem q L d hn hq hfull
  unfold spillCount
  have hd : (outsideList L d).length = d := by simp [outsideList]
  refine Eq.trans ?_ hd
  apply List.countP_eq_length.mpr
  intro x hx
  have hx' := List.mem_range'_1.mp hx
  have e : x = L+(x-L) := by omega
  have he := outside_occupied_spill q L (x-L) (fun y hy hy' => hmem y (List.mem_range'_1.mpr ⟨hy,by omega⟩)) hL
  rw [← e] at he
  simp [he]

theorem outsideCount_project (q : List Nat) (L : Nat) :
    ((project L q).filter (fun x => x == L)).length = (outsideActive L q).length := by
  induction q with
  | nil => rfl
  | cons x q ih =>
    by_cases h : L ≤ x
    · simp [project, outsideActive, Nat.min_eq_right h, h] at ih ⊢
      exact ih
    · have hlt : x < L := by omega
      have hne : x ≠ L := by omega
      simp [project, outsideActive, Nat.min_eq_left (by omega : x ≤ L), hne, h] at ih ⊢
      exact ih

def projectedScore (f : List Nat → Int) (t : Nat) (q : List Nat) : Option Nat → Int
  | none => 0
  | some y => f (next t q y)

def actualScore (f : List Nat → Int) (t L : Nat) (q : List Nat) : Option Nat → Int
  | none => 0
  | some y => f (project L (next t q y))

theorem score_visible (f : List Nat → Int) (t L : Nat) (q : List Nat) (p : Nat) (hp : p<L) :
    actualScore f t L q (park q p) = projectedScore f t (project L q) (park (project L q) p) := by
  rw [park_project q L p hp]
  cases he : park q p with
  | none => rfl
  | some y =>
    have hy := park_some_le q p y he
    simp [actualScore, projectedScore, project_next, Nat.min_eq_left (by omega : y ≤ L)]

theorem score_outside (f : List Nat → Int) (t L : Nat) (q : List Nat) (p : Nat)
    (hp : L≤p) (hL : 0<L) :
    actualScore f t L q (park q p) =
      if isOutside L (park q p) then f (next t (project L q) L)
      else projectedScore f t (project L q) (park (project L q) (L-1)) := by
  cases h : isOutside L (park q p) with
  | false =>
    have e : p = L+(p-L) := by omega
    have h' := outside_or_spill q L hL (p-L)
    rw [← e] at h'
    simp only [Bool.false_eq_true, ite_false]
    rw [h' h]
    exact score_visible f t L q (L-1) (by omega)
  | true =>
    cases he : park q p with
    | none => simp [he, isOutside] at h
    | some y =>
      have hy : L≤y := by simpa [he,isOutside] using h
      simp [actualScore, project_next, Nat.min_eq_right hy]

theorem sum_if_count (l : List Nat) (p : Nat → Bool) (x y : Int) :
    (l.map (fun z => if p z then x else y)).sum =
      (l.length : Int)*y + (l.countP p : Int)*(x-y) := by
  induction l with
  | nil => simp
  | cons z zs ih =>
    cases h : p z <;> simp [h, ih, Int.add_mul] <;> omega

def correction (d c : Nat) (delta : Int) : Int :=
    if c=d then (c:Int)*delta else (c:Int)*min 0 delta

theorem correction_le (d c k : Nat) (delta : Int) (hk : k≤c) (hfull : c=d → k=d) :
    correction d c delta ≤ (k:Int)*delta := by
  by_cases hc : c=d
  · have e := hfull hc
    simp [correction, hc, e]
  · simp only [correction, hc, ite_false]
    by_cases hd : delta ≤ 0
    · rw [Int.min_eq_right hd]
      exact Int.mul_le_mul_of_nonpos_right (by omega) hd
    · rw [Int.min_eq_left (by omega : 0≤delta), Int.mul_zero]
      exact Int.mul_nonneg (by omega) (by omega)

def robust (f : List Nat → Int) (t L d : Nat) (q : List Nat) : Int :=
    let c := (q.filter (fun x => x == L)).length
    let w := f (next t q L)
    let v := projectedScore f t q (park q (L-1))
    ((List.range L).map (fun p => projectedScore f t q (park q p))).sum + (d:Int)*w + correction d c (v-w)

def T (t n : Nat) (f : List Nat → Int) (q : List Nat) : Int :=
    ((List.range n).map (fun p => projectedScore f t q (park q p))).sum

theorem robust_le_actual (f : List Nat → Int) (t L d : Nat) (q : List Nat)
    (hL : 0<L) (hn : q.Nodup) (hq : ∀ x ∈ q, x < L+d) :
    robust f t L d (project L q) ≤ T t (L+d) (fun Q => f (project L Q)) q := by
  let w := f (next t (project L q) L)
  let v := projectedScore f t (project L q) (park (project L q) (L-1))
  let c := (outsideActive L q).length
  let k := spillCount q L d
  let B := ((List.range L).map (fun p => projectedScore f t (project L q) (park (project L q) p))).sum
  have hvis : ((List.range L).map (fun p => actualScore f t L q (park q p))).sum = B := by
    congr 1
    apply List.map_congr_left
    intro p hp
    exact score_visible f t L q p (List.mem_range.mp hp)
  have hout : ((outsideList L d).map (fun p => actualScore f t L q (park q p))).sum = (d:Int)*w + (k:Int)*(v-w) := by
    have he : (outsideList L d).map (fun p => actualScore f t L q (park q p)) =
        (outsideList L d).map (fun p => if !isOutside L (park q p) then v else w) := by
      apply List.map_congr_left
      intro p hp
      have hp' := (List.mem_range'_1.mp hp).1
      rw [score_outside f t L q p hp' hL]
      cases isOutside L (park q p) <;> rfl
    rw [he, sum_if_count]
    simp [outsideList, k, spillCount]
  have hT : T t (L+d) (fun Q => f (project L Q)) q = B + ((d:Int)*w + (k:Int)*(v-w)) := by
    unfold T
    rw [List.range_add, List.map_append, List.sum_append, ← List.range'_eq_map_range]
    change ((List.range L).map (fun p => actualScore f t L q (park q p))).sum +
      ((outsideList L d).map (fun p => actualScore f t L q (park q p))).sum = _
    rw [hvis, hout]
  unfold robust
  rw [outsideCount_project, hT]
  change B + (d:Int)*w + correction d c (v-w) ≤ B + ((d:Int)*w + (k:Int)*(v-w))
  have hc := correction_le d c k (v-w) (spill_le q L d) (fun h => full_spill q L d hL hn hq h)
  omega

def Valid (t n : Nat) (q : List Nat) : Prop :=
  q.Nodup ∧ q.length ≤ t ∧ ∀ x ∈ q, x<n

theorem next_valid (t n p y : Nat) (q : List Nat) (ht : 0<t) (hv : Valid t n q)
    (hp : p<n) (hy : park q p = some y) : Valid t n (next t q y) := by
  have hyq := park_some_free q p y hy
  have hyn : y<n := Nat.lt_of_le_of_lt (park_some_le q p y hy) hp
  let r := if q.length < t then q else q.drop 1
  have hr : List.Sublist r q := by
    dsimp [r]; split
    · exact List.Sublist.refl _
    · exact List.drop_sublist 1 q
  have hrlen : r.length < t := by
    dsimp [r]; split
    · assumption
    · simp; have := hv.2.1; omega
  have hrsub := hr.subset
  change (r++[y]).Nodup ∧ (r++[y]).length ≤ t ∧ ∀ x ∈ r++[y], x<n
  refine ⟨?_,?_,?_⟩
  · rw [List.nodup_append]
    refine ⟨hr.nodup hv.1, by simp, ?_⟩
    intro a ha b hb
    simp at hb
    subst b
    intro e
    exact hyq (e ▸ hrsub ha)
  · simp; omega
  · intro x hx
    simp at hx
    rcases hx with hx | rfl
    · exact hv.2.2 x (hrsub hx)
    · exact hyn

theorem park_none_iff (q : List Nat) (p : Nat) :
    park q p = none ↔ ∀ x ≤ p, x ∈ q := by
  induction p with
  | zero =>
    simp only [park]; by_cases hm : 0∈q
    · simp [hm]
    · simp [hm]
  | succ p ih =>
    rw [park]
    by_cases hm : p+1 ∈ q
    · simp only [hm, ite_true, ih]
      constructor
      · intro h x hx
        by_cases hxp : x≤p
        · exact h x hxp
        · have e : x=p+1 := by omega
          simpa [e] using hm
      · intro h x hx
        exact h x (by omega)
    · simp only [hm, ite_false, Option.some_ne_none, false_iff]
      intro h
      exact hm (h _ (Nat.le_refl _))

def failures (q : List Nat) (n : Nat) : Nat :=
  (List.range n).countP (fun p => (park q p).isNone)

theorem failures_le_length (q : List Nat) (n : Nat) : failures q n ≤ q.length := by
  rw [failures, List.countP_eq_length_filter]
  apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist List.nodup_range)
  intro x hx
  simp [List.mem_filter] at hx
  have h : park q x = none := by cases he : park q x <;> simp_all
  exact (park_none_iff q x).mp h x (Nat.le_refl _)

theorem saturated_lower (q : List Nat) (n L : Nat) (hLn : L≤n)
    (hs : ∀ x<L, x∈project L q) : L≤failures q n := by
  rw [failures, List.countP_eq_length_filter, ← List.length_range (n:=L)]
  -- The left range is contained in the failed-preference list.
  apply List.Nodup.length_le_of_subset List.nodup_range
  intro x hx
  have hx' := List.mem_range.mp hx
  have hnone : park q x = none := (park_none_iff q x).mpr (fun y hy =>
    (mem_project L y q (by omega)).mp (hs y (by omega)))
  simp [List.mem_filter, hnone, show x<n by omega]

theorem failures_first_vacancy (q : List Nat) (n L r : Nat) (hr : r<L) (hLn : L≤n)
    (hfree : r∉project L q) (hocc : ∀ x<r, x∈project L q) : failures q n = r := by
  have he : (List.range n).filter (fun p => (park q p).isNone) = List.range r := by
    have hb : ∀ p : Nat, (park q p).isNone = decide (p<r) := by
      intro p
      by_cases hp : p<r
      · have hn := (park_none_iff q p).mpr (fun x hx => (mem_project L x q (by omega)).mp (hocc x (by omega)))
        simp [hn,hp]
      · have hn : park q p ≠ none := by
          intro e
          have hh := (park_none_iff q p).mp e r (by omega)
          exact hfree ((mem_project L r q hr).mpr hh)
        cases hp' : park q p <;> simp_all
    simp only [hb]
    -- Filter of an initial range by the smaller initial segment.
    have hp : n=r+(n-r) := by omega
    rw [hp, List.range_add, List.filter_append]
    have h1 : (List.range r).filter (fun p => decide (p<r)) = List.range r := by
      apply List.filter_eq_self.mpr
      intro x hx; simp [List.mem_range.mp hx]
    have h2 : (List.map (fun x => r+x) (List.range (n-r))).filter (fun p => decide (p<r)) = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro x hx
      rcases List.mem_map.mp hx with ⟨y,hy,rfl⟩
      simp
    rw [h1,h2]; simp
  simp [failures,List.countP_eq_length_filter,he]

theorem sum_map_le (l : List Nat) (f g : Nat→Int) (h : ∀ x∈l, f x≤g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    exact Int.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem sum_scale (l : List Nat) (f : Nat→Int) (c : Int) :
    c*(l.map f).sum = (l.map (fun x => c*f x)).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [Int.mul_add,ih]

theorem T_scaled_le (t n : Nat) (f g : List Nat→Int) (a b : Int) (q : List Nat)
    (ht : 0<t) (hv : Valid t n q) (h : ∀ Q, Valid t n Q → a*f Q≤b*g Q) :
    a*T t n f q ≤ b*T t n g q := by
  unfold T
  rw [sum_scale,sum_scale]
  apply sum_map_le
  intro p hp
  cases he : park q p with
  | none => simp [projectedScore]
  | some y => exact h _ (next_valid t n p y q ht hv (List.mem_range.mp hp) he)

def iter (t n : Nat) (F : List Nat→Int) : Nat→List Nat→Int
  | 0 => F
  | h+1 => T t n (iter t n F h)

def lowerIter (t L d : Nat) (f0 : List Nat→Int) (divisor : Nat→Int) : Nat→List Nat→Int
  | 0 => f0
  | h+1 => fun q => robust (lowerIter t L d f0 divisor h) t L d q / divisor h

def prod (divisor : Nat→Int) : Nat→Int
  | 0 => 1
  | h+1 => prod divisor h * divisor h

theorem prod_pos (divisor : Nat→Int) (hd : ∀ h, 0<divisor h) (h : Nat) : 0<prod divisor h := by
  induction h with
  | zero => simp [prod]
  | succ h ih => exact Int.mul_pos ih (hd h)

theorem lower_sound (t L d : Nat) (f0 F : List Nat→Int) (divisor : Nat→Int) (S : Int)
    (ht : 0<t) (hL : 0<L) (hd : ∀ h, 0<divisor h)
    (h0 : ∀ Q, Valid t (L+d) Q → f0 (project L Q)≤S*F Q) (h : Nat) (Q : List Nat)
    (hv : Valid t (L+d) Q) :
    prod divisor h * lowerIter t L d f0 divisor h (project L Q) ≤ S*iter t (L+d) F h Q := by
  induction h generalizing Q with
  | zero => simpa [prod,lowerIter,iter] using h0 Q hv
  | succ h ih =>
    let f := lowerIter t L d f0 divisor h
    let g := iter t (L+d) F h
    let z := robust f t L d (project L Q)
    have hp := prod_pos divisor hd h
    have hf := Int.ediv_mul_le z (by have := hd h; omega : divisor h ≠ 0)
    have hstep := robust_le_actual f t L d Q hL hv.1 hv.2.2
    have hscaled := T_scaled_le t (L+d) (fun q => f (project L q)) g (prod divisor h) S Q ht hv (fun q hq => ih q hq)
    change (prod divisor h * divisor h)*(z/divisor h) ≤ S*T t (L+d) g Q
    calc
      _ = prod divisor h * (z/divisor h*divisor h) := by rw [Int.mul_assoc,Int.mul_comm (divisor h)]
      _ ≤ prod divisor h * z := Int.mul_le_mul_of_nonneg_left hf (by omega)
      _ ≤ prod divisor h * T t (L+d) (fun q => f (project L q)) Q := Int.mul_le_mul_of_nonneg_left hstep (by omega)
      _ ≤ _ := hscaled

theorem sum_map_nonneg (l : List Nat) (f : Nat→Int) (h : ∀ x∈l,0≤f x) :
    0≤(l.map f).sum := by
  have hz : (l.map (fun _=> (0:Int))).sum=0 := by clear h f; induction l <;> simp_all
  have he := sum_map_le l (fun _=>0) f h
  omega

theorem sum_map_pos (l : List Nat) (f : Nat→Int) (h : ∀ x∈l,0≤f x)
    (hex : ∃ x∈l,0<f x) : 0<(l.map f).sum := by
  induction l with
  | nil => simp at hex
  | cons x xs ih =>
    obtain ⟨y,hy,hypos⟩ := hex
    simp only [List.mem_cons] at hy
    simp only [List.map_cons,List.sum_cons]
    have hx := h x (by simp)
    have hs : ∀ z∈xs,0≤f z := fun z hz => h z (by simp [hz])
    rcases hy with rfl | hy
    · have hp := sum_map_nonneg xs f hs; omega
    · have hp := ih hs ⟨y,hy,hypos⟩; omega

theorem some_success (t n : Nat) (q : List Nat) (htn : t<n) (hv : Valid t n q) :
    ∃ p<n, ∃ y, park q p = some y := by
  have hnn : park q (n-1) ≠ none := by
    intro h
    have hs : List.range n ⊆ q := by
      intro x hx
      exact (park_none_iff q (n-1)).mp h x (by have := List.mem_range.mp hx; omega)
    have hlen := List.nodup_range.length_le_of_subset hs
    simp at hlen
    have := hv.2.1
    omega
  cases h : park q (n-1) with
  | none => exact False.elim (hnn h)
  | some y => exact ⟨n-1,by omega,y,h⟩

theorem T_positive (t n : Nat) (F : List Nat→Int) (q : List Nat) (ht : 0<t) (htn : t<n)
    (hv : Valid t n q) (hF : ∀ Q, Valid t n Q → 0<F Q) : 0<T t n F q := by
  unfold T
  apply sum_map_pos
  · intro p hp
    cases e : park q p with
    | none => simp [projectedScore]
    | some y => exact Int.le_of_lt (hF _ (next_valid t n p y q ht hv (List.mem_range.mp hp) e))
  · obtain ⟨p,hp,y,hy⟩ := some_success t n q htn hv
    exact ⟨p,List.mem_range.mpr hp,by rw [hy]; exact hF _ (next_valid t n p y q ht hv hp hy)⟩

theorem certificate_positive (t L d : Nat) (f0 F : List Nat→Int) (divisor : Nat→Int) (S : Int)
    (ht : 0<t) (hL : 0<L) (htn : t<L+d) (hS : 0<S) (hd : ∀ h, 0<divisor h)
    (h0 : ∀ Q, Valid t (L+d) Q → f0 (project L Q)≤S*F Q) (H : Nat)
    (hcert : ∀ Q, Valid t (L+d) Q → 0<lowerIter t L d f0 divisor H (project L Q)) :
    ∀ k Q, Valid t (L+d) Q → 0<iter t (L+d) F (H+k) Q := by
  intro k
  induction k with
  | zero =>
    intro Q hv
    have hs := lower_sound t L d f0 F divisor S ht hL hd h0 H Q hv
    have hp := Int.mul_pos (prod_pos divisor hd H) (hcert Q hv)
    have h := Int.lt_of_lt_of_le hp hs
    simp only [Nat.add_zero]
    by_cases hlt : 0<iter t (L+d) F H Q
    · exact hlt
    · have hn := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0≤S) (by omega : iter t (L+d) F H Q≤0)
      omega
  | succ k ih =>
    intro Q hv
    rw [Nat.add_succ, iter]
    exact T_positive t (L+d) _ Q ht htn hv ih

theorem sum_map_add (l : List Nat) (f g : Nat→Int) :
    (l.map (fun x=> f x+g x)).sum = (l.map f).sum+(l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem T_linear (t n : Nat) (f g : List Nat→Int) (a b : Int) (q : List Nat) :
    T t n (fun Q=>a*f Q+b*g Q) q = a*T t n f q+b*T t n g q := by
  unfold T
  rw [sum_scale,sum_scale,← sum_map_add]
  congr 1
  apply List.map_congr_left
  intro p hp
  cases park q p <;> simp [projectedScore]

theorem iter_linear (t n h : Nat) (f g : List Nat→Int) (a b : Int) (q : List Nat) :
    iter t n (fun Q=>a*f Q+b*g Q) h q = a*iter t n f h q+b*iter t n g h q := by
  induction h generalizing q with
  | zero => rfl
  | succ h ih =>
    simp only [iter]
    have he : iter t n (fun Q=>a*f Q+b*g Q) h = fun Q=>a*iter t n f h Q+b*iter t n g h Q := funext ih
    rw [he,T_linear]

theorem iter_comm (t n h : Nat) (F : List Nat→Int) :
    iter t n F (h+1) = iter t n (T t n F) h := by
  induction h with
  | zero => rfl
  | succ h ih =>
    change T t n (iter t n F (h+1)) = T t n (iter t n (T t n F) h)
    rw [ih]

theorem T_count (t n : Nat) (q : List Nat) : T t n (fun _=>1) q = (n:Int)-(failures q n:Int) := by
  unfold T
  have he : (List.range n).map (fun p=>projectedScore (fun _=>1) t q (park q p)) =
      (List.range n).map (fun p=> if (park q p).isNone then (0:Int) else 1) := by
    apply List.map_congr_left
    intro p hp
    cases park q p <;> rfl
  rw [he,sum_if_count]
  simp [failures]
  omega

def count (t n m : Nat) := iter t n (fun _=>1) m []
def failedTotal (t n m : Nat) := iter t n (fun q=>(failures q n:Int)) m []

theorem count_recur (t n m : Nat) :
    count t n (m+1) = (n:Int)*count t n m-failedTotal t n m := by
  unfold count failedTotal
  rw [iter_comm]
  have he : T t n (fun _=>1) = fun q=>(n:Int)*1+(-1:Int)*(failures q n:Int) := by
    funext q; rw [T_count]; simp; omega
  rw [he,iter_linear]
  simp; omega

theorem score_iter (t n m : Nat) (a b : Int) :
    iter t n (fun q=>a-b*(failures q n:Int)) m [] = a*count t n m-b*failedTotal t n m := by
  have he : (fun q : List Nat=>a-b*(failures q n:Int)) = fun q=>a*1+(-b)*(failures q n:Int) := by
    funext q; simp [Int.neg_mul]; omega
  rw [he,iter_linear]
  unfold count failedTotal
  simp [Int.neg_mul]; omega

theorem comparison_step (t s n m : Nat) (a b : Int) (hb : 0<b) (hcoef : 0≤b*(n:Int)-a)
    (hprev : count s n m≤count t n m)
    (hsmall : 0<iter t n (fun q=>a-b*(failures q n:Int)) m [])
    (hlarge : iter s n (fun q=>a-b*(failures q n:Int)) m []<0) :
    count s n (m+1)<count t n (m+1) := by
  rw [score_iter] at hsmall hlarge
  rw [count_recur,count_recur]
  have he := Int.mul_le_mul_of_nonneg_left hprev hcoef
  simp only [Int.sub_mul] at he
  have hh : b*((n:Int)*count s n m-failedTotal s n m)<b*((n:Int)*count t n m-failedTotal t n m) := by
    simp only [Int.mul_sub, ← Int.mul_assoc]
    omega
  by_cases hn : (n:Int)*count s n m-failedTotal s n m < (n:Int)*count t n m-failedTotal t n m
  · exact hn
  · have hx := Int.mul_le_mul_of_nonneg_left (by omega : (n:Int)*count t n m-failedTotal t n m≤(n:Int)*count s n m-failedTotal s n m) (by omega : 0≤b)
    omega

theorem visible_failure_eq (q : List Nat) (L : Nat) : failures (project L q) L = failures q L := by
  unfold failures
  apply List.countP_congr
  intro p hp
  rw [park_project q L p (List.mem_range.mp hp)]

theorem failures_extend (q : List Nat) (L d : Nat) : failures q L≤failures q (L+d) := by
  unfold failures
  rw [List.range_add,List.countP_append]
  omega

theorem failures_eq_if_gap (q : List Nat) (L d : Nat) (hgap : failures q L<L) : failures q (L+d)=failures q L := by
  unfold failures at hgap ⊢
  rw [List.range_add,List.countP_append]
  have he : (List.map (fun x=>L+x) (List.range d)).countP (fun p=>(park q p).isNone)=0 := by
    rw [List.countP_eq_length_filter]
    have hz : (List.map (fun x=>L+x) (List.range d)).filter (fun p=>(park q p).isNone)=[] := by
      apply List.filter_eq_nil_iff.mpr
      intro p hp he
      rcases List.mem_map.mp hp with ⟨x,hx,rfl⟩
      have hn : park q (L+x)=none := by cases h : park q (L+x) <;> simp_all
      have hh := (List.countP_eq_length (l:=List.range L) (p:=fun p=>(park q p).isNone)).mpr (fun y hy=>by
        have hy' := List.mem_range.mp hy
        have hyq := (park_none_iff q (L+x)).mp hn
        have hnone := (park_none_iff q y).mpr (fun z hz=>hyq z (by omega))
        simp [hnone])
      simp at hh
      omega
    simp [hz]
  rw [he,Nat.add_zero]

def lowerRun (L : Nat) (q : List Nat) := failures q L
def upperRun (L : Nat) (q : List Nat) := if failures q L=L then q.length else failures q L

theorem projected_run_bounds (q : List Nat) (L d : Nat) :
    lowerRun L (project L q) ≤ failures q (L+d) ∧ failures q (L+d) ≤ upperRun L (project L q) := by
  unfold lowerRun upperRun
  rw [visible_failure_eq]
  constructor
  · exact failures_extend q L d
  · by_cases hf : failures q L=L
    · simp [hf,project]; exact failures_le_length q (L+d)
    · simp only [hf,ite_false]
      have hle : failures q L≤L := by unfold failures; simpa using List.countP_le_length (l:=List.range L) (p:=fun p=>(park q p).isNone)
      rw [failures_eq_if_gap q L d (by omega)]
      exact Nat.le_refl _

-- The literal finite trace tree enumerates preference words, including multiplicity.
def traces (t n : Nat) : Nat → List Nat → List (List Nat)
  | 0,q => [q]
  | h+1,q => (List.range n).flatMap (fun p=>match park q p with
      | none => []
      | some y => traces t n h (next t q y))

theorem sum_flatMap (l : List Nat) (f : Nat→List (List Nat)) (F : List Nat→Int) :
    ((l.flatMap f).map F).sum = (l.map (fun x=>((f x).map F).sum)).sum := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp [List.flatMap_cons,List.map_append,List.sum_append,ih]

theorem iter_eq_traces (t n m : Nat) (F : List Nat→Int) (q : List Nat) :
    iter t n F m q = ((traces t n m q).map F).sum := by
  induction m generalizing q with
  | zero => simp [iter,traces]
  | succ m ih =>
    rw [traces,sum_flatMap]
    unfold iter T
    congr 1
    apply List.map_congr_left
    intro p hp
    cases e : park q p with
    | none => simp [projectedScore]
    | some y => exact ih _

theorem count_eq_traces (t n m : Nat) : count t n m = ((traces t n m []).length:Int) := by
  rw [count,iter_eq_traces]
  generalize traces t n m [] = l
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

#print axioms park_project
#print axioms project_next
#print axioms full_spill
#print axioms robust_le_actual
#print axioms next_valid
#print axioms projected_run_bounds
#print axioms lower_sound
#print axioms certificate_positive
#print axioms count_eq_traces
#print axioms count_recur
#print axioms comparison_step

end MeteredSaturated
