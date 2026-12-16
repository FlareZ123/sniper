import Std
open Lean.Grind Std
namespace BZeroCone74
set_option linter.unusedSectionVars false
set_option maxHeartbeats 800000
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

-- Coordinates for a symmetric off-diagonal-orbit cone.  The diagonal is
-- recovered from normalized row sums.  Each orbit has its incident vertices.
structure Point (R : Type) (n k : Nat) where
  r : Fin n -> R
  a : Fin k -> R
abbrev Supports (n k : Nat) := Fin k -> List (Fin n)
abbrev Mask (n : Nat) := Fin n -> Bool

def zero {n k : Nat} : Point R n k := ⟨fun _ => 0, fun _ => 0⟩
def plus {n k : Nat} (p q : Point R n k) : Point R n k := ⟨fun i => p.r i + q.r i, fun e => p.a e + q.a e⟩
def scale {n k : Nat} (t : R) (p : Point R n k) : Point R n k := ⟨fun i => t * p.r i, fun e => t * p.a e⟩
def cone {n k : Nat} (s : Supports n k) (p : Point R n k) : Prop :=
  (∀ i, 0 <= p.r i) ∧ (∀ e i, i ∈ s e -> p.a e <= p.r i)
def full {n k : Nat} (s : Supports n k) (S : Mask n) (e : Fin k) : Bool := (s e).all S
def ray {n k : Nat} (s : Supports n k) (S : Mask n) : Point R n k :=
  ⟨fun i => if S i then 1 else 0, fun e => if full s S e then 1 else 0⟩
def negativeRay {n k : Nat} (e : Fin k) : Point R n k :=
  ⟨fun _ => 0, fun f => if f=e then -1 else 0⟩

theorem point_ext {n k : Nat} (p q : Point R n k)
    (hr : ∀ i, p.r i=q.r i) (ha : ∀ e, p.a e=q.a e) : p=q := by
  cases p with | mk pr pa =>
  cases q with | mk qr qa =>
    dsimp at hr ha
    congr
    · funext i; exact hr i
    · funext e; exact ha e

theorem full_iff {n k : Nat} (s : Supports n k) (S : Mask n) (e : Fin k) :
    full s S e = true ↔ ∀ i ∈ s e, S i = true := by
  simp [full, List.all_eq_true]

theorem cone_zero {n k : Nat} (s : Supports n k) : cone s (zero (R:=R)) := by
  constructor <;> intros <;> simp [zero] <;> grind

theorem cone_plus {n k : Nat} (s : Supports n k) (p q : Point R n k)
    (hp : cone s p) (hq : cone s q) : cone s (plus p q) := by
  constructor
  · intro i; have := hp.1 i; have := hq.1 i; simp [plus]; grind
  · intro e i hi; have := hp.2 e i hi; have := hq.2 e i hi; simp [plus]; grind

theorem cone_scale {n k : Nat} (s : Supports n k) (p : Point R n k) (t : R)
    (hp : cone s p) (ht : 0<=t) : cone s (scale t p) := by
  constructor
  · intro i; exact OrderedRing.mul_nonneg ht (hp.1 i)
  · intro e i hi
    have h := hp.2 e i hi
    have hh := OrderedRing.mul_nonneg ht (show 0<=p.r i-p.a e by grind)
    simp [scale]; grind

theorem ray_cone {n k : Nat} (s : Supports n k) (S : Mask n) : cone s (ray (R:=R) s S) := by
  constructor
  · intro i; simp [ray]; split <;> grind
  · intro e i hi
    by_cases h : full s S e = true
    · have hS := (full_iff s S e).1 h i hi
      simp [ray,h,hS]
    · simp [ray,h]; split <;> grind

theorem negative_cone {n k : Nat} (s : Supports n k) (e : Fin k) : cone s (negativeRay (R:=R) e) := by
  constructor
  · intro i; simp [negativeRay]
  · intro f i hi; simp [negativeRay]; split <;> grind

-- A nonempty support has a least incident vertex value.
def rmin (a b : R) : R := if a<=b then a else b
theorem rmin_ge_iff (a b t : R) : t <= rmin a b ↔ t<=a ∧ t<=b := by
  unfold rmin; split <;> grind

def minFrom {n : Nat} (r : Fin n -> R) (b : R) : List (Fin n) -> R
  | [] => b
  | i::is => rmin (r i) (minFrom r b is)
def supportMin {n : Nat} (r : Fin n -> R) : List (Fin n) -> R
  | [] => 0
  | i::is => minFrom r (r i) is

theorem minFrom_ge_iff {n : Nat} (r : Fin n -> R) (b t : R) (s : List (Fin n)) :
    t<=minFrom r b s ↔ t<=b ∧ (∀ i∈s, t<=r i) := by
  induction s with
  | nil => simp [minFrom]
  | cons i is ih => simp [minFrom,rmin_ge_iff,ih]; constructor <;> intro h <;> grind

theorem minFrom_mem {n : Nat} (r : Fin n -> R) (b : R) (s : List (Fin n)) :
    minFrom r b s=b ∨ ∃ i∈s, minFrom r b s=r i := by
  induction s with
  | nil => simp [minFrom]
  | cons i is ih =>
    simp only [minFrom,rmin]
    split
    · right; exact ⟨i,List.mem_cons_self,rfl⟩
    · rcases ih with h | ⟨j,hj,h⟩
      · exact Or.inl h
      · exact Or.inr ⟨j,List.mem_cons_of_mem _ hj,h⟩

theorem supportMin_ge_iff {n : Nat} (r : Fin n -> R) (t : R) (s : List (Fin n)) (hne : s≠[]) :
    t<=supportMin r s ↔ ∀ i∈s, t<=r i := by
  cases s with
  | nil => contradiction
  | cons i is => simp [supportMin,minFrom_ge_iff,List.mem_cons]

theorem supportMin_mem {n : Nat} (r : Fin n -> R) (s : List (Fin n)) (hne : s≠[]) :
    ∃ i∈s, supportMin r s=r i := by
  cases s with
  | nil => contradiction
  | cons i is =>
    rcases minFrom_mem r (r i) is with h | ⟨j,hj,h⟩
    · exact ⟨i,List.mem_cons_self,h⟩
    · exact ⟨j,List.mem_cons_of_mem _ hj,h⟩

-- Exact threshold decomposition, with repeated values allowed.
def thresholdList {n : Nat} (r : Fin n -> R) : List R :=
  (List.ofFn r).mergeSort (fun a b => decide (a<=b))
theorem threshold_sorted {n : Nat} (r : Fin n -> R) : (thresholdList r).Pairwise (·<=·) := by
  have h := List.pairwise_mergeSort (le:=fun (a b : R) => decide (a<=b))
    (by intro a b c hab hbc; simp_all; grind)
    (by intro a b; simp; exact Std.le_total) (List.ofFn r)
  exact List.Pairwise.imp (by intro a b hab; simpa using hab) h
theorem threshold_mem {n : Nat} (r : Fin n -> R) (i : Fin n) : r i ∈ thresholdList r := by
  unfold thresholdList
  rw [List.mem_mergeSort,List.mem_ofFn]
  exact ⟨i,rfl⟩
theorem threshold_nonneg {n : Nat} (r : Fin n -> R) (hr : ∀ i, 0<=r i) (t : R) (ht : t∈thresholdList r) : 0<=t := by
  unfold thresholdList at ht
  rw [List.mem_mergeSort,List.mem_ofFn] at ht
  obtain ⟨i,hi⟩:=ht
  rw [←hi]; exact hr i

def cut (base : R) : List R -> R -> R
  | [], _ => 0
  | t::ts,c => (if t<=c then t-base else 0)+cut t ts c

theorem cut_below (base c : R) (ts : List R) (hs : ts.Pairwise (·<=·))
    (hb : ∀ t∈ts, base<=t) (hc : c<=base) : cut base ts c=0 := by
  induction ts generalizing base with
  | nil => rfl
  | cons t ts ih =>
    have ht := hb t List.mem_cons_self
    have htail := List.pairwise_cons.mp hs
    have hc' : c<=t := by grind
    have H := ih t htail.2 htail.1 hc'
    simp only [cut,H]
    by_cases h : t<=c
    · rw [if_pos h]; grind
    · rw [if_neg h]; grind

theorem cut_at_member (base c : R) (ts : List R) (hs : ts.Pairwise (·<=·))
    (hb : ∀ t∈ts, base<=t) (hc : c∈ts) : cut base ts c=c-base := by
  induction ts generalizing base with
  | nil => simp at hc
  | cons t ts ih =>
    have ht := hb t List.mem_cons_self
    have htail := List.pairwise_cons.mp hs
    simp only [List.mem_cons] at hc
    rcases hc with h | h
    · subst c
      have H := cut_below t t ts htail.2 htail.1 (by grind)
      simp only [cut,H,if_pos (show t<=t by grind)]
      grind
    · have htc := htail.1 c h
      have H := ih t htail.2 htail.1 h
      simp only [cut,H,if_pos htc]
      grind

def maskAt {n : Nat} (r : Fin n -> R) (t : R) : Mask n := fun i => decide (t<=r i)
def layerTerms {n k : Nat} (s : Supports n k) (r : Fin n -> R) (base : R) : List R -> List (R × Point R n k)
  | [] => []
  | t::ts => (t-base,ray s (maskAt r t)) :: layerTerms s r t ts

def sumTerms {n k : Nat} : List (R × Point R n k) -> Point R n k
  | [] => zero
  | (t,p)::ts => plus (scale t p) (sumTerms ts)

theorem layer_vertex {n k : Nat} (s : Supports n k) (r : Fin n -> R) (base : R) (ts : List R) (i : Fin n) :
    (sumTerms (layerTerms s r base ts)).r i = cut base ts (r i) := by
  induction ts generalizing base with
  | nil => rfl
  | cons t ts ih =>
    simp only [sumTerms,layerTerms,plus,scale,ray,maskAt,cut,ih,decide_eq_true_eq]
    split <;> grind

theorem layer_edge {n k : Nat} (s : Supports n k) (r : Fin n -> R) (base : R) (ts : List R) (e : Fin k) (hne : s e≠[]) :
    (sumTerms (layerTerms s r base ts)).a e = cut base ts (supportMin r (s e)) := by
  induction ts generalizing base with
  | nil => rfl
  | cons t ts ih =>
    have h : full s (maskAt r t) e = true ↔ t<=supportMin r (s e) := by
      rw [full_iff, supportMin_ge_iff r t (s e) hne]
      simp [maskAt]
    simp only [sumTerms,layerTerms,plus,scale,ray,cut,ih]
    by_cases ht : t<=supportMin r (s e)
    · simp [h.mpr ht,ht]; grind
    · have hf : ¬full s (maskAt r t) e = true := fun hh => ht (h.mp hh)
      simp [hf,ht]; grind

theorem layer_coeff_nonneg {n k : Nat} (s : Supports n k) (r : Fin n -> R) (base : R) (ts : List R)
    (hs : ts.Pairwise (·<=·)) (hb : ∀ t∈ts, base<=t) : ∀ q ∈ layerTerms s r base ts, 0<=q.1 := by
  induction ts generalizing base with
  | nil => simp [layerTerms]
  | cons t ts ih =>
    intro q hq
    have ht := hb t List.mem_cons_self
    simp only [layerTerms,List.mem_cons] at hq
    rcases hq with h | h
    · subst q; dsimp; grind
    · have hh := List.pairwise_cons.mp hs
      exact ih t hh.2 hh.1 q h

theorem layer_generator {n k : Nat} (s : Supports n k) (r : Fin n -> R) (base : R) (ts : List R) :
    ∀ q ∈ layerTerms s r base ts, ∃ S : Mask n, q.2=ray s S := by
  induction ts generalizing base with
  | nil => simp [layerTerms]
  | cons t ts ih =>
    intro q hq
    simp only [layerTerms,List.mem_cons] at hq
    rcases hq with h | h
    · subst q; exact ⟨maskAt r t,rfl⟩
    · exact ih t q h

-- Exact slack representation; a list enumerates edge indices once.
def negTerms {n k : Nat} (w : Fin k -> R) : List (R × Point R n k) :=
  List.ofFn (fun e => (w e, negativeRay e))

theorem sumTerms_append {n k : Nat} (ts us : List (R × Point R n k)) :
    sumTerms (ts++us)=plus (sumTerms ts) (sumTerms us) := by
  induction ts with
  | nil => apply point_ext <;> intro i <;> simp [sumTerms,plus,zero] <;> grind
  | cons t ts ih =>
    cases t with | mk w p =>
    simp only [List.cons_append,sumTerms,ih]
    apply point_ext <;> intro i <;> simp [plus] <;> grind

theorem sumTerms_zero_vertex {n k : Nat} (ts : List (R × Point R n k)) (i : Fin n)
    (h : ∀ p∈ts, p.2.r i=0) : (sumTerms ts).r i=0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rcases t with ⟨a,p⟩
    have h1 := h (a,p) List.mem_cons_self
    have h2 := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp [sumTerms,plus,scale,h2]
    grind

theorem neg_vertex {n k : Nat} (w : Fin k -> R) (i : Fin n) :
    (sumTerms (negTerms (n:=n) w)).r i=0 := by
  apply sumTerms_zero_vertex
  intro p hp
  unfold negTerms at hp
  rw [List.mem_ofFn] at hp
  obtain ⟨e,he⟩ := hp
  rw [←he]; rfl

-- A coordinate of a weighted list of negative rays is a delta sum.
def scalarSum : List R -> R
  | [] => 0
  | x::xs => x+scalarSum xs

theorem sumTerms_a_eq {n k : Nat} (ts : List (R × Point R n k)) (e : Fin k) :
    (sumTerms ts).a e = scalarSum (ts.map (fun p => p.1*p.2.a e)) := by
  induction ts with
  | nil => rfl
  | cons t ts ih => cases t; simp [sumTerms,plus,scale,scalarSum,ih]

theorem scalar_delta {k : Nat} (w : Fin k -> R) (e : Fin k) :
    scalarSum (List.ofFn (fun f => if f=e then w f else 0))=w e := by
  induction k with
  | zero => exact Fin.elim0 e
  | succ k ih =>
    refine Fin.cases ?_ (fun e => ?_) e
    · rw [List.ofFn_succ]
      simp only [scalarSum,if_pos rfl,Fin.succ_ne_zero,ite_false]
      have hz : ∀ k, scalarSum (List.ofFn (fun _ : Fin k => (0:R)))=0 := by
        intro k; induction k with
        | zero => rfl
        | succ k ih => rw [List.ofFn_succ]; simp [scalarSum,ih]; grind
      rw [hz]; grind
    · rw [List.ofFn_succ]
      simp only [scalarSum,Ne.symm (Fin.succ_ne_zero e),ite_false,Fin.succ_inj]
      rw [ih (fun f => w f.succ) e]; grind

theorem neg_edge {n k : Nat} (w : Fin k -> R) (e : Fin k) :
    (sumTerms (negTerms (n:=n) w)).a e = -w e := by
  rw [sumTerms_a_eq]
  unfold negTerms
  rw [List.map_ofFn]
  have he : (fun f : Fin k => (w f,negativeRay (n:=n) (R:=R) f).1*(w f,negativeRay (n:=n) (R:=R) f).2.a e) =
      (fun f : Fin k => if f=e then -w f else 0) := by
    funext f
    simp only [negativeRay]
    by_cases h : f=e
    · simp [h]; grind
    · simp [h,Ne.symm h]; grind
  change scalarSum (List.ofFn (fun f : Fin k => (w f,negativeRay (n:=n) (R:=R) f).1*(w f,negativeRay (n:=n) (R:=R) f).2.a e)) = -w e
  rw [he,scalar_delta]

theorem conic_generation {n k : Nat} (s : Supports n k) (hne : ∀ e, s e≠[])
    (p : Point R n k) (hp : cone s p) :
    ∃ ts : List (R × Point R n k), p=sumTerms ts ∧
      (∀ q∈ts, 0<=q.1 ∧ ((∃ S : Mask n, q.2=ray s S) ∨ ∃ e, q.2=negativeRay e)) := by
  let r := p.r
  let w : Fin k -> R := fun e => supportMin r (s e)-p.a e
  let ls := layerTerms s r 0 (thresholdList r)
  refine ⟨ls++negTerms w,?_,?_⟩
  · rw [sumTerms_append]
    apply point_ext
    · intro i; simp only [plus,ls,layer_vertex,neg_vertex]
      have hh := cut_at_member 0 (r i) (thresholdList r) (threshold_sorted r) (threshold_nonneg r hp.1) (threshold_mem r i)
      rw [hh]; dsimp [r]; grind
    · intro e; simp only [plus,ls,layer_edge s r 0 (thresholdList r) e (hne e),neg_edge]
      obtain ⟨i,hi,he⟩ := supportMin_mem r (s e) (hne e)
      have hm : supportMin r (s e) ∈ thresholdList r := by rw [he]; exact threshold_mem r i
      rw [cut_at_member 0 _ _ (threshold_sorted r) (threshold_nonneg r hp.1) hm]
      simp [w]; grind
  · intro q hq
    rw [List.mem_append] at hq
    rcases hq with h | h
    · exact ⟨layer_coeff_nonneg s r 0 _ (threshold_sorted r) (threshold_nonneg r hp.1) q h,
        Or.inl (layer_generator s r 0 _ q h)⟩
    · unfold negTerms at h
      rw [List.mem_ofFn] at h
      obtain ⟨e,he⟩:=h
      rw [←he]
      refine ⟨?_,Or.inr ⟨e,rfl⟩⟩
      dsimp [w]
      have hh := (supportMin_ge_iff r (p.a e) (s e) (hne e)).2 (hp.2 e)
      grind

-- Connectivity in the hypergraph of entirely supported orbits.
inductive Linked {n k : Nat} (s : Supports n k) (S : Mask n) : Fin n -> Fin n -> Prop
  | refl (i) : Linked s S i i
  | orbit (e) (i j) (hf : full s S e=true) (hi : i∈s e) (hj : j∈s e) : Linked s S i j
  | trans {i j l} : Linked s S i j -> Linked s S j l -> Linked s S i l

def connected {n k : Nat} (s : Supports n k) (S : Mask n) : Prop :=
  ∀ i j, S i=true -> S j=true -> Linked s S i j

theorem linked_symm {n k : Nat} {s : Supports n k} {S : Mask n} {i j : Fin n}
    (h : Linked s S i j) : Linked s S j i := by
  induction h with
  | refl i => exact Linked.refl i
  | orbit e i j hf hi hj => exact Linked.orbit e j i hf hj hi
  | trans h1 h2 ih1 ih2 => exact Linked.trans ih2 ih1

def extreme {n k : Nat} (s : Supports n k) (p : Point R n k) : Prop :=
  p≠zero ∧ cone s p ∧
  ∀ u v, cone s u -> cone s v -> plus u v=p ->
    ∃ t : R, 0<=t ∧ t<=1 ∧ u=scale t p ∧ v=scale (1-t) p

theorem split_complement {n k : Nat} (p u v : Point R n k) (t : R)
    (h : plus u v=p) (hu : u=scale t p) : v=scale (1-t) p := by
  apply point_ext
  · intro i
    have hi := congrArg (fun p : Point R n k => p.r i) h
    have hti := congrArg (fun p : Point R n k => p.r i) hu
    simp only [plus,scale] at hi hti ⊢
    grind
  · intro e
    have hi := congrArg (fun p : Point R n k => p.a e) h
    have hti := congrArg (fun p : Point R n k => p.a e) hu
    simp only [plus,scale] at hi hti ⊢
    grind

theorem negative_nonzero {n k : Nat} (e : Fin k) : negativeRay (R:=R) (n:=n) e ≠ zero := by
  intro h
  have hh := congrArg (fun p : Point R n k => p.a e) h
  simp [negativeRay,zero] at hh
  grind

theorem ray_nonzero {n k : Nat} (s : Supports n k) (S : Mask n) (i : Fin n) (hi : S i=true) :
    ray (R:=R) s S≠zero := by
  intro h
  have hh := congrArg (fun p : Point R n k => p.r i) h
  simp [ray,zero,hi] at hh
  grind

theorem nonempty_has_member {α : Type} (ls : List α) (h : ls≠[]) : ∃ i∈ls, True := by
  cases ls with
  | nil => contradiction
  | cons i is => exact ⟨i,List.mem_cons_self,trivial⟩

theorem negative_extreme {n k : Nat} (s : Supports n k) (hne : ∀ e, s e≠[]) (e : Fin k) :
    extreme s (negativeRay (R:=R) e) := by
  refine ⟨negative_nonzero e,negative_cone s e,?_⟩
  intro u v hu hv h
  have hr : ∀ i, u.r i=0 ∧ v.r i=0 := by
    intro i
    have hi := congrArg (fun p : Point R n k => p.r i) h
    have hu0 := hu.1 i; have hv0 := hv.1 i
    simp [plus,negativeRay] at hi
    grind
  have hn : ∀ f, u.a f<=0 ∧ v.a f<=0 := by
    intro f
    obtain ⟨i,hi,_⟩ := nonempty_has_member (s f) (hne f)
    have h1 := hu.2 f i hi; have h2 := hv.2 f i hi
    have hh := hr i
    grind
  have he := congrArg (fun p : Point R n k => p.a e) h
  simp [plus,negativeRay] at he
  let t := -u.a e
  have ht : 0<=t ∧ t<=1 := by
    dsimp [t]; have := hn e; grind
  have hscale : u=scale t (negativeRay e) := by
    apply point_ext
    · intro i; have := (hr i).1; simp [scale,negativeRay]; grind
    · intro f
      by_cases hf : f=e
      · subst f; simp [scale,negativeRay,t]; grind
      · have hh := congrArg (fun p : Point R n k => p.a f) h
        simp [plus,negativeRay,hf] at hh
        have := hn f
        simp [scale,negativeRay,hf]; grind
  exact ⟨t,ht.1,ht.2,hscale,split_complement _ _ _ _ h hscale⟩

-- All tight upper bounds of a supported orbit stay tight in a cone split.
theorem supported_split_tight {n k : Nat} (s : Supports n k) (S : Mask n)
    (u v : Point R n k) (hu : cone s u) (hv : cone s v) (h : plus u v=ray s S)
    (e : Fin k) (hf : full s S e=true) (i : Fin n) (hi : i∈s e) :
    u.a e=u.r i ∧ v.a e=v.r i := by
  have hS := (full_iff s S e).1 hf i hi
  have hr := congrArg (fun p : Point R n k => p.r i) h
  have ha := congrArg (fun p : Point R n k => p.a e) h
  simp [plus,ray,hS] at hr
  simp [plus,ray,hf] at ha
  have h1 := hu.2 e i hi; have h2 := hv.2 e i hi
  grind

theorem unsupported_split_zero {n k : Nat} (s : Supports n k) (S : Mask n)
    (u v : Point R n k) (hu : cone s u) (hv : cone s v) (h : plus u v=ray s S)
    (e : Fin k) (hf : ¬full s S e=true) : u.a e=0 ∧ v.a e=0 := by
  classical
  have hh : ∃ i∈s e, ¬S i=true := by
    apply Classical.byContradiction
    intro hn
    apply hf
    rw [full_iff]
    intro i hi
    apply Classical.byContradiction
    intro hsi
    exact hn ⟨i,hi,hsi⟩
  obtain ⟨i,hi,hsi⟩ := hh
  have hr := congrArg (fun p : Point R n k => p.r i) h
  have ha := congrArg (fun p : Point R n k => p.a e) h
  simp [plus,ray,hsi] at hr
  simp [plus,ray,hf] at ha
  have h1 := hu.1 i; have h2 := hv.1 i
  have h3 := hu.2 e i hi; have h4 := hv.2 e i hi
  grind

theorem linked_split_eq {n k : Nat} (s : Supports n k) (S : Mask n)
    (u v : Point R n k) (hu : cone s u) (hv : cone s v) (h : plus u v=ray s S)
    {i j : Fin n} (hl : Linked s S i j) : u.r i=u.r j := by
  induction hl with
  | refl i => rfl
  | orbit e i j hf hi hj =>
    have h1 := (supported_split_tight s S u v hu hv h e hf i hi).1
    have h2 := (supported_split_tight s S u v hu hv h e hf j hj).1
    exact h1.symm.trans h2
  | trans _ _ h1 h2 => exact h1.trans h2

theorem connected_ray_extreme {n k : Nat} (s : Supports n k) (hne : ∀ e, s e≠[])
    (S : Mask n) (i0 : Fin n) (hi0 : S i0=true) (hc : connected s S) :
    extreme s (ray (R:=R) s S) := by
  refine ⟨ray_nonzero s S i0 hi0,ray_cone s S,?_⟩
  intro u v hu hv h
  let t := u.r i0
  have ht : 0<=t ∧ t<=1 := by
    have h1 := hu.1 i0; have h2 := hv.1 i0
    have hi := congrArg (fun p : Point R n k => p.r i0) h
    simp [plus,ray,hi0] at hi
    dsimp [t]; grind
  have hr : ∀ i, u.r i=(if S i then t else 0) := by
    intro i
    by_cases hsi : S i=true
    · have he := linked_split_eq s S u v hu hv h (hc i i0 hsi hi0)
      simpa [t,hsi] using he
    · have h1 := hu.1 i; have h2 := hv.1 i
      have he := congrArg (fun p : Point R n k => p.r i) h
      simp [plus,ray,hsi] at he
      simp [hsi]; grind
  have hscale : u=scale t (ray s S) := by
    apply point_ext
    · intro i
      rw [hr i]
      simp only [scale,ray]
      split <;> grind
    · intro e
      by_cases hf : full s S e=true
      · obtain ⟨i,hi,_⟩ := nonempty_has_member (s e) (hne e)
        have hsi := (full_iff s S e).1 hf i hi
        rw [(supported_split_tight s S u v hu hv h e hf i hi).1,hr i]
        simp [scale,ray,hsi,hf]; grind
      · rw [(unsupported_split_zero s S u v hu hv h e hf).1]
        simp [scale,ray,hf]; grind
  exact ⟨t,ht.1,ht.2,hscale,split_complement _ _ _ _ h hscale⟩

-- An extreme nonzero positive ray has connected support.
theorem ray_extreme_connected {n k : Nat} (s : Supports n k) (hne : ∀ e, s e≠[])
    (S : Mask n) (hex : extreme s (ray (R:=R) s S)) : connected s S := by
  classical
  intro i j hi hj
  apply Classical.byContradiction
  intro hlink
  let U : Mask n := fun v => S v && decide (Linked s S i v)
  let V : Mask n := fun v => S v && !decide (Linked s S i v)
  have hU : ∀ v, U v=true ↔ S v=true ∧ Linked s S i v := by intro v; simp [U]
  have hV : ∀ v, V v=true ↔ S v=true ∧ ¬Linked s S i v := by intro v; simp [V]
  have hsplit : plus (ray (R:=R) s U) (ray s V)=ray s S := by
    apply point_ext
    · intro v
      simp only [plus,ray]
      by_cases hs : S v=true <;> by_cases hl : Linked s S i v <;> simp [hU,hV,hs,hl] <;> grind
    · intro e
      simp only [plus,ray]
      by_cases hf : full s S e=true
      · obtain ⟨v,hv,_⟩ := nonempty_has_member (s e) (hne e)
        have hvS := (full_iff s S e).1 hf v hv
        by_cases hl : Linked s S i v
        · have hu : full s U e=true := by
            rw [full_iff]
            intro w hw
            exact (hU w).2 ⟨(full_iff s S e).1 hf w hw,Linked.trans hl (Linked.orbit e v w hf hv hw)⟩
          have hnv : ¬full s V e=true := by
            intro hh
            exact ((hV v).1 ((full_iff s V e).1 hh v hv)).2 hl
          simp [hf,hu,hnv]; grind
        · have hv' : full s V e=true := by
            rw [full_iff]
            intro w hw
            refine (hV w).2 ⟨(full_iff s S e).1 hf w hw,?_⟩
            intro hh
            exact hl (Linked.trans hh (Linked.orbit e w v hf hw hv))
          have hnu : ¬full s U e=true := by
            intro hh
            exact hl ((hU v).1 ((full_iff s U e).1 hh v hv)).2
          simp [hf,hv',hnu]; grind
      · have hnu : ¬full s U e=true := by
          intro hh
          apply hf
          rw [full_iff]
          intro w hw
          exact ((hU w).1 ((full_iff s U e).1 hh w hw)).1
        have hnv : ¬full s V e=true := by
          intro hh
          apply hf
          rw [full_iff]
          intro w hw
          exact ((hV w).1 ((full_iff s V e).1 hh w hw)).1
        simp [hf,hnu,hnv]; grind
  obtain ⟨t,ht0,ht1,ht,_⟩ := hex.2.2 _ _ (ray_cone s U) (ray_cone s V) hsplit
  have hu_i : U i=true := (hU i).2 ⟨hi,Linked.refl i⟩
  have hu_j : ¬U j=true := by intro hh; exact hlink ((hU j).1 hh).2
  have h1 := congrArg (fun p : Point R n k => p.r i) ht
  have h2 := congrArg (fun p : Point R n k => p.r j) ht
  simp [ray,scale,hu_i,hi] at h1
  simp [ray,scale,hu_j,hj] at h2
  grind


-- Complete extreme-ray classification from the finite conic decomposition.
theorem plus_zero_left {n k : Nat} (p : Point R n k) : plus zero p=p := by
  apply point_ext <;> intro i <;> simp [plus,zero] <;> grind

theorem scale_zero_coeff {n k : Nat} (p : Point R n k) : scale 0 p=zero := by
  apply point_ext <;> intro i <;> simp [scale,zero] <;> grind

theorem scale_zero_point {n k : Nat} (t : R) : scale t (zero (R:=R) (n:=n) (k:=k))=zero := by
  apply point_ext <;> intro i <;> simp [scale,zero] <;> grind

theorem scale_scale {n k : Nat} (t w : R) (p : Point R n k) : scale t (scale w p)=scale (t*w) p := by
  apply point_ext <;> intro i <;> simp [scale] <;> grind

theorem scale_add {n k : Nat} (t : R) (p q : Point R n k) : scale t (plus p q)=plus (scale t p) (scale t q) := by
  apply point_ext <;> intro i <;> simp [scale,plus] <;> grind

theorem scale_one {n k : Nat} (p : Point R n k) : scale 1 p=p := by
  apply point_ext <;> intro i <;> simp [scale] <;> grind

theorem sumTerms_cone {n k : Nat} (s : Supports n k) (ts : List (R × Point R n k))
    (h : ∀ q∈ts, 0<=q.1 ∧ cone s q.2) : cone s (sumTerms ts) := by
  induction ts with
  | nil => exact cone_zero s
  | cons q qs ih =>
    obtain ⟨t,p⟩:=q
    have h1 := h (t,p) List.mem_cons_self
    have h2 := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    exact cone_plus s _ _ (cone_scale s p t h1.2 h1.1) h2

theorem positive_div {x y : R} (hx : 0<x) (hy : 0<y) : 0<x/y := by
  have hyne : y≠0 := by grind
  have h := Field.div_mul_cancel (x:=x) hyne
  by_cases hp : 0<x/y
  · exact hp
  · have hh := OrderedRing.mul_nonneg (show 0<=-(x/y) by grind) (show 0<=y by grind)
    grind

theorem extreme_term {n k : Nat} (s : Supports n k) (p : Point R n k) (hex : extreme s p)
    (ts : List (R × Point R n k)) (hs : p=sumTerms ts)
    (h : ∀ q∈ts, 0<=q.1 ∧ cone s q.2) :
    ∃ q∈ts, ∃ t : R, 0<t ∧ p=scale t q.2 := by
  induction ts with
  | nil => exact False.elim (hex.1 hs)
  | cons q qs ih =>
    obtain ⟨w,g⟩:=q
    have h1 := h (w,g) List.mem_cons_self
    have h2 : ∀ q∈qs, 0<=q.1 ∧ cone s q.2 := fun q hq => h q (List.mem_cons_of_mem _ hq)
    have he : p=plus (scale w g) (sumTerms qs) := hs
    by_cases hz : scale w g=zero
    · rw [hz,plus_zero_left] at he
      obtain ⟨q,hq,t,ht,hp⟩ := ih he h2
      exact ⟨q,List.mem_cons_of_mem _ hq,t,ht,hp⟩
    · have hw : 0<w := by
        have hn : w≠0 := by intro hh; subst w; exact hz (scale_zero_coeff g)
        have := h1.1
        grind
      obtain ⟨a,ha,_,hscale,_⟩ := hex.2.2 _ _ (cone_scale s g w h1.2 h1.1) (sumTerms_cone s qs h2) he.symm
      have ha' : 0<a := by
        have hne : a≠0 := by intro hh; subst a; rw [scale_zero_coeff] at hscale; exact hz hscale
        grind
      have han : a≠0 := by grind
      have hmul := Field.div_mul_cancel (x:=(1:R)) han
      have hmulw : (1/a)*w=w/a := by grind
      have hp := congrArg (scale (1/a)) hscale
      rw [scale_scale,scale_scale,hmul,scale_one,hmulw] at hp
      exact ⟨(w,g),List.mem_cons_self,w/a,positive_div hw ha',hp.symm⟩

theorem extreme_scale_down {n k : Nat} (s : Supports n k) (g : Point R n k) (t : R)
    (ht : 0<t) (hg : cone s g) (he : extreme s (scale t g)) : extreme s g := by
  have htne : t≠0 := by grind
  have hti := Field.div_mul_cancel (x:=(1:R)) htne
  refine ⟨?_,hg,?_⟩
  · intro h; rw [h,scale_zero_point] at he; exact he.1 rfl
  · intro u v hu hv h
    have hsplit : plus (scale t u) (scale t v)=scale t g := by rw [←scale_add,h]
    obtain ⟨a,ha0,ha1,h1,h2⟩ := he.2.2 _ _
      (cone_scale s u t hu (by grind)) (cone_scale s v t hv (by grind)) hsplit
    have he1 := congrArg (scale (1/t)) h1
    have he2 := congrArg (scale (1/t)) h2
    rw [scale_scale,hti,scale_one,scale_scale,scale_scale] at he1 he2
    have hcoeff1 : (1/t)*a*t=a := by grind
    have hcoeff2 : (1/t)*(1-a)*t=1-a := by grind
    rw [hcoeff1] at he1
    rw [hcoeff2] at he2
    exact ⟨a,ha0,ha1,he1,he2⟩

theorem extreme_scale_up {n k : Nat} (s : Supports n k) (g : Point R n k) (t : R)
    (ht : 0<t) (he : extreme s g) : extreme s (scale t g) := by
  have htne : t≠0 := by grind
  have hti := Field.div_mul_cancel (x:=(1:R)) htne
  have hinv := positive_div (x:=(1:R)) (y:=t) (by grind) ht
  have hh : scale (1/t) (scale t g)=g := by rw [scale_scale,hti,scale_one]
  have he' : extreme s (scale (1/t) (scale t g)) := by rw [hh]; exact he
  exact extreme_scale_down s (scale t g) (1/t) hinv
    (cone_scale s g t he.2.1 (by grind)) he'

theorem ray_nonempty {n k : Nat} (s : Supports n k) (hne : ∀ e, s e≠[])
    (S : Mask n) (h : ray (R:=R) s S≠zero) : ∃ i, S i=true := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  apply point_ext
  · intro i
    have hi : ¬S i=true := fun hh => hn ⟨i,hh⟩
    simp [ray,zero,hi]
  · intro e
    obtain ⟨i,hi,_⟩ := nonempty_has_member (s e) (hne e)
    have hf : ¬full s S e=true := by intro hh; exact hn ⟨i,(full_iff s S e).1 hh i hi⟩
    simp [ray,zero,hf]

theorem extreme_iff {n k : Nat} (s : Supports n k) (hne : ∀ e, s e≠[])
    (p : Point R n k) : extreme s p ↔
    (∃ (t : R) (e : Fin k), 0<t ∧ p=scale t (negativeRay e)) ∨
    (∃ (t : R) (S : Mask n), 0<t ∧ (∃ i, S i=true) ∧ connected s S ∧ p=scale t (ray s S)) := by
  constructor
  · intro he
    obtain ⟨ts,hs,h⟩ := conic_generation s hne p he.2.1
    have hc : ∀ q∈ts, 0<=q.1 ∧ cone s q.2 := by
      intro q hq
      obtain ⟨ht,hg⟩:=h q hq
      refine ⟨ht,?_⟩
      rcases hg with ⟨S,hS⟩ | ⟨e,he⟩
      · rw [hS]; exact ray_cone s S
      · rw [he]; exact negative_cone s e
    obtain ⟨q,hq,t,ht,hp⟩ := extreme_term s p he ts hs hc
    have he' : extreme s (scale t q.2) := hp ▸ he
    have hex := extreme_scale_down s q.2 t ht (hc q hq).2 he'
    rcases (h q hq).2 with ⟨S,hS⟩ | ⟨e,he⟩
    · rw [hS] at hp hex
      exact Or.inr ⟨t,S,ht,ray_nonempty s hne S hex.1,ray_extreme_connected s hne S hex,hp⟩
    · rw [he] at hp
      exact Or.inl ⟨t,e,ht,hp⟩
  · intro h
    rcases h with ⟨t,e,ht,hp⟩ | ⟨t,S,ht,⟨i,hi⟩,hc,hp⟩
    · rw [hp]; exact extreme_scale_up s _ t ht (negative_extreme s hne e)
    · rw [hp]; exact extreme_scale_up s _ t ht (connected_ray_extreme s hne S i hi hc)

#print axioms conic_generation
#print axioms negative_extreme
#print axioms connected_ray_extreme
#print axioms ray_extreme_connected
#print axioms extreme_iff

-- Matrix-coordinate isomorphism: a genuine partition of unordered off-diagonal
-- pairs, including the source's row/column and rectangle-diagonal orbits.
structure OrbitSpec (n k : Nat) where
  off : Fin n -> Fin n -> Option (Fin k)
  supp : Supports n k
  diag : ∀ i, off i i=none
  sym : ∀ i j, off i j=off j i
  total : ∀ i j, i≠j -> ∃ e, off i j=some e
  incident : ∀ i e, i∈supp e ↔ ∃ j, off i j=some e
  nonempty : ∀ e, supp e≠[]

abbrev Mat (R : Type) (n : Nat) := Fin n -> Fin n -> R

def vsum : {n : Nat} -> (Fin n -> R) -> R
  | 0,_ => 0
  | n+1,f => f 0+vsum (fun i : Fin n => f i.succ)

theorem vsum_add {n : Nat} (f g : Fin n -> R) : vsum (fun i => f i+g i)=vsum f+vsum g := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_scale {n : Nat} (t : R) (f : Fin n -> R) : vsum (fun i => t*f i)=t*vsum f := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_zero (n : Nat) : vsum (fun _ : Fin n => (0:R))=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [vsum,ih]; grind

theorem vsum_delta {n : Nat} (f : Fin n -> R) (j : Fin n) :
    vsum (fun i => if i=j then f i else 0)=f j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [vsum,Fin.succ_ne_zero,vsum_zero]; grind
    · simp only [vsum,Ne.symm (Fin.succ_ne_zero j),ite_false,Fin.succ_inj]
      rw [ih (fun i => f i.succ) j]; grind

def rowSum {n : Nat} (M : Mat R n) (i : Fin n) : R := vsum (M i)
def offValue {n k : Nat} (o : OrbitSpec n k) (p : Point R n k) (i j : Fin n) : R :=
  match o.off i j with | none => 0 | some e => p.a e

def reconstruct {n k : Nat} (o : OrbitSpec n k) (c : R) (p : Point R n k) : Mat R n := fun i j =>
  offValue o p i j+(if j=i then c*p.r i-vsum (offValue o p i) else 0)

def sameOrbit {n k : Nat} (o : OrbitSpec n k) (M : Mat R n) : Prop :=
  ∀ i j u v e, o.off i j=some e -> o.off u v=some e -> M i j=M u v

def matrixCone {n k : Nat} (o : OrbitSpec n k) (c : R) (M : Mat R n) : Prop :=
  (∀ i j, M i j=M j i) ∧ sameOrbit o M ∧ (∀ i, 0<=rowSum M i) ∧
  (∀ i j, i≠j -> c*M i j<=rowSum M i)

theorem reconstruct_row {n k : Nat} (o : OrbitSpec n k) (c : R) (p : Point R n k) (i : Fin n) :
    rowSum (reconstruct o c p) i=c*p.r i := by
  unfold rowSum reconstruct
  rw [vsum_add,vsum_delta]
  grind

theorem off_some_ne {n k : Nat} (o : OrbitSpec n k) (i j : Fin n) (e : Fin k)
    (h : o.off i j=some e) : i≠j := by
  intro he; subst j; rw [o.diag] at h; contradiction

theorem reconstruct_off {n k : Nat} (o : OrbitSpec n k) (c : R) (p : Point R n k)
    (i j : Fin n) (e : Fin k) (h : o.off i j=some e) : reconstruct o c p i j=p.a e := by
  have hn := off_some_ne o i j e h
  simp [reconstruct,offValue,h,Ne.symm hn]; grind

theorem reconstruct_sym {n k : Nat} (o : OrbitSpec n k) (c : R) (p : Point R n k) (i j : Fin n) :
    reconstruct o c p i j=reconstruct o c p j i := by
  by_cases h : i=j
  · subst j; rfl
  · obtain ⟨e,he⟩ := o.total i j h
    have hh : o.off j i=some e := (o.sym j i).trans he
    rw [reconstruct_off o c p i j e he,reconstruct_off o c p j i e hh]

theorem positive_cancel_le (c x y : R) (hc : 0<c) (h : c*x<=c*y) : x<=y := by
  by_cases hxy : x<=y
  · exact hxy
  · have hh := OrderedRing.mul_pos hc (show 0<x-y by grind)
    grind

theorem reconstruct_cone_iff {n k : Nat} (o : OrbitSpec n k) (c : R) (hc : 0<c) (p : Point R n k) :
    matrixCone o c (reconstruct o c p) ↔ cone o.supp p := by
  constructor
  · intro hm
    constructor
    · intro i
      have hh := hm.2.2.1 i
      rw [reconstruct_row] at hh
      exact positive_cancel_le c 0 (p.r i) hc (by grind)
    · intro e i hi
      obtain ⟨j,hj⟩ := (o.incident i e).1 hi
      have hh := hm.2.2.2 i j (off_some_ne o i j e hj)
      rw [reconstruct_off o c p i j e hj,reconstruct_row] at hh
      exact positive_cancel_le c (p.a e) (p.r i) hc hh
  · intro hp
    refine ⟨reconstruct_sym o c p,?_,?_,?_⟩
    · intro i j u v e hi hu
      rw [reconstruct_off o c p i j e hi,reconstruct_off o c p u v e hu]
    · intro i; rw [reconstruct_row]
      exact OrderedRing.mul_nonneg (by grind) (hp.1 i)
    · intro i j hij
      obtain ⟨e,he⟩ := o.total i j hij
      rw [reconstruct_off o c p i j e he,reconstruct_row]
      have h := hp.2 e i ((o.incident i e).2 ⟨j,he⟩)
      have hh := OrderedRing.mul_nonneg (show 0<=c by grind) (show 0<=p.r i-p.a e by grind)
      grind

theorem matrix_eq_from_rows_off {n : Nat} (M N : Mat R n)
    (hr : ∀ i, rowSum M i=rowSum N i) (ho : ∀ i j, i≠j -> M i j=N i j) : M=N := by
  funext i j
  by_cases hij : i=j
  · subst j
    have he : M i=(fun j => N i j+(if j=i then M i i-N i i else 0)) := by
      funext j
      by_cases hj : j=i
      · subst j; simp; grind
      · simp [hj,ho i j (Ne.symm hj)]; grind
    have hh := hr i
    unfold rowSum at hh
    rw [he,vsum_add,vsum_delta] at hh
    grind
  · exact ho i j hij

theorem reconstruct_injective {n k : Nat} (o : OrbitSpec n k) (c : R) (hc : 0<c) (p q : Point R n k)
    (h : reconstruct o c p=reconstruct o c q) : p=q := by
  apply point_ext
  · intro i
    have hh := congrArg (fun M => rowSum M i) h
    rw [reconstruct_row,reconstruct_row] at hh
    have h1 := positive_cancel_le c (p.r i) (q.r i) hc (by grind)
    have h2 := positive_cancel_le c (q.r i) (p.r i) hc (by grind)
    grind
  · intro e
    obtain ⟨i,hi,_⟩ := nonempty_has_member (o.supp e) (o.nonempty e)
    obtain ⟨j,hj⟩ := (o.incident i e).1 hi
    have hh := congrArg (fun M => M i j) h
    rw [reconstruct_off o c p i j e hj,reconstruct_off o c q i j e hj] at hh
    exact hh

theorem reconstruct_surjective {n k : Nat} (o : OrbitSpec n k) (c : R) (hc : 0<c)
    (M : Mat R n) (hm : sameOrbit o M) : ∃ p : Point R n k, reconstruct o c p=M := by
  classical
  have hex : ∀ e, ∃ i j, o.off i j=some e := by
    intro e
    obtain ⟨i,hi,_⟩ := nonempty_has_member (o.supp e) (o.nonempty e)
    obtain ⟨j,hj⟩ := (o.incident i e).1 hi
    exact ⟨i,j,hj⟩
  let irep : Fin k -> Fin n := fun e => Classical.choose (hex e)
  let jrep : Fin k -> Fin n := fun e => Classical.choose (Classical.choose_spec (hex e))
  have hrep : ∀ e, o.off (irep e) (jrep e)=some e := fun e => Classical.choose_spec (Classical.choose_spec (hex e))
  let p : Point R n k := ⟨fun i => rowSum M i/c,fun e => M (irep e) (jrep e)⟩
  refine ⟨p,matrix_eq_from_rows_off _ _ ?_ ?_⟩
  · intro i; rw [reconstruct_row]; dsimp [p]
    have hne : c≠0 := by grind
    have hh := Field.div_mul_cancel (x:=rowSum M i) hne
    grind
  · intro i j hij
    obtain ⟨e,he⟩ := o.total i j hij
    rw [reconstruct_off o c p i j e he]
    exact hm (irep e) (jrep e) i j e (hrep e) he

theorem reconstruct_plus {n k : Nat} (o : OrbitSpec n k) (c : R) (p q : Point R n k) :
    reconstruct o c (plus p q)=fun i j => reconstruct o c p i j+reconstruct o c q i j := by
  apply matrix_eq_from_rows_off
  · intro i
    rw [reconstruct_row]
    unfold rowSum
    rw [vsum_add]
    change c*(p.r i+q.r i)=rowSum (reconstruct o c p) i+rowSum (reconstruct o c q) i
    rw [reconstruct_row,reconstruct_row]; grind
  · intro i j hij
    obtain ⟨e,he⟩ := o.total i j hij
    rw [reconstruct_off o c (plus p q) i j e he]
    change p.a e+q.a e=reconstruct o c p i j+reconstruct o c q i j
    rw [reconstruct_off o c p i j e he,reconstruct_off o c q i j e he]

theorem reconstruct_scale {n k : Nat} (o : OrbitSpec n k) (c t : R) (p : Point R n k) :
    reconstruct o c (scale t p)=fun i j => t*reconstruct o c p i j := by
  apply matrix_eq_from_rows_off
  · intro i
    rw [reconstruct_row]
    unfold rowSum
    rw [vsum_scale]
    change c*(t*p.r i)=t*rowSum (reconstruct o c p) i
    rw [reconstruct_row]; grind
  · intro i j hij
    obtain ⟨e,he⟩ := o.total i j hij
    rw [reconstruct_off o c (scale t p) i j e he]
    change t*p.a e=t*reconstruct o c p i j
    rw [reconstruct_off o c p i j e he]

#print axioms reconstruct_row
#print axioms reconstruct_cone_iff
#print axioms reconstruct_injective
#print axioms reconstruct_surjective
#print axioms reconstruct_plus
#print axioms reconstruct_scale

-- The matrix cone, not just its coordinate representation, has these rays.
def mzero {n : Nat} : Mat R n := fun _ _ => 0
def mplus {n : Nat} (M N : Mat R n) : Mat R n := fun i j => M i j+N i j
def mscale {n : Nat} (t : R) (M : Mat R n) : Mat R n := fun i j => t*M i j
def matrixExtreme {n k : Nat} (o : OrbitSpec n k) (c : R) (M : Mat R n) : Prop :=
  M≠mzero ∧ matrixCone o c M ∧
  ∀ U V, matrixCone o c U -> matrixCone o c V -> mplus U V=M ->
    ∃ t : R, 0<=t ∧ t<=1 ∧ U=mscale t M ∧ V=mscale (1-t) M

theorem reconstruct_zero {n k : Nat} (o : OrbitSpec n k) (c : R) :
    reconstruct o c (zero (R:=R))=mzero := by
  have h : ∀ i j, offValue o (zero (R:=R)) i j=0 := by
    intro i j; unfold offValue; split <;> rfl
  have hh : ∀ i, vsum (offValue o (zero (R:=R)) i)=0 := by
    intro i
    have he : offValue o (zero (R:=R)) i=fun _ => 0 := by funext j; exact h i j
    rw [he,vsum_zero]
  funext i j
  change offValue o (zero (R:=R)) i j+(if j=i then c*(zero (R:=R)).r i-vsum (offValue o (zero (R:=R)) i) else 0)=0
  rw [h,hh]
  simp [zero]; split <;> grind

theorem reconstruct_extreme_iff {n k : Nat} (o : OrbitSpec n k) (c : R) (hc : 0<c)
    (p : Point R n k) : matrixExtreme o c (reconstruct o c p) ↔ extreme o.supp p := by
  constructor
  · intro hm
    refine ⟨?_,(reconstruct_cone_iff o c hc p).1 hm.2.1,?_⟩
    · intro hz; rw [hz,reconstruct_zero] at hm; exact hm.1 rfl
    · intro u v hu hv he
      have hsum : mplus (reconstruct o c u) (reconstruct o c v)=reconstruct o c p := by
        rw [←he,reconstruct_plus]; rfl
      obtain ⟨t,ht,ht1,hu',hv'⟩ := hm.2.2 _ _
        ((reconstruct_cone_iff o c hc u).2 hu) ((reconstruct_cone_iff o c hc v).2 hv) hsum
      refine ⟨t,ht,ht1,reconstruct_injective o c hc u _ ?_,reconstruct_injective o c hc v _ ?_⟩
      · rw [reconstruct_scale]; exact hu'
      · rw [reconstruct_scale]; exact hv'
  · intro hp
    refine ⟨?_,(reconstruct_cone_iff o c hc p).2 hp.2.1,?_⟩
    · intro hz
      apply hp.1
      apply reconstruct_injective o c hc
      rw [reconstruct_zero]; exact hz
    · intro U V hU hV hsum
      obtain ⟨u,hu⟩ := reconstruct_surjective o c hc U hU.2.1
      obtain ⟨v,hv⟩ := reconstruct_surjective o c hc V hV.2.1
      have hu' : cone o.supp u := (reconstruct_cone_iff o c hc u).1 (hu ▸ hU)
      have hv' : cone o.supp v := (reconstruct_cone_iff o c hc v).1 (hv ▸ hV)
      have hsum' : plus u v=p := by
        apply reconstruct_injective o c hc
        rw [reconstruct_plus,hu,hv]; exact hsum
      obtain ⟨t,ht,ht1,he,he'⟩ := hp.2.2 u v hu' hv' hsum'
      refine ⟨t,ht,ht1,?_,?_⟩
      · rw [←hu,he,reconstruct_scale]; rfl
      · rw [←hv,he',reconstruct_scale]; rfl

theorem matrix_extreme_iff {n k : Nat} (o : OrbitSpec n k) (c : R) (hc : 0<c)
    (M : Mat R n) : matrixExtreme o c M ↔
    (∃ (t : R) (e : Fin k), 0<t ∧ M=mscale t (reconstruct o c (negativeRay e))) ∨
    (∃ (t : R) (S : Mask n), 0<t ∧ (∃ i, S i=true) ∧ connected o.supp S ∧
      M=mscale t (reconstruct o c (ray o.supp S))) := by
  constructor
  · intro hm
    obtain ⟨p,hp⟩ := reconstruct_surjective o c hc M hm.2.1.2.1
    have he := (reconstruct_extreme_iff o c hc p).1 (hp ▸ hm)
    rcases (extreme_iff o.supp o.nonempty p).1 he with ⟨t,e,ht,h⟩ | ⟨t,S,ht,hn,hc',h⟩
    · left; refine ⟨t,e,ht,?_⟩; rw [←hp,h,reconstruct_scale]; rfl
    · right; refine ⟨t,S,ht,hn,hc',?_⟩; rw [←hp,h,reconstruct_scale]; rfl
  · intro h
    rcases h with ⟨t,e,ht,h⟩ | ⟨t,S,ht,hn,hc',h⟩
    · rw [h]; change matrixExtreme o c (fun i j => t*reconstruct o c (negativeRay e) i j)
      rw [←reconstruct_scale]
      exact (reconstruct_extreme_iff o c hc _).2 ((extreme_iff o.supp o.nonempty _).2 (Or.inl ⟨t,e,ht,rfl⟩))
    · rw [h]; change matrixExtreme o c (fun i j => t*reconstruct o c (ray o.supp S) i j)
      rw [←reconstruct_scale]
      exact (reconstruct_extreme_iff o c hc _).2 ((extreme_iff o.supp o.nonempty _).2 (Or.inr ⟨t,S,ht,hn,hc',rfl⟩))

#print axioms reconstruct_zero
#print axioms reconstruct_extreme_iff
#print axioms matrix_extreme_iff
end BZeroCone74
