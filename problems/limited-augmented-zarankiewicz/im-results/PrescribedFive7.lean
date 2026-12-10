import Std

namespace PrescribedFive

-- Literal geometry for arbitrary row and column types.
def Admissible {R C : Type} (O : R → C → Prop) (r : R) (c : C) (s : R) (d : C) : Prop :=
  (r ≠ s → c ≠ d → ¬ (O r d ∧ O s c)) ∧
  ∀ k l, k ≠ r → k ≠ s → l ≠ c → l ≠ d →
    ¬ (O k l ∧ O k c ∧ O k d ∧ O r l ∧ O s l)

def Compatible {R C : Type} (O : R → C → Prop) (H : C → C → C → Prop)
    (r : R) (c : C) (s : R) (d : C) : Prop :=
  (c = d → ∀ l, l ≠ c → ¬ (O r l ∧ O s l)) ∧
  (c ≠ d → ¬ (O r d ∧ O s c)) ∧
  (c ≠ d → ∀ l, l ≠ c → l ≠ d → O r l → O s l → ¬ H c d l)

-- If H contains the triple shadows of all rows, compatible ports suffice.
theorem shadow_sufficient {R C : Type} (O : R → C → Prop) (H : C → C → C → Prop)
    (hc : ∀ k c d l, c ≠ d → l ≠ c → l ≠ d → O k c → O k d → O k l → H c d l)
    (r : R) (c : C) (s : R) (d : C) (h : Compatible O H r c s d) : Admissible O r c s d := by
  refine ⟨fun _ hcd => h.2.1 hcd, ?_⟩
  intro k l _ _ hlc hld hx
  rcases Classical.em (c = d) with he | hne
  · exact h.1 he l hlc ⟨hx.2.2.2.1,hx.2.2.2.2⟩
  · exact h.2.2 hne l hlc hld hx.2.2.2.1 hx.2.2.2.2 (hc k c d l hne hlc hld hx.2.1 hx.2.2.1 hx.1)

-- Recurrent support and recurrent triples have witnesses outside the two endpoint rows.
theorem shadow_necessary {R C : Type} (O : R → C → Prop) (H : C → C → C → Prop)
    (r : R) (c : C) (s : R) (d : C) (hrs : r ≠ s)
    (hr : ∀ l, O r c → O r l → ∃ k, k ≠ r ∧ k ≠ s ∧ O k c ∧ O k l)
    (hh : ∀ l, H c d l → ∃ k, k ≠ r ∧ k ≠ s ∧ O k c ∧ O k d ∧ O k l)
    (hoc : O r c) (h : Admissible O r c s d) : Compatible O H r c s d := by
  refine ⟨?_, fun hcd => h.1 hrs hcd, ?_⟩
  · intro he l hl hx
    obtain ⟨k,hkr,hks,hkc,hkl⟩ := hr l hoc hx.1
    subst d
    exact h.2 k l hkr hks hl hl ⟨hkl,hkc,hkc,hx.1,hx.2⟩
  · intro _ l hlc hld hrl hsl hh'
    obtain ⟨k,hkr,hks,hkc,hkd,hkl⟩ := hh l hh'
    exact h.2 k l hkr hks hlc hld ⟨hkl,hkc,hkd,hrl,hsl⟩

-- A horizontal pair in a singleton row cannot lie in a recurrent occupied support.
theorem no_horizontal {R C : Type} (O : R → C → Prop)
    (r k : R) (c d b : C) (hkr : k ≠ r) (hbc : b ≠ c) (hbd : b ≠ d)
    (hkb : O k b) (hkc : O k c) (hkd : O k d) (hrb : O r b) :
    ¬ Admissible O r c r d := by
  intro h
  exact h.2 k b hkr hkr hbc hbd ⟨hkb,hkc,hkd,hrb,hrb⟩

-- Shrinking endpoint-row supports retains the same shadow certificate.
theorem compatible_mono {R C : Type} (O O' : R → C → Prop) (H : C → C → C → Prop)
    (r : R) (c : C) (s : R) (d : C) (hm : ∀ r c, O' r c → O r c)
    (h : Compatible O H r c s d) : Compatible O' H r c s d := by
  refine ⟨?_, ?_, ?_⟩
  · intro he l hl hx
    exact h.1 he l hl ⟨hm r l hx.1, hm s l hx.2⟩
  · intro he hx
    exact h.2.1 he ⟨hm r d hx.1,hm s c hx.2⟩
  · intro he l hlc hld hrl hsl
    exact h.2.2 he l hlc hld (hm r l hrl) (hm s l hsl)

-- The masks and bit order agree with the manuscript.
abbrev Port := Nat × Nat
abbrev RowType := Nat × Nat

def cols : List Nat := List.range 5
def tripleMasks : List Nat := [7, 11, 19, 13, 21, 25, 14, 22, 26, 28]
def test (s c : Nat) : Bool := s.testBit c
def subset (s t : Nat) : Bool := s &&& t == s
def allowed (h s : Nat) : Bool := s > 0 && s < 32 &&
  (tripleMasks.zipIdx).all (fun (t,i) => !(subset t s) || test h i)
def supports (h : Nat) : List Nat := (List.range 32).filter (allowed h)
def rowTypes (h : Nat) : List RowType := (supports h).flatMap (fun s => cols.filterMap (fun b => if test s b then some (s,b) else none))
def ports (h : Nat) : List Port := (supports h).flatMap (fun s => cols.filterMap (fun c => if test s c && s != 2^c then some (s,c) else none))
def hasTriple (h a b c : Nat) : Bool :=
  (tripleMasks.zipIdx).any (fun (t,i) => t == (2^a ||| 2^b ||| 2^c) && test h i)
def compatible (h : Nat) (u v : Port) : Bool :=
  let (s,c) := u; let (t,d) := v
  if c == d then (s &&& t) == 2^c else
    !(test s d && test t c) &&
      cols.all (fun l => l == c || l == d || !(test (s &&& t) l && hasTriple h c d l))

structure Cert where
  h : Nat
  D : Nat
  a : List Nat
  y : List Nat
  deriving Repr, Inhabited

def certs : List Cert := [
  ⟨0, 2, [1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]⟩,
  ⟨1, 3, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]⟩,
  ⟨3, 6, [5, 5, 4, 4, 4], [5, 5, 4, 5, 4, 5, 2, 2, 3, 4, 5, 4, 5, 2, 2, 3, 4, 4, 4, 5, 4, 5, 4, 4, 4, 4]⟩,
  ⟨7, 6, [5, 5, 4, 4, 4], [5, 5, 4, 5, 4, 5, 2, 2, 3, 4, 5, 4, 5, 2, 2, 3, 4, 4, 4, 5, 4, 5, 2, 2, 3, 4, 4, 4, 4]⟩,
  ⟨11, 3, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2]⟩,
  ⟨12, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2]⟩,
  ⟨13, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2]⟩,
  ⟨15, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 0, 1, 2, 2, 2, 2, 0, 0, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2]⟩,
  ⟨30, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2]⟩,
  ⟨31, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 0, 0, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2]⟩,
  ⟨63, 1, [0, 1, 1, 1, 1], [1, 0, 1, 0, 1, 1, 1, 0, 0, 1, 0, 1, 1, 1, 0, 0, 1, 1, 1, 0, 0, 1, 0, 1, 1, 1, 0, 0, 1, 1, 1, 0, 0, 1, 1, 1, 0, 0]⟩,
  ⟨75, 4, [3, 3, 3, 3, 3], [3, 3, 3, 3, 3, 3, 1, 1, 1, 3, 3, 3, 3, 1, 1, 1, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3, 3, 3, 3]⟩,
  ⟨76, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2]⟩,
  ⟨77, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 0, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2]⟩,
  ⟨79, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 0, 1, 2, 2, 2, 2, 0, 0, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2]⟩,
  ⟨86, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2]⟩,
  ⟨87, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 0, 0, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2]⟩,
  ⟨94, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2]⟩,
  ⟨95, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 0, 0, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2]⟩,
  ⟨116, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨117, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨119, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨127, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨222, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2]⟩,
  ⟨223, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 0, 0, 0, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 2, 2]⟩,
  ⟨235, 8, [9, 9, 9, 9, 8], [9, 9, 9, 9, 9, 9, 4, 4, 4, 9, 9, 9, 9, 4, 4, 4, 9, 9, 4, 5, 4, 4, 4, 4, 3, 3, 3, 3, 8, 9, 8, 9, 8, 9, 4, 4, 5, 8, 9, 4, 4, 5]⟩,
  ⟨236, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨237, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨239, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨254, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1]⟩,
  ⟨255, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 2, 2, 1, 1, 1]⟩,
  ⟨507, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1]⟩,
  ⟨511, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]⟩,
  ⟨1023, 2, [2, 2, 2, 2, 2], [2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 2, 2, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]⟩
]

def price (c : Cert) (p : Port) : Nat := c.y[(ports c.h).idxOf p]!
def rowPrice (c : Cert) (r : RowType) : Nat := ((cols.filter (fun j => j != r.2 && test r.1 j)).map (fun j => price c (r.1,j))).sum

def check (c : Cert) : Bool :=
  c.D > 0 && c.a.length == 5 && c.y.length == (ports c.h).length &&
  2*c.a.sum <= 11*c.D &&
  (rowTypes c.h).all (fun r => rowPrice c r <= c.a[r.2]!) &&
  (ports c.h).all (fun u => (ports c.h).all (fun v => !compatible c.h u v || c.D <= price c u + price c v))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem cert_check : certs.all check = true := by decide +kernel

theorem universal_prices_check : certs.all (fun c => c.a.all (fun a => 8*a <= 9*c.D)) = true := by decide +kernel

theorem certificate_prices (c : Cert) (hc : c ∈ certs) :
    0 < c.D ∧ 2*c.a.sum ≤ 11*c.D ∧
    (∀ r ∈ rowTypes c.h, rowPrice c r ≤ c.a[r.2]!) ∧
    (∀ u ∈ ports c.h, ∀ v ∈ ports c.h, compatible c.h u v = true → c.D ≤ price c u + price c v) := by
  have h := List.all_eq_true.mp cert_check c hc
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.or_eq_true] at h
  refine ⟨h.1.1.1.1.1, h.1.1.2, h.1.2, ?_⟩
  intro u hu v hv hc'
  rcases h.2 u hu v hv with hx | hx
  · simp [hc'] at hx
  · exact hx

-- Verify the complete 1024-shadow coverage by the 120 column permutations.
def permute : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, xs => xs.flatMap (fun x => (permute k (xs.filter (· != x))).map (x :: ·))

def permutations : List (List Nat) := permute 5 cols

def permMask (s : Nat) (p : List Nat) : Nat :=
  (cols.filter (fun j => test s j)).foldl (fun g j => g ||| 2^(p[j]!)) 0

def transform (h : Nat) (p : List Nat) : Nat :=
  ((List.range 10).filter (fun i => test h i)).foldl
    (fun g i => g ||| 2^(tripleMasks.idxOf (permMask tripleMasks[i]! p))) 0

theorem permutations_check : permutations.all (fun p => p.length == 5 && p.Nodup && p.all (fun i => i < 5)) = true := by decide +kernel

def images : List Nat := certs.flatMap (fun c => permutations.map (transform c.h))
def orbitCheck : Bool := images.foldl (fun mask h => mask ||| 2^h) 0 == 2^1024 - 1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem orbit_check : orbitCheck = true := by decide +kernel

-- Generic price summation, abstracting away the finite geometry.
theorem sum_le_of_pointwise (l : List Nat) (f g : Nat → Nat) (h : ∀ i ∈ l, f i ≤ g i) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem pair_price_bound {P : Type} (pairs : List (P × P)) (y : P → Nat) (D : Nat)
    (h : ∀ p ∈ pairs, D ≤ y p.1 + y p.2) :
    D * pairs.length ≤ (pairs.map (fun p => y p.1 + y p.2)).sum := by
  induction pairs with
  | nil => simp
  | cons p t ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.length_cons, Nat.mul_succ, List.map_cons, List.sum_cons]
    omega

theorem row_price_bound {R : Type} (rows : List R) (cost a : R → Nat)
    (h : ∀ r ∈ rows, cost r ≤ a r) :
    (rows.map cost).sum ≤ (rows.map a).sum := by
  induction rows with
  | nil => simp
  | cons r t ih =>
    have hr := h r (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem dual_sound {P R : Type} (pairs : List (P × P)) (rows : List R)
    (y : P → Nat) (cost a : R → Nat) (D : Nat)
    (hp : ∀ p ∈ pairs, D ≤ y p.1 + y p.2)
    (hr : ∀ r ∈ rows, cost r ≤ a r)
    (balance : (pairs.map (fun p => y p.1 + y p.2)).sum = (rows.map cost).sum) :
    D * pairs.length ≤ (rows.map a).sum := by
  have p := pair_price_bound pairs y D hp
  have r := row_price_bound rows cost a hr
  omega

-- Scaled arithmetic conclusion for a uniform distribution (k rows per column).
theorem uniform_bound (D N k A : Nat) (hD : 0 < D)
    (h1 : D*N ≤ A*k) (h2 : 2*A ≤ 11*D) : 2*N ≤ 11*k := by
  have h3 : 2*(D*N) ≤ 2*(A*k) := Nat.mul_le_mul_left 2 h1
  have h4 : (2*A)*k ≤ (11*D)*k := Nat.mul_le_mul_right k h2
  have h5 : D*(2*N) ≤ D*(11*k) := by
    calc
      D*(2*N) = 2*(D*N) := by ac_rfl
      _ ≤ 2*(A*k) := h3
      _ = (2*A)*k := by ac_rfl
      _ ≤ (11*D)*k := h4
      _ = D*(11*k) := by ac_rfl
  exact Nat.le_of_mul_le_mul_left h5 hD

-- A certificate for the normalized 8-row module. The port balances are checked directly.
structure Module where
  h : Nat
  rows : List (RowType × Nat)
  edges : List ((Port × Port) × Nat)
  deriving Repr

def rowCount (m : Module) (b : Nat) : Nat := (m.rows.map (fun ((_,j),r) => if b == j then r else 0)).sum
def available (m : Module) (p : Port) : Nat := (m.rows.map (fun ((s,b),r) => if s == p.1 && p.2 != b && test s p.2 then r else 0)).sum
def used (m : Module) (p : Port) : Nat := (m.edges.map (fun ((u,v),e) => (if u == p then e else 0)+(if v == p then e else 0))).sum
def moduleCheck (m : Module) : Bool :=
  m.rows.all (fun (r,_) => (rowTypes m.h).contains r) &&
  m.edges.all (fun ((u,v),_) => (ports m.h).contains u && (ports m.h).contains v && compatible m.h u v) &&
  (ports m.h).all (fun p => available m p == used m p)
def unequalModule : Module := ⟨430, [((13,0),3),((22,1),3),((27,0),1),((27,1),1)],
  [(((13,2),(27,1)),1),(((13,2),(27,4)),2),(((13,3),(22,4)),3),(((22,2),(27,0)),1),(((22,2),(27,3)),2)]⟩
def uniformModule : Module := ⟨235,
  [((15,0),1),((15,1),1),((22,1),1),((22,2),2),((22,4),1),((25,0),1),((25,3),2),((25,4),1)],
  [(((15,0),(22,4)),1),(((15,1),(25,4)),1),(((15,2),(25,4)),2),(((15,3),(22,4)),2),(((22,1),(25,0)),1),(((22,1),(25,3)),2),(((22,2),(25,0)),2)]⟩

theorem unequal_module_check : moduleCheck unequalModule = true := by decide +kernel
theorem unequal_module_counts : (cols.map (rowCount unequalModule)) = [4,4,0,0,0] ∧
  (unequalModule.edges.map Prod.snd).sum = 9 := by decide +kernel
theorem uniform_module_check : moduleCheck uniformModule = true := by decide +kernel
theorem uniform_module_counts : (cols.map (rowCount uniformModule)) = [2,2,2,2,2] ∧
  (uniformModule.edges.map Prod.snd).sum = 11 := by decide +kernel

-- Averaging the ten two-column distributions gives uniform weights.
theorem strict_gap : 9*10 > 11*8 := by decide +kernel

#print axioms shadow_sufficient
#print axioms shadow_necessary
#print axioms no_horizontal
#print axioms compatible_mono
#print axioms cert_check
#print axioms universal_prices_check
#print axioms certificate_prices
#print axioms orbit_check
#print axioms permutations_check
#print axioms dual_sound
#print axioms uniform_bound
#print axioms unequal_module_check
#print axioms unequal_module_counts
#print axioms uniform_module_check
#print axioms uniform_module_counts
#print axioms strict_gap

end PrescribedFive
