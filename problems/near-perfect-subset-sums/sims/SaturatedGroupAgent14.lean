import SaturatedMomentAgent14
namespace Sniper.Agent14

section Lists
variable {A B : Type}

theorem choice_sub (xs : List A) (k : Nat) (s : List A) (h : s ∈ choices xs k) : s.Sublist xs := by
  induction xs generalizing k s with
  | nil => cases k <;> simp [choices] at h <;> simp [h]
  | cons x xs ih =>
    cases k with
    | zero => simp [choices] at h; simp [h]
    | succ k =>
      simp only [choices,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨t,ht,rfl⟩
      · exact (ih _ _ h).cons x
      · exact (ih _ _ ht).cons_cons x

theorem choice_len (xs : List A) (k : Nat) (s : List A) (h : s ∈ choices xs k) : s.length=k := by
  induction xs generalizing k s with
  | nil => cases k <;> simp [choices] at h <;> simp [h]
  | cons x xs ih =>
    cases k with
    | zero => simp [choices] at h; simp [h]
    | succ k =>
      simp only [choices,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨t,ht,rfl⟩
      · exact ih _ _ h
      · simp [ih _ _ ht]

theorem choice_complete {xs s : List A} (h : s.Sublist xs) : s ∈ choices xs s.length := by
  induction h with
  | slnil => simp [choices]
  | cons a h ih =>
    cases hlen : List.length _ with
    | zero =>
      rename_i s xs
      have hs : s=[] := List.length_eq_zero_iff.mp hlen
      subst s
      simp [choices]
    | succ k =>
      rw [hlen] at ih
      simp only [choices,List.mem_append]
      exact Or.inl ih
  | cons_cons a h ih =>
    simp only [List.length_cons,choices,List.mem_append,List.mem_map]
    exact Or.inr ⟨_,ih,rfl⟩

theorem choice_of_sub {xs s : List A} {k : Nat} (h : s.Sublist xs) (hl : s.length=k) : s ∈ choices xs k := by
  rw [← hl]; exact choice_complete h

theorem choice_nodup (xs : List A) (k : Nat) (hn : xs.Nodup) : (choices xs k).Nodup := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choices]
  | cons x xs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    cases k with
    | zero => simp [choices]
    | succ k =>
      simp only [choices,List.nodup_append]
      refine ⟨ih _ hn',?_,?_⟩
      · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
        exact List.Pairwise.imp (fun h h' => h (List.cons.inj h').2) (ih _ hn')
      · intro s hs t ht he
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ht
        have hs' := choice_sub xs _ _ hs
        have hm : x ∈ s := by rw [he]; simp
        exact hx (hs'.subset hm)

theorem choice_map (xs : List A) (f : A -> B) (k : Nat) :
    choices (xs.map f) k = (choices xs k).map (fun s => s.map f) := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons x xs ih => cases k <;> simp [choices,ih,List.map_append,List.map_map,Function.comp_def]

theorem choice_count (xs : List A) (k : Nat) : ((choices xs k).length : Int)=choose xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choices,choose]
  | cons x xs ih =>
    cases k with
    | zero => simp [choices]
    | succ k => simp only [choices,List.length_append,List.length_map,List.length_cons,Int.natCast_add,ih,choose]

theorem choose_outside (n k : Nat) (h : n<k) : choose n k=0 := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose] at *
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => rw [choose,ih (k+1) (by omega),ih k (by omega)]; simp

theorem choose_edge (n : Nat) : choose n n=1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [choose,choose_outside n (n+1) (by omega),ih]; simp

-- Adjacent binomial identity, derived purely from Pascal's recurrence.
theorem choose_step (n k : Nat) (h : k<=n) :
    ((k+1:Nat):Int)*choose n (k+1) = ((n-k:Nat):Int)*choose n k := by
  induction n generalizing k with
  | zero =>
    have hk : k=0 := by omega
    subst k
    rfl
  | succ n ih =>
    by_cases he : k=n+1
    · subst k; rw [choose_outside _ _ (by omega)]; simp
    · have hk : k<=n := by omega
      cases k with
      | zero =>
        simp only [choose_zero, Nat.sub_zero, Int.mul_one, Nat.zero_add, Int.natCast_succ]
        have h0 := ih 0 (by omega)
        simp only [Nat.zero_add,Int.natCast_one,Int.one_mul,Nat.sub_zero,choose_zero,Int.mul_one] at h0
        rw [choose,h0,choose_zero]
        simp
      | succ k =>
        have h1 := ih (k+1) (by omega)
        have h0 := ih k (by omega)
        rw [choose,choose]
        simp only [Int.natCast_succ] at *
        have hh : n+1-(k+1)=n-k := by omega
        rw [hh]
        have hd : ((n-k:Nat):Int)=((n-(k+1):Nat):Int)+1 := by omega
        grind

variable [DecidableEq A]

theorem count_nodup (xs : List A) (a : A) (hn : xs.Nodup) : xs.count a=if a ∈ xs then 1 else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,hn⟩ := List.nodup_cons.mp hn
    rw [List.count_cons,ih hn]
    by_cases h : a=x
    · subst a; simp [hx]
    · have hn' : x ≠ a := Ne.symm h
      simp [h,hn']

theorem perm_same_mem {xs ys : List A} (hx : xs.Nodup) (hy : ys.Nodup)
    (h : forall a, a ∈ xs ↔ a ∈ ys) : xs.Perm ys := by
  rw [List.perm_iff_count]
  intro a
  rw [count_nodup _ _ hx,count_nodup _ _ hy]
  simp [h a]

theorem filter_sub_eq {xs s : List A} (hn : xs.Nodup) (hs : s.Sublist xs) :
    xs.filter (fun x => decide (x∈s))=s := by
  induction hs with
  | slnil => rfl
  | cons a h ih =>
    obtain ⟨ha,ht⟩ := List.nodup_cons.mp hn
    have hna : a ∉ _ := fun ha' => ha (h.subset ha')
    simp [List.filter_cons,hna,ih ht]
  | @cons_cons s xs a h ih =>
    obtain ⟨ha,ht⟩ := List.nodup_cons.mp hn
    simp only [List.filter_cons,List.mem_cons,true_or,decide_true,if_true]
    have he : List.filter (fun x => decide (x=a ∨ x∈s)) xs = List.filter (fun x => decide (x∈s)) xs := by
      apply List.filter_congr
      intro x hx
      have hne : x≠a := fun h => ha (h ▸ hx)
      simp [hne]
    rw [he,ih ht]

theorem sub_ext {xs s t : List A} (hn : xs.Nodup) (hs : s.Sublist xs) (ht : t.Sublist xs)
    (he : forall x, x ∈ s ↔ x ∈ t) : s=t := by
  rw [← filter_sub_eq hn hs,← filter_sub_eq hn ht]
  apply List.filter_congr
  intro x hx
  simp [he x]

theorem filter_perm_subset {xs s : List A} (hx : xs.Nodup) (hs : s.Nodup) (h : s ⊆ xs) :
    (xs.filter (fun x => decide (x ∈ s))).Perm s := by
  apply perm_same_mem (List.Nodup.sublist List.filter_sublist hx) hs
  intro x; simp [List.mem_filter]
  exact fun hs => h hs

theorem subset_len {xs s : List A} (hx : xs.Nodup) (hs : s.Nodup) (h : s ⊆ xs) : s.length<=xs.length := by
  have hp := (filter_perm_subset hx hs h).length_eq
  have hl := List.length_filter_le (fun x => decide (x∈s)) xs
  omega

theorem subset_perm_len {xs s : List A} (hx : xs.Nodup) (hs : s.Nodup) (h : s ⊆ xs) (hl : s.length=xs.length) : s.Perm xs := by
  have hp := filter_perm_subset hx hs h
  have he := List.Sublist.eq_of_length List.filter_sublist (hp.length_eq.trans hl)
  rw [he] at hp
  exact hp.symm

theorem erase_not_mem {xs : List A} {a : A} (hn : xs.Nodup) : a ∉ xs.erase a := by
  by_cases ha : a∈xs
  · have h := (List.perm_cons_erase ha).nodup hn
    exact (List.nodup_cons.mp h).1
  · exact fun h => ha (List.erase_sublist.subset h)

theorem erase_mem {xs : List A} {a b : A} (hn : xs.Nodup) : b∈xs.erase a ↔ b∈xs ∧ b≠a := by
  by_cases h : b=a
  · subst b; simp [erase_not_mem hn]
  · simp [List.mem_erase_of_ne h,h]

theorem erase_filter (xs : List A) (a : A) (hn : xs.Nodup) : xs.erase a = xs.filter (fun x => decide (x≠a)) := by
  apply sub_ext hn List.erase_sublist List.filter_sublist
  intro b
  simp [erase_mem hn,List.mem_filter]

theorem erase_sub {xs s : List A} (a : A) (hn : xs.Nodup) (h : s.Sublist xs) : (s.erase a).Sublist (xs.erase a) := by
  rw [erase_filter xs a hn,erase_filter s a (h.nodup hn)]
  exact h.filter _

theorem map_nodup_inj {xs : List A} (f : A -> B) (hn : (xs.map f).Nodup) :
    forall a b, a∈xs -> b∈xs -> f a=f b -> a=b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    intro a b ha hb h
    simp only [List.mem_cons] at ha hb
    rcases ha with rfl | ha <;> rcases hb with rfl | hb
    · rfl
    · exact False.elim (hx (List.mem_map.mpr ⟨b,hb,h.symm⟩))
    · exact False.elim (hx (List.mem_map.mpr ⟨a,ha,h⟩))
    · exact ih ht a b ha hb h

theorem nodup_map_on {xs : List A} (f : A -> B) (hn : xs.Nodup)
    (h : forall a b, a∈xs -> b∈xs -> f a=f b -> a=b) : (xs.map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  exact (List.nodup_iff_pairwise_ne.mp hn).imp_of_mem (fun ha hb hn he => hn (h _ _ ha hb he))

theorem flatten_nodup (F : List (List A))
    (h1 : forall s, s∈F -> s.Nodup)
    (h2 : forall s t, s∈F -> t∈F -> s≠t -> forall x, x∈s -> x∉t)
    (hn : F.Nodup) : F.flatten.Nodup := by
  induction F with
  | nil => simp
  | cons s F ih =>
    obtain ⟨hs,hF⟩ := List.nodup_cons.mp hn
    simp only [List.flatten_cons,List.nodup_append]
    refine ⟨h1 s (by simp),ih (fun t ht => h1 t (by simp [ht])) (fun t u ht hu => h2 t u (by simp [ht]) (by simp [hu])) hF,?_⟩
    intro a ha b hb he
    subst b
    obtain ⟨t,ht,hat⟩ := List.mem_flatten.mp hb
    exact h2 s t (by simp) (by simp [ht]) (fun h => hs (h ▸ ht)) a ha hat

end Lists
-- A finite abelian group is represented by its operations and laws, not by
-- a cyclic surrogate. The carrier is supplied separately and enumerated once.
class AddAb (G : Type) extends Add G, Zero G, Neg G where
  assoc : forall a b c : G, (a+b)+c=a+(b+c)
  comm : forall a b : G, a+b=b+a
  zero_add : forall a : G, 0+a=a
  neg_add : forall a : G, -a+a=0

section Group
variable {G : Type} [AddAb G]

@[simp] theorem g_zero_add (a : G) : 0+a=a := AddAb.zero_add a
@[simp] theorem g_add_zero (a : G) : a+0=a := by rw [AddAb.comm,g_zero_add]
@[simp] theorem g_neg_add (a : G) : -a+a=0 := AddAb.neg_add a
@[simp] theorem g_add_neg (a : G) : a+ -a=0 := by rw [AddAb.comm,g_neg_add]
theorem g_assoc (a b c : G) : (a+b)+c=a+(b+c) := AddAb.assoc a b c
theorem g_comm (a b : G) : a+b=b+a := AddAb.comm a b
local instance : Std.Associative (fun a b : G => a+b) := ⟨g_assoc⟩
local instance : Std.Commutative (fun a b : G => a+b) := ⟨g_comm⟩

theorem g_cancel_left (a b c : G) (h : a+b=a+c) : b=c := by
  have hh := congrArg (fun x => -a+x) h
  simp only [← g_assoc,g_neg_add,g_zero_add] at hh
  exact hh

theorem g_cancel_right (a b c : G) (h : b+a=c+a) : b=c := by
  apply g_cancel_left a b c
  rw [g_comm a b,g_comm a c,h]

theorem g_neg_unique (a b : G) (h : a+b=0) : b= -a := by
  apply g_cancel_left a b (-a)
  rw [h,g_add_neg]
@[simp] theorem g_neg_neg (a : G) : -(-a)=a := (g_neg_unique (-a) a (g_neg_add a)).symm
@[simp] theorem g_neg_zero : -(0:G)=0 := by have h := g_neg_add (0:G); simpa using h

theorem g_neg_sum (a b : G) : -(a+b)= -a + -b := by
  symm
  apply g_neg_unique (a+b)
  calc
    (a+b)+(-a+ -b) = (a+ -a)+(b+ -b) := by ac_rfl
    _ = 0 := by simp

def smul : Nat -> G -> G
  | 0,_ => 0
  | n+1,x => x+smul n x
@[simp] theorem smul_zero (x : G) : smul 0 x=0 := rfl
@[simp] theorem smul_succ (n : Nat) (x : G) : smul (n+1) x=x+smul n x := rfl

theorem smul_add (n : Nat) (a b : G) : smul n (a+b)=smul n a+smul n b := by
  induction n with
  | zero => simp
  | succ n ih => simp only [smul_succ,ih]; ac_rfl

theorem smul_neg (n : Nat) (a : G) : smul n (-a)= -(smul n a) := by
  induction n with
  | zero => simp
  | succ n ih => simp only [smul_succ,ih,g_neg_sum]

theorem smul_natadd (n m : Nat) (a : G) : smul (n+m) a=smul n a+smul m a := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.succ_add,smul_succ,ih,smul_succ,g_assoc]

def gs : List G -> G
  | [] => 0
  | x::xs => x+gs xs
@[simp] theorem gs_nil : gs ([]:List G)=0 := rfl
@[simp] theorem gs_cons (x : G) (xs : List G) : gs (x::xs)=x+gs xs := rfl

theorem gs_append (xs ys : List G) : gs (xs++ys)=gs xs+gs ys := by
  induction xs <;> simp [*,g_assoc]

theorem gs_perm {xs ys : List G} (h : xs.Perm ys) : gs xs=gs ys := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y xs => simp only [gs_cons]; ac_rfl
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem gs_flat_const (F : List (List G)) (y : G) (h : forall s, s∈F -> gs s=y) :
    gs F.flatten=smul F.length y := by
  induction F with
  | nil => simp
  | cons s F ih => simp only [List.flatten_cons,gs_append,List.length_cons,smul_succ,h s (by simp),ih (fun t ht => h t (by simp [ht]))]

variable [DecidableEq G]
theorem gs_erase (xs : List G) (a : G) (ha : a∈xs) : gs (xs.erase a)=gs xs+ -a := by
  have hh := gs_perm (List.perm_cons_erase ha)
  rw [gs_cons] at hh
  rw [hh]
  calc
    gs (xs.erase a) = (a+ -a)+gs (xs.erase a) := by simp
    _ = a+gs (xs.erase a)+ -a := by ac_rfl

theorem gs_filter_partition (xs : List G) (f : G -> Bool) :
    gs xs=gs (xs.filter f)+gs (xs.filter (fun x => !f x)) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : f x <;> simp [List.filter_cons,h,ih] <;> ac_rfl

-- A list of actual group elements is perfect iff every element occurs exactly
-- once as a sum of r distinct indices. The list is assumed duplicate-free.
structure PerfectExact (A : List G) (r : Nat) where
  carrier : List G
  carrier_nodup : carrier.Nodup
  carrier_all : forall g : G, g∈carrier
  basis_nodup : A.Nodup
  r_pos : 0<r
  r_le : r<=A.length
  perfect : ((choices A r).map gs).Perm carrier

theorem PerfectExact.sum_nodup {A : List G} {r : Nat} (h : PerfectExact A r) : ((choices A r).map gs).Nodup :=
  h.perfect.symm.nodup h.carrier_nodup

theorem PerfectExact.sum_inj {A : List G} {r : Nat} (h : PerfectExact A r) (s t : List G)
    (hs : s∈choices A r) (ht : t∈choices A r) (he : gs s=gs t) : s=t :=
  map_nodup_inj gs h.sum_nodup s t hs ht he

theorem PerfectExact.exists_subset {A : List G} {r : Nat} (h : PerfectExact A r) (g : G) :
    Exists fun s => s∈choices A r ∧ gs s=g := by
  exact List.mem_map.mp (h.perfect.symm.subset (h.carrier_all g))

noncomputable def PerfectExact.R {A : List G} {r : Nat} (h : PerfectExact A r) (g : G) : List G :=
  Classical.choose (h.exists_subset g)
theorem PerfectExact.R_mem {A : List G} {r : Nat} (h : PerfectExact A r) (g : G) : h.R g∈choices A r :=
  (Classical.choose_spec (h.exists_subset g)).1
theorem PerfectExact.R_sum {A : List G} {r : Nat} (h : PerfectExact A r) (g : G) : gs (h.R g)=g :=
  (Classical.choose_spec (h.exists_subset g)).2

def superFiber (A : List G) (r : Nat) (y : G) : List (List G) :=
  (choices A (r+1)).filter (fun s => decide (gs s=y))

theorem super_mem {A : List G} {r : Nat} {s : List G} {y : G} :
    s∈superFiber A r y ↔ s∈choices A (r+1) ∧ gs s=y := by simp [superFiber,List.mem_filter]

theorem super_disjoint {A : List G} {r : Nat} (h : PerfectExact A r) (y : G) (s t : List G)
    (hs : s∈superFiber A r y) (ht : t∈superFiber A r y) (a : G) (ha : a∈s) (hb : a∈t) : s=t := by
  obtain ⟨hs',hys⟩ := super_mem.mp hs
  obtain ⟨ht',hyt⟩ := super_mem.mp ht
  have hss := choice_sub A (r+1) s hs'
  have htt := choice_sub A (r+1) t ht'
  have hsl := choice_len A (r+1) s hs'
  have htl := choice_len A (r+1) t ht'
  have hse : s.erase a ∈ choices A r := choice_of_sub (List.erase_sublist.trans hss) (by rw [List.length_erase_of_mem ha,hsl]; omega)
  have hte : t.erase a ∈ choices A r := choice_of_sub (List.erase_sublist.trans htt) (by rw [List.length_erase_of_mem hb,htl]; omega)
  have he := h.sum_inj (s.erase a) (t.erase a) hse hte (by rw [gs_erase s a ha,gs_erase t a hb,hys,hyt])
  apply sub_ext h.basis_nodup hss htt
  intro x
  by_cases hx : x=a
  · subst x; simp [ha,hb]
  · rw [← List.mem_erase_of_ne hx,he,List.mem_erase_of_ne hx]

theorem super_flat_nodup {A : List G} {r : Nat} (h : PerfectExact A r) (y : G) : (superFiber A r y).flatten.Nodup := by
  apply flatten_nodup
  · intro s hs; exact (choice_sub _ _ _ (super_mem.mp hs).1).nodup h.basis_nodup
  · intro s t hs ht hne a ha hb
    exact hne (super_disjoint h y s t hs ht a ha hb)
  · exact List.filter_sublist.nodup (choice_nodup A (r+1) h.basis_nodup)

theorem super_flat_subset {A : List G} {r : Nat} (y : G) : (superFiber A r y).flatten ⊆ A := by
  intro a ha
  obtain ⟨s,hs,has⟩ := List.mem_flatten.mp ha
  exact (choice_sub A (r+1) s (super_mem.mp hs).1).subset has

theorem flat_len_const {A : Type} (F : List (List A)) (k : Nat) (h : forall s, s∈F -> s.length=k) : F.flatten.length=F.length*k := by
  induction F with
  | nil => simp
  | cons s F ih => simp only [List.flatten_cons,List.length_append,List.length_cons,h s (by simp),ih (fun t ht => h t (by simp [ht])),Nat.add_mul,Nat.one_mul]; omega

theorem super_flat_len (A : List G) (r : Nat) (y : G) :
    (superFiber A r y).flatten.length=(superFiber A r y).length*(r+1) :=
  flat_len_const _ _ (fun s hs => choice_len _ _ _ (super_mem.mp hs).1)

theorem super_bound {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (y : G) :
    (superFiber A r y).length<=q := by
  have hl := subset_len h.basis_nodup (super_flat_nodup h y) (super_flat_subset y)
  rw [super_flat_len,hm] at hl
  apply Nat.le_of_not_gt
  intro hn
  have hlt : q+1 <= (superFiber A r y).length := by omega
  have hm' := Nat.mul_le_mul_right (r+1) hlt
  simp only [Nat.add_mul,Nat.one_mul] at hm'
  omega


theorem ls_indicator_one {B : Type} [DecidableEq B] (ys : List B) (b : B) (hn : ys.Nodup) :
    ls ys (fun y => if b=y then 1 else 0)=if b∈ys then 1 else 0 := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    obtain ⟨hy,hn⟩ := List.nodup_cons.mp hn
    rw [ls_cons,ih hn]
    by_cases h : b=y
    · subst b; simp [hy]
    · simp [h]

theorem fibre_count {B C : Type} [DecidableEq C] (xs : List B) (ys : List C) (f : B -> C)
    (hn : ys.Nodup) (ha : forall x, x∈xs -> f x∈ys) :
    ls ys (fun y => ((xs.filter (fun x => decide (f x=y))).length:Int)) = (xs.length:Int) := by
  induction xs with
  | nil =>
    simp only [List.filter_nil,List.length_nil,Int.natCast_zero]
    simpa using ls_const ys 0
  | cons x xs ih =>
    have he : ls ys (fun y => (((x::xs).filter (fun x => decide (f x=y))).length:Int)) =
        ls ys (fun y => (if f x=y then 1 else 0)+((xs.filter (fun x => decide (f x=y))).length:Int)) := by
      apply ls_congr; intro y hy
      by_cases h : f x=y <;> simp [List.filter_cons,h,Int.add_comm]
    rw [he,ls_add,ls_indicator_one ys (f x) hn,if_pos (ha x (by simp)),ih (fun t ht => ha t (by simp [ht]))]
    simp [Int.add_comm]

theorem ls_nonneg {B : Type} (xs : List B) (f : B -> Int) (h : forall x, x∈xs -> 0<=f x) : 0<=ls xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun t ht => h t (by simp [ht]))
    simp only [ls_cons]; omega

theorem ls_zero_forces {B : Type} (xs : List B) (f : B -> Int) (h : forall x, x∈xs -> 0<=f x)
    (hz : ls xs f=0) (b : B) (hb : b∈xs) : f b=0 := by
  induction xs with
  | nil => simp at hb
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : forall t, t∈xs -> 0<=f t := fun t ht => h t (by simp [ht])
    have ht := ls_nonneg xs f htail
    simp only [ls_cons] at hz
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · omega
    · exact ih htail (by omega) hb

theorem super_total {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) :
    ls h.carrier (fun y => ((superFiber A r y).length:Int)) = (q:Int)*(h.carrier.length:Int) := by
  have hf := fibre_count (choices A (r+1)) h.carrier gs h.carrier_nodup (fun s hs => h.carrier_all (gs s))
  change ls h.carrier (fun y => ((superFiber A r y).length:Int)) = _ at hf
  rw [hf,choice_count]
  have hc : choose A.length r=(h.carrier.length:Int) := by
    rw [← choice_count]
    have hl := h.perfect.length_eq
    simpa using congrArg (fun n : Nat => (n:Int)) hl
  have hd : A.length-r=q*(r+1) := by omega
  have he := choose_step A.length r h.r_le
  rw [hd,hc] at he
  simp only [Int.natCast_mul] at he
  have he' : ((r+1:Nat):Int)*(choose A.length (r+1)-(q:Int)*(h.carrier.length:Int))=0 := by grind
  have hpos : ((r+1:Nat):Int)≠0 := by omega
  have hh := (Int.mul_eq_zero.mp he').resolve_left hpos
  omega

theorem super_full {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (y : G) :
    (superFiber A r y).length=q := by
  have hn : forall z, z∈h.carrier -> 0<=(q:Int)-((superFiber A r z).length:Int) := by
    intro z hz; have := super_bound h hm z; omega
  have he : ls h.carrier (fun z => (q:Int)-((superFiber A r z).length:Int))=0 := by
    rw [ls_sub,ls_const,super_total h hm]; grind
  have hz := ls_zero_forces h.carrier _ hn he y (h.carrier_all y)
  omega


def uncovered (A : List G) (r : Nat) (y : G) : List G :=
  A.filter (fun a => decide (a∉(superFiber A r y).flatten))

theorem covered_perm {A : List G} {r : Nat} (h : PerfectExact A r) (y : G) :
    (A.filter (fun a => decide (a∈(superFiber A r y).flatten))).Perm (superFiber A r y).flatten :=
  filter_perm_subset h.basis_nodup (super_flat_nodup h y) (super_flat_subset y)

theorem filter_length_partition {B : Type} (xs : List B) (f : B -> Bool) :
    xs.length=(xs.filter f).length+(xs.filter (fun a => !f a)).length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases h : f x <;> simp [List.filter_cons,h] <;> omega

theorem uncovered_len {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (y : G) :
    (uncovered A r y).length=r := by
  have hp := (covered_perm h y).length_eq
  have hl := filter_length_partition A (fun a => decide (a∈(superFiber A r y).flatten))
  have hf : (A.filter (fun a => !decide (a∈(superFiber A r y).flatten))) = uncovered A r y := by
    apply List.filter_congr; intro a ha
    by_cases h : a∈(superFiber A r y).flatten <;> simp [h]
  rw [hf] at hl
  change A.length=(A.filter (fun a => decide (a∈(superFiber A r y).flatten))).length+(uncovered A r y).length at hl
  rw [hp,super_flat_len,super_full h hm y,hm] at hl
  omega

theorem uncovered_sum {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (y : G) :
    gs (uncovered A r y)=gs A+ -(smul q y) := by
  have hp := gs_perm (covered_perm h y)
  have he := gs_filter_partition A (fun a => decide (a∈(superFiber A r y).flatten))
  have hf : (A.filter (fun a => !decide (a∈(superFiber A r y).flatten))) = uncovered A r y := by
    apply List.filter_congr; intro a ha
    by_cases h : a∈(superFiber A r y).flatten <;> simp [h]
  rw [hf] at he
  change gs A=gs (A.filter (fun a => decide (a∈(superFiber A r y).flatten)))+gs (uncovered A r y) at he
  rw [hp,gs_flat_const _ y (fun s hs => (super_mem.mp hs).2),super_full h hm y] at he
  rw [he]
  calc
    gs (uncovered A r y) = (smul q y+ -(smul q y))+gs (uncovered A r y) := by simp
    _ = smul q y+gs (uncovered A r y)+ -(smul q y) := by ac_rfl

theorem uncovered_eq_R {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (y : G) :
    uncovered A r y=h.R (gs A+ -(smul q y)) := by
  apply h.sum_inj
  · exact choice_of_sub List.filter_sublist (uncovered_len h hm y)
  · exact h.R_mem _
  · rw [uncovered_sum h hm y,h.R_sum]

-- Canonical r+1-subset obtained by adjoining a fresh element to an r-subset.
def insertCanon (A : List G) (a : G) (s : List G) : List G :=
  A.filter (fun x => decide (x∈a::s))

theorem insert_perm {A s : List G} {a : G} (hA : A.Nodup) (hs : s.Sublist A) (ha : a∈A) (hn : a∉s) :
    (insertCanon A a s).Perm (a::s) := by
  apply filter_perm_subset hA (List.nodup_cons.mpr ⟨hn,hs.nodup hA⟩)
  intro x hx
  simp only [List.mem_cons] at hx
  rcases hx with rfl | hx
  · exact ha
  · exact hs.subset hx

theorem insert_choice {A s : List G} {a : G} {k : Nat} (hA : A.Nodup) (hs : s∈choices A k) (ha : a∈A) (hn : a∉s) :
    insertCanon A a s∈choices A (k+1) := by
  apply choice_of_sub List.filter_sublist
  change (insertCanon A a s).length=k+1
  rw [(insert_perm hA (choice_sub _ _ _ hs) ha hn).length_eq,List.length_cons,choice_len _ _ _ hs]

theorem insert_sum {A s : List G} {a : G} (hA : A.Nodup) (hs : s.Sublist A) (ha : a∈A) (hn : a∉s) :
    gs (insertCanon A a s)=a+gs s := gs_perm (insert_perm hA hs ha hn)

theorem insert_mem {A s : List G} {a x : G} (hA : A.Nodup) (hs : s.Sublist A) (ha : a∈A) (hn : a∉s) :
    x∈insertCanon A a s ↔ x=a ∨ x∈s := by
  exact ⟨fun h => List.mem_cons.mp ((insert_perm hA hs ha hn).subset h),fun h => (insert_perm hA hs ha hn).symm.subset (List.mem_cons.mpr h)⟩

theorem covered_iff {A : List G} {r : Nat} (h : PerfectExact A r) (y a : G) (ha : a∈A) :
    a∈(superFiber A r y).flatten ↔ a∉h.R (y+ -a) := by
  constructor
  · intro hm
    obtain ⟨s,hs,has⟩ := List.mem_flatten.mp hm
    obtain ⟨hs',hy⟩ := super_mem.mp hs
    have hss := choice_sub _ _ _ hs'
    have he : s.erase a ∈ choices A r := choice_of_sub (List.erase_sublist.trans hss) (by rw [List.length_erase_of_mem has,choice_len _ _ _ hs']; omega)
    have hR : s.erase a=h.R (y+ -a) := h.sum_inj _ _ he (h.R_mem _) (by rw [gs_erase s a has,hy,h.R_sum])
    rw [← hR]
    exact erase_not_mem (hss.nodup h.basis_nodup)
  · intro hn
    let s := h.R (y+ -a)
    have hs := h.R_mem (y+ -a)
    have hsub := choice_sub _ _ _ hs
    have hw : insertCanon A a s ∈ superFiber A r y := by
      apply super_mem.mpr
      refine ⟨insert_choice h.basis_nodup hs ha hn,?_⟩
      rw [insert_sum h.basis_nodup hsub ha hn]
      change a+gs (h.R (y+ -a))=y
      rw [h.R_sum,← g_assoc,g_comm a y,g_assoc,g_add_neg,g_add_zero]
    exact List.mem_flatten.mpr ⟨insertCanon A a s,hw,(insert_mem h.basis_nodup hsub ha hn).mpr (Or.inl rfl)⟩

theorem uncovered_mem {A : List G} {r : Nat} (h : PerfectExact A r) (y a : G) (ha : a∈A) :
    a∈uncovered A r y ↔ a∈h.R (y+ -a) := by
  change (a∈A.filter (fun b => decide (b∉(superFiber A r y).flatten))) ↔ _
  rw [List.mem_filter,decide_eq_true_eq]
  simp only [ha,true_and,covered_iff h y a ha]
  by_cases hh : a∈h.R (y+ -a) <;> simp [hh]

theorem smul_inj_saturated {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) :
    Function.Injective (fun y : G => smul q y) := by
  intro x y he
  change smul q x=smul q y at he
  have hR : h.R x=h.R y := by
    apply sub_ext h.basis_nodup (choice_sub _ _ _ (h.R_mem x)) (choice_sub _ _ _ (h.R_mem y))
    intro a
    by_cases ha : a∈A
    · have h1 := uncovered_mem h (x+a) a ha
      have h2 := uncovered_mem h (y+a) a ha
      simp only [g_assoc,g_add_neg,g_add_zero] at h1 h2
      have hd : uncovered A r (x+a)=uncovered A r (y+a) := by
        rw [uncovered_eq_R h hm,uncovered_eq_R h hm,smul_add,smul_add,he]
      rw [← h1,← h2,hd]
    · have hx : a∉h.R x := fun hh => ha ((choice_sub _ _ _ (h.R_mem x)).subset hh)
      have hy : a∉h.R y := fun hh => ha ((choice_sub _ _ _ (h.R_mem y)).subset hh)
      simp [hx,hy]
  exact (h.R_sum x).symm.trans ((congrArg gs hR).trans (h.R_sum y))


def deletedSums (A : List G) (r : Nat) (a : G) : List G := (choices (A.erase a) (r-1)).map gs

theorem deletedSum_iff {A : List G} {r : Nat} (h : PerfectExact A r) (a u : G) (ha : a∈A) :
    u∈deletedSums A r a ↔ a∈h.R (u+a) := by
  constructor
  · intro hu
    obtain ⟨s,hs,he⟩ := List.mem_map.mp hu
    have hsub := (choice_sub _ _ _ hs).trans List.erase_sublist
    have hn : a∉s := fun hm => erase_not_mem h.basis_nodup ((choice_sub _ _ _ hs).subset hm)
    have hin := insert_choice h.basis_nodup (choice_of_sub hsub (choice_len _ _ _ hs)) ha hn
    have hr : r-1+1=r := by have := h.r_pos; omega
    rw [hr] at hin
    have hR : insertCanon A a s=h.R (u+a) := h.sum_inj _ _ hin (h.R_mem _) (by rw [insert_sum h.basis_nodup hsub ha hn,he,h.R_sum,g_comm])
    rw [← hR]
    exact (insert_mem h.basis_nodup hsub ha hn).mpr (Or.inl rfl)
  · intro hu
    let s := h.R (u+a)
    have hs := choice_sub _ _ _ (h.R_mem (u+a))
    have he : s.erase a ∈ choices (A.erase a) (r-1) := choice_of_sub (erase_sub a h.basis_nodup hs) (by rw [List.length_erase_of_mem hu,choice_len _ _ _ (h.R_mem (u+a))])
    apply List.mem_map.mpr
    refine ⟨s.erase a,he,?_⟩
    rw [gs_erase s a hu]
    change gs (h.R (u+a))+ -a=u
    rw [h.R_sum,g_assoc,g_add_neg,g_add_zero]

theorem deletedSums_nodup {A : List G} {r : Nat} (h : PerfectExact A r) (a : G) (ha : a∈A) :
    (deletedSums A r a).Nodup := by
  apply nodup_map_on gs (choice_nodup _ _ (List.erase_sublist.nodup h.basis_nodup))
  intro s t hs ht he
  have hss := choice_sub _ _ _ hs
  have htt := choice_sub _ _ _ ht
  have hsa := hss.trans List.erase_sublist
  have hta := htt.trans List.erase_sublist
  have hn : a∉A.erase a := erase_not_mem h.basis_nodup
  have hns : a∉s := fun hh => hn (hss.subset hh)
  have hnt : a∉t := fun hh => hn (htt.subset hh)
  have hs' := insert_choice h.basis_nodup (choice_of_sub hsa (choice_len _ _ _ hs)) ha hns
  have ht' := insert_choice h.basis_nodup (choice_of_sub hta (choice_len _ _ _ ht)) ha hnt
  have hr : r-1+1=r := by have := h.r_pos; omega
  rw [hr] at hs' ht'
  have hh := h.sum_inj _ _ hs' ht' (by rw [insert_sum h.basis_nodup hsa ha hns,insert_sum h.basis_nodup hta ha hnt,he])
  apply sub_ext (List.erase_sublist.nodup h.basis_nodup) hss htt
  intro x
  by_cases hx : x=a
  · subst x; simp [hns,hnt]
  · have h1 := insert_mem (x:=x) h.basis_nodup hsa ha hns
    have h2 := insert_mem (x:=x) h.basis_nodup hta ha hnt
    simp only [hx,false_or] at h1 h2
    rw [← h1,← h2,hh]

-- This is S-(2q+1)a-qu, written in the form most directly implied by
-- the uncovered-set incidence identity.
def satAffine (A : List G) (q : Nat) (a u : G) : G := gs A+ -(smul q (u+a+a))+ -a

theorem satAffine_explicit (A : List G) (q : Nat) (a u : G) :
    satAffine A q a u=gs A+ -(smul (2*q+1) a)+ -(smul q u) := by
  unfold satAffine
  have hn : 2*q=q+q := by omega
  rw [hn,smul_succ,smul_natadd,smul_add,smul_add,g_neg_sum,g_neg_sum,g_neg_sum,g_neg_sum]
  ac_rfl

theorem satAffine_closed {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (a u : G) (ha : a∈A) (hu : u∈deletedSums A r a) :
    satAffine A q a u ∈ deletedSums A r a := by
  have hR := (deletedSum_iff h a u ha).mp hu
  have hd := (uncovered_mem h (u+a+a) a ha).mpr (by simpa only [g_assoc,g_add_neg,g_add_zero] using hR)
  rw [uncovered_eq_R h hm] at hd
  apply (deletedSum_iff h a _ ha).mpr
  unfold satAffine
  rw [g_assoc,g_neg_add,g_add_zero]
  exact hd

theorem satAffine_inj {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (a : G) : Function.Injective (satAffine A q a) := by
  intro u v he
  unfold satAffine at he
  have h1 := g_cancel_right (-a) _ _ he
  have h2 := g_cancel_left (gs A) _ _ h1
  have h3 := congrArg (fun x : G => -x) h2
  simp only [g_neg_neg] at h3
  have h4 := smul_inj_saturated h hm h3
  exact g_cancel_right a _ _ (g_cancel_right a _ _ h4)

theorem satAffine_perm {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r) (a : G) (ha : a∈A) :
    ((deletedSums A r a).map (satAffine A q a)).Perm (deletedSums A r a) := by
  apply subset_perm_len (deletedSums_nodup h a ha)
  · exact nodup_map_on _ (deletedSums_nodup h a ha) (fun u v hu hv he => satAffine_inj h hm a he)
  · intro v hv
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hv
    exact satAffine_closed h hm a u ha hu
  · simp


-- A projection to Z/cZ is represented by integer lifts. No choice of
-- representatives, and no injectivity of projected labels, is assumed.
structure ModProjection (pi : G -> Int) (c : Int) : Prop where
  zero : c ∣ pi 0
  add : forall a b, c ∣ pi (a+b)-pi a-pi b

theorem ModProjection.neg {pi : G -> Int} {c : Int} (hp : ModProjection pi c) (a : G) : c ∣ pi (-a)+pi a := by
  have h := hp.add (-a) a
  rw [g_neg_add] at h
  have h' := Int.dvd_sub hp.zero h
  have he : pi 0-(pi 0-pi (-a)-pi a)=pi (-a)+pi a := by omega
  rwa [he] at h'

theorem ModProjection.sum {pi : G -> Int} {c : Int} (hp : ModProjection pi c) (xs : List G) :
    c ∣ pi (gs xs)-(xs.map pi).sum := by
  induction xs with
  | nil => simpa using hp.zero
  | cons x xs ih =>
    simp only [gs_cons,List.map_cons,List.sum_cons]
    have he : pi (x+gs xs)-(pi x+(xs.map pi).sum) = (pi (x+gs xs)-pi x-pi (gs xs))+(pi (gs xs)-(xs.map pi).sum) := by omega
    rw [he]
    exact Int.dvd_add (hp.add x (gs xs)) ih

theorem ModProjection.smul_mod {pi : G -> Int} {c : Int} (hp : ModProjection pi c) (n : Nat) (a : G) :
    c ∣ pi (smul n a)-(n:Int)*pi a := by
  induction n with
  | zero => simpa using hp.zero
  | succ n ih =>
    simp only [smul_succ,Int.natCast_succ]
    have he : pi (a+smul n a)-((n:Int)+1)*pi a = (pi (a+smul n a)-pi a-pi (smul n a))+(pi (smul n a)-(n:Int)*pi a) := by grind
    rw [he]
    exact Int.dvd_add (hp.add a (smul n a)) ih

theorem mod_eq_of_dvd {c a b : Int} (h : c ∣ a-b) : a%c=b%c :=
  Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h)

theorem ModProjection.affine {pi : G -> Int} {c : Int} (hp : ModProjection pi c) (A : List G) (q : Nat) (a u : G) :
    c ∣ pi (satAffine A q a u)-((A.map pi).sum-((2*q+1:Nat):Int)*pi a-(q:Int)*pi u) := by
  rw [satAffine_explicit]
  let X := gs A
  let Y := smul (2*q+1) a
  let Z := smul q u
  change c ∣ pi (X+ -Y+ -Z)-((A.map pi).sum-((2*q+1:Nat):Int)*pi a-(q:Int)*pi u)
  have h1 := hp.add (X+ -Y) (-Z)
  have h2 := hp.add X (-Y)
  have h3 := hp.sum A
  have h4 := hp.neg Y
  have h5 := hp.neg Z
  have h6 := hp.smul_mod (2*q+1) a
  have h7 := hp.smul_mod q u
  change c ∣ pi X-(A.map pi).sum at h3
  change c ∣ pi Y-((2*q+1:Nat):Int)*pi a at h6
  change c ∣ pi Z-(q:Int)*pi u at h7
  have hh := Int.dvd_sub (Int.dvd_add (Int.dvd_add (Int.dvd_add (Int.dvd_add h1 h2) h3) h4) h5) (Int.dvd_add h6 h7)
  have he : pi (X+ -Y+ -Z)-((A.map pi).sum-((2*q+1:Nat):Int)*pi a-(q:Int)*pi u) =
      (pi (X+ -Y+ -Z)-pi (X+ -Y)-pi (-Z))+(pi (X+ -Y)-pi X-pi (-Y))+(pi X-(A.map pi).sum)+(pi (-Y)+pi Y)+(pi (-Z)+pi Z)-((pi Y-((2*q+1:Nat):Int)*pi a)+(pi Z-(q:Int)*pi u)) := by omega
  rw [he]
  exact hh

theorem list_map_eq_on {B C : Type} (xs : List B) (f g : B -> C) (h : forall x, x∈xs -> f x=g x) : xs.map f=xs.map g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,h x (by simp),ih (fun t ht => h t (by simp [ht]))]

theorem projected_affine_perm {A : List G} {r q : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r)
    (a : G) (ha : a∈A) (pi : G -> Int) (c : Int) (hp : ModProjection pi c) :
    let L := (A.erase a).map pi
    let b := -(q:Int)
    let d := (A.map pi).sum-((2*q+1:Nat):Int)*pi a
    ((choices L (r-1)).map (fun s => s.sum%c)).Perm
      ((choices L (r-1)).map (fun s => (d+b*s.sum)%c)) := by
  dsimp only
  rw [choice_map,List.map_map,List.map_map]
  have hh := (satAffine_perm h hm a ha).map (fun z => pi z%c)
  unfold deletedSums at hh
  simp only [List.map_map,Function.comp_def] at hh
  have he : (choices (A.erase a) (r-1)).map (fun s => pi (gs s)%c) =
      (choices (A.erase a) (r-1)).map (fun s => ((s.map pi).sum)%c) := by
    apply list_map_eq_on; intro s hs; exact mod_eq_of_dvd (hp.sum s)
  have he' : (choices (A.erase a) (r-1)).map (fun s => pi (satAffine A q a (gs s))%c) =
      (choices (A.erase a) (r-1)).map (fun s => ((A.map pi).sum-((2*q+1:Nat):Int)*pi a+ -(q:Int)*(s.map pi).sum)%c) := by
    apply list_map_eq_on; intro s hs
    have h1 := hp.affine A q a (gs s)
    have h2 : c ∣ -(q:Int)*(pi (gs s)-(s.map pi).sum) := Int.dvd_mul_of_dvd_right (hp.sum s)
    have hh := Int.dvd_add h1 h2
    apply mod_eq_of_dvd
    have hform : pi (satAffine A q a (gs s))-((A.map pi).sum-((2*q+1:Nat):Int)*pi a+ -(q:Int)*(s.map pi).sum) =
        (pi (satAffine A q a (gs s))-((A.map pi).sum-((2*q+1:Nat):Int)*pi a-(q:Int)*pi (gs s)))+ -(q:Int)*(pi (gs s)-(s.map pi).sum) := by grind
    rwa [hform]
  rw [he,he'] at hh
  simpa only [Function.comp_def] using hh.symm

-- Elementary symmetric polynomials are invariant under reordering indexed
-- labels. This closes the same-polynomial requirement for every deletion.
theorem elem_perm {xs ys : List Int} (h : xs.Perm ys) (j : Nat) : elem xs j=elem ys j := by
  induction h generalizing j with
  | nil => rfl
  | cons x h ih => cases j <;> simp [elem_rec,ih]
  | swap x y xs =>
    cases j with
    | zero => simp
    | succ j =>
      cases j with
      | zero => simp only [elem_rec,elem_zero]; grind
      | succ j => simp only [elem_rec]; grind
  | trans h1 h2 ih1 ih2 => exact (ih1 j).trans (ih2 j)

theorem evalTrunc_perm {xs ys : List Int} (h : xs.Perm ys) (x : Int) (j : Nat) : evalTrunc xs x j=evalTrunc ys x j := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [evalTrunc,ih,elem_perm h]

-- Main theorem: the affine-root obstruction is derived from the genuine
-- finite abelian perfect-basis predicate, not an assumed projected symmetry.
-- The arithmetic premises are stated exactly as modular divisibility and a
-- Bezout unit certificate, to cover every modulus, not just a prime.
theorem perfect_conditional_root {A : List G} {r q j : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r)
    (pi : G -> Int) (c : Int) (hp : ModProjection pi c)
    (hc : forall i : Nat, i<j -> i<=r-1 -> c ∣ choose (A.length-1-i) (r-1-i))
    (u v : Int) (hu : u*((1- (-(q:Int))^j)*fact j*weight (A.length-1) (r-1) j)+v*c=1)
    (a : G) (ha : a∈A) : c ∣ evalTrunc (A.map pi) (pi a) j := by
  let L := (A.erase a).map pi
  have hL : L.length=A.length-1 := by simp [L,List.length_erase_of_mem ha]
  have hperm : (A.map pi).Perm (pi a::L) := (List.perm_cons_erase ha).map pi
  rw [evalTrunc_perm hperm]
  apply conditional_polynomial_root L (pi a) (r-1) j ((A.map pi).sum-((2*q+1:Nat):Int)*pi a) (-(q:Int)) c u v
  · intro i hi hir; rw [hL]; exact hc i hi hir
  · exact projected_affine_perm h hm a ha pi c hp
  · rwa [hL]

#print axioms choice_count
#print axioms choose_step
#print axioms super_full
#print axioms uncovered_eq_R
#print axioms smul_inj_saturated
#print axioms satAffine_perm
#print axioms projected_affine_perm
#print axioms perfect_conditional_root
end Group
end Sniper.Agent14
