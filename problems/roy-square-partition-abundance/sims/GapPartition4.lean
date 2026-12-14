import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace GapPartition4

-- A partition with implicit ones: a decreasing list of the parts from B.
def Good (B : Nat → Prop) (n : Nat) (xs : List Nat) : Prop :=
  xs.Pairwise (· ≥ ·) ∧ (∀ x ∈ xs, B x) ∧ xs.sum ≤ n

-- Greedily take the longest prefix with total weight at most n.
def cut (n : Nat) : List Nat → List Nat × List Nat
  | [] => ([], [])
  | b :: bs => if b ≤ n then
      let p := cut (n-b) bs
      (b :: p.1, p.2)
    else ([], b :: bs)

theorem cut_spec (n : Nat) (xs : List Nat) :
    let (L,W) := cut n xs
    xs = L ++ W ∧ L.sum ≤ n ∧ (∀ b V, W = b :: V → n - L.sum < b) := by
  induction xs generalizing n with
  | nil => simp [cut]
  | cons b bs ih =>
    by_cases h : b ≤ n
    · have h' := ih (n-b)
      cases e : cut (n-b) bs with
      | mk L W =>
        simp [e] at h'
        simp only [cut, ite_eq_left h, e, List.cons_append, List.cons.injEq, true_and, List.sum_cons]
        refine ⟨h'.1, ?_, ?_⟩
        · omega
        · intro c V hc
          have hh := h'.2.2 c V hc
          omega
    · simp [cut, h]
      omega

theorem sum_replicate_nat (j b : Nat) : (List.replicate j b).sum = j*b := by
  induction j with
  | zero => simp
  | succ j ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem replicate_sorted (j b : Nat) : (List.replicate j b).Pairwise (· ≥ ·) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [List.replicate_succ, List.pairwise_cons]
    refine ⟨?_,ih⟩
    intro x hx
    exact (List.mem_replicate.mp hx).2 ▸ Nat.le_refl b

def pad (b0 b y : Nat) : Nat := if b0 < b then y / b0 - 1 else 0

def left (n b0 b : Nat) (L : List Nat) : List Nat :=
  L ++ List.replicate (pad b0 b (n-L.sum)) b0

def recover (n b0 : Nat) (U : List Nat) : List Nat :=
  if b0 ≤ n-U.sum then U.filter (fun x => decide (b0 < x)) else U

-- The padding is affordable, and a padded crossing leaves at least b0 ones.
theorem pad_bound (b0 b y : Nat) : pad b0 b y * b0 ≤ y := by
  unfold pad
  split
  · have h := Nat.mul_div_le y b0
    have hh := Nat.mul_le_mul_right b0 (Nat.sub_le (y/b0) 1)
    rw [Nat.mul_comm b0 (y/b0)] at h
    omega
  · simp

theorem pad_big_residual (b0 b y : Nat) (hb0 : 0 < b0) (hb : b0 < b)
    (hy : b0 ≤ y) : pad b0 b y * b0 + b0 ≤ y := by
  unfold pad
  rw [ite_eq_left hb]
  have hq := Nat.div_pos hy hb0
  have h := Nat.mul_div_le y b0
  rw [Nat.mul_comm b0 (y/b0)] at h
  have he : y/b0-1+1 = y/b0 := by omega
  have he' := congrArg (fun x => x*b0) he
  rw [Nat.add_mul, Nat.one_mul] at he'
  omega

theorem pad_small (b0 b y : Nat) (hy : y < b0) : pad b0 b y = 0 := by
  simp [pad, Nat.div_eq_of_lt hy]

theorem left_sum_le (n b0 b : Nat) (L : List Nat) (hL : L.sum ≤ n) :
    (left n b0 b L).sum ≤ n := by
  rw [left, List.sum_append, sum_replicate_nat]
  have h := pad_bound b0 b (n-L.sum)
  omega

theorem recover_left (n b0 b : Nat) (L : List Nat) (hb0 : 0 < b0) (hmin : b0 ≤ b)
    (hL : L.sum ≤ n) (hy : n-L.sum < b) (hord : ∀ x ∈ L, b ≤ x) :
    recover n b0 (left n b0 b L) = L := by
  by_cases hbig : b0 < b
  · by_cases hry : b0 ≤ n-L.sum
    · have hres := pad_big_residual b0 b (n-L.sum) hb0 hbig hry
      have hres' : b0 ≤ n-(left n b0 b L).sum := by
        rw [left, List.sum_append, sum_replicate_nat]
        omega
      rw [recover, ite_eq_left hres', left, List.filter_append, List.filter_replicate]
      have hf : L.filter (fun x => decide (b0 < x)) = L := by
        apply List.filter_eq_self.mpr
        intro x hx
        simp only [decide_eq_true_eq]
        have h := hord x hx
        omega
      simp [hf]
    · have hp := pad_small b0 b (n-L.sum) (by omega)
      have hleft : left n b0 b L = L := by simp [left,hp]
      simp [recover,hleft,hry]
  · have hb : b = b0 := by omega
    have hp : pad b0 b (n-L.sum) = 0 := by simp [pad,hbig]
    have hleft : left n b0 b L = L := by simp [left,hp]
    have hry : ¬b0 ≤ n-L.sum := by omega
    simp [recover,hleft,hry]

-- Encode crossing part by its interval of width g, reserving 0 for no crossing.
def tag (V : List Nat) : Nat := if V = [] then 1 else 0

def code (g y b : Nat) (V : List Nat) : Nat := (b-y-1)/g + tag V

theorem code_interval_injective (B : Nat → Prop) (g y b c : Nat) (V : List Nat)
    (hg : 0 < g) (hgap : ∀ x z, B x → B z → x < z → x+g ≤ z)
    (hb : B b) (hc : B c) (hyb : y < b) (hyc : y < c)
    (he : code g y b V = code g y c V) : b = c := by
  unfold code at he
  have heq : (b-y-1)/g = (c-y-1)/g := by omega
  have h1 := (Nat.div_eq_iff hg).mp heq
  have h2 := (Nat.div_eq_iff hg).mp (rfl : (c-y-1)/g = (c-y-1)/g)
  by_cases hn : b = c
  · exact hn
  rcases Nat.lt_or_gt_of_ne hn with h | h
  · have hh := hgap b c hb hc h
    omega
  · have hh := hgap c b hc hb h
    omega

theorem capacity (a R x : Nat) (ha : 2 ≤ a) (hx : x < R) : x/(2*a-1) ≤ R/a := by
  exact Nat.le_trans (Nat.div_le_div_left (by omega) (by omega)) (Nat.div_le_div_right (by omega))

theorem capacity_reserved (a R x : Nat) (ha : 2 ≤ a) (hR : a ≤ R) (hx : x < R) :
    x/(2*a-1)+1 ≤ R/a := by
  have hq := Nat.div_pos hR (by omega : 0<a)
  have hm := Nat.mod_lt R (by omega : 0<a)
  have hdiv := Nat.div_add_mod R a
  have hmul := Nat.mul_le_mul_right (a-1) (show 1 ≤ R/a by omega)
  rw [Nat.one_mul] at hmul
  have hg : 2*a-1 = a+(a-1) := by omega
  have he : (R/a)*(2*a-1) = a*(R/a)+(R/a)*(a-1) := by
    rw [hg,Nat.mul_add,Nat.mul_comm (R/a) a]
  have hh : x < (R/a)*(2*a-1) := by omega
  have h := (Nat.div_lt_iff_lt_mul (by omega : 0 < 2*a-1)).mpr hh
  omega

structure Packet where
  U : List Nat
  V : List Nat
  k : Nat
  deriving DecidableEq

def encode (a b0 n : Nat) (xs : List Nat) : Packet :=
  let (L,W) := cut n xs
  match W with
  | [] => ⟨L,[],0⟩
  | b::V => ⟨left n b0 b L,V,code (2*a-1) (n-L.sum) b V⟩

-- Elementary consequences of splitting an admissible list at one crossing.
theorem good_cross (B : Nat → Prop) (N : Nat) (L V : List Nat) (b : Nat)
    (h : Good B N (L ++ b::V)) :
    L.Pairwise (· ≥ ·) ∧ V.Pairwise (· ≥ ·) ∧
    (∀ x ∈ L, B x) ∧ (∀ x ∈ V, B x) ∧ B b ∧
    (∀ x ∈ L, b ≤ x) ∧ L.sum+b+V.sum ≤ N := by
  rcases h with ⟨hs,hm,hw⟩
  rw [List.pairwise_append,List.pairwise_cons] at hs
  refine ⟨hs.1,hs.2.1.2,?_,?_,?_,?_,?_⟩
  · intro x hx; exact hm x (List.mem_append.mpr (Or.inl hx))
  · intro x hx; exact hm x (List.mem_append.mpr (Or.inr (List.mem_cons.mpr (Or.inr hx))))
  · exact hm b (List.mem_append.mpr (Or.inr (List.mem_cons_self ..)))
  · intro x hx; exact hs.2.2 x hx b (List.mem_cons_self ..)
  · rw [List.sum_append,List.sum_cons] at hw
    omega

-- The map's range lies in the product of the two literal partition sets.
theorem encode_good (B : Nat → Prop) (a b0 n m : Nat) (ha : 2 ≤ a) (hm : a ≤ m)
    (hmin : ∀ x, B x → b0 ≤ x) (hb0 : B b0) (xs : List Nat)
    (hx : Good B (n+m) xs) :
    Good B n (encode a b0 n xs).U ∧
    Good B m (encode a b0 n xs).V ∧
    (encode a b0 n xs).V.sum + a*(encode a b0 n xs).k ≤ m := by
  have hs := cut_spec n xs
  cases e : cut n xs with
  | mk L W =>
    simp [e] at hs
    cases W with
    | nil =>
      simp at hs
      rw [hs.1] at hx
      simp [encode,e,Good] at *
      exact ⟨hx.1,hx.2.1,hs.2⟩
    | cons b V =>
      rw [hs.1] at hx
      obtain ⟨hL,hV,hBL,hBV,hb,hord,hweight⟩ := good_cross B (n+m) L V b hx
      have hy := hs.2.2 b V rfl
      have hVsum : V.sum ≤ m := by omega
      have hcross : b-(n-L.sum)-1 < m-V.sum := by omega
      have hleft : Good B n (left n b0 b L) := by
        refine ⟨?_,?_,left_sum_le n b0 b L hs.2.1⟩
        · rw [left,List.pairwise_append]
          refine ⟨hL,replicate_sorted _ _,?_⟩
          intro x hx y hy'
          have he := (List.mem_replicate.mp hy').2
          have h := hord x hx
          have hh := hmin b hb
          omega
        · intro x hx
          rw [left,List.mem_append] at hx
          rcases hx with hx | hx
          · exact hBL x hx
          · have he := (List.mem_replicate.mp hx).2
            simpa [he] using hb0
      have hcap : code (2*a-1) (n-L.sum) b V ≤ (m-V.sum)/a := by
        by_cases hv : V = []
        · subst V
          simp [code,tag] at *
          exact capacity_reserved a m (b-(n-L.sum)-1) ha hm hcross
        · simp only [code,tag,ite_eq_right hv,Nat.add_zero]
          exact capacity a (m-V.sum) (b-(n-L.sum)-1) ha hcross
      have hmul := (Nat.le_div_iff_mul_le (by omega : 0<a)).mp hcap
      rw [Nat.mul_comm] at hmul
      simp only [encode,e]
      exact ⟨hleft,⟨hV,hBV,hVsum⟩,by omega⟩

-- Distinct input partitions never share an encoded packet.
theorem encode_injective (B : Nat → Prop) (a b0 n N : Nat) (ha : 2 ≤ a)
    (hb0 : 0 < b0) (hmin : ∀ x, B x → b0 ≤ x)
    (hgap : ∀ x z, B x → B z → x < z → x+(2*a-1) ≤ z)
    (xs zs : List Nat) (hx : Good B N xs) (hz : Good B N zs)
    (he : encode a b0 n xs = encode a b0 n zs) : xs = zs := by
  have hs := cut_spec n xs
  have ht := cut_spec n zs
  cases ex : cut n xs with
  | mk L W =>
    cases ez : cut n zs with
    | mk M T =>
      simp only [ex] at hs
      simp only [ez] at ht
      have hU := congrArg Packet.U he
      have hV := congrArg Packet.V he
      have hk := congrArg Packet.k he
      cases W with
      | nil =>
        cases T with
        | nil =>
          simp [encode,ex,ez] at hU
          simpa [hs.1,ht.1] using hU
        | cons c V =>
          simp [encode,ex,ez] at hV hk
          have hv : V = [] := hV
          subst V
          simp [code,tag] at hk
      | cons b V =>
        cases T with
        | nil =>
          simp [encode,ex,ez] at hV hk
          subst V
          simp [code,tag] at hk
        | cons c Y =>
          simp [encode,ex,ez] at hU hV hk
          subst Y
          rw [hs.1] at hx
          rw [ht.1] at hz
          obtain ⟨_,_,_,_,hB,hord,_⟩ := good_cross B N L V b hx
          obtain ⟨_,_,_,_,hC,hord',_⟩ := good_cross B N M V c hz
          have hy := hs.2.2 b V rfl
          have hy' := ht.2.2 c V rfl
          have hr := recover_left n b0 b L hb0 (hmin b hB) hs.2.1 hy hord
          have hr' := recover_left n b0 c M hb0 (hmin c hC) ht.2.1 hy' hord'
          have hLM : L = M := by rw [←hr,hU,hr']
          subst M
          have hbc := code_interval_injective B (2*a-1) (n-L.sum) b c V (by omega) hgap hB hC hy hy' hk
          subst c
          rw [hs.1,ht.1]

-- A finite literal enumeration, with ones implicit and no repeated list.
def enumB (B : Nat → Bool) : Nat → Nat → Nat → List (List Nat)
  | 0, _, _ => [[]]
  | f+1, cap, n => [] :: (List.range (min cap n)).flatMap (fun i =>
      if B (i+1) then (enumB B f (i+1) (n-(i+1))).map (fun xs => (i+1)::xs)
      else [])

theorem enumB_mem (B : Nat → Bool) (f cap n : Nat) (xs : List Nat) :
    xs ∈ enumB B f cap n ↔
    xs.Pairwise (· ≥ ·) ∧ (∀ x ∈ xs, B x = true ∧ 0 < x ∧ x ≤ cap) ∧
    xs.sum ≤ n ∧ xs.length ≤ f := by
  induction f generalizing cap n xs with
  | zero => cases xs <;> simp [enumB]
  | succ f ih =>
    cases xs with
    | nil => simp [enumB]
    | cons b bs =>
      simp only [enumB,List.mem_cons,List.cons_ne_nil,false_or,List.mem_flatMap,
        List.mem_range,List.pairwise_cons,List.sum_cons,List.length_cons]
      constructor
      · rintro ⟨i,hi,hh⟩
        by_cases hB : B (i+1) = true
        · simp only [hB,ite_eq_left,List.mem_map] at hh
          obtain ⟨ys,hy,he⟩ := hh
          have heb : i+1 = b := (List.cons.inj he).1
          have hel : ys = bs := (List.cons.inj he).2
          subst b
          subst ys
          have h := (ih (i+1) (n-(i+1)) bs).mp hy
          refine ⟨⟨?_,h.1⟩,?_,?_,?_⟩
          · intro x hx; exact (h.2.1 x hx).2.2
          · intro x hx
            rcases hx with hx | hx
            · subst x; exact ⟨hB,by omega,by omega⟩
            · have hh := h.2.1 x hx
              exact ⟨hh.1,hh.2.1,by omega⟩
          · omega
          · omega
        · simp [hB] at hh
      · rintro ⟨⟨horder,hs⟩,hmem,hw,hl⟩
        have hb := hmem b (Or.inl rfl)
        refine ⟨b-1,by omega,?_⟩
        have he : b-1+1 = b := by omega
        rw [he]
        simp only [hb.1,ite_eq_left,List.mem_map]
        refine ⟨bs,?_,rfl⟩
        apply (ih b (n-b) bs).mpr
        refine ⟨hs,?_,by omega,by omega⟩
        intro x hx
        have hh := hmem x (Or.inr hx)
        exact ⟨hh.1,hh.2.1,horder x hx⟩

-- Local-injectivity lemma for lists, avoiding any external finite-set library.
theorem nodup_map_local {α β : Type} (l : List α) (f : α → β) (hn : l.Nodup)
    (hi : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn.2 ?_⟩
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have h := hi b (List.mem_cons.mpr (Or.inr hb)) a (List.mem_cons_self ..) he
      exact hn.1 (h ▸ hb)
    · intro x hx y hy he
      exact hi x (List.mem_cons.mpr (Or.inr hx)) y (List.mem_cons.mpr (Or.inr hy)) he

theorem enumB_nodup (B : Nat → Bool) (f cap n : Nat) : (enumB B f cap n).Nodup := by
  induction f generalizing cap n with
  | zero => simp [enumB]
  | succ f ih =>
    rw [enumB,List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨i,_,hh⟩ := List.mem_flatMap.mp hm
      by_cases hB : B (i+1) = true <;> simp [hB] at hh
    · unfold List.Nodup
      rw [List.pairwise_flatMap]
      constructor
      · intro i _
        by_cases hB : B (i+1) = true
        · simp only [hB,ite_eq_left]
          exact nodup_map_local _ _ (ih _ _) (by intro x _ y _ he; exact (List.cons.inj he).2)
        · simp [hB]
      · apply List.Pairwise.imp (l := List.range (min cap n)) (R := fun x y => x ≠ y)
        · intro i j hij x hx y hy he
          by_cases hBi : B (i+1) = true <;> by_cases hBj : B (j+1) = true <;>
            simp [hBi,hBj] at hx hy
          obtain ⟨xs,_,hex⟩ := hx
          obtain ⟨ys,_,hey⟩ := hy
          rw [←hex,←hey] at he
          have hh := (List.cons.inj he).1
          omega
        · exact List.nodup_range

theorem mem_le_sum (xs : List Nat) (x : Nat) (hx : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rw [List.sum_cons]
    rcases List.mem_cons.mp hx with h | h
    · omega
    · have h' := ih h; omega

theorem length_le_sum (xs : List Nat) (hp : ∀ x ∈ xs, 0<x) : xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := hp y (List.mem_cons_self ..)
    have ht := ih (fun x hx => hp x (List.mem_cons.mpr (Or.inr hx)))
    simp only [List.length_cons,List.sum_cons]
    omega

def qEnum (B : Nat → Bool) (n : Nat) := enumB B n n n

theorem qEnum_mem (B : Nat → Bool) (n : Nat) (xs : List Nat)
    (hp : ∀ x, B x = true → 0<x) :
    xs ∈ qEnum B n ↔ Good (fun x => B x = true) n xs := by
  rw [qEnum,enumB_mem,Good]
  constructor
  · rintro ⟨hs,hm,hw,_⟩
    exact ⟨hs,fun x hx => (hm x hx).1,hw⟩
  · rintro ⟨hs,hm,hw⟩
    refine ⟨hs,?_,hw,?_⟩
    · intro x hx
      exact ⟨hm x hx,hp x (hm x hx),Nat.le_trans (mem_le_sum xs x hx) hw⟩
    · exact Nat.le_trans (length_le_sum xs (fun x hx => hp x (hm x hx))) hw

def pEnum (B : Nat → Bool) (a n : Nat) : List (List Nat × Nat) :=
  (qEnum B n).flatMap (fun V => (List.range ((n-V.sum)/a+1)).map (fun k => (V,k)))

theorem pEnum_mem (B : Nat → Bool) (a n : Nat) (V : List Nat) (k : Nat)
    (ha : 0<a) (hp : ∀ x, B x = true → 0<x) :
    (V,k) ∈ pEnum B a n ↔ Good (fun x => B x = true) n V ∧ V.sum+a*k ≤ n := by
  simp only [pEnum,List.mem_flatMap,List.mem_map,List.mem_range,Prod.mk.injEq]
  constructor
  · rintro ⟨W,hW,j,hj,hWV,hjk⟩
    subst W; subst j
    have h := (qEnum_mem B n V hp).mp hW
    have hh := (Nat.le_div_iff_mul_le ha).mp (show k ≤ (n-V.sum)/a by omega)
    rw [Nat.mul_comm] at hh
    have hn := h.2.2
    exact ⟨h,by omega⟩
  · rintro ⟨h,hw⟩
    refine ⟨V,(qEnum_mem B n V hp).mpr h,k,?_,rfl,rfl⟩
    have hh : k*a ≤ n-V.sum := by rw [Nat.mul_comm]; omega
    have hh' := (Nat.le_div_iff_mul_le ha).mpr hh
    omega

theorem pEnum_nodup (B : Nat → Bool) (a n : Nat) : (pEnum B a n).Nodup := by
  unfold pEnum List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro V _
    exact nodup_map_local _ _ List.nodup_range (by intro x _ y _ he; exact (Prod.mk.inj he).2)
  · apply List.Pairwise.imp (R := fun x y => x ≠ y)
    · intro V W hn x hx y hy he
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hy
      exact hn (Prod.mk.inj he).1
    · exact enumB_nodup B n n n

def qCount (B : Nat → Bool) (n : Nat) : Nat := (qEnum B n).length

def pCount (B : Nat → Bool) (a n : Nat) : Nat := (pEnum B a n).length

def targets (B : Nat → Bool) (a n m : Nat) : List Packet :=
  (qEnum B n).flatMap (fun U => (pEnum B a m).map (fun vk => ⟨U,vk.1,vk.2⟩))

theorem length_const_map {α : Type} (l : List α) (c : Nat) :
    (l.map (fun _ => c)).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih,Nat.succ_mul,Nat.add_comm]

theorem targets_len (B : Nat → Bool) (a n m : Nat) :
    (targets B a n m).length = qCount B n * pCount B a m := by
  simp only [targets,List.length_flatMap,List.length_map,qCount,pCount]
  exact length_const_map _ _

-- Full all-order counting theorem for the literal B-part partition enumerators.
theorem gap_count (B : Nat → Bool) (a b0 n m : Nat) (ha : 2≤a) (hm : a≤m)
    (hb0 : B b0 = true) (hmin : a<b0) (hB : ∀ x, B x = true → b0≤x)
    (hgap : ∀ x y, B x = true → B y = true → x<y → x+(2*a-1)≤y) :
    qCount B (n+m) ≤ qCount B n * pCount B a m := by
  have hp : ∀ x, B x = true → 0<x := by intro x hx; have h := hB x hx; omega
  let source := qEnum B (n+m)
  have hs : source.Nodup := enumB_nodup B (n+m) (n+m) (n+m)
  have hmap : (source.map (encode a b0 n)).Nodup := by
    apply nodup_map_local _ _ hs
    intro x hx y hy he
    exact encode_injective (fun t => B t = true) a b0 n (n+m) ha (by omega) hB hgap
      x y ((qEnum_mem B _ _ hp).mp hx) ((qEnum_mem B _ _ hp).mp hy) he
  have hsub : source.map (encode a b0 n) ⊆ targets B a n m := by
    intro packet hpkt
    obtain ⟨xs,hxs,rfl⟩ := List.mem_map.mp hpkt
    have hg := encode_good (fun t => B t = true) a b0 n m ha hm hB hb0 xs
      ((qEnum_mem B _ _ hp).mp hxs)
    apply List.mem_flatMap.mpr
    refine ⟨(encode a b0 n xs).U,(qEnum_mem B _ _ hp).mpr hg.1,?_⟩
    apply List.mem_map.mpr
    refine ⟨((encode a b0 n xs).V,(encode a b0 n xs).k),?_,?_⟩
    · exact (pEnum_mem B a m _ _ (by omega) hp).mpr hg.2
    · cases encode a b0 n xs; rfl
  have h := hmap.length_le_of_subset hsub
  rw [List.length_map,targets_len] at h
  exact h


-- Removing one a is a bijection on partitions with at least one a.
theorem recurrence (B : Nat → Bool) (a t : Nat) (ha : 0<a)
    (hp : ∀ x, B x = true → 0<x) :
    pCount B a (t+a) = pCount B a t + qCount B (t+a) := by
  let shift := (pEnum B a t).map (fun vk => (vk.1,vk.2+1))
  let zero := (qEnum B (t+a)).map (fun V => (V,0))
  let l := shift ++ zero
  have hns : shift.Nodup := by
    apply nodup_map_local _ _ (pEnum_nodup B a t)
    intro x _ y _ h
    have h' := Prod.mk.inj h
    exact Prod.ext h'.1 (by omega)
  have hnz : zero.Nodup := by
    apply nodup_map_local _ _ (enumB_nodup B (t+a) (t+a) (t+a))
    intro x _ y _ h
    exact (Prod.mk.inj h).1
  have hnl : l.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hns,hnz,?_⟩
    intro x hx y hy he
    obtain ⟨x',_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨y',_,rfl⟩ := List.mem_map.mp hy
    have hh := (Prod.mk.inj he).2
    omega
  have heq : ∀ z, z ∈ l ↔ z ∈ pEnum B a (t+a) := by
    rintro ⟨V,k⟩
    rw [pEnum_mem B a (t+a) V k ha hp]
    change (V,k) ∈ shift ++ zero ↔ _
    rw [List.mem_append]
    constructor
    · rintro (hs|hz)
      · obtain ⟨⟨W,j⟩,hj,he⟩ := List.mem_map.mp hs
        simp only [Prod.mk.injEq] at he
        obtain ⟨rfl,rfl⟩ := he
        have h := (pEnum_mem B a t W j ha hp).mp hj
        rw [Nat.mul_add,Nat.mul_one]
        exact ⟨⟨h.1.1,h.1.2.1,by have := h.1.2.2; omega⟩,by omega⟩
      · obtain ⟨W,hw,he⟩ := List.mem_map.mp hz
        simp only [Prod.mk.injEq] at he
        obtain ⟨rfl,rfl⟩ := he
        have h := (qEnum_mem B (t+a) W hp).mp hw
        exact ⟨h,by simpa using h.2.2⟩
    · rintro ⟨h,hw⟩
      by_cases hk : k=0
      · subst k
        exact Or.inr (List.mem_map.mpr ⟨V,(qEnum_mem B _ _ hp).mpr h,rfl⟩)
      · left
        refine List.mem_map.mpr ⟨(V,k-1),?_,by simp; omega⟩
        apply (pEnum_mem B a t V (k-1) ha hp).mpr
        have hmul : a*(k-1)+a=a*k := by rw [← Nat.mul_succ]; congr 1; omega
        exact ⟨⟨h.1,h.2.1,by omega⟩,by omega⟩
  have hl : l.length = (pEnum B a (t+a)).length := by
    apply Nat.le_antisymm
    · exact hnl.length_le_of_subset (fun x hx => (heq x).mp hx)
    · exact (pEnum_nodup B a (t+a)).length_le_of_subset (fun x hx => (heq x).mpr hx)
  unfold l shift zero at hl
  simp only [List.length_append,List.length_map] at hl
  exact hl.symm

def margin (B : Nat → Bool) (a m n : Nat) : Int :=
  (pCount B a m : Int)*pCount B a n-pCount B a (m+n)

theorem margin_step (B : Nat → Bool) (a b0 m n : Nat) (ha : 2≤a) (hm : a≤m)
    (hb0 : B b0 = true) (hmin : a<b0) (hB : ∀ x, B x = true → b0≤x)
    (hgap : ∀ x y, B x = true → B y = true → x<y → x+(2*a-1)≤y) :
    margin B a m n ≤ margin B a m (n+a) := by
  have hp : ∀ x, B x = true → 0<x := by intro x hx; have h := hB x hx; omega
  have hg := gap_count B a b0 (n+a) m ha hm hb0 hmin hB hgap
  have hg' : (qCount B (m+n+a) : Int) ≤ (pCount B a m : Int)*qCount B (n+a) := by
    rw [← Int.natCast_mul]
    exact_mod_cast (show qCount B (m+n+a) ≤ pCount B a m*qCount B (n+a) by
      rw [Nat.mul_comm]; rwa [show m+n+a=n+a+m by omega])
  unfold margin
  rw [show m+(n+a)=m+n+a by omega, recurrence B a n (by omega) hp,
      recurrence B a (m+n) (by omega) hp, Int.natCast_add, Int.natCast_add,Int.mul_add]
  omega

#print axioms gap_count
#print axioms recurrence
#print axioms margin_step

end GapPartition4
