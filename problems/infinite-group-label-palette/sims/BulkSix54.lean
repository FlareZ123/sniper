import Std

namespace BulkSix54

abbrev C := Fin 3
abbrev R := Fin 6
abbrev Profile := C → Int

def f (b : C) : C := ⟨(b.val+1)%3, by omega⟩
def g (b : C) : C := ⟨(b.val+2)%3, by omega⟩

def aCount (b : C) (r : R) : Nat :=
  if b=0 then 1 else if b=1 then (if r.val%2=0 then 2 else 3)
  else if r.val%2=1 then 1 else if r.val%3=2 then 3 else 1

def bCount (b : C) (r : R) : Nat :=
  if b=0 then 1 else if b=1 then 2 else if r.val%2=1 then 2 else 3

def counts (b : C) (r : R) (d : Int) (c : C) : Int :=
  if c=b then d-(aCount b r : Int)-(bCount b r : Int)
  else if c=f b then aCount b r else bCount b r

def base (b : C) (r : R) : Profile := counts b r r.val

def residue (d : Nat) : R := ⟨d%6, by omega⟩
def actual (b : C) (d : Nat) : Profile := counts b (residue d) d

def hit (a i : C) : Int := if i=a then 1 else 0
def pair (a b : C) (i : C) : Int := hit a i + hit b i

def Primitive (P Q : Profile) : Prop :=
  ∀ p : Nat, 2≤p → ¬ ∀ i : C, (p : Int) ∣ P i-Q i

-- A nonzero difference of magnitude at most three rules out every p>=4;
-- the two modular witnesses exclude p=2,3. The witness coordinate is nonbulk.
def Cert (P Q : Profile) (s : C) : Prop :=
  P s-Q s ≠ 0 ∧ -3 ≤ P s-Q s ∧ P s-Q s ≤ 3 ∧
  (∃ i : C, (P i-Q i)%2 ≠ 0) ∧ (∃ i : C, (P i-Q i)%3 ≠ 0)

instance (P Q : Profile) (s : C) : Decidable (Cert P Q s) := by unfold Cert; infer_instance

def LocalOK (b : C) (r : R) (x y : C) : Prop :=
  ∃ s : C, s≠b ∧ Cert (base b r) (pair x y) s
instance (b : C) (r : R) (x y : C) : Decidable (LocalOK b r x y) := by unfold LocalOK; infer_instance

def LeafOK (b : C) (r : R) (x : C) : Prop :=
  ∃ s : C, s≠b ∧ Cert (base b r) (hit x) s
instance (b : C) (r : R) (x : C) : Decidable (LeafOK b r x) := by unfold LeafOK; infer_instance

def DirectOK (b c : C) (r s : R) : Prop :=
  ∃ t : C, t≠b ∧ t≠c ∧ Cert (base b r) (base c s) t
instance (b c : C) (r s : R) : Decidable (DirectOK b c r s) := by unfold DirectOK; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem table_direct : ∀ b c : C, ∀ r s : R, b≠c → DirectOK b c r s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem table_bg_leaf : ∀ b : C, ∀ r : R, LeafOK b r b := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem table_bg_two : ∀ b : C, ∀ r : R, ∀ c : C, c≠b → LocalOK b r b c := by decide

def HasTwo (A : C → Prop) : Prop := ∀ x : C, ∃ y : C, A y ∧ y≠x

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem table_inward_two : ∀ b : C, ∀ r : R, ∀ a : C, HasTwo (LocalOK b r a) := by
  unfold HasTwo
  decide

theorem pair_quota : ∀ b : C, ∀ r : R,
    1 ≤ aCount b r ∧ aCount b r ≤ 3 ∧ 1 ≤ bCount b r ∧ bCount b r ≤ 3 ∧
    aCount b r + bCount b r ≤ 6 := by decide

def quota (b : C) (r : R) (c : C) : Nat := if c=b then 0 else if c=f b then aCount b r else bCount b r

theorem shared_quota : ∀ b c t : C, ∀ r s : R,
    b≠c → t≠b → t≠c → quota b r t+quota c s t ≤ 5 := by decide

theorem small_divisor {p : Nat} {z : Int} (hp : 2≤p) (hne : z≠0)
    (hlo : -3≤z) (hhi : z≤3) (hd : (p : Int) ∣ z) : p=2 ∨ p=3 := by
  have hdiv := Int.natAbs_dvd_natAbs.mpr hd
  have hpos : 0 < z.natAbs := Int.natAbs_pos.mpr hne
  have hle := Nat.le_of_dvd hpos hdiv
  have habs : z.natAbs ≤ 3 := by omega
  simp at hle
  omega

theorem cert_lift {P Q X Y : Profile} {s : C} (h : Cert P Q s)
    (hs : X s-Y s=P s-Q s)
    (h2 : ∀ i, (X i-Y i)%2=(P i-Q i)%2)
    (h3 : ∀ i, (X i-Y i)%3=(P i-Q i)%3) : Primitive X Y := by
  intro p hp hdiv
  have hd := hdiv s
  rw [hs] at hd
  rcases small_divisor hp h.1 h.2.1 h.2.2.1 hd with htwo | hthree
  · subst p
    obtain ⟨i,hi⟩ := h.2.2.2.1
    have he := Int.emod_eq_zero_of_dvd (hdiv i)
    exact hi ((h2 i).symm.trans he)
  · subst p
    obtain ⟨i,hi⟩ := h.2.2.2.2
    have he := Int.emod_eq_zero_of_dvd (hdiv i)
    exact hi ((h3 i).symm.trans he)

theorem actual_nonbulk (b : C) (d : Nat) (i : C) (h : i≠b) :
    actual b d i=base b (residue d) i := by simp [actual,base,counts,h]

theorem actual_mod2 (b : C) (d : Nat) (i : C) :
    actual b d i % 2 = base b (residue d) i % 2 := by
  by_cases h : i=b
  · simp only [actual,base,counts,h,ite_true,residue]
    omega
  · rw [actual_nonbulk b d i h]

theorem actual_mod3 (b : C) (d : Nat) (i : C) :
    actual b d i % 3 = base b (residue d) i % 3 := by
  by_cases h : i=b
  · simp only [actual,base,counts,h,ite_true,residue]
    omega
  · rw [actual_nonbulk b d i h]

theorem local_lift (b : C) (d : Nat) (x y : C) (h : LocalOK b (residue d) x y) :
    Primitive (actual b d) (pair x y) := by
  obtain ⟨s,hs,hcert⟩ := h
  apply cert_lift hcert
  · rw [actual_nonbulk b d s hs]
  · intro i; rw [Int.sub_emod, actual_mod2, ← Int.sub_emod]
  · intro i; rw [Int.sub_emod, actual_mod3, ← Int.sub_emod]

theorem leaf_lift (b : C) (d : Nat) (x : C) (h : LeafOK b (residue d) x) :
    Primitive (actual b d) (hit x) := by
  obtain ⟨s,hs,hcert⟩ := h
  apply cert_lift hcert
  · rw [actual_nonbulk b d s hs]
  · intro i; rw [Int.sub_emod, actual_mod2, ← Int.sub_emod]
  · intro i; rw [Int.sub_emod, actual_mod3, ← Int.sub_emod]

theorem direct_lift (b c : C) (d e : Nat) (h : b≠c) :
    Primitive (actual b d) (actual c e) := by
  obtain ⟨t,ht,ht',hcert⟩ := table_direct b c (residue d) (residue e) h
  apply cert_lift hcert
  · rw [actual_nonbulk b d t ht,actual_nonbulk c e t ht']
  · intro i; rw [Int.sub_emod, actual_mod2, actual_mod2, ← Int.sub_emod]
  · intro i; rw [Int.sub_emod, actual_mod3, actual_mod3, ← Int.sub_emod]

theorem bg_leaf (b : C) (d : Nat) : Primitive (actual b d) (hit b) :=
  leaf_lift b d b (table_bg_leaf b (residue d))

theorem bg_two (b c : C) (d : Nat) (h : c≠b) : Primitive (actual b d) (pair b c) :=
  local_lift b d b c (table_bg_two b (residue d) c h)

theorem boundary_two (b : C) (d : Nat) (a : C) : HasTwo (fun x => Primitive (actual b d) (pair a x)) := by
  intro x
  obtain ⟨y,hy,hne⟩ := table_inward_two b (residue d) a x
  exact ⟨y,local_lift b d a y hy,hne⟩

-- Primitive literal comparisons and arbitrary-length word assembly. Adapted
-- from the generic two-list word argument in SubdivisionPalette54.lean.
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

theorem hub_bg_path_two (b c : C) (d e : Nat) (h : b≠c) :
    Nonempty (Filled (actual b d) (actual c e) 2 b c) :=
  fill_two _ _ _ _ (bg_two b c d (Ne.symm h)) (bg_two c b e h)

theorem hub_swap_path_two (b c : C) (d e : Nat) (h : b≠c) :
    Nonempty (Filled (actual b d) (actual c e) 2 c b) := by
  apply fill_two
  · rw [pair_comm]; exact bg_two b c d (Ne.symm h)
  · rw [pair_comm]; exact bg_two c b e h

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

-- Literal incidence lists, including both incidences of a returning path.
def listCount (cs : List C) (i : C) : Int := (cs.map fun a => hit a i).sum

theorem color_partition : ∀ b i : C, i=b ∨ i=f b ∨ i=g b := by decide
theorem f_ne : ∀ b : C, f b≠b := by decide
theorem g_ne : ∀ b : C, g b≠b := by decide
theorem fg_ne : ∀ b : C, f b≠g b := by decide
theorem hit_partition : ∀ a b : C, hit a b+hit a (f b)+hit a (g b)=1 := by decide

theorem list_count_sum (cs : List C) (b : C) :
    listCount cs b+listCount cs (f b)+listCount cs (g b)=cs.length := by
  induction cs with
  | nil => rfl
  | cons a cs ih =>
    have hp := hit_partition a b
    simp only [listCount,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_succ] at *
    omega

theorem actual_from_quotas (cs : List C) (b : C)
    (ha : listCount cs (f b)=aCount b (residue cs.length))
    (hb : listCount cs (g b)=bCount b (residue cs.length)) :
    listCount cs=actual b cs.length := by
  funext i
  rcases color_partition b i with h|h|h
  · subst i
    have hs := list_count_sum cs b
    simp [actual,counts]
    omega
  · subst i
    simpa [actual,counts,f_ne] using ha
  · subst i
    simpa [actual,counts,g_ne,Ne.symm (fg_ne b)] using hb

def Fillable (P Q : Profile) (n : Nat) (a b : C) : Prop :=
  2≤n ∧ (n=2 → Primitive P (pair a b) ∧ Primitive Q (pair b a)) ∧
  (n=3 → a≠b) ∧
  (3≤n → HasTwo (fun x => Primitive P (pair a x)) ∧
          HasTwo (fun x => Primitive Q (pair b x)))

theorem fillable_filled (P Q : Profile) (n : Nat) (a b : C)
    (h : Fillable P Q n a b) : Nonempty (Filled P Q n a b) := by
  by_cases h2 : n=2
  · subst n; exact fill_two _ _ _ _ (h.2.1 rfl).1 (h.2.1 rfl).2
  have h3 : 3≤n := by have := h.1; omega
  obtain ⟨hp,hq⟩ := h.2.2.2 h3
  by_cases h3' : n=3
  · subst n; exact fill_three _ _ _ _ (h.2.2.1 rfl) hp hq
  exact fill_long _ _ _ _ _ (by omega) hp hq

structure Request (V : Type) where
  left : V
  right : V
  len : Nat
  a : C
  b : C

structure Realized (V : Type) where
  req : Request V
  word : List C

structure Direct (V : Type) where
  left : V
  right : V
  color : C

def Request.colors [DecidableEq V] (r : Request V) (v : V) : List C :=
  (if r.left=v then [r.a] else [])++(if r.right=v then [r.b] else [])

def Realized.colors [DecidableEq V] (r : Realized V) (v : V) : List C :=
  (if r.req.left=v then r.word.head?.toList else [])++
  (if r.req.right=v then r.word.getLast?.toList else [])

def Direct.colors [DecidableEq V] (r : Direct V) (v : V) : List C :=
  (if r.left=v then [r.color] else [])++(if r.right=v then [r.color] else [])

def intended [DecidableEq V] (ds : List (Direct V)) (rs : List (Request V)) (v : V) : List C :=
  ds.flatMap (fun r => r.colors v) ++ rs.flatMap (fun r => r.colors v)

def reconstructed [DecidableEq V] (ds : List (Direct V)) (rs : List (Realized V)) (v : V) : List C :=
  ds.flatMap (fun r => r.colors v) ++ rs.flatMap (fun r => r.colors v)

def Realized.ValidWith (P : V → Profile) (r : Realized V) : Prop :=
  r.word.length=r.req.len ∧ r.word.head?=some r.req.a ∧ r.word.getLast?=some r.req.b ∧
  Chain (P r.req.left::(inner r.word++[P r.req.right]))

theorem realize_list (rs : List (Request V)) (P : V → Profile)
    (h : ∀ r ∈ rs, Fillable (P r.left) (P r.right) r.len r.a r.b) :
    ∃ fs : List (Realized V), fs.map Realized.req=rs ∧ ∀ f ∈ fs, f.ValidWith P := by
  induction rs with
  | nil => exact ⟨[],rfl,by simp⟩
  | cons r rs ih =>
    obtain ⟨f⟩ := fillable_filled _ _ _ _ _ (h r (by simp))
    obtain ⟨fs,hmap,hvalid⟩ := ih (fun q hq => h q (by simp [hq]))
    let x : Realized V := ⟨r,f.word⟩
    refine ⟨x::fs,by simp [x,hmap],?_⟩
    intro y hy
    rcases List.mem_cons.mp hy with he|hm
    · subst y; exact ⟨f.size,f.first,f.last,f.robust⟩
    · exact hvalid y hm

theorem reconstructed_eq_intended [DecidableEq V] (ds : List (Direct V))
    (fs : List (Realized V)) (P : V → Profile) (h : ∀ f ∈ fs, f.ValidWith P) (v : V) :
    reconstructed ds fs v=intended ds (fs.map Realized.req) v := by
  have aux : fs.flatMap (fun r => r.colors v)=(fs.map Realized.req).flatMap (fun r => r.colors v) := by
    induction fs with
    | nil => rfl
    | cons r rs ih =>
      have hr := h r (by simp)
      have ht := ih (fun z hz => h z (by simp [hz]))
      simp only [List.flatMap_cons,List.map_cons]
      rw [ht]
      simp only [Realized.colors,Request.colors,hr.2.1,hr.2.2.1,Option.toList_some]
  simp [reconstructed,intended,aux]

-- All final comparisons are of actual count vectors, not preassigned
-- surrogates. Interior vertices are the consecutive edge pairs in each word.
theorem realize_network [DecidableEq V] (ds : List (Direct V)) (rs : List (Request V))
    (P : V → Profile) (hP : ∀ v, P v=listCount (intended ds rs v))
    (hPaths : ∀ r ∈ rs, Fillable (P r.left) (P r.right) r.len r.a r.b)
    (hDirect : ∀ r ∈ ds, Primitive (P r.left) (P r.right)) :
    ∃ fs : List (Realized V), fs.map Realized.req=rs ∧
      (∀ v, reconstructed ds fs v=intended ds rs v) ∧
      (∀ f ∈ fs, f.ValidWith (fun v => listCount (reconstructed ds fs v))) ∧
      (∀ r ∈ ds, Primitive (listCount (reconstructed ds fs r.left))
                          (listCount (reconstructed ds fs r.right))) := by
  obtain ⟨fs,hm,hvalid⟩ := realize_list rs P hPaths
  have hcount : ∀ v, reconstructed ds fs v=intended ds rs v := by
    intro v; rw [reconstructed_eq_intended ds fs P hvalid v,hm]
  have heq : P=(fun v => listCount (reconstructed ds fs v)) := by
    funext v; rw [hcount v]; exact hP v
  refine ⟨fs,hm,hcount,heq ▸ hvalid,?_⟩
  intro r hr
  have hd := hDirect r hr
  rw [heq] at hd
  exact hd

-- Every vertex in this specialization is a hub; leaves can instead be
-- included using the generic realize_network with their singleton profile.
theorem typed_hub_network [DecidableEq V] (ds : List (Direct V)) (rs : List (Request V))
    (bulk : V → C)
    (ha : ∀ v, listCount (intended ds rs v) (f (bulk v))=
      aCount (bulk v) (residue (intended ds rs v).length))
    (hb : ∀ v, listCount (intended ds rs v) (g (bulk v))=
      bCount (bulk v) (residue (intended ds rs v).length))
    (hDirect : ∀ e ∈ ds, bulk e.left≠bulk e.right)
    (hPaths : ∀ r ∈ rs, 2≤r.len ∧
      (r.len=2 → bulk r.left≠bulk r.right ∧
        ((r.a=bulk r.left ∧ r.b=bulk r.right) ∨ (r.a=bulk r.right ∧ r.b=bulk r.left))) ∧
      (r.len=3 → r.a≠r.b)) :
    ∃ fs : List (Realized V), fs.map Realized.req=rs ∧
      (∀ v, reconstructed ds fs v=intended ds rs v) ∧
      (∀ f ∈ fs, f.ValidWith (fun v => listCount (reconstructed ds fs v))) ∧
      (∀ r ∈ ds, Primitive (listCount (reconstructed ds fs r.left))
                          (listCount (reconstructed ds fs r.right))) := by
  let P : V → Profile := fun v => actual (bulk v) (intended ds rs v).length
  apply realize_network ds rs P
  · intro v; exact (actual_from_quotas (intended ds rs v) (bulk v) (ha v) (hb v)).symm
  · intro r hr
    obtain ⟨h2,hL2,hL3⟩ := hPaths r hr
    refine ⟨h2,?_,hL3,?_⟩
    · intro he
      obtain ⟨hne,hor⟩ := hL2 he
      rcases hor with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · rw [h1,h2]
        exact ⟨bg_two _ _ _ (Ne.symm hne),bg_two _ _ _ hne⟩
      · rw [h1,h2]
        constructor
        · rw [pair_comm]; exact bg_two _ _ _ (Ne.symm hne)
        · rw [pair_comm]; exact bg_two _ _ _ hne
    · intro _
      exact ⟨boundary_two _ _ _,boundary_two _ _ _⟩
  · intro e he; exact direct_lift _ _ _ _ (hDirect e he)

-- Sharpness of the universal bulk-table architecture, already at degree 8.
def smallProfile (b : C) (a c : Fin 6) : Profile := fun i =>
  if i=b then 8-(a.val : Int)-(c.val : Int) else if i=f b then a.val else c.val

def ModDifferent (P Q : Profile) (p : Int) : Prop := ∃ i : C, (P i-Q i)%p≠0
instance (P Q : Profile) (p : Int) : Decidable (ModDifferent P Q p) := by
  unfold ModDifferent; infer_instance

theorem primitive_mod (P Q : Profile) (h : Primitive P Q) (p : Nat) (hp : 2≤p) :
    ModDifferent P Q p := by
  by_cases hh : ModDifferent P Q p
  · exact hh
  · exfalso; apply h p hp
    intro i; apply Int.dvd_of_emod_eq_zero
    by_cases hn : (P i-Q i)%p=0
    · exact hn
    · exfalso
      exact hh ⟨i,hn⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_type : ∀ b : C, ∀ a c : Fin 6, a.val+c.val≤5 →
    (∀ t : C, t≠b → ModDifferent (smallProfile b a c) (pair b t) 2 ∧
      ModDifferent (smallProfile b a c) (pair b t) 3) →
    (a.val%2=0 ∧ c.val%2=0) ∨ (a.val=1 ∧ c.val=1) := by decide

theorem small_even : ∀ b : C, ∀ a c : Fin 6,
    a.val%2=0 → c.val%2=0 → ∀ i : C, smallProfile b a c i % 2=0 := by decide

theorem small_ones : ∀ b c : C, b≠c → ∀ i : C,
    (smallProfile b 1 1 i-smallProfile c 1 1 i)%5=0 := by decide

-- At most one bulk can use an even-even type, and at most one the (1,1)
-- type. Three bulks therefore cannot be pairwise primitive.
theorem no_small_universal_table (a c : C → Fin 6)
    (hsize : ∀ b, (a b).val+(c b).val≤5)
    (hlocal : ∀ b t : C, t≠b → Primitive (smallProfile b (a b) (c b)) (pair b t)) :
    ¬ (∀ b t : C, b≠t → Primitive (smallProfile b (a b) (c b)) (smallProfile t (a t) (c t))) := by
  intro hpair
  have ht (b : C) : ((a b).val%2=0 ∧ (c b).val%2=0) ∨ ((a b).val=1 ∧ (c b).val=1) :=
    small_type b (a b) (c b) (hsize b) (fun t hn =>
      ⟨primitive_mod _ _ (hlocal b t hn) 2 (by decide), primitive_mod _ _ (hlocal b t hn) 3 (by decide)⟩)
  have he (b t : C) (hn : b≠t)
      (hb : (a b).val%2=0 ∧ (c b).val%2=0)
      (hc : (a t).val%2=0 ∧ (c t).val%2=0) : False := by
    obtain ⟨i,hi⟩ := primitive_mod _ _ (hpair b t hn) 2 (by decide)
    have h1 := small_even b (a b) (c b) hb.1 hb.2 i
    have h2 := small_even t (a t) (c t) hc.1 hc.2 i
    exact hi (by omega)
  have ho (b t : C) (hn : b≠t)
      (hb : (a b).val=1 ∧ (c b).val=1)
      (hc : (a t).val=1 ∧ (c t).val=1) : False := by
    obtain ⟨i,hi⟩ := primitive_mod _ _ (hpair b t hn) 5 (by decide)
    have h1 : a b=1 := Fin.ext hb.1
    have h2 : c b=1 := Fin.ext hb.2
    have h3 : a t=1 := Fin.ext hc.1
    have h4 : c t=1 := Fin.ext hc.2
    rw [h1,h2,h3,h4] at hi
    exact hi (small_ones b t hn i)
  rcases ht 0 with h0|h0
  · rcases ht 1 with h1|h1
    · exact he 0 1 (by decide) h0 h1
    · rcases ht 2 with h2|h2
      · exact he 0 2 (by decide) h0 h2
      · exact ho 1 2 (by decide) h1 h2
  · rcases ht 1 with h1|h1
    · rcases ht 2 with h2|h2
      · exact he 1 2 (by decide) h1 h2
      · exact ho 0 2 (by decide) h0 h2
    · exact ho 0 1 (by decide) h0 h1

#print axioms no_small_universal_table
#print axioms table_direct
#print axioms table_bg_leaf
#print axioms table_bg_two
#print axioms table_inward_two
#print axioms pair_quota
#print axioms shared_quota
#print axioms cert_lift
#print axioms direct_lift
#print axioms bg_leaf
#print axioms bg_two
#print axioms boundary_two
#print axioms hub_bg_path_two
#print axioms hub_swap_path_two
#print axioms hub_path_three
#print axioms hub_path_long
#print axioms hub_pendant
#print axioms actual_from_quotas
#print axioms realize_network
#print axioms typed_hub_network

end BulkSix54
