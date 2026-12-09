import Lean

-- Core Lean only; no mathlib or external theorem assumptions.
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

namespace DiagonalFull108

universe u v
variable {α : Type u} {β : Type v}

/-- A nonempty segment lists outgoing sources, ending just before z. -/
def Seg (f : α → α) : List α → α → Prop
  | [], _ => True
  | x :: xs, z => f x = xs.headD z ∧ Seg f xs z

def Cyc (f : α → α) : List α → Prop
  | [] => False
  | x :: xs => Seg f (x::xs) x

theorem seg_append (f : α → α) (l r : List α) (z : α) :
    Seg f (l ++ r) z ↔ Seg f l (r.headD z) ∧ Seg f r z := by
  induction l with
  | nil => simp [Seg]
  | cons x xs ih =>
    cases xs with
    | nil => simp [Seg]
    | cons y ys =>
      change (f x = y ∧ Seg f ((y::ys) ++ r) z) ↔ (f x = y ∧ Seg f (y::ys) (r.headD z)) ∧ Seg f r z
      rw [ih, and_assoc]

theorem seg_congr {f g : α → α} {l : List α} {z : α}
    (h : ∀ x ∈ l, f x = g x) (hs : Seg f l z) : Seg g l z := by
  induction l with
  | nil => trivial
  | cons x xs ih =>
    simp only [Seg] at hs ⊢
    refine ⟨?_, ih ?_ hs.2⟩
    · rw [← h x (by simp), hs.1]
    · intro y hy
      exact h y (by simp [hy])

theorem seg_map {f : α → α} {g : β → β} (j : α → β)
    {l : List α} {z : α} (h : ∀ x ∈ l, g (j x) = j (f x))
    (hs : Seg f l z) : Seg g (l.map j) (j z) := by
  induction l with
  | nil => trivial
  | cons x xs ih =>
    simp only [List.map_cons, Seg] at hs ⊢
    refine ⟨?_, ih ?_ hs.2⟩
    · rw [h x (by simp), hs.1]
      cases xs <;> rfl
    · intro y hy
      exact h y (by simp [hy])

theorem cyc_nonempty {f : α → α} {l : List α} (h : Cyc f l) : l ≠ [] := by
  intro e; subst l; exact h

theorem cyc_congr {f g : α → α} {l : List α}
    (h : ∀ x ∈ l, f x = g x) (hc : Cyc f l) : Cyc g l := by
  cases l with
  | nil => exact hc
  | cons x xs => exact seg_congr h hc

theorem cyc_map {f : α → α} {g : β → β} (j : α → β) {l : List α}
    (h : ∀ x ∈ l, g (j x) = j (f x)) (hc : Cyc f l) : Cyc g (l.map j) := by
  cases l with
  | nil => exact hc
  | cons x xs => exact seg_map j h hc

/-- Rotation at an arbitrary cut preserves the cycle property. -/
theorem cyc_rotate {f : α → α} (l r : List α) (h : Cyc f (l ++ r)) :
    Cyc f (r ++ l) := by
  cases l with
  | nil => simpa using h
  | cons x xs =>
    cases r with
    | nil => simpa using h
    | cons y ys =>
      change Seg f ((x::xs) ++ (y::ys)) x at h
      change Seg f ((y::ys) ++ (x::xs)) y
      have q := (seg_append f (x::xs) (y::ys) x).mp h
      exact (seg_append f (y::ys) (x::xs) y).mpr ⟨q.2,q.1⟩

/-- A cycle can be rotated to start at any selected member. -/
theorem cyc_start {f : α → α} {l : List α} {a : α} (ha : a ∈ l) (hc : Cyc f l) :
    ∃ r : List α, Cyc f (a :: r) ∧ (a::r).Perm l := by
  obtain ⟨p,q,e⟩ := List.append_of_mem ha
  subst l
  refine ⟨q++p, ?_, ?_⟩
  · simpa using cyc_rotate p (a::q) hc
  · simpa using List.perm_append_comm (l₁:=a::q) (l₂:=p)

/-- Segment property is equivalent to an iterated successor path. -/
def iter (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => iter f n (f x)

theorem iter_succ_right (f : α → α) (n : Nat) (x : α) :
    iter f (n+1) x = f (iter f n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact ih (f x)

theorem iter_add (f : α → α) (n k : Nat) (x : α) :
    iter f (n+k) x = iter f k (iter f n x) := by
  induction n generalizing x with
  | zero => simp [iter]
  | succ n ih => rw [Nat.succ_add]; exact ih (f x)

theorem seg_endpoint {f : α → α} {l : List α} {z : α} (h : Seg f l z) :
    iter f l.length (l.headD z) = z := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    change iter f (xs.length+1) x = z
    simp only [iter]
    rw [h.1]
    exact ih h.2

theorem seg_vertex {f : α → α} {l : List α} {z : α} (h : Seg f l z) {i : Nat}
    (hi : i < l.length) : iter f i (l.headD z) = l[i] := by
  induction l generalizing i with
  | nil => simp at hi
  | cons x xs ih =>
    cases i with
    | zero => rfl
    | succ i =>
      have hi' : i < xs.length := by simpa using hi
      change iter f i (f x) = xs[i]'hi'
      rw [h.1]
      exact ih h.2 (by simpa using hi)

theorem cyc_reaches {f : α → α} {l : List α} (h : Cyc f l) {a b : α}
    (ha : a ∈ l) (hb : b ∈ l) : ∃ n, iter f n a = b := by
  obtain ⟨r, hr, hp⟩ := cyc_start ha h
  have hb' : b ∈ a::r := hp.mem_iff.mpr hb
  obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hb'
  exact ⟨i, (seg_vertex hr hi).trans he⟩

theorem seg_closed {f : α → α} {l : List α} {z : α} (h : Seg f l z)
    {a : α} (ha : a ∈ l) : f a ∈ l ∨ f a = z := by
  induction l with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · rw [h.1]
      cases xs with
      | nil => exact Or.inr rfl
      | cons y ys => exact Or.inl (by simp)
    · rcases ih h.2 ha with hi | hi
      · exact Or.inl (by simp [hi])
      · exact Or.inr hi

theorem cyc_closed {f : α → α} {l : List α} (h : Cyc f l) {a : α}
    (ha : a ∈ l) : f a ∈ l := by
  cases l with
  | nil => simp at ha
  | cons x xs =>
    rcases seg_closed h ha with hp | hp
    · exact hp
    · simp [hp]

theorem cyc_iter_closed {f : α → α} {l : List α} (h : Cyc f l) {a : α}
    (ha : a ∈ l) (n : Nat) : iter f n a ∈ l := by
  induction n with
  | zero => exact ha
  | succ n ih => rw [iter_succ_right]; exact cyc_closed h ih

theorem cycles_overlap_same_members {f : α → α} {l r : List α}
    (hl : Cyc f l) (hr : Cyc f r) {a : α} (hal : a ∈ l) (har : a ∈ r) :
    ∀ b, b ∈ l ↔ b ∈ r := by
  intro b
  constructor
  · intro hb
    obtain ⟨n, e⟩ := cyc_reaches hl hal hb
    rw [← e]
    exact cyc_iter_closed hr har n
  · intro hb
    obtain ⟨n, e⟩ := cyc_reaches hr har hb
    rw [← e]
    exact cyc_iter_closed hl hal n


/-- A genuine decomposition of a finite vertex list into directed cycles. -/
structure Decomp (f : α → α) (U : List α) (C : List (List α)) : Prop where
  nodup : U.Nodup
  cover : C.flatten.Perm U
  cycles : ∀ l ∈ C, Cyc f l

theorem Decomp.flat_nodup {f : α → α} {U : List α} {C : List (List α)}
    (D : Decomp f U C) : C.flatten.Nodup := D.cover.nodup_iff.mpr D.nodup

theorem Decomp.member_nodup {f : α → α} {U : List α} {C : List (List α)}
    (D : Decomp f U C) {l : List α} (hl : l ∈ C) : l.Nodup := by
  obtain ⟨p,q,e⟩ := List.append_of_mem hl
  subst C
  have h := D.flat_nodup
  simp only [List.flatten_append, List.flatten_cons] at h
  exact (List.nodup_append.mp (List.nodup_append.mp h).2.1).1

/-- Iterations of an injective map remain injective. -/
theorem iter_injective {f : α → α} (hf : Function.Injective f) (n : Nat) :
    Function.Injective (iter f n) := by
  induction n with
  | zero => intro a b h; exact h
  | succ n ih => intro a b h; exact hf (ih h)

def orb (f : α → α) (x : α) (n : Nat) : List α :=
  List.ofFn (fun i : Fin n => iter f i.val x)

@[simp] theorem orb_length (f : α → α) (x : α) (n : Nat) : (orb f x n).length = n := by
  simp [orb]

theorem orb_cons (f : α → α) (x : α) (n : Nat) :
    orb f x (n+1) = x :: orb f (f x) n := by
  rw [orb, List.ofFn_succ]
  rfl

theorem orb_seg (f : α → α) (x : α) (n : Nat) : Seg f (orb f x n) (iter f n x) := by
  induction n generalizing x with
  | zero => trivial
  | succ n ih =>
    rw [orb_cons]
    change f x = (orb f (f x) n).headD (iter f n (f x)) ∧
      Seg f (orb f (f x) n) (iter f n (f x))
    refine ⟨?_, ih (f x)⟩
    cases n with
    | zero => rfl
    | succ k => rw [orb_cons]; rfl

theorem iter_mem_of_closed {f : α → α} {U : List α} (hc : ∀ x ∈ U, f x ∈ U)
    {x : α} (hx : x ∈ U) (n : Nat) : iter f n x ∈ U := by
  induction n with
  | zero => exact hx
  | succ n ih => rw [iter_succ_right]; exact hc _ ih

theorem orb_subset {f : α → α} {U : List α} (hc : ∀ x ∈ U, f x ∈ U)
    {x : α} (hx : x ∈ U) (n : Nat) : orb f x n ⊆ U := by
  intro y hy
  obtain ⟨i,e⟩ := List.mem_ofFn.mp hy
  rw [← e]
  exact iter_mem_of_closed hc hx _

theorem orb_nodup_of_no_return {f : α → α} (hf : Function.Injective f)
    (x : α) (n : Nat) (hn : ∀ k, 0 < k → k < n → iter f k x ≠ x) :
    (orb f x n).Nodup := by
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro i j hi hj he
  simp only [orb_length] at hi hj
  simp only [orb, List.getElem_ofFn] at he
  apply Classical.byContradiction
  intro hne
  have aux : ∀ a b, a < b → b < n → iter f a x = iter f b x → False := by
    intro a b hab hbn h
    have hb : b = (b-a)+a := by omega
    rw [hb, iter_add] at h
    have hret := iter_injective hf a h
    exact hn (b-a) (by omega) (by omega) hret.symm
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · exact aux i j hlt hj he
  · exact aux j i hgt hi he.symm

theorem exists_min_nat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ k < n, ¬ P k := by
  classical
  obtain ⟨n, hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h' : ∃ k < n, P k
    · obtain ⟨k,hk,hp⟩ := h'
      exact ih k hk hp
    · refine ⟨n,hn,?_⟩
      intro k hk hp
      exact h' ⟨k,hk,hp⟩

/-- Every point of a finite forward-invariant set under an injective map lies
    in a nonempty simple directed cycle. -/
theorem finite_cycle_at {f : α → α} {U : List α} (hf : Function.Injective f)
    (hc : ∀ x ∈ U, f x ∈ U) {x : α} (hx : x ∈ U) :
    ∃ l : List α, Cyc f l ∧ l.Nodup ∧ x ∈ l ∧ l ⊆ U := by
  classical
  have hret : ∃ k, 0 < k ∧ iter f k x = x := by
    apply Classical.byContradiction
    intro hn
    have hn' : ∀ k, 0 < k → k < U.length+1 → iter f k x ≠ x := by
      intro k hk _ he
      exact hn ⟨k,hk,he⟩
    have hd := orb_nodup_of_no_return hf x (U.length+1) hn'
    have hle := hd.length_le_of_subset (orb_subset hc hx (U.length+1))
    simp at hle
    omega
  obtain ⟨k,⟨hk,he⟩,hmin⟩ := exists_min_nat (fun k => 0 < k ∧ iter f k x = x) hret
  have hd : (orb f x k).Nodup := orb_nodup_of_no_return hf x k (by
    intro j hj hjk e; exact hmin j hjk ⟨hj,e⟩)
  have hs := orb_seg f x k
  rw [he] at hs
  refine ⟨orb f x k, ?_, hd, ?_, orb_subset hc hx k⟩
  · cases k with
    | zero => omega
    | succ n => rw [orb_cons] at hs ⊢; exact hs
  · cases k with
    | zero => omega
    | succ n => rw [orb_cons]; simp

theorem finite_decomp [DecidableEq α] {f : α → α} (hf : Function.Injective f)
    (U : List α) (hn : U.Nodup) (hc : ∀ x ∈ U, f x ∈ U) :
    ∃ C : List (List α), Decomp f U C := by
  classical
  induction hlen : U.length using Nat.strongRecOn generalizing U with
  | ind n ih =>
    cases U with
    | nil => exact ⟨[], ⟨hn, List.Perm.refl _, by simp⟩⟩
    | cons x xs =>
      let U := x::xs
      have hx : x ∈ U := by simp [U]
      obtain ⟨l,hcyc,hlnd,hxl,hsub⟩ := finite_cycle_at hf hc hx
      let V := U.filter (fun y => !(decide (y ∈ l)))
      have hVmem : ∀ y, y ∈ V ↔ y ∈ U ∧ y ∉ l := by
        intro y; simp [V]
      have hVnd : V.Nodup := List.Pairwise.filter _ hn
      have hVclosed : ∀ y ∈ V, f y ∈ V := by
        intro y hy
        obtain ⟨hyU,hyn⟩ := (hVmem y).mp hy
        refine (hVmem _).mpr ⟨hc _ hyU, ?_⟩
        intro hfyl
        -- Because every point of a cycle has a predecessor in that cycle,
        -- injectivity excludes an incoming edge from outside.
        obtain ⟨r, hr, hp⟩ := cyc_start hfyl hcyc
        have hs := seg_endpoint hr
        change iter f (r.length+1) (f y) = f y at hs
        have hprev : iter f r.length (f y) = y := hf ((iter_succ_right f r.length (f y)).symm.trans hs)
        exact hyn (hprev ▸ cyc_iter_closed hcyc hfyl r.length)
      have hflat : (l ++ V).Perm U := by
        apply (List.perm_ext_iff_of_nodup ?_ hn).mpr
        · intro y
          simp only [List.mem_append]
          rw [hVmem]
          constructor
          · intro h; exact h.elim (fun hy => hsub hy) And.left
          · intro h; by_cases hyl : y ∈ l
            · exact Or.inl hyl
            · exact Or.inr ⟨h,hyl⟩
        · apply List.nodup_append.mpr
          exact ⟨hlnd,hVnd,fun a ha b hb hab => (hVmem b).mp hb |>.2 (hab ▸ ha)⟩
      have hlt : V.length < n := by
        have he := hflat.length_eq
        simp only [List.length_append] at he
        have hp := List.length_pos_of_mem hxl
        change U.length = n at hlen
        omega
      obtain ⟨C,D⟩ := ih V.length hlt V hVnd hVclosed rfl
      refine ⟨l::C, ⟨hn, ?_, ?_⟩⟩
      · simpa only [List.flatten_cons] using (List.Perm.append (List.Perm.refl l) D.cover).trans hflat
      · intro w hw
        rcases List.mem_cons.mp hw with rfl | hw
        · exact hcyc
        · exact D.cycles w hw


/-- Vertices in cycles of a specified length. -/
def vertsOfLen (C : List (List α)) (n : Nat) : List α :=
  (C.filter (fun l => l.length == n)).flatten

theorem vertsOfLen_sublist (C : List (List α)) (n : Nat) :
    List.Sublist (vertsOfLen C n) C.flatten := by
  induction C with
  | nil => exact List.Sublist.slnil
  | cons l C ih =>
    by_cases h : l.length = n
    · simp [vertsOfLen, List.filter_cons, h, List.flatten_cons] at *
      exact ih
    · simp [vertsOfLen, List.filter_cons, h, List.flatten_cons] at *
      exact ih.trans (List.sublist_append_right _ _)

theorem vertsOfLen_length (C : List (List α)) (n : Nat) :
    (vertsOfLen C n).length = n * (C.map List.length).count n := by
  induction C with
  | nil => simp [vertsOfLen]
  | cons l C ih =>
    by_cases h : l.length = n
    · simp [vertsOfLen, h, List.count_cons, Nat.mul_succ, Nat.add_comm] at *
      omega
    · simp [vertsOfLen, h, List.count_cons] at *
      exact ih

theorem mem_vertsOfLen {C : List (List α)} {n : Nat} {x : α} :
    x ∈ vertsOfLen C n ↔ ∃ l ∈ C, l.length = n ∧ x ∈ l := by
  simp [vertsOfLen, List.mem_flatten, List.mem_filter, and_assoc]

theorem Decomp.vertex_mem {f : α → α} {U : List α} {C : List (List α)}
    (D : Decomp f U C) {x : α} : x ∈ U ↔ ∃ l ∈ C, x ∈ l := by
  rw [← D.cover.mem_iff, List.mem_flatten]

theorem same_vertsOfLen {f : α → α} {U : List α} {C D : List (List α)}
    (hC : Decomp f U C) (hD : Decomp f U D) (n : Nat) :
    ∀ x, x ∈ vertsOfLen C n ↔ x ∈ vertsOfLen D n := by
  intro x
  have one : ∀ {A B : List (List α)}, Decomp f U A → Decomp f U B →
      x ∈ vertsOfLen A n → x ∈ vertsOfLen B n := by
    intro A B hA hB hx
    obtain ⟨l,hl,hlen,hxl⟩ := mem_vertsOfLen.mp hx
    have hxU := hA.vertex_mem.mpr ⟨l,hl,hxl⟩
    obtain ⟨r,hr,hxr⟩ := hB.vertex_mem.mp hxU
    have hmem := cycles_overlap_same_members (hA.cycles l hl) (hB.cycles r hr) hxl hxr
    have hperm := (List.perm_ext_iff_of_nodup (hA.member_nodup hl) (hB.member_nodup hr)).mpr hmem
    exact mem_vertsOfLen.mpr ⟨r,hr,hperm.length_eq.symm.trans hlen,hxr⟩
  exact ⟨one hC hD, one hD hC⟩

theorem no_zero_cycles {f : α → α} {C : List (List α)} (hc : ∀ l ∈ C, Cyc f l) :
    (C.map List.length).count 0 = 0 := by
  apply List.count_eq_zero.mpr
  intro h
  obtain ⟨l,hl,hzero⟩ := List.mem_map.mp h
  exact cyc_nonempty (hc l hl) (List.length_eq_zero_iff.mp hzero)

/-- Cycle-length multiplicity is independent of the chosen decomposition. -/
theorem Decomp.count_unique {f : α → α} {U : List α} {C D : List (List α)}
    (hC : Decomp f U C) (hD : Decomp f U D) (n : Nat) :
    (C.map List.length).count n = (D.map List.length).count n := by
  by_cases hn : n = 0
  · subst n; rw [no_zero_cycles hC.cycles, no_zero_cycles hD.cycles]
  · have hCn := (vertsOfLen_sublist C n).nodup hC.flat_nodup
    have hDn := (vertsOfLen_sublist D n).nodup hD.flat_nodup
    have hperm := (List.perm_ext_iff_of_nodup hCn hDn).mpr (same_vertsOfLen hC hD n)
    have he := hperm.length_eq
    rw [vertsOfLen_length, vertsOfLen_length] at he
    exact Nat.mul_left_cancel (Nat.pos_of_ne_zero hn) he

/-- Mapping by an injection preserves absence of duplicate vertices. -/
theorem nodup_map_inj {l : List α} (h : l.Nodup) {j : α → β} (hj : Function.Injective j) :
    (l.map j).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons a l ih =>
    obtain ⟨ha,hl⟩ := List.nodup_cons.mp h
    apply List.nodup_cons.mpr
    refine ⟨?_,ih hl⟩
    intro he
    obtain ⟨b,hb,e⟩ := List.mem_map.mp he
    exact ha ((hj e) ▸ hb)

theorem flatten_map_map (C : List (List α)) (j : α → β) :
    (C.map (List.map j)).flatten = C.flatten.map j := by
  induction C with
  | nil => rfl
  | cons l C ih =>
    simp only [List.map_cons, List.flatten_cons, List.map_append]
    rw [ih]

theorem length_map_map (C : List (List α)) (j : α → β) :
    (C.map (List.map j)).map List.length = C.map List.length := by
  induction C with
  | nil => rfl
  | cons l C ih => simp [ih]

/-- The two-copy diagonal and its full finite vertex list. -/
def diag (f : α → α) (x : α × Bool) : α × Bool := (f x.1,x.2)
def lift (b : Bool) (x : α) : α × Bool := (x,b)
def doubledVerts (U : List α) : List (α × Bool) := U.map (lift false) ++ U.map (lift true)
def doubledCycles (C : List (List α)) : List (List (α × Bool)) :=
  C.map (List.map (lift false)) ++ C.map (List.map (lift true))

theorem lift_inj (b : Bool) : Function.Injective (lift (α:=α) b) := by
  intro a c h
  exact congrArg Prod.fst h

theorem doubledVerts_nodup {U : List α} (h : U.Nodup) : (doubledVerts U).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨nodup_map_inj h (lift_inj false),nodup_map_inj h (lift_inj true),?_⟩
  intro x hx y hy he
  obtain ⟨a,ha,ea⟩ := List.mem_map.mp hx
  obtain ⟨b,hb,eb⟩ := List.mem_map.mp hy
  have e := congrArg Prod.snd (ea.trans (he.trans eb.symm))
  contradiction

theorem doubledVerts_mem {U : List α} (h : ∀ x : α, x ∈ U) (x : α × Bool) : x ∈ doubledVerts U := by
  rcases x with ⟨a,b⟩
  cases b with
  | false => exact List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨a,h a,rfl⟩))
  | true => exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨a,h a,rfl⟩))

theorem doubledCycles_cover {f : α → α} {U : List α} {C : List (List α)}
    (D : Decomp f U C) : (doubledCycles C).flatten.Perm (doubledVerts U) := by
  simp only [doubledCycles, doubledVerts, List.flatten_append, flatten_map_map]
  exact (D.cover.map _).append (D.cover.map _)

theorem doubled_decomp {f : α → α} {U : List α} {C : List (List α)}
    (D : Decomp f U C) : Decomp (diag f) (doubledVerts U) (doubledCycles C) := by
  refine ⟨doubledVerts_nodup D.nodup,doubledCycles_cover D,?_⟩
  intro l hl
  rcases List.mem_append.mp hl with h | h
  · obtain ⟨q,hq,e⟩ := List.mem_map.mp h
    rw [← e]
    exact cyc_map (lift false) (by intro x hx; rfl) (D.cycles q hq)
  · obtain ⟨q,hq,e⟩ := List.mem_map.mp h
    rw [← e]
    exact cyc_map (lift true) (by intro x hx; rfl) (D.cycles q hq)

theorem doubledCycles_lengths (C : List (List α)) :
    (doubledCycles C).map List.length = C.map List.length ++ C.map List.length := by
  simp only [doubledCycles, List.map_append, length_map_map]

/-- Conjugate cycle decompositions, using an injective and surjective map. -/
theorem conjugate_decomp {f g : α → α} {U : List α} {C : List (List α)}
    (D : Decomp f U C) (hU : ∀ x : α, x ∈ U) (j : α → α)
    (hj : Function.Injective j) (hs : Function.Surjective j)
    (hc : ∀ x, g (j x) = j (f x)) : Decomp g U (C.map (List.map j)) := by
  refine ⟨D.nodup,?_,?_⟩
  · rw [flatten_map_map]
    apply (List.perm_ext_iff_of_nodup (nodup_map_inj D.flat_nodup hj) D.nodup).mpr
    intro x
    constructor
    · intro _; exact hU x
    · intro _
      obtain ⟨y,e⟩ := hs x
      exact List.mem_map.mpr ⟨y,D.cover.mem_iff.mpr (hU y),e⟩
  · intro l hl
    obtain ⟨q,hq,e⟩ := List.mem_map.mp hl
    rw [← e]
    exact cyc_map j (fun x _ => hc x) (D.cycles q hq)


theorem Decomp.reorder {f : α → α} {U : List α} {C R : List (List α)}
    (D : Decomp f U C) (h : R.Perm C) : Decomp f U R :=
  ⟨D.nodup,h.flatten.trans D.cover,fun l hl => D.cycles l (h.mem_iff.mp hl)⟩

theorem Decomp.replace_head {f : α → α} {U l q : List α} {R : List (List α)}
    (D : Decomp f U (l::R)) (hq : Cyc f q) (hp : q.Perm l) : Decomp f U (q::R) := by
  refine ⟨D.nodup,?_,?_⟩
  · simp only [List.flatten_cons] at *
    exact (hp.append (List.Perm.refl _)).trans D.cover
  · intro w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact hq
    · exact D.cycles w (List.mem_cons_of_mem _ hw)

theorem Decomp.replace_second {f : α → α} {U l q r : List α} {R : List (List α)}
    (D : Decomp f U (l::q::R)) (hr : Cyc f r) (hp : r.Perm q) : Decomp f U (l::r::R) := by
  refine ⟨D.nodup,?_,?_⟩
  · simp only [List.flatten_cons]
    exact ((List.Perm.refl l).append (hp.append (List.Perm.refl _))).trans D.cover
  · intro w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact D.cycles w (by simp)
    · rcases List.mem_cons.mp hw with rfl | hw
      · exact hr
      · exact D.cycles w (by simp [hw])

theorem Decomp.take_cycle [DecidableEq α] {f : α → α} {U : List α} {C : List (List α)}
    (D : Decomp f U C) {x : α} (hx : x ∈ U) :
    ∃ T R, Decomp f U ((x::T)::R) := by
  obtain ⟨l,hl,hxl⟩ := D.vertex_mem.mp hx
  obtain ⟨T,hT,hp⟩ := cyc_start hxl (D.cycles l hl)
  exact ⟨T,C.erase l,(D.reorder (List.perm_cons_erase hl).symm).replace_head hT hp⟩

theorem Decomp.take_second [DecidableEq α] {f : α → α} {U l : List α} {C : List (List α)}
    (D : Decomp f U (l::C)) {x : α} (hx : x ∈ U) (hn : x ∉ l) :
    ∃ T R, Decomp f U (l::(x::T)::R) := by
  obtain ⟨q,hq,hxq⟩ := D.vertex_mem.mp hx
  rcases List.mem_cons.mp hq with e | hq
  · subst q; contradiction
  obtain ⟨T,hT,hp⟩ := cyc_start hxq (D.cycles q (List.mem_cons_of_mem _ hq))
  exact ⟨T,C.erase q,(D.reorder ((List.perm_cons_erase hq).symm.cons l)).replace_second hT hp⟩

theorem Decomp.head_tail_disjoint {f : α → α} {U l : List α} {R : List (List α)}
    (D : Decomp f U (l::R)) {a : α} (ha : a ∈ l) : a ∉ R.flatten := by
  have h := D.flat_nodup
  rw [List.flatten_cons] at h
  intro hb
  exact (List.nodup_append.mp h).2.2 a ha a hb rfl

/-- The selected three-cycle on two copies of u and one of v. -/
def threeCycle [DecidableEq α] (u v : α) (x : α × Bool) : α × Bool :=
  if x = lift false u then lift true u
  else if x = lift true u then lift false v
  else if x = lift false v then lift false u
  else x

def twisted [DecidableEq α] (f : α → α) (u v : α) (x : α × Bool) : α × Bool :=
  diag f (threeCycle u v x)

@[simp] theorem twisted_u0 [DecidableEq α] (f : α → α) (u v : α) :
    twisted f u v (lift false u) = diag f (lift true u) := by simp [twisted,threeCycle]
@[simp] theorem twisted_u1 [DecidableEq α] (f : α → α) (u v : α) :
    twisted f u v (lift true u) = diag f (lift false v) := by simp [twisted,threeCycle,lift]
@[simp] theorem twisted_v0 [DecidableEq α] (f : α → α) (u v : α) (hne : u ≠ v) :
    twisted f u v (lift false v) = diag f (lift false u) := by simp [twisted,threeCycle,lift,Ne.symm hne]

theorem twisted_unmarked [DecidableEq α] (f : α → α) (u v : α) (x : α × Bool)
    (h0 : x ≠ lift false u) (h1 : x ≠ lift true u) (h2 : x ≠ lift false v) :
    twisted f u v x = diag f x := by simp [twisted,threeCycle,h0,h1,h2]

theorem twisted_on_lift_false [DecidableEq α] (f : α → α) (u v x : α)
    (hu : x ≠ u) (hv : x ≠ v) : twisted f u v (lift false x) = lift false (f x) := by
  simp [twisted,threeCycle,lift,hu,hv,diag]

theorem twisted_on_lift_true [DecidableEq α] (f : α → α) (u v x : α)
    (hu : x ≠ u) : twisted f u v (lift true x) = lift true (f x) := by
  simp [twisted,threeCycle,lift,hu,diag]

/-- Redirect only the first edge of a segment, replacing its source a by b. -/
theorem seg_redirect {f g : α → α} {a b z : α} {l : List α}
    (hs : Seg f (b::l) z) (hfirst : g a = f b)
    (hrest : ∀ x ∈ l, f x = g x) : Seg g (a::l) z := by
  exact ⟨hfirst.trans hs.1,seg_congr hrest hs.2⟩

theorem seg_join {f : α → α} {a b z : α} {l r : List α}
    (h1 : Seg f (a::l) b) (h2 : Seg f (b::r) z) :
    Seg f ((a::l) ++ (b::r)) z := by
  exact (seg_append f (a::l) (b::r) z).mpr ⟨h1,h2⟩

/-- Base segments can be copied into an arbitrary layer. -/
theorem diag_seg {f : α → α} {l : List α} {z : α} (b : Bool) (hs : Seg f l z) :
    Seg (diag f) (l.map (lift b)) (lift b z) := seg_map (lift b) (by intro x hx; rfl) hs

theorem rest_false_eq [DecidableEq α] (f : α → α) (u v : α) {l : List α}
    (hu : u ∉ l) (hv : v ∉ l) : ∀ x ∈ l.map (lift false), diag f x = twisted f u v x := by
  intro x hx
  obtain ⟨a,ha,e⟩ := List.mem_map.mp hx
  subst x
  exact (twisted_on_lift_false f u v a (fun h => hu (h ▸ ha)) (fun h => hv (h ▸ ha))).symm

theorem rest_true_eq [DecidableEq α] (f : α → α) (u v : α) {l : List α}
    (hu : u ∉ l) : ∀ x ∈ l.map (lift true), diag f x = twisted f u v x := by
  intro x hx
  obtain ⟨a,ha,e⟩ := List.mem_map.mp hx
  subst x
  exact (twisted_on_lift_true f u v a (fun h => hu (h ▸ ha))).symm

/-- Unaffected base cycles remain duplicated after the three-edge change. -/
theorem rest_cycles [DecidableEq α] {f : α → α} {u v : α} {R : List (List α)}
    (hc : ∀ l ∈ R, Cyc f l) (hu : u ∉ R.flatten) (hv : v ∉ R.flatten) :
    ∀ l ∈ doubledCycles R, Cyc (twisted f u v) l := by
  intro l hl
  rcases List.mem_append.mp hl with h | h
  · obtain ⟨q,hq,e⟩ := List.mem_map.mp h
    subst l
    refine cyc_congr (rest_false_eq f u v ?_ ?_) (cyc_map (lift false) (by intro x hx; rfl) (hc q hq))
    · intro he; exact hu (List.mem_flatten.mpr ⟨q,hq,he⟩)
    · intro he; exact hv (List.mem_flatten.mpr ⟨q,hq,he⟩)
  · obtain ⟨q,hq,e⟩ := List.mem_map.mp h
    subst l
    refine cyc_congr (rest_true_eq f u v ?_) (cyc_map (lift true) (by intro x hx; rfl) (hc q hq))
    intro he; exact hu (List.mem_flatten.mpr ⟨q,hq,he⟩)


def distinctBig (u v : α) (T S : List α) : List (α × Bool) :=
  (lift false u :: T.map (lift true)) ++
  (lift true u :: S.map (lift false)) ++
  (lift false v :: T.map (lift false))

def distinctSmall (v : α) (S : List α) : List (α × Bool) := lift true v :: S.map (lift true)

def sameBig (u v : α) (P Q : List α) : List (α × Bool) :=
  (lift false u :: (P ++ v::Q).map (lift true)) ++
  (lift true u :: Q.map (lift false))

def sameSmall (v : α) (P : List α) : List (α × Bool) := lift false v :: P.map (lift false)

/-- The vertex multiset is unchanged by joining three marked cycles. -/
theorem distinct_cover (u v : α) (T S : List α) (R : List (List α)) :
    (distinctBig u v T S :: distinctSmall v S :: doubledCycles R).flatten.Perm
      (doubledCycles ((u::T)::(v::S)::R)).flatten := by
  classical
  apply List.perm_iff_count.mpr
  intro x
  simp only [distinctBig, distinctSmall, doubledCycles, List.map_cons,
    List.flatten_append, List.flatten_cons, flatten_map_map, List.count_append,
    List.count_cons, List.count_nil]
  omega

/-- The vertex multiset is unchanged by splitting and rejoining two cycles. -/
theorem same_cover (u v : α) (P Q : List α) (R : List (List α)) :
    (sameSmall v P :: sameBig u v P Q :: doubledCycles R).flatten.Perm
      (doubledCycles ((u::(P ++ v::Q))::R)).flatten := by
  classical
  apply List.perm_iff_count.mpr
  intro x
  simp only [sameBig, sameSmall, doubledCycles, List.map_cons, List.map_append,
    List.flatten_append, List.flatten_cons, flatten_map_map, List.count_append,
    List.count_cons, List.count_nil]
  omega

/-- Exact distinct-base-cycle surgery, including the complete vertex cover. -/
theorem distinct_decomp [DecidableEq α] {f : α → α} {U T S : List α} {u v : α}
    {R : List (List α)} (D : Decomp f U ((u::T)::(v::S)::R)) (hne : u ≠ v) :
    Decomp (twisted f u v) (doubledVerts U)
      (distinctBig u v T S :: distinctSmall v S :: doubledCycles R) := by
  have huC : Cyc f (u::T) := D.cycles _ (by simp)
  have hvC : Cyc f (v::S) := D.cycles _ (by simp)
  have hT := List.nodup_cons.mp (D.member_nodup (l:=u::T) (by simp))
  have hS := List.nodup_cons.mp (D.member_nodup (l:=v::S) (by simp))
  have hufull : u ∉ (v::S) ++ R.flatten := by
    simpa only [List.flatten_cons] using D.head_tail_disjoint (a:=u) (by simp)
  have huSfull : u ∉ v::S := fun h => hufull (List.mem_append.mpr (Or.inl h))
  have huS : u ∉ S := fun h => huSfull (by simp [h])
  have huR : u ∉ R.flatten := fun h => hufull (List.mem_append.mpr (Or.inr h))
  have hnd := D.flat_nodup
  simp only [List.flatten_cons] at hnd
  have hvT : v ∉ T := by
    intro h
    exact (List.nodup_append.mp hnd).2.2 v (by simp [h]) v (by simp) rfl
  have hvR : v ∉ R.flatten := by
    intro h
    exact (List.nodup_append.mp (List.nodup_append.mp hnd).2.1).2.2 v (by simp) v h rfl
  -- First cycle: three redirected, otherwise untouched, segments.
  have huSeg : Seg f (u::T) u := huC
  have hvSeg : Seg f (v::S) v := hvC
  have h1 : Seg (twisted f u v) (lift false u :: T.map (lift true)) (lift true u) :=
    seg_redirect (diag_seg true huSeg) (twisted_u0 f u v) (rest_true_eq f u v hT.1)
  have h2 : Seg (twisted f u v) (lift true u :: S.map (lift false)) (lift false v) :=
    seg_redirect (diag_seg false hvSeg) (twisted_u1 f u v) (rest_false_eq f u v huS hS.1)
  have h3 : Seg (twisted f u v) (lift false v :: T.map (lift false)) (lift false u) :=
    seg_redirect (diag_seg false huSeg) (twisted_v0 f u v hne) (rest_false_eq f u v hT.1 hvT)
  have hbig : Cyc (twisted f u v) (distinctBig u v T S) := by
    unfold distinctBig
    change Seg (twisted f u v) ((lift false u :: T.map (lift true)) ++
      (lift true u :: S.map (lift false)) ++ (lift false v :: T.map (lift false))) (lift false u)
    rw [List.append_assoc]
    exact seg_join h1 (seg_join h2 h3)
  have hsmall : Cyc (twisted f u v) (distinctSmall v S) := by
    change Cyc (twisted f u v) ((v::S).map (lift true))
    exact cyc_congr (rest_true_eq f u v huSfull) (cyc_map (lift true) (by intro x hx; rfl) hvC)
  refine ⟨doubledVerts_nodup D.nodup, (distinct_cover u v T S R).trans (doubledCycles_cover D), ?_⟩
  intro l hl
  rcases List.mem_cons.mp hl with rfl | hl
  · exact hbig
  rcases List.mem_cons.mp hl with rfl | hl
  · exact hsmall
  exact rest_cycles (fun q hq => D.cycles q (by simp [hq])) huR hvR l hl

/-- Exact same-base-cycle surgery: one short cycle and one long cycle. -/
theorem same_decomp [DecidableEq α] {f : α → α} {U P Q : List α} {u v : α}
    {R : List (List α)} (D : Decomp f U ((u::(P ++ v::Q))::R)) (hne : u ≠ v) :
    Decomp (twisted f u v) (doubledVerts U)
      (sameSmall v P :: sameBig u v P Q :: doubledCycles R) := by
  have hC : Cyc f (u::(P ++ v::Q)) := D.cycles _ (by simp)
  have hnd := List.nodup_cons.mp (D.member_nodup (l:=u::(P ++ v::Q)) (by simp))
  have huTail : u ∉ P ++ v::Q := hnd.1
  have huP : u ∉ P := fun h => huTail (List.mem_append.mpr (Or.inl h))
  have huQ : u ∉ Q := fun h => huTail (List.mem_append.mpr (Or.inr (by simp [h])))
  have hsep := List.nodup_append.mp hnd.2
  have hvP : v ∉ P := fun h => hsep.2.2 v h v (by simp) rfl
  have hvQ : v ∉ Q := (List.nodup_cons.mp hsep.2.1).1
  have huR := D.head_tail_disjoint (a:=u) (by simp)
  have hvR := D.head_tail_disjoint (a:=v) (by simp)
  have hwhole : Seg f (u::(P ++ v::Q)) u := hC
  have hsplit := (seg_append f (u::P) (v::Q) u).mp hwhole
  have hP : Seg f (u::P) v := hsplit.1
  have hQ : Seg f (v::Q) u := hsplit.2
  have h1 : Seg (twisted f u v) (lift false v :: P.map (lift false)) (lift false v) :=
    seg_redirect (diag_seg false hP) (twisted_v0 f u v hne) (rest_false_eq f u v huP hvP)
  have h2 : Seg (twisted f u v) (lift false u :: (P ++ v::Q).map (lift true)) (lift true u) :=
    seg_redirect (diag_seg true hwhole) (twisted_u0 f u v) (rest_true_eq f u v huTail)
  have h3 : Seg (twisted f u v) (lift true u :: Q.map (lift false)) (lift false u) :=
    seg_redirect (diag_seg false hQ) (twisted_u1 f u v) (rest_false_eq f u v huQ hvQ)
  have hsmall : Cyc (twisted f u v) (sameSmall v P) := h1
  have hbig : Cyc (twisted f u v) (sameBig u v P Q) := seg_join h2 h3
  refine ⟨doubledVerts_nodup D.nodup, (same_cover u v P Q R).trans (doubledCycles_cover D), ?_⟩
  intro l hl
  rcases List.mem_cons.mp hl with rfl | hl
  · exact hsmall
  rcases List.mem_cons.mp hl with rfl | hl
  · exact hbig
  exact rest_cycles (fun q hq => D.cycles q (by simp [hq])) huR hvR l hl


/-- Two unequal exceptional lengths over a doubled background give an odd count. -/
theorem odd_of_unequal (a b : Nat) (L : List Nat) (hne : a ≠ b) :
    ([a,b] ++ L ++ L).count a % 2 = 1 := by
  have h : (b == a) = false := Bool.eq_false_iff.mpr (fun e => hne (Eq.symm (beq_iff_eq.mp e)))
  simp only [List.count_append,List.count_cons,List.count_nil,beq_self_eq_true,ite_true,h]
  simp
  omega

theorem distinct_lengths (u v : α) (T S : List α) :
    (distinctBig u v T S).length ≠ (distinctSmall v S).length := by
  simp [distinctBig,distinctSmall]
  omega

theorem same_lengths (u v : α) (P Q : List α) :
    (sameSmall v P).length ≠ (sameBig u v P Q).length := by
  simp [sameSmall,sameBig]

theorem odd_decomp_of_two {f : α × Bool → α × Bool} {U : List α}
    {L M : List (α × Bool)} {R : List (List α)}
    (D : Decomp f (doubledVerts U) (L::M::doubledCycles R)) (hne : L.length ≠ M.length) :
    ∃ C : List (List (α × Bool)), Decomp f (doubledVerts U) C ∧
      ∃ n : Nat, (C.map List.length).count n % 2 = 1 := by
  refine ⟨L::M::doubledCycles R,D,L.length,?_⟩
  simp only [List.map_cons,doubledCycles_lengths]
  exact odd_of_unequal L.length M.length (R.map List.length) hne

/-- Every diagonal permutation times the selected 3-cycle has an odd
    cycle-length multiplicity. No cycle-surgery hypothesis is assumed. -/
theorem twisted_odd_cycle_count [DecidableEq α] (U : List α) (hU : U.Nodup)
    (hAll : ∀ x : α, x ∈ U) (f : α → α) (hf : Function.Injective f)
    (u v : α) (hne : u ≠ v) :
    ∃ C : List (List (α × Bool)), Decomp (twisted f u v) (doubledVerts U) C ∧
      ∃ n : Nat, (C.map List.length).count n % 2 = 1 := by
  obtain ⟨C,D⟩ := finite_decomp hf U hU (fun x _ => hAll (f x))
  obtain ⟨T,R,DT⟩ := D.take_cycle (hAll u)
  by_cases hv : v ∈ u::T
  · have hvT : v ∈ T := by
      rcases List.mem_cons.mp hv with h | h
      · exact False.elim (hne h.symm)
      · exact h
    obtain ⟨P,Q,e⟩ := List.append_of_mem hvT
    subst T
    exact odd_decomp_of_two (same_decomp DT hne) (same_lengths u v P Q)
  · obtain ⟨S,R',DS⟩ := DT.take_second (hAll v) hv
    exact odd_decomp_of_two (distinct_decomp DS hne) (distinct_lengths u v T S)

/-- A conjugate of a diagonal map cannot equal a twisted diagonal map. -/
theorem twisted_not_conjugate [DecidableEq α] (U : List α) (hU : U.Nodup)
    (hAll : ∀ x : α, x ∈ U) (f g : α → α)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (u v : α) (hne : u ≠ v) (j : α × Bool → α × Bool)
    (hj : Function.Injective j) (hs : Function.Surjective j) :
    ¬ (∀ x, twisted f u v (j x) = j (diag g x)) := by
  intro h
  obtain ⟨C,DC,n,hn⟩ := twisted_odd_cycle_count U hU hAll f hf u v hne
  obtain ⟨G,DG⟩ := finite_decomp hg U hU (fun x _ => hAll (g x))
  have DD := doubled_decomp DG
  have DJ := conjugate_decomp DD (doubledVerts_mem hAll) j hj hs h
  have he := DC.count_unique DJ n
  rw [length_map_map, doubledCycles_lengths, List.count_append] at he
  omega

/-- A permutation with explicitly supplied inverse; no mathlib dependency. -/
structure Bijection (α : Type u) where
  toFun : α → α
  invFun : α → α
  left_inv : ∀ x, invFun (toFun x) = x
  right_inv : ∀ x, toFun (invFun x) = x

theorem Bijection.inj (p : Bijection α) : Function.Injective p.toFun := by
  intro a b h
  exact (p.left_inv a).symm.trans ((congrArg p.invFun h).trans (p.left_inv b))

theorem Bijection.inv_inj (p : Bijection α) : Function.Injective p.invFun := by
  intro a b h
  exact (p.right_inv a).symm.trans ((congrArg p.toFun h).trans (p.right_inv b))

theorem Bijection.surj (p : Bijection α) : Function.Surjective p.toFun := fun x => ⟨p.invFun x,p.right_inv x⟩

theorem Bijection.inv_surj (p : Bijection α) : Function.Surjective p.invFun := fun x => ⟨p.toFun x,p.left_inv x⟩

def Bijection.diagonal (p : Bijection α) : Bijection (α × Bool) where
  toFun := diag p.toFun
  invFun := diag p.invFun
  left_inv := by intro x; rcases x with ⟨a,b⟩; simp [diag,p.left_inv]
  right_inv := by intro x; rcases x with ⟨a,b⟩; simp [diag,p.right_inv]

/-- Literal exclusion of the three-cycle from the original triple product.
    a and b are the two exterior diagonal factors, k the middle diagonal
    factor, h the arbitrary conjugator. The equation is pointwise. -/
theorem three_cycle_not_triple [DecidableEq α] (U : List α) (hU : U.Nodup)
    (hAll : ∀ x : α, x ∈ U) (u v : α) (hne : u ≠ v)
    (h : Bijection (α × Bool)) (a b k : Bijection α) :
    ¬ (∀ x, threeCycle u v x =
      diag a.toFun (h.toFun (diag k.toFun (h.invFun (diag b.toFun x))))) := by
  intro he
  let f : α → α := fun x => b.invFun (a.invFun x)
  let j : α × Bool → α × Bool := fun x => diag b.invFun (h.toFun x)
  have hf : Function.Injective f := fun _ _ e => a.inv_inj (b.inv_inj e)
  have hj : Function.Injective j := fun _ _ e => h.inj (b.diagonal.inv_inj e)
  have hs : Function.Surjective j := by
    intro x
    refine ⟨h.invFun (diag b.toFun x),?_⟩
    change diag b.invFun (h.toFun (h.invFun (diag b.toFun x))) = x
    rw [h.right_inv]
    exact b.diagonal.left_inv x
  apply twisted_not_conjugate U hU hAll f k.toFun hf k.inj u v hne j hj hs
  intro x
  have hb : diag b.toFun (j x) = h.toFun x := b.diagonal.right_inv (h.toFun x)
  have hc := he (j x)
  rw [hb,h.left_inv] at hc
  change diag f (threeCycle u v (j x)) = j (diag k.toFun x)
  rw [hc]
  change diag b.invFun (diag a.invFun (diag a.toFun (h.toFun (diag k.toFun x)))) = _
  have ha := a.diagonal.left_inv (h.toFun (diag k.toFun x))
  change diag a.invFun (diag a.toFun (h.toFun (diag k.toFun x))) = _ at ha
  rw [ha]

/-- Finite transpositions and the standard even-transposition-word definition
    of the alternating group. Distinctness of the two transposed points is
    explicitly required. -/
def swap [DecidableEq α] (a b x : α) : α := if x=a then b else if x=b then a else x

def swapWord [DecidableEq α] : List (α × α) → α → α
  | [], x => x
  | (a,b)::R, x => swap a b (swapWord R x)

def EvenWord [DecidableEq α] (f : α → α) : Prop :=
  ∃ R : List (α × α), R.length % 2 = 0 ∧ (∀ p ∈ R, p.1 ≠ p.2) ∧
    ∀ x, f x = swapWord R x

theorem three_cycle_even [DecidableEq α] (u v : α) (hne : u ≠ v) :
    EvenWord (threeCycle u v) := by
  refine ⟨[(lift false u,lift false v),(lift false u,lift true u)],by simp,?_,?_⟩
  · intro p hp
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hp
    rcases hp with rfl | rfl
    · intro e; exact hne (congrArg Prod.fst e)
    · intro e; have h := congrArg Prod.snd e; contradiction
  · intro x
    have h01 : lift false u ≠ lift true u := by intro e; have h := congrArg Prod.snd e; contradiction
    have h02 : lift false u ≠ lift false v := by intro e; exact hne (congrArg Prod.fst e)
    have h12 : lift true u ≠ lift false v := by intro e; have h := congrArg Prod.snd e; contradiction
    by_cases h0 : x = lift false u
    · subst x; simp [threeCycle,swapWord,swap,h01,h02,h12,Ne.symm h01,Ne.symm h02,Ne.symm h12]
    by_cases h1 : x = lift true u
    · subst x; simp [threeCycle,swapWord,swap,h01,h02,h12,Ne.symm h01,Ne.symm h02,Ne.symm h12]
    by_cases h2 : x = lift false v
    · subst x; simp [threeCycle,swapWord,swap,h01,h02,h12,Ne.symm h01,Ne.symm h02,Ne.symm h12]
    · simp [threeCycle,swapWord,swap,h0,h1,h2]

/-- Exact source statement on Fin m × Bool: no conjugator's triple product
    contains the alternating group. In particular equality is impossible. -/
def TripleImage {α : Type u} (h : Bijection (α × Bool)) (g : α × Bool → α × Bool) : Prop :=
  ∃ a b k : Bijection α, ∀ x, g x =
      diag a.toFun (h.toFun (diag k.toFun (h.invFun (diag b.toFun x))))

theorem helfgott_negative (m : Nat) (hm : 2 ≤ m) (h : Bijection (Fin m × Bool)) :
    ∃ g : Fin m × Bool → Fin m × Bool, EvenWord g ∧ ¬ TripleImage h g := by
  let u : Fin m := ⟨0,by omega⟩
  let v : Fin m := ⟨1,by omega⟩
  have hne : u ≠ v := by intro e; have he := congrArg Fin.val e; contradiction
  refine ⟨threeCycle u v,three_cycle_even u v hne,?_⟩
  intro ht
  obtain ⟨a,b,k,he⟩ := ht
  exact three_cycle_not_triple (List.finRange m) (List.nodup_finRange m)
    (fun x => List.mem_finRange x) u v hne h a b k he

#print axioms finite_decomp
#print axioms Decomp.count_unique
#print axioms distinct_decomp
#print axioms same_decomp
#print axioms twisted_odd_cycle_count
#print axioms twisted_not_conjugate
#print axioms three_cycle_not_triple
#print axioms three_cycle_even
#print axioms helfgott_negative


/-- The selected witness already proves inequality of the two literal sets. -/
theorem helfgott_no_equality (m : Nat) (hm : 2 ≤ m) (h : Bijection (Fin m × Bool)) :
    ¬ (∀ g : Fin m × Bool → Fin m × Bool, TripleImage h g ↔ EvenWord g) := by
  intro he
  obtain ⟨g,hg,hn⟩ := helfgott_negative m hm h
  exact hn ((he g).mpr hg)

/-- Elementary transposition infrastructure, also establishing the other
    containment of the original question. -/
theorem swap_invol [DecidableEq α] (a b x : α) : swap a b (swap a b x) = x := by
  by_cases hab : a=b
  · subst b; by_cases h : x = a <;> simp [swap,h]
  by_cases ha : x=a
  · subst x; simp [swap,hab,Ne.symm hab]
  by_cases hb : x=b
  · subst x; simp [swap,hab,Ne.symm hab]
  · simp [swap,ha,hb]

theorem swap_inj [DecidableEq α] (a b : α) : Function.Injective (swap a b) := by
  intro x y he
  exact (swap_invol a b x).symm.trans ((congrArg (swap a b) he).trans (swap_invol a b y))

theorem swap_mem [DecidableEq α] {a b x : α} {U : List α}
    (ha : a ∈ U) (hb : b ∈ U) (hx : x ∈ U) : swap a b x ∈ U := by
  by_cases h : x=a
  · simp [swap,h,hb]
  by_cases h' : x=b
  · simp only [swap,h',ite_true]; split <;> assumption
  · simp [swap,h,h',hx]

theorem swapWord_fix [DecidableEq α] {R : List (α × α)} {x : α}
    (h : ∀ p ∈ R, x ≠ p.1 ∧ x ≠ p.2) : swapWord R x = x := by
  induction R with
  | nil => rfl
  | cons p R ih =>
    rcases p with ⟨a,b⟩
    have he := h (a,b) (by simp)
    have hr := ih (fun q hq => h q (by simp [hq]))
    simp [swapWord,hr,swap,he.1,he.2]

theorem closed_tail_of_fix {f : α → α} (hf : Function.Injective f) {x : α} {U : List α}
    (hx : x ∉ U) (hfix : f x = x) (hc : ∀ y ∈ x::U, f y ∈ x::U) :
    ∀ y ∈ U, f y ∈ U := by
  intro y hy
  have h := hc y (by simp [hy])
  rcases List.mem_cons.mp h with he | he
  · exact False.elim (hx ((hf (he.trans hfix.symm)) ▸ hy))
  · exact he

/-- Every permutation of a finite set is a product of distinct-point swaps.
    Only injectivity and closure on the supplied finite set are required. -/
theorem finite_swap_word [DecidableEq α] (U : List α) (hU : U.Nodup)
    (f : α → α) (hf : Function.Injective f) (hc : ∀ x ∈ U, f x ∈ U) :
    ∃ R : List (α × α), (∀ p ∈ R, p.1 ∈ U ∧ p.2 ∈ U ∧ p.1 ≠ p.2) ∧
      ∀ x ∈ U, f x = swapWord R x := by
  induction U generalizing f with
  | nil => exact ⟨[],by simp,by simp⟩
  | cons x U ih =>
    obtain ⟨hx,hnd⟩ := List.nodup_cons.mp hU
    by_cases hfix : f x = x
    · obtain ⟨R,hR,he⟩ := ih hnd f hf (closed_tail_of_fix hf hx hfix hc)
      refine ⟨R,?_,?_⟩
      · intro p hp
        obtain ⟨ha,hb,hn⟩ := hR p hp
        exact ⟨by simp [ha],by simp [hb],hn⟩
      · intro y hy
        rcases List.mem_cons.mp hy with rfl | hy
        · rw [hfix]
          symm
          exact swapWord_fix (fun p hp => ⟨fun h => hx (h ▸ (hR p hp).1),fun h => hx (h ▸ (hR p hp).2.1)⟩)
        · exact he y hy
    · let y := f x
      let g : α → α := fun z => swap x y (f z)
      have hg : Function.Injective g := fun _ _ e => hf (swap_inj x y e)
      have hy : y ∈ x::U := hc x (by simp)
      have hxy : x ≠ y := Ne.symm hfix
      have hgfix : g x = x := by simp [g,y,swap,hfix]
      have hgc : ∀ z ∈ x::U, g z ∈ x::U := by
        intro z hz
        exact swap_mem (by simp) hy (hc z hz)
      obtain ⟨R,hR,he⟩ := ih hnd g hg (closed_tail_of_fix hg hx hgfix hgc)
      refine ⟨(x,y)::R,?_,?_⟩
      · intro p hp
        rcases List.mem_cons.mp hp with rfl | hp
        · exact ⟨by simp,hy,hxy⟩
        · obtain ⟨ha,hb,hn⟩ := hR p hp
          exact ⟨by simp [ha],by simp [hb],hn⟩
      · intro z hz
        have he' : g z = swapWord R z := by
          rcases List.mem_cons.mp hz with rfl | hz
          · rw [hgfix]
            symm
            exact swapWord_fix (fun p hp => ⟨fun h => hx (h ▸ (hR p hp).1),fun h => hx (h ▸ (hR p hp).2.1)⟩)
          · exact he z hz
        change f z = swap x y (swapWord R z)
        rw [← he']
        exact (swap_invol x y (f z)).symm

theorem lift_swap [DecidableEq α] (a b x : α) (e : Bool) :
    swap (lift false a) (lift false b) (swap (lift true a) (lift true b) (lift e x)) =
      lift e (swap a b x) := by
  by_cases hab : a=b
  · subst b
    cases e <;> by_cases ha : x=a <;> simp [swap,lift,ha]
  · by_cases ha : x=a
    · subst x; cases e <;> simp [swap,lift,hab,Ne.symm hab]
    · by_cases hb : x=b
      · subst x; cases e <;> simp [swap,lift,hab,Ne.symm hab]
      · cases e <;> simp [swap,lift,ha,hb]

def dupWord : List (α × α) → List ((α × Bool) × (α × Bool))
  | [] => []
  | (a,b)::R => (lift false a,lift false b)::(lift true a,lift true b)::dupWord R

theorem dupWord_length (R : List (α × α)) : (dupWord R).length = 2*R.length := by
  induction R with
  | nil => rfl
  | cons p R ih => rcases p with ⟨a,b⟩; simp [dupWord,ih]; omega

theorem dupWord_distinct {R : List (α × α)} (h : ∀ p ∈ R, p.1 ≠ p.2) :
    ∀ p ∈ dupWord R, p.1 ≠ p.2 := by
  induction R with
  | nil => simp [dupWord]
  | cons p R ih =>
    rcases p with ⟨a,b⟩
    intro q hq
    have hab := h (a,b) (by simp)
    simp only [dupWord,List.mem_cons] at hq
    rcases hq with rfl | rfl | hq
    · intro he; exact hab (congrArg Prod.fst he)
    · intro he; exact hab (congrArg Prod.fst he)
    · exact ih (fun p hp => h p (by simp [hp])) q hq

theorem dupWord_action [DecidableEq α] (R : List (α × α)) (x : α × Bool) :
    swapWord (dupWord R) x = diag (swapWord R) x := by
  induction R with
  | nil => rcases x with ⟨a,b⟩; rfl
  | cons p R ih =>
    rcases p with ⟨a,b⟩
    simp only [dupWord,swapWord,ih]
    exact lift_swap a b (swapWord R x.1) x.2

theorem diag_even [DecidableEq α] (U : List α) (hU : U.Nodup) (hAll : ∀ x : α, x ∈ U)
    (f : α → α) (hf : Function.Injective f) : EvenWord (diag f) := by
  obtain ⟨R,hR,he⟩ := finite_swap_word U hU f hf (fun x _ => hAll (f x))
  refine ⟨dupWord R,?_,dupWord_distinct (fun p hp => (hR p hp).2.2),?_⟩
  · rw [dupWord_length]; omega
  · intro x
    rw [dupWord_action]
    simp [diag,he x.1 (hAll x.1)]

theorem swapWord_append [DecidableEq α] (R S : List (α × α)) (x : α) :
    swapWord (R++S) x = swapWord R (swapWord S x) := by
  induction R with
  | nil => rfl
  | cons p R ih => rcases p with ⟨a,b⟩; simp [swapWord,ih]

theorem even_comp [DecidableEq α] {f g : α → α} (hf : EvenWord f) (hg : EvenWord g) :
    EvenWord (fun x => f (g x)) := by
  obtain ⟨R,hR,dR,eR⟩ := hf
  obtain ⟨S,hS,dS,eS⟩ := hg
  refine ⟨R++S,?_,?_,?_⟩
  · simp only [List.length_append]; omega
  · intro p hp
    exact (List.mem_append.mp hp).elim (dR p) (dS p)
  · intro x; rw [swapWord_append,← eS,← eR]

theorem swap_conjugate [DecidableEq α] (h : Bijection α) (a b x : α) :
    swap (h.toFun a) (h.toFun b) (h.toFun x) = h.toFun (swap a b x) := by
  unfold swap
  by_cases ha : x=a
  · rw [if_pos (congrArg h.toFun ha),if_pos ha]
  · rw [if_neg (fun e => ha (h.inj e)),if_neg ha]
    by_cases hb : x=b
    · rw [if_pos (congrArg h.toFun hb),if_pos hb]
    · rw [if_neg (fun e => hb (h.inj e)),if_neg hb]

def conjugateWord (h : Bijection α) (R : List (α × α)) : List (α × α) :=
  R.map (fun p => (h.toFun p.1,h.toFun p.2))

theorem conjugateWord_action [DecidableEq α] (h : Bijection α) (R : List (α × α)) (x : α) :
    swapWord (conjugateWord h R) (h.toFun x) = h.toFun (swapWord R x) := by
  induction R with
  | nil => rfl
  | cons p R ih =>
    rcases p with ⟨a,b⟩
    simp only [conjugateWord,List.map_cons,swapWord] at *
    rw [ih,swap_conjugate]

theorem even_conjugate [DecidableEq α] (h : Bijection α) {f : α → α} (hf : EvenWord f) :
    EvenWord (fun x => h.toFun (f (h.invFun x))) := by
  obtain ⟨R,hR,dR,eR⟩ := hf
  refine ⟨conjugateWord h R,by simpa [conjugateWord] using hR,?_,?_⟩
  · intro p hp
    obtain ⟨q,hq,e⟩ := List.mem_map.mp hp
    subst p
    exact fun he => dR q hq (h.inj he)
  · intro x
    change h.toFun (f (h.invFun x)) = _
    rw [eR]
    have he := conjugateWord_action h R (h.invFun x)
    rw [h.right_inv] at he
    exact he.symm

/-- Every member of the triple product is even, for all m. -/
theorem triple_subset_alt (m : Nat) (h : Bijection (Fin m × Bool)) {g : Fin m × Bool → Fin m × Bool}
    (ht : TripleImage h g) : EvenWord g := by
  obtain ⟨a,b,k,he⟩ := ht
  have ha := diag_even (List.finRange m) (List.nodup_finRange m) List.mem_finRange a.toFun a.inj
  have hb := diag_even (List.finRange m) (List.nodup_finRange m) List.mem_finRange b.toFun b.inj
  have hk := diag_even (List.finRange m) (List.nodup_finRange m) List.mem_finRange k.toFun k.inj
  have hconj := even_conjugate h hk
  have heven := even_comp ha (even_comp hconj hb)
  have hg : g = fun x => diag a.toFun (h.toFun (diag k.toFun (h.invFun (diag b.toFun x)))) := funext he
  rw [hg]
  exact heven

/-- Both containments for the literal nontrivial source statement. -/
theorem helfgott_proper_subset (m : Nat) (hm : 2 ≤ m) (h : Bijection (Fin m × Bool)) :
    (∀ g, TripleImage h g → EvenWord g) ∧ (∃ g, EvenWord g ∧ ¬ TripleImage h g) :=
  ⟨fun _ hg => triple_subset_alt m h hg,helfgott_negative m hm h⟩

#print axioms finite_swap_word
#print axioms diag_even
#print axioms even_conjugate
#print axioms triple_subset_alt
#print axioms helfgott_proper_subset


/-- The degenerate m=1 case of the original question. -/
theorem fin_one_eq (a b : Fin 1) : a=b := by
  apply Fin.eq_of_val_eq
  have ha := a.isLt
  have hb := b.isLt
  omega

def Bijection.identity (α : Type u) : Bijection α := ⟨id,id,fun _ => rfl,fun _ => rfl⟩

theorem diag_fin_one_id (f : Fin 1 → Fin 1) (x : Fin 1 × Bool) : diag f x = x := by
  rcases x with ⟨a,b⟩
  exact congrArg (fun z => (z,b)) (fin_one_eq (f a) a)

theorem triple_fin_one (h : Bijection (Fin 1 × Bool)) (g : Fin 1 × Bool → Fin 1 × Bool) :
    TripleImage h g ↔ ∀ x, g x=x := by
  constructor
  · intro ht x
    obtain ⟨a,b,k,he⟩ := ht
    rw [he x,diag_fin_one_id,diag_fin_one_id,diag_fin_one_id,h.right_inv]
  · intro he
    refine ⟨Bijection.identity _,Bijection.identity _,Bijection.identity _,?_⟩
    intro x
    rw [he x,diag_fin_one_id,diag_fin_one_id,diag_fin_one_id,h.right_inv]

def flipOne (x : Fin 1 × Bool) : Fin 1 × Bool := (x.1,!x.2)

theorem flipOne_invol (x : Fin 1 × Bool) : flipOne (flipOne x)=x := by
  rcases x with ⟨a,b⟩; cases b <;> rfl

theorem swap_fin_one (a b x : Fin 1 × Bool) (hne : a≠b) : swap a b x = flipOne x := by
  rcases a with ⟨a,ae⟩
  rcases b with ⟨b,be⟩
  rcases x with ⟨x,xe⟩
  have hba := fin_one_eq b a
  have hxa := fin_one_eq x a
  subst b; subst x
  cases ae <;> cases be <;> cases xe <;> simp [swap,flipOne] at *

theorem swapWord_fin_one (R : List ((Fin 1 × Bool) × (Fin 1 × Bool)))
    (hr : ∀ p ∈ R, p.1 ≠ p.2) (x : Fin 1 × Bool) :
    swapWord R x = if R.length%2=0 then x else flipOne x := by
  induction R with
  | nil => simp [swapWord]
  | cons p R ih =>
    rcases p with ⟨a,b⟩
    have he := hr (a,b) (by simp)
    have htail := ih (fun q hq => hr q (by simp [hq]))
    simp only [swapWord,List.length_cons]
    rw [swap_fin_one a b _ he,htail]
    by_cases h : R.length%2=0
    · have h' : (R.length+1)%2≠0 := by omega
      simp [h,h']
    · have h' : (R.length+1)%2=0 := by omega
      simp [h,h',flipOne_invol]

theorem even_fin_one (g : Fin 1 × Bool → Fin 1 × Bool) : EvenWord g ↔ ∀ x, g x=x := by
  constructor
  · intro he x
    obtain ⟨R,hR,dR,eR⟩ := he
    rw [eR,swapWord_fin_one R dR,hR,if_pos rfl]
  · intro he
    exact ⟨[],by simp,by simp,fun x => he x⟩

theorem helfgott_trivial (h : Bijection (Fin 1 × Bool)) :
    ∀ g, TripleImage h g ↔ EvenWord g := by
  intro g
  rw [triple_fin_one,even_fin_one]

#print axioms helfgott_trivial

end DiagonalFull108
