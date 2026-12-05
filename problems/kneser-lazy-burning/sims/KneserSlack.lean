import Std

namespace KneserSlack

-- All numbers are cardinalities. Matching list lengths are part of Fits.
def Fits : List Nat → List Nat → Prop
  | [], [] => True
  | x :: xs, c :: cs => x ≤ c ∧ Fits xs cs
  | _, _ => False

def Between : List Nat → List Nat → List Nat → Prop
  | [], [], [] => True
  | x :: xs, l :: ls, u :: us => l ≤ x ∧ x ≤ u ∧ Between xs ls us
  | _, _, _ => False

def scale (j : Nat) (cs : List Nat) : List Nat := cs.map (fun c => j * c)
def lo (j : Nat) (ds cs : List Nat) := List.zipWith (fun d c => d - j*c) ds cs
def hi (ds cs : List Nat) := List.zipWith min ds cs
def residual (ds xs : List Nat) := List.zipWith (· - ·) ds xs

theorem sum_le_of_fits (xs cs : List Nat) (h : Fits xs cs) : xs.sum ≤ cs.sum := by
  induction xs generalizing cs with
  | nil => simp
  | cons x xs ih =>
    cases cs with
    | nil => simp [Fits] at h
    | cons c cs =>
      have ht := ih cs h.2
      simp only [List.sum_cons]
      have hx := h.1
      omega

theorem choose_between (ls us : List Nat) (h : Fits ls us) (n : Nat)
    (hl : ls.sum ≤ n) (hu : n ≤ us.sum) :
    ∃ xs : List Nat, Between xs ls us ∧ xs.sum = n := by
  induction ls generalizing us n with
  | nil =>
    cases us with
    | nil =>
      have hn : n = 0 := by simpa using hu
      subst n
      exact ⟨[], trivial, rfl⟩
    | cons u us => simp [Fits] at h
  | cons l ls ih =>
    cases us with
    | nil => simp [Fits] at h
    | cons u us =>
      have hLU : l ≤ u := h.1
      have htail : Fits ls us := h.2
      have hsum := sum_le_of_fits ls us htail
      simp only [List.sum_cons] at hl hu
      let x := min u (n - ls.sum)
      have h1 : l ≤ x := by
        dsimp [x]
        exact Nat.le_min.mpr ⟨hLU, by omega⟩
      have h2 : x ≤ u := Nat.min_le_left _ _
      have h3 : x ≤ n - ls.sum := Nat.min_le_right _ _
      have h4 : ls.sum ≤ n - x := by omega
      have h5 : n - x ≤ us.sum := by
        dsimp [x]
        by_cases hh : u ≤ n - ls.sum
        · rw [Nat.min_eq_left hh]; omega
        · rw [Nat.min_eq_right (by omega)]; omega
      obtain ⟨xs, hxs, hs⟩ := ih us htail (n-x) h4 h5
      refine ⟨x :: xs, ⟨h1,h2,hxs⟩, ?_⟩
      simp only [List.sum_cons, hs]
      omega

theorem one_bounds (j d c : Nat) (hd : d ≤ (j+1)*c) :
    d-j*c ≤ min d c ∧ (j+1)*(d-j*c) ≤ d ∧ d ≤ (j+1)*(min d c) := by
  have hdc : d-j*c ≤ c := by
    rw [Nat.add_mul, Nat.one_mul] at hd
    omega
  refine ⟨Nat.le_min.mpr ⟨Nat.sub_le _ _,hdc⟩, ?_, ?_⟩
  · by_cases h : d ≤ j*c
    · have hzero : d-j*c=0 := by omega
      simp [hzero]
    · have hsum : d = j*c + (d-j*c) := by omega
      have hm := Nat.mul_le_mul_left j hdc
      rw [Nat.add_mul,Nat.one_mul]
      omega
  · by_cases h : d ≤ c
    · rw [Nat.min_eq_left h,Nat.add_mul,Nat.one_mul]
      omega
    · rw [Nat.min_eq_right (by omega)]
      exact hd

theorem all_bounds (j : Nat) (ds cs : List Nat) (h : Fits ds (scale (j+1) cs)) :
    Fits (lo j ds cs) (hi ds cs) ∧
    (j+1)*(lo j ds cs).sum ≤ ds.sum ∧
    ds.sum ≤ (j+1)*(hi ds cs).sum := by
  induction ds generalizing cs with
  | nil => simp [lo,hi,Fits]
  | cons d ds ih =>
    cases cs with
    | nil => simp [scale,Fits] at h
    | cons c cs =>
      have hhead : d ≤ (j+1)*c := h.1
      have htail : Fits ds (scale (j+1) cs) := h.2
      obtain ⟨ha,hb,hc⟩ := one_bounds j d c hhead
      obtain ⟨hta,htb,htc⟩ := ih cs htail
      refine ⟨?_,?_,?_⟩
      · exact ⟨ha,hta⟩
      · simp only [lo,List.zipWith_cons_cons,List.sum_cons,Nat.mul_add]
        change (j+1)*(d-j*c)+(j+1)*(lo j ds cs).sum ≤ d+ds.sum
        omega
      · simp only [hi,List.zipWith_cons_cons,List.sum_cons,Nat.mul_add]
        change d+ds.sum ≤ (j+1)*min d c+(j+1)*(hi ds cs).sum
        omega

theorem residual_bounds (j : Nat) (ds cs xs : List Nat)
    (hf : Fits ds (scale (j+1) cs))
    (h : Between xs (lo j ds cs) (hi ds cs)) :
    Fits xs cs ∧ Fits xs ds ∧ Fits (residual ds xs) (scale j cs) ∧
    (residual ds xs).sum + xs.sum = ds.sum ∧
    List.zipWith (·+·) xs (residual ds xs) = ds := by
  induction ds generalizing cs xs with
  | nil =>
    cases cs with
    | nil =>
      cases xs with
      | nil => simp [Fits,residual,scale]
      | cons x xs => simp [lo,hi,Between] at h
    | cons c cs => simp [scale,Fits] at hf
  | cons d ds ih =>
    cases cs with
    | nil => simp [scale,Fits] at hf
    | cons c cs =>
      cases xs with
      | nil => simp [lo,hi,Between] at h
      | cons x xs =>
        have hl : d-j*c ≤ x := h.1
        have hu : x ≤ min d c := h.2.1
        have ht : Between xs (lo j ds cs) (hi ds cs) := h.2.2
        have hd : x ≤ d := Nat.le_trans hu (Nat.min_le_left _ _)
        have hc : x ≤ c := Nat.le_trans hu (Nat.min_le_right _ _)
        have hr : d-x ≤ j*c := by omega
        obtain ⟨ta,tb,tc,ts,tz⟩ := ih cs xs hf.2 ht
        refine ⟨⟨hc,ta⟩,⟨hd,tb⟩,⟨hr,tc⟩,?_,?_⟩
        · simp only [residual,List.zipWith_cons_cons,List.sum_cons]
          change d-x+(residual ds xs).sum+(x+xs.sum)=d+ds.sum
          omega
        · simp only [residual,List.zipWith_cons_cons]
          change (x+(d-x)) :: List.zipWith (·+·) xs (residual ds xs) = d :: ds
          rw [tz,Nat.add_sub_of_le hd]

theorem fits_zero (ds cs : List Nat) (h : Fits ds (scale 0 cs)) :
    ds = cs.map (fun _ => 0) := by
  induction ds generalizing cs with
  | nil =>
    cases cs with
    | nil => rfl
    | cons c cs => simp [scale,Fits] at h
  | cons d ds ih =>
    cases cs with
    | nil => simp [scale,Fits] at h
    | cons c cs =>
      have hd : d ≤ 0*c := h.1
      have hd0 : d=0 := by omega
      have ht := ih cs h.2
      simp [hd0,ht]

-- Rows records the literal existence of j rows of sum k, each bounded
-- coordinatewise by the same cap vector, with prescribed column totals.
inductive Rows (cs : List Nat) (k : Nat) : Nat → List Nat → Prop where
  | zero : Rows cs k 0 (cs.map (fun _ => 0))
  | add {j xs rem} : Fits xs cs → xs.sum=k → Rows cs k j rem →
      Rows cs k (j+1) (List.zipWith (·+·) xs rem)

theorem rows_of_caps (j k : Nat) (ds cs : List Nat)
    (h : Fits ds (scale j cs)) (hs : ds.sum=j*k) : Rows cs k j ds := by
  induction j generalizing ds with
  | zero =>
    rw [fits_zero ds cs h]
    exact Rows.zero
  | succ j ih =>
    obtain ⟨hb,hl,hu⟩ := all_bounds j ds cs h
    rw [hs] at hl hu
    have hl' : (lo j ds cs).sum≤k := Nat.le_of_mul_le_mul_left hl (by omega)
    have hu' : k≤(hi ds cs).sum := Nat.le_of_mul_le_mul_left hu (by omega)
    obtain ⟨xs,hx,hxs⟩ := choose_between (lo j ds cs) (hi ds cs) hb k hl' hu'
    obtain ⟨hxc,_,hr,hrs,hzip⟩ := residual_bounds j ds cs xs h hx
    have hrem : (residual ds xs).sum=j*k := by
      rw [hxs,hs,Nat.succ_mul] at hrs
      omega
    have hm := ih (residual ds xs) hr hrem
    rw [← hzip]
    exact Rows.add hxc hxs hm

theorem zero_fit (cs : List Nat) : Fits (cs.map (fun _ => 0)) cs := by
  induction cs with
  | nil => trivial
  | cons c cs ih => exact ⟨Nat.zero_le _,ih⟩

theorem zero_sum (cs : List Nat) : (cs.map (fun _ => (0:Nat))).sum=0 := by
  induction cs <;> simp_all

theorem zero_scale_fit (cs : List Nat) : Fits (cs.map (fun _ => 0)) (scale 0 cs) := by
  induction cs with
  | nil => trivial
  | cons c cs ih => exact ⟨Nat.zero_le _,ih⟩

theorem fits_add (j : Nat) (xs rem cs : List Nat)
    (hx : Fits xs cs) (hr : Fits rem (scale j cs)) :
    Fits (List.zipWith (·+·) xs rem) (scale (j+1) cs) ∧
    (List.zipWith (·+·) xs rem).sum = xs.sum + rem.sum := by
  induction cs generalizing xs rem with
  | nil =>
    cases xs with
    | nil =>
      cases rem with
      | nil => exact ⟨trivial,rfl⟩
      | cons a rem => simp [scale,Fits] at hr
    | cons x xs => simp [Fits] at hx
  | cons c cs ih =>
    cases xs with
    | nil => simp [Fits] at hx
    | cons x xs =>
      cases rem with
      | nil => simp [scale,Fits] at hr
      | cons z rem =>
        have h1 : x≤c := hx.1
        have h2 : z≤j*c := hr.1
        obtain ⟨ht,hs⟩ := ih xs rem hx.2 hr.2
        refine ⟨⟨?_,ht⟩,?_⟩
        · change x+z≤(j+1)*c
          rw [Nat.add_mul,Nat.one_mul]
          omega
        · simp only [List.zipWith_cons_cons,List.sum_cons,hs]
          omega

theorem rows_correct {cs : List Nat} {k j : Nat} {ds : List Nat}
    (h : Rows cs k j ds) : Fits ds (scale j cs) ∧ ds.sum=j*k := by
  induction h with
  | zero => exact ⟨zero_scale_fit cs,by simp [zero_sum]⟩
  | @add j xs rem hx hs hm ih =>
    obtain ⟨hf,hr⟩ := ih
    obtain ⟨ht,he⟩ := fits_add j xs rem cs hx hf
    refine ⟨ht,?_⟩
    rw [he,hs,hr,Nat.add_mul,Nat.one_mul]
    omega

theorem fit_trans (xs ys zs : List Nat) (h1 : Fits xs ys) (h2 : Fits ys zs) : Fits xs zs := by
  induction xs generalizing ys zs with
  | nil =>
    cases ys with
    | nil => exact h2
    | cons y ys => simp [Fits] at h1
  | cons x xs ih =>
    cases ys with
    | nil => simp [Fits] at h1
    | cons y ys =>
      cases zs with
      | nil => simp [Fits] at h2
      | cons z zs => exact ⟨Nat.le_trans h1.1 h2.1,ih ys zs h1.2 h2.2⟩

theorem between_upper (xs ls us : List Nat) (h : Between xs ls us) : Fits xs us := by
  induction xs generalizing ls us with
  | nil =>
    cases ls <;> cases us <;> simp_all [Between,Fits]
  | cons x xs ih =>
    cases ls with
    | nil => simp [Between] at h
    | cons l ls =>
      cases us with
      | nil => simp [Between] at h
      | cons u us => exact ⟨h.2.1,ih ls us h.2.2⟩

-- Columns carry (available cardinality, per-row capacity).
def avail (ps : List (Nat × Nat)) := ps.map Prod.fst
def limits (ps : List (Nat × Nat)) := ps.map Prod.snd
def capped (j : Nat) (ps : List (Nat × Nat)) := ps.map (fun p => min p.1 (j*p.2))
def excess (j : Nat) (ps : List (Nat × Nat)) := ps.map (fun p => p.1-j*p.2)

theorem capped_identity (j : Nat) (ps : List (Nat × Nat)) :
    (capped j ps).sum + (excess j ps).sum = (avail ps).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [capped,excess,avail,List.map_cons,List.sum_cons] at *
    by_cases h : p.1 ≤ j*p.2
    · rw [Nat.min_eq_left h]
      omega
    · rw [Nat.min_eq_right (by omega)]
      omega

theorem capped_fits_avail (j : Nat) (ps : List (Nat × Nat)) : Fits (capped j ps) (avail ps) := by
  induction ps with
  | nil => trivial
  | cons p ps ih => exact ⟨Nat.min_le_left _ _,ih⟩

theorem capped_fits_limits (j : Nat) (ps : List (Nat × Nat)) : Fits (capped j ps) (scale j (limits ps)) := by
  induction ps with
  | nil => trivial
  | cons p ps ih => exact ⟨Nat.min_le_right _ _,ih⟩

theorem fits_both (j : Nat) (ps : List (Nat × Nat)) (ds : List Nat)
    (ha : Fits ds (avail ps)) (hl : Fits ds (scale j (limits ps))) : Fits ds (capped j ps) := by
  induction ps generalizing ds with
  | nil => exact ha
  | cons p ps ih =>
    cases ds with
    | nil => simp [avail,Fits] at ha
    | cons d ds => exact ⟨Nat.le_min.mpr ⟨ha.1,hl.1⟩,ih ds ha.2 hl.2⟩

-- Necessary AND sufficient exact cut criterion for rows of fixed size.
-- The number of rows, every row sum, every coordinate cap, and every
-- column's total available capacity are encoded, not just a scalar bound.
theorem allocation_iff (j k : Nat) (ps : List (Nat × Nat)) :
    (∃ ds : List Nat, Fits ds (avail ps) ∧ Rows (limits ps) k j ds) ↔
    j*k + (excess j ps).sum ≤ (avail ps).sum := by
  have hid := capped_identity j ps
  constructor
  · intro ⟨ds,hav,hr⟩
    obtain ⟨hfit,hs⟩ := rows_correct hr
    have hb := sum_le_of_fits ds (capped j ps) (fits_both j ps ds hav hfit)
    omega
  · intro h
    have hcap : j*k≤(capped j ps).sum := by omega
    have hz := zero_sum (capped j ps)
    obtain ⟨ds,hb,hs⟩ := choose_between ((capped j ps).map (fun _=>0)) (capped j ps)
      (zero_fit (capped j ps)) (j*k) (by omega) hcap
    have hd := between_upper ds _ _ hb
    exact ⟨ds,fit_trans ds _ _ hd (capped_fits_avail j ps),
      rows_of_caps j k ds (limits ps) (fit_trans ds _ _ hd (capped_fits_limits j ps)) hs⟩

-- Occupancy vectors contain the q ordinary-block cardinalities; their
-- sum is at most k, with the slack-block cardinality determined by k.
def OddRegion (k a : Nat) (xs : List Nat) : Prop :=
  (∀ x ∈ xs, x≤a) ∨ (∃ x ∈ xs, k≤x+a)

theorem odd_cover_iff (q k a : Nat) (hq : 0<q) :
    (∀ xs : List Nat, xs.length=q → xs.sum≤k → OddRegion k a xs) ↔ k≤2*a+1 := by
  constructor
  · intro h
    by_cases hn : k≤2*a+1
    · exact hn
    exfalso
    have hk : 2*a+2≤k := by omega
    let xs := (a+1) :: List.replicate (q-1) 0
    have hl : xs.length=q := by simp [xs]; omega
    have hs : xs.sum≤k := by simp [xs]; omega
    have hr := h xs hl hs
    rcases hr with hbox|⟨x,hx,hxk⟩
    · have hbad := hbox (a+1) (by simp [xs])
      omega
    · simp [xs] at hx
      rcases hx with hx|hx
      · omega
      · have hx0 : x=0 := by
          exact hx.2
        omega
  · intro hk xs _ _
    by_cases he : ∃ x ∈ xs, a<x
    · obtain ⟨x,hx,hh⟩ := he
      exact Or.inr ⟨x,hx,by omega⟩
    · apply Or.inl
      intro x hx
      by_cases hn : x≤a
      · exact hn
      · exact False.elim (he ⟨x,hx,by omega⟩)

theorem no_repeated_anchor (k d b u v : Nat) (h : 2*b+d<k)
    (hu : k-b≤u) (hv : k-b≤v) : ¬ u+v≤k+d := by omega

#print axioms odd_cover_iff
#print axioms no_repeated_anchor
#print axioms choose_between
#print axioms rows_of_caps
#print axioms rows_correct
#print axioms allocation_iff

end KneserSlack
