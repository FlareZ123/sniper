import Std

namespace Rainbow14

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rows : List (List Nat) := [
  [0, 3, 7, 15],
  [0, 3, 7, 16],
  [0, 3, 8, 15],
  [0, 3, 8, 16],
  [0, 4, 9, 16],
  [0, 4, 10, 16],
  [0, 4, 11, 15],
  [0, 4, 12, 15],
  [0, 5, 8, 17],
  [0, 5, 8, 18],
  [0, 6, 8, 14],
  [1, 3, 9, 16],
  [1, 3, 10, 16],
  [1, 3, 11, 15],
  [1, 3, 12, 15],
  [1, 4, 9, 16],
  [1, 4, 10, 16],
  [1, 4, 11, 15],
  [1, 4, 12, 15],
  [1, 5, 7, 17],
  [1, 5, 7, 18],
  [1, 5, 8, 17],
  [1, 5, 8, 18],
  [1, 6, 7, 13],
  [1, 6, 7, 14],
  [1, 6, 8, 13],
  [1, 6, 8, 14],
  [2, 3, 7, 15],
  [2, 3, 7, 16],
  [2, 3, 8, 15],
  [2, 3, 8, 16],
  [2, 4, 7, 13],
  [2, 4, 7, 14],
  [2, 4, 8, 13],
  [2, 4, 8, 14],
  [2, 6, 8, 13]
]
def supportEdges : List (Nat × Nat) := [(0, 1), (0, 2), (3, 4), (5, 6), (7, 8), (9, 10), (11, 12), (13, 14), (15, 16), (17, 18)]
def edges : List (Nat × Nat) := supportEdges ++ ((rows.zipIdx).flatMap fun (row,i) => row.map fun u => (u,19+i))
def masks : Array Nat := #[
  1073217543,
  70367670435843,
  35958428274786309,
  1055547276656664,
  16888756426506264,
  4123571257440,
  18080369744019552,
  3602824727888256,
  32425698360557952,
  18262001152,
  36524000768,
  73048004608,
  146096003072,
  23665888276275200,
  11302980070432768,
  352062867603456,
  703742233116672,
  1374524145664,
  2749047898112,
  557193,
  1114249,
  2130185,
  4260105,
  8454673,
  16843793,
  33589265,
  67145745,
  134349089,
  268697889,
  536887617,
  1073807882,
  2147550218,
  4295002122,
  8589971466,
  17179935250,
  34359804946,
  68719511570,
  137438990354,
  274878038178,
  549756076194,
  1099511759138,
  2199023517986,
  4398046519490,
  8796093038786,
  17592186052930,
  35184372105538,
  70368744210572,
  140737488421004,
  281474976743692,
  562949953487116,
  1125899906850964,
  2251799813701780,
  4503599627378964,
  9007199254757652,
  18014398509490500
]
def cov (u : Nat) : Nat := masks[u]?.getD 0

def graphClosed (u v : Nat) : Bool :=
  u == v || edges.any (fun (a,b) => (u == a && v == b) || (u == b && v == a))

def vertices : List Nat := List.range 55

def maskMatches : Bool := vertices.all fun u => vertices.all fun v =>
  (cov u).testBit v == graphClosed u v

def full : Nat := 2^55 - 1

def remainder (U c : Nat) : Nat := U ^^^ (U &&& cov c)

def dominates (U d c : Nat) : Bool :=
  ((U &&& cov d) &&& cov c) == (U &&& cov d)

def options (U v : Nat) : List Nat :=
  (vertices.filter fun c => (cov c).testBit v).foldl
    (fun cs c => if cs.any (fun d => dominates U c d) then cs
       else c :: (cs.filter fun d => !(dominates U d c))) []

def best (U : Nat) : Nat × List Nat :=
  vertices.foldl (fun (v,cs) u =>
    if U.testBit u then
      let ds := options U u
      if cs.isEmpty || ds.length < cs.length then (u,ds) else (v,cs)
    else (v,cs)) (0,[])

def branchOK (U v : Nat) (cs : List Nat) : Bool :=
  U.testBit v && vertices.all (fun d => !(cov d).testBit v || cs.any (fun c => dominates U d c))

-- A true result is a checked refutation. Heuristics in best/options cannot
-- cause a false refutation, because branchOK independently checks every center.
def refute : Nat → Nat → Bool
  | 0, U => U != 0
  | k+1, U =>
    let (v,cs) := best U
    branchOK U v cs && cs.all (fun c => refute k (remainder U c))

def HasCover (k U : Nat) : Prop :=
  ∃ D : List Nat, D.length ≤ k ∧ (∀ d ∈ D, d < 55) ∧
    ∀ i, U.testBit i = true → ∃ d ∈ D, (cov d).testBit i = true

theorem remainder_bit {U c i : Nat} :
    (remainder U c).testBit i = true ↔ U.testBit i = true ∧ (cov c).testBit i = false := by
  simp only [remainder, Nat.testBit_xor, Nat.testBit_and]
  cases U.testBit i <;> cases (cov c).testBit i <;> decide

theorem dominates_bit {U d c i : Nat} (h : dominates U d c = true)
    (hu : U.testBit i = true) (hd : (cov d).testBit i = true) :
    (cov c).testBit i = true := by
  have he : ((U &&& cov d) &&& cov c) = (U &&& cov d) := by
    simpa [dominates] using h
  have hb := congrArg (fun x : Nat => x.testBit i) he
  simpa [Nat.testBit_and, hu, hd] using hb

theorem base_sound (U : Nat) (hne : U ≠ 0) : ¬ HasCover 0 U := by
  intro ⟨D,hlen,hvalid,hcovers⟩
  obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero hne
  obtain ⟨d,hd,_⟩ := hcovers i hi
  have hl : D.length = 0 := by omega
  have he : D = [] := List.length_eq_zero_iff.mp hl
  simp [he] at hd

theorem step_sound (k U v : Nat) (cs : List Nat)
    (hr : branchOK U v cs = true)
    (hsub : ∀ c ∈ cs, ¬ HasCover k (remainder U c)) : ¬ HasCover (k+1) U := by
  intro ⟨D,hlen,hvalid,hcovers⟩
  have hbranch : U.testBit v = true ∧
      vertices.all (fun d => !(cov d).testBit v || cs.any (fun c => dominates U d c)) = true := by
    simpa only [branchOK, Bool.and_eq_true] using hr
  obtain ⟨d,hd,hcov⟩ := hcovers v hbranch.1
  have hdv : d ∈ vertices := List.mem_range.mpr (hvalid d hd)
  have hsome := List.all_eq_true.mp hbranch.2 d hdv
  have hsome' : cs.any (fun c => dominates U d c) = true := by
    simpa [hcov] using hsome
  obtain ⟨c,hc,hdom⟩ := List.any_eq_true.mp hsome'
  apply hsub c hc
  refine ⟨D.erase d, ?_, ?_, ?_⟩
  · have hlen' := List.length_erase_of_mem hd
    have hp : D.length > 0 := by
      cases D with
      | nil => simp at hd
      | cons a l => simp
    omega
  · intro a ha
    exact hvalid a (List.mem_of_mem_erase ha)
  · intro i hi
    obtain ⟨hu,hcn⟩ := remainder_bit.mp hi
    obtain ⟨a,ha,hca⟩ := hcovers i hu
    have hne : a ≠ d := by
      intro he
      subst a
      have hh := dominates_bit hdom hu hca
      rw [hcn] at hh
      contradiction
    exact ⟨a, (List.mem_erase_of_ne hne).mpr ha, hca⟩

-- A certificate is a DAG of states. Each child has strictly smaller
-- budget, and its uncovered mask is checked, not trusted.
structure Node where
  uncovered : Nat := 0
  budget : Nat := 0
  pivot : Nat := 0
  children : List (Nat × Nat) := []
  deriving Inhabited, Repr

def atNode (ns : Array Node) (i : Nat) : Node := ns[i]?.getD default

def childOK (ns : Array Node) (U k : Nat) (p : Nat × Nat) : Bool :=
  p.2 < ns.size && (atNode ns p.2).uncovered == remainder U p.1 &&
    (atNode ns p.2).budget == k

def nodeOK (ns : Array Node) (i : Nat) : Bool :=
  let n := atNode ns i
  match n.budget with
  | 0 => n.uncovered != 0
  | k+1 => branchOK n.uncovered n.pivot (n.children.map Prod.fst) &&
      n.children.all (childOK ns n.uncovered k)

def dagOK (ns : Array Node) : Bool := (List.range ns.size).all (nodeOK ns)

theorem dag_sound (ns : Array Node) (hdag : dagOK ns = true) (k : Nat) :
    ∀ i, i < ns.size → (atNode ns i).budget = k → ¬ HasCover k (atNode ns i).uncovered := by
  induction k with
  | zero =>
    intro i hi hk
    have hn := List.all_eq_true.mp hdag i (List.mem_range.mpr hi)
    have hb : (atNode ns i).uncovered ≠ 0 := by
      simpa [nodeOK, hk] using hn
    exact base_sound _ hb
  | succ k ih =>
    intro i hi hk
    have hn := List.all_eq_true.mp hdag i (List.mem_range.mpr hi)
    have hn' : branchOK (atNode ns i).uncovered (atNode ns i).pivot ((atNode ns i).children.map Prod.fst) = true ∧
        (atNode ns i).children.all (childOK ns (atNode ns i).uncovered k) = true := by
      simpa only [nodeOK, hk, Bool.and_eq_true] using hn
    apply step_sound k _ _ _ hn'.1
    intro c hc
    obtain ⟨p,hp,hpc⟩ := List.mem_map.mp hc
    have hck := List.all_eq_true.mp hn'.2 p hp
    have hck' : p.2 < ns.size ∧ (atNode ns p.2).uncovered = remainder (atNode ns i).uncovered p.1 ∧
        (atNode ns p.2).budget = k := by
      simpa [childOK, Bool.and_assoc] using hck
    have hs := ih p.2 hck'.1 hck'.2.2
    rw [hck'.2.1, hpc] at hs
    exact hs

-- The producer is untrusted: the theorem depends only on dagOK, not on
-- the correctness of cache, pivot, options, or recursion heuristics.
structure BuildState where
  nodes : Array Node := #[]
  cache : Std.HashMap (Nat × Nat) Nat := {}

def store (n : Node) : StateM BuildState Nat := do
  let s ← get
  let i := s.nodes.size
  set ({ nodes := s.nodes.push n, cache := s.cache.insert (n.budget,n.uncovered) i } : BuildState)
  pure i

def build : Nat → Nat → StateM BuildState Nat
  | 0, U => do
    let s ← get
    match s.cache[(0,U)]? with
    | some i => pure i
    | none => store { uncovered := U }
  | k+1, U => do
    let s ← get
    match s.cache[(k+1,U)]? with
    | some i => pure i
    | none =>
      let (v,cs) := best U
      let ps ← cs.mapM fun c => do
        let j ← build k (remainder U c)
        pure (c,j)
      store { uncovered := U, budget := k+1, pivot := v, children := ps }

def built := (build 10 full).run {}

def rootOK : Bool := dagOK built.2.nodes && built.1 < built.2.nodes.size &&
  (atNode built.2.nodes built.1).budget == 10 && (atNode built.2.nodes built.1).uncovered == full

#eval (built.1, built.2.nodes.size, rootOK)

theorem maskMatches_ok : maskMatches = true := by native_decide

theorem rootOK_ok : rootOK = true := by native_decide

theorem no_mask_cover : ¬ HasCover 10 full := by
  have h : dagOK built.2.nodes = true ∧ built.1 < built.2.nodes.size ∧
      (atNode built.2.nodes built.1).budget = 10 ∧ (atNode built.2.nodes built.1).uncovered = full := by
    simpa [rootOK, Bool.and_assoc] using rootOK_ok
  have hh := dag_sound built.2.nodes h.1 10 built.1 h.2.1 h.2.2.1
  rwa [h.2.2.2] at hh

def IsDominating (D : List Nat) : Prop :=
  ∀ v, v < 55 → ∃ d ∈ D, graphClosed d v = true

theorem no_dominating_ten (D : List Nat) (hv : ∀ d ∈ D, d < 55) (hl : D.length ≤ 10) :
    ¬ IsDominating D := by
  intro hd
  apply no_mask_cover
  refine ⟨D, hl, hv, ?_⟩
  intro v hvbit
  have hvl : v < 55 := by
    change (2^55 - 1).testBit v = true at hvbit
    rw [Nat.testBit_two_pow_sub_one] at hvbit
    exact of_decide_eq_true hvbit
  obtain ⟨d,hdmem,hdcov⟩ := hd v hvl
  have hm := List.all_eq_true.mp maskMatches_ok d (List.mem_range.mpr (hv d hdmem))
  have hmv := List.all_eq_true.mp hm v (List.mem_range.mpr hvl)
  exact ⟨d,hdmem, by simpa [hdcov] using hmv⟩

def upper : List Nat := [0,1,2,3,5,7,9,11,13,15,17]

def upperCheck : Bool := vertices.all (fun v => upper.any (fun d => graphClosed d v))

theorem upperCheck_ok : upperCheck = true := by native_decide

theorem dominating_eleven : upper.length = 11 ∧ IsDominating upper := by
  refine ⟨rfl, ?_⟩
  intro v hv
  exact List.any_eq_true.mp (List.all_eq_true.mp upperCheck_ok v (List.mem_range.mpr hv))

def color (v : Nat) : Nat :=
  if v < 3 then 1 else if v < 7 then 2 else if v < 13 then 3 else if v < 19 then 4 else 0

def adjacent (u v : Nat) : Bool := u != v && graphClosed u v

def rainbowCheck : Bool := vertices.all fun v =>
  if color v == 0 then ([1,2,3,4] : List Nat).all fun c =>
    vertices.any fun u => adjacent u v && color u == c
  else vertices.any fun u => adjacent u v && color u == color v

theorem rainbowCheck_ok : rainbowCheck = true := by native_decide

theorem weight19 : (vertices.filter fun v => color v != 0).length = 19 := by decide

#print axioms base_sound
#print axioms step_sound
#print axioms dag_sound
#print axioms no_dominating_ten
#print axioms dominating_eleven
#print axioms rainbowCheck_ok
#print axioms weight19

end Rainbow14
