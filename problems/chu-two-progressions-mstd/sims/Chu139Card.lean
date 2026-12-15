import Std
namespace Chu139Card

-- A finite set of integers represented by a duplicate-free list. Extensional
-- cardinality, rather than list equality, is used throughout.
def dedup : List Int → List Int
  | [] => []
  | x::xs => if x∈xs then dedup xs else x::dedup xs

theorem mem_dedup (x : Int) (xs : List Int) : x∈dedup xs ↔ x∈xs := by
  induction xs with
  | nil => simp [dedup]
  | cons y ys ih =>
    by_cases h : y∈ys
    · simp [dedup,h,ih]
      intro he
      simpa [he] using h
    · simp [dedup,h,ih]

theorem nodup_dedup (xs : List Int) : (dedup xs).Nodup := by
  induction xs with
  | nil => simp [dedup]
  | cons y ys ih =>
    by_cases h : y∈ys
    · simp [dedup,h,ih]
    · simp [dedup,h,ih,mem_dedup]

structure FS where
  xs : List Int
  nd : xs.Nodup

instance : Membership Int FS where mem s x := x∈s.xs
instance (s : FS) (x : Int) : Decidable (x∈s) := inferInstanceAs (Decidable (x∈s.xs))

def ofList (xs : List Int) : FS := ⟨dedup xs,nodup_dedup xs⟩
def card (s : FS) : Int := (s.xs.length : Int)
def un (s t : FS) : FS := ofList (s.xs++t.xs)
def cap (s t : FS) : FS := ofList (s.xs.filter fun x => decide (x∈t))
def diff (s t : FS) : FS := ofList (s.xs.filter fun x => decide (x∉t))
def img (f : Int → Int) (s : FS) : FS := ofList (s.xs.map f)
def pairImg (f : Int → Int → Int) (s t : FS) : FS :=
  ofList (s.xs.flatMap fun x => t.xs.map (f x))
def plus (s t : FS) : FS := pairImg (·+·) s t
def sub (s t : FS) : FS := pairImg (·-·) s t
def neg (s : FS) : FS := img (fun x => -x) s
def shift (s : FS) (d : Int) : FS := img (fun x => x+d) s

@[simp] theorem mem_ofList (x : Int) (xs : List Int) : x∈ofList xs ↔ x∈xs :=
  mem_dedup x xs
@[simp] theorem mem_un (x : Int) (s t : FS) : x∈un s t ↔ x∈s ∨ x∈t := by
  simp only [un,mem_ofList,List.mem_append]
  rfl
@[simp] theorem mem_cap (x : Int) (s t : FS) : x∈cap s t ↔ x∈s ∧ x∈t := by
  simp only [cap,mem_ofList,List.mem_filter,decide_eq_true_eq]
  rfl
@[simp] theorem mem_diff (x : Int) (s t : FS) : x∈diff s t ↔ x∈s ∧ x∉t := by
  simp only [diff,mem_ofList,List.mem_filter,decide_eq_true_eq]
  rfl
@[simp] theorem mem_img (x : Int) (f : Int → Int) (s : FS) : x∈img f s ↔ ∃ y, y∈s ∧ f y=x := by
  simp only [img,mem_ofList,List.mem_map]
  rfl
@[simp] theorem mem_pairImg (x : Int) (f : Int → Int → Int) (s t : FS) :
    x∈pairImg f s t ↔ ∃ y, y∈s ∧ ∃ z, z∈t ∧ f y z=x := by
  simp only [pairImg,mem_ofList,List.mem_flatMap,List.mem_map]
  rfl
@[simp] theorem mem_plus (x : Int) (s t : FS) : x∈plus s t ↔ ∃ y, y∈s ∧ ∃ z, z∈t ∧ y+z=x := by
  simp [plus]
@[simp] theorem mem_sub (x : Int) (s t : FS) : x∈sub s t ↔ ∃ y, y∈s ∧ ∃ z, z∈t ∧ y-z=x := by
  simp [sub]
@[simp] theorem mem_neg (x : Int) (s : FS) : x∈neg s ↔ -x∈s := by
  simp only [neg,mem_img]
  constructor
  · intro ⟨y,hy,he⟩
    have hy' : y= -x := by omega
    simpa [hy'] using hy
  · intro h
    exact ⟨-x,h,by omega⟩
@[simp] theorem mem_shift (x : Int) (s : FS) (d : Int) : x∈shift s d ↔ x-d∈s := by
  simp only [shift,mem_img]
  constructor
  · intro ⟨y,hy,he⟩
    have hy' : y=x-d := by omega
    simpa [hy'] using hy
  · intro h; exact ⟨x-d,h,by omega⟩

-- Cardinality depends only on the finite subset, not the list order.
theorem card_congr (s t : FS) (h : ∀ x : Int, x∈s ↔ x∈t) : card s=card t := by
  have hp := (List.perm_ext_iff_of_nodup s.nd t.nd).2 h
  simp [card,hp.length_eq]

theorem card_ofList_nd (xs : List Int) (h : xs.Nodup) : card (ofList xs) = (xs.length : Int) := by
  apply card_congr (ofList xs) ⟨xs,h⟩
  intro x; exact mem_ofList x xs

theorem card_union_disjoint (s t : FS) (h : ∀ x : Int, x∈s → x∉t) :
    card (un s t) = card s+card t := by
  have hn : (s.xs++t.xs).Nodup := by
    apply List.nodup_append.2
    refine ⟨s.nd,t.nd,?_⟩
    intro a ha b hb he
    subst b
    exact h a ha hb
  rw [un,card_ofList_nd _ hn]
  simp [card]

theorem card_split (s t : FS) : card (diff s t)+card (cap s t)=card s := by
  have hd : ∀ x : Int, x∈diff s t → x∉cap s t := by
    intro x h
    simp only [mem_diff,mem_cap] at *
    grind
  have he : card (un (diff s t) (cap s t))=card s := by
    apply card_congr
    intro x; simp; grind
  rw [card_union_disjoint _ _ hd] at he
  exact he

theorem card_union (s t : FS) : card (un s t)=card s+card (diff t s) := by
  have hd : ∀ x : Int, x∈s → x∉diff t s := by
    intro x hs; simp [hs]
  have he : card (un s t)=card (un s (diff t s)) := by
    apply card_congr
    intro x; simp; grind
  rw [he,card_union_disjoint _ _ hd]

theorem card_three (c u v : FS) :
    card (un (un c u) v)+card (diff (cap u v) c)=
      card c+card (diff u c)+card (diff v c) := by
  rw [card_union (un c u) v,card_union c u]
  have hs := card_split (diff v c) u
  have h1 : card (diff (diff v c) u)=card (diff v (un c u)) := by
    apply card_congr; intro x; simp; grind
  have h2 : card (cap (diff v c) u)=card (diff (cap u v) c) := by
    apply card_congr; intro x; simp; grind
  rw [h1,h2] at hs
  omega

theorem card_img_inj (s : FS) (f : Int → Int) (h : ∀ x y, f x=f y → x=y) :
    card (img f s)=card s := by
  have hn : (s.xs.map f).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    apply List.Pairwise.imp _ s.nd
    intro x y hxy hfe
    exact hxy (h x y hfe)
  rw [img,card_ofList_nd _ hn]
  simp [card]

theorem card_neg (s : FS) : card (neg s)=card s := by
  apply card_img_inj
  intro x y h; omega

theorem card_shift (s : FS) (d : Int) : card (shift s d)=card s := by
  apply card_img_inj
  intro x y h; omega

def Sym (s : FS) (p : Int) : Prop := ∀ x : Int, x∈s ↔ p-x∈s

theorem sub_sym (s : FS) : Sym (sub s s) 0 := by
  intro x
  simp only [mem_sub,Int.zero_sub]
  constructor
  · intro ⟨y,hy,z,hz,he⟩; exact ⟨z,hz,y,hy,by omega⟩
  · intro ⟨y,hy,z,hz,he⟩; exact ⟨z,hz,y,hy,by omega⟩

-- The actual sum/difference set decompositions for arbitrary finite X,Y.
theorem mem_union_plus (x : Int) (s t : FS) :
    x∈plus (un s t) (un s t) ↔ x∈un (un (plus s s) (plus t s)) (plus t t) := by
  simp only [mem_plus,mem_un]
  constructor
  · intro ⟨y,hy,z,hz,he⟩
    rcases hy with hy|hy <;> rcases hz with hz|hz
    · exact Or.inl (Or.inl ⟨y,hy,z,hz,he⟩)
    · exact Or.inl (Or.inr ⟨z,hz,y,hy,by omega⟩)
    · exact Or.inl (Or.inr ⟨y,hy,z,hz,he⟩)
    · exact Or.inr ⟨y,hy,z,hz,he⟩
  · intro h
    rcases h with (h|h)|h
    · obtain ⟨y,hy,z,hz,he⟩ := h; exact ⟨y,Or.inl hy,z,Or.inl hz,he⟩
    · obtain ⟨y,hy,z,hz,he⟩ := h; exact ⟨y,Or.inr hy,z,Or.inl hz,he⟩
    · obtain ⟨y,hy,z,hz,he⟩ := h; exact ⟨y,Or.inr hy,z,Or.inr hz,he⟩

theorem mem_union_sub (x : Int) (s t : FS) :
    x∈sub (un s t) (un s t) ↔ x∈un (un (un (sub t s) (neg (sub t s))) (sub s s)) (sub t t) := by
  simp only [mem_sub,mem_un,mem_neg]
  constructor
  · intro ⟨y,hy,z,hz,he⟩
    rcases hy with hy|hy <;> rcases hz with hz|hz
    · exact Or.inl (Or.inr ⟨y,hy,z,hz,he⟩)
    · exact Or.inl (Or.inl (Or.inr ⟨z,hz,y,hy,by omega⟩))
    · exact Or.inl (Or.inl (Or.inl ⟨y,hy,z,hz,he⟩))
    · exact Or.inr ⟨y,hy,z,hz,he⟩
  · intro h
    rcases h with ((h|h)|h)|h
    · obtain ⟨y,hy,z,hz,he⟩ := h; exact ⟨y,Or.inr hy,z,Or.inl hz,he⟩
    · obtain ⟨y,hy,z,hz,he⟩ := h; exact ⟨z,Or.inl hz,y,Or.inr hy,by omega⟩
    · obtain ⟨y,hy,z,hz,he⟩ := h; exact ⟨y,Or.inl hy,z,Or.inl hz,he⟩
    · obtain ⟨y,hy,z,hz,he⟩ := h; exact ⟨y,Or.inr hy,z,Or.inr hz,he⟩

-- Reflection of X converts a mixed sum translated by -p to Y-X.
theorem mem_shift_plus_sym (x : Int) (s t : FS) (p : Int) (hs : Sym s p) :
    x∈shift (plus t s) (-p) ↔ x∈sub t s := by
  simp only [mem_shift,mem_plus,mem_sub]
  constructor
  · intro ⟨y,hy,z,hz,he⟩
    exact ⟨y,hy,p-z,(hs z).1 hz,by omega⟩
  · intro ⟨y,hy,z,hz,he⟩
    exact ⟨y,hy,p-z,(hs z).1 hz,by omega⟩

theorem mem_shift_self (x : Int) (s : FS) (p q : Int) (hs : Sym s q) :
    x∈shift (plus s s) (-p) ↔ x∈shift (sub s s) (q-p) := by
  simp only [mem_shift,mem_plus,mem_sub]
  constructor
  · intro ⟨y,hy,z,hz,he⟩; exact ⟨y,hy,q-z,(hs z).1 hz,by omega⟩
  · intro ⟨y,hy,z,hz,he⟩; exact ⟨y,hy,q-z,(hs z).1 hz,by omega⟩

theorem mem_cross_reflect (x : Int) (s t : FS) (p q : Int) (hs : Sym s p) (ht : Sym t q) :
    x∈shift (sub t s) (p-q) ↔ x∈neg (sub t s) := by
  simp only [mem_shift,mem_sub,mem_neg]
  constructor
  · intro ⟨y,hy,z,hz,he⟩
    exact ⟨q-y,(ht y).1 hy,p-z,(hs z).1 hz,by omega⟩
  · intro ⟨y,hy,z,hz,he⟩
    exact ⟨q-y,(ht y).1 hy,p-z,(hs z).1 hz,by omega⟩

-- The main general accounting identity: no arithmetic-progression or
-- non-overlap assumptions are hidden in the proof, only central symmetry
-- of each individual summand, which is proved for APs below.
theorem symmetric_accounting (s t : FS) (p q : Int) (hs : Sym s p) (ht : Sym t q) :
    let A := un s t
    let U := sub s s
    let V := sub t t
    let C := sub t s
    let d := q-p
    let L0 := card (diff (cap U V) C)
    let M0 := card (diff (diff C (neg C)) (un U V))
    let N0 := card (diff (cap U (shift V d)) C)
    card (sub A A)-card (plus A A)=M0+N0-L0 := by
  dsimp
  let U := sub s s
  let V := sub t t
  let C := sub t s
  let d := q-p
  have hsum : card (plus (un s t) (un s t))=card (un (un C U) (shift V d)) := by
    rw [← card_shift (plus (un s t) (un s t)) (-p)]
    apply card_congr
    intro x
    rw [mem_shift,mem_union_plus]
    simp only [mem_un]
    have h1 := mem_shift_plus_sym x s t p hs
    have h2 := mem_shift_plus_sym x s s p hs
    have h3 := mem_shift_self x t p q ht
    simp only [mem_shift] at h1 h2 h3
    dsimp [C,U,V,d]
    simp only [mem_shift]
    grind
  have hdif : card (sub (un s t) (un s t))=card (un (un (un C U) V) (neg C)) := by
    apply card_congr
    intro x
    rw [mem_union_sub]
    simp only [mem_un]
    dsimp [C,U,V]
    grind
  have hV : card (diff (shift V d) C)=card (diff V C) := by
    rw [← card_shift (diff (shift V d) C) (-d),← card_neg (diff V C)]
    apply card_congr
    intro x
    simp only [mem_shift,mem_diff,mem_neg]
    have h1 : x- -d-d=x := by omega
    rw [h1]
    have h2 := mem_cross_reflect x s t p q hs ht
    simp only [mem_shift,mem_neg] at h2
    have h3 := sub_sym t x
    simp only [Int.zero_sub] at h3
    dsimp [C,V,d]
    grind
  have hM : card (diff (neg C) (un (un C U) V)) = card (diff (diff C (neg C)) (un U V)) := by
    rw [← card_neg (diff (neg C) (un (un C U) V))]
    apply card_congr
    intro x
    simp only [mem_neg,mem_diff,mem_un,Int.neg_neg]
    have h1 := sub_sym s x
    have h2 := sub_sym t x
    simp only [Int.zero_sub] at h1 h2
    dsimp [C,U,V]
    grind
  have hS := card_three C U (shift V d)
  have hD := card_three C U V
  rw [card_union] at hdif
  rw [hV] at hS
  rw [hM] at hdif
  change card (sub (un s t) (un s t))-card (plus (un s t) (un s t))=
      card (diff (diff C (neg C)) (un U V))+card (diff (cap U (shift V d)) C)-card (diff (cap U V) C)
  omega

-- Concrete arithmetic progression, with Nat n denoting number of steps.
def AP (a c : Int) (n : Nat) : FS := ofList ((List.range (n+1)).map fun (i : Nat) => c+a*(i:Int))

@[simp] theorem mem_AP (x a c : Int) (n : Nat) :
    x∈AP a c n ↔ ∃ i : Int, 0≤i ∧ i≤(n:Int) ∧ x=c+a*i := by
  simp only [AP,mem_ofList,List.mem_map,List.mem_range]
  constructor
  · intro ⟨i,hi,he⟩
    exact ⟨(i:Int),by omega,by omega,he.symm⟩
  · intro ⟨i,hi,hn,he⟩
    refine ⟨i.toNat,by omega,?_⟩
    rw [Int.toNat_of_nonneg hi]
    exact he.symm

theorem AP_sym (a c : Int) (n : Nat) : Sym (AP a c n) (2*c+a*(n:Int)) := by
  intro x
  simp only [mem_AP]
  constructor
  · intro ⟨i,hi,hn,he⟩
    refine ⟨(n:Int)-i,by omega,by omega,?_⟩
    grind
  · intro ⟨i,hi,hn,he⟩
    refine ⟨(n:Int)-i,by omega,by omega,?_⟩
    grind

-- Exactly the finite-cardinality identity used in the proof of Chu 17.
-- AP(0,a,n) union AP(c,b,m) with n,m arbitrary natural numbers of steps.
theorem actual_AP_accounting (a b c : Int) (n m : Nat) :
    let X := AP a 0 n
    let Y := AP b c m
    let A := un X Y
    let U := sub X X
    let V := sub Y Y
    let C := sub Y X
    let d := 2*c+b*(m:Int)-a*(n:Int)
    let L0 := card (diff (cap U V) C)
    let M0 := card (diff (diff C (neg C)) (un U V))
    let N0 := card (diff (cap U (shift V d)) C)
    card (sub A A)-card (plus A A)=M0+N0-L0 := by
  have hs := AP_sym a 0 n
  simp at hs
  exact symmetric_accounting (AP a 0 n) (AP b c m) (a*(n:Int)) (2*c+b*(m:Int)) hs (AP_sym b c m)

#print axioms actual_AP_accounting
#print axioms symmetric_accounting
#print axioms AP_sym
#print axioms mem_AP
#print axioms card_three
#print axioms card_congr
end Chu139Card
