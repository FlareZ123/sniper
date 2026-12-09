import Std

/-! Literal high-grade positive-support column presentation. Every column
below has no maximal deficit, so omitted zero-deficit vertices cannot
qualify as endpoints. Missing edges have row value zero; no graph
completeness hypothesis is used. -/
namespace HighSupportAgent24
open Lean.Grind
open Lean.Grind.AddCommMonoid Lean.Grind.AddCommGroup

variable {V M : Type} [IntModule M]
abbrev Lab (V : Type) := V × Nat
abbrev RowVal (V M : Type) := V → V → List (Lab V) → M

def total (s : List (Lab V)) : Nat := (s.map Prod.snd).sum

-- All unordered pairs are visited once. pre stores vertices skipped so far;
-- its concatenation with the remaining suffix is precisely the outside tuple.
def fromPairs (D : Nat) (R : RowVal V M) (pre : List (Lab V)) (x : Lab V) : List (Lab V) → M
  | [] => 0
  | y :: ys => (if D+1 ≤ x.2+y.2 then R x.1 y.1 (pre ++ ys) else 0) +
                fromPairs D R (pre ++ [y]) x ys

def colAux (D : Nat) (R : RowVal V M) (pre : List (Lab V)) : List (Lab V) → M
  | [] => 0
  | x :: xs => fromPairs D R pre x xs + colAux D R (pre ++ [x]) xs

def column (D : Nat) (R : RowVal V M) (s : List (Lab V)) : M := colAux D R [] s

-- Precisely the original d0 relation in complementary deficits for a column
-- supported on the given positive vertices, with no deficit equal to D+1.
def ColumnRelations (D : Nat) (R : RowVal V M) : Prop :=
  ∀ s, (s.map Prod.fst).Nodup → (∀ x ∈ s, 1 ≤ x.2 ∧ x.2 ≤ D) →
       total s = 2*D+1 → column D R s = 0

theorem from_zero (D : Nat) (R : RowVal V M) (pre : List (Lab V)) (x : Lab V)
    (s : List (Lab V)) (h : ∀ y ∈ s, x.2+y.2 ≤ D) : fromPairs D R pre x s = 0 := by
  induction s generalizing pre with
  | nil => rfl
  | cons y ys ih =>
    have hy := h y (by simp)
    have hn : ¬ D+1 ≤ x.2+y.2 := by omega
    have ht : ∀ z ∈ ys, x.2+z.2≤D := fun z hz => h z (by simp [hz])
    simp [fromPairs, hn, ih _ ht, add_zero]

theorem col_zero (D : Nat) (R : RowVal V M) (pre s : List (Lab V))
    (h : ∀ x ∈ s, ∀ y ∈ s, x.2+y.2 ≤ D) : colAux D R pre s = 0 := by
  induction s generalizing pre with
  | nil => rfl
  | cons x xs ih =>
    have h1 : ∀ y ∈ xs, x.2+y.2≤D := fun y hy => h x (by simp) y (by simp [hy])
    have h2 : ∀ u ∈ xs, ∀ v ∈ xs, u.2+v.2≤D := fun u hu v hv => h u (by simp [hu]) v (by simp [hv])
    simp [colAux, from_zero D R pre x xs h1, ih _ h2, add_zero]

theorem column_two (D : Nat) (R : RowVal V M) (x y : Lab V) (s : List (Lab V))
    (hx : ∀ z ∈ s, x.2+z.2≤D) (hy : ∀ z ∈ s, y.2+z.2≤D)
    (hs : ∀ u ∈ s, ∀ v ∈ s, u.2+v.2≤D) :
    column D R (x::y::s) = (if D+1≤x.2+y.2 then R x.1 y.1 s else 0) := by
  simp [column,colAux,fromPairs,from_zero D R [y] x s hx,
    from_zero D R [x] y s hy,col_zero D R [x,y] s hs,add_zero]

theorem column_three (D : Nat) (R : RowVal V M) (x y z : Lab V) (s : List (Lab V))
    (hx : ∀ t ∈ s, x.2+t.2≤D) (hy : ∀ t ∈ s, y.2+t.2≤D) (hz : ∀ t ∈ s, z.2+t.2≤D)
    (hs : ∀ u ∈ s, ∀ v ∈ s, u.2+v.2≤D) :
    column D R (x::y::z::s) =
       (if D+1≤x.2+y.2 then R x.1 y.1 (z::s) else 0) +
       (if D+1≤x.2+z.2 then R x.1 z.1 (y::s) else 0) +
       (if D+1≤y.2+z.2 then R y.1 z.1 (x::s) else 0) := by
  simp [column,colAux,fromPairs,from_zero D R [y,z] x s hx,
    from_zero D R [x,z] y s hy,from_zero D R [x,y] z s hz,
    col_zero D R [x,y,z] s hs,add_zero]

@[simp] theorem total_cons (x : Lab V) (s : List (Lab V)) : total (x::s)=x.2+total s := by
  simp [total]

theorem total_ge_member {s : List (Lab V)} {x : Lab V} (hx : x∈s) : x.2≤total s := by
  induction s with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with he|he
    · subst x; simp [total_cons]
    · have h := ih he; simp only [total_cons]; omega

-- Nondominant outside tuples are killed by a unique-qualifying-edge column.
theorem nondominant_zero (D : Nat) (R : RowVal V M) (hr : ColumnRelations D R)
    (i j : V) (s : List (Lab V)) (nodup : (i::j::s.map Prod.fst).Nodup)
    (pos : ∀ x∈s, 1≤x.2) (cap : total s≤D) (m : Nat)
    (bound : ∀ x∈s, x.2≤m) (nondom : 2*m<total s) : R i j s=0 := by
  let p:=D-m
  let q:=D+1+m-total s
  have hp : 1≤p ∧ p≤D := by dsimp [p]; omega
  have hq : 1≤q ∧ q≤D-m := by dsimp [q]; omega
  have hpq : D+1≤p+q := by dsimp [p,q]; omega
  have hx : ∀ x∈s, p+x.2≤D := by intro x hx; have := bound x hx; dsimp [p]; omega
  have hy : ∀ x∈s, q+x.2≤D := by intro x hx; have := bound x hx; omega
  have hs : ∀ x∈s, ∀ y∈s, x.2+y.2≤D := by intro x hx y hy; have := bound x hx; have := bound y hy; omega
  have hsum : total ((i,p)::(j,q)::s)=2*D+1 := by simp only [total_cons]; dsimp [p,q]; omega
  have hn : (((i,p)::(j,q)::s).map Prod.fst).Nodup := by simpa using nodup
  have hpos : ∀ x∈((i,p)::(j,q)::s), 1≤x.2 ∧ x.2≤D := by
    intro x hx'; simp only [List.mem_cons] at hx'; rcases hx' with h|h|h
    · subst x; exact hp
    · subst x; exact ⟨hq.1,by omega⟩
    · exact ⟨pos x h,by have := total_ge_member h; omega⟩
  have hh := hr _ hn hpos hsum
  rw [column_two D R (i,p) (j,q) s hx hy hs] at hh
  simp [hpq] at hh
  exact hh

-- Three sequences with the literal triangle-column equations. Vanishing
-- boundary rows and one strict two-edge star imply every strict row zero.
theorem strict_sequences_zero (L : Nat) (X Y Z : Nat→M)
    (hx : X 0=0) (hy : Y 0=0) (hz : Z 0=0)
    (tri : ∀ a b c, a+b+c=L → X a+Y b+Z c=0)
    (star : 0<L → Y L+Z 1=0) :
    ∀ c≤L, X c=0 ∧ Y c=0 ∧ Z c=0 := by
  have eqxy : ∀ t≤L, X t=Y t := by
    intro t ht
    have a := tri t 0 (L-t) (by omega)
    have b := tri 0 t (L-t) (by omega)
    rw [hy,add_zero] at a; rw [hx,zero_add] at b
    grind
  have eqxz : ∀ t≤L, X t=Z t := by
    intro t ht
    have a := tri t (L-t) 0 (by omega)
    have b := tri 0 (L-t) t (by omega)
    rw [hz,add_zero] at a; rw [hx,zero_add] at b
    grind
  have hYL : Y L=0 := by
    have h:=tri 0 L 0 (by omega)
    simpa [hx,hz,zero_add,add_zero] using h
  intro c hc
  by_cases hL : L=0
  · have hc' : c=0 := by omega
    subst c; exact ⟨hx,hy,hz⟩
  have hZ1 : Z 1=0 := by have h:=star (by omega); simpa [hYL,zero_add] using h
  have hY1 : Y 1=0 := (eqxy 1 (by omega)).symm.trans ((eqxz 1 (by omega)).trans hZ1)
  have hXall : ∀ t≤L, X t=0 := by
    intro t ht
    induction t with
    | zero => exact hx
    | succ t ih =>
      have a:=tri (t+1) 0 (L-(t+1)) (by omega)
      have b:=tri t 1 (L-(t+1)) (by omega)
      rw [hy,add_zero] at a; rw [hY1,add_zero] at b
      have heq : X (t+1)=X t := by grind
      exact heq.trans (ih (by omega))
  exact ⟨hXall c hc,(eqxy c hc).symm.trans (hXall c hc), (eqxz c hc).symm.trans (hXall c hc)⟩

-- A convenient exact specialization of the original column relation.
theorem triple_column (D : Nat) (R : RowVal V M) (hr : ColumnRelations D R)
    (i j k : V) (s : List (Lab V)) (hn : (i::j::k::s.map Prod.fst).Nodup)
    (pos : ∀ t∈s, 1≤t.2) (cap : total s≤D)
    (a b c : Nat) (ha : 1≤a ∧ a≤D) (hb : 1≤b ∧ b≤D) (hc : 1≤c ∧ c≤D)
    (hsum : a+b+c+total s=2*D+1)
    (h1 : ∀ t∈s, a+t.2≤D) (h2 : ∀ t∈s, b+t.2≤D) (h3 : ∀ t∈s, c+t.2≤D)
    (h4 : ∀ u∈s, ∀ v∈s, u.2+v.2≤D) :
    (if D+1≤a+b then R i j ((k,c)::s) else 0) +
    (if D+1≤a+c then R i k ((j,b)::s) else 0) +
    (if D+1≤b+c then R j k ((i,a)::s) else 0) = 0 := by
  have hn' : (((i,a)::(j,b)::(k,c)::s).map Prod.fst).Nodup := by simpa using hn
  have hpos : ∀ t∈((i,a)::(j,b)::(k,c)::s), 1≤t.2 ∧ t.2≤D := by
    intro t ht; simp only [List.mem_cons] at ht
    rcases ht with h|h|h|h
    · subst t; exact ha
    · subst t; exact hb
    · subst t; exact hc
    · exact ⟨pos t h,by have := total_ge_member h; omega⟩
  have hs : total ((i,a)::(j,b)::(k,c)::s)=2*D+1 := by
    simp only [total_cons]; simp_all; omega
  have he := hr _ hn' hpos hs
  rw [column_three D R (i,a) (j,b) (k,c) s h1 h2 h3 h4] at he
  exact he

-- The new high-support kill: there is a threshold h strictly between every
-- small outside deficit and their sum. The two qualifying star edges give
-- the boundary row plus a nondominant row, the latter already zero.
theorem boundary_zero (D : Nat) (R : RowVal V M) (hr : ColumnRelations D R)
    (i j k : V) (s : List (Lab V)) (hn : (i::j::k::s.map Prod.fst).Nodup)
    (pos : ∀ t∈s, 1≤t.2) (h : Nat) (hpos : 1≤h)
    (hsmall : ∀ t∈s, t.2<h) (hgap : h<total s) (hcap : 2*total s≤D) :
    R i j ((k,D-total s)::s)=0 := by
  let q := total s
  let a := D+1-h
  let b := h
  let c := D-q
  have ha : 1≤a ∧ a≤D := by dsimp [a,q] at *; omega
  have hb : 1≤b ∧ b≤D := by dsimp [b,q] at *; omega
  have hc : 1≤c ∧ c≤D := by dsimp [c,q] at *; omega
  have hsum : a+b+c+total s=2*D+1 := by dsimp [a,b,c,q] at *; omega
  have h1 : ∀ t∈s, a+t.2≤D := by intro t ht; have := hsmall t ht; dsimp [a]; omega
  have h2 : ∀ t∈s, b+t.2≤D := by intro t ht; have := hsmall t ht; dsimp [b]; omega
  have h3 : ∀ t∈s, c+t.2≤D := by intro t ht; have := hsmall t ht; dsimp [c,q]; omega
  have h4 : ∀ u∈s, ∀ v∈s, u.2+v.2≤D := by intro u hu v hv; have := hsmall u hu; have := hsmall v hv; omega
  have he := triple_column D R hr i j k s hn pos (by omega) a b c ha hb hc hsum h1 h2 h3 h4
  have hab : D+1≤a+b := by dsimp [a,b]; omega
  have hac : D+1≤a+c := by dsimp [a,c,q]; omega
  have hbc : ¬ D+1≤b+c := by dsimp [b,c,q]; omega
  simp [hab,hac,hbc,add_zero] at he
  have hnod : (i::k::j::s.map Prod.fst).Nodup := (List.Perm.cons i (List.Perm.swap k j _)).nodup hn
  have hz : R i k ((j,h)::s)=0 := by
    apply nondominant_zero D R hr i k ((j,h)::s) (by simpa using hnod) _ _ h _ _
    · intro t ht; rcases List.mem_cons.mp ht with he|he
      · subst t; exact hpos
      · exact pos t he
    · simp only [total_cons]; omega
    · intro t ht; rcases List.mem_cons.mp ht with he|he
      · subst t; exact Nat.le_refl h
      · have := hsmall t he; omega
    · simp only [total_cons]; omega
  simpa [a,b,c,q,hz,add_zero] using he

-- A strict triangle relation and a two-edge star for the same fixed small
-- list. All inequalities are checked against the literal pair threshold.
theorem strict_triangle (D : Nat) (R : RowVal V M) (hr : ColumnRelations D R)
    (i j k : V) (s : List (Lab V)) (hn : (i::j::k::s.map Prod.fst).Nodup)
    (pos : ∀ t∈s, 1≤t.2) (q : Nat) (hq : q=total s) (hq2 : 2≤q)
    (small : ∀ t∈s, t.2<q) (hcap : 2*q+1≤D)
    (x y z : Nat) (hs : x+y+z=D-1-2*q) :
    R j k ((i,D-q-x)::s) + R i k ((j,D-q-y)::s) + R i j ((k,D-q-z)::s)=0 := by
  let a:=D-q-x; let b:=D-q-y; let c:=D-q-z
  have ha : q+1≤a ∧ a≤D-q := by dsimp [a]; omega
  have hb : q+1≤b ∧ b≤D-q := by dsimp [b]; omega
  have hc : q+1≤c ∧ c≤D-q := by dsimp [c]; omega
  have hsum : a+b+c+total s=2*D+1 := by dsimp [a,b,c]; omega
  have h1 : ∀ t∈s, a+t.2≤D := by intro t ht; have := small t ht; omega
  have h2 : ∀ t∈s, b+t.2≤D := by intro t ht; have := small t ht; omega
  have h3 : ∀ t∈s, c+t.2≤D := by intro t ht; have := small t ht; omega
  have h4 : ∀ u∈s, ∀ v∈s, u.2+v.2≤D := by intro u hu v hv; have := small u hu; have := small v hv; omega
  have he := triple_column D R hr i j k s hn pos (by omega) a b c (by omega) (by omega) (by omega) hsum h1 h2 h3 h4
  have hab : D+1≤a+b := by omega
  have hac : D+1≤a+c := by omega
  have hbc : D+1≤b+c := by omega
  simp [hab,hac,hbc] at he
  change R j k ((i,a)::s) + R i k ((j,b)::s) + R i j ((k,c)::s)=0
  grind

theorem two_edge_star (D : Nat) (R : RowVal V M) (hr : ColumnRelations D R)
    (i j k : V) (s : List (Lab V)) (hn : (i::j::k::s.map Prod.fst).Nodup)
    (pos : ∀ t∈s, 1≤t.2) (q : Nat) (hq : q=total s) (hq2 : 2≤q)
    (small : ∀ t∈s, t.2<q) (u v : Nat) (hu : q≤u) (hv : q≤v) (hs : u+v=D) :
    R i j ((k,v)::s) + R i k ((j,u)::s)=0 := by
  let a := D+1-q
  have ha : 1≤a ∧ a≤D := by dsimp [a]; omega
  have hsum : a+u+v+total s=2*D+1 := by dsimp [a]; omega
  have h1 : ∀ t∈s, a+t.2≤D := by intro t ht; have := small t ht; dsimp [a]; omega
  have h2 : ∀ t∈s, u+t.2≤D := by intro t ht; have := small t ht; omega
  have h3 : ∀ t∈s, v+t.2≤D := by intro t ht; have := small t ht; omega
  have h4 : ∀ t∈s, ∀ w∈s, t.2+w.2≤D := by intro t ht w hw; have := small t ht; have := small w hw; omega
  have he := triple_column D R hr i j k s hn pos (by omega) a u v ha (by omega) (by omega) hsum h1 h2 h3 h4
  have hab : D+1≤a+u := by dsimp [a]; omega
  have hac : D+1≤a+v := by dsimp [a]; omega
  have hbc : ¬ D+1≤u+v := by omega
  simpa [hab,hac,hbc,add_zero] using he

-- All dominant rows vanish if a gap h exists. This directly covers support
-- >=6, and the five-support case with both small exponents >=2.
theorem dominant_gap_zero (D : Nat) (R : RowVal V M) (hr : ColumnRelations D R)
    (i j k : V) (s : List (Lab V)) (hn : (i::j::k::s.map Prod.fst).Nodup)
    (pos : ∀ t∈s, 1≤t.2) (h : Nat) (hpos : 1≤h)
    (hsmall : ∀ t∈s, t.2<h) (hgap : h<total s) (a : Nat)
    (hdom : total s≤a) (hcap : a+total s≤D) : R i j ((k,a)::s)=0 := by
  let q:=total s
  have h2q : 2*total s≤D := by omega
  have hB := boundary_zero D R hr i j k s hn pos h hpos hsmall hgap h2q
  by_cases heq : a=D-total s
  · rwa [heq]
  have hn1 : (i::k::j::s.map Prod.fst).Nodup := (List.Perm.cons i (List.Perm.swap k j _)).nodup hn
  have hn2 : (j::k::i::s.map Prod.fst).Nodup := ((List.Perm.swap j i _).trans (List.Perm.cons j (List.Perm.swap k i _))).nodup hn
  have hB1 := boundary_zero D R hr i k j s hn1 pos h hpos hsmall hgap h2q
  have hB2 := boundary_zero D R hr j k i s hn2 pos h hpos hsmall hgap h2q
  have hq2 : 2≤q := by dsimp [q]; omega
  have hsmall' : ∀ t∈s, t.2<q := by intro t ht; have := hsmall t ht; dsimp [q]; omega
  by_cases heqa : a=q
  · have hs := two_edge_star D R hr i j k s hn pos q rfl hq2 hsmall' (D-q) q (by dsimp [q]; omega) (by omega) (by dsimp [q]; omega)
    have hb' : R i k ((j,D-q)::s)=0 := hB1
    rw [hb',add_zero] at hs
    simpa [heqa] using hs
  have hd : 2*q+1≤D := by dsimp [q] at *; omega
  let L:=D-1-2*q
  let X:=fun t : Nat => R j k ((i,D-q-t)::s)
  let Y:=fun t : Nat => R i k ((j,D-q-t)::s)
  let Z:=fun t : Nat => R i j ((k,D-q-t)::s)
  have hx : X 0=0 := by simpa [X,q] using hB2
  have hy : Y 0=0 := by simpa [Y,q] using hB1
  have hz : Z 0=0 := by simpa [Z,q] using hB
  have tri : ∀ x y z, x+y+z=L → X x+Y y+Z z=0 := by
    intro x y z ht; exact strict_triangle D R hr i j k s hn pos q rfl hq2 hsmall' hd x y z ht
  have star : 0<L → Y L+Z 1=0 := by
    intro hL
    have hL' : 0<D-1-2*q := hL
    have hh := two_edge_star D R hr i j k s hn pos q rfl hq2 hsmall' (q+1) (D-q-1) (by omega) (by omega) (by omega)
    have he : D-q-L=q+1 := by dsimp [L]; omega
    change R i k ((j,D-q-L)::s) + R i j ((k,D-q-1)::s)=0
    rw [he,add_comm]; exact hh
  have ht : D-q-a≤L := by dsimp [q,L] at *; omega
  have hzero := (strict_sequences_zero L X Y Z hx hy hz tri star (D-q-a) ht).2.2
  have he : D-q-(D-q-a)=a := by dsimp [q] at *; omega
  simpa [Z,he] using hzero


theorem total_perm {s t : List (Lab V)} (hp : s.Perm t) : total s=total t := by
  induction hp with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap _ _ _ => simp only [total_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem length_le_total (s : List (Lab V)) (pos : ∀ t∈s, 1≤t.2) : s.length≤total s := by
  induction s with
  | nil => simp [total]
  | cons t ts ih =>
    have ht := pos t (by simp)
    have hs := ih (fun u hu => pos u (by simp [hu]))
    simp only [total_cons,List.length_cons]; omega

theorem max_member (s : List (Lab V)) (hn : s ≠ []) : ∃ t∈s, ∀ u∈s, u.2≤t.2 := by
  cases h : (s.map Prod.snd).max? with
  | none =>
    have he := List.max?_eq_none_iff.mp h
    simp at he
    exact (hn he).elim
  | some m =>
    obtain ⟨hm,hmax⟩ := List.max?_eq_some_iff.mp h
    obtain ⟨t,ht,he⟩ := List.mem_map.mp hm
    exact ⟨t,ht,fun u hu => by rw [he]; exact hmax _ (List.mem_map.mpr ⟨u,hu,rfl⟩)⟩

-- If there are at least three positive small exponents, the successor of
-- the largest small exponent is strictly below their total.
theorem small_gap (s : List (Lab V)) (pos : ∀ t∈s, 1≤t.2) (hlen : 3≤s.length) :
    ∃ h : Nat, 1≤h ∧ (∀ t∈s, t.2<h) ∧ h<total s := by
  classical
  have hn : s≠[] := by intro he; simp [he] at hlen
  obtain ⟨t,ht,hmax⟩ := max_member s hn
  let rest := s.erase t
  have hp : s.Perm (t::rest) := List.perm_cons_erase ht
  have htpos : ∀ u∈rest, 1≤u.2 := fun u hu => pos u (hp.mem_iff.mpr (by simp [hu]))
  have hlen' := hp.length_eq
  have hsum := total_perm hp
  simp only [List.length_cons,total_cons] at hlen' hsum
  have hrest := length_le_total rest htpos
  exact ⟨t.2+1,by omega,fun u hu => by have := hmax u hu; omega,by omega⟩

/-- The literal original no-maximal-deficit column relations alone force
    every generator with >=4 positive outside deficits to vanish. -/
theorem support_ge_six_zero (D : Nat) (R : RowVal V M) (hr : ColumnRelations D R)
    (perm : ∀ i j {s t : List (Lab V)}, s.Perm t → R i j s=R i j t)
    (i j : V) (s : List (Lab V)) (nodup : (i::j::s.map Prod.fst).Nodup)
    (pos : ∀ t∈s, 1≤t.2) (cap : total s≤D) (hlen : 4≤s.length) : R i j s=0 := by
  classical
  have hn : s≠[] := by intro he; simp [he] at hlen
  obtain ⟨t,ht,hmax⟩ := max_member s hn
  by_cases h : 2*t.2<total s
  · exact nondominant_zero D R hr i j s nodup pos cap t.2 hmax h
  let rest := s.erase t
  have hp : s.Perm (t::rest) := List.perm_cons_erase ht
  have hlen' := hp.length_eq
  have hsum := total_perm hp
  simp only [List.length_cons,total_cons] at hlen' hsum
  have hnodup := (List.Perm.cons i (List.Perm.cons j (hp.map Prod.fst))).nodup nodup
  have hrest : ∀ u∈rest, 1≤u.2 := fun u hu => pos u (hp.mem_iff.mpr (by simp [hu]))
  obtain ⟨gap,hgp,hgsmall,hgtotal⟩ := small_gap rest hrest (by omega)
  rw [perm i j hp]
  exact dominant_gap_zero D R hr i j t.1 rest hnodup hrest gap hgp hgsmall hgtotal t.2 (by omega) (by omega)

#print axioms support_ge_six_zero
#print axioms dominant_gap_zero
end HighSupportAgent24
