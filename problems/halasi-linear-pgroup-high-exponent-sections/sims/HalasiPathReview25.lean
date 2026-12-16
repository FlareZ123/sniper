import Std

namespace HalasiPathReview25

structure Edge where
  start : Nat
  slope : Nat
  deriving DecidableEq, Repr

abbrev Vertex := Nat × Nat
abbrev Mat := Vertex → Vertex → Nat

def pos (e : Edge) (i : Nat) : Nat := e.start + i * e.slope

def next (L : Nat) (e : Edge) (u : Vertex) : Option Vertex :=
  if u.1 < L ∧ u.2 = pos e u.1 then some (u.1+1, pos e (u.1+1)) else none

def walk (L : Nat) : List Edge → Vertex → Option Vertex
  | [], u => some u
  | e :: w, u => (next L e u).bind (walk L w)

def valid (L N : Nat) (e : Edge) : Prop := e.start < N ∧ L * e.slope < N

def inside (L N : Nat) (u : Vertex) : Prop := u.1 ≤ L ∧ u.2 < 2*N

def vertices (L N : Nat) : List Vertex :=
  (List.range (L+1)).flatMap (fun i => (List.range (2*N)).map (fun x => (i,x)))

theorem mem_vertices (L N : Nat) (u : Vertex) : u ∈ vertices L N ↔ inside L N u := by
  rcases u with ⟨i,x⟩
  simp [vertices, inside, List.mem_flatMap, List.mem_map]
  omega

theorem next_some {L : Nat} {e : Edge} {u v : Vertex} (h : next L e u = some v) :
    u.1 < L ∧ u.2 = pos e u.1 ∧ v = (u.1+1, pos e (u.1+1)) := by
  unfold next at h
  split at h
  · rename_i hcond
    cases h
    exact ⟨hcond.1,hcond.2,rfl⟩
  · contradiction

theorem next_inside {L N : Nat} {e : Edge} {u v : Vertex} (he : valid L N e)
    (h : next L e u = some v) : inside L N v := by
  obtain ⟨hl,_,rfl⟩ := next_some h
  have h1 : u.1+1 ≤ L := by omega
  have h2 := Nat.mul_le_mul_right e.slope h1
  unfold inside pos valid at *
  exact ⟨h1, by omega⟩

theorem walk_some {L : Nat} (w : List Edge) (u v : Vertex)
    (h : walk L w u = some v) :
    v.1 = u.1 + w.length ∧ v.2 = u.2 + (w.map Edge.slope).sum ∧ v.1 ≤ max L u.1 := by
  induction w generalizing u with
  | nil =>
    simp [walk] at h
    subst v
    simp [Nat.le_max_right]
  | cons e w ih =>
    cases hn : next L e u with
    | none => simp [walk,hn] at h
    | some t =>
      have ht := next_some hn
      have hw : walk L w t = some v := by simpa [walk,hn] using h
      obtain ⟨hi,hx,hb⟩ := ih t hw
      have htl : t.1 = u.1+1 := congrArg Prod.fst ht.2.2
      have htx : t.2 = u.2 + e.slope := by
        have hh := congrArg Prod.snd ht.2.2
        change t.2 = pos e (u.1+1) at hh
        rw [hh,ht.2.1]
        simp [pos,Nat.add_mul,Nat.add_assoc]
      simp only [List.length_cons,List.map_cons,List.sum_cons]
      refine ⟨by omega,by omega,?_⟩
      have hh : t.1 ≤ L := by omega
      rw [Nat.max_eq_left hh] at hb
      exact Nat.le_trans hb (Nat.le_max_left _ _)

theorem all_edges_of_constant_slope {L a d : Nat} (w : List Edge) (i : Nat) (v : Vertex)
    (hw : walk L w (i,a+i*d) = some v)
    (hs : ∀ e ∈ w, e.slope = d) : ∀ e ∈ w, e = ⟨a,d⟩ := by
  induction w generalizing i with
  | nil => simp
  | cons e w ih =>
    have he := hs e (by simp)
    cases hn : next L e (i,a+i*d) with
    | none => simp [walk,hn] at hw
    | some t =>
      obtain ⟨hl,hx,ht⟩ := next_some hn
      change a + i*d = e.start + i*e.slope at hx
      rw [he] at hx
      have ha : e.start = a := by omega
      have heq : e = ⟨a,d⟩ := by cases e; simp_all
      have htail : walk L w (i+1,a+(i+1)*d) = some v := by
        have hwt : walk L w t = some v := by simpa [walk,hn] using hw
        rw [ht,heq] at hwt
        exact hwt
      intro f hf
      rcases List.mem_cons.mp hf with h|h
      · exact h.trans heq
      · exact ih (i+1) htail (fun g hg => hs g (by simp [hg])) f h

theorem pure_walk (L : Nat) (e : Edge) (i k : Nat) (h : i+k ≤ L) :
    walk L (List.replicate k e) (i,pos e i) = some (i+k,pos e (i+k)) := by
  induction k generalizing i with
  | zero => simp [walk]
  | succ k ih =>
    have hi : i < L := by omega
    have hk : i+1+k ≤ L := by omega
    simp only [List.replicate_succ,walk,next,hi,true_and,ite_true,Option.bind_some]
    have hh := ih (i+1) hk
    have he : i+1+k = i+(k+1) := by omega
    simpa [he] using hh

-- The exact hypothesis on slopes used by the manuscript; no probabilistic or
-- asymptotic assumption is introduced in the matrix/path verification.
def AverageFree (L : Nat) (S : Nat → Prop) : Prop :=
  ∀ (xs : List Nat) (d : Nat), xs.length ≤ L →
    (∀ x ∈ xs, S x) → S d → xs.sum = xs.length*d → ∀ x ∈ xs, x=d

theorem endpoint_pure_iff {L : Nat} {S : Nat → Prop} (hav : AverageFree L S)
    (w : List Edge) (a d k : Nat) (hk : k ≤ L)
    (hS : ∀ e ∈ w, S e.slope) (hd : S d) :
    walk L w (0,a) = some (k,a+k*d) ↔ w = List.replicate k ⟨a,d⟩ := by
  constructor
  · intro h
    obtain ⟨hl,hs,_⟩ := walk_some w (0,a) (k,a+k*d) h
    simp at hl hs
    have hlen : w.length = k := by omega
    have hav' := hav (w.map Edge.slope) d (by simpa [hlen] using hk)
      (by intro x hx; obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx; exact hS e he)
      hd (by simp [hlen]; omega)
    have hconst : ∀ e ∈ w, e.slope=d := fun e he => hav' e.slope (List.mem_map.mpr ⟨e,he,rfl⟩)
    have heq := all_edges_of_constant_slope w 0 (k,a+k*d) (by simpa using h) hconst
    exact (List.eq_replicate_iff).mpr ⟨hlen,heq⟩
  · intro h
    subst w
    simpa [pos] using pure_walk L ⟨a,d⟩ 0 k (by omega)

-- Deterministic path matrices over Nat.  Their entries are 0 or 1, so this
-- result specializes to every prime field by coefficient reduction.
def delta (u v : Vertex) : Nat := if u = v then 1 else 0

def optionEntry (t : Option Vertex) (v : Vertex) : Nat := if t = some v then 1 else 0

def gen (L : Nat) (e : Edge) : Mat := fun u v => optionEntry (next L e u) v

def mul (vs : List Vertex) (A B : Mat) : Mat :=
  fun u v => (vs.map (fun x => A u x * B x v)).sum

def wordMat (vs : List Vertex) (L : Nat) : List Edge → Mat
  | [] => delta
  | e :: w => mul vs (gen L e) (wordMat vs L w)

theorem sum_delta (vs : List Vertex) (hnd : vs.Nodup) (t : Vertex) (f : Vertex → Nat) :
    (vs.map (fun x => delta t x * f x)).sum = if t ∈ vs then f t else 0 := by
  induction vs with
  | nil => simp
  | cons x xs ih =>
    have hnd' := List.nodup_cons.mp hnd
    simp only [List.map_cons,List.sum_cons,ih hnd'.2]
    by_cases h : t=x
    · subst x
      simp [delta,hnd'.1]
    · simp [delta,h]

theorem sum_none (vs : List Vertex) (f : Vertex → Nat) :
    (vs.map (fun x => optionEntry none x * f x)).sum = 0 := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    simp [optionEntry] at ih ⊢
    exact ih

theorem wordMat_walk (vs : List Vertex) (hnd : vs.Nodup) (L N : Nat)
    (hvs : ∀ u, inside L N u → u ∈ vs) (w : List Edge)
    (hvalid : ∀ e ∈ w, valid L N e) (u v : Vertex) :
    wordMat vs L w u v = optionEntry (walk L w u) v := by
  induction w generalizing u with
  | nil => simp [wordMat,walk,delta,optionEntry]
  | cons e w ih =>
    simp only [wordMat,mul,gen,walk]
    cases h : next L e u with
    | none =>
      rw [Option.bind_none]
      rw [sum_none]
      rfl
    | some t =>
      have ht := hvs t (next_inside (hvalid e (by simp)) h)
      rw [Option.bind_some]
      have hh : (fun x => optionEntry (some t) x * wordMat vs L w x v) =
          (fun x => delta t x * wordMat vs L w x v) := by
        funext x; simp [optionEntry,delta]
      rw [hh,sum_delta vs hnd t (fun x => wordMat vs L w x v),ite_eq_left ht]
      exact ih (fun f hf => hvalid f (by simp [hf])) t

theorem wordMat_pure_coordinate (vs : List Vertex) (hnd : vs.Nodup) (L N : Nat)
    (hvs : ∀ u, inside L N u → u ∈ vs)
    {S : Nat → Prop} (hav : AverageFree L S) (w : List Edge)
    (hvalid : ∀ e ∈ w, valid L N e) (hS : ∀ e ∈ w, S e.slope)
    (a d k : Nat) (hk : k ≤ L) (hd : S d) :
    wordMat vs L w (0,a) (k,a+k*d) = if w = List.replicate k ⟨a,d⟩ then 1 else 0 := by
  rw [wordMat_walk vs hnd L N hvs w hvalid]
  unfold optionEntry
  simp only [endpoint_pure_iff hav w a d k hk hS hd]


theorem vertices_nodup (L N : Nat) : (vertices L N).Nodup := by
  unfold vertices List.Nodup
  apply List.pairwise_flatMap.mpr
  constructor
  · intro i hi
    apply List.pairwise_map.mpr
    exact List.nodup_range.imp (by intro a b hab he; exact hab (congrArg Prod.snd he))
  · apply List.nodup_range.imp
    intro i j hij u hu v hv heq
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hu
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp hv
    exact hij (congrArg Prod.fst heq)

theorem sum_const_nat {α : Type} (xs : List α) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.add_mul,Nat.add_comm]

theorem vertices_length (L N : Nat) : (vertices L N).length = (L+1)*(2*N) := by
  unfold vertices
  rw [List.length_flatMap]
  simp only [List.length_map,List.length_range]
  rw [sum_const_nat,List.length_range]

theorem canonical_wordMat_pure_coordinate (L N : Nat)
    {S : Nat → Prop} (hav : AverageFree L S) (w : List Edge)
    (hvalid : ∀ e ∈ w, valid L N e) (hS : ∀ e ∈ w, S e.slope)
    (a d k : Nat) (hk : k ≤ L) (hd : S d) :
    wordMat (vertices L N) L w (0,a) (k,a+k*d) = if w = List.replicate k ⟨a,d⟩ then 1 else 0 :=
  wordMat_pure_coordinate (vertices L N) (vertices_nodup L N) L N
    (fun u hu => (mem_vertices L N u).mpr hu) hav w hvalid hS a d k hk hd

theorem walk_append (L : Nat) (w z : List Edge) (u : Vertex) :
    walk L (w++z) u = (walk L w u).bind (walk L z) := by
  induction w generalizing u with
  | nil => rfl
  | cons e w ih =>
    simp only [List.cons_append,walk,Option.bind_assoc]
    cases h : next L e u with
    | none => rfl
    | some t => exact ih t

theorem walk_inside {L N : Nat} (w : List Edge) (u v : Vertex)
    (hvalid : ∀ e ∈ w, valid L N e) (hu : inside L N u)
    (hw : walk L w u = some v) : inside L N v := by
  induction w generalizing u with
  | nil => simp [walk] at hw; simpa [←hw] using hu
  | cons e w ih =>
    cases h : next L e u with
    | none => simp [walk,h] at hw
    | some t =>
      apply ih t (fun f hf => hvalid f (by simp [hf])) (next_inside (hvalid e (by simp)) h)
      simpa [walk,h] using hw

theorem wordMat_mul_append (L N : Nat) (w z : List Edge) (u v : Vertex)
    (hw : ∀ e ∈ w, valid L N e) (hz : ∀ e ∈ z, valid L N e)
    (hu : inside L N u) :
    mul (vertices L N) (wordMat (vertices L N) L w) (wordMat (vertices L N) L z) u v =
    wordMat (vertices L N) L (w++z) u v := by
  let vs := vertices L N
  have hvs : ∀ u, inside L N u → u ∈ vs := fun u hu => (mem_vertices L N u).mpr hu
  have hn := vertices_nodup L N
  have hvalid : ∀ e ∈ w++z, valid L N e := by
    intro e he
    rcases List.mem_append.mp he with h|h
    · exact hw e h
    · exact hz e h
  rw [wordMat_walk vs hn L N hvs (w++z) hvalid,walk_append]
  unfold mul
  have hfun : (fun x => wordMat vs L w u x * wordMat vs L z x v) =
      (fun x => optionEntry (walk L w u) x * wordMat vs L z x v) := by
    funext x; rw [wordMat_walk vs hn L N hvs w hw]
  rw [hfun]
  cases h : walk L w u with
  | none => simp only [Option.bind_none,sum_none]; rfl
  | some t =>
    have ht := hvs t (walk_inside w u t hw hu h)
    have hf : (fun x => optionEntry (some t) x * wordMat vs L z x v) =
        (fun x => delta t x * wordMat vs L z x v) := by
      funext x; simp [optionEntry,delta]
    rw [Option.bind_some,hf,sum_delta vs hn t (fun x => wordMat vs L z x v),ite_eq_left ht]
    exact wordMat_walk vs hn L N hvs z hz t v

theorem wordMat_long_zero (L N : Nat) (w : List Edge) (u v : Vertex)
    (hw : ∀ e ∈ w, valid L N e) (hu : inside L N u) (hl : L < w.length) :
    wordMat (vertices L N) L w u v = 0 := by
  rw [wordMat_walk (vertices L N) (vertices_nodup L N) L N
    (fun u hu => (mem_vertices L N u).mpr hu) w hw]
  unfold optionEntry
  have hn : walk L w u ≠ some v := by
    intro he
    obtain ⟨h1,_,h2⟩ := walk_some w u v he
    rw [Nat.max_eq_left hu.1] at h2
    omega
  simp [hn]

-- A finite nonnegative formal linear combination of words. Over F_p these
-- coefficients are reduced modulo p; all matrix entries then reduce modulo p.
abbrev Terms := List (Nat × List Edge)

def evalMat (L N : Nat) (ts : Terms) : Mat := fun u v =>
  (ts.map (fun t => t.1 * wordMat (vertices L N) L t.2 u v)).sum

def coeff (ts : Terms) (e : Edge) (k : Nat) : Nat :=
  (ts.map (fun t => if t.2 = List.replicate k e then t.1 else 0)).sum

def goodTerms (L N : Nat) (S : Nat → Prop) (ts : Terms) : Prop :=
  ∀ t ∈ ts, ∀ e ∈ t.2, valid L N e ∧ S e.slope

theorem evalMat_coeff (L N : Nat) {S : Nat → Prop} (hav : AverageFree L S)
    (ts : Terms) (ht : goodTerms L N S ts) (a d k : Nat) (hk : k ≤ L) (hd : S d) :
    evalMat L N ts (0,a) (k,a+k*d) = coeff ts ⟨a,d⟩ k := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    unfold evalMat coeff at *
    simp only [List.map_cons,List.sum_cons]
    have hvalid : ∀ e ∈ t.2, valid L N e := fun e he => (ht t (by simp) e he).1
    have hS : ∀ e ∈ t.2, S e.slope := fun e he => (ht t (by simp) e he).2
    rw [canonical_wordMat_pure_coordinate L N hav t.2 hvalid hS a d k hk hd]
    rw [ih (fun t ht' e he => ht t (by simp [ht']) e he)]
    split <;> simp

theorem quotient_well_defined (p L N : Nat) {S : Nat → Prop} (hav : AverageFree L S)
    (ts us : Terms) (ht : goodTerms L N S ts) (hu : goodTerms L N S us)
    (he : ∀ u v, inside L N u → inside L N v → evalMat L N ts u v % p = evalMat L N us u v % p)
    (a d k : Nat) (ha : a<N) (hvalid : L*d<N) (hk : k≤L) (hd : S d) :
    coeff ts ⟨a,d⟩ k % p = coeff us ⟨a,d⟩ k % p := by
  have hi : inside L N (0,a) := ⟨by omega,by omega⟩
  have hj : inside L N (k,a+k*d) := by
    have hmul := Nat.mul_le_mul_right d hk
    exact ⟨hk,by omega⟩
  rw [←evalMat_coeff L N hav ts ht a d k hk hd,←evalMat_coeff L N hav us hu a d k hk hd]
  exact he _ _ hi hj

-- Pure monomials lift to literal powers of a generator.
theorem coefficient_basis (e f : Edge) (j k c : Nat) :
    coeff [(c,List.replicate j e)] f k =
    if List.replicate j e = List.replicate k f then c else 0 := by simp [coeff]

theorem positive_basis_iff (e f : Edge) (j k : Nat) (hj : 0<j) :
    List.replicate j e = List.replicate k f ↔ j=k ∧ e=f := by
  constructor
  · intro he
    have hlen := congrArg List.length he
    simp at hlen
    subst k
    cases j with
    | zero => omega
    | succ j => simp [List.replicate_succ] at he; exact ⟨rfl,he.1⟩
  · rintro ⟨rfl,rfl⟩; rfl

theorem pure_append_iff (e : Edge) (w z : List Edge) (k : Nat) :
    w++z = List.replicate k e ↔
    w = List.replicate w.length e ∧ z = List.replicate z.length e ∧ w.length+z.length=k := by
  constructor
  · intro h
    have hlen := congrArg List.length h
    simp at hlen
    have hall : ∀ f ∈ w++z, f=e := by
      intro f hf; rw [h] at hf; exact (List.eq_replicate_iff.mp (rfl : List.replicate k e = List.replicate k e)).2 f hf
    exact ⟨List.eq_replicate_of_mem (fun f hf => hall f (List.mem_append.mpr (Or.inl hf))),
      List.eq_replicate_of_mem (fun f hf => hall f (List.mem_append.mpr (Or.inr hf))),hlen⟩
  · rintro ⟨hw,hz,hk⟩
    calc
      w++z = List.replicate w.length e ++ List.replicate z.length e := (congrArg (fun q => q++z) hw).trans (congrArg (fun q => List.replicate w.length e ++ q) hz)
      _ = List.replicate (w.length+z.length) e := List.replicate_append_replicate
      _ = List.replicate k e := by rw [hk]


-- Bilinear extension to arbitrary linear combinations and actual matrix
-- multiplication.  These finite-sum identities are over Nat; reduction mod p
-- is separately checked below, so they apply to the F_p matrix model.
def ssum {α : Type} (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem ssum_congr {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x = g x) : ssum xs f = ssum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold ssum at *
    simp only [List.map_cons,List.sum_cons]
    rw [h x (by simp),ih (fun y hy => h y (by simp [hy]))]

theorem ssum_add {α : Type} (xs : List α) (f g : α → Nat) :
    ssum xs (fun x => f x + g x) = ssum xs f + ssum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold ssum at *
    simp only [List.map_cons,List.sum_cons]
    rw [ih]
    omega

theorem ssum_mul_left {α : Type} (xs : List α) (f : α → Nat) (c : Nat) :
    ssum xs (fun x => c*f x) = c*ssum xs f := by
  induction xs with
  | nil => simp [ssum]
  | cons x xs ih =>
    unfold ssum at *
    simp only [List.map_cons,List.sum_cons]
    rw [ih,Nat.mul_add]

theorem ssum_mul_right {α : Type} (xs : List α) (f : α → Nat) (c : Nat) :
    ssum xs (fun x => f x*c) = ssum xs f*c := by
  calc
    _ = ssum xs (fun x => c*f x) := by
      apply ssum_congr; intro x _; exact Nat.mul_comm _ _
    _ = c*ssum xs f := ssum_mul_left xs f c
    _ = _ := Nat.mul_comm _ _

theorem ssum_zero {α : Type} (xs : List α) : ssum xs (fun _ => 0) = 0 := by
  unfold ssum
  rw [sum_const_nat]
  simp

theorem ssum_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Nat) :
    ssum xs (fun x => ssum ys (f x)) = ssum ys (fun y => ssum xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [ssum] at *; exact (ssum_zero ys).symm
  | cons x xs ih =>
    change ssum ys (f x) + ssum xs (fun z => ssum ys (f z)) = _
    rw [ih]
    exact (ssum_add ys (f x) (fun y => ssum xs (fun z => f z y))).symm

theorem ssum_map {α β : Type} (xs : List α) (f : α → β) (g : β → Nat) :
    ssum (xs.map f) g = ssum xs (fun x => g (f x)) := by
  unfold ssum
  rw [List.map_map]
  rfl

theorem ssum_flatMap {α β : Type} (xs : List α) (f : α → List β) (g : β → Nat) :
    ssum (xs.flatMap f) g = ssum xs (fun x => ssum (f x) g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold ssum at *
    simp only [List.flatMap_cons,List.map_append,List.sum_append,List.map_cons,List.sum_cons,ih]

def prodTerms (ts us : Terms) : Terms :=
  ts.flatMap (fun t => us.map (fun z => (t.1*z.1,t.2++z.2)))

theorem prodTerms_good {L N : Nat} {S : Nat → Prop} (ts us : Terms)
    (ht : goodTerms L N S ts) (hu : goodTerms L N S us) :
    goodTerms L N S (prodTerms ts us) := by
  intro t hh e he
  obtain ⟨x,hx,hxt⟩ := List.mem_flatMap.mp hh
  obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hxt
  rcases List.mem_append.mp he with h|h
  · exact ht x hx e h
  · exact hu z hz e h

theorem evalMat_product (L N : Nat) {S : Nat → Prop} (ts us : Terms)
    (ht : goodTerms L N S ts) (hu : goodTerms L N S us)
    (u v : Vertex) (hi : inside L N u) :
    evalMat L N (prodTerms ts us) u v = mul (vertices L N) (evalMat L N ts) (evalMat L N us) u v := by
  let vs := vertices L N
  let wm := wordMat vs L
  change ssum (prodTerms ts us) (fun t => t.1 * wm t.2 u v) =
    ssum vs (fun x => ssum ts (fun t => t.1 * wm t.2 u x) * ssum us (fun z => z.1 * wm z.2 x v))
  unfold prodTerms
  rw [ssum_flatMap]
  calc
    _ = ssum ts (fun t => ssum us (fun z => (t.1*z.1)*wm (t.2++z.2) u v)) := by
      apply ssum_congr; intro t ht; rw [ssum_map]
    _ = ssum ts (fun t => ssum us (fun z => (t.1*z.1)*ssum vs (fun x => wm t.2 u x * wm z.2 x v))) := by
      apply ssum_congr; intro t htm
      apply ssum_congr; intro z hzm
      congr 1
      exact (wordMat_mul_append L N t.2 z.2 u v (fun e he => (ht t htm e he).1)
        (fun e he => (hu z hzm e he).1) hi).symm
    _ = ssum ts (fun t => ssum us (fun z => ssum vs (fun x => (t.1*wm t.2 u x)*(z.1*wm z.2 x v)))) := by
      apply ssum_congr; intro t _
      apply ssum_congr; intro z _
      rw [←ssum_mul_left]
      apply ssum_congr; intro x _; ac_rfl
    _ = ssum ts (fun t => ssum vs (fun x => ssum us (fun z => (t.1*wm t.2 u x)*(z.1*wm z.2 x v)))) := by
      apply ssum_congr; intro t _
      exact ssum_swap us vs _
    _ = ssum vs (fun x => ssum ts (fun t => ssum us (fun z => (t.1*wm t.2 u x)*(z.1*wm z.2 x v)))) := ssum_swap ts vs _
    _ = _ := by
      apply ssum_congr; intro x _
      rw [←ssum_mul_right]
      apply ssum_congr; intro t _
      exact ssum_mul_left us _ _

theorem ssum_mod {α : Type} (xs : List α) (f : α → Nat) (p : Nat) :
    ssum xs (fun x => f x % p) % p = ssum xs f % p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (f x % p + ssum xs (fun x => f x % p)) % p = (f x + ssum xs f) % p
    rw [Nat.add_mod, Nat.mod_mod, ih, ←Nat.add_mod]

theorem matrix_product_mod (p : Nat) (vs : List Vertex) (A B : Mat) (u v : Vertex) :
    mul vs (fun u v => A u v % p) (fun u v => B u v % p) u v % p = mul vs A B u v % p := by
  change ssum vs (fun x => A u x % p * (B x v % p)) % p = ssum vs (fun x => A u x * B x v) % p
  rw [←ssum_mod vs (fun x => A u x % p * (B x v % p)) p]
  rw [←ssum_mod vs (fun x => A u x * B x v) p]
  congr 1
  apply ssum_congr; intro x _
  exact (Nat.mul_mod _ _ _).symm

theorem evalMat_product_mod (p L N : Nat) {S : Nat → Prop} (ts us : Terms)
    (ht : goodTerms L N S ts) (hu : goodTerms L N S us)
    (u v : Vertex) (hi : inside L N u) :
    evalMat L N (prodTerms ts us) u v % p =
      mul (vertices L N) (fun u v => evalMat L N ts u v % p) (fun u v => evalMat L N us u v % p) u v % p := by
  rw [evalMat_product L N ts us ht hu u v hi,matrix_product_mod]

-- Explicit standard polynomial coefficient convolution, valid for degrees
-- k<=L (truncation discards higher powers).  The singleton product is pure
-- exactly when both factors are pure in the same generator and degrees add.
def convolution (ts us : Terms) (e : Edge) (k : Nat) : Nat :=
  ssum (List.range (k+1)) (fun j => coeff ts e j * coeff us e (k-j))

theorem ssum_delta_nat (xs : List Nat) (hn : xs.Nodup) (j : Nat) (c : Nat) :
    ssum xs (fun x => if x=j then c else 0) = if j∈xs then c else 0 := by
  induction xs with
  | nil => simp [ssum]
  | cons x xs ih =>
    have hp := List.nodup_cons.mp hn
    unfold ssum at *
    simp only [List.map_cons,List.sum_cons,ih hp.2]
    by_cases h : x=j
    · subst j; simp [hp.1]
    · have h' : j≠x := Ne.symm h
      simp [h,h']

theorem pure_pair_convolution (t z : Nat × List Edge) (e : Edge) (k : Nat) :
    ssum (List.range (k+1)) (fun j => (if t.2=List.replicate j e then t.1 else 0) *
      (if z.2=List.replicate (k-j) e then z.1 else 0)) =
    if t.2++z.2=List.replicate k e then t.1*z.1 else 0 := by
  by_cases hp : t.2++z.2=List.replicate k e
  · rw [ite_eq_left hp]
    obtain ⟨ht,hz,hk⟩ := (pure_append_iff e t.2 z.2 k).mp hp
    have he : ∀ j ∈ List.range (k+1),
      (if t.2=List.replicate j e then t.1 else 0) *
      (if z.2=List.replicate (k-j) e then z.1 else 0) = if j=t.2.length then t.1*z.1 else 0 := by
      intro j hj
      by_cases hj' : j=t.2.length
      · subst j
        have hs : k-t.2.length = z.2.length := by omega
        rw [ite_eq_left ht,hs,ite_eq_left hz,ite_eq_left rfl]
      · have ht' : t.2≠List.replicate j e := by
          intro h; have hlen := congrArg List.length h; simp at hlen; exact hj' hlen.symm
        simp [ht',hj']
    rw [ssum_congr _ _ _ he,ssum_delta_nat _ List.nodup_range]
    have hm : t.2.length ∈ List.range (k+1) := List.mem_range.mpr (by omega)
    simp [hm]
  · rw [ite_eq_right hp]
    have he : ∀ j ∈ List.range (k+1),
      (if t.2=List.replicate j e then t.1 else 0) *
      (if z.2=List.replicate (k-j) e then z.1 else 0) = 0 := by
      intro j hj
      by_cases ht : t.2=List.replicate j e
      · have hz : z.2≠List.replicate (k-j) e := by
          intro hz
          apply hp
          have hj' := List.mem_range.mp hj
          rw [ht,hz,List.replicate_append_replicate]
          congr 1
          omega
        simp [ht,hz]
      · simp [ht]
    rw [ssum_congr _ _ _ he,ssum_zero]

theorem coeff_product_convolution (ts us : Terms) (e : Edge) (k : Nat) :
    coeff (prodTerms ts us) e k = convolution ts us e k := by
  unfold coeff prodTerms convolution
  change ssum (ts.flatMap (fun t => us.map (fun z => (t.1*z.1,t.2++z.2))))
    (fun t => if t.2=List.replicate k e then t.1 else 0) =
    ssum (List.range (k+1)) (fun j => ssum ts (fun t => if t.2=List.replicate j e then t.1 else 0) *
      ssum us (fun z => if z.2=List.replicate (k-j) e then z.1 else 0))
  rw [ssum_flatMap]
  calc
    _ = ssum ts (fun t => ssum us (fun z => if t.2++z.2=List.replicate k e then t.1*z.1 else 0)) := by
      apply ssum_congr; intro t _; rw [ssum_map]
    _ = ssum ts (fun t => ssum us (fun z => ssum (List.range (k+1)) (fun j =>
      (if t.2=List.replicate j e then t.1 else 0) * (if z.2=List.replicate (k-j) e then z.1 else 0)))) := by
      apply ssum_congr; intro t _; apply ssum_congr; intro z _
      exact (pure_pair_convolution t z e k).symm
    _ = ssum ts (fun t => ssum (List.range (k+1)) (fun j => ssum us (fun z =>
      (if t.2=List.replicate j e then t.1 else 0) * (if z.2=List.replicate (k-j) e then z.1 else 0)))) := by
      apply ssum_congr; intro t _; exact ssum_swap us _ _
    _ = ssum (List.range (k+1)) (fun j => ssum ts (fun t => ssum us (fun z =>
      (if t.2=List.replicate j e then t.1 else 0) * (if z.2=List.replicate (k-j) e then z.1 else 0)))) := ssum_swap ts _ _
    _ = _ := by
      apply ssum_congr; intro j _
      rw [←ssum_mul_right]
      apply ssum_congr; intro t _; exact ssum_mul_left us _ _

-- The actual matrix-entry map respects polynomial multiplication after
-- reduction in every characteristic.  Positive-degree words give zero
-- constant coefficient, and degrees above L are discarded.
theorem matrix_quotient_multiplicative (p L N : Nat) {S : Nat → Prop} (hav : AverageFree L S)
    (ts us : Terms) (ht : goodTerms L N S ts) (hu : goodTerms L N S us)
    (a d k : Nat) (ha : a<N) (hk : k≤L) (hd : S d) :
    mul (vertices L N) (fun u v => evalMat L N ts u v % p) (fun u v => evalMat L N us u v % p)
      (0,a) (k,a+k*d) % p = convolution ts us ⟨a,d⟩ k % p := by
  rw [←evalMat_product_mod p L N ts us ht hu (0,a) (k,a+k*d) ⟨by omega,by omega⟩]
  rw [evalMat_coeff L N hav (prodTerms ts us) (prodTerms_good ts us ht hu) a d k hk hd]
  rw [coeff_product_convolution]

-- A finite family of pure positive-degree powers gives all coefficient basis
-- vectors, so every finite target tuple lifts to an actual matrix combination.
def liftCoeffs (es : List (Edge × Nat)) (f : Edge → Nat → Nat) : Terms :=
  es.map (fun x => (f x.1 x.2,List.replicate x.2 x.1))

theorem ssum_single {α : Type} [DecidableEq α] (xs : List α) (hn : xs.Nodup) (j : α) (c : Nat) :
    ssum xs (fun x => if x=j then c else 0) = if j∈xs then c else 0 := by
  induction xs with
  | nil => simp [ssum]
  | cons x xs ih =>
    have hp := List.nodup_cons.mp hn
    unfold ssum at *
    simp only [List.map_cons,List.sum_cons,ih hp.2]
    by_cases h : x=j
    · subst j; simp [hp.1]
    · have h' : j≠x := Ne.symm h
      simp [h,h']

theorem lift_coeff (es : List (Edge × Nat)) (hn : es.Nodup)
    (hpos : ∀ x∈es, 0<x.2) (f : Edge → Nat → Nat) (e : Edge) (k : Nat) :
    coeff (liftCoeffs es f) e k = if (e,k)∈es then f e k else 0 := by
  change ssum (es.map (fun x => (f x.1 x.2,List.replicate x.2 x.1)))
      (fun t => if t.2=List.replicate k e then t.1 else 0) = _
  rw [ssum_map]
  have he : ∀ x∈es,
    (if List.replicate x.2 x.1=List.replicate k e then f x.1 x.2 else 0) =
      if x=(e,k) then f e k else 0 := by
    intro x hx
    by_cases h : x=(e,k)
    · subst x; simp
    · have h' : List.replicate x.2 x.1 ≠ List.replicate k e := by
        intro hh
        obtain ⟨hl,he⟩ := (positive_basis_iff x.1 e x.2 k (hpos x hx)).mp hh
        apply h
        exact Prod.ext he hl
      simp [h,h']
  rw [ssum_congr _ _ _ he,ssum_single es hn]

def positiveTerms (ts : Terms) : Prop := ∀ t∈ts, t.2≠[]

theorem lift_good {L N : Nat} {S : Nat → Prop} (es : List (Edge × Nat))
    (hvalid : ∀ x∈es, valid L N x.1 ∧ S x.1.slope) (f : Edge → Nat → Nat) :
    goodTerms L N S (liftCoeffs es f) := by
  intro t ht e he
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ht
  have heq : e=x.1 := (List.eq_replicate_iff.mp (rfl : List.replicate x.2 x.1=List.replicate x.2 x.1)).2 e he
  simpa [heq] using hvalid x hx

theorem lift_positive (es : List (Edge × Nat)) (hpos : ∀ x∈es, 0<x.2) (f : Edge → Nat → Nat) :
    positiveTerms (liftCoeffs es f) := by
  intro t ht he
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ht
  have hlen := congrArg List.length he
  simp at hlen
  have hp := hpos x hx
  omega

theorem positive_const_zero (ts : Terms) (hpos : positiveTerms ts) (e : Edge) : coeff ts e 0 = 0 := by
  change ssum ts (fun t => if t.2=List.replicate 0 e then t.1 else 0)=0
  have he : ∀ t∈ts, (if t.2=List.replicate 0 e then t.1 else 0)=0 := by
    intro t ht; simp [hpos t ht]
  rw [ssum_congr _ _ _ he,ssum_zero]

theorem pure_quotient_surjectivity (p L N : Nat) {S : Nat → Prop} (hav : AverageFree L S)
    (es : List (Edge × Nat)) (hn : es.Nodup)
    (hvalid : ∀ x∈es, valid L N x.1 ∧ S x.1.slope)
    (hdeg : ∀ x∈es, 0<x.2 ∧ x.2≤L)
    (f : Edge → Nat → Nat) :
    ∃ ts : Terms, goodTerms L N S ts ∧ positiveTerms ts ∧
      ∀ e k, (e,k)∈es → evalMat L N ts (0,e.start) (k,e.start+k*e.slope) % p = f e k % p := by
  refine ⟨liftCoeffs es f,lift_good es hvalid f,lift_positive es (fun x hx => (hdeg x hx).1) f,?_⟩
  intro e k he
  rw [evalMat_coeff L N hav _ (lift_good es hvalid f) _ _ _ (hdeg (e,k) he).2 (hvalid (e,k) he).2]
  have ee : ({start:=e.start,slope:=e.slope}:Edge)=e := by cases e; rfl
  rw [ee,lift_coeff es hn (fun x hx => (hdeg x hx).1) f e k]
  simp [he]
#print axioms endpoint_pure_iff
#print axioms vertices_length
#print axioms canonical_wordMat_pure_coordinate
#print axioms wordMat_mul_append
#print axioms wordMat_long_zero
#print axioms evalMat_coeff
#print axioms quotient_well_defined
#print axioms positive_basis_iff
#print axioms pure_append_iff

#print axioms evalMat_product_mod
#print axioms coeff_product_convolution
#print axioms matrix_quotient_multiplicative

#print axioms pure_quotient_surjectivity
#print axioms positive_const_zero

end HalasiPathReview25
