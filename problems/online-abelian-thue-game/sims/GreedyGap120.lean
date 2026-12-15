import Std.Tactic
set_option warningAsError true
set_option maxHeartbeats 2000000
namespace GreedyGap120
open List
variable {q : Nat}
abbrev W (q : Nat) := List (Fin q)

theorem pref_of_le {a b c : W q} (ha : a <+: c) (hb : b <+: c)
    (hlen : a.length ≤ b.length) : a <+: b := by
  have ea := List.prefix_iff_eq_take.mp ha
  have eb := List.prefix_iff_eq_take.mp hb
  apply List.prefix_iff_eq_take.mpr
  rw [eb, List.take_take, Nat.min_eq_left hlen]
  exact ea

theorem suff_of_le {a b c : W q} (ha : a <:+ c) (hb : b <:+ c)
    (hlen : a.length ≤ b.length) : a <:+ b := by
  have h := pref_of_le ha.reverse hb.reverse (by simpa using hlen)
  simpa using h.reverse

theorem count_pref {a b : W q} (h : a <+: b) (x : Fin q) :
    a.count x ≤ b.count x := h.sublist.count_le x
theorem count_suff {a b : W q} (h : a <:+ b) (x : Fin q) :
    a.count x ≤ b.count x := h.sublist.count_le x

def Hit (E : Fin q → Prop) (x : Fin q) (w : W q) : Prop :=
  ∀ y, E y → w.count y % 2 = if y = x then 1 else 0

theorem suffix_unique {E : Fin q → Prop} {x y : Fin q} {a s t : W q}
    (hx : E x) (hy : E y) (cx : a.count x ≤ 1) (cy : a.count y ≤ 1)
    (hs : s <:+ a) (ht : t <:+ a) (px : Hit E x s) (py : Hit E y t) :
    x = y := by
  by_cases he : x = y
  · exact he
  · exfalso
    have hsx := px x hx
    have hsy := px y hy
    have htx := py x hx
    have hty := py y hy
    simp [he, Ne.symm he] at hsx hsy htx hty
    by_cases h : s.length ≤ t.length
    · have h1 := count_suff (suff_of_le hs ht h) x
      have h2 := count_suff ht x
      omega
    · have h1 := count_suff (suff_of_le ht hs (by omega)) y
      have h2 := count_suff hs y
      omega

theorem prefix_unique {E : Fin q → Prop} {x y : Fin q} {a s t : W q}
    (hx : E x) (hy : E y) (cx : a.count x ≤ 1) (cy : a.count y ≤ 1)
    (hs : s <+: a) (ht : t <+: a) (px : Hit E x s) (py : Hit E y t) :
    x = y := by
  apply suffix_unique hx hy (a := a.reverse) (s := s.reverse) (t := t.reverse)
  · simpa using cx
  · simpa using cy
  · exact hs.reverse
  · exact ht.reverse
  · intro z hz
    simpa using px z hz
  · intro z hz
    simpa using py z hz

theorem one_cover (P : Fin q → Prop) (h : ∀ x y, P x → P y → x = y) :
    ∃ C : W q, C.length ≤ 1 ∧ ∀ x, P x → x ∈ C := by
  classical
  by_cases he : ∃ x, P x
  · obtain ⟨x,hx⟩ := he
    exact ⟨[x], by simp, fun y hy => by simpa using h y x hy hx⟩
  · exact ⟨[], by simp, fun x hx => False.elim (he ⟨x,hx⟩)⟩

theorem left_of_square {l r u v : W q} {t : Fin q}
    (h : l ++ [t] ++ r = u ++ v) :
    l <+: u ∨ ∃ Q : W q, Q <+: v ∧ l = u ++ Q := by
  have hl : l <+: u ++ v := ⟨[t] ++ r, by simpa [List.append_assoc] using h⟩
  by_cases hlen : l.length ≤ u.length
  · left
    exact pref_of_le hl ⟨v,rfl⟩ hlen
  · right
    have he := List.prefix_iff_eq_take.mp hl
    rw [List.take_append] at he
    have hh : u.length ≤ l.length := by omega
    rw [List.take_of_length_le hh] at he
    exact ⟨v.take (l.length-u.length), List.take_prefix _ _, he⟩

theorem simple_cover {l r u v : W q} {t : Fin q} {E : Fin q → Prop}
    (heq : l ++ [t] ++ r = u ++ v) (hp : u.Perm v)
    (hnone : ∀ y, E y → r.count y = 0) :
    ∃ C : W q, C.length ≤ 3 ∧ ∀ x, E x → u.count x = 1 →
      (∃ s, s <:+ l ∧ Hit E x s) → x ∈ C := by
  classical
  let P := fun x => E x ∧ u.count x = 1 ∧ ∃ s, s <:+ l ∧ Hit E x s
  suffices hh : ∃ C : W q, C.length ≤ 3 ∧ ∀ x, P x → x ∈ C by
    obtain ⟨C,hC,h⟩ := hh
    exact ⟨C,hC,fun x ex cx sx => h x ⟨ex,cx,sx⟩⟩
  rcases left_of_square heq with hlu | ⟨Q,hQ,hl⟩
  · obtain ⟨C,hC,h⟩ := one_cover P (by
      intro x y ⟨ex,cx,s,hs,px⟩ ⟨ey,cy,w,hw,py⟩
      exact suffix_unique ex ey (by have h := count_pref hlu x; omega) (by have h := count_pref hlu y; omega) hs hw px py (a:=l))
    exact ⟨C,by omega,h⟩
  · let Short := fun x => E x ∧ u.count x = 1 ∧ ∃ s, s <:+ Q ∧ Hit E x s
    let Long := fun x => E x ∧ u.count x = 1 ∧ x ≠ t ∧
      ∃ s, s <:+ l ∧ Q.length < s.length ∧ Hit E x s
    have hQcount : ∀ x, u.count x = 1 → Q.count x ≤ 1 := by
      intro x hx
      have h := count_pref hQ x
      have hh := hp.count_eq x
      omega
    obtain ⟨C,hC,hCs⟩ := one_cover Short (by
      intro x y ⟨ex,cx,s,hs,px⟩ ⟨ey,cy,w,hw,py⟩
      exact suffix_unique ex ey (hQcount x cx) (hQcount y cy) hs hw px py)
    have long_pref : ∀ x, Long x → ∃ a : W q, a <+: u ∧ Hit (fun y => E y ∧ y ≠ t) x a := by
      intro x ⟨ex,cx,hxt,s,hs,hlen,hhit⟩
      obtain ⟨a,ha⟩ := hs
      have hap : a <+: l := ⟨s,ha⟩
      have hlen2 : a.length ≤ u.length := by
        have h1 := congrArg List.length ha
        have h2 := congrArg List.length hl
        simp only [List.length_append] at h1 h2
        omega
      have ha' : a <+: u := pref_of_le (c:=l) hap (by rw [hl]; exact ⟨Q,rfl⟩) hlen2
      refine ⟨a,ha',?_⟩
      intro y ⟨ey,hyt⟩
      have hzero := hnone y ey
      have hperm := hp.count_eq y
      have hcount := congrArg (List.count y) heq
      have hspl := congrArg (List.count y) ha
      simp only [List.count_append] at hcount hspl
      have htzero : ([t] : W q).count y = 0 := by simp [Ne.symm hyt]
      rw [htzero] at hcount
      have hpar := hhit y ey
      omega
    obtain ⟨D,hD,hDs⟩ := one_cover Long (by
      intro x y hx hy
      obtain ⟨a,ha,pa⟩ := long_pref x hx
      obtain ⟨b,hb,pb⟩ := long_pref y hy
      exact prefix_unique ⟨hx.1,hx.2.2.1⟩ ⟨hy.1,hy.2.2.1⟩
        (by have h := hx.2.1; omega) (by have h := hy.2.1; omega) ha hb pa pb)
    refine ⟨C ++ D ++ [t], by simp; omega, ?_⟩
    intro x ⟨ex,cx,s,hs,hpx⟩
    by_cases hxt : x = t
    · simp [hxt]
    by_cases hlen : s.length ≤ Q.length
    · have hQs : Q <:+ l := ⟨u,hl.symm⟩
      have hsm := suff_of_le hs hQs hlen
      have hmem := hCs x ⟨ex,cx,s,hsm,hpx⟩
      simp [hmem]
    · have hmem := hDs x ⟨ex,cx,hxt,s,hs,(by omega),hpx⟩
      simp [hmem]


structure Witness (p : Nat) (L R : W q) (x : Fin q) where
  l : W q
  r : W q
  u : W q
  v : W q
  ls : l <:+ L
  rp : r <+: R
  eqn : l ++ [x] ++ r = u ++ v
  perm : u.Perm v
  pos : 0 < u.length
  cap : u.length ≤ p

def Blocked (p : Nat) (L R : W q) (x : Fin q) : Prop := Nonempty (Witness p L R x)

theorem Witness.count_eq {p : Nat} {L R : W q} {x : Fin q}
    (w : Witness p L R x) (y : Fin q) :
    w.l.count y + (if y = x then 1 else 0) + w.r.count y = 2 * w.u.count y := by
  have he := congrArg (List.count y) w.eqn
  have hp := w.perm.count_eq y
  have hsing : ([x] : W q).count y = if y = x then 1 else 0 := by
    by_cases h : y = x
    · simp [h]
    · simp [h, Ne.symm h]
  simp only [List.count_append] at he
  rw [hsing] at he
  omega

theorem Witness.left_count_le {p : Nat} {L R : W q} {x : Fin q}
    (w : Witness p L R x) (y : Fin q) : w.l.count y ≤ 2*w.u.count y := by
  have h := w.count_eq y
  omega

theorem Witness.right_count_le {p : Nat} {L R : W q} {x : Fin q}
    (w : Witness p L R x) (y : Fin q) : w.r.count y ≤ 2*w.u.count y := by
  have h := w.count_eq y
  omega

theorem Witness.hit {p : Nat} {L R : W q} {x : Fin q}
    (w : Witness p L R x) (E : Fin q → Prop)
    (h : ∀ y, E y → w.r.count y = 0) : Hit E x w.l := by
  intro y hy
  have he := w.count_eq y
  have hz := h y hy
  by_cases hh : y = x <;> simp [hh] at he hz ⊢ <;> omega

def Witness.rev {p : Nat} {L R : W q} {x : Fin q} (w : Witness p L R x) :
    Witness p R.reverse L.reverse x where
  l := w.r.reverse
  r := w.l.reverse
  u := w.v.reverse
  v := w.u.reverse
  ls := w.rp.reverse
  rp := w.ls.reverse
  eqn := by
    have h := congrArg List.reverse w.eqn
    simpa [List.reverse_append, List.append_assoc] using h
  perm := by
    apply List.perm_iff_count.mpr
    intro y
    simpa using (w.perm.count_eq y).symm
  pos := by have h := w.perm.length_eq; have hh := w.pos; simp; omega
  cap := by have h := w.perm.length_eq; have hh := w.cap; simp; omega

theorem max_nat (P : Nat → Prop) (M : Nat) (hn : ∃ n, P n)
    (hb : ∀ n, P n → n ≤ M) : ∃ m, P m ∧ ∀ n, P n → n ≤ m := by
  induction M with
  | zero =>
    obtain ⟨n,hn⟩ := hn
    exact ⟨n,hn,fun k hk => by have h := hb k hk; omega⟩
  | succ M ih =>
    classical
    by_cases h : P (M+1)
    · exact ⟨M+1,h,hb⟩
    · apply ih
      intro n hn
      have hh := hb n hn
      have hne : n ≠ M+1 := fun e => h (e ▸ hn)
      omega

theorem maximal_left {p : Nat} {L R : W q}
    (hn : ∃ x, Blocked p L R x) :
    ∃ (a : Fin q) (A : Witness p L R a),
      ∀ (x : Fin q) (w : Witness p L R x), w.l.length ≤ A.l.length := by
  let P := fun n => ∃ (a : Fin q) (A : Witness p L R a), A.l.length = n
  obtain ⟨m,⟨a,A,hm⟩,hmax⟩ := max_nat P L.length (by
    obtain ⟨x,⟨w⟩⟩ := hn
    exact ⟨w.l.length,x,w,rfl⟩) (by
      intro n ⟨x,w,e⟩
      rw [← e]
      exact w.ls.length_le)
  exact ⟨a,A,fun x w => by rw [hm]; exact hmax _ ⟨x,w,rfl⟩⟩

theorem maximal_right {p : Nat} {L R : W q}
    (hn : ∃ x, Blocked p L R x) :
    ∃ (a : Fin q) (A : Witness p L R a),
      ∀ (x : Fin q) (w : Witness p L R x), w.r.length ≤ A.r.length := by
  let P := fun n => ∃ (a : Fin q) (A : Witness p L R a), A.r.length = n
  obtain ⟨m,⟨a,A,hm⟩,hmax⟩ := max_nat P R.length (by
    obtain ⟨x,⟨w⟩⟩ := hn
    exact ⟨w.r.length,x,w,rfl⟩) (by
      intro n ⟨x,w,e⟩
      rw [← e]
      exact w.rp.length_le)
  exact ⟨a,A,fun x w => by rw [hm]; exact hmax _ ⟨x,w,rfl⟩⟩

theorem left_cover {p : Nat} {L R : W q} {a b : Fin q}
    (A : Witness p L R a) (B : Witness p L R b)
    (hmL : ∀ (x : Fin q) (w : Witness p L R x), w.l.length ≤ A.l.length)
    (hmR : ∀ (x : Fin q) (w : Witness p L R x), w.r.length ≤ B.r.length) :
    ∃ C : W q, C.length ≤ 3 ∧ ∀ x, Blocked p L R x →
      A.u.count x = 1 → B.u.count x = 0 → x ∈ C := by
  let E := fun y => B.u.count y = 0
  have hz : ∀ (x : Fin q) (w : Witness p L R x) (y : Fin q),
      E y → w.r.count y = 0 := by
    intro x w y hy
    have hc := count_pref (pref_of_le w.rp B.rp (hmR x w)) y
    have hB := B.right_count_le y
    dsimp [E] at hy
    omega
  obtain ⟨C,hC,h⟩ := simple_cover A.eqn A.perm (hz a A)
  refine ⟨C,hC,?_⟩
  intro x ⟨w⟩ hx hy
  exact h x hy hx ⟨w.l,suff_of_le w.ls A.ls (hmL x w),w.hit E (hz x w)⟩

def Witness.back {p : Nat} {L R : W q} {x : Fin q} (w : Witness p R.reverse L.reverse x) :
    Witness p L R x where
  l := w.rev.l
  r := w.rev.r
  u := w.rev.u
  v := w.rev.v
  ls := by simpa using w.rev.ls
  rp := by simpa using w.rev.rp
  eqn := w.rev.eqn
  perm := w.rev.perm
  pos := w.rev.pos
  cap := w.rev.cap

theorem right_cover {p : Nat} {L R : W q} {a b : Fin q}
    (A : Witness p L R a) (B : Witness p L R b)
    (hmL : ∀ (x : Fin q) (w : Witness p L R x), w.l.length ≤ A.l.length)
    (hmR : ∀ (x : Fin q) (w : Witness p L R x), w.r.length ≤ B.r.length) :
    ∃ C : W q, C.length ≤ 3 ∧ ∀ x, Blocked p L R x →
      A.u.count x = 0 → B.u.count x = 1 → x ∈ C := by
  have hmL' : ∀ (x : Fin q) (w : Witness p R.reverse L.reverse x),
      w.l.length ≤ B.rev.l.length := by
    intro x w
    have hw := hmR x w.back
    simpa [Witness.back,Witness.rev] using hw
  have hmR' : ∀ (x : Fin q) (w : Witness p R.reverse L.reverse x),
      w.r.length ≤ A.rev.r.length := by
    intro x w
    have hw := hmL x w.back
    simpa [Witness.back,Witness.rev] using hw
  obtain ⟨C,hC,h⟩ := left_cover B.rev A.rev hmL' hmR'
  refine ⟨C,hC,?_⟩
  intro x ⟨w⟩ hx hy
  apply h x ⟨w.rev⟩
  · have hh := B.perm.count_eq x
    simp [Witness.rev]
    omega
  · have hh := A.perm.count_eq x
    simp [Witness.rev]
    omega

theorem positive_support {p : Nat} {L R : W q} {a b : Fin q}
    (A : Witness p L R a) (B : Witness p L R b)
    (hmL : ∀ (x : Fin q) (w : Witness p L R x), w.l.length ≤ A.l.length)
    (hmR : ∀ (x : Fin q) (w : Witness p L R x), w.r.length ≤ B.r.length)
    {x : Fin q} (hx : Blocked p L R x) : 0 < A.u.count x + B.u.count x := by
  obtain ⟨w⟩ := hx
  have hl := count_suff (suff_of_le w.ls A.ls (hmL x w)) x
  have hr := count_pref (pref_of_le w.rp B.rp (hmR x w)) x
  have hA := A.left_count_le x
  have hB := B.right_count_le x
  have h := w.count_eq x
  simp at h
  omega

theorem sum_add_fun (xs : W q) (f g : Fin q → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_mono_fun (xs : W q) (f g : Fin q → Nat) (h : ∀ x, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons]; have hh := h x; omega

theorem count_indicator (xs : W q) (x : Fin q) :
    (xs.map (fun y => if y = x then 1 else 0)).sum = xs.count x := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases h : a = x
    · subst a; simp [ih,List.count_cons_self, Nat.add_comm]
    · simp [h,ih,List.count_cons_of_ne h]

theorem sum_zero (xs : W q) : (xs.map (fun _ => (0 : Nat))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem sum_count (w : W q) :
    ((List.finRange q).map (fun x => w.count x)).sum = w.length := by
  induction w with
  | nil => simp [sum_zero]
  | cons a w ih =>
    have he : (fun x : Fin q => (a :: w).count x) =
        (fun x => w.count x + if x = a then 1 else 0) := by
      funext x
      by_cases h : x = a
      · subst x; simp [List.count_cons_self]
      · simp [h,List.count_cons_of_ne (Ne.symm h)]
    rw [he,sum_add_fun,ih,count_indicator,List.Nodup.count (List.nodup_finRange q)]
    simp [List.mem_finRange]

theorem sum_filter_two (xs : W q) (P : Fin q → Prop) [DecidablePred P] :
    (xs.map (fun x => if P x then 2 else 0)).sum =
      2 * (xs.filter (fun x => decide (P x))).length := by
  induction xs with
  | nil => simp
  | cons a xs ih => by_cases h : P a <;> simp [h,ih] <;> omega

-- Uniform local bound: the number of crossing-square blocked letters is <= p+3.
theorem blocked_bound (p : Nat) (L R : W q) :
    ∀ [DecidablePred (Blocked p L R)], ((List.finRange q).filter (fun x => decide (Blocked p L R x))).length ≤ p+3 := by
  intro inst
  classical
  by_cases hn : ∃ x, Blocked p L R x
  · obtain ⟨a,A,hmL⟩ := maximal_left hn
    obtain ⟨b,B,hmR⟩ := maximal_right hn
    obtain ⟨C,hC,hleft⟩ := left_cover A B hmL hmR
    obtain ⟨D,hD,hright⟩ := right_cover A B hmL hmR
    have hpoint : ∀ x : Fin q, (if Blocked p L R x then 2 else 0) ≤
        A.u.count x + B.u.count x + C.count x + D.count x := by
      intro x
      by_cases hx : Blocked p L R x
      · simp [hx]
        have hpos := positive_support A B hmL hmR hx
        by_cases hge : 2 ≤ A.u.count x + B.u.count x
        · omega
        · by_cases hzero : A.u.count x = 0
          · have hy := hright x hx hzero (by omega)
            have hh := List.count_pos_iff.mpr hy
            omega
          · have hy := hleft x hx (by omega) (by omega)
            have hh := List.count_pos_iff.mpr hy
            omega
      · simp [hx]
    have hsum := sum_mono_fun (List.finRange q) _ _ hpoint
    rw [sum_filter_two, sum_add_fun, sum_add_fun, sum_add_fun,
      sum_count,sum_count,sum_count,sum_count] at hsum
    have ha := A.cap
    have hb := B.cap
    omega
  · have hnot : ∀ x : Fin q, ¬ Blocked p L R x := fun x hx => hn ⟨x,hx⟩
    have hf : (List.finRange q).filter (fun x => decide (Blocked p L R x)) = [] := by
      have hh : ∀ (xs : W q), (xs.filter (fun x => decide (Blocked p L R x))) = [] := by
        intro xs
        induction xs with
        | nil => rfl
        | cons a xs ih => simp [hnot a,ih]
      exact hh _
    rw [hf]
    simp

theorem exists_unblocked (p : Nat) (L R : W q) (h : p+3 < q) :
    ∃ x : Fin q, ¬ Blocked p L R x := by
  classical
  by_cases he : ∃ x : Fin q, ¬ Blocked p L R x
  · exact he
  · exfalso
    have hall : ∀ x : Fin q, Blocked p L R x := by
      intro x
      by_cases hx : Blocked p L R x
      · exact hx
      · exact False.elim (he ⟨x,hx⟩)
    have hb := blocked_bound p L R
    have hf : (List.finRange q).filter (fun x => decide (Blocked p L R x)) = List.finRange q :=
      List.filter_eq_self.mpr (fun x _ => by simp [hall x])
    rw [hf,List.length_finRange] at hb
    omega


-- The ordinary definition of bounded abelian-square avoidance.
def Safe (p : Nat) (w : W q) : Prop :=
  ¬ ∃ (u v : W q), 0 < u.length ∧ u.length ≤ p ∧ u.Perm v ∧ (u ++ v) <:+: w

theorem factor_split (L R a z b : W q) (x : Fin q)
    (h : a ++ z ++ b = L ++ [x] ++ R) :
    z <:+: L ∨ z <:+: R ∨
      ∃ (l r : W q), l <:+ L ∧ r <+: R ∧ z = l ++ [x] ++ r := by
  have ha : a <+: L ++ [x] ++ R := ⟨z ++ b, by simpa [List.append_assoc] using h⟩
  have haz : (a ++ z) <+: L ++ [x] ++ R := ⟨b,h⟩
  have hL : L <+: L ++ [x] ++ R := ⟨[x] ++ R, by simp [List.append_assoc]⟩
  have hLx : (L ++ [x]) <+: L ++ [x] ++ R := ⟨R,rfl⟩
  by_cases h1 : a.length + z.length ≤ L.length
  · left
    obtain ⟨c,hc⟩ := pref_of_le haz hL (by simp; omega)
    exact ⟨a,c,hc⟩
  · by_cases h2 : L.length < a.length
    · right; left
      obtain ⟨c,hc⟩ := pref_of_le hLx ha (by simp; omega)
      have hh : (L ++ [x]) ++ (c ++ z ++ b) = (L ++ [x]) ++ R := by
        simpa [← hc,List.append_assoc] using h
      exact ⟨c,b,List.append_cancel_left hh⟩
    · right; right
      obtain ⟨l,hl⟩ := pref_of_le ha hL (by omega)
      have hh : a ++ (z ++ b) = a ++ (l ++ [x] ++ R) := by
        simpa [← hl,List.append_assoc] using h
      have hh' := List.append_cancel_left hh
      have hlen : (l ++ [x]).length ≤ z.length := by
        have hle := congrArg List.length hl
        simp only [List.length_append] at hle
        simp; omega
      have hz : z <+: z ++ b := ⟨b,rfl⟩
      have hll : (l ++ [x]) <+: z ++ b := ⟨R,hh'.symm⟩
      obtain ⟨r,hr⟩ := pref_of_le hll hz hlen
      have he : (l ++ [x]) ++ (r ++ b) = (l ++ [x]) ++ R := by
        simpa [← hr,List.append_assoc] using hh'
      exact ⟨l,r,⟨a,hl⟩,⟨b,List.append_cancel_left he⟩,hr.symm⟩

theorem blocked_iff_unsafe (p : Nat) (L R : W q) (x : Fin q)
    (h : Safe p (L ++ R)) :
    Blocked p L R x ↔ ¬ Safe p (L ++ [x] ++ R) := by
  constructor
  · intro ⟨w⟩ hs
    obtain ⟨a,ha⟩ := w.ls
    obtain ⟨b,hb⟩ := w.rp
    apply hs
    refine ⟨w.u,w.v,w.pos,w.cap,w.perm,a,b,?_⟩
    calc
      a ++ (w.u ++ w.v) ++ b = a ++ (w.l ++ [x] ++ w.r) ++ b := by rw [w.eqn]
      _ = (a ++ w.l) ++ [x] ++ (w.r ++ b) := by simp [List.append_assoc]
      _ = L ++ [x] ++ R := by rw [ha,hb]
  · classical
    intro hs
    have hex : ∃ (u v : W q), 0 < u.length ∧ u.length ≤ p ∧
        u.Perm v ∧ (u ++ v) <:+: (L ++ [x] ++ R) := by
      by_cases he : ∃ (u v : W q), 0 < u.length ∧ u.length ≤ p ∧
          u.Perm v ∧ (u ++ v) <:+: (L ++ [x] ++ R)
      · exact he
      · exact False.elim (hs he)
    obtain ⟨u,v,hpos,hcap,hperm,a,b,hab⟩ := hex
    rcases factor_split L R a (u ++ v) b x hab with hleft | hright | ⟨l,r,hl,hr,he⟩
    · exact False.elim (h ⟨u,v,hpos,hcap,hperm,
        hleft.trans (List.IsPrefix.isInfix ⟨R,rfl⟩)⟩)
    · exact False.elim (h ⟨u,v,hpos,hcap,hperm,
        hright.trans (List.IsSuffix.isInfix ⟨L,rfl⟩)⟩)
    · exact ⟨⟨l,r,u,v,hl,hr,he.symm,hperm,hpos,hcap⟩⟩

-- The game-level greedy extension property, with literal factors and arbitrary gaps.
theorem greedy_insertion (p : Nat) (L R : W q)
    (hq : p+3 < q) (hs : Safe p (L ++ R)) :
    ∃ x : Fin q, Safe p (L ++ [x] ++ R) := by
  classical
  obtain ⟨x,hx⟩ := exists_unblocked p L R hq
  refine ⟨x,?_⟩
  by_cases h : Safe p (L ++ [x] ++ R)
  · exact h
  · exact False.elim (hx ((blocked_iff_unsafe p L R x hs).mpr h))

theorem safe_singleton (p : Nat) (x : Fin q) : Safe p [x] := by
  intro ⟨u,v,hu,hp,hperm,hfac⟩
  have hlen := hfac.sublist.length_le
  have heq := hperm.length_eq
  simp at hlen
  omega

#print axioms simple_cover
#print axioms blocked_bound
#print axioms blocked_iff_unsafe
#print axioms greedy_insertion
#print axioms safe_singleton
end GreedyGap120
