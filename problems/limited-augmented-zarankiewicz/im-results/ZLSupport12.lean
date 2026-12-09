import Std

namespace ZLSupport12
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Edge where
  ends : Nat
  bad : List Nat
  deriving Repr, DecidableEq

def Sub (x y : Nat) : Prop := forall i : Nat, x.testBit i = true -> y.testBit i = true

def sub (x y : Nat) : Bool := (x &&& y) == x

theorem sub_iff (x y : Nat) : sub x y = true <-> Sub x y := by
  simp only [sub, beq_iff_eq]
  constructor
  . intro h i hi
    have he := congrArg (fun n : Nat => n.testBit i) h
    simpa [Nat.testBit_and, hi] using he
  . intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    cases hi : x.testBit i
    . simp
    . simp [h i hi]

theorem sub_trans {x y z : Nat} (h1 : Sub x y) (h2 : Sub y z) : Sub x z :=
  fun i hi => h2 i (h1 i hi)

def viable (e : Edge) (p a : Nat) : Bool := sub e.ends a && e.bad.all (fun f => !(sub f p))

def support (es : List Edge) (p a : Nat) : Nat :=
  match es with
  | [] => 0
  | e :: tail => if viable e p a then e.ends ||| support tail p a else support tail p a

def Covers (es : List Edge) (x : Nat) : Prop :=
  forall i : Nat, x.testBit i = true ->
    Exists fun e : Edge => List.Mem e es /\ e.ends.testBit i = true /\
      Sub e.ends x /\ (forall f : Nat, List.Mem f e.bad -> Not (Sub f x))

theorem viable_of_extension {e : Edge} {p a x : Nat} (hp : Sub p x) (ha : Sub x a)
    (he : Sub e.ends x) (hf : forall f : Nat, List.Mem f e.bad -> Not (Sub f x)) :
    viable e p a = true := by
  simp only [viable, Bool.and_eq_true, sub_iff, List.all_eq_true]
  refine And.intro (sub_trans he ha) ?_
  intro f hmem
  cases h : sub f p
  . rfl
  . exact False.elim (hf f hmem (sub_trans ((sub_iff f p).mp h) hp))

theorem support_mem {es : List Edge} {p a i : Nat} {e : Edge}
    (hm : List.Mem e es) (hv : viable e p a = true) (hi : e.ends.testBit i = true) :
    (support es p a).testBit i = true := by
  induction es with
  | nil => cases hm
  | cons f fs ih =>
    cases hm with
    | head => simp [support, hv, Nat.testBit_or, hi]
    | tail _ hm =>
      have ht := ih hm
      simp only [support]
      split <;> simp [Nat.testBit_or, ht]

theorem cover_sub_support {es : List Edge} {p a x : Nat} (hp : Sub p x) (ha : Sub x a)
    (hc : Covers es x) : Sub x (support es p a) := by
  intro i hi
  obtain ⟨e, hm, he, hs, hf⟩ := hc i hi
  exact support_mem hm (viable_of_extension hp ha hs hf) he

def count (h x : Nat) : Nat := (List.range h).countP x.testBit

theorem count_mono {x y h : Nat} (hs : Sub x y) : count h x <= count h y := by
  unfold count
  generalize List.range h = l
  induction l with
  | nil => simp
  | cons i l ih =>
    rw [List.countP_cons, List.countP_cons]
    cases hx : x.testBit i
    . simp; omega
    . simp [hs i hx]; omega

theorem add_bit_sub {p x i : Nat} (hp : Sub p x) (hi : x.testBit i = true) :
    Sub (p ||| (2^i)) x := by
  intro j hj
  rw [Nat.testBit_or] at hj
  by_cases hij : i = j
  . simpa [hij] using hi
  . simp [hij] at hj
    exact hp j hj

theorem toggle_bit_super {x a i : Nat} (ha : Sub x a) (hi : x.testBit i = false) :
    Sub x (a ^^^ (2^i)) := by
  intro j hj
  have hne : Not (i = j) := by intro h; subst j; simp [hi] at hj
  simp [Nat.testBit_xor, hne, ha j hj]

def search (es : List Edge) (h target : Nat) : Nat -> Nat -> Nat -> Bool
  | 0, _, _ => true
  | fuel+1, p, a =>
    let s := support es p a
    if !sub p s || count h s < target || target < count h p then false
    else match (List.range h).find? (fun i => s.testBit i && !p.testBit i) with
      | none => true
      | some i => search es h target fuel (p ||| (2^i)) s || search es h target fuel p (s ^^^ (2^i))

theorem search_sound {es : List Edge} {h target fuel p a x : Nat}
    (hp : Sub p x) (ha : Sub x a) (hc : Covers es x) (hn : count h x = target) :
    search es h target fuel p a = true := by
  induction fuel generalizing p a with
  | zero => rfl
  | succ fuel ih =>
    let s := support es p a
    have hs : Sub x s := cover_sub_support hp ha hc
    have hps : sub p s = true := (sub_iff p s).mpr (sub_trans hp hs)
    have h1 := count_mono (h:=h) hs
    have h2 := count_mono (h:=h) hp
    have h1' : Not (count h s < target) := by omega
    have h2' : Not (target < count h p) := by omega
    change sub p (support es p a) = true at hps
    change Not (count h (support es p a) < target) at h1'
    simp only [search, hps, Bool.not_true, Bool.false_or, decide_eq_false h1', decide_eq_false h2', Bool.false_eq_true, ite_false]
    change (match (List.range h).find? (fun i => s.testBit i && !p.testBit i) with
      | none => true
      | some i => search es h target fuel (p ||| (2^i)) s || search es h target fuel p (s ^^^ (2^i))) = true
    split
    . rfl
    . next i he =>
      cases hi : x.testBit i
      . rw [ih hp (toggle_bit_super hs hi)]
        simp
      . rw [ih (add_bit_sub hp hi) hs]
        simp

theorem root_excludes (es : List Edge) (h target : Nat)
    (hc : search es h target (h+1) 0 (2^h-1) = false) :
    forall x : Nat, Sub x (2^h-1) -> count h x = target -> Not (Covers es x) := by
  intro x ha hn hx
  have hp : Sub 0 x := by intro i hi; simp at hi
  have hs := search_sound (fuel:=h+1) hp ha hx hn
  rw [hc] at hs
  contradiction


-- Fixed-prefix partitioning permits independent small kernel evaluations.
def Excludes (es : List Edge) (h target p a : Nat) : Prop :=
  forall x : Nat, Sub p x -> Sub x a -> count h x = target -> Not (Covers es x)

theorem excludes_of_search {es : List Edge} {h target fuel p a : Nat}
    (hc : search es h target fuel p a = false) : Excludes es h target p a := by
  intro x hp ha hn hx
  have hs := search_sound (fuel:=fuel) hp ha hx hn
  rw [hc] at hs
  contradiction

theorem split_excludes {es : List Edge} {h target p a i : Nat}
    (no : Excludes es h target p (a ^^^ (2^i)))
    (yes : Excludes es h target (p ||| (2^i)) a) : Excludes es h target p a := by
  intro x hp ha hn hc
  cases hi : x.testBit i
  . exact no x hp (toggle_bit_super ha hi) hn hc
  . exact yes x (add_bit_sub hp hi) ha hn hc

-- Literal matrix cells are numbered n*r+c.  Nonholes in the grid are base cells.
def holes (n : Nat) (rows : List Nat) : List Nat :=
  (List.range (rows.length*n)).filter (fun c => !rows[c/n]!.testBit (c%n))

def occupied (hs : List Nat) (x c : Nat) : Prop :=
  Not (List.Mem c hs) \/ Exists fun i : Nat => i < hs.length /\ hs[i]! = c /\ x.testBit i = true

def patterns (m n u v : Nat) : List (List Nat) :=
  let i := u/n; let j := u%n; let p := v/n; let q := v%n
  (if i != p && j != q then [[i*n+q,p*n+j]] else []) ++
  (List.range m).flatMap (fun k =>
    if k == i || k == p then [] else
      (List.range n).filterMap (fun l =>
        if l == j || l == q then none else some [k*n+l,k*n+j,k*n+q,i*n+l,p*n+l]))

def maskOf (idx : List Nat) (f : Nat -> Bool) : Nat :=
  match idx with
  | [] => 0
  | i :: tail => if f i then (2^i) ||| maskOf tail f else maskOf tail f

theorem bit_maskOf {idx : List Nat} {f : Nat -> Bool} {i : Nat}
    (hm : List.Mem i idx) (hf : f i = true) : (maskOf idx f).testBit i = true := by
  induction idx with
  | nil => cases hm
  | cons j tail ih =>
    cases hm with
    | head => simp [maskOf, hf, Nat.testBit_or]
    | tail _ hm =>
      have ht := ih hm
      simp only [maskOf]
      split <;> simp [Nat.testBit_or, ht]

def residual (hs : List Nat) (u v : Nat) (pat : List Nat) : Nat :=
  maskOf (List.range hs.length) (fun i => (hs[i]! != u) && (hs[i]! != v) && pat.contains hs[i]!)

def residuals (m n : Nat) (hs : List Nat) (i j : Nat) : List Nat :=
  (patterns m n hs[i]! hs[j]!).map (residual hs hs[i]! hs[j]!)

def insertSorted (x : Nat) : List Nat -> List Nat
  | [] => [x]
  | y :: ys => if x < y then x :: y :: ys else if x == y then y :: ys else y :: insertSorted x ys

def sortUnique : List Nat -> List Nat
  | [] => []
  | x :: xs => insertSorted x (sortUnique xs)

theorem mem_insertSorted {x y : Nat} {xs : List Nat} (h : List.Mem y (insertSorted x xs)) :
    y = x \/ List.Mem y xs := by
  induction xs with
  | nil => cases h with
    | head => exact Or.inl rfl
    | tail _ hm => cases hm
  | cons z zs ih =>
    simp only [insertSorted] at h
    split at h
    . cases h with
      | head => exact Or.inl rfl
      | tail _ hm => exact Or.inr hm
    . split at h
      . exact Or.inr h
      . cases h with
        | head => exact Or.inr (.head _)
        | tail _ hm =>
          rcases ih hm with he | hm
          . exact Or.inl he
          . exact Or.inr (.tail _ hm)

theorem mem_sortUnique {x : Nat} {xs : List Nat} (h : List.Mem x (sortUnique xs)) : List.Mem x xs := by
  induction xs with
  | nil => exact h
  | cons y ys ih =>
    rcases mem_insertSorted h with he | hm
    . subst x; exact .head _
    . exact .tail _ (ih hm)

def minimal (rs : List Nat) : List Nat :=
  (sortUnique rs).filter (fun f => !(rs.any (fun g => g != f && sub g f)))

def edgeData (m n : Nat) (hs : List Nat) (i j : Nat) : Edge :=
  {ends := (2^i) ||| (2^j), bad := minimal (residuals m n hs i j)}

def buildEdges (m n : Nat) (hs : List Nat) : List Edge :=
  (List.range hs.length).flatMap (fun i =>
    (List.range hs.length).filterMap (fun j =>
      if i < j && !(residuals m n hs i j).contains 0 then some (edgeData m n hs i j) else none))

def LiteralPair (m n : Nat) (hs : List Nat) (x i j : Nat) : Prop :=
  i < j /\ j < hs.length /\ x.testBit i = true /\ x.testBit j = true /\
  forall pat : List Nat, List.Mem pat (patterns m n hs[i]! hs[j]!) ->
    Not (forall c : Nat, List.Mem c pat -> occupied hs x c)

def LiteralCover (m n : Nat) (hs : List Nat) (x : Nat) : Prop :=
  forall t : Nat, x.testBit t = true -> Exists fun i : Nat => Exists fun j : Nat =>
    (t = i \/ t = j) /\ LiteralPair m n hs x i j

theorem pattern_occupied {hs : List Nat} {x i j : Nat} {pat : List Nat}
    (hi : i < hs.length) (hj : j < hs.length) (hxi : x.testBit i = true) (hxj : x.testBit j = true)
    (hr : Sub (residual hs hs[i]! hs[j]! pat) x) :
    forall c : Nat, List.Mem c pat -> occupied hs x c := by
  intro c hc
  by_cases hm : List.Mem c hs
  . right
    by_cases h1 : c = hs[i]!
    . exact ⟨i, hi, h1.symm, hxi⟩
    by_cases h2 : c = hs[j]!
    . exact ⟨j, hj, h2.symm, hxj⟩
    have he : Exists fun k : Nat => Exists fun hk : k < hs.length => hs[k]'hk = c := by
      exact List.mem_iff_getElem.mp hm
    obtain ⟨k, hk, he⟩ := he
    have he' : hs[k]! = c := by rw [List.getElem!_eq_getElem?_getD, List.getElem?_eq_getElem hk]; exact he
    refine ⟨k, hk, he', hr k ?_⟩
    apply bit_maskOf (List.mem_range.mpr hk)
    have hc' : c ∈ pat := hc
    have he'' : hs[k]?.getD 0 = c := by simpa [List.getElem!_eq_getElem?_getD] using he'
    have h1' : Not (c = hs[i]?.getD 0) := by simpa [List.getElem!_eq_getElem?_getD] using h1
    have h2' : Not (c = hs[j]?.getD 0) := by simpa [List.getElem!_eq_getElem?_getD] using h2
    simp [he'', h1', h2', hc']
  . exact Or.inl hm

theorem residual_not_sub {m n : Nat} {hs : List Nat} {x i j r : Nat}
    (hp : LiteralPair m n hs x i j) (hr : List.Mem r (residuals m n hs i j)) : Not (Sub r x) := by
  obtain ⟨hij,hj,hxi,hxj,hpat⟩ := hp
  have hi : i < hs.length := by omega
  obtain ⟨pat, hm, he⟩ := List.mem_map.mp hr
  intro h
  apply hpat pat hm
  rw [<- he] at h
  exact pattern_occupied hi hj hxi hxj h

theorem literal_to_cover {m n : Nat} {hs : List Nat} {x : Nat}
    (hc : LiteralCover m n hs x) : Covers (buildEdges m n hs) x := by
  intro t ht
  obtain ⟨i,j,hit,hp⟩ := hc t ht
  have hi : i < hs.length := by have := hp.1; have := hp.2.1; omega
  have h0 : Not (List.Mem 0 (residuals m n hs i j)) := by
    intro h
    apply residual_not_sub hp h
    intro k hk; simp at hk
  refine ⟨edgeData m n hs i j, ?_, ?_, ?_, ?_⟩
  . unfold buildEdges
    apply List.mem_flatMap.mpr
    refine ⟨i, List.mem_range.mpr hi, ?_⟩
    apply List.mem_filterMap.mpr
    refine ⟨j, List.mem_range.mpr hp.2.1, ?_⟩
    have h0' : Not (0 ∈ residuals m n hs i j) := h0
    simp [hp.1, h0']
  . rcases hit with h | h <;> subst t <;> simp [edgeData,Nat.testBit_or,Nat.testBit_two_pow]
  . intro k hk
    simp only [edgeData, Nat.testBit_or, Nat.testBit_two_pow] at hk
    by_cases h1 : i = k
    . subst k; exact hp.2.2.1
    . simp [h1] at hk
      subst k; exact hp.2.2.2.1
  . intro f hf
    apply residual_not_sub hp
    exact mem_sortUnique (List.mem_filter.mp hf).1


-- A genuine augmentation uses an unordered pair of distinct holes, stored in
-- increasing index order.  All endpoints are distinct (source simplicity).
def endpoints (es : List (Nat × Nat)) : List Nat :=
  es.flatMap (fun e => [e.1,e.2])

def Matching (m n : Nat) (hs : List Nat) (x : Nat) (es : List (Nat × Nat)) : Prop :=
  (endpoints es).Nodup /\
  (forall t : Nat, x.testBit t = true <-> t ∈ endpoints es) /\
  (forall e : Nat × Nat, e ∈ es -> LiteralPair m n hs x e.1 e.2)

theorem endpoint_mem {es : List (Nat × Nat)} {t : Nat} :
    t ∈ endpoints es <-> Exists fun e : Nat × Nat => e ∈ es /\ (t = e.1 \/ t = e.2) := by
  simp [endpoints, List.mem_flatMap]

theorem matching_to_literal {m n : Nat} {hs : List Nat} {x : Nat} {es : List (Nat × Nat)}
    (hm : Matching m n hs x es) : LiteralCover m n hs x := by
  intro t ht
  obtain ⟨e,he,h⟩ := endpoint_mem.mp ((hm.2.1 t).mp ht)
  exact ⟨e.1,e.2,h,hm.2.2 e he⟩

theorem endpoint_lt {m n : Nat} {hs : List Nat} {x : Nat} {es : List (Nat × Nat)}
    (hm : Matching m n hs x es) {t : Nat} (ht : t ∈ endpoints es) : t < hs.length := by
  obtain ⟨e,he,h⟩ := endpoint_mem.mp ht
  have hp := hm.2.2 e he
  have h1 := hp.1; have h2 := hp.2.1
  rcases h with h | h <;> omega

theorem endpoints_length (es : List (Nat × Nat)) : (endpoints es).length = 2*es.length := by
  induction es with
  | nil => rfl
  | cons e tail ih => simp [endpoints] at *; omega

theorem matching_count {m n : Nat} {hs : List Nat} {x : Nat} {es : List (Nat × Nat)}
    (hm : Matching m n hs x es) : count hs.length x = 2*es.length := by
  unfold count
  rw [List.countP_eq_length_filter]
  have hd : ((List.range hs.length).filter x.testBit).Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have he : List.Perm ((List.range hs.length).filter x.testBit) (endpoints es) := by
    apply (List.perm_ext_iff_of_nodup hd hm.1).mpr
    intro t
    simp only [List.mem_filter,List.mem_range]
    constructor
    . intro h; exact (hm.2.1 t).mp h.2
    . intro h; exact ⟨endpoint_lt hm h, (hm.2.1 t).mpr h⟩
  exact he.length_eq.trans (endpoints_length es)

theorem matching_bound_bits {m n : Nat} {hs : List Nat} {x : Nat} {es : List (Nat × Nat)}
    (hm : Matching m n hs x es) : Sub x (2^hs.length-1) := by
  intro i hi
  rw [Nat.testBit_two_pow_sub_one]
  exact decide_eq_true (endpoint_lt hm ((hm.2.1 i).mp hi))

theorem bit_maskOf_true_iff (idx : List Nat) (t : Nat) :
    (maskOf idx (fun _ => true)).testBit t = true <-> t ∈ idx := by
  induction idx with
  | nil => simp [maskOf]
  | cons i tail ih =>
    simp only [maskOf, ite_true, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq, ih, List.mem_cons]
    exact or_congr (eq_comm) Iff.rfl

def occupancyOf (es : List (Nat × Nat)) : Nat := maskOf (endpoints es) (fun _ => true)

theorem occupied_mono {hs : List Nat} {x y c : Nat} (h : Sub x y) (hx : occupied hs x c) : occupied hs y c := by
  rcases hx with hn | ⟨i,hi,he,hb⟩
  . exact Or.inl hn
  . exact Or.inr ⟨i,hi,he,h i hb⟩

theorem endpoints_sublist {es fs : List (Nat × Nat)} (h : List.Sublist es fs) : List.Sublist (endpoints es) (endpoints fs) := by
  induction h with
  | slnil => exact .slnil
  | cons e h ih =>
    change List.Sublist (endpoints _) (e.1 :: e.2 :: endpoints _)
    exact .cons _ (.cons _ ih)
  | cons_cons e h ih =>
    change List.Sublist (e.1 :: e.2 :: endpoints _) (e.1 :: e.2 :: endpoints _)
    exact .cons_cons _ (.cons_cons _ ih)

theorem matching_sublist {m n : Nat} {hs : List Nat} {x : Nat} {es fs : List (Nat × Nat)}
    (hm : Matching m n hs x es) (hsub : List.Sublist fs es) : Matching m n hs (occupancyOf fs) fs := by
  have hends := endpoints_sublist hsub
  have hbit : forall t : Nat, (occupancyOf fs).testBit t = true <-> t ∈ endpoints fs := bit_maskOf_true_iff _
  have hmono : Sub (occupancyOf fs) x := by
    intro t ht
    exact (hm.2.1 t).mpr (hends.subset ((hbit t).mp ht))
  refine ⟨List.Nodup.sublist hends hm.1, hbit, ?_⟩
  intro e he
  obtain ⟨hij,hj,hxi,hxj,hpat⟩ := hm.2.2 e (hsub.subset he)
  refine ⟨hij,hj,(hbit _).mpr (endpoint_mem.mpr ⟨e,he,Or.inl rfl⟩),
    (hbit _).mpr (endpoint_mem.mpr ⟨e,he,Or.inr rfl⟩),?_⟩
  intro pat hp hall
  apply hpat pat hp
  intro c hc
  exact occupied_mono hmono (hall c hc)

theorem no_matching_ge {m n k : Nat} {hs : List Nat}
    (hupper : forall x : Nat, Sub x (2^hs.length-1) -> count hs.length x = 2*k -> Not (LiteralCover m n hs x)) :
    forall x : Nat, forall es : List (Nat × Nat), Matching m n hs x es -> es.length < k := by
  intro x es hm
  by_cases h : es.length < k
  . exact h
  . exfalso
    have hk : k <= es.length := by omega
    let fs := es.take k
    have hfs : Matching m n hs (occupancyOf fs) fs := matching_sublist hm (List.take_sublist _ _)
    have hlen : fs.length = k := by simp [fs, Nat.min_eq_left hk]
    exact hupper _ (matching_bound_bits hfs) (by rw [matching_count hfs, hlen]) (matching_to_literal hfs)

-- Lower witnesses are checked against the literal patterns, not the pruned graph.
def occupiedB (hs : List Nat) (x c : Nat) : Bool :=
  !(hs.contains c) || (List.range hs.length).any (fun i => (hs[i]! == c) && x.testBit i)

theorem occupiedB_iff (hs : List Nat) (x c : Nat) : occupiedB hs x c = true <-> occupied hs x c := by
  simp [occupiedB, occupied, Bool.or_eq_true, List.any_eq_true, List.mem_range, beq_iff_eq]
  rfl

def pairOK (m n : Nat) (hs : List Nat) (x : Nat) (e : Nat × Nat) : Bool :=
  decide (e.1 < e.2) && decide (e.2 < hs.length) && x.testBit e.1 && x.testBit e.2 &&
  (patterns m n hs[e.1]! hs[e.2]!).all (fun pat => !(pat.all (occupiedB hs x)))

theorem pairOK_sound {m n : Nat} {hs : List Nat} {x : Nat} {e : Nat × Nat}
    (h : pairOK m n hs x e = true) : LiteralPair m n hs x e.1 e.2 := by
  simp only [pairOK, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨⟨ha,hb⟩,hc⟩,hd⟩,he⟩ := h
  refine ⟨ha,hb,hc,hd,?_⟩
  intro pat hp hall
  have htrue : pat.all (occupiedB hs x) = true := List.all_eq_true.mpr (fun c hm => (occupiedB_iff hs x c).mpr (hall c hm))
  have hf := he pat hp
  rw [htrue] at hf
  contradiction

def witnessOK (m n : Nat) (hs : List Nat) (es : List (Nat × Nat)) : Bool :=
  decide (endpoints es).Nodup && es.all (pairOK m n hs (occupancyOf es))

theorem witnessOK_sound {m n : Nat} {hs : List Nat} {es : List (Nat × Nat)}
    (h : witnessOK m n hs es = true) : Matching m n hs (occupancyOf es) es := by
  simp only [witnessOK, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  exact ⟨h.1, bit_maskOf_true_iff _, fun e he => pairOK_sound (h.2 e he)⟩

#print axioms search_sound
#print axioms root_excludes
#print axioms split_excludes
#print axioms literal_to_cover
#print axioms no_matching_ge
#print axioms witnessOK_sound
end ZLSupport12
