import Std
namespace FrasnayBridge22

def before (S : List Nat) (y : Nat) : Nat := (S.filter (fun z => z < y)).length
def after (S : List Nat) (x : Nat) : Nat := (S.filter (fun z => x < z)).length

def Visible (S : List Nat) (p q x y : Nat) : Prop :=
  x ∈ S ∧ y ∈ S ∧ x < y ∧ p ≤ before S y ∧ q ≤ after S x

def ILocal (S : List Nat) (p q : Nat) (f : Nat → Nat) : Prop :=
  ∀ x y, Visible S p q x y → f x < f y

def JLocal (S : List Nat) (r : Nat) (f : Nat → Nat) : Prop :=
  ILocal S r r f ∨ ∀ x y, Visible S r r x y → f y < f x

def InRange (S : List Nat) (t : Nat) : Prop := ∀ z ∈ S, z < t

def low (p x : Nat) : List Nat := List.range (p-1) ++ [max x (p-1)]
def high (t q y : Nat) : List Nat := min y (t-q) :: (List.range (q-1)).map (fun z => t-q+1+z)


theorem low_len (p x : Nat) (hp : 0 < p) : (low p x).length = p := by
  simp [low]; omega

theorem high_len (t q y : Nat) (hq : 0 < q) : (high t q y).length = q := by
  simp [high]; omega

theorem low_mem (p x z : Nat) : z ∈ low p x ↔ z < p-1 ∨ z = max x (p-1) := by
  simp [low]

theorem high_mem (t q y z : Nat) : z ∈ high t q y ↔ z = min y (t-q) ∨ ∃ k, k < q-1 ∧ t-q+1+k = z := by
  simp [high]

theorem low_nodup (p x : Nat) : (low p x).Nodup := by
  simp only [low, List.nodup_append, List.nodup_range, List.nodup_cons, List.not_mem_nil,
    List.nodup_nil, true_and, List.mem_range, List.mem_singleton]
  constructor
  · simp
  · intro a ha b hb; omega

theorem high_nodup (t q y : Nat) : (high t q y).Nodup := by
  rw [high, List.nodup_cons]
  constructor
  · intro h; obtain ⟨k,hk,h⟩ := List.mem_map.mp h; omega
  · unfold List.Nodup
    rw [List.pairwise_map]
    exact List.nodup_range.imp (by intro a b hab; omega)

theorem mem_low_self (p x : Nat) : x ∈ low p x := by
  rw [low_mem]; omega

theorem mem_high_self (t q y : Nat) (hy : y < t) (hq : 0 < q) : y ∈ high t q y := by
  rw [high_mem]
  by_cases h : y ≤ t-q
  · left; omega
  · right; exact ⟨y-(t-q+1),by omega,by omega⟩

theorem low_range (t p q x y z : Nat) (hxy : x < y) (_hy : y < t)
    (hpq : p+q ≤ t) (hpy : p ≤ y) (hxq : x < t-q) (hz : z ∈ low p x) :
    z < min y (t-q) := by
  rw [low_mem] at hz; omega

theorem high_range (t q y z : Nat) (hy : y < t) (hq : 0 < q) (hqt : q ≤ t)
    (hz : z ∈ high t q y) : min y (t-q) ≤ z ∧ z < t := by
  rw [high_mem] at hz
  rcases hz with h | ⟨k,hk,h⟩ <;> omega

theorem filter_partition_len (S : List Nat) (f : Nat → Bool) :
    (S.filter f).length + (S.filter (fun z => !f z)).length = S.length := by
  induction S with
  | nil => simp
  | cons a S ih => cases h : f a <;> simp [h] <;> omega

theorem witness (t m p q x y : Nat) (hp : 0 < p) (hq : 0 < q) (hm : p+q ≤ m)
    (ht : m ≤ t) (hxy : x < y) ( hy : y < t) (hpy : p ≤ y) (hxq : x < t-q) :
    ∃ S : List Nat, S.Nodup ∧ S.length = m ∧ InRange S t ∧ Visible S p q x y ∧
      (2 ≤ p → 0 ∈ S) ∧ (2 ≤ q → t-1 ∈ S) := by
  let L := low p x
  let H := high t q y
  let K := L ++ H
  have hL : L.length = p := low_len p x hp
  have hH : H.length = q := high_len t q y hq
  have hK : K.length = p+q := by simp [K,hL,hH]
  have hl (z : Nat) (hz : z ∈ L) : z < min y (t-q) := low_range t p q x y z hxy hy (by omega) hpy hxq hz
  have hh (z : Nat) (hz : z ∈ H) : min y (t-q) ≤ z ∧ z < t := high_range t q y z hy hq (by omega) hz
  have kn : K.Nodup := by
    apply List.nodup_append.mpr
    exact ⟨low_nodup p x, high_nodup t q y, by intro a ha b hb; have := hl a ha; have := hh b hb; omega⟩
  have kr : InRange K t := by
    intro z hz; rcases List.mem_append.mp hz with h | h
    · have := hl z h; omega
    · exact (hh z h).2
  let C := (List.range t).filter (fun z => !K.contains z)
  let D := (List.range t).filter (fun z => K.contains z)
  have hd : D.length ≤ K.length := by
    apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist List.nodup_range)
    intro z hz
    have h := (List.mem_filter.mp hz).2
    simpa using h
  have hc : D.length + C.length = t := by
    simpa [C,D] using filter_partition_len (List.range t) (fun z => K.contains z)
  let X := C.take (m-(p+q))
  let S := K ++ X
  have xl : X.length = m-(p+q) := by
    have : m-(p+q) ≤ C.length := by omega
    simp [X, List.length_take, Nat.min_eq_left this]
  have xr (z : Nat) (hz : z ∈ X) : z < t ∧ z ∉ K := by
    have h := List.mem_filter.mp (List.take_subset _ _ hz)
    simpa [List.mem_range] using h
  have sn : S.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨kn, List.Nodup.sublist (List.take_sublist _ _) (List.Nodup.sublist List.filter_sublist List.nodup_range), ?_⟩
    intro a ha b hb he; subst b; exact (xr a hb).2 ha
  have sr : InRange S t := by
    intro z hz; rcases List.mem_append.mp hz with h|h
    · exact kr z h
    · exact (xr z h).1
  have ls : L ⊆ S := by intro z hz; exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inl hz)))
  have hs : H ⊆ S := by intro z hz; exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr hz)))
  have hb : p ≤ before S y := by
    rw [← hL]
    apply List.Nodup.length_le_of_subset (low_nodup p x)
    intro z hz; apply List.mem_filter.mpr; refine ⟨ls hz, ?_⟩
    have := hl z hz; simp; omega
  have ha : q ≤ after S x := by
    rw [← hH]
    apply List.Nodup.length_le_of_subset (high_nodup t q y)
    intro z hz; apply List.mem_filter.mpr; refine ⟨hs hz, ?_⟩
    have := hh z hz; simp; omega
  refine ⟨S, sn, by simp [S,hK,xl]; omega, sr, ⟨ls (mem_low_self p x), hs (mem_high_self t q y hy hq), hxy, hb, ha⟩, ?_, ?_⟩
  · intro h; apply ls; rw [low_mem]; omega
  · intro h; apply hs; rw [high_mem]; right; exact ⟨q-2, by omega, by omega⟩


theorem filter_singleton_len (S : List Nat) (z : Nat) (hn : S.Nodup) (hz : z ∈ S) :
    (S.filter (fun a => a == z)).length = 1 := by
  have h : S.filter (fun a => a == z) = [z] := by
    induction S with
    | nil => simp at hz
    | cons a S ih =>
      obtain ⟨hna, hns⟩ := List.nodup_cons.mp hn
      by_cases he : a = z
      · subst a
        have hf : S.filter (fun a => a == z) = [] := by
          apply List.eq_nil_iff_forall_not_mem.mpr
          intro b hb
          have ⟨hbs,hbe⟩ := List.mem_filter.mp hb
          simp at hbe; subst b; exact hna hbs
        simp [hf]
      · have hz' : z ∈ S := by simpa [he, Ne.symm he] using hz
        simp [he, ih hns hz']
  simp [h]

theorem anchor_visible (S : List Nat) (t m r : Nat) (hn : S.Nodup) (hl : S.length = m)
    (hr : InRange S t) (h0 : 0 ∈ S) (h1 : t-1 ∈ S) (hm : 2*r ≤ m) (hr2 : 2 ≤ r) (ht : m ≤ t) :
    Visible S r r 0 (t-1) := by
  have hb : (S.filter (fun z => !(z < t-1))).length = 1 := by
    have he : S.filter (fun z => !(z < t-1)) = S.filter (fun z => z == t-1) := by
      apply List.filter_congr
      intro z hz
      have := hr z hz
      by_cases h : z = t-1 <;> by_cases hlt : z < t-1 <;> simp [h,hlt] <;> omega
    rw [he]; exact filter_singleton_len S (t-1) hn h1
  have ha : (S.filter (fun z => !(0 < z))).length = 1 := by
    have he : S.filter (fun z => !(0 < z)) = S.filter (fun z => z == 0) := by
      apply List.filter_congr
      intro z _; by_cases h : z = 0 <;> by_cases hlt : 0 < z <;> simp [h,hlt] <;> omega
    rw [he]; exact filter_singleton_len S 0 hn h0
  have hbb := filter_partition_len S (fun z => z < t-1)
  have haa := filter_partition_len S (fun z => 0 < z)
  refine ⟨h0,h1,by omega,?_,?_⟩
  · unfold before; omega
  · unfold after; omega

def FullI (t p q : Nat) (f : Nat → Nat) : Prop :=
  ∀ x y, x < y → y < t → p ≤ y → x < t-q → f x < f y

def FullJ (t r : Nat) (f : Nat → Nat) : Prop :=
  FullI t r r f ∨ ∀ x y, x < y → y < t → r ≤ y → x < t-r → f y < f x

theorem local_I_to_full (t m p q : Nat) (f : Nat → Nat) (hp : 0 < p) (hq : 0 < q)
    (hm : p+q ≤ m) (ht : m ≤ t)
    (h : ∀ S : List Nat, S.Nodup → S.length = m → InRange S t → ILocal S p q f) :
    FullI t p q f := by
  intro x y hxy hyt hpy hxq
  obtain ⟨S,hn,hl,hr,hv,_,_⟩ := witness t m p q x y hp hq hm ht hxy hyt hpy hxq
  exact h S hn hl hr x y hv

theorem local_J_to_full (t m r : Nat) (f : Nat → Nat) (hr : 2 ≤ r)
    (hm : 2*r ≤ m) (ht : m ≤ t)
    (h : ∀ S : List Nat, S.Nodup → S.length = m → InRange S t → JLocal S r f) :
    FullJ t r f := by
  have get (x y : Nat) (hxy : x < y) (hyt : y < t) (hry : r ≤ y) (hxr : x < t-r) :
      (f 0 < f (t-1) ∧ f x < f y) ∨ (f (t-1) < f 0 ∧ f y < f x) := by
    obtain ⟨S,hn,hl,hs,hv,h0,h1⟩ := witness t m r r x y (by omega) (by omega) (by omega) ht hxy hyt hry hxr
    have ha := anchor_visible S t m r hn hl hs (h0 hr) (h1 hr) hm hr ht
    rcases h S hn hl hs with hp | hp
    · exact Or.inl ⟨hp 0 (t-1) ha,hp x y hv⟩
    · exact Or.inr ⟨hp 0 (t-1) ha,hp x y hv⟩
  by_cases ha : f 0 < f (t-1)
  · left; intro x y hxy hyt hry hxr
    rcases get x y hxy hyt hry hxr with hp | hp
    · exact hp.2
    · omega
  · right; intro x y hxy hyt hry hxr
    rcases get x y hxy hyt hry hxr with hp | hp
    · omega
    · exact hp.2

#print axioms witness
#print axioms local_I_to_full
#print axioms local_J_to_full

/- Actual relative group membership on a finite subset, defined by its ranks. -/
def rk (S : List Nat) (f : Nat → Nat) (x : Nat) : Nat := (S.filter (fun z => f z < f x)).length
def up (S : List Nat) (f : Nat → Nat) (x : Nat) : Nat := (S.filter (fun z => f x < f z)).length

def MemberI (S : List Nat) (p q : Nat) (f : Nat → Nat) : Prop :=
  ∀ x ∈ S,
    (rk S id x < p ↔ rk S f x < p) ∧
    (S.length-q ≤ rk S id x ↔ S.length-q ≤ rk S f x) ∧
    (p ≤ rk S id x → rk S id x < S.length-q → rk S f x = rk S id x)

def InjectiveOn (S : List Nat) (f : Nat → Nat) : Prop := ∀ x ∈ S, ∀ y ∈ S, f x = f y → x = y

theorem rk_lt_of_lt (S : List Nat) (f : Nat → Nat) (x y : Nat)
    (hn : S.Nodup) (hx : x ∈ S) (hxy : f x < f y) : rk S f x < rk S f y := by
  have h := List.Nodup.length_le_of_subset
    (l₁ := x :: S.filter (fun z => f z < f x))
    (l₂ := S.filter (fun z => f z < f y))
    (by apply List.nodup_cons.mpr; exact ⟨by simp, List.Nodup.sublist List.filter_sublist hn⟩)
    (by intro z hz; apply List.mem_filter.mpr; rcases List.mem_cons.mp hz with he|hs
        · subst z; exact ⟨hx,by simpa using hxy⟩
        · have ⟨hzs,hlt⟩ := List.mem_filter.mp hs
          exact ⟨hzs, by simp at hlt ⊢; omega⟩)
  simp [rk] at h ⊢; omega

theorem rk_lt_iff (S : List Nat) (f : Nat → Nat) (x y : Nat)
    (hn : S.Nodup) (hx : x ∈ S) (hy : y ∈ S) : rk S f x < rk S f y ↔ f x < f y := by
  constructor
  · intro h
    by_cases hnlt : f x < f y
    · exact hnlt
    · by_cases he : f x = f y
      · unfold rk at h; rw [he] at h; omega
      · have h' := rk_lt_of_lt S f y x hn hy (by omega); omega
  · exact rk_lt_of_lt S f x y hn hx

theorem rk_up_count (S : List Nat) (f : Nat → Nat) (x : Nat) :
    rk S f x + up S f x + (S.filter (fun z => f z == f x)).length = S.length := by
  induction S with
  | nil => simp [rk,up]
  | cons a S ih =>
    by_cases h : f a < f x <;> by_cases he : f a = f x <;> by_cases hh : f x < f a <;>
      simp [rk,up,h,he,hh] at ih ⊢ <;> omega

theorem rk_up (S : List Nat) (f : Nat → Nat) (x : Nat) (hn : S.Nodup)
    (hx : x ∈ S) (hi : InjectiveOn S f) : rk S f x + up S f x + 1 = S.length := by
  have he : S.filter (fun z => f z == f x) = S.filter (fun z => z == x) := by
    apply List.filter_congr; intro z hz
    by_cases h : z = x
    · subst z; simp
    · have hh : f z ≠ f x := by intro hf; exact h (hi z hz x hx hf)
      simp only [beq_eq_false_iff_ne.mpr h, beq_eq_false_iff_ne.mpr hh]
  have h := rk_up_count S f x
  rw [he, filter_singleton_len S x hn hx] at h
  exact h

theorem rk_inj (S : List Nat) (f : Nat → Nat) (hn : S.Nodup) (hi : InjectiveOn S f) :
    InjectiveOn S (rk S f) := by
  intro x hx y hy he
  apply hi x hx y hy
  by_cases hne : f x = f y
  · exact hne
  · rcases Nat.lt_or_gt_of_ne hne with h|h
    · have := rk_lt_of_lt S f x y hn hx h; omega
    · have := rk_lt_of_lt S f y x hn hy h; omega

theorem rank_bound_subset (S A : List Nat) (f : Nat → Nat) (k : Nat)
    (hn : S.Nodup) (ha : A.Nodup) (hs : A ⊆ S) (hi : InjectiveOn S f)
    (hb : ∀ x ∈ A, rk S f x < k) : A.length ≤ k := by
  let B := A.map (rk S f)
  have hbn : B.Nodup := by
    unfold B List.Nodup
    rw [List.pairwise_map]
    exact ha.imp_of_mem (by intro a b hma hmb hne he; exact hne (rk_inj S f hn hi a (hs hma) b (hs hmb) he))
  have hsub : B ⊆ List.range k := by
    intro x hx; obtain ⟨a,ha,he⟩ := List.mem_map.mp hx
    rw [← he, List.mem_range]; exact hb a ha
  have := List.Nodup.length_le_of_subset hbn hsub
  simpa [B] using this

theorem reverse_rank_bound_subset (S A : List Nat) (f : Nat → Nat) (k : Nat)
    (hn : S.Nodup) (ha : A.Nodup) (hs : A ⊆ S) (hi : InjectiveOn S f)
    (hb : ∀ x ∈ A, up S f x < k) : A.length ≤ k := by
  let B := A.map (up S f)
  have hbn : B.Nodup := by
    unfold B List.Nodup; rw [List.pairwise_map]
    apply ha.imp_of_mem
    intro a b hma hmb hne he
    have h1 := rk_up S f a hn (hs hma) hi
    have h2 := rk_up S f b hn (hs hmb) hi
    exact hne (rk_inj S f hn hi a (hs hma) b (hs hmb) (by omega))
  have hsub : B ⊆ List.range k := by
    intro x hx; obtain ⟨a,ha,he⟩ := List.mem_map.mp hx
    rw [← he, List.mem_range]; exact hb a ha
  have := List.Nodup.length_le_of_subset hbn hsub
  simpa [B] using this

theorem visible_iff_ranks (S : List Nat) (p q x y : Nat) (hn : S.Nodup)
    (hx : x ∈ S) (hy : y ∈ S) : Visible S p q x y ↔
    rk S id x < rk S id y ∧ p ≤ rk S id y ∧ rk S id x < S.length-q := by
  have hi : InjectiveOn S id := by intro a _ b _ he; exact he
  have hc := rk_up S id x hn hx hi
  have hl := rk_lt_iff S id x y hn hx hy
  change rk S id x + after S x + 1 = S.length at hc
  change (rk S id x < rk S id y ↔ x < y) at hl
  change (x ∈ S ∧ y ∈ S ∧ x < y ∧ p ≤ rk S id y ∧ q ≤ after S x) ↔ _
  rw [← hl]; simp [hx,hy]; omega


theorem ranks_perm_range (S : List Nat) (f : Nat → Nat) (hn : S.Nodup) (hi : InjectiveOn S f) :
    (S.map (rk S f)).Perm (List.range S.length) := by
  let B := S.map (rk S f)
  have hbn : B.Nodup := by
    unfold B List.Nodup; rw [List.pairwise_map]
    exact hn.imp_of_mem (by intro a b ha hb hne he; exact hne (rk_inj S f hn hi a ha b hb he))
  have hsub : B ⊆ List.range S.length := by
    intro x hx; obtain ⟨a,ha,he⟩ := List.mem_map.mp hx
    rw [← he,List.mem_range]
    have := rk_up S f a hn ha hi; omega
  have heq : ∀ a, a ∈ B ↔ a ∈ List.range S.length := by
    intro a; constructor
    · intro ha; exact hsub ha
    · intro ha; by_cases hb : a ∈ B
      · exact hb
      · have ht := List.Nodup.length_le_of_subset (l₁ := a :: B)
          (l₂ := List.range S.length) (List.nodup_cons.mpr ⟨hb,hbn⟩)
          (by intro z hz; rcases List.mem_cons.mp hz with he|hs
              · subst z; exact ha
              · exact hsub hs)
        simp [B] at ht; omega
  apply List.perm_iff_count.mpr
  intro a; rw [List.Nodup.count hbn,List.Nodup.count List.nodup_range]
  simp [heq a]

theorem range_filter_len (n k : Nat) : ((List.range n).filter (fun z => z < k)).length = min n k := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ,List.filter_append,List.length_append,ih]
    by_cases h : n < k
    · simp [h]; omega
    · simp [h]; omega

theorem low_count (S : List Nat) (f : Nat → Nat) (k : Nat) (hn : S.Nodup) (hi : InjectiveOn S f) :
    (S.filter (fun z => rk S f z < k)).length = min S.length k := by
  have h := (ranks_perm_range S f hn hi).filter (fun z => z < k)
  rw [List.filter_map] at h
  have hl := h.length_eq
  simpa [range_filter_len, Function.comp_def] using hl

theorem high_count (S : List Nat) (f : Nat → Nat) (q : Nat) (hn : S.Nodup) (hi : InjectiveOn S f)
    (hq : q ≤ S.length) : (S.filter (fun z => S.length-q ≤ rk S f z)).length = q := by
  have h := filter_partition_len S (fun z => rk S f z < S.length-q)
  rw [low_count S f _ hn hi, Nat.min_eq_right (by omega)] at h
  have he : S.filter (fun z => !(rk S f z < S.length-q)) = S.filter (fun z => S.length-q ≤ rk S f z) := by
    apply List.filter_congr; intro z _
    by_cases h1 : rk S f z < S.length-q <;> simp [h1, Nat.le_of_not_gt] <;> omega
  rw [he] at h; omega


theorem member_I_iff_local (S : List Nat) (p q : Nat) (f : Nat → Nat) (hn : S.Nodup)
    (hi : InjectiveOn S f) (hpq : p+q ≤ S.length) : MemberI S p q f ↔ ILocal S p q f := by
  have hid : InjectiveOn S id := by intro a _ b _ he; exact he
  constructor
  · intro hm x y hv
    have hx := hv.1
    have hy := hv.2.1
    have hr := (visible_iff_ranks S p q x y hn hx hy).mp hv
    obtain ⟨hlx,hhx,hix⟩ := hm x hx
    obtain ⟨hly,hhy,hiy⟩ := hm y hy
    apply (rk_lt_iff S f x y hn hx hy).mp
    by_cases h1 : rk S id x < p
    · have h2 := hlx.mp h1
      have h3 : ¬ rk S f y < p := by intro h; have := hly.mpr h; omega
      omega
    · have he := hix (by omega) hr.2.2
      by_cases h2 : S.length-q ≤ rk S id y
      · have := hhy.mp h2; omega
      · have := hiy hr.2.1 (by omega); omega
  · intro h
    have lowf (x : Nat) (hx : x ∈ S) (hl : rk S id x < p) : rk S f x < p := by
      let A := x :: S.filter (fun z => f z < f x)
      have ha : A.Nodup := List.nodup_cons.mpr ⟨by simp, List.Nodup.sublist List.filter_sublist hn⟩
      have hs : A ⊆ S.filter (fun z => rk S id z < p) := by
        intro z hz
        apply List.mem_filter.mpr
        rcases List.mem_cons.mp hz with he|hs
        · subst z; exact ⟨hx,by simpa using hl⟩
        · obtain ⟨hz,hfz⟩ := List.mem_filter.mp hs
          refine ⟨hz,?_⟩
          by_cases hza : rk S id z < p
          · simpa using hza
          · have hv := (visible_iff_ranks S p q x z hn hx hz).mpr (by omega)
            have := h x z hv
            simp at hfz; omega
      have hlen := List.Nodup.length_le_of_subset ha hs
      rw [low_count S id p hn hid, Nat.min_eq_right (by omega)] at hlen
      change rk S f x + 1 ≤ p at hlen
      omega
    have highf (x : Nat) (hx : x ∈ S) (hh : S.length-q ≤ rk S id x) : S.length-q ≤ rk S f x := by
      let A := x :: S.filter (fun z => f x < f z)
      have ha : A.Nodup := List.nodup_cons.mpr ⟨by simp, List.Nodup.sublist List.filter_sublist hn⟩
      have hs : A ⊆ S.filter (fun z => S.length-q ≤ rk S id z) := by
        intro z hz
        apply List.mem_filter.mpr
        rcases List.mem_cons.mp hz with he|hs
        · subst z; exact ⟨hx,by simpa using hh⟩
        · obtain ⟨hz,hfz⟩ := List.mem_filter.mp hs
          refine ⟨hz,?_⟩
          by_cases hza : S.length-q ≤ rk S id z
          · simpa using hza
          · have hv := (visible_iff_ranks S p q z x hn hz hx).mpr (by omega)
            have := h z x hv
            simp at hfz; omega
      have hlen := List.Nodup.length_le_of_subset ha hs
      rw [high_count S id q hn hid (by omega)] at hlen
      change up S f x + 1 ≤ q at hlen
      have := rk_up S f x hn hx hi; omega
    intro x hx
    refine ⟨⟨lowf x hx,?_⟩,⟨highf x hx,?_⟩,?_⟩
    · intro hfx
      by_cases hax : rk S id x < p
      · exact hax
      · let A := x :: S.filter (fun z => rk S id z < p)
        have ha : A.Nodup := List.nodup_cons.mpr ⟨by simp [hax], List.Nodup.sublist List.filter_sublist hn⟩
        have hs : A ⊆ S.filter (fun z => rk S f z < p) := by
          intro z hz; apply List.mem_filter.mpr
          rcases List.mem_cons.mp hz with he|hs
          · subst z; exact ⟨hx,by simpa using hfx⟩
          · obtain ⟨hz,hlz⟩ := List.mem_filter.mp hs
            exact ⟨hz,by simpa using lowf z hz (by simpa using hlz)⟩
        have hlen := List.Nodup.length_le_of_subset ha hs
        simp [A,low_count S id p hn hid,low_count S f p hn hi] at hlen
        omega
    · intro hfx
      by_cases hax : S.length-q ≤ rk S id x
      · exact hax
      · let A := x :: S.filter (fun z => S.length-q ≤ rk S id z)
        have ha : A.Nodup := List.nodup_cons.mpr ⟨by intro h; exact hax (by simpa using (List.mem_filter.mp h).2), List.Nodup.sublist List.filter_sublist hn⟩
        have hs : A ⊆ S.filter (fun z => S.length-q ≤ rk S f z) := by
          intro z hz; apply List.mem_filter.mpr
          rcases List.mem_cons.mp hz with he|hs
          · subst z; exact ⟨hx,by simpa using hfx⟩
          · obtain ⟨hz,hlz⟩ := List.mem_filter.mp hs
            exact ⟨hz,by simpa using highf z hz (by simpa using hlz)⟩
        have hlen := List.Nodup.length_le_of_subset ha hs
        change (S.filter (fun z => S.length-q ≤ rk S id z)).length + 1 ≤ (S.filter (fun z => S.length-q ≤ rk S f z)).length at hlen
        rw [high_count S id q hn hid (by omega),high_count S f q hn hi (by omega)] at hlen
        omega
    · intro hlow hhigh
      unfold rk
      congr 1
      apply List.filter_congr
      intro z hz
      by_cases h1 : z = x
      · subst z; simp
      · rcases Nat.lt_or_gt_of_ne h1 with hzx|hxz
        · have hzrk := rk_lt_of_lt S id z x hn hz hzx
          have hv := (visible_iff_ranks S p q z x hn hz hx).mpr (by omega)
          have := h z x hv
          simp [this,hzx]
        · have hzrk := rk_lt_of_lt S id x z hn hx hxz
          have hv := (visible_iff_ranks S p q x z hn hx hz).mpr (by omega)
          have hlt := h x z hv
          have h1 : ¬ f z < f x := by omega
          have h2 : ¬ z < x := by omega
          simp [h1,h2]

#print axioms member_I_iff_local

theorem rank_range (t x : Nat) (hx : x < t) : rk (List.range t) id x = x := by
  change ((List.range t).filter (fun z => z < x)).length = x
  rw [range_filter_len,Nat.min_eq_right (by omega)]

theorem full_I_iff_range (t p q : Nat) (f : Nat → Nat) : FullI t p q f ↔ ILocal (List.range t) p q f := by
  constructor
  · intro h x y hv
    have hx := hv.1
    have hy := hv.2.1
    have hxt := List.mem_range.mp hx
    have hyt := List.mem_range.mp hy
    have hv' := (visible_iff_ranks _ p q x y List.nodup_range hx hy).mp hv
    rw [rank_range t x hxt, rank_range t y hyt,List.length_range] at hv'
    exact h x y hv'.1 hyt hv'.2.1 hv'.2.2
  · intro h x y hxy hyt hpy hxq
    have hx := List.mem_range.mpr (show x < t by omega)
    have hy := List.mem_range.mpr hyt
    apply h x y
    apply (visible_iff_ranks _ p q x y List.nodup_range hx hy).mpr
    rw [rank_range t x (by omega),rank_range t y hyt,List.length_range]
    exact ⟨hxy,hpy,hxq⟩

theorem visible_to_range (S : List Nat) (t p q x y : Nat) (hn : S.Nodup)
    (hr : InRange S t) (hv : Visible S p q x y) : Visible (List.range t) p q x y := by
  obtain ⟨hx,hy,hxy,hp,hq⟩ := hv
  have hsub : S ⊆ List.range t := by intro z hz; exact List.mem_range.mpr (hr z hz)
  have sub_before : before S y ≤ before (List.range t) y := by
    apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist hn)
    intro z hz; obtain ⟨h1,h2⟩ := List.mem_filter.mp hz
    exact List.mem_filter.mpr ⟨hsub h1,h2⟩
  have sub_after : after S x ≤ after (List.range t) x := by
    apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist hn)
    intro z hz; obtain ⟨h1,h2⟩ := List.mem_filter.mp hz
    exact List.mem_filter.mpr ⟨hsub h1,h2⟩
  exact ⟨hsub hx,hsub hy,hxy,by omega,by omega⟩

def rev (t : Nat) (f : Nat → Nat) (x : Nat) : Nat := t-1-f x

def MemberJ (S : List Nat) (t r : Nat) (f : Nat → Nat) : Prop :=
  MemberI S r r f ∨ MemberI S r r (rev t f)

theorem reverse_compare (t : Nat) (f : Nat → Nat) (x y : Nat) (hx : f x < t) (hy : f y < t) :
    rev t f x < rev t f y ↔ f y < f x := by unfold rev; omega

theorem member_J_iff_local (S : List Nat) (t r : Nat) (f : Nat → Nat) (hn : S.Nodup)
    (hi : InjectiveOn S f) (hb : ∀ x ∈ S, f x < t) (hr : 2*r ≤ S.length) :
    MemberJ S t r f ↔ JLocal S r f := by
  have hir : InjectiveOn S (rev t f) := by
    intro x hx y hy he; apply hi x hx y hy
    have h1 := hb x hx; have h2 := hb y hy
    unfold rev at he; omega
  unfold MemberJ JLocal
  rw [member_I_iff_local S r r f hn hi (by omega),member_I_iff_local S r r (rev t f) hn hir (by omega)]
  constructor
  · intro h; rcases h with h|h
    · exact Or.inl h
    · right; intro x y hv
      exact (reverse_compare t f x y (hb x hv.1) (hb y hv.2.1)).mp (h x y hv)
  · intro h; rcases h with h|h
    · exact Or.inl h
    · right; intro x y hv
      exact (reverse_compare t f x y (hb x hv.1) (hb y hv.2.1)).mpr (h x y hv)

theorem source_I_compat_iff (t m p q : Nat) (f : Nat → Nat) (hp : 0 < p) (hq : 0 < q)
    (hm : p+q ≤ m) (ht : m ≤ t) (hi : InjectiveOn (List.range t) f) :
    (∀ S : List Nat, S.Nodup → S.length = m → InRange S t → MemberI S p q f) ↔
    MemberI (List.range t) p q f := by
  have hpq : p+q ≤ (List.range t).length := by simp; omega
  rw [member_I_iff_local _ p q f List.nodup_range hi hpq]
  constructor
  · intro h
    apply (full_I_iff_range t p q f).mp
    apply local_I_to_full t m p q f hp hq hm ht
    intro S hn hl hs
    have hif : InjectiveOn S f := by intro x hx y hy he; exact hi x (List.mem_range.mpr (hs x hx)) y (List.mem_range.mpr (hs y hy)) he
    exact (member_I_iff_local S p q f hn hif (by omega)).mp (h S hn hl hs)
  · intro h S hn hl hs
    have hif : InjectiveOn S f := by intro x hx y hy he; exact hi x (List.mem_range.mpr (hs x hx)) y (List.mem_range.mpr (hs y hy)) he
    apply (member_I_iff_local S p q f hn hif (by omega)).mpr
    intro x y hv; exact h x y (visible_to_range S t p q x y hn hs hv)

theorem full_J_iff_range (t r : Nat) (f : Nat → Nat) : FullJ t r f ↔ JLocal (List.range t) r f := by
  unfold FullJ JLocal
  rw [full_I_iff_range t r r f]
  constructor
  · intro h; rcases h with h|h
    · exact Or.inl h
    · right; intro x y hv
      have hx := hv.1; have hy := hv.2.1
      have hxt := List.mem_range.mp hx; have hyt := List.mem_range.mp hy
      have hv' := (visible_iff_ranks _ r r x y List.nodup_range hx hy).mp hv
      rw [rank_range t x hxt,rank_range t y hyt,List.length_range] at hv'
      exact h x y hv'.1 hyt hv'.2.1 hv'.2.2
  · intro h; rcases h with h|h
    · exact Or.inl h
    · right; intro x y hxy hyt hry hxr
      have hx := List.mem_range.mpr (show x < t by omega)
      have hy := List.mem_range.mpr hyt
      apply h x y
      apply (visible_iff_ranks _ r r x y List.nodup_range hx hy).mpr
      rw [rank_range t x (by omega),rank_range t y hyt,List.length_range]
      exact ⟨hxy,hry,hxr⟩

theorem source_J_compat_iff (t m r : Nat) (f : Nat → Nat) (hr : 2 ≤ r) (hm : 2*r ≤ m)
    (ht : m ≤ t) (hi : InjectiveOn (List.range t) f) (hb : ∀ x < t, f x < t) :
    (∀ S : List Nat, S.Nodup → S.length = m → InRange S t → MemberJ S t r f) ↔
    MemberJ (List.range t) t r f := by
  have hrt : 2*r ≤ (List.range t).length := by simp; omega
  rw [member_J_iff_local _ t r f List.nodup_range hi (by intro x hx; exact hb x (List.mem_range.mp hx)) hrt]
  constructor
  · intro h
    apply (full_J_iff_range t r f).mp
    apply local_J_to_full t m r f hr hm ht
    intro S hn hl hs
    have hif : InjectiveOn S f := by intro x hx y hy he; exact hi x (List.mem_range.mpr (hs x hx)) y (List.mem_range.mpr (hs y hy)) he
    exact (member_J_iff_local S t r f hn hif (by intro x hx; exact hb x (hs x hx)) (by omega)).mp (h S hn hl hs)
  · intro h S hn hl hs
    have hif : InjectiveOn S f := by intro x hx y hy he; exact hi x (List.mem_range.mpr (hs x hx)) y (List.mem_range.mpr (hs y hy)) he
    apply (member_J_iff_local S t r f hn hif (by intro x hx; exact hb x (hs x hx)) (by omega)).mpr
    rcases h with h|h
    · left; intro x y hv; exact h x y (visible_to_range S t r r x y hn hs hv)
    · right; intro x y hv; exact h x y (visible_to_range S t r r x y hn hs hv)

#print axioms source_I_compat_iff
#print axioms source_J_compat_iff
end FrasnayBridge22
