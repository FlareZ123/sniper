import Std

namespace Reciprocal54
abbrev C := Fin 3
abbrev R := Fin 6
abbrev Profile := C → Int

def f (b : C) : C := ⟨(b.val+1)%3, by omega⟩
def g (b : C) : C := ⟨(b.val+2)%3, by omega⟩
def beta (r : R) : Int := if r.val%2=0 then 11 else if r.val%3=2 then 4 else 6
def residue (d : Nat) : R := ⟨d%6, by omega⟩
def counts (b : C) (r : R) (d : Int) (i : C) : Int :=
  if i=b then d-7-beta r else if i=f b then 7 else beta r
def base (b : C) (r : R) : Profile := counts b r r.val
def actual (b : C) (d : Nat) : Profile := counts b (residue d) d
def hit (a i : C) : Int := if i=a then 1 else 0
def pair (a c : C) (i : C) : Int := hit a i + hit c i
def Primitive (P Q : Profile) : Prop := ∀ p : Nat, 2≤p → ¬ ∀ i : C, (p : Int) ∣ P i-Q i

def Small (n : Nat) : Prop := n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=6
instance (n : Nat) : Decidable (Small n) := by unfold Small; infer_instance

def Cert (P Q : Profile) (s t : C) : Prop :=
  Small (Int.gcd (P s-Q s) (P t-Q t)) ∧
  (∃ i : C, (P i-Q i)%2 ≠ 0) ∧ (∃ i : C, (P i-Q i)%3 ≠ 0)
instance (P Q : Profile) (s t : C) : Decidable (Cert P Q s t) := by unfold Cert; infer_instance

theorem small_divisor {p n : Nat} (hp : 2≤p) (hn : Small n) (h : p∣n) : 2∣p ∨ 3∣p := by
  unfold Small at hn
  have hpos : 0<n := by omega
  have hle := Nat.le_of_dvd hpos h
  have hcases : p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 := by omega
  rcases hcases with h2|h3|h4|h5|h6
  · subst p; exact Or.inl (by decide)
  · subst p; exact Or.inr (by decide)
  · subst p; exact Or.inl (by decide)
  · subst p; have hm := Nat.dvd_iff_mod_eq_zero.mp h; omega
  · subst p; exact Or.inl (by decide)

theorem cert_lift {P Q X Y : Profile} {s t : C} (h : Cert P Q s t)
    (hs : X s-Y s=P s-Q s) (ht : X t-Y t=P t-Q t)
    (h2 : ∀ i, (X i-Y i)%2=(P i-Q i)%2)
    (h3 : ∀ i, (X i-Y i)%3=(P i-Q i)%3) : Primitive X Y := by
  intro p hp hdiv
  have hds := hdiv s
  have hdt := hdiv t
  rw [hs] at hds
  rw [ht] at hdt
  have hns := Int.natAbs_dvd_natAbs.mpr hds
  have hnt := Int.natAbs_dvd_natAbs.mpr hdt
  rw [Int.natAbs_natCast] at hns hnt
  have hdg : p ∣ Int.gcd (P s-Q s) (P t-Q t) := Nat.dvd_gcd hns hnt
  rcases small_divisor hp h.1 hdg with he|he
  · obtain ⟨i,hi⟩ := h.2.1
    have hd : (2:Int) ∣ X i-Y i := Int.dvd_trans (Int.natCast_dvd_natCast.mpr he) (hdiv i)
    exact hi ((h2 i).symm.trans (Int.emod_eq_zero_of_dvd hd))
  · obtain ⟨i,hi⟩ := h.2.2
    have hd : (3:Int) ∣ X i-Y i := Int.dvd_trans (Int.natCast_dvd_natCast.mpr he) (hdiv i)
    exact hi ((h3 i).symm.trans (Int.emod_eq_zero_of_dvd hd))

theorem f_ne : ∀ b : C, f b≠b := by decide
theorem g_ne : ∀ b : C, g b≠b := by decide

theorem actual_nonbulk (b : C) (d : Nat) (i : C) (h : i≠b) :
    actual b d i=base b (residue d) i := by simp [actual,base,counts,h]
theorem actual_mod2 (b : C) (d : Nat) (i : C) :
    actual b d i % 2 = base b (residue d) i % 2 := by
  by_cases h : i=b
  · simp only [actual,base,counts,h,ite_true,residue]; omega
  · rw [actual_nonbulk b d i h]
theorem actual_mod3 (b : C) (d : Nat) (i : C) :
    actual b d i % 3 = base b (residue d) i % 3 := by
  by_cases h : i=b
  · simp only [actual,base,counts,h,ite_true,residue]; omega
  · rw [actual_nonbulk b d i h]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pair_table : ∀ b : C, ∀ r : R, ∀ a c : C,
    (a=c ∨ a=b ∨ c=b) → Cert (base b r) (pair a c) (f b) (g b) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem leaf_table : ∀ b : C, ∀ r : R, Cert (base b r) (hit b) (f b) (g b) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem direct_table : ∀ b c : C, ∀ r s : R, b≠c →
    ∃ t : C, t≠b ∧ t≠c ∧ Cert (base b r) (base c s) t t := by decide

theorem local_lift (b : C) (d : Nat) (Q : Profile)
    (h : Cert (base b (residue d)) Q (f b) (g b)) : Primitive (actual b d) Q := by
  apply cert_lift h
  · rw [actual_nonbulk b d _ (f_ne b)]
  · rw [actual_nonbulk b d _ (g_ne b)]
  · intro i; rw [Int.sub_emod, actual_mod2, ← Int.sub_emod]
  · intro i; rw [Int.sub_emod, actual_mod3, ← Int.sub_emod]

theorem pair_safe (b : C) (d : Nat) (a c : C) (h : a=c ∨ a=b ∨ c=b) :
    Primitive (actual b d) (pair a c) := local_lift b d _ (pair_table b (residue d) a c h)

theorem leaf_safe (b : C) (d : Nat) : Primitive (actual b d) (hit b) :=
    local_lift b d _ (leaf_table b (residue d))

theorem direct_safe (b c : C) (d e : Nat) (h : b≠c) : Primitive (actual b d) (actual c e) := by
  obtain ⟨t,ht,ht',hc⟩ := direct_table b c (residue d) (residue e) h
  apply cert_lift hc
  · rw [actual_nonbulk b d t ht,actual_nonbulk c e t ht']
  · rw [actual_nonbulk b d t ht,actual_nonbulk c e t ht']
  · intro i; rw [Int.sub_emod, actual_mod2, actual_mod2, ← Int.sub_emod]
  · intro i; rw [Int.sub_emod, actual_mod3, actual_mod3, ← Int.sub_emod]

-- All four independent reciprocal endpoint choices, literal count vectors.
theorem two_path (b c : C) (d e : Nat) (a z : C)
    (ha : a=b ∨ a=c) (hz : z=b ∨ z=c) :
    Primitive (actual b d) (pair a z) ∧ Primitive (actual c e) (pair a z) := by
  rcases ha with ha|ha <;> rcases hz with hz|hz <;> subst a <;> subst z <;>
    constructor <;> apply pair_safe <;> first | exact Or.inl rfl | exact Or.inr (Or.inl rfl) | exact Or.inr (Or.inr rfl)

def HasTwo (A : C → Prop) : Prop := ∀ x : C, ∃ y : C, A y ∧ y≠x

theorem boundary_two (b : C) (d : Nat) (a : C) : HasTwo (fun x => Primitive (actual b d) (pair a x)) := by
  intro x
  by_cases h : a=b
  · have hh : ∃ y : C, y≠x := (by decide : ∀ x : C, ∃ y : C, y≠x) x
    obtain ⟨y,hy⟩ := hh
    exact ⟨y,pair_safe b d a y (Or.inr (Or.inl h)),hy⟩
  · by_cases hh : a=x
    · exact ⟨b,pair_safe b d a b (Or.inr (Or.inr rfl)),by intro hb; exact h (hh.trans hb.symm)⟩
    · exact ⟨a,pair_safe b d a a (Or.inl rfl),hh⟩

theorem beta_bounds : ∀ r : R, 4≤beta r ∧ beta r≤11 := by decide

theorem nonnegative (b : C) (d : Nat) (h : 18≤d) (i : C) : 0≤actual b d i := by
  obtain ⟨hl,hu⟩ := beta_bounds (residue d)
  unfold actual counts
  split
  · omega
  · split <;> omega

-- Word assembly, adapted from the previously proved BulkSix54 construction.
def UnitDifference (P Q : Profile) : Prop := ∃ i : C, P i-Q i=1 ∨ P i-Q i= -1

theorem unit_primitive {P Q : Profile} (h : UnitDifference P Q) : Primitive P Q := by
  intro p hp hdiv
  obtain ⟨i,hi⟩ := h
  have hh := hdiv i
  have hp0 : (0 : Int)≤p := by omega
  have hd : (p : Int) ∣ (1 : Int) := by
    rcases hi with hi | hi
    · simpa only [hi] using hh
    · rw [hi] at hh; exact Int.dvd_neg.mp hh
  have := Int.eq_one_of_dvd_one hp0 hd
  omega

theorem primitive_symm {P Q : Profile} (h : Primitive P Q) : Primitive Q P := by
  intro p hp hd
  apply h p hp
  intro i
  have hi := hd i
  rw [← Int.neg_sub] at hi
  exact Int.dvd_neg.mp hi

theorem pair_comm (a b : C) : pair a b=pair b a := by
  funext i; simp [pair,Int.add_comm]

theorem leaf_low (a b : C) : Primitive (hit a) (pair a b) :=
  unit_primitive ⟨b,Or.inr (by simp [pair,hit]; omega)⟩

theorem low_low (a b c : C) (h : a≠c) : Primitive (pair a b) (pair b c) :=
  unit_primitive ⟨a,Or.inl (by simp [pair,hit,h])⟩

theorem third_color : ∀ a b : C, ∃ c : C, a≠c ∧ b≠c := by decide

theorem three_exhaust : ∀ a b c d : C, a≠b → a≠c → b≠c → d≠c → d=a ∨ d=b := by decide

theorem intersect_two {A B : C → Prop} (hA : HasTwo A) (hB : HasTwo B) : ∃ c, A c ∧ B c := by
  obtain ⟨a,ha,_⟩ := hA 0
  obtain ⟨b,hb,hab⟩ := hA a
  obtain ⟨c,hc,hca⟩ := hB a
  by_cases hcb : c=b
  · exact ⟨b,hb,hcb ▸ hc⟩
  obtain ⟨d,hd,hdc⟩ := hB c
  rcases three_exhaust a b c d (Ne.symm hab) (Ne.symm hca) (Ne.symm hcb) hdc with he | he
  · exact ⟨a,ha,he ▸ hd⟩
  · exact ⟨b,hb,he ▸ hd⟩

def Good : List C → Prop
  | a::b::c::rest => a≠c ∧ Good (b::c::rest)
  | _ => True

theorem insert_two (a b c d : C) (rest : List C) (h : Good (a::b::c::d::rest)) :
    ∃ x y : C, Good (a::b::x::y::c::d::rest) := by
  obtain ⟨x,hax,hcx⟩ := third_color a c
  obtain ⟨y,hby,hdy⟩ := third_color b d
  exact ⟨x,y,hax,hby,Ne.symm hcx,Ne.symm hdy,h.2.2⟩

theorem insert_preserve (a b c d : C) (mid : List C) (h : Good (a::b::(mid++[c,d]))) :
    ∃ x y : C, Good (a::b::x::y::(mid++[c,d])) := by
  cases mid with
  | nil => exact insert_two a b c d [] h
  | cons u us =>
    cases us with
    | nil => exact insert_two a b u c [d] h
    | cons v vs => exact insert_two a b u v (vs++[c,d]) h

theorem long_path (n : Nat) (a b : C) (A B : C → Prop)
    (hA : HasTwo A) (hB : HasTwo B) : ∃ c d : C, ∃ mid : List C,
      A c ∧ B d ∧ mid.length=n ∧ Good (a::c::(mid++[d,b])) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 =>
      obtain ⟨c,hc,hcb⟩ := hA b
      obtain ⟨d,hd,hda⟩ := hB a
      exact ⟨c,d,[],hc,hd,rfl,Ne.symm hda,hcb,True.intro⟩
    | 1 =>
      obtain ⟨c,hc,_⟩ := hA 0
      obtain ⟨d,hd,hdc⟩ := hB c
      obtain ⟨x,hax,hbx⟩ := third_color a b
      exact ⟨c,d,[x],hc,hd,rfl,hax,Ne.symm hdc,Ne.symm hbx,True.intro⟩
    | k+2 =>
      obtain ⟨c,d,mid,hc,hd,hm,hgood⟩ := ih k (by omega)
      obtain ⟨x,y,hxy⟩ := insert_preserve a c d b mid hgood
      exact ⟨c,d,x::y::mid,hc,hd,by simp [hm],hxy⟩

theorem three_path (a b : C) (A B : C → Prop) (h : a≠b)
    (hA : HasTwo A) (hB : HasTwo B) : ∃ c, A c ∧ B c ∧ Good [a,c,b] := by
  obtain ⟨c,hc,hd⟩ := intersect_two hA hB
  exact ⟨c,hc,hd,h,True.intro⟩

def inner : List C → List Profile
  | a::b::rest => pair a b :: inner (b::rest)
  | _ => []

def Chain : List Profile → Prop
  | P::Q::rest => Primitive P Q ∧ Chain (Q::rest)
  | _ => True

def LastBoundary (Q : Profile) : List C → Prop
  | [a,b] => Primitive (pair a b) Q
  | _::b::c::rest => LastBoundary Q (b::c::rest)
  | _ => False

theorem last_boundary_append (Q : Profile) (pre : List C) (a b : C)
    (h : Primitive Q (pair b a)) : LastBoundary Q (pre++[a,b]) := by
  induction pre with
  | nil => rw [pair_comm] at h; exact primitive_symm h
  | cons c cs ih =>
    cases cs with
    | nil => exact ih
    | cons d ds => cases ds <;> exact ih

theorem actual_path_chain (P Q : Profile) (a b : C) (rest : List C)
    (hg : Good (a::b::rest)) (hl : Primitive P (pair a b))
    (hr : LastBoundary Q (a::b::rest)) : Chain (P::(inner (a::b::rest)++[Q])) := by
  induction rest generalizing P a b with
  | nil => exact ⟨hl,hr,True.intro⟩
  | cons c cs ih =>
    change Primitive P (pair a b) ∧ Chain (pair a b::(inner (b::c::cs)++[Q]))
    exact ⟨hl,ih (pair a b) b c hg.2 (low_low a b c hg.1) hr⟩

structure Filled (P Q : Profile) (n : Nat) (a b : C) where
  word : List C
  size : word.length=n
  first : word.head?=some a
  last : word.getLast?=some b
  robust : Chain (P::(inner word++[Q]))

theorem fill_two (P Q : Profile) (a b : C) (hP : Primitive P (pair a b))
    (hQ : Primitive Q (pair b a)) : Nonempty (Filled P Q 2 a b) := by
  refine ⟨⟨[a,b],rfl,rfl,rfl,?_⟩⟩
  exact actual_path_chain P Q a b [] True.intro hP (last_boundary_append Q [] a b hQ)

theorem fill_three (P Q : Profile) (a b : C) (hne : a≠b)
    (hP : HasTwo (fun c => Primitive P (pair a c)))
    (hQ : HasTwo (fun c => Primitive Q (pair b c))) : Nonempty (Filled P Q 3 a b) := by
  obtain ⟨c,hc,hd,hgood⟩ := three_path a b _ _ hne hP hQ
  refine ⟨⟨[a,c,b],rfl,rfl,rfl,?_⟩⟩
  exact actual_path_chain P Q a c [b] hgood hc (last_boundary_append Q [a] c b hd)

theorem fill_long (P Q : Profile) (a b : C) (n : Nat) (hn : 4≤n)
    (hP : HasTwo (fun c => Primitive P (pair a c)))
    (hQ : HasTwo (fun c => Primitive Q (pair b c))) : Nonempty (Filled P Q n a b) := by
  obtain ⟨c,d,mid,hc,hd,hm,hgood⟩ := long_path (n-4) a b _ _ hP hQ
  refine ⟨⟨a::c::(mid++[d,b]),?_,rfl,?_,?_⟩⟩
  · simp [hm]; omega
  · exact List.getLast?_eq_some_iff.mpr ⟨a::c::(mid++[d]),by simp [List.append_assoc]⟩
  · exact actual_path_chain P Q a c (mid++[d,b]) hgood hc
      (last_boundary_append Q (a::c::mid) d b hd)

theorem hub_path_three (b c : C) (d e : Nat) (x y : C) (h : x≠y) :
    Nonempty (Filled (actual b d) (actual c e) 3 x y) :=
  fill_three _ _ _ _ h (boundary_two b d x) (boundary_two c e y)

theorem hub_path_long (b c : C) (d e n : Nat) (x y : C) (h : 4≤n) :
    Nonempty (Filled (actual b d) (actual c e) n x y) :=
  fill_long _ _ _ _ _ h (boundary_two b d x) (boundary_two c e y)

theorem leaf_boundary_two (a : C) : HasTwo (fun c => Primitive (hit a) (pair a c)) := by
  intro x
  obtain ⟨y,_,hne⟩ := third_color x x
  exact ⟨y,leaf_low a y,Ne.symm hne⟩

theorem hub_pendant (b : C) (d n : Nat) (a : C) (hn : 2≤n) :
    ∃ c : C, Nonempty (Filled (actual b d) (hit c) n a c) := by
  by_cases h2 : n=2
  · subst n
    obtain ⟨c,hc,_⟩ := boundary_two b d a 0
    exact ⟨c,fill_two _ _ _ _ hc (leaf_low c a)⟩
  by_cases h3 : n=3
  · subst n
    obtain ⟨c,hc,_⟩ := third_color a a
    exact ⟨c,fill_three _ _ _ _ hc (boundary_two b d a) (leaf_boundary_two c)⟩
  exact ⟨0,fill_long _ _ _ _ _ (by omega) (boundary_two b d a) (leaf_boundary_two 0)⟩

theorem fg_ne : ∀ b : C, f b≠g b := by decide
theorem color_partition : ∀ b i : C, i=b ∨ i=f b ∨ i=g b := by decide

theorem sublist_filter_mem {S : Type} [DecidableEq S] {xs ys : List S}
    (h : xs.Sublist ys) (hn : ys.Nodup) : ys.filter (fun x => decide (x∈xs))=xs := by
  induction h with
  | slnil => rfl
  | @cons l₁ l₂ a h ih =>
    obtain ⟨ha,ht⟩ := List.nodup_cons.mp hn
    have hna : a∉l₁ := fun he => ha (h.subset he)
    simp [hna,ih ht]
  | @cons_cons l₁ l₂ a h ih =>
    obtain ⟨ha,ht⟩ := List.nodup_cons.mp hn
    have hc : l₂.filter (fun x => decide (x∈a::l₁))=l₂.filter (fun x => decide (x∈l₁)) := by
      apply List.filter_congr
      intro x hx
      have hxa : x≠a := fun he => ha (he ▸ hx)
      simp [hxa]
    simp only [List.filter_cons, List.mem_cons_self, decide_true, ite_true]
    rw [hc,ih ht]

-- All port IDs are distinct, and choices on different hubs are independent.
theorem allocate_ports {S : Type} [DecidableEq S] (b : C) (ports : List S)
    (alt : S → C) (n m : Nat) (hnodup : ports.Nodup)
    (hn : n≤(ports.map alt).count (f b)) (hm : m≤(ports.map alt).count (g b)) :
    ∃ col : S → C, (∀ s ∈ ports, col s=b ∨ col s=alt s) ∧
      (ports.map col).count (f b)=n ∧ (ports.map col).count (g b)=m := by
  let F := (ports.filter (fun s => alt s==f b)).take n
  let G := (ports.filter (fun s => alt s==g b)).take m
  have hF : F.Sublist ports := (List.take_sublist _ _).trans List.filter_sublist
  have hG : G.Sublist ports := (List.take_sublist _ _).trans List.filter_sublist
  have hFa : ∀ s ∈ F, alt s=f b := by
    intro s hs
    exact beq_iff_eq.mp (List.mem_filter.mp ((List.take_sublist _ _).subset hs)).2
  have hGa : ∀ s ∈ G, alt s=g b := by
    intro s hs
    exact beq_iff_eq.mp (List.mem_filter.mp ((List.take_sublist _ _).subset hs)).2
  have hdis : ∀ s ∈ F, s∉G := fun s hf hg => fg_ne b ((hFa s hf).symm.trans (hGa s hg))
  have hFn : F.length=n := by
    unfold F
    rw [List.length_take, Nat.min_eq_left]
    rw [List.count_eq_countP,List.countP_map,List.countP_eq_length_filter] at hn
    exact hn
  have hGm : G.length=m := by
    unfold G
    rw [List.length_take,Nat.min_eq_left]
    rw [List.count_eq_countP,List.countP_map,List.countP_eq_length_filter] at hm
    exact hm
  let col : S → C := fun s => if s∈F then f b else if s∈G then g b else b
  refine ⟨col,?_,?_,?_⟩
  · intro s hs
    by_cases hf : s∈F
    · exact Or.inr (by simp [col,hf,hFa s hf])
    · by_cases hg : s∈G
      · exact Or.inr (by simp [col,hf,hg,hGa s hg])
      · exact Or.inl (by simp [col,hf,hg])
  · rw [List.count_eq_countP,List.countP_map,List.countP_eq_length_filter]
    have he : ports.filter ((fun x => x==f b) ∘ col)=ports.filter (fun s => decide (s∈F)) := by
      apply List.filter_congr
      intro s hs
      by_cases hf : s∈F
      · simp [col,hf]
      · by_cases hg : s∈G
        · simp [col,hf,hg,Ne.symm (fg_ne b)]
        · simp [col,hf,hg,Ne.symm (f_ne b)]
    rw [he,sublist_filter_mem hF hnodup,hFn]
  · rw [List.count_eq_countP,List.countP_map,List.countP_eq_length_filter]
    have he : ports.filter ((fun x => x==g b) ∘ col)=ports.filter (fun s => decide (s∈G)) := by
      apply List.filter_congr
      intro s hs
      by_cases hf : s∈F
      · simp [col,hf,hdis s hf,fg_ne b]
      · by_cases hg : s∈G
        · simp [col,hf,hg]
        · simp [col,hf,hg,Ne.symm (g_ne b)]
    rw [he,sublist_filter_mem hG hnodup,hGm]

def literal (xs : List C) (i : C) : Int := xs.count i

theorem hit_partition : ∀ a b : C, hit a b+hit a (f b)+hit a (g b)=1 := by decide

theorem count_cons_hit (a : C) (xs : List C) (i : C) :
    literal (a::xs) i=literal xs i+hit a i := by
  by_cases h : i=a
  · subst i; simp [literal,hit]
  · simp [literal,hit,h,Ne.symm h]

theorem literal_sum (xs : List C) (b : C) :
    literal xs b+literal xs (f b)+literal xs (g b)=(xs.length:Int) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have hp := hit_partition a b
    simp only [count_cons_hit,List.length_cons,Int.natCast_succ]
    omega

theorem literal_actual (xs : List C) (b : C)
    (hf : literal xs (f b)=7) (hg : literal xs (g b)=beta (residue xs.length)) :
    literal xs=actual b xs.length := by
  funext i
  rcases color_partition b i with hi|hi|hi
  · subst i
    have hs := literal_sum xs b
    simp [actual,counts]
    omega
  · subst i; simpa [actual,counts,f_ne] using hf
  · subst i; simpa [actual,counts,g_ne,Ne.symm (fg_ne b)] using hg

def degree {V S : Type} (ports : V → List S) (fixed : V → List C) (v : V) : Nat :=
  (fixed v).length+(ports v).length

def altBulk {V S : Type} (bulk : V → C) (owner : S → V) (opp : S → S) (s : S) : C := bulk (owner (opp s))

def targetG {V S : Type} (ports : V → List S) (fixed : V → List C) (v : V) : Nat :=
  (beta (residue (degree ports fixed v))).toNat

def actualCounts {V S : Type} (ports : V → List S) (fixed : V → List C) (col : S → C) (v : V) : Profile :=
  literal (fixed v++(ports v).map col)

-- A literal global endpoint assignment. A path is represented by its two
-- distinct port IDs; opp is their involution. fixed lists are the already
-- assigned incidences of the remaining pieces, not synthetic profile entries.
theorem reciprocal_network {V S : Type} [DecidableEq S]
    (bulk : V → C) (owner : S → V) (opp : S → S)
    (ports : V → List S) (fixed : V → List C)
    (hown : ∀ v s, s∈ports v ↔ owner s=v) (hnd : ∀ v, (ports v).Nodup)
    (hinv : ∀ s, opp (opp s)=s)
    (hf : ∀ v, (fixed v).count (f (bulk v))≤7 ∧
      7≤(fixed v).count (f (bulk v))+((ports v).map (altBulk bulk owner opp)).count (f (bulk v)))
    (hg : ∀ v, (fixed v).count (g (bulk v))≤targetG ports fixed v ∧
      targetG ports fixed v≤(fixed v).count (g (bulk v))+((ports v).map (altBulk bulk owner opp)).count (g (bulk v))) :
    ∃ col : S → C,
      (∀ s, col s=bulk (owner s) ∨ col s=bulk (owner (opp s))) ∧
      (∀ v, actualCounts ports fixed col v=actual (bulk v) (degree ports fixed v)) ∧
      (∀ s, Primitive (actualCounts ports fixed col (owner s)) (pair (col s) (col (opp s))) ∧
        Primitive (actualCounts ports fixed col (owner (opp s))) (pair (col s) (col (opp s)))) ∧
      (∀ u v, bulk u≠bulk v → Primitive (actualCounts ports fixed col u) (actualCounts ports fixed col v)) := by
  have halloc : ∀ v, ∃ col : S → C,
      (∀ s∈ports v, col s=bulk v ∨ col s=altBulk bulk owner opp s) ∧
      ((ports v).map col).count (f (bulk v))=7-(fixed v).count (f (bulk v)) ∧
      ((ports v).map col).count (g (bulk v))=targetG ports fixed v-(fixed v).count (g (bulk v)) := by
    intro v
    apply allocate_ports _ _ _ _ _ (hnd v)
    · have h := (hf v).2; omega
    · have h := (hg v).2; omega
  let loc : V → S → C := fun v => Classical.choose (halloc v)
  let col : S → C := fun s => loc (owner s) s
  have hlocal : ∀ v, ((ports v).map col)=((ports v).map (loc v)) := by
    intro v; apply List.map_congr_left; intro s hs
    simp [col,(hown v s).mp hs]
  have hcol : ∀ s, col s=bulk (owner s) ∨ col s=bulk (owner (opp s)) := by
    intro s
    exact (Classical.choose_spec (halloc (owner s))).1 s ((hown (owner s) s).mpr rfl)
  have hactual : ∀ v, actualCounts ports fixed col v=actual (bulk v) (degree ports fixed v) := by
    intro v
    have hlen : (fixed v++(ports v).map col).length=degree ports fixed v := by simp [degree]
    unfold actualCounts
    rw [← hlen]
    apply literal_actual
    · simp only [literal,List.count_append,hlocal]
      rw [(Classical.choose_spec (halloc v)).2.1]
      have h := (hf v).1
      omega
    · simp only [literal,List.count_append,hlocal]
      rw [(Classical.choose_spec (halloc v)).2.2]
      have hlen2 : (fixed v++(ports v).map (loc v)).length=degree ports fixed v := by simp [degree]
      rw [hlen2]
      have h := (hg v).1
      have hb := (beta_bounds (residue (degree ports fixed v))).1
      unfold targetG at *
      omega
  refine ⟨col,hcol,hactual,?_,?_⟩
  · intro s
    rw [hactual,hactual]
    apply two_path
    · exact hcol s
    · have hr := hcol (opp s)
      rw [hinv s] at hr
      exact hr.symm
  · intro u v huv
    rw [hactual,hactual]
    exact direct_safe _ _ _ _ huv

-- Sharpness is for the universal reciprocal profile architecture only.
-- At this fixed degree all relevant small divisors of d-2 divide it.
def D : Nat := 12252242
def fixedProfile (b : C) (a c : Nat) (i : C) : Int :=
  if i=b then (D:Int)-a-c else if i=f b then a else c

def BadAt (b : C) (a c : Nat) (x y : C) (p : Fin 19) : Prop :=
  (x=y ∨ x=b ∨ y=b) ∧ 2≤p.val ∧
  ∀ i : C, (fixedProfile b a c i-pair x y i)%(p.val:Int)=0
instance (b : C) (a c : Nat) (x y : C) (p : Fin 19) : Decidable (BadAt b a c x y p) := by
  unfold BadAt; infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem bounded_bad : ∀ b : C, ∀ a c : Fin 18,
    (a.val+c.val≤17 ∨ (a.val≤10 ∧ c.val≤10)) →
    (a.val=1 ∧ c.val=1) ∨ ∃ x y : C, ∃ p : Fin 19, BadAt b a.val c.val x y p := by decide

theorem forced_one (b : C) (a c : Nat)
    (hcap : a+c≤17 ∨ (a≤10 ∧ c≤10))
    (h : ∀ x y : C, (x=y ∨ x=b ∨ y=b) → Primitive (fixedProfile b a c) (pair x y)) :
    a=1 ∧ c=1 := by
  let aa : Fin 18 := ⟨a,by omega⟩
  let cc : Fin 18 := ⟨c,by omega⟩
  rcases bounded_bad b aa cc hcap with he|he
  · exact he
  · obtain ⟨x,y,p,hp⟩ := he
    exact False.elim (h x y hp.1 p.val hp.2.1 (fun i => Int.dvd_of_emod_eq_zero (hp.2.2 i)))

theorem two_ones_not_direct : ∀ b c : C, b≠c →
    ∀ i : C, ((D-3 : Nat):Int) ∣ fixedProfile b 1 1 i-fixedProfile c 1 1 i := by decide

theorem reciprocal_cap_impossible (a c : C → Nat)
    (hcap : ∀ b, a b+c b≤17 ∨ (a b≤10 ∧ c b≤10))
    (hlocal : ∀ b x y : C, (x=y ∨ x=b ∨ y=b) → Primitive (fixedProfile b (a b) (c b)) (pair x y))
    (hdir : ∀ b e : C, b≠e → Primitive (fixedProfile b (a b) (c b)) (fixedProfile e (a e) (c e))) : False := by
  have h0 := forced_one 0 (a 0) (c 0) (hcap 0) (hlocal 0)
  have h1 := forced_one 1 (a 1) (c 1) (hcap 1) (hlocal 1)
  have hd := hdir 0 1 (by decide)
  rw [h0.1,h0.2,h1.1,h1.2] at hd
  exact hd (D-3) (by decide) (two_ones_not_direct 0 1 (by decide))

#print axioms pair_safe
#print axioms leaf_safe
#print axioms direct_safe
#print axioms two_path
#print axioms boundary_two
#print axioms nonnegative
#print axioms reciprocal_network
#print axioms hub_path_three
#print axioms hub_path_long
#print axioms hub_pendant
#print axioms reciprocal_cap_impossible
end Reciprocal54
