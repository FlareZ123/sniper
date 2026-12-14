
import Std
set_option autoImplicit false
namespace Roy80

def Valid (B : Nat → Prop) (n : Nat) (xs : List Nat) : Prop :=
  xs.Pairwise (fun x y => y ≤ x) ∧ (∀ x ∈ xs, B x) ∧ xs.sum ≤ n

def Gap (B : Nat → Prop) (a : Nat) : Prop :=
  ∀ x y, B x → B y → x < y → 2*a-1 ≤ y-x

def Minimum (B : Nat → Prop) (b0 : Nat) : Prop :=
  B b0 ∧ ∀ x, B x → b0 ≤ x

abbrev Code := List Nat × List Nat × Nat

def fill (b0 b y : Nat) : Nat :=
  if b0 < b ∧ b0 ≤ y then y/b0-1 else 0

def rank (a b y : Nat) : Nat := (b-y-1)/(2*a-1)

def crossCode (a b0 n : Nat) (L : List Nat) (b : Nat) (V : List Nat) : Code :=
  (L ++ List.replicate (fill b0 b (n-L.sum)) b0, V,
    rank a b (n-L.sum) + if V = [] then 1 else 0)

inductive Enc (a b0 n : Nat) : List Nat → Code → Prop
  | small {xs : List Nat} (h : xs.sum ≤ n) : Enc a b0 n xs (xs, [], 0)
  | cross {L V : List Nat} {b : Nat} (hL : L.sum ≤ n) (hb : n < L.sum+b) :
      Enc a b0 n (L ++ b :: V) (crossCode a b0 n L b V)

theorem split_exists (xs : List Nat) (n : Nat) (h : n < xs.sum) :
    ∃ L b V, xs = L ++ b :: V ∧ L.sum ≤ n ∧ n < L.sum + b := by
  induction xs generalizing n with
  | nil => simp at h
  | cons x xs ih =>
    by_cases hx : n < x
    · exact ⟨[], x, xs, rfl, by simp, by simpa using hx⟩
    · have htail : n-x < xs.sum := by simp at h; omega
      obtain ⟨L,b,V,hEq,hL,hb⟩ := ih (n-x) htail
      exact ⟨x::L,b,V, by simp [hEq], by simp; omega, by simp; omega⟩

theorem fill_le (b0 b y : Nat) : fill b0 b y * b0 ≤ y := by
  unfold fill
  split
  · exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.sub_le _ _)) (Nat.div_mul_le_self _ _)
  · simp

theorem fill_large_residual {b0 b y : Nat} (hb : b0 < b) (hy : b0 ≤ y) (h0 : 0 < b0) :
    b0 ≤ y - fill b0 b y * b0 := by
  simp [fill,hb,hy,Nat.sub_mul]
  have hdiv : 1 ≤ y/b0 := (Nat.le_div_iff_mul_le h0).mpr (by simpa using hy)
  have hmul := Nat.mul_le_mul_right b0 hdiv
  have hle := Nat.div_mul_le_self y b0
  simp at hmul
  omega

theorem rank_inj {B : Nat → Prop} {a b d y : Nat}
    (ha : 2 ≤ a) (hg : Gap B a) (hb : B b) (hd : B d)
    (hyb : y < b) (hyd : y < d) (he : rank a b y = rank a d y) : b=d := by
  have hp : 0 < 2*a-1 := by omega
  have hbq := Nat.div_add_mod (b-y-1) (2*a-1)
  have hdq := Nat.div_add_mod (d-y-1) (2*a-1)
  have hbr := Nat.mod_lt (b-y-1) hp
  have hdr := Nat.mod_lt (d-y-1) hp
  unfold rank at he
  rw [he] at hbq
  rcases Nat.lt_trichotomy b d with hlt | heq | hlt
  · have := hg b d hb hd hlt
    omega
  · exact heq
  · have := hg d b hd hb hlt
    omega

theorem rank_capacity (a b y R : Nat) (ha : 2 ≤ a) (hy : y < b) (hR : b-y ≤ R)
    (empty : Bool) (hem : empty = true → a ≤ R) :
    a * (rank a b y + if empty then 1 else 0) ≤ R := by
  have hg : 0 < 2*a-1 := by omega
  have hg2 : a ≤ 2*a-1 := by omega
  have hqr : (2*a-1) * rank a b y ≤ b-y-1 := by
    simpa [rank,Nat.mul_comm] using Nat.div_mul_le_self (b-y-1) (2*a-1)
  cases empty
  · simp
    have := Nat.mul_le_mul_right (rank a b y) hg2
    omega
  · simp
    have hR0 := hem rfl
    let u := R/a
    have hu : 1 ≤ u := (Nat.le_div_iff_mul_le (by omega : 0<a)).mpr (by simpa using hR0)
    have h := Nat.div_add_mod R a
    have hmod := Nat.mod_lt R (by omega : 0<a)
    have h1 : a-1 ≤ (a-1)*u := by
      simpa using Nat.mul_le_mul_left (a-1) hu
    have h2 : (2*a-1)*u = a*u+(a-1)*u := by
      rw [show 2*a-1 = a+(a-1) by omega, Nat.add_mul]
    have hRle : R ≤ (2*a-1)*u := by
      change a*u + R%a = R at h
      omega
    have hrank : rank a b y < u := by
      apply (Nat.div_lt_iff_lt_mul hg).mpr
      rw [Nat.mul_comm u (2*a-1)]
      omega
    have hle : rank a b y + 1 ≤ R/a := by omega
    exact (by simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le (by omega : 0<a)).mp hle)

theorem prefix_properties {B : Nat → Prop} {n : Nat} {L V : List Nat} {b : Nat}
    (h : Valid B n (L ++ b::V)) :
    L.Pairwise (fun x y => y ≤ x) ∧ V.Pairwise (fun x y => y ≤ x) ∧
    (∀ x ∈ L, B x ∧ b ≤ x) ∧ B b ∧ (∀ x ∈ V, B x) ∧ L.sum + b + V.sum ≤ n := by
  obtain ⟨hpair,hmem,hsum⟩ := h
  rw [List.pairwise_append, List.pairwise_cons] at hpair
  simp only [List.sum_append,List.sum_cons] at hsum
  exact ⟨hpair.1,hpair.2.1.2,
    fun x hx => ⟨hmem x (List.mem_append_left _ hx),hpair.2.2 x hx b (by simp)⟩,
    hmem b (by simp),fun x hx => hmem x (by simp [hx]), by omega⟩

theorem filled_sorted {B : Nat → Prop} {L : List Nat} {b0 b j : Nat}
    (hm : Minimum B b0) (hB : B b) (hL : L.Pairwise (fun x y => y ≤ x))
    (hmem : ∀ x ∈ L, B x ∧ b ≤ x) :
    (L ++ List.replicate j b0).Pairwise (fun x y => y ≤ x) ∧
    (∀ x ∈ L ++ List.replicate j b0, B x) := by
  constructor
  · rw [List.pairwise_append]
    refine ⟨hL, ?_, ?_⟩
    · induction j with
      | zero => simp
      | succ j ih =>
        rw [List.replicate_succ,List.pairwise_cons]
        exact ⟨fun x hx => by have := (List.mem_replicate.mp hx).2; omega, ih⟩
    · intro x hx z hz
      have hz0 := (List.mem_replicate.mp hz).2
      have hb := hm.2 b hB
      have hbx := (hmem x hx).2
      omega
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact (hmem x hx).1
    · rw [(List.mem_replicate.mp hx).2]
      exact hm.1

theorem filter_filled {b0 b y : Nat} {L : List Nat} (hb : b0 < b)
    (hL : ∀ x ∈ L, b ≤ x) :
    (L ++ List.replicate (fill b0 b y) b0).filter (fun x => x != b0) = L := by
  rw [List.filter_append,List.filter_replicate]
  simp
  intro x hx
  have := hL x hx
  omega

theorem residual_eq {b0 b n : Nat} {L : List Nat} :
    n-(L ++ List.replicate (fill b0 b (n-L.sum)) b0).sum =
      (n-L.sum) - fill b0 b (n-L.sum)*b0 := by
  simp only [List.sum_append,List.sum_replicate_nat]
  omega

theorem prefix_recover {b0 b d n : Nat} {L K : List Nat} (h0 : 0 < b0)
    (hb0 : b0 ≤ b) (hd0 : b0 ≤ d)
    (hyb : n-L.sum < b) (hyd : n-K.sum < d)
    (hL : ∀ x ∈ L, b ≤ x) (hK : ∀ x ∈ K, d ≤ x)
    (he : L ++ List.replicate (fill b0 b (n-L.sum)) b0 =
          K ++ List.replicate (fill b0 d (n-K.sum)) b0) : L=K := by
  by_cases hb : b0 < b
  · by_cases hd : b0 < d
    · have h1 := filter_filled (y:=n-L.sum) hb hL
      have h2 := filter_filled (y:=n-K.sum) hd hK
      rw [he,h2] at h1
      exact h1.symm
    · have hd' : d=b0 := by omega
      have hy : n-K.sum < b0 := by omega
      have hfill : fill b0 d (n-K.sum)=0 := by simp [fill,hd]
      simp [hfill] at he
      by_cases hyL : b0 ≤ n-L.sum
      · have hr := fill_large_residual hb hyL h0
        have hres := residual_eq (b0:=b0) (b:=b) (n:=n) (L:=L)
        rw [he] at hres
        omega
      · simpa [fill,hyL] using he
  · have hb' : b=b0 := by omega
    have hy : n-L.sum < b0 := by omega
    have hfill : fill b0 b (n-L.sum)=0 := by simp [fill,hb]
    simp [hfill] at he
    by_cases hd : b0 < d
    · by_cases hyK : b0 ≤ n-K.sum
      · have hr := fill_large_residual hd hyK h0
        have hres := residual_eq (b0:=b0) (b:=d) (n:=n) (L:=K)
        rw [← he] at hres
        omega
      · simpa [fill,hyK] using he
    · simpa [fill,hd] using he

theorem crossCode_valid {B : Nat → Prop} {a b0 n m b : Nat} {L V : List Nat}
    (ha : 2 ≤ a) (hm : a ≤ m) (hmin : Minimum B b0)
    (hL : L.sum ≤ n) (hb : n < L.sum+b) (hv : Valid B (n+m) (L++b::V)) :
    Valid B n (crossCode a b0 n L b V).1 ∧
    Valid B m (crossCode a b0 n L b V).2.1 ∧
    (crossCode a b0 n L b V).2.1.sum +
      a * (crossCode a b0 n L b V).2.2 ≤ m := by
  obtain ⟨hl,hv,hlmem,hB,hvmem,hsum⟩ := prefix_properties hv
  have hy : n-L.sum < b := by omega
  have hV : V.sum ≤ m := by omega
  have hd : b-(n-L.sum) ≤ m-V.sum := by omega
  have hf := fill_le b0 b (n-L.sum)
  have hs := filled_sorted (j:=fill b0 b (n-L.sum)) hmin hB hl hlmem
  have he : decide (V = []) = true → a ≤ m-V.sum := by
    intro he
    have hve : V=[] := of_decide_eq_true he
    simpa [hve] using hm
  have hk := rank_capacity a b (n-L.sum) (m-V.sum) ha hy hd (decide (V=[])) he
  unfold crossCode
  simp only
  refine ⟨⟨hs.1, hs.2, ?_⟩,⟨hv,hvmem,hV⟩,?_⟩
  · simp only [List.sum_append,List.sum_replicate_nat]
    omega
  · by_cases hvnil : V=[] <;> simp [hvnil] at hk ⊢ <;> omega

theorem enc_exists {B : Nat → Prop} {a b0 n m : Nat}
    (ha : 2 ≤ a) (hm : a ≤ m) (hmin : Minimum B b0)
    {xs : List Nat} (hv : Valid B (n+m) xs) :
    ∃ out : Code, Enc a b0 n xs out ∧ Valid B n out.1 ∧ Valid B m out.2.1 ∧
      out.2.1.sum + a*out.2.2 ≤ m := by
  by_cases hs : xs.sum ≤ n
  · exact ⟨(xs,[],0), Enc.small hs, ⟨hv.1,hv.2.1,hs⟩, by simp [Valid], by simp⟩
  · obtain ⟨L,b,V,hEq,hL,hb⟩ := split_exists xs n (by omega)
    rw [hEq] at hv ⊢
    obtain ⟨h1,h2,h3⟩ := crossCode_valid ha hm hmin hL hb hv
    exact ⟨crossCode a b0 n L b V, Enc.cross hL hb, h1,h2,h3⟩

theorem cross_no_small {a b0 n b : Nat} {L V xs : List Nat} :
    crossCode a b0 n L b V ≠ (xs,[],0) := by
  intro he
  have hv : V=[] := congrArg (fun (t : Code) => t.2.1) he
  have hk : rank a b (n-L.sum) + (if V=[] then 1 else 0) = 0 :=
    congrArg (fun (t : Code) => t.2.2) he
  simp [hv] at hk

theorem cross_injective {B : Nat → Prop} {a b0 n m b d : Nat} {L K V W : List Nat}
    (ha : 2 ≤ a) (h0 : 0 < b0) (hmin : Minimum B b0) (hg : Gap B a)
    (hL : L.sum ≤ n) (hb : n < L.sum+b)
    (hK : K.sum ≤ n) (hd : n < K.sum+d)
    (hv : Valid B (n+m) (L++b::V)) (hw : Valid B (n+m) (K++d::W))
    (he : crossCode a b0 n L b V = crossCode a b0 n K d W) :
    L++b::V=K++d::W := by
  obtain ⟨_,_,hlmem,hB,_,_⟩ := prefix_properties hv
  obtain ⟨_,_,hkmem,hD,_,_⟩ := prefix_properties hw
  have hV : V=W := congrArg (fun (t : Code) => t.2.1) he
  have hU : (L ++ List.replicate (fill b0 b (n-L.sum)) b0) =
      (K ++ List.replicate (fill b0 d (n-K.sum)) b0) :=
    congrArg (fun (t : Code) => t.1) he
  have hLK := prefix_recover h0 (hmin.2 b hB) (hmin.2 d hD)
    (by omega) (by omega) (fun x hx => (hlmem x hx).2) (fun x hx => (hkmem x hx).2) hU
  have hk : rank a b (n-L.sum)+(if V=[] then 1 else 0) =
      rank a d (n-K.sum)+(if W=[] then 1 else 0) :=
    congrArg (fun (t : Code) => t.2.2) he
  rw [← hLK, ← hV] at hk
  have hd' : n-L.sum < d := by rw [hLK]; omega
  have hbd := rank_inj ha hg hB hD (by omega : n-L.sum < b) hd' (by omega : rank a b (n-L.sum) = rank a d (n-L.sum))
  simp [hLK,hV,hbd]


theorem enc_injective {B : Nat → Prop} {a b0 n m : Nat}
    (ha : 2 ≤ a) (h0 : 0 < b0) (hmin : Minimum B b0) (hg : Gap B a)
    {xs ys : List Nat} {out out' : Code}
    (hx : Valid B (n+m) xs) (hy : Valid B (n+m) ys)
    (ex : Enc a b0 n xs out) (ey : Enc a b0 n ys out') (he : out=out') :
    xs=ys := by
  cases ex with
  | small hs =>
    cases ey with
    | small ht => exact congrArg (fun (t : Code) => t.1) he
    | cross hK hd => exact False.elim (cross_no_small he.symm)
  | cross hL hb =>
    cases ey with
    | small ht => exact False.elim (cross_no_small he)
    | cross hK hd => exact cross_injective ha h0 hmin hg hL hb hK hd hx hy he

theorem replicate_sorted (j b : Nat) :
    (List.replicate j b).Pairwise (fun x y => y ≤ x) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [List.replicate_succ,List.pairwise_cons]
    exact ⟨fun x hx => by have := (List.mem_replicate.mp hx).2; omega, ih⟩

theorem mem_le_sum {xs : List Nat} {x : Nat} (h : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have := ih h
      omega

theorem split_max {xs : List Nat} {k : Nat}
    (hs : xs.Pairwise (fun x y => y ≤ x))
    (hk : ∀ x ∈ xs, x ≤ k+1) :
    ∃ i ys, xs=List.replicate i (k+1)++ys ∧
        ys.Pairwise (fun x y => y ≤ x) ∧ (∀ x ∈ ys, x ≤ k) := by
  induction xs with
  | nil => exact ⟨0, [], by simp, by simp, by simp⟩
  | cons x xs ih =>
    obtain ⟨hx,hxs⟩ := List.pairwise_cons.mp hs
    have hhead := hk x (by simp)
    by_cases h : x=k+1
    · obtain ⟨i,ys,he,hyp,hy⟩ := ih hxs (fun z hz => hk z (by simp [hz]))
      exact ⟨i+1,ys,by simp [h,he,List.replicate_succ],hyp,hy⟩
    · refine ⟨0,x::xs,by simp,hs,?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · omega
      · have := hx z hz
        omega

def enumParts (B : Nat → Bool) (n : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 =>
    if B (k+1) then
      (List.range (n/(k+1)+1)).flatMap (fun i =>
        (enumParts B (n-i*(k+1)) k).map (fun xs => List.replicate i (k+1) ++ xs))
    else enumParts B n k

theorem enum_mem (B : Nat → Bool) (hpos : ∀ x, B x=true → 0<x)
    (n k : Nat) (xs : List Nat) :
    xs ∈ enumParts B n k ↔ Valid (fun x => B x=true) n xs ∧ (∀ x ∈ xs, x≤k) := by
  induction k generalizing n xs with
  | zero =>
    simp only [enumParts,List.mem_singleton]
    constructor
    · rintro rfl
      simp [Valid]
    · intro h
      cases xs with
      | nil => rfl
      | cons x xs =>
        have hp := hpos x (h.1.2.1 x (by simp))
        have hh := h.2 x (by simp)
        omega
  | succ k ih =>
    by_cases hB : B (k+1)=true
    · simp only [enumParts,hB,ite_true,List.mem_flatMap,List.mem_map,List.mem_range]
      constructor
      · rintro ⟨i,hi,ys,hys,rfl⟩
        obtain ⟨hy,hyk⟩ := (ih _ _).mp hys
        have hi' : i*(k+1) ≤ n := (Nat.le_div_iff_mul_le (by omega : 0<k+1)).mp (by omega)
        refine ⟨⟨?_,?_,?_⟩,?_⟩
        · rw [List.pairwise_append]
          refine ⟨replicate_sorted _ _,hy.1,?_⟩
          intro x hx y hy'
          have he := (List.mem_replicate.mp hx).2
          have hb := hyk y hy'
          omega
        · intro x hx
          rcases List.mem_append.mp hx with hx | hx
          · rw [(List.mem_replicate.mp hx).2]
            exact hB
          · exact hy.2.1 x hx
        · simp only [List.sum_append,List.sum_replicate_nat]
          have := hy.2.2
          omega
        · intro x hx
          rcases List.mem_append.mp hx with hx | hx
          · have := (List.mem_replicate.mp hx).2
            omega
          · have := hyk x hx
            omega
      · rintro ⟨h,hk⟩
        obtain ⟨i,ys,he,hys,hyk⟩ := split_max h.1 hk
        have hsum := h.2.2
        rw [he,List.sum_append,List.sum_replicate_nat] at hsum
        have hi : i ≤ n/(k+1) := (Nat.le_div_iff_mul_le (by omega : 0<k+1)).mpr (by omega)
        refine ⟨i,by omega,ys,(ih _ _).mpr ⟨⟨hys, ?_, by omega⟩,hyk⟩,he.symm⟩
        intro x hx
        apply h.2.1 x
        rw [he]
        exact List.mem_append_right _ hx
    · have hfalse : B (k+1)=false := by cases h : B (k+1) <;> simp_all
      simp [enumParts,hfalse,ih]
      intro h
      constructor
      · intro hk x hx
        have := hk x hx
        omega
      · intro hk
        intro x hx
        have hl := hk x hx
        have hb := h.2.1 x hx
        by_cases he : x=k+1
        · rw [he,hfalse] at hb
          contradiction
        · omega

def uniq {α : Type} [DecidableEq α] : List α → List α
  | [] => []
  | x::xs => let ys := uniq xs; if x ∈ ys then ys else x::ys

theorem uniq_mem {α : Type} [DecidableEq α] (l : List α) (x : α) :
    x ∈ uniq l ↔ x ∈ l := by
  induction l generalizing x with
  | nil => simp [uniq]
  | cons y ys ih =>
    simp only [uniq]
    split
    · rename_i h
      have hy := (ih y).mp h
      simp only [List.mem_cons,ih]
      constructor
      · exact Or.inr
      · intro hh
        rcases hh with rfl | hh
        · exact hy
        · exact hh
    · simp [ih]

theorem uniq_nodup {α : Type} [DecidableEq α] (l : List α) :
    (uniq l).Nodup := by
  induction l with
  | nil => simp [uniq]
  | cons x xs ih =>
    simp only [uniq]
    split
    · exact ih
    · exact List.nodup_cons.mpr ⟨by assumption,ih⟩

def qList (B : Nat → Bool) (n : Nat) : List (List Nat) := uniq (enumParts B n n)
def qCount (B : Nat → Bool) (n : Nat) : Nat := (qList B n).length

theorem qList_mem (B : Nat → Bool) (hpos : ∀ x, B x=true → 0<x)
    (n : Nat) (xs : List Nat) :
    xs ∈ qList B n ↔ Valid (fun x => B x=true) n xs := by
  rw [qList,uniq_mem,enum_mem B hpos]
  constructor
  · exact And.left
  · intro h
    exact ⟨h,fun x hx => Nat.le_trans (mem_le_sum hx) h.2.2⟩

def pList (B : Nat → Bool) (a n : Nat) : List (List Nat × Nat) :=
  (List.range (n/a+1)).flatMap (fun k => (qList B (n-a*k)).map (fun xs => (xs,k)))
def pCount (B : Nat → Bool) (a n : Nat) : Nat := (pList B a n).length

theorem pList_mem (B : Nat → Bool) (hpos : ∀ x, B x=true → 0<x)
    (a n : Nat) (ha : 0<a) (xs : List Nat) (k : Nat) :
    (xs,k) ∈ pList B a n ↔ Valid (fun x => B x=true) n xs ∧ xs.sum+a*k≤n := by
  simp only [pList,List.mem_flatMap,List.mem_range,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨j,hj,ys,hys,rfl,rfl⟩
    have hv := (qList_mem B hpos _ _).mp hys
    have hk : j*a ≤ n := (Nat.le_div_iff_mul_le ha).mp (by omega)
    rw [Nat.mul_comm j a] at hk
    exact ⟨⟨hv.1,hv.2.1,by have := hv.2.2; omega⟩, by have := hv.2.2; omega⟩
  · rintro ⟨hv,hs⟩
    have hk : k ≤ n/a := (Nat.le_div_iff_mul_le ha).mpr (by rw [Nat.mul_comm]; omega)
    exact ⟨k,by omega,xs,(qList_mem B hpos _ _).mpr ⟨hv.1,hv.2.1,by omega⟩,rfl,rfl⟩

theorem map_nodup_on {α β : Type} {l : List α} {f : α → β}
    (hn : l.Nodup) (hi : ∀ x∈l, ∀ y∈l, f x=f y → x=y) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn.2 (fun y hy z hz => hi y (by simp [hy]) z (by simp [hz]))⟩
    intro h
    obtain ⟨y,hy,he⟩ := List.mem_map.mp h
    have := hi x (by simp) y (by simp [hy]) he.symm
    rw [this] at hn
    exact hn.1 hy

theorem nodup_append {α : Type} {l r : List α}
    (hl : l.Nodup) (hr : r.Nodup) (hd : ∀ x∈l, x∉r) : (l++r).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_append]
  exact ⟨List.nodup_iff_pairwise_ne.mp hl,List.nodup_iff_pairwise_ne.mp hr,
    fun x hx y hy he => hd x hx (he.symm ▸ hy)⟩

theorem flatMap_nodup {α β : Type} {l : List α} {f : α → List β}
    (hn : l.Nodup) (hf : ∀ x∈l, (f x).Nodup)
    (hd : ∀ x∈l, ∀ y∈l, x≠y → ∀ z∈f x, z∉f y) :
    (l.flatMap f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hn
    simp only [List.flatMap_cons]
    apply nodup_append (hf x (by simp))
    · exact ih hn.2 (fun y hy => hf y (by simp [hy]))
        (fun y hy z hz => hd y (by simp [hy]) z (by simp [hz]))
    · intro z hz h
      obtain ⟨y,hy,hyz⟩ := List.mem_flatMap.mp h
      have hxy : x≠y := fun he => hn.1 (he ▸ hy)
      exact hd x (by simp) y (by simp [hy]) hxy z hz hyz

theorem pList_nodup (B : Nat → Bool) (a n : Nat) : (pList B a n).Nodup := by
  unfold pList
  apply flatMap_nodup List.nodup_range
  · intro k _
    apply map_nodup_on (uniq_nodup _)
    intro x _ y _ he
    exact congrArg Prod.fst he
  · intro x _ y _ hxy z hz hzy
    obtain ⟨u,_,hu⟩ := List.mem_map.mp hz
    obtain ⟨v,_,hv⟩ := List.mem_map.mp hzy
    exact hxy (congrArg Prod.snd (hu.trans hv.symm))

def productList {α β : Type} (l : List α) (r : List β) : List (α×β) :=
  l.flatMap (fun x => r.map (fun y => (x,y)))

theorem productList_mem {α β : Type} (l : List α) (r : List β) (x : α) (y : β) :
    (x,y) ∈ productList l r ↔ x∈l ∧ y∈r := by
  simp only [productList,List.mem_flatMap,List.mem_map,Prod.mk.injEq]
  constructor
  · rintro ⟨a,ha,b,hb,rfl,rfl⟩
    exact ⟨ha,hb⟩
  · rintro ⟨hx,hy⟩
    exact ⟨x,hx,y,hy,rfl,rfl⟩

theorem productList_length {α β : Type} (l : List α) (r : List β) :
    (productList l r).length=l.length*r.length := by
  induction l with
  | nil => simp [productList]
  | cons x xs ih =>
    simp [productList,List.flatMap_cons,List.length_append,Nat.succ_mul,← ih,Nat.add_comm]

noncomputable def encode (B : Nat → Bool) (a b0 n m : Nat)
    (ha : 2 ≤ a) (hm : a ≤ m) (hmin : Minimum (fun x => B x=true) b0)
    (xs : List Nat) : Code := by
  classical
  exact if h : Valid (fun x => B x=true) (n+m) xs then
    Classical.choose (enc_exists ha hm hmin h)
  else ([],[],0)

theorem encode_spec (B : Nat → Bool) (a b0 n m : Nat)
    (ha : 2 ≤ a) (hm : a ≤ m) (hmin : Minimum (fun x => B x=true) b0)
    (xs : List Nat) (hv : Valid (fun x => B x=true) (n+m) xs) :
    Enc a b0 n xs (encode B a b0 n m ha hm hmin xs) ∧
    Valid (fun x => B x=true) n (encode B a b0 n m ha hm hmin xs).1 ∧
    Valid (fun x => B x=true) m (encode B a b0 n m ha hm hmin xs).2.1 ∧
    (encode B a b0 n m ha hm hmin xs).2.1.sum +
       a*(encode B a b0 n m ha hm hmin xs).2.2≤m := by
  unfold encode
  simp only [dite_eq_left hv]
  exact Classical.choose_spec (enc_exists ha hm hmin hv)

theorem crossing_fiber (B : Nat → Bool) (a b0 n m : Nat)
    (ha : 2 ≤ a) (hm : a ≤ m) (h0 : 0 < b0)
    (hmin : Minimum (fun x => B x=true) b0) (hg : Gap (fun x => B x=true) a) :
    qCount B (n+m) ≤ qCount B n * pCount B a m := by
  have hp : ∀ x, B x=true → 0<x := fun x hx => Nat.lt_of_lt_of_le h0 (hmin.2 x hx)
  let f := encode B a b0 n m ha hm hmin
  have hn : ((qList B (n+m)).map f).Nodup := by
    apply map_nodup_on (uniq_nodup _)
    intro x hx y hy he
    have hxv := (qList_mem B hp _ _).mp hx
    have hyv := (qList_mem B hp _ _).mp hy
    exact enc_injective ha h0 hmin hg hxv hyv
      (encode_spec B a b0 n m ha hm hmin x hxv).1
      (encode_spec B a b0 n m ha hm hmin y hyv).1 he
  have hsub : (qList B (n+m)).map f ⊆ productList (qList B n) (pList B a m) := by
    intro out hout
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hout
    obtain ⟨_,hU,hV,hk⟩ := encode_spec B a b0 n m ha hm hmin x ((qList_mem B hp _ _).mp hx)
    apply (productList_mem _ _ _ _).mpr
    exact ⟨(qList_mem B hp _ _).mpr hU,(pList_mem B hp a m (by omega) _ _).mpr ⟨hV,hk⟩⟩
  have hle := hn.length_le_of_subset hsub
  simpa [qCount,pCount,List.length_map,productList_length] using hle

theorem pCount_sum (B : Nat → Bool) (a n : Nat) :
    pCount B a n = ((List.range (n/a+1)).map (fun k => qCount B (n-a*k))).sum := by
  simp [pCount,pList,List.length_flatMap,qCount]

theorem pCount_step (B : Nat → Bool) (a n : Nat) (ha : 0<a) :
    pCount B a (n+a) = pCount B a n + qCount B (n+a) := by
  rw [pCount_sum,pCount_sum,Nat.add_div_right _ ha,List.range_succ_eq_map]
  simp only [List.map_cons,List.sum_cons,List.map_map,Nat.mul_zero,Nat.sub_zero]
  have h : ((fun k : Nat => qCount B (n+a-a*k)) ∘ Nat.succ) =
      fun k : Nat => qCount B (n-a*k) := by
    funext k
    simp only [Function.comp_apply,Nat.mul_succ]
    congr 1
    omega
  rw [h,Nat.add_comm]

def margin (B : Nat → Bool) (a m n : Nat) : Int :=
  (pCount B a m : Int)*pCount B a n - pCount B a (m+n)

theorem margin_step (B : Nat → Bool) (a b0 m n : Nat)
    (ha : 2 ≤ a) (hm : a ≤ m) (h0 : 0 < b0)
    (hmin : Minimum (fun x => B x=true) b0) (hg : Gap (fun x => B x=true) a) :
    margin B a m n ≤ margin B a m (n+a) := by
  have h := crossing_fiber B a b0 (n+a) m ha hm h0 hmin hg
  rw [Nat.add_comm (n+a) m,← Nat.add_assoc] at h
  have h' : (qCount B (m+n+a) : Int) ≤
      (pCount B a m : Int)*qCount B (n+a) := by exact_mod_cast (by simpa [Nat.mul_comm] using h)
  unfold margin
  rw [pCount_step B a n (by omega),← Nat.add_assoc,pCount_step B a (m+n) (by omega)]
  simp only [Int.natCast_add,Int.mul_add]
  omega

theorem margin_comm (B : Nat → Bool) (a m n : Nat) :
    margin B a m n = margin B a n m := by
  simp [margin,Int.mul_comm,Nat.add_comm]

theorem margin_steps (B : Nat → Bool) (a b0 m n j : Nat)
    (ha : 2 ≤ a) (hm : a ≤ m) (h0 : 0 < b0)
    (hmin : Minimum (fun x => B x=true) b0) (hg : Gap (fun x => B x=true) a) :
    margin B a m n ≤ margin B a m (n+a*j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h := margin_step B a b0 m (n+a*j) ha hm h0 hmin hg
    rw [Nat.mul_succ,← Nat.add_assoc]
    exact Int.le_trans ih h

theorem margin_tail (B : Nat → Bool) (a b0 m N n : Nat)
    (ha : 2 ≤ a) (hm : a ≤ m) (h0 : 0 < b0)
    (hmin : Minimum (fun x => B x=true) b0) (hg : Gap (fun x => B x=true) a)
    (hbase : ∀ r<a, 0<margin B a m (N+r)) (hn : N≤n) :
    0<margin B a m n := by
  have hr := Nat.mod_lt (n-N) (by omega : 0<a)
  have he := Nat.mod_add_div (n-N) a
  have h := margin_steps B a b0 m (N+(n-N)%a) ((n-N)/a) ha hm h0 hmin hg
  have hEq : N+(n-N)%a+a*((n-N)/a)=n := by omega
  rw [hEq] at h
  exact Int.lt_of_lt_of_le (hbase _ hr) h

theorem margin_rect (B : Nat → Bool) (a b0 M N m n : Nat)
    (ha : 2 ≤ a) (hM : a ≤ M) (hN : a ≤ N) (h0 : 0 < b0)
    (hmin : Minimum (fun x => B x=true) b0) (hg : Gap (fun x => B x=true) a)
    (hbase : ∀ r<a, ∀ s<a, 0<margin B a (M+r) (N+s))
    (hm : M≤m) (hn : N≤n) :
    0<margin B a m n := by
  rw [margin_comm B a m n]
  apply margin_tail B a b0 n M m ha (by omega) h0 hmin hg _ hm
  intro r hr
  rw [margin_comm]
  exact margin_tail B a b0 (M+r) N n ha (by omega) h0 hmin hg (hbase r hr) hn

theorem pCount_le (B : Nat → Bool) (a n t : Nat) (ha : 0<a)
    (hpos : ∀ x, B x=true → 0<x) (hnt : n≤t) :
    pCount B a n≤pCount B a t := by
  apply (pList_nodup B a n).length_le_of_subset
  rintro ⟨xs,k⟩ h
  have ⟨hv,hs⟩ := (pList_mem B hpos a n ha xs k).mp h
  exact (pList_mem B hpos a t ha xs k).mpr
    ⟨⟨hv.1,hv.2.1,by have := hv.2.2; omega⟩,by omega⟩

theorem pCount_lt_of_weight (B : Nat → Bool) (a n t : Nat) (ha : 0<a)
    (hpos : ∀ x, B x=true → 0<x) (hnt : n≤t)
    (xs : List Nat) (k : Nat) (hv : Valid (fun x => B x=true) t xs)
    (hn : n<xs.sum+a*k) (ht : xs.sum+a*k≤t) :
    pCount B a n<pCount B a t := by
  have hnot : (xs,k)∉pList B a n := by
    intro h
    have := ((pList_mem B hpos a n ha xs k).mp h).2
    omega
  have hnodup : ((xs,k)::pList B a n).Nodup :=
    List.nodup_cons.mpr ⟨hnot,pList_nodup B a n⟩
  have hs : (xs,k)::pList B a n ⊆ pList B a t := by
    rintro ⟨ys,j⟩ h
    rcases List.mem_cons.mp h with he | h
    · rw [he]
      exact (pList_mem B hpos a t ha xs k).mpr ⟨hv,ht⟩
    · have ⟨hv',hs'⟩ := (pList_mem B hpos a n ha ys j).mp h
      exact (pList_mem B hpos a t ha ys j).mpr
        ⟨⟨hv'.1,hv'.2.1,by have := hv'.2.2; omega⟩,by omega⟩
  have hh := hnodup.length_le_of_subset hs
  simp only [List.length_cons] at hh
  exact hh

theorem pCount_noB (B : Nat → Bool) (a n : Nat) (_ha : 0<a)
    (hpos : ∀ x, B x=true → 0<x) (hb : ∀ x, B x=true → n<x) :
    pCount B a n=n/a+1 := by
  have hq : ∀ k≤n, qCount B k=1 := by
    intro k hk
    have hh : qList B k ⊆ ([[]] : List (List Nat)) := by
      intro xs hx
      have hv := (qList_mem B hpos k xs).mp hx
      cases xs with
      | nil => simp
      | cons x xs =>
        have hmem := hv.2.1 x (by simp)
        have hwt := hv.2.2
        simp only [List.sum_cons] at hwt
        have := hb x hmem
        omega
    have hu := (uniq_nodup (enumParts B k k)).length_le_of_subset hh
    have hn : [] ∈ qList B k := (qList_mem B hpos k []).mpr (by simp [Valid])
    have hlen : 0<(qList B k).length := by
      cases he : qList B k with
      | nil => simp [he] at hn
      | cons x xs => simp
    unfold qCount
    change (qList B k).length ≤ ([[]] : List (List Nat)).length at hu
    simp at hu
    omega
  rw [pCount_sum]
  have he : (List.range (n/a+1)).map (fun k => qCount B (n-a*k)) =
      (List.range (n/a+1)).map (fun _ => 1) := by
    apply List.map_inj_left.mpr
    intro k _
    exact hq _ (by omega)
  rw [he]
  have hsum : ∀ (l : List Nat), (l.map (fun _ => 1)).sum=l.length := by
    intro l
    induction l with
    | nil => simp
    | cons x xs ih => simp [ih,Nat.add_comm]
  simp [hsum]

theorem sum_dvd {B : Nat → Bool} (a : Nat) (hB : ∀ x, B x=true → a∣x)
    (xs : List Nat) (hxs : ∀ x∈xs, B x=true) : a∣xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    exact Nat.dvd_add (hB x (hxs x (by simp))) (ih (fun y hy => hxs y (by simp [hy])))

theorem pCount_same_block (B : Nat → Bool) (a n t : Nat) (ha : 0<a)
    (hpos : ∀ x, B x=true → 0<x) (hB : ∀ x, B x=true → a∣x)
    (he : n/a=t/a) :
    pCount B a n=pCount B a t := by
  have sub : ∀ u v : Nat, u/a=v/a → pList B a u ⊆ pList B a v := by
    intro u v huv
    rintro ⟨xs,k⟩ hx
    have ⟨hv,hs⟩ := (pList_mem B hpos a u ha xs k).mp hx
    obtain ⟨j,hj⟩ := sum_dvd a hB xs hv.2.1
    have hweight : xs.sum+a*k = a*(j+k) := by rw [hj,Nat.mul_add]
    have hmul : (j+k)*a≤u := by rw [Nat.mul_comm,←hweight]; exact hs
    have hdiv := (Nat.le_div_iff_mul_le ha).mpr hmul
    rw [huv] at hdiv
    have hmul' := (Nat.le_div_iff_mul_le ha).mp hdiv
    have hweight' : xs.sum+a*k≤v := by rw [hweight,Nat.mul_comm]; exact hmul'
    exact (pList_mem B hpos a v ha xs k).mpr
      ⟨⟨hv.1,hv.2.1,by omega⟩,hweight'⟩
  exact Nat.le_antisymm
    ((pList_nodup B a n).length_le_of_subset (sub n t he))
    ((pList_nodup B a t).length_le_of_subset (sub t n he.symm))

theorem pCount_cross_block (B : Nat → Bool) (a n t : Nat) (ha : 0<a)
    (hpos : ∀ x, B x=true → 0<x) (h : n/a<t/a) :
    pCount B a n<pCount B a t := by
  have hnt : n≤t := by
    by_cases hnt : n≤t
    · exact hnt
    · have := Nat.div_le_div_right (by omega : t≤n) (c:=a)
      omega
  have hlt : n<a*(t/a) := by
    have hh := (Nat.div_lt_iff_lt_mul ha).mp h
    simpa [Nat.mul_comm] using hh
  have hle : a*(t/a)≤t := by simpa [Nat.mul_comm] using Nat.div_mul_le_self t a
  apply pCount_lt_of_weight B a n t ha hpos hnt [] (t/a) (by simp [Valid])
  · simpa using hlt
  · simpa using hle

def sqB (x : Nat) : Bool := (List.range (x+1)).any (fun k => decide (3≤k ∧ k^2=x))

theorem sqB_iff (x : Nat) : sqB x=true ↔ ∃ k, 3≤k ∧ k^2=x := by
  simp only [sqB,List.any_eq_true,List.mem_range,decide_eq_true_eq]
  constructor
  · rintro ⟨k,_,hk,he⟩
    exact ⟨k,hk,he⟩
  · rintro ⟨k,hk,he⟩
    have hh := Nat.le_pow (a:=k) (b:=2) (by decide)
    exact ⟨k,by omega,hk,he⟩

theorem sq_min : Minimum (fun x => sqB x=true) 9 := by
  refine ⟨by decide,?_⟩
  intro x hx
  obtain ⟨k,hk,he⟩ := (sqB_iff x).mp hx
  have hh := Nat.pow_le_pow_left hk 2
  omega

theorem sq_gap : Gap (fun x => sqB x=true) 4 := by
  intro x y hx hy hxy
  obtain ⟨k,hk,hxk⟩ := (sqB_iff x).mp hx
  obtain ⟨l,hl,hyl⟩ := (sqB_iff y).mp hy
  have hkl : k<l := by
    by_cases h : k<l
    · exact h
    · have hh := Nat.pow_le_pow_left (by omega : l≤k) 2
      omega
  have hpow := Nat.pow_le_pow_left (by omega : k+1≤l) 2
  rw [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul,←Nat.pow_two] at hpow
  omega

def aryB (a x : Nat) : Bool :=
  (List.range (x+1)).any (fun k => decide (2≤k ∧ a^k=x))

theorem exp_le_pow (a k : Nat) (ha : 2≤a) : k+1≤a^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ]
    have h := Nat.mul_le_mul ih ha
    omega

theorem aryB_iff (a x : Nat) (ha : 2≤a) :
    aryB a x=true ↔ ∃ k, 2≤k ∧ a^k=x := by
  simp only [aryB,List.any_eq_true,List.mem_range,decide_eq_true_eq]
  constructor
  · rintro ⟨k,_,hk,he⟩
    exact ⟨k,hk,he⟩
  · rintro ⟨k,hk,he⟩
    have h := exp_le_pow a k ha
    exact ⟨k,by omega,hk,he⟩

theorem ary_min (a : Nat) (ha : 2≤a) :
    Minimum (fun x => aryB a x=true) (a^2) := by
  refine ⟨(aryB_iff a _ ha).mpr ⟨2,by decide,rfl⟩,?_⟩
  intro x hx
  obtain ⟨k,hk,he⟩ := (aryB_iff a x ha).mp hx
  have h := Nat.pow_le_pow_right (by omega : 0<a) hk
  omega

theorem ary_gap (a : Nat) (ha : 2≤a) : Gap (fun x => aryB a x=true) a := by
  intro x y hx hy hxy
  obtain ⟨k,hk,hxk⟩ := (aryB_iff a x ha).mp hx
  obtain ⟨l,hl,hyl⟩ := (aryB_iff a y ha).mp hy
  have hkl : k<l := by
    by_cases h : k<l
    · exact h
    · have hh := Nat.pow_le_pow_right (by omega : 0<a) (by omega : l≤k)
      omega
  have hp := Nat.pow_le_pow_right (by omega : 0<a) (by omega : k+1≤l)
  rw [Nat.pow_succ] at hp
  have hpow := Nat.pow_le_pow_right (by omega : 0<a) hk
  have hsq : 2*a≤a^2 := by rw [Nat.pow_two]; exact Nat.mul_le_mul_right a ha
  have hmul := Nat.mul_le_mul_left (a^k) (by omega : 2≤a)
  omega

theorem ary_dvd (a : Nat) (ha : 2≤a) : ∀ x, aryB a x=true → a∣x := by
  intro x hx
  obtain ⟨k,hk,he⟩ := (aryB_iff a x ha).mp hx
  rw [←he]
  simpa only [Nat.pow_one] using Nat.pow_dvd_pow a (by omega : 1≤k)

def square (n : Nat) : Nat := pCount sqB 4 n
def ary (a n : Nat) : Nat := pCount (aryB a) a n

def sign (x : Int) : Int := if x<0 then -1 else if x=0 then 0 else 1

theorem sign_pos {x : Int} (h : 0<x) : sign x=1 := by
  simp [sign,show ¬x<0 by omega,show x≠0 by omega]

theorem sign_neg {x : Int} (h : x<0) : sign x= -1 := by simp [sign,h]

theorem sign_zero {x : Int} (h : x=0) : sign x=0 := by simp [sign,h]

set_option maxRecDepth 10000
set_option maxHeartbeats 20000000

def sqTable : List Nat :=
  [1,1,1,1,2,2,2,2,3,4,4,4,5,6,6,6,8,9,10,10,12,13,14,14,16,19,20,21,23,26,27,28]

theorem sq_table : ∀ i : Fin 32, square i.val = sqTable[i.val]! := by decide

theorem sq_table_at (i : Nat) (hi : i<32) : square i=sqTable[i]! :=
  sq_table ⟨i,hi⟩

def sqM (m n : Nat) : Int := margin sqB 4 m n

def sqT (m n : Nat) : Int :=
  (sqTable[m]! : Int)*sqTable[n]! - sqTable[m+n]!

theorem sq_table_margin (m n : Nat) (hmn : m+n<32) : sqM m n=sqT m n := by
  unfold sqM margin sqT
  rw [←show square m=pCount sqB 4 m from rfl,←show square n=pCount sqB 4 n from rfl,
    ←show square (m+n)=pCount sqB 4 (m+n) from rfl]
  rw [sq_table_at m (by omega),sq_table_at n (by omega),sq_table_at (m+n) hmn]

def sqExpected (m n : Nat) : Int :=
  if m=1 then if [1,2,4,5,6,9,10,13,14,18,22].contains n then 0 else -1
  else if m=2 then if [4,5,9,13].contains n then 0 else -1
  else if m=3 then if n=4 then 0 else -1
  else if m=4 then if [5,6,7].contains n then 0 else 1
  else if m=5 then if [5,6,8,11,15].contains n then 0 else if n=7 then -1 else 1
  else if m=6 then if [8,10,12,14].contains n then 0 else if [6,7,11,15].contains n then -1 else 1
  else if m=7 then if [8,9,12,13,19].contains n then 0 else if [7,10,11,14,15].contains n then -1 else 1
  else 1

def sqTail (m : Nat) : Nat := if m=4 then 8 else if m=5 ∨ m=6 then 16 else 20

theorem sq_small_table : ∀ m : Fin 8, ∀ n : Fin 24,
    1≤m.val → m.val≤n.val → sign (sqT m.val n.val)=sqExpected m.val n.val := by decide

theorem sq_rect_table : ∀ r : Fin 4, ∀ s : Fin 4, 0<sqT (8+r.val) (8+s.val) := by decide
theorem sq_tail_table : ∀ m : Fin 8, ∀ r : Fin 4, 4≤m.val →
    0<sqT m.val (sqTail m.val+r.val) := by decide

theorem sq_large_smallarg (n : Nat) (hn : 23≤n) :
    square n < square (n+1) := by
  let t := n+1
  let v := t%4
  let k := t/4-2*v
  have ht : 24≤t := by omega
  have hv : v<4 := Nat.mod_lt _ (by decide)
  have he := Nat.mod_add_div t 4
  have hdiv : 6≤t/4 := (Nat.le_div_iff_mul_le (by decide : 0<4)).mpr ht
  have hk : 2*v≤t/4 := by omega
  have hwt : 9*v+4*k=t := by
    unfold k
    change v+4*(t/4)=t at he
    omega
  have hvalid : Valid (fun x => sqB x=true) (n+1) (List.replicate v 9) := by
    refine ⟨replicate_sorted _ _,?_,?_⟩
    · intro x hx
      rw [(List.mem_replicate.mp hx).2]
      exact sq_min.1
    · rw [List.sum_replicate_nat]
      omega
  apply pCount_lt_of_weight sqB 4 n (n+1) (by decide)
      (fun x hx => Nat.lt_of_lt_of_le (by decide : 0<9) (sq_min.2 x hx)) (by omega)
      (List.replicate v 9) k hvalid
  · rw [List.sum_replicate_nat,Nat.mul_comm v 9,hwt]
    omega
  · rw [List.sum_replicate_nat,Nat.mul_comm v 9,hwt]
    omega

theorem sq_expected_small_tail (m n : Nat) (hm : 1≤m) (hm3 : m≤3) (hn : 23≤n) :
    sqExpected m n= -1 := by
  have h1 : m=1 ∨ m=2 ∨ m=3 := by omega
  rcases h1 with rfl | rfl | rfl
  · simp [sqExpected]
    omega
  · simp [sqExpected]
    omega
  · simp [sqExpected,show n≠4 by omega]

theorem sq_expected_tail (m n : Nat) (hm : 4≤m) (hm7 : m≤7) (hn : sqTail m≤n) :
    sqExpected m n=1 := by
  have h1 : m=4 ∨ m=5 ∨ m=6 ∨ m=7 := by omega
  rcases h1 with rfl | rfl | rfl | rfl
  · simp [sqTail] at hn
    simp [sqExpected]
    omega
  · simp [sqTail] at hn
    simp [sqExpected]
    omega
  · simp [sqTail] at hn
    simp [sqExpected]
    omega
  · simp [sqTail] at hn
    simp [sqExpected]
    omega

theorem square_all_signs (m n : Nat) (hm : 1≤m) (hmn : m≤n) :
    sign ((square m : Int)*square n - square (m+n))=sqExpected m n := by
  change sign (sqM m n)=sqExpected m n
  by_cases hm8 : 8≤m
  · have hh : 0<sqM m n := by
      apply margin_rect sqB 4 9 8 8 m n (by decide) (by decide) (by decide) (by decide) sq_min sq_gap _ hm8 (by omega)
      intro r hr s hs
      change 0<sqM (8+r) (8+s)
      rw [sq_table_margin _ _ (by omega)]
      exact sq_rect_table ⟨r,hr⟩ ⟨s,hs⟩
    rw [sign_pos hh]
    simp [sqExpected,show m≠1 by omega,show m≠2 by omega,show m≠3 by omega,
      show m≠4 by omega,show m≠5 by omega,show m≠6 by omega,show m≠7 by omega]
  · by_cases hn : n<23
    · rw [sq_table_margin _ _ (by omega)]
      exact sq_small_table ⟨m,by omega⟩ ⟨n,by omega⟩ hm hmn
    · by_cases hm3 : m≤3
      · have hmone : square m=1 := by
          have h := sq_table_at m (by omega)
          have he : m=1 ∨ m=2 ∨ m=3 := by omega
          rcases he with rfl | rfl | rfl <;> simpa [sqTable] using h
        have hlt := sq_large_smallarg n (by omega)
        have hle : square (n+1)≤square (m+n) := pCount_le sqB 4 _ _ (by decide)
          (fun x hx => Nat.lt_of_lt_of_le (by decide : 0<9) (sq_min.2 x hx)) (by omega)
        have hneg : sqM m n<0 := by
          change (square m : Int)*square n-square (m+n)<0
          rw [hmone]
          simp
          omega
        rw [sign_neg hneg,sq_expected_small_tail m n hm hm3 (by omega)]
      · have ht : sqTail m≤n := by unfold sqTail; (split <;> try split) <;> omega
        have hh : 0<sqM m n := by
          apply margin_tail sqB 4 9 m (sqTail m) n (by decide) (by omega) (by decide) sq_min sq_gap _ ht
          intro r hr
          change 0<sqM m (sqTail m+r)
          have htail : sqTail m≤20 := by unfold sqTail; (split <;> try split) <;> omega
          rw [sq_table_margin _ _ (by omega)]
          exact sq_tail_table ⟨m,by omega⟩ ⟨r,hr⟩ (show 4≤m by omega)
        rw [sign_pos hh,sq_expected_tail m n (by omega) (by omega) ht]

def aryTable (a : Nat) : List Nat :=
  if a=2 then [1,1,2,2,4,4,6,6,10,10,14,14,20,20,26,26,36,36,46,46,60,60,74,74,94,94,114,114,140,140,166,166]
  else if a=3 then [1,1,1,2,2,2,3,3,3,5,5,5,7,7,7,9,9,9,12,12,12,15,15,15,18,18,18,23,23,23,28,28]
  else [1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,6,6,6,6,8,8,8,8,10,10,10,10,12,12,12,12]

theorem ary_table : ∀ a : Fin 5, ∀ i : Fin 32, 2≤a.val →
    ary a.val i.val = (aryTable a.val)[i.val]! := by decide

theorem ary_table_at (a i : Nat) (ha : 2≤a) (ha4 : a≤4) (hi : i<32) :
    ary a i=(aryTable a)[i]! := ary_table ⟨a,by omega⟩ ⟨i,hi⟩ ha

def aryM (a m n : Nat) : Int := margin (aryB a) a m n
def aryT (a m n : Nat) : Int :=
  ((aryTable a)[m]! : Int)*(aryTable a)[n]! - (aryTable a)[m+n]!

theorem ary_table_margin (a m n : Nat) (ha : 2≤a) (ha4 : a≤4) (hmn : m+n<32) :
    aryM a m n=aryT a m n := by
  unfold aryM margin aryT
  rw [←show ary a m=pCount (aryB a) a m from rfl,←show ary a n=pCount (aryB a) a n from rfl,
    ←show ary a (m+n)=pCount (aryB a) a (m+n) from rfl]
  rw [ary_table_at a m ha ha4 (by omega),ary_table_at a n ha ha4 (by omega),ary_table_at a (m+n) ha ha4 hmn]

def aryExpected (a m n : Nat) : Int :=
  if m<a then if n%a+m<a then 0 else -1
  else if a=2 then
    if m=2 ∧ [2,3].contains n then 0
    else if m=3 ∧ n=9 then 0
    else if m=3 ∧ [3,5,7].contains n then -1 else 1
  else if a=3 then
    if m=4 ∧ [5,8].contains n then -1
    else if m=5 ∧ [5,7,8].contains n then -1
    else if (m=7 ∨ m=8) ∧ n=8 then 0 else 1
  else if a=4 then
    if m=5 ∧ [7,11,15].contains n then 0
    else if m=6 ∧ [6,7,10,11,14,15].contains n then 0
    else if m=7 ∧ [7,9,10,11,13,14,15].contains n then 0 else 1
  else if n<2*a ∧ 3*a≤m+n then 0 else 1

def aryTail (a : Nat) : Nat := if a=2 then 10 else if a=3 then 9 else 16

theorem ary_small_table : ∀ a : Fin 5, ∀ m : Fin 16, ∀ n : Fin 16,
    2≤a.val → a.val≤m.val → m.val≤n.val → n.val<aryTail a.val →
    sign (aryT a.val m.val n.val)=aryExpected a.val m.val n.val := by decide

theorem ary_rect_table : ∀ a : Fin 5, ∀ r : Fin 4, ∀ s : Fin 4,
    2≤a.val → r.val<a.val → s.val<a.val →
    0<aryT a.val (a.val+r.val) (aryTail a.val+s.val) := by decide

theorem ary_pos (a : Nat) (ha : 2≤a) : ∀ x, aryB a x=true → 0<x := by
  intro x hx
  have hh := (ary_min a ha).2 x hx
  have hp := Nat.pow_pos (n:=2) (by omega : 0<a)
  omega

theorem ary_noB (a n : Nat) (ha : 2≤a) (hn : n<a^2) :
    ary a n=n/a+1 := by
  exact pCount_noB (aryB a) a n (by omega) (ary_pos a ha)
    (fun x hx => Nat.lt_of_lt_of_le hn ((ary_min a ha).2 x hx))

theorem ary_small_count (a m : Nat) (ha : 2≤a) (hm : m<a) : ary a m=1 := by
  have hp : a≤a^2 := Nat.le_pow (by decide)
  rw [ary_noB a m ha (by omega),Nat.div_eq_of_lt hm]

theorem div_add_residue (a n m : Nat) (ha : 0<a) :
    (n+m)/a=n/a+(n%a+m)/a := by
  have h := Nat.mod_add_div n a
  calc
    (n+m)/a = ((n%a+m)+a*(n/a))/a := by congr 1; omega
    _ = (n%a+m)/a+n/a := Nat.add_mul_div_left _ _ ha
    _ = _ := Nat.add_comm _ _

theorem ary_smallarg_sign (a m n : Nat) (ha : 2≤a) (hm : m<a) :
    sign (aryM a m n)=if n%a+m<a then 0 else -1 := by
  have hc := ary_small_count a m ha hm
  have hd := div_add_residue a n m (by omega)
  change sign ((ary a m : Int)*ary a n-ary a (m+n))=_
  rw [hc]
  simp only [Int.ofNat_one,Int.one_mul]
  by_cases h : n%a+m<a
  · rw [ite_eq_left h]
    rw [Nat.div_eq_of_lt h,Nat.add_zero,Nat.add_comm n m] at hd
    have he := pCount_same_block (aryB a) a n (m+n) (by omega) (ary_pos a ha) (ary_dvd a ha) hd.symm
    apply sign_zero
    change (pCount (aryB a) a n : Int)-pCount (aryB a) a (m+n)=0
    rw [he]
    omega
  · rw [ite_eq_right h]
    have hq : 1≤(n%a+m)/a := (Nat.le_div_iff_mul_le (by omega : 0<a)).mpr (by omega)
    have hlt : n/a<(m+n)/a := by rw [Nat.add_comm m n,hd]; omega
    have hh := pCount_cross_block (aryB a) a n (m+n) (by omega) (ary_pos a ha) hlt
    apply sign_neg
    change (pCount (aryB a) a n : Int)-pCount (aryB a) a (m+n)<0
    omega

theorem div_interval (a n k : Nat) (ha : 0<a) (hlo : k*a≤n) (hhi : n<(k+1)*a) :
    n/a=k := by
  have hl := (Nat.le_div_iff_mul_le ha).mpr hlo
  have hh := (Nat.div_lt_iff_lt_mul ha).mpr hhi
  omega

theorem ary_wide_sign (a m n : Nat) (ha : 5≤a) (hm : a≤m) (hmn : m≤n) :
    sign (aryM a m n)=if n<2*a ∧ 3*a≤m+n then 0 else 1 := by
  have ha2 : 2≤a := by omega
  have hsq : 5*a≤a^2 := by rw [Nat.pow_two]; exact Nat.mul_le_mul_right a ha
  by_cases hn : n<2*a
  · have hdm := div_interval a m 1 (by omega) (by omega) (by omega)
    have hdn := div_interval a n 1 (by omega) (by omega) (by omega)
    have hm' := ary_noB a m ha2 (by omega)
    have hn' := ary_noB a n ha2 (by omega)
    have hsum := ary_noB a (m+n) ha2 (by omega)
    change sign ((ary a m : Int)*ary a n-ary a (m+n))=_
    rw [hm',hn',hsum,hdm,hdn]
    by_cases h : 3*a≤m+n
    · have hdiv := div_interval a (m+n) 3 (by omega) (by omega) (by omega)
      rw [hdiv]
      simp [sign,hn,h]
    · have hdiv := div_interval a (m+n) 2 (by omega) (by omega) (by omega)
      rw [hdiv]
      simp [sign,hn,h]
  · have hp : 0<aryM a m n := by
      apply margin_rect (aryB a) a (a^2) a (2*a) m n ha2 (by omega) (by omega)
        (Nat.pow_pos (by omega)) (ary_min a ha2) (ary_gap a ha2) _ hm (by omega)
      intro r hr s hs
      have h1 := ary_noB a (a+r) ha2 (by omega)
      have h2 := ary_noB a (2*a+s) ha2 (by omega)
      have h3 := ary_noB a (a+r+(2*a+s)) ha2 (by omega)
      have hd1 := div_interval a (a+r) 1 (by omega) (by omega) (by omega)
      have hd2 := div_interval a (2*a+s) 2 (by omega) (by omega) (by omega)
      have hd3 := (Nat.div_lt_iff_lt_mul (by omega : 0<a)).mpr (show a+r+(2*a+s)<5*a by omega)
      change 0<(ary a (a+r) : Int)*ary a (2*a+s)-ary a (a+r+(2*a+s))
      rw [h1,h2,h3,hd1,hd2]
      change 0<(6:Int)-((a+r+(2*a+s))/a+1 : Nat)
      omega
    rw [sign_pos hp]
    simp [hn]

theorem ary_expected_tail (a m n : Nat) (ha : 2≤a) (ha4 : a≤4) (hm : a≤m)
    (hn : aryTail a≤n) : aryExpected a m n=1 := by
  have he : a=2 ∨ a=3 ∨ a=4 := by omega
  rcases he with rfl | rfl | rfl
  · simp [aryTail] at hn
    simp [aryExpected,show ¬m<2 by omega]
    omega
  · simp [aryTail] at hn
    simp [aryExpected,show ¬m<3 by omega]
    omega
  · simp [aryTail] at hn
    simp [aryExpected,show ¬m<4 by omega]
    omega

theorem ary_all_signs (a m n : Nat) (ha : 2≤a) (hmn : m≤n) :
    sign ((ary a m : Int)*ary a n-ary a (m+n))=aryExpected a m n := by
  change sign (aryM a m n)=aryExpected a m n
  by_cases hma : m<a
  · rw [ary_smallarg_sign a m n ha hma]
    simp [aryExpected,hma]
  · by_cases ha5 : 5≤a
    · rw [ary_wide_sign a m n ha5 (by omega) hmn]
      simp [aryExpected,hma,show a≠2 by omega,show a≠3 by omega,show a≠4 by omega]
    · by_cases hn : n<aryTail a
      · have ht : aryTail a≤16 := by unfold aryTail; (split <;> try split) <;> omega
        rw [ary_table_margin a m n ha (by omega) (by omega)]
        exact ary_small_table ⟨a,by omega⟩ ⟨m,by omega⟩ ⟨n,by omega⟩ ha (show a≤m by omega) hmn hn
      · have hT : a≤aryTail a ∧ aryTail a≤16 := by
          unfold aryTail
          (split <;> try split) <;> omega
        have hp : 0<aryM a m n := by
          apply margin_rect (aryB a) a (a^2) a (aryTail a) m n ha (by omega) hT.1
            (Nat.pow_pos (by omega)) (ary_min a ha) (ary_gap a ha) _ (by omega) (by omega)
          intro r hr s hs
          change 0<aryM a (a+r) (aryTail a+s)
          rw [ary_table_margin _ _ _ ha (by omega) (by omega)]
          exact ary_rect_table ⟨a,by omega⟩ ⟨r,by omega⟩ ⟨s,by omega⟩ ha hr hs
        rw [sign_pos hp,ary_expected_tail a m n ha (by omega) (by omega) (by omega)]

def alphabet (B : Nat → Bool) (a x : Nat) : Bool := x==1 || x==a || B x

theorem alphabet_mem (B : Nat → Bool) (a x : Nat) :
    alphabet B a x=true ↔ x=1 ∨ x=a ∨ B x=true := by
  simp [alphabet,or_assoc]

def literalList (B : Nat → Bool) (a n : Nat) : List (List Nat) :=
  (qList (alphabet B a) n).filter (fun xs => decide (xs.sum=n))

def literalCount (B : Nat → Bool) (a n : Nat) : Nat := (literalList B a n).length

theorem literal_mem (B : Nat → Bool) (a n : Nat) (ha : 2≤a)
    (hbig : ∀ x, B x=true → a<x) (xs : List Nat) :
    xs ∈ literalList B a n ↔
      xs.Pairwise (fun x y => y≤x) ∧ (∀ x∈xs, x=1 ∨ x=a ∨ B x=true) ∧ xs.sum=n := by
  have hp : ∀ x, alphabet B a x=true → 0<x := by
    intro x hx
    rcases (alphabet_mem B a x).mp hx with rfl | rfl | h
    · decide
    · omega
    · have := hbig x h
      omega
  rw [literalList,List.mem_filter,qList_mem _ hp]
  simp only [Valid,alphabet_mem,decide_eq_true_eq]
  constructor
  · rintro ⟨⟨hs,hm,_⟩,he⟩
    exact ⟨hs,hm,he⟩
  · rintro ⟨hs,hm,he⟩
    exact ⟨⟨hs,hm,by omega⟩,he⟩

theorem literal_decompose (B : Nat → Bool) (a : Nat) (ha : 2≤a)
    (hbig : ∀ x, B x=true → a<x) (zs : List Nat)
    (hs : zs.Pairwise (fun x y => y≤x))
    (hm : ∀ x∈zs, x=1 ∨ x=a ∨ B x=true) :
    ∃ xs k l, zs=xs++List.replicate k a++List.replicate l 1 ∧
      xs.Pairwise (fun x y => y≤x) ∧ (∀ x∈xs, B x=true) := by
  induction zs with
  | nil => exact ⟨[],0,0,by simp,by simp,by simp⟩
  | cons z zs ih =>
    obtain ⟨hz,hzs⟩ := List.pairwise_cons.mp hs
    obtain ⟨xs,k,l,he,hxs,hmem⟩ := ih hzs (fun x hx => hm x (by simp [hx]))
    have hsub : ∀ x∈xs, x∈zs := by
      intro x hx
      rw [he]
      exact List.mem_append_left _ (List.mem_append_left _ hx)
    have hnil : z≤a → xs=[] := by
      intro hza
      cases xs with
      | nil => rfl
      | cons x ys =>
        have hx := hbig x (hmem x (by simp))
        have hxz := hz x (hsub x (by simp))
        omega
    rcases hm z (by simp) with h1 | h2 | hB
    · have hn := hnil (by omega)
      have hk : k=0 := by
        by_cases h : k=0
        · exact h
        · have ha' : a∈zs := by
            rw [he]
            exact List.mem_append_left _ (List.mem_append_right _ (List.mem_replicate.mpr ⟨h,rfl⟩))
          have := hz a ha'
          omega
      refine ⟨[],0,l+1,?_,by simp,by simp⟩
      simp [hn,hk] at he
      simp [h1,he,List.replicate_succ]
    · have hn := hnil (by omega)
      refine ⟨[],k+1,l,?_,by simp,by simp⟩
      simp [hn] at he
      simp [h2,he,List.replicate_succ]
    · refine ⟨z::xs,k,l,by simp [he],List.pairwise_cons.mpr ⟨fun x hx => hz x (hsub x hx),hxs⟩,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hB
      · exact hmem x hx

def pack (a n : Nat) (p : List Nat × Nat) : List Nat :=
  p.1++List.replicate p.2 a++List.replicate (n-p.1.sum-a*p.2) 1

theorem pack_mem (B : Nat → Bool) (a n : Nat) (ha : 2≤a)
    (hbig : ∀ x, B x=true → a<x) (p : List Nat × Nat)
    (hp : p∈pList B a n) : pack a n p∈literalList B a n := by
  obtain ⟨xs,k⟩ := p
  have hpos : ∀ x, B x=true → 0<x := fun x hx => Nat.lt_trans (by omega) (hbig x hx)
  obtain ⟨hv,hw⟩ := (pList_mem B hpos a n (by omega) xs k).mp hp
  apply (literal_mem B a n ha hbig _).mpr
  unfold pack
  simp only
  refine ⟨?_,?_,?_⟩
  · rw [List.pairwise_append,List.pairwise_append]
    refine ⟨⟨hv.1,replicate_sorted _ _,?_⟩,replicate_sorted _ _,?_⟩
    · intro x hx y hy
      have hy' := (List.mem_replicate.mp hy).2
      have hx' := hbig x (hv.2.1 x hx)
      omega
    · intro x hx y hy
      have hy' := (List.mem_replicate.mp hy).2
      rcases List.mem_append.mp hx with hx | hx
      · have hx' := hbig x (hv.2.1 x hx)
        omega
      · have hx' := (List.mem_replicate.mp hx).2
        omega
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · rcases List.mem_append.mp hx with hx | hx
      · exact Or.inr (Or.inr (hv.2.1 x hx))
      · exact Or.inr (Or.inl (List.mem_replicate.mp hx).2)
    · exact Or.inl (List.mem_replicate.mp hx).2
  · simp only [List.sum_append,List.sum_replicate_nat,Nat.mul_one]
    rw [Nat.mul_comm k a]
    omega

theorem pack_decode (B : Nat → Bool) (a n : Nat) (ha : 2≤a)
    (hbig : ∀ x, B x=true → a<x) (xs : List Nat) (k : Nat)
    (hm : ∀ x∈xs, B x=true) :
    (pack a n (xs,k)).filter B=xs ∧ (pack a n (xs,k)).count a=k := by
  have hBa : B a=false := by
    cases h : B a <;> simp_all
    have := hbig a h
    omega
  have hB1 : B 1=false := by
    cases h : B 1 <;> simp_all
    have := hbig 1 h
    omega
  have hnot : a∉xs := by
    intro hx
    have := hbig a (hm a hx)
    omega
  have hc := List.count_eq_zero.mpr hnot
  constructor
  · unfold pack
    simp [List.filter_append,hBa,hB1,List.filter_eq_self.mpr hm]
  · unfold pack
    simp [List.count_append,List.count_replicate,hc,show 1≠a by omega]

theorem literal_count_eq (B : Nat → Bool) (a n : Nat) (ha : 2≤a)
    (hbig : ∀ x, B x=true → a<x) : literalCount B a n=pCount B a n := by
  have hpos : ∀ x, B x=true → 0<x := fun x hx => Nat.lt_trans (by omega) (hbig x hx)
  let l := (pList B a n).map (pack a n)
  have hn : l.Nodup := by
    apply map_nodup_on (pList_nodup B a n)
    rintro ⟨xs,k⟩ hx ⟨ys,j⟩ hy he
    have hxv := (pList_mem B hpos a n (by omega) xs k).mp hx
    have hyv := (pList_mem B hpos a n (by omega) ys j).mp hy
    have hdx := pack_decode B a n ha hbig xs k hxv.1.2.1
    have hdy := pack_decode B a n ha hbig ys j hyv.1.2.1
    rw [he,hdy.1] at hdx
    exact Prod.ext hdx.1.symm (hdx.2.symm.trans hdy.2)
  have hsub : l⊆literalList B a n := by
    intro zs hz
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hz
    exact pack_mem B a n ha hbig p hp
  have hrev : literalList B a n⊆l := by
    intro zs hz
    obtain ⟨hs,hm,hsum⟩ := (literal_mem B a n ha hbig zs).mp hz
    obtain ⟨xs,k,j,he,hxs,hmem⟩ := literal_decompose B a ha hbig zs hs hm
    rw [he,List.sum_append,List.sum_append,List.sum_replicate_nat,List.sum_replicate_nat,Nat.mul_one,Nat.mul_comm k a] at hsum
    have hp : (xs,k)∈pList B a n :=
      (pList_mem B hpos a n (by omega) xs k).mpr ⟨⟨hxs,hmem,by omega⟩,by omega⟩
    apply List.mem_map.mpr
    refine ⟨(xs,k),hp,?_⟩
    rw [he]
    unfold pack
    simp only
    rw [show n-xs.sum-a*k=j by omega]
  have hnl : (literalList B a n).Nodup :=
    List.Pairwise.sublist List.filter_sublist (uniq_nodup _)
  have hl := hn.length_le_of_subset hsub
  have hr := hnl.length_le_of_subset hrev
  unfold literalCount pCount
  have he : l.length=(pList B a n).length := List.length_map _
  omega

theorem sq_big : ∀ x, sqB x=true → 4<x := by
  intro x hx
  have := sq_min.2 x hx
  omega

theorem ary_big (a : Nat) (ha : 2≤a) : ∀ x, aryB a x=true → a<x := by
  intro x hx
  have h := (ary_min a ha).2 x hx
  have h2 : 2*a≤a^2 := by rw [Nat.pow_two]; exact Nat.mul_le_mul_right a ha
  omega

theorem square_literal_signs (m n : Nat) (hm : 1≤m) (hmn : m≤n) :
    sign ((literalCount sqB 4 m : Int)*literalCount sqB 4 n - literalCount sqB 4 (m+n))=sqExpected m n := by
  rw [literal_count_eq sqB 4 m (by decide) sq_big,
    literal_count_eq sqB 4 n (by decide) sq_big,
    literal_count_eq sqB 4 (m+n) (by decide) sq_big]
  exact square_all_signs m n hm hmn

theorem ary_literal_signs (a m n : Nat) (ha : 2≤a) (hmn : m≤n) :
    sign ((literalCount (aryB a) a m : Int)*literalCount (aryB a) a n -
      literalCount (aryB a) a (m+n))=aryExpected a m n := by
  rw [literal_count_eq (aryB a) a m ha (ary_big a ha),
    literal_count_eq (aryB a) a n ha (ary_big a ha),
    literal_count_eq (aryB a) a (m+n) ha (ary_big a ha)]
  exact ary_all_signs a m n ha hmn

end Roy80

#print axioms Roy80.split_exists
#print axioms Roy80.fill_le
#print axioms Roy80.fill_large_residual
#print axioms Roy80.rank_inj
#print axioms Roy80.rank_capacity
#print axioms Roy80.prefix_properties
#print axioms Roy80.filled_sorted
#print axioms Roy80.filter_filled
#print axioms Roy80.residual_eq
#print axioms Roy80.prefix_recover
#print axioms Roy80.crossCode_valid
#print axioms Roy80.enc_exists
#print axioms Roy80.cross_no_small
#print axioms Roy80.cross_injective
#print axioms Roy80.enc_injective
#print axioms Roy80.replicate_sorted
#print axioms Roy80.mem_le_sum
#print axioms Roy80.split_max
#print axioms Roy80.enum_mem
#print axioms Roy80.uniq_mem
#print axioms Roy80.uniq_nodup
#print axioms Roy80.qList_mem
#print axioms Roy80.pList_mem
#print axioms Roy80.map_nodup_on
#print axioms Roy80.nodup_append
#print axioms Roy80.flatMap_nodup
#print axioms Roy80.pList_nodup
#print axioms Roy80.productList_mem
#print axioms Roy80.productList_length
#print axioms Roy80.encode_spec
#print axioms Roy80.crossing_fiber
#print axioms Roy80.pCount_sum
#print axioms Roy80.pCount_step
#print axioms Roy80.margin_step
#print axioms Roy80.margin_comm
#print axioms Roy80.margin_steps
#print axioms Roy80.margin_tail
#print axioms Roy80.margin_rect
#print axioms Roy80.pCount_le
#print axioms Roy80.pCount_lt_of_weight
#print axioms Roy80.pCount_noB
#print axioms Roy80.sum_dvd
#print axioms Roy80.pCount_same_block
#print axioms Roy80.pCount_cross_block
#print axioms Roy80.sqB_iff
#print axioms Roy80.sq_min
#print axioms Roy80.sq_gap
#print axioms Roy80.exp_le_pow
#print axioms Roy80.aryB_iff
#print axioms Roy80.ary_min
#print axioms Roy80.ary_gap
#print axioms Roy80.ary_dvd
#print axioms Roy80.sign_pos
#print axioms Roy80.sign_neg
#print axioms Roy80.sign_zero
#print axioms Roy80.sq_table
#print axioms Roy80.sq_table_at
#print axioms Roy80.sq_table_margin
#print axioms Roy80.sq_small_table
#print axioms Roy80.sq_rect_table
#print axioms Roy80.sq_tail_table
#print axioms Roy80.sq_large_smallarg
#print axioms Roy80.sq_expected_small_tail
#print axioms Roy80.sq_expected_tail
#print axioms Roy80.square_all_signs
#print axioms Roy80.ary_table
#print axioms Roy80.ary_table_at
#print axioms Roy80.ary_table_margin
#print axioms Roy80.ary_small_table
#print axioms Roy80.ary_rect_table
#print axioms Roy80.ary_pos
#print axioms Roy80.ary_noB
#print axioms Roy80.ary_small_count
#print axioms Roy80.div_add_residue
#print axioms Roy80.ary_smallarg_sign
#print axioms Roy80.div_interval
#print axioms Roy80.ary_wide_sign
#print axioms Roy80.ary_expected_tail
#print axioms Roy80.ary_all_signs
#print axioms Roy80.alphabet_mem
#print axioms Roy80.literal_mem
#print axioms Roy80.literal_decompose
#print axioms Roy80.pack_mem
#print axioms Roy80.pack_decode
#print axioms Roy80.literal_count_eq
#print axioms Roy80.sq_big
#print axioms Roy80.ary_big
#print axioms Roy80.square_literal_signs
#print axioms Roy80.ary_literal_signs
