import Std

namespace Girth6Minimum5

abbrev Edge := Nat × Nat
abbrev Edges := List Edge

def bit (i : Nat) : Nat := 1 <<< i

def pairs (n : Nat) : Edges :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map fun j => (i,j)

def edgesOf (n m : Nat) : Edges :=
  ((pairs n).zipIdx.filter fun x => m.testBit x.2).map Prod.fst

def edgeCode (n : Nat) (e : Edges) : Nat :=
  ((pairs n).zipIdx).foldl (fun m ((u,v),i) =>
    if e.contains (u,v) || e.contains (v,u) then m ||| bit i else m) 0

def adj (e : Edges) (v : Nat) : Nat :=
  e.foldl (fun a (i,j) =>
    if v == i then a ||| bit j else if v == j then a ||| bit i else a) 0

def pop (n m : Nat) : Nat := ((List.range n).filter m.testBit).length

def neigh (a : List Nat) (m : Nat) : Nat :=
  a.zipIdx.foldl (fun r (x,i) => if m.testBit i then r ||| x else r) 0

def reach (a : List Nat) (u : Nat) : Nat → Nat
  | 0 => bit u
  | d+1 => let r := reach a u d; r ||| neigh a r

def dist4 (a : List Nat) (u v : Nat) : Nat :=
  if u == v then 0 else if (reach a u 1).testBit v then 1
  else if (reach a u 2).testBit v then 2
  else if (reach a u 3).testBit v then 3 else 4

def cdist (i j : Nat) : Nat := min (max i j - min i j) (6 - (max i j - min i j))

-- A=6 means no attachment. Short mixed cycles use exactly two cross edges.
def allowed (a : List Nat) (i j : Nat) (prev : List Nat) : Bool :=
  prev.zipIdx.all fun (t,h) => t == 6 || (4 ≤ dist4 a i h + cdist j t)

def attachAux (a : List Nat) (prev : List Nat) : Nat → List (List Nat)
  | 0 => [prev]
  | d+1 =>
    let i := prev.length
    let no := if pop a.length (a[i]!) ≥ 2 then [6] else []
    let yes := if prev.any (· < 6) then List.range 6 else [0]
    let choices := no ++ yes.filter (fun j => allowed a i j prev)
    choices.flatMap fun j => attachAux a (prev ++ [j]) d

def attachments (k m : Nat) : List (List Nat) :=
  let a := (List.range k).map (adj (edgesOf k m))
  (attachAux a [] k).filter (fun x => k == 0 || x.any (· < 6))

def cycle6 : Edges := [(0,1),(1,2),(2,3),(3,4),(4,5),(5,0)]

def fullGraph (k m : Nat) (a : List Nat) : Edges :=
  cycle6 ++ (edgesOf k m).map (fun (u,v) => (u+6,v+6)) ++
    (a.zipIdx.filter (fun (j,_) => j < 6)).map (fun (j,i) => (i+6,j))

def edgeMasks (n : Nat) (e : Edges) : List Nat :=
  let a := (List.range n).map (adj e)
  e.map fun (u,v) => (a[u]! ||| bit u) ||| (a[v]! ||| bit v)

def independent (e : Edges) (s : Nat) : Bool :=
  e.all fun (u,v) => !(s.testBit u && s.testBit v)

-- Singletons among intersections are precisely private-edge witnesses.
def one (s : Nat) : Bool := s != 0 && s &&& (s-1) == 0

def minimalHit (c : List Nat) (s : Nat) : Bool :=
  c.all (fun a => a &&& s != 0) &&
    (c.foldl (fun z a => let t := a &&& s; if one t then z ||| t else z) 0) == s

def nonuniformWitness (n : Nat) (e : Edges) (s t : Nat) : Bool :=
  let c := edgeMasks n e
  s < bit n && t < bit n && independent e s && independent e t &&
    minimalHit c s && minimalHit c t && pop n s != pop n t

def uniformAll (n : Nat) (e : Edges) (size : Nat) : Bool :=
  let c := edgeMasks n e
  (List.range (bit n)).all fun s => !minimalHit c s || pop n s == size

def hexVal (c : Char) : Nat :=
  if '0' ≤ c && c ≤ '9' then c.toNat - '0'.toNat else c.toNat - 'a'.toNat + 10

def fromHex4 (a b c d : Char) : Nat := ((hexVal a * 16 + hexVal b) * 16 + hexVal c) * 16 + hexVal d

def decode : List Char → List (Nat × Nat)
  | a::b::c::d::e::f::g::h::xs => (fromHex4 a b c d,fromHex4 e f g h)::decode xs
  | _ => []

def checkExterior (k m : Nat) (cert : String) : Bool :=
  let ats := attachments k m
  let ds := decode cert.toList
  ds.length == ats.length && cert.length == ds.length * 8 &&
  (ats.zip ds).all (fun (a,s,t) =>
    let e := fullGraph k m a
    if s == 0 && t == 0 then uniformAll (k+6) e (if k == 0 then 2 else 3)
    else nonuniformWitness (k+6) e s t)

-- Abstract graph-to-private-edge equivalence, independent of finite encoding.
def Hits {V : Type} (C : List (V → Prop)) (S : V → Prop) : Prop :=
  ∀ c ∈ C, ∃ v, S v ∧ c v

def MinHits {V : Type} (C : List (V → Prop)) (S : V → Prop) : Prop :=
  Hits C S ∧ ∀ T : V → Prop, (∀ v, T v → S v) → Hits C T → ∀ v, S v → T v

def Private {V : Type} (C : List (V → Prop)) (S : V → Prop) : Prop :=
  ∀ v, S v → ∃ c ∈ C, c v ∧ ∀ w, S w → c w → w = v

theorem minimal_iff_private {V : Type} (C : List (V → Prop)) (S : V → Prop) :
    MinHits C S ↔ Hits C S ∧ Private C S := by
  classical
  constructor
  · intro ⟨hit, minimal⟩
    refine ⟨hit, ?_⟩
    intro v hv
    apply Classical.byContradiction
    intro hn
    have hdel : Hits C (fun w => S w ∧ w ≠ v) := by
      intro c hc
      obtain ⟨w, hwS, hwc⟩ := hit c hc
      by_cases hwv : w = v
      · subst w
        apply Classical.byContradiction
        intro hn2
        apply hn
        refine ⟨c, hc, hwc, ?_⟩
        intro z hzS hzc
        apply Classical.byContradiction
        intro hzv
        exact hn2 ⟨z, ⟨hzS, hzv⟩, hzc⟩
      · exact ⟨w, ⟨hwS, hwv⟩, hwc⟩
    exact (minimal _ (fun _ hw => hw.1) hdel v hv).2 rfl
  · intro ⟨hit, priv⟩
    refine ⟨hit, ?_⟩
    intro T sub hitT v hv
    obtain ⟨c, hc, hcv, uniq⟩ := priv v hv
    obtain ⟨w, hwT, hwc⟩ := hitT c hc
    have hwv := uniq w (sub w hwT) hwc
    simpa [hwv] using hwT


set_option maxHeartbeats 0
set_option maxRecDepth 100000
def treeReps : Nat → List Nat
  | 1 => [0]
  | 2 => [1]
  | 3 => [3]
  | 4 => [7, 13]
  | 5 => [15, 29, 58]
  | 6 => [31, 61, 121, 122, 659, 692]
  | 7 => [63, 125, 249, 250, 498, 2355, 2417, 2420, 2858, 6820, 6824]
  | _ => []

def exteriorReps : Nat → List Nat
  | 0 => [0]
  | 1 => []
  | 2 => [1]
  | 3 => [3]
  | 4 => [7, 12, 13]
  | 5 => [15, 28, 29, 58]
  | 6 => [31, 60, 61, 120, 121, 122, 656, 657, 659, 692, 1880]
  | 7 => [63, 124, 125, 248, 249, 250, 498, 2352, 2353, 2355, 2416, 2417, 2420, 2856, 2858, 6820, 6824, 6840, 44336]
  | _ => []

def partitions : Nat → List (List Nat)
  | 0 => [[]]
  | 1 => []
  | 2 => [[2]]
  | 3 => [[3]]
  | 4 => [[4], [2, 2]]
  | 5 => [[5], [2, 3]]
  | 6 => [[6], [2, 4], [3, 3], [2, 2, 2]]
  | 7 => [[7], [2, 5], [3, 4], [2, 2, 3]]
  | _ => []

def treeCerts : Nat → List (List Nat)
  | 2 => [[0, 1]]
  | 3 => [[0, 1, 2], [1, 0, 2]]
  | 4 => [[0, 1, 2, 3], [0, 1, 3, 2], [0, 3, 1, 2]]
  | 5 => [[0, 1, 2, 3, 4], [0, 1, 3, 4, 2], [0, 3, 1, 4, 2], [0, 3, 4, 1, 2], [0, 1, 2, 3, 4], [1, 0, 3, 2, 4], [0, 2, 1, 4, 3], [2, 0, 4, 1, 3]]
  | 6 => [[0, 1, 2, 3, 4, 5], [0, 1, 3, 4, 5, 2], [0, 3, 1, 4, 5, 2], [0, 3, 4, 1, 5, 2], [0, 3, 4, 5, 1, 2], [0, 1, 2, 3, 4, 5], [0, 1, 2, 4, 5, 3], [0, 2, 1, 4, 5, 3], [0, 1, 4, 2, 5, 3], [0, 1, 4, 5, 2, 3], [0, 1, 2, 3, 4, 5], [1, 0, 2, 4, 3, 5], [1, 2, 0, 3, 4, 5], [0, 2, 3, 1, 5, 4], [2, 0, 3, 5, 1, 4]]
  | 7 => [[0, 1, 2, 3, 4, 5, 6], [0, 1, 3, 4, 5, 6, 2], [0, 3, 1, 4, 5, 6, 2], [0, 3, 4, 1, 5, 6, 2], [0, 3, 4, 5, 1, 6, 2], [0, 3, 4, 5, 6, 1, 2], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 4, 5, 6, 3], [0, 2, 1, 4, 5, 6, 3], [0, 1, 4, 2, 5, 6, 3], [0, 1, 4, 5, 2, 6, 3], [0, 1, 4, 5, 6, 2, 3], [0, 1, 2, 3, 4, 5, 6], [1, 0, 4, 5, 2, 3, 6], [0, 1, 2, 4, 5, 6, 3], [0, 1, 4, 2, 5, 6, 3], [1, 0, 5, 6, 2, 4, 3], [1, 0, 5, 6, 4, 2, 3], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 5, 6, 4], [0, 2, 1, 3, 5, 6, 4], [0, 2, 3, 1, 5, 6, 4], [0, 1, 4, 5, 2, 6, 3], [0, 1, 4, 5, 6, 2, 3], [0, 1, 2, 3, 4, 5, 6], [1, 0, 2, 3, 5, 4, 6], [1, 2, 0, 5, 3, 4, 6], [0, 2, 4, 1, 3, 6, 5], [0, 4, 2, 3, 1, 6, 5], [3, 0, 1, 5, 6, 2, 4], [0, 1, 2, 3, 4, 5, 6], [1, 0, 3, 2, 5, 4, 6], [1, 2, 0, 4, 3, 5, 6], [2, 1, 4, 0, 5, 3, 6], [0, 3, 2, 4, 1, 6, 5], [3, 0, 4, 2, 6, 1, 5]]
  | _ => []

def extCerts : Nat → List (List Nat)
  | 0 => [[]]
  | 1 => []
  | 2 => [[0, 1]]
  | 3 => [[0, 1, 2]]
  | 4 => [[0, 1, 2, 3], [0, 1, 2, 3], [0, 3, 1, 2]]
  | 5 => [[0, 1, 2, 3, 4], [0, 1, 2, 3, 4], [0, 1, 2, 3, 4], [1, 2, 0, 3, 4]]
  | 6 => [[0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 4, 5], [1, 2, 0, 3, 4, 5], [2, 3, 0, 1, 4, 5], [0, 4, 5, 1, 2, 3], [0, 5, 1, 4, 2, 3], [0, 4, 2, 3, 1, 5]]
  | 7 => [[0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 4, 5, 6], [1, 2, 0, 3, 4, 5, 6], [2, 3, 0, 1, 4, 5, 6], [2, 3, 0, 1, 4, 5, 6], [1, 2, 3, 0, 4, 5, 6], [0, 5, 6, 1, 2, 3, 4], [1, 4, 2, 3, 0, 5, 6], [0, 5, 2, 3, 4, 1, 6], [0, 4, 2, 3, 1, 5, 6]]
  | _ => []

-- Tree induction and component partitions give independent exterior coverage.
def permOk (n : Nat) (p : List Nat) : Bool :=
  p.length == n && (List.range n).all p.contains

def permCode (n : Nat) (e : Edges) (p : List Nat) : Nat :=
  edgeCode n (e.map fun (u,v) => (p[u]!,p[v]!))

def leafCases (n : Nat) : List Edges :=
  (treeReps (n-1)).flatMap fun m =>
    (List.range (n-1)).map fun i => edgesOf (n-1) m ++ [(i,n-1)]

def checkTreeStep (n : Nat) : Bool :=
  let es := leafCases n
  let ps := treeCerts n
  es.length == ps.length && (es.zip ps).all (fun (e,p) =>
    permOk n p && (treeReps n).contains (permCode n e p))

def forestCases : List Nat → List Edges
  | [] => [[]]
  | n::ns => (treeReps n).flatMap fun m =>
      (forestCases ns).map fun e => edgesOf n m ++ e.map (fun (u,v) => (u+n,v+n))

def cycle (n : Nat) : Edges := (List.range n).map fun i => (i,(i+1)%n)

def exteriorCases (n : Nat) : List Edges :=
  (partitions n).flatMap forestCases ++
    if n == 6 then [cycle 6] else if n == 7 then [cycle 7,cycle 6 ++ [(0,6)]] else []

def checkExteriorCoverage (n : Nat) : Bool :=
  let es := exteriorCases n
  let ps := extCerts n
  es.length == ps.length && (es.zip ps).all (fun (e,p) =>
    permOk n p && (exteriorReps n).contains (permCode n e p))

theorem leaf_coverage : ((List.range 6).map (·+2)).all checkTreeStep = true := by decide +kernel

theorem component_coverage : (List.range 8).all checkExteriorCoverage = true := by decide +kernel

-- A checked certificate is a proof of the implication on every generated graph.
def WellCovered (n : Nat) (e : Edges) : Prop :=
  ∀ s t : Nat, s < bit n → t < bit n →
    independent e s = true → independent e t = true →
    minimalHit (edgeMasks n e) s = true → minimalHit (edgeMasks n e) t = true →
    pop n s = pop n t

def WellDominated (n : Nat) (e : Edges) : Prop :=
  ∀ s t : Nat, s < bit n → t < bit n →
    minimalHit (edgeMasks n e) s = true → minimalHit (edgeMasks n e) t = true →
    pop n s = pop n t

theorem nonuniform_sound (n : Nat) (e : Edges) (s t : Nat)
    (h : nonuniformWitness n e s t = true) : ¬ WellCovered n e := by
  simp [nonuniformWitness, Bool.and_eq_true] at h
  intro wc
  obtain ⟨⟨⟨⟨⟨⟨hs,ht⟩,his⟩,hit⟩,hms⟩,hmt⟩,hne⟩ := h
  exact hne (wc s t hs ht his hit hms hmt)

theorem uniform_sound (n : Nat) (e : Edges) (size : Nat)
    (h : uniformAll n e size = true) : WellDominated n e := by
  intro s t hs ht hms hmt
  have hall := List.all_eq_true.mp h
  have h1 := hall s (List.mem_range.mpr hs)
  have h2 := hall t (List.mem_range.mpr ht)
  simp [hms] at h1
  simp [hmt] at h2
  exact h1.trans h2.symm

theorem zip_cover {α β : Type} (as : List α) (bs : List β)
    (h : as.length = bs.length) (a : α) (ha : a ∈ as) : ∃ b, (a,b) ∈ as.zip bs := by
  induction as generalizing bs with
  | nil => simp at ha
  | cons x xs ih =>
    cases bs with
    | nil => simp at h
    | cons y ys =>
      simp at h ha
      rcases ha with rfl | ha
      · exact ⟨y, by simp⟩
      · obtain ⟨b,hb⟩ := ih ys h ha
        exact ⟨b, by simp [hb]⟩

theorem checked_sound (k m : Nat) (cert : String) (h : checkExterior k m cert = true)
    (a : List Nat) (ha : a ∈ attachments k m) :
    WellCovered (k+6) (fullGraph k m a) → WellDominated (k+6) (fullGraph k m a) := by
  unfold checkExterior at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨hlen,_⟩,hchecks⟩ := h
  obtain ⟨⟨s,t⟩, hp⟩ := zip_cover _ _ hlen.symm a ha
  have hc := List.all_eq_true.mp hchecks (a,s,t) hp
  dsimp only at hc
  split at hc
  · intro _
    exact uniform_sound _ _ _ hc
  · intro wc
    exact False.elim (nonuniform_sound _ _ _ _ hc wc)

#print axioms minimal_iff_private
#print axioms leaf_coverage
#print axioms component_coverage
#print axioms nonuniform_sound
#print axioms uniform_sound
#print axioms checked_sound

end Girth6Minimum5
