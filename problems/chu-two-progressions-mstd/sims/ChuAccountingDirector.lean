import Std

namespace ChuAccounting

-- All operations are on finite integer lists, interpreted extensionally as sets.
def EqSet (a b : List Int) : Prop := ∀ x, x ∈ a ↔ x ∈ b

def card (a : List Int) : Nat := a.eraseDups.length

def plus (a b : List Int) : List Int := a.flatMap fun x => b.map fun y => x+y

def minus (a b : List Int) : List Int := a.flatMap fun x => b.map fun y => x-y

def tr (d : Int) (a : List Int) : List Int := a.map fun x => x+d

def neg (a : List Int) : List Int := a.map fun x => -x

def cup (a b : List Int) : List Int := a ++ b

def cap (a b : List Int) : List Int := a.filter fun x => b.contains x

def sub (a b : List Int) : List Int := a.filter fun x => !b.contains x

def symmetric (a : List Int) (p : Int) : Prop := ∀ x, x ∈ a ↔ p-x ∈ a

theorem dedup_nodup (a : List Int) : a.eraseDups.Nodup := by
  match a with
  | [] => simp
  | x :: xs =>
    rw [List.eraseDups_cons, List.nodup_cons]
    constructor
    · simp [List.mem_eraseDups, List.mem_filter]
    · exact dedup_nodup _
termination_by a.length
decreasing_by
  simp
  exact Nat.lt_succ_of_le (List.length_filter_le _ _)

theorem card_ext {a b : List Int} (h : EqSet a b) : card a = card b := by
  apply List.Perm.length_eq
  apply (List.perm_ext_iff_of_nodup (dedup_nodup a) (dedup_nodup b)).2
  intro x
  simpa only [List.mem_eraseDups] using h x

theorem card_map_inj (f : Int → Int) (a : List Int)
    (hf : ∀ x y, f x = f y → x = y) : card (a.map f) = card a := by
  have hnd : (a.eraseDups.map f).Nodup := by
    exact List.Pairwise.map (R := fun x y : Int => x ≠ y) (S := fun x y : Int => x ≠ y) f (fun x y h hn => h (hf x y hn)) (dedup_nodup a)
  have hperm : (a.map f).eraseDups.Perm (a.eraseDups.map f) := by
    apply (List.perm_ext_iff_of_nodup (dedup_nodup _) hnd).2
    intro x
    simp only [List.mem_eraseDups, List.mem_map]
  unfold card
  rw [hperm.length_eq, List.length_map]

theorem card_tr (d : Int) (a : List Int) : card (tr d a) = card a := by
  apply card_map_inj
  intro x y h
  omega

theorem card_neg (a : List Int) : card (neg a) = card a := by
  apply card_map_inj
  intro x y h
  omega

@[simp] theorem mem_cup (x : Int) (a b : List Int) : x ∈ cup a b ↔ x ∈ a ∨ x ∈ b := by simp [cup]
@[simp] theorem mem_cap (x : Int) (a b : List Int) : x ∈ cap a b ↔ x ∈ a ∧ x ∈ b := by simp [cap, List.mem_filter]
@[simp] theorem mem_sub (x : Int) (a b : List Int) : x ∈ sub a b ↔ x ∈ a ∧ x ∉ b := by simp [sub, List.mem_filter]
@[simp] theorem mem_tr (x d : Int) (a : List Int) : x ∈ tr d a ↔ x-d ∈ a := by
  simp only [tr, List.mem_map]
  constructor
  · rintro ⟨y, hy, he⟩
    have : y = x-d := by omega
    simpa [this] using hy
  · intro h
    exact ⟨x-d, h, by omega⟩
@[simp] theorem mem_neg (x : Int) (a : List Int) : x ∈ neg a ↔ -x ∈ a := by
  simp only [neg, List.mem_map]
  constructor
  · rintro ⟨y, hy, he⟩
    have : y = -x := by omega
    simpa [this] using hy
  · intro h
    exact ⟨-x,h,by omega⟩
@[simp] theorem mem_plus (z : Int) (a b : List Int) : z ∈ plus a b ↔ ∃ x ∈ a, ∃ y ∈ b, x+y=z := by
  simp [plus, List.mem_flatMap, List.mem_map]
@[simp] theorem mem_minus (z : Int) (a b : List Int) : z ∈ minus a b ↔ ∃ x ∈ a, ∃ y ∈ b, x-y=z := by
  simp [minus, List.mem_flatMap, List.mem_map]

-- Cardinality as an indicator count in any deduplicated ambient list.
def bit (b : Bool) : Int := if b then 1 else 0

def count (ambient s : List Int) : Int := (ambient.map fun x => bit (s.contains x)).sum

theorem count_filter (ambient s : List Int) : count ambient s = (ambient.filter fun x => s.contains x).length := by
  induction ambient with
  | nil => simp [count]
  | cons x xs ih =>
    by_cases h : x ∈ s <;> simp [count,bit,h] at ih ⊢ <;> omega

theorem count_eq_card (ambient s : List Int) (h : ∀ x, x ∈ s → x ∈ ambient) (hn : ambient.Nodup) : count ambient s = card s := by
  rw [count_filter]
  have he : EqSet (ambient.filter fun x => s.contains x) s := by
    intro x
    simp [List.mem_filter]
    exact fun hx => h x hx
  have hperm : (ambient.filter fun x => s.contains x).Perm s.eraseDups := by
    apply (List.perm_ext_iff_of_nodup (List.Pairwise.filter _ hn) (dedup_nodup s)).2
    intro x
    simpa only [List.mem_eraseDups] using he x
  unfold card
  rw [hperm.length_eq]

-- The two local identities are lifted to list-wide cardinalities below.
theorem point_count_union (c u v : Bool) :
  bit (c || u || v) + bit (u && v && !c) =
  bit c + bit (u && !c) + bit (v && !c) := by
  cases c <;> cases u <;> cases v <;> decide

theorem point_count_four (c cn u v : Bool) :
  bit (c || cn || u || v) + bit (u && v && !c) =
  bit c + bit (u && !c) + bit (v && !c) + bit (cn && !c && !u && !v) := by
  cases c <;> cases cn <;> cases u <;> cases v <;> decide

theorem contains_cup (x : Int) (a b : List Int) : (cup a b).contains x = (a.contains x || b.contains x) := by simp [cup]
theorem contains_cap (x : Int) (a b : List Int) : (cap a b).contains x = (a.contains x && b.contains x) := by
  apply Bool.eq_iff_iff.2
  simp [mem_cap]
theorem contains_sub (x : Int) (a b : List Int) : (sub a b).contains x = (a.contains x && !b.contains x) := by
  apply Bool.eq_iff_iff.2
  simp [mem_sub]

theorem count_union (e c u v : List Int) :
  count e (cup (cup c u) v) + count e (sub (cap u v) c) =
    count e c + count e (sub u c) + count e (sub v c) := by
  induction e with
  | nil => simp [count]
  | cons x xs ih =>
    have hx := point_count_union (c.contains x) (u.contains x) (v.contains x)
    simp only [count, List.map_cons, List.sum_cons, contains_cup, contains_cap, contains_sub] at ih ⊢
    omega

theorem count_four (e c cn u v : List Int) :
  count e (cup (cup (cup c cn) u) v) + count e (sub (cap u v) c) =
    count e c + count e (sub u c) + count e (sub v c) + count e (sub (sub cn c) (cup u v)) := by
  induction e with
  | nil => simp [count]
  | cons x xs ih =>
    have hx := point_count_four (c.contains x) (cn.contains x) (u.contains x) (v.contains x)
    simp only [count, List.map_cons, List.sum_cons, contains_cup, contains_cap, contains_sub, Bool.not_or] at ih ⊢
    simp only [Bool.and_assoc] at hx ih ⊢
    omega

theorem card_union (c u v : List Int) :
  (card (cup (cup c u) v) : Int) + card (sub (cap u v) c) =
    card c + card (sub u c) + card (sub v c) := by
  let e := (c ++ u ++ v).eraseDups
  have hn : e.Nodup := dedup_nodup _
  have hh : ∀ s : List Int, (∀ x, x ∈ s → x ∈ e) → count e s = card s := fun s h => count_eq_card e s h hn
  have h1 := count_union e c u v
  have hc : ∀ x, x ∈ c → x ∈ e := by simp [e]; intro x h; exact Or.inl h
  have hu : ∀ x, x ∈ u → x ∈ e := by simp [e]; intro x h; exact Or.inr (Or.inl h)
  have hv : ∀ x, x ∈ v → x ∈ e := by simp [e]; intro x h; exact Or.inr (Or.inr h)
  rw [hh _ (by intro x h; simp at h; rcases h with (h|h)|h; exact hc x h; exact hu x h; exact hv x h),
    hh _ (by intro x h; exact hu x ((mem_cap x u v).1 ((mem_sub x (cap u v) c).1 h).1).1),
    hh _ hc,
    hh _ (by intro x h; exact hu x ((mem_sub x u c).1 h).1),
    hh _ (by intro x h; exact hv x ((mem_sub x v c).1 h).1)] at h1
  exact h1

theorem card_four (c cn u v : List Int) :
  (card (cup (cup (cup c cn) u) v) : Int) + card (sub (cap u v) c) =
    card c + card (sub u c) + card (sub v c) + card (sub (sub cn c) (cup u v)) := by
  let e := (c ++ cn ++ u ++ v).eraseDups
  have hn : e.Nodup := dedup_nodup _
  have hh : ∀ s : List Int, (∀ x, x ∈ s → x ∈ e) → count e s = card s := fun s h => count_eq_card e s h hn
  have h1 := count_four e c cn u v
  have hc : ∀ x, x ∈ c → x ∈ e := by simp [e]; intro x h; exact Or.inl h
  have hcn : ∀ x, x ∈ cn → x ∈ e := by simp [e]; intro x h; exact Or.inr (Or.inl h)
  have hu : ∀ x, x ∈ u → x ∈ e := by simp [e]; intro x h; exact Or.inr (Or.inr (Or.inl h))
  have hv : ∀ x, x ∈ v → x ∈ e := by simp [e]; intro x h; exact Or.inr (Or.inr (Or.inr h))
  rw [hh _ (by intro x h; simp at h; rcases h with ((h|h)|h)|h; exact hc x h; exact hcn x h; exact hu x h; exact hv x h),
    hh _ (by intro x h; exact hu x ((mem_cap x u v).1 ((mem_sub x (cap u v) c).1 h).1).1),
    hh _ hc,
    hh _ (by intro x h; exact hu x ((mem_sub x u c).1 h).1),
    hh _ (by intro x h; exact hv x ((mem_sub x v c).1 h).1),
    hh _ (by intro x h; exact hcn x ((mem_sub x cn c).1 ((mem_sub x (sub cn c) (cup u v)).1 h).1).1)] at h1
  exact h1

theorem self_shift (X : List Int) (p : Int) (h : symmetric X p) :
    EqSet (tr (-p) (plus X X)) (minus X X) := by
  intro z
  simp only [mem_tr, mem_plus, mem_minus]
  constructor
  · rintro ⟨x,hx,y,hy,he⟩
    exact ⟨x,hx,p-y,(h y).1 hy,by omega⟩
  · rintro ⟨x,hx,y,hy,he⟩
    exact ⟨x,hx,p-y,(h y).1 hy,by omega⟩

theorem cross_shift (X Y : List Int) (p : Int) (h : symmetric X p) :
    EqSet (tr (-p) (plus X Y)) (minus Y X) := by
  intro z
  simp only [mem_tr, mem_plus, mem_minus]
  constructor
  · rintro ⟨x,hx,y,hy,he⟩
    exact ⟨y,hy,p-x,(h x).1 hx,by omega⟩
  · rintro ⟨y,hy,x,hx,he⟩
    exact ⟨p-x,(h x).1 hx,y,hy,by omega⟩

theorem other_shift (Y : List Int) (p q : Int) (h : symmetric Y q) :
    EqSet (tr (-p) (plus Y Y)) (tr (q-p) (minus Y Y)) := by
  intro z
  simp only [mem_tr, mem_plus, mem_minus]
  constructor
  · rintro ⟨x,hx,y,hy,he⟩
    exact ⟨x,hx,q-y,(h y).1 hy,by omega⟩
  · rintro ⟨x,hx,y,hy,he⟩
    exact ⟨x,hx,q-y,(h y).1 hy,by omega⟩

theorem diff_neg (X : List Int) : EqSet (neg (minus X X)) (minus X X) := by
  intro z
  simp only [mem_neg,mem_minus]
  constructor <;> rintro ⟨x,hx,y,hy,he⟩ <;> exact ⟨y,hy,x,hx,by omega⟩

theorem cross_sym (X Y : List Int) (p q : Int) (hx : symmetric X p) (hy : symmetric Y q) :
    EqSet (tr (p-q) (minus Y X)) (neg (minus Y X)) := by
  intro z
  simp only [mem_neg,mem_tr,mem_minus]
  constructor <;> rintro ⟨y,hy',x,hx',he⟩ <;>
    exact ⟨q-y,(hy y).1 hy',p-x,(hx x).1 hx',by omega⟩

theorem sums_union (X Y : List Int) :
    EqSet (plus (cup X Y) (cup X Y)) (cup (cup (plus X Y) (plus X X)) (plus Y Y)) := by
  intro z
  simp only [mem_plus,mem_cup]
  constructor
  · rintro ⟨x,hx,y,hy,he⟩
    rcases hx with hx|hx <;> rcases hy with hy|hy
    · exact Or.inl (Or.inr ⟨x,hx,y,hy,he⟩)
    · exact Or.inl (Or.inl ⟨x,hx,y,hy,he⟩)
    · exact Or.inl (Or.inl ⟨y,hy,x,hx,by omega⟩)
    · exact Or.inr ⟨x,hx,y,hy,he⟩
  · rintro ((⟨x,hx,y,hy,he⟩|⟨x,hx,y,hy,he⟩)|⟨x,hx,y,hy,he⟩)
    · exact ⟨x,Or.inl hx,y,Or.inr hy,he⟩
    · exact ⟨x,Or.inl hx,y,Or.inl hy,he⟩
    · exact ⟨x,Or.inr hx,y,Or.inr hy,he⟩

theorem diffs_union (X Y : List Int) :
    EqSet (minus (cup X Y) (cup X Y))
      (cup (cup (cup (minus Y X) (neg (minus Y X))) (minus X X)) (minus Y Y)) := by
  intro z
  simp only [mem_minus,mem_cup,mem_neg]
  constructor
  · rintro ⟨x,hx,y,hy,he⟩
    rcases hx with hx|hx <;> rcases hy with hy|hy
    · exact Or.inl (Or.inr ⟨x,hx,y,hy,he⟩)
    · exact Or.inl (Or.inl (Or.inr ⟨y,hy,x,hx,by omega⟩))
    · exact Or.inl (Or.inl (Or.inl ⟨x,hx,y,hy,he⟩))
    · exact Or.inr ⟨x,hx,y,hy,he⟩
  · rintro (((⟨y,hy,x,hx,he⟩|⟨y,hy,x,hx,he⟩)|⟨x,hx,y,hy,he⟩)|⟨x,hx,y,hy,he⟩)
    · exact ⟨y,Or.inr hy,x,Or.inl hx,he⟩
    · exact ⟨x,Or.inl hx,y,Or.inr hy,by omega⟩
    · exact ⟨x,Or.inl hx,y,Or.inl hy,he⟩
    · exact ⟨x,Or.inr hx,y,Or.inr hy,he⟩

theorem card_shifted_sums (X Y : List Int) (p q : Int)
    (hx : symmetric X p) (hy : symmetric Y q) :
    card (plus (cup X Y) (cup X Y)) =
      card (cup (cup (minus Y X) (minus X X)) (tr (q-p) (minus Y Y))) := by
  rw [← card_tr (-p) (plus (cup X Y) (cup X Y))]
  apply card_ext
  intro z
  have h := sums_union X Y (z - -p)
  have h1 := cross_shift X Y p hx z
  have h2 := self_shift X p hx z
  have h3 := other_shift Y p q hy z
  simp only [mem_tr,mem_cup] at h h1 h2 h3 ⊢
  rw [h,h1,h2,h3]

theorem shift_sub (a b : List Int) (d : Int) :
    EqSet (tr d (sub a b)) (sub (tr d a) (tr d b)) := by intro z; simp

theorem neg_sub (a b : List Int) : EqSet (neg (sub a b)) (sub (neg a) (neg b)) := by intro z; simp

theorem card_sub_reflection (u v c : List Int)
    (hu : EqSet (neg u) u) (hv : EqSet (neg v) v) :
    card (sub (sub (neg c) c) (cup u v)) =
    card (sub (sub c (neg c)) (cup u v)) := by
  rw [← card_neg (sub (sub (neg c) c) (cup u v))]
  apply card_ext
  intro z
  have h1 := hu z
  have h2 := hv z
  simp only [mem_neg] at h1 h2
  simp only [mem_neg,mem_sub,mem_cup,Int.neg_neg]
  rw [h1,h2]

theorem card_shifted_v_sub (X Y : List Int) (p q : Int)
    (hx : symmetric X p) (hy : symmetric Y q) :
    card (sub (tr (q-p) (minus Y Y)) (minus Y X)) =
    card (sub (minus Y Y) (minus Y X)) := by
  let v := minus Y Y
  let c := minus Y X
  let d := q-p
  change card (sub (tr d v) c) = card (sub v c)
  rw [← card_tr (-d) (sub (tr d v) c), ← card_neg (sub v c)]
  apply card_ext
  intro z
  have hs := cross_sym X Y p q hx hy z
  have hv := diff_neg Y z
  simp only [mem_neg,mem_tr] at hs hv
  change (z - (p-q) ∈ c ↔ -z ∈ c) at hs
  change (-z ∈ v ↔ z ∈ v) at hv
  simp only [mem_tr,mem_neg,mem_sub]
  have h1 : z - -d - d = z := by omega
  have h2 : z - -d = z - (p-q) := by dsimp [d]; omega
  rw [h1,h2,hs,hv]

-- Exact identity for any two finite centrally symmetric sets of integers.
-- No bounds on sizes, steps, overlap, multiplicity, or relative position.
theorem accounting (X Y : List Int) (p q : Int)
    (hx : symmetric X p) (hy : symmetric Y q) :
    let A := cup X Y
    let U := minus X X
    let V := minus Y Y
    let C := minus Y X
    let L := card (sub (cap U V) C)
    let M := card (sub (sub C (neg C)) (cup U V))
    let N := card (sub (cap U (tr (q-p) V)) C)
    (card (minus A A) : Int) + L = card (plus A A) + M + N := by
  dsimp
  have hd := card_ext (diffs_union X Y)
  have hs := card_shifted_sums X Y p q hx hy
  have hf := card_four (minus Y X) (neg (minus Y X)) (minus X X) (minus Y Y)
  have hu := card_union (minus Y X) (minus X X) (tr (q-p) (minus Y Y))
  rw [card_sub_reflection (minus X X) (minus Y Y) (minus Y X) (diff_neg X) (diff_neg Y)] at hf
  rw [card_shifted_v_sub X Y p q hx hy] at hu
  omega

def ap (c a : Int) (n : Nat) : List Int := (List.range (n+1)).map fun (i : Nat) => c+a*(i:Int)

theorem ap_symmetric (c a : Int) (n : Nat) : symmetric (ap c a n) (2*c+a*(n:Int)) := by
  intro z
  simp only [ap,List.mem_map,List.mem_range]
  constructor <;> rintro ⟨i,hi,he⟩
  · have hin : i ≤ n := by omega
    refine ⟨n-i,by omega,?_⟩
    rw [Int.ofNat_sub hin,Int.mul_sub]
    omega
  · have hin : i ≤ n := by omega
    refine ⟨n-i,by omega,?_⟩
    rw [Int.ofNat_sub hin,Int.mul_sub]
    omega

-- Literal Chu parameterization: X=a[0,n], Y=c+b[0,m].
theorem ap_accounting (a b c : Int) (n m : Nat) :
    let X := ap 0 a n
    let Y := ap c b m
    let A := cup X Y
    let U := minus X X
    let V := minus Y Y
    let C := minus Y X
    let d := 2*c+b*(m:Int)-a*(n:Int)
    (card (minus A A) : Int) + card (sub (cap U V) C) =
      card (plus A A) + card (sub (sub C (neg C)) (cup U V)) +
      card (sub (cap U (tr d V)) C) := by
  simpa only [Int.mul_zero,Int.zero_add] using
    accounting (ap 0 a n) (ap c b m) (2*0+a*(n:Int)) (2*c+b*(m:Int))
      (ap_symmetric 0 a n) (ap_symmetric c b m)


-- A kernel-checked reduction of the original inequality, not its final proof.
theorem ap_nonMSTD_iff_defect (a b c : Int) (n m : Nat) :
    let X := ap 0 a n
    let Y := ap c b m
    let A := cup X Y
    let U := minus X X
    let V := minus Y Y
    let C := minus Y X
    let d := 2*c+b*(m:Int)-a*(n:Int)
    card (plus A A) ≤ card (minus A A) ↔
      card (sub (cap U V) C) ≤
        card (sub (sub C (neg C)) (cup U V)) + card (sub (cap U (tr d V)) C) := by
  dsimp
  have h := ap_accounting a b c n m
  dsimp at h
  omega

theorem same_center_balanced (X Y : List Int) (p : Int)
    (hx : symmetric X p) (hy : symmetric Y p) :
    card (plus (cup X Y) (cup X Y)) = card (minus (cup X Y) (cup X Y)) := by
  have hsym : symmetric (cup X Y) p := by
    intro z
    simp only [mem_cup,hx z,hy z]
  rw [← card_tr (-p) (plus (cup X Y) (cup X Y))]
  exact card_ext (self_shift (cup X Y) p hsym)

theorem ap_same_center_balanced (a b c : Int) (n m : Nat)
    (h : a*(n:Int) = 2*c+b*(m:Int)) :
    let A := cup (ap 0 a n) (ap c b m)
    card (plus A A) = card (minus A A) := by
  dsimp
  apply same_center_balanced _ _ (a*(n:Int))
  · simpa only [Int.mul_zero,Int.zero_add] using ap_symmetric 0 a n
  · rw [h]
    exact ap_symmetric c b m

#print axioms accounting
#print axioms ap_accounting
#print axioms ap_nonMSTD_iff_defect
#print axioms same_center_balanced
#print axioms ap_same_center_balanced
end ChuAccounting
