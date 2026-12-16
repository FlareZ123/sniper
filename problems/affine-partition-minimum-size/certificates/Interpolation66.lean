import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace Interpolation66
variable {A B T V : Type}

-- All weights are actual nonnegative integer multiplicities, not field residues.
def ws (xs : List A) (f : A → Nat) : Nat := (xs.map f).sum

theorem ws_cons (x : A) (xs : List A) (f : A → Nat) : ws (x::xs) f = f x + ws xs f := rfl

theorem ws_zero (xs : List A) : ws xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [ws_cons,ih]

theorem ws_const (xs : List A) (k : Nat) : ws xs (fun _ => k) = xs.length*k := by
  induction xs with
  | nil => simp [ws]
  | cons x xs ih => rw [ws_cons,ih,List.length_cons,Nat.add_mul]; omega

theorem ws_mono (xs : List A) (f g : A → Nat) (h : ∀ x ∈ xs, f x ≤ g x) : ws xs f ≤ ws xs g := by
  induction xs with
  | nil => simp [ws]
  | cons x xs ih =>
    rw [ws_cons,ws_cons]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem ws_congr (xs : List A) (f g : A → Nat) (h : ∀ x ∈ xs, f x = g x) : ws xs f = ws xs g :=
  Nat.le_antisymm (ws_mono xs f g (fun x hx=>Nat.le_of_eq (h x hx)))
    (ws_mono xs g f (fun x hx=>Nat.le_of_eq (h x hx).symm))

theorem ws_add (xs : List A) (f g : A → Nat) : ws xs (fun x => f x + g x) = ws xs f + ws xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [ws_cons,ws_cons,ws_cons,ih]; omega

theorem ws_mul (xs : List A) (f : A → Nat) (k : Nat) : ws xs (fun x => k*f x) = k*ws xs f := by
  induction xs with
  | nil => simp [ws]
  | cons x xs ih => rw [ws_cons,ws_cons,ih,Nat.mul_add]

theorem ws_swap (xs : List A) (ys : List B) (f : A → B → Nat) :
  ws xs (fun x => ws ys (f x)) = ws ys (fun y => ws xs (fun x => f x y)) := by
  induction xs with
  | nil => change 0 = ws ys (fun _ => 0); exact (ws_zero ys).symm
  | cons x xs ih =>
    rw [ws_cons,ih,←ws_add]
    apply ws_congr
    intro y _; rw [ws_cons]

theorem ws_filter (xs : List A) (p : A → Bool) (f : A → Nat) :
  ws (xs.filter p) f = ws xs (fun x => if p x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.filter_cons,ws_cons]
    cases h : p x <;> simp [h,ws_cons,ih]

theorem ws_single [DecidableEq A] (xs : List A) (hn : xs.Nodup) (a : A) (ha : a∈xs) (k : Nat) :
  ws xs (fun x => if x=a then k else 0) = k := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.nodup_cons] at hn
    by_cases h : x=a
    · subst x
      have hz : ws xs (fun x => if x=a then k else 0) = 0 := by
        calc
          _ = ws xs (fun _ => 0) := by
            apply ws_congr
            intro x hx
            have he : x≠a := fun e => hn.1 (e ▸ hx)
            simp [he]
          _ = 0 := ws_zero xs
      rw [ws_cons,if_pos rfl,hz,Nat.add_zero]
    · have ha' : a∈xs := by simpa [List.mem_cons,Ne.symm h] using ha
      rw [ws_cons,if_neg h,ih hn.2 ha',Nat.zero_add]

theorem ws_mod2 (xs : List A) (w : A → Nat) :
  ws xs w % 2 = ws xs (fun x => w x % 2) % 2 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [ws_cons,ws_cons]; omega

theorem ws_count (xs : List A) (p : A → Bool) :
  ws xs (fun x => if p x then 1 else 0) = (xs.filter p).length := by
  rw [←ws_filter,ws_const]; simp

theorem count_le_one (xs : List A) (hn : xs.Nodup) (p : A → Bool)
    (h : ∀ x∈xs, ∀ y∈xs, p x=true → p y=true → x=y) : (xs.filter p).length ≤ 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons] at hn
    rw [List.filter_cons]
    by_cases hx : p x=true
    · have hz : xs.filter p = [] := by
        apply List.eq_nil_iff_forall_not_mem.mpr
        intro y hy
        have hy' := List.mem_filter.mp hy
        have he := h x (by simp) y (by simp [hy'.1]) hx hy'.2
        exact hn.1 (he ▸ hy'.1)
      simp [hx,hz]
    · simp [hx]
      exact ih hn.2 (fun y hy z hz => h y (by simp [hy]) z (by simp [hz]))

def odd (w : A → Nat) (x : A) : Bool := w x % 2 == 1

theorem odd_count_mass7 (xs : List A) (w : A → Nat) (hw : ∀ x∈xs, 2≤w x ∧ w x≤6)
    (hm : ws xs w=7) : (xs.filter (odd w)).length=1 := by
  have he : ws xs (fun x => w x % 2) = (xs.filter (odd w)).length := by
    rw [←ws_count]
    apply ws_congr
    intro x _; unfold odd
    have h : w x % 2 < 2 := Nat.mod_lt _ (by decide)
    by_cases ho : w x % 2 = 1 <;> simp [ho] <;> omega
  have hb : 3*ws xs (fun x=>w x%2) ≤ ws xs w := by
    rw [←ws_mul]
    apply ws_mono
    intro x hx
    have h := hw x hx
    have hh : w x % 2 < 2 := Nat.mod_lt _ (by decide)
    omega
  have hp := ws_mod2 xs w
  rw [hm,he] at hb hp
  omega

def same [DecidableEq V] (E : A → T → V) (f : A) (t : T) (x : A) : Bool := E x t == E f t

def group [DecidableEq V] (L : List A) (E : A → T → V) (f : A) (t : T) : List A :=
  L.filter (same E f t)

def gm [DecidableEq V] (L : List A) (w : A → Nat) (E : A → T → V) (f : A) (t : T) : Nat :=
  ws (group L E f t) w

theorem gm_expand [DecidableEq V] (L : List A) (w : A → Nat) (E : A → T → V) (f : A) (t : T) :
  gm L w E f t = ws L (fun x=>if E x t=E f t then w x else 0) := by
  unfold gm group
  rw [ws_filter]
  apply ws_congr
  intro x _; by_cases h : E x t=E f t <;> simp [same,h]

-- If two distinct affine maps meet, they agree at at most one position.
def separated (L : List A) (P : List T) (E : A → T → V) : Prop :=
  ∀ f∈L, ∀ x∈L, f≠x → ∀ t∈P, ∀ u∈P, E x t=E f t → E x u=E f u → t=u

theorem meeting_count [DecidableEq V] (L : List A) (P : List T) (E : A → T → V)
    (hn : P.Nodup) (hs : separated L P E) (f x : A) (hf : f∈L) (hx : x∈L) (hne : f≠x) :
    (P.filter (fun t=> E x t == E f t)).length ≤ 1 := by
  apply count_le_one P hn
  intro t ht u hu ht' hu'
  exact hs f hf x hx hne t ht u hu (by simpa using ht') (by simpa using hu')

theorem meeting_weight [DecidableEq V] (L : List A) (P : List T) (E : A → T → V)
    (hn : P.Nodup) (hs : separated L P E) (f x : A) (hf : f∈L) (hx : x∈L) (hne : f≠x) (w : Nat) :
    ws P (fun t=>if E x t=E f t then w else 0) ≤ w := by
  have h := meeting_count L P E hn hs f x hf hx hne
  have he : ws P (fun t=>if E x t=E f t then w else 0) = (P.filter (fun t=>E x t == E f t)).length*w := by
    rw [←ws_const (P.filter (fun t=>E x t == E f t)) w,ws_filter]
    apply ws_congr
    intro t _; by_cases he : E x t=E f t <;> simp [he]
  rw [he]
  have hh := Nat.mul_le_mul_right w h
  simpa using hh

-- Every regular group of mass seven with weights at most six has neighbors.
-- At g+1 distinct positions, a weight-one map cannot meet enough others.
theorem no_weight_one [DecidableEq A] [DecidableEq V]
    (L : List A) (P : List T) (w : A → Nat) (E : A → T → V) (g : Nat)
    (hL : L.Nodup) (hP : P.Nodup) (hs : separated L P E)
    (hg : g≤6) (hm : ws L w=7*g) (hp : g+1≤P.length)
    (hr : ∀ t∈P, ∀ f∈L, gm L w E f t=7) (f : A) (hf : f∈L) : w f≠1 := by
  intro h1
  let rest := fun x=>if x=f then 0 else w x
  have hre : ws L rest + 1 = ws L w := by
    have hh : ws L rest + ws L (fun x=>if x=f then 1 else 0) = ws L w := by
      rw [←ws_add]
      apply ws_congr
      intro x _
      by_cases h : x=f
      · subst x; simp [rest,h1]
      · simp [rest,h]
    rw [ws_single L hL f hf] at hh
    exact hh
  have hrow : ∀ t∈P, ws L (fun x=>if x≠f ∧ E x t=E f t then w x else 0) = 6 := by
    intro t ht
    have hh := hr t ht f hf
    rw [gm_expand] at hh
    have he : ws L (fun x=>if x≠f ∧ E x t=E f t then w x else 0) + ws L (fun x=>if x=f then 1 else 0) =
        ws L (fun x=>if E x t=E f t then w x else 0) := by
      rw [←ws_add]
      apply ws_congr
      intro x _
      by_cases hx : x=f
      · subst x; simp [h1]
      · by_cases he : E x t=E f t <;> simp [hx,he]
    rw [ws_single L hL f hf,hh] at he
    omega
  have he : ws P (fun t=>ws L (fun x=>if x≠f ∧ E x t=E f t then w x else 0)) = 6*P.length := by
    rw [ws_congr P _ (fun _=>6) hrow,ws_const]; omega
  rw [ws_swap] at he
  have hb : ws L (fun x=>ws P (fun t=>if x≠f ∧ E x t=E f t then w x else 0)) ≤ ws L rest := by
    apply ws_mono
    intro x hx
    by_cases h : x=f
    · subst x; simp [rest,ws_zero]
    · simp [rest,h]
      exact meeting_weight L P E hP hs f x hf hx (Ne.symm h) (w x)
  rw [he] at hb
  omega

-- Given regular groups and no weights 1, every group has exactly one odd map.
theorem odd_group [DecidableEq V] (L : List A) (w : A → Nat) (E : A → T → V) (f : A) (t : T)
    (hw : ∀ x∈L, 2≤w x ∧ w x≤6) (hr : gm L w E f t=7) :
    ws L (fun x=>if odd w x=true ∧ E x t=E f t then 1 else 0)=1 := by
  have hh : ((group L E f t).filter (odd w)).length=1 := by
    apply odd_count_mass7 _ w
    · intro x hx
      exact hw x (List.mem_filter.mp hx).1
    · exact hr
  rw [←ws_count,group,ws_filter] at hh
  calc
    _ = ws L (fun x=>if E x t == E f t then (if odd w x then 1 else 0) else 0) := by
      apply ws_congr
      intro x _
      cases ho : odd w x <;> by_cases he : E x t=E f t <;> simp [ho,he]
    _ = 1 := by simpa [same] using hh

-- Main abstract theorem. Label each distinct map once and give it its actual
-- integer multiplicity. Any seven or more identical maps are handled separately.
theorem grouped_interpolation [DecidableEq A] [DecidableEq V]
    (L : List A) (P : List T) (w : A → Nat) (E : A → T → V) (g : Nat)
    (hL : L.Nodup) (hP : P.Nodup) (hs : separated L P E)
    (hg0 : 1≤g) (hg : g≤6) (hm : ws L w=7*g) (hp : g+1≤P.length)
    (hw : ∀ x∈L, 1≤w x ∧ w x≤6) (hr : ∀ t∈P, ∀ f∈L, gm L w E f t=7) : False := by
  have hw2 : ∀ x∈L, 2≤w x ∧ w x≤6 := by
    intro x hx
    have hn := no_weight_one L P w E g hL hP hs hg hm hp hr x hx
    have h := hw x hx
    omega
  have hnP : P≠[] := by intro h; rw [h] at hp; simp at hp
  obtain ⟨t,ht⟩ : ∃ t, t∈P := by cases P with
    | nil => contradiction
    | cons t ts => exact ⟨t,by simp⟩
  have hnL : L≠[] := by intro h; rw [h] at hm; simp [ws] at hm; omega
  obtain ⟨f,hf⟩ : ∃ f, f∈L := by cases L with
    | nil => contradiction
    | cons f fs => exact ⟨f,by simp⟩
  let oc := ws L (fun x=>if odd w x then 1 else 0)
  have ho : ∀ t∈P, ∀ f∈L, ws L (fun x=>if odd w x=true ∧ E x t=E f t then 1 else 0)=1 :=
    fun t ht f hf => odd_group L w E f t hw2 (hr t ht f hf)
  have hmass : 7*oc = ws L w := by
    calc
      _ = ws L (fun x=>if odd w x then 7 else 0) := by
        unfold oc; rw [←ws_mul]
        apply ws_congr
        intro x _; cases hx : odd w x <;> simp [hx]
      _ = ws L (fun x=>if odd w x then gm L w E x t else 0) := by
        apply ws_congr
        intro x hx; rw [hr t ht x hx]
      _ = ws L (fun x=>ws L (fun y=>if odd w x=true ∧ E y t=E x t then w y else 0)) := by
        apply ws_congr
        intro x _; rw [gm_expand]
        cases hx : odd w x
        · simp [hx,ws_zero]
        · simp [hx]
      _ = ws L (fun y=>ws L (fun x=>if odd w x=true ∧ E y t=E x t then w y else 0)) := ws_swap L L _
      _ = ws L (fun y=>w y) := by
        apply ws_congr
        intro y hy
        have he : ws L (fun x=>if odd w x=true ∧ E y t=E x t then w y else 0) =
            w y * ws L (fun x=>if odd w x=true ∧ E x t=E y t then 1 else 0) := by
          rw [←ws_mul]
          apply ws_congr
          intro x _; cases hx : odd w x <;> by_cases he : E y t=E x t <;> simp [hx,he,eq_comm]
        rw [he,ho t ht y hy,Nat.mul_one]
  have hoc : oc=g := by omega
  -- A group of total mass seven cannot consist solely of its unique odd map.
  have heven : ∃ f∈L, odd w f=false := by
    apply Classical.byContradiction
    intro hn
    have hall : ∀ x∈L, odd w x=true := by
      intro x hx; cases h : odd w x
      · exact False.elim (hn ⟨x,hx,h⟩)
      · rfl
    have hcnt : (group L E f t).length=1 := by
      have h := odd_count_mass7 (group L E f t) w (fun x hx=>hw2 x (List.mem_filter.mp hx).1) (hr t ht f hf)
      have he : ((group L E f t).filter (odd w)).length = (group L E f t).length := by
        rw [←List.countP_eq_length_filter]
        exact List.countP_eq_length.mpr (fun x hx=>hall x (List.mem_filter.mp hx).1)
      omega
    obtain ⟨x,hx⟩ := List.length_eq_one_iff.mp hcnt
    have hxL : x∈L := (List.mem_filter.mp (show x∈group L E f t from by rw [hx]; simp)).1
    have h := hr t ht f hf
    change ws (group L E f t) w=7 at h
    rw [hx,ws_cons] at h
    have hh := hw2 x hxL
    simp [ws] at h
    omega
  obtain ⟨v,hv,hev⟩ := heven
  have he : ws P (fun t=>ws L (fun x=>if odd w x=true ∧ E x t=E v t then 1 else 0))=P.length := by
    rw [ws_congr P _ (fun _=>1) (fun t ht=>ho t ht v hv),ws_const]; omega
  rw [ws_swap] at he
  have hb : ws L (fun x=>ws P (fun t=>if odd w x=true ∧ E x t=E v t then 1 else 0)) ≤ oc := by
    apply ws_mono
    intro x hx
    cases ho' : odd w x
    · simp [ho',ws_zero]
    · have hne : v≠x := by intro h; subst x; rw [hev] at ho'; contradiction
      simp [ho']
      exact meeting_weight L P E hP hs v x hv hx hne 1
  rw [he,hoc] at hb
  omega

#print axioms grouped_interpolation
#print axioms odd_count_mass7
#print axioms no_weight_one
end Interpolation66
