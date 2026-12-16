import SplitUnit24

namespace Order8Core24
open SplitUnit24
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- Graph bits in the same lexicographic unordered-pair order as SplitUnit24.
def fullMask : Nat := 2^28-1

def complement (g : Nat) : Nat := fullMask ^^^ g

def edgeIndex (i j : Nat) : Nat :=
  let a := min i j
  let b := max i j
  a*(15-a)/2 + (b-a-1)

def adjRow (g i : Nat) : Nat :=
  (List.range 8).foldl (fun r j => if i != j && g.testBit (edgeIndex i j) then r + 2^j else r) 0

def adjRows (g : Nat) : List Nat := (List.range 8).map (adjRow g)
def pc8 (r : Nat) : Nat := ((List.range 8).filter (r.testBit ·)).length

def clearLow (x : Nat) : Nat := x &&& (x-1)
def atMost1 (x : Nat) : Bool := clearLow x == 0
def atMost2 (x : Nat) : Bool := atMost1 (clearLow x)
def atMost3 (x : Nat) : Bool := atMost2 (clearLow x)

-- All inputs are eight-bit adjacency rows. This exhaustive identity links
-- the fast bit-clearing tests to literal vertex counts in the kernel.
theorem bitCounts (x : Fin 256) :
    atMost1 x.val = decide (pc8 x.val <= 1) ∧
    atMost2 x.val = decide (pc8 x.val <= 2) ∧
    atMost3 x.val = decide (pc8 x.val <= 3) := by
  have h : ∀ x : Fin 256,
    atMost1 x.val = decide (pc8 x.val <= 1) ∧
    atMost2 x.val = decide (pc8 x.val <= 2) ∧
    atMost3 x.val = decide (pc8 x.val <= 3) := by decide
  exact h x

def validRows (rs : List Nat) : Bool :=
  rs.all atMost3 && (allEdges 8).all fun (i,j) =>
    atMost2 ((rs[i]?.getD 0) &&& (rs[j]?.getD 0))

def validComp (g : Nat) : Bool := validRows (adjRows g)

-- An absent edge ij can be inserted iff both endpoints have spare degree
-- and it introduces no K_{2,3}. The only increased common-neighbor counts
-- are those for i,k with j adjacent to k, and j,k with i adjacent to k.
def addable (rs : List Nat) (i j : Nat) : Bool :=
  let ri := rs[i]?.getD 0
  let rj := rs[j]?.getD 0
  !ri.testBit j && atMost2 ri && atMost2 rj &&
    (List.range 8).all fun k =>
      k == i || k == j ||
      ((!rj.testBit k || atMost1 (ri &&& (rs[k]?.getD 0))) &&
       (!ri.testBit k || atMost1 (rj &&& (rs[k]?.getD 0))))

def maximalRows (rs : List Nat) : Bool :=
  validRows rs && (allEdges 8).all fun (i,j) => !(addable rs i j)

def maximalComp (g : Nat) : Bool := maximalRows (adjRows g)

-- Normalize a degree-three complement vertex to 0 with neighbors 1,2,3.
-- Shape 0,1,3,7 represents the four induced graphs on these three neighbors.
-- Four cross masks a,b,c,d are sorted by relabeling vertices 4,5,6,7.
-- The final six bits t describe their induced graph.
def crossMask (m j : Nat) : Nat :=
  (if m.testBit 0 then 2^(9+j) else 0) +
  (if m.testBit 1 then 2^(14+j) else 0) +
  (if m.testBit 2 then 2^(18+j) else 0)

def anchor (s a b c d t : Nat) : Nat :=
  7 + (s % 4)*2^7 + (s/4)*2^13 +
    crossMask a 0 + crossMask b 1 + crossMask c 2 + crossMask d 3 + t*2^22

def bitValue (x i v : Nat) : Nat := if x.testBit i then 2^v else 0

def crossRow (a b c d i : Nat) : Nat :=
  bitValue a i 4 + bitValue b i 5 + bitValue c i 6 + bitValue d i 7

-- Direct rows of exactly the graph encoded by anchor above, under the
-- stated bit bounds. The row/mask correspondence is elementary bit indexing.
def anchorRows (s a b c d t : Nat) : List Nat :=
  [14,
   1 + bitValue s 0 2 + bitValue s 1 3 + crossRow a b c d 0,
   1 + bitValue s 0 1 + bitValue s 2 3 + crossRow a b c d 1,
   1 + bitValue s 1 1 + bitValue s 2 2 + crossRow a b c d 2,
   a*2 + bitValue t 0 5 + bitValue t 1 6 + bitValue t 2 7,
   b*2 + bitValue t 0 4 + bitValue t 3 6 + bitValue t 4 7,
   c*2 + bitValue t 1 4 + bitValue t 3 5 + bitValue t 5 7,
   d*2 + bitValue t 2 4 + bitValue t 4 5 + bitValue t 5 6]

abbrev Pattern := Nat × Nat × Nat

def validPatterns (s a : Nat) : List Pattern :=
  (List.range 8).flatMap fun b => (List.range 8).flatMap fun c =>
    (List.range 8).filterMap fun d =>
      if a <= b && b <= c && c <= d && validRows (anchorRows s a b c d 0) then some (b,c,d) else none

def patternMaxGraphs (s a : Nat) (p : Pattern) : List Graph :=
  ((List.range 64).filter fun t => maximalRows (anchorRows s a p.1 p.2.1 p.2.2 t)).map
    (fun t => graphEdges 8 (complement (anchor s a p.1 p.2.1 p.2.2 t)))

theorem validPatterns_mem {s a b c d : Nat} (hb : b < 8) (hc : c < 8) (hd : d < 8)
    (hab : a <= b) (hbc : b <= c) (hcd : c <= d)
    (hbase : validRows (anchorRows s a b c d 0) = true) :
    (b,c,d) ∈ validPatterns s a := by
  unfold validPatterns
  refine List.mem_flatMap.mpr ⟨b,List.mem_range.mpr hb,?_⟩
  refine List.mem_flatMap.mpr ⟨c,List.mem_range.mpr hc,?_⟩
  refine List.mem_filterMap.mpr ⟨d,List.mem_range.mpr hd,?_⟩
  simp [hab,hbc,hcd,hbase]

theorem patternMaxGraphs_mem {s a : Nat} {p : Pattern} {t : Nat}
    (ht : t < 64) (hm : maximalRows (anchorRows s a p.1 p.2.1 p.2.2 t) = true) :
    graphEdges 8 (complement (anchor s a p.1 p.2.1 p.2.2 t)) ∈ patternMaxGraphs s a p := by
  exact List.mem_map.mpr ⟨t,List.mem_filter.mpr ⟨List.mem_range.mpr ht,hm⟩,rfl⟩

-- Check the actual bijection and both edge inclusions, not an isomorphism oracle.
def iso (t : Nat) (g : Graph) (p : List Nat) : Bool :=
  let mapped := (graphEdges 8 t).map fun (i,j) => ordered (p[i]?.getD 8) (p[j]?.getD 8)
  validPermutation 8 p && mapped.all g.contains && g.all mapped.contains

def isoCase (ts : List Nat) (g : Graph) (w : CoverWitness) : Bool :=
  ts.contains w.1 && iso w.1 g w.2

def isoCases (ts : List Nat) (gs : List Graph) (ws : List CoverWitness) : Bool :=
  match gs,ws with
  | [],[] => true
  | g::gs,w::ws => isoCase ts g w && isoCases ts gs ws
  | _,_ => false

theorem isoCases_sound {ts : List Nat} {gs : List Graph} {ws : List CoverWitness}
    (h : isoCases ts gs ws = true) : ∀ g ∈ gs, ∃ t p, t ∈ ts ∧ iso t g p = true := by
  induction gs generalizing ws with
  | nil => simp
  | cons g gs ih =>
    cases ws with
    | nil => simp [isoCases] at h
    | cons w ws =>
      simp only [isoCases, Bool.and_eq_true] at h
      intro x hx
      rcases List.mem_cons.mp hx with hx | hx
      · have hh : ts.contains w.1 = true ∧ iso w.1 g w.2 = true := by simpa [isoCase] using h.1
        exact ⟨w.1,w.2,List.contains_iff_mem.mp hh.1,hx ▸ hh.2⟩
      · exact ih h.2 x hx

-- Use the very same literal coefficient and sound unit-elimination checker
-- as the inverse-contraction theorem, but allow prescribed minor orders.
def minor8 (g r : Nat) (ms : List Matching) (ss : List Nat) : Bool :=
  r > 0 && ms.length == r && ss.length == r &&
  ms.all (validMatching 8 g) && ss.all (validColumn 8) && decide ss.Nodup &&
  unitElim (rowMatrix ms ss)

def RankLower8 (g r : Nat) : Prop := ∃ ms ss, minor8 g r ms ss = true

theorem minor8_injective {F : Type u} (M : ZSpace F) {g r : Nat} {ms : List Matching} {ss : List Nat}
    (v : List F) (hc : minor8 g r ms ss = true) (hv : v.length = r)
    (hn : ∀ row ∈ rowMatrix ms ss, dot M row v = M.zero) : ∀ x ∈ v, x = M.zero := by
  have h : (r > 0) ∧ ms.length = r ∧ ss.length = r ∧
      ms.all (validMatching 8 g) = true ∧ ss.all (validColumn 8) = true ∧ ss.Nodup ∧
      unitElim (rowMatrix ms ss) = true := by
    simpa [minor8, Bool.and_eq_true, and_assoc] using hc
  have hrow : (rowMatrix ms ss).length = r := by simp [rowMatrix, h.2.1]
  apply unitElim_injective M (rowMatrix ms ss) v _ (hv.trans hrow.symm) h.2.2.2.2.2.2 hn
  intro row hr
  obtain ⟨m,hm,rfl⟩ := List.mem_map.mp hr
  simp [hrow, h.2.2.1]

-- The extension induction is literal: adding any one bit preserves every
-- existing matching-graph edge. Already present edges may be added again.
def addEdge (g e : Nat) : Nat := g ||| 2^e

theorem graphEdges_mono_or (n g h : Nat) : graphEdges n g ⊆ graphEdges n (g ||| h) := by
  intro e he
  unfold graphEdges at he ⊢
  obtain ⟨⟨x,i⟩,hx,he⟩ := List.mem_filterMap.mp he
  by_cases hb : g.testBit i = true
  · simp [hb] at he
    exact List.mem_filterMap.mpr ⟨(x,i),hx,by simp [Nat.testBit_or,hb,he]⟩
  · simp [hb] at he

def extensions (bad : List Nat) : List Graph :=
  (bad.flatMap fun g => (List.range 28).map (addEdge g)).filterMap fun h =>
    if bad.contains h then none else some (graphEdges 8 h)

theorem extensions_mem {bad : List Nat} {g e : Nat} (hg : g ∈ bad) (he : e < 28)
    (hh : addEdge g e ∉ bad) : graphEdges 8 (addEdge g e) ∈ extensions bad := by
  unfold extensions
  refine List.mem_filterMap.mpr ⟨_,List.mem_flatMap.mpr ⟨g,hg,List.mem_map.mpr ⟨e,List.mem_range.mpr he,rfl⟩⟩,?_⟩
  have hfalse : bad.contains (addEdge g e) = false := by simpa using hh
  simpa using hh

def HasSat (ts : List Nat) (g : Nat) : Prop :=
  ∃ t p, t ∈ ts ∧ embeds 8 t (graphEdges 8 g) p = true

theorem hasSat_add {ts : List Nat} {g e : Nat} (h : HasSat ts g) : HasSat ts (addEdge g e) := by
  obtain ⟨t,p,ht,hp⟩ := h
  exact ⟨t,p,ht,embeds_mono (graphEdges_mono_or 8 g (2^e)) hp⟩

theorem extend_classify {ts bad : List Nat} {g : Nat} (es : List Nat)
    (h0 : g ∈ bad ∨ HasSat ts g) (he : ∀ e ∈ es, e < 28)
    (hcov : ∀ h ∈ extensions bad, ∃ w, coverCase 8 ts h w = true) :
    es.foldl addEdge g ∈ bad ∨ HasSat ts (es.foldl addEdge g) := by
  induction es generalizing g with
  | nil => exact h0
  | cons e es ih =>
    apply ih _ (fun x hx => he x (by simp [hx]))
    · rcases h0 with hb | hs
      · by_cases hm : addEdge g e ∈ bad
        · exact Or.inl hm
        · obtain ⟨w,hw⟩ := hcov _ (extensions_mem hb (he e (by simp)) hm)
          simp only [coverCase,Bool.and_eq_true] at hw
          exact Or.inr ⟨w.1,w.2,List.contains_iff_mem.mp hw.1,hw.2⟩
      · exact Or.inr (hasSat_add hs)

#print axioms bitCounts
#print axioms validPatterns_mem
#print axioms patternMaxGraphs_mem
#print axioms isoCases_sound
#print axioms minor8_injective
#print axioms extend_classify
end Order8Core24
