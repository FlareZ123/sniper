import Std

/-! Graph-level finite matching capacities and path imbalance, followed by
arithmetic obligations for the gap-one separator theorem. No imported graph
cyclability theorems are asserted or formalized in this file. -/
namespace GapOne28

structure Graph (V : Type) where
  adj : V → V → Prop
  side : V → Bool
  opposite : ∀ x y, adj x y → side x ≠ side y

-- A matching of the remaining vertices is represented by its mate involution.
def PerfectOn {V : Type} (G : Graph V) (live : V → Bool) (mate : V → V) : Prop :=
  ∀ x, live x = true → live (mate x) = true ∧ mate (mate x) = x ∧ G.adj x (mate x)

def Separate {V : Type} (G : Graph V) (shore port : V → Bool) : Prop :=
  ∀ x y, shore x = true → G.adj x y → shore y = true ∨ port y = true

def vertices {V : Type} (xs : List V) (region side live : V → Bool) (b : Bool) : List V :=
  xs.filter fun x => region x && (side x == b) && live x

theorem mem_vertices {V : Type} (xs : List V) (region side live : V → Bool)
    (b : Bool) (x : V) : x ∈ vertices xs region side live b ↔
    x ∈ xs ∧ region x = true ∧ side x = b ∧ live x = true := by
  simp [vertices, and_assoc]

theorem mapNodupOn {V : Type} (f : V → V) (xs : List V) (h : xs.Nodup)
    (inj : ∀ x y, x ∈ xs → y ∈ xs → f x = f y → x = y) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,eq⟩ := List.mem_map.mp hm
      have he := inj b a (List.mem_cons_of_mem _ hb) (List.mem_cons_self ..) eq
      exact h.1 (he ▸ hb)
    · exact ih h.2 (fun x y hx hy e => inj x y (List.mem_cons_of_mem _ hx) (List.mem_cons_of_mem _ hy) e)

/-- Actual graph/matching statement, not an arithmetic restatement: in any
finite enumeration, each live vertex of either color in a shore has a distinct
mate of the opposite color, in that shore or a live boundary port. -/
theorem matchingCapacity {V : Type} (G : Graph V) (xs : List V)
    (complete : ∀ x, x ∈ xs) (nd : xs.Nodup) (shore port live : V → Bool)
    (mate : V → V) (sep : Separate G shore port) (pm : PerfectOn G live mate) (b : Bool) :
    (vertices xs shore G.side live b).length ≤
      (vertices xs shore G.side live (!b)).length + (vertices xs port G.side live (!b)).length := by
  let src := vertices xs shore G.side live b
  let dst := vertices xs shore G.side live (!b) ++ vertices xs port G.side live (!b)
  have sn : src.Nodup := by
    unfold src vertices
    exact List.Sublist.nodup List.filter_sublist nd
  have mn : (src.map mate).Nodup := mapNodupOn mate src sn (by
    intro x y hx hy eq
    have lx := ((mem_vertices xs shore G.side live b x).mp hx).2.2.2
    have ly := ((mem_vertices xs shore G.side live b y).mp hy).2.2.2
    calc x = mate (mate x) := (pm x lx).2.1.symm
      _ = mate (mate y) := congrArg mate eq
      _ = y := (pm y ly).2.1)
  have sub : src.map mate ⊆ dst := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    obtain ⟨_,hs,hc,hl⟩ := (mem_vertices xs shore G.side live b x).mp hx
    obtain ⟨ml,_,adj⟩ := pm x hl
    have opp := G.opposite x (mate x) adj
    have co : G.side (mate x) = !b := by
      rw [hc] at opp
      cases b <;> cases h : G.side (mate x) <;> simp_all
    rcases sep x (mate x) hs adj with h | h
    · exact List.mem_append_left _ ((mem_vertices xs shore G.side live (!b) _).mpr ⟨complete _,h,co,ml⟩)
    · exact List.mem_append_right _ ((mem_vertices xs port G.side live (!b) _).mpr ⟨complete _,h,co,ml⟩)
  simpa [src,dst] using List.Nodup.length_le_of_subset mn sub

/-- Specialization to the literal vertex set Fin n, with no enumeration
completeness or uniqueness assumptions left to the caller. -/
theorem finiteMatchingCapacity {n : Nat} (G : Graph (Fin n))
    (shore port live : Fin n → Bool) (mate : Fin n → Fin n)
    (sep : Separate G shore port) (pm : PerfectOn G live mate) (b : Bool) :
    (vertices (List.finRange n) shore G.side live b).length ≤
      (vertices (List.finRange n) shore G.side live (!b)).length +
      (vertices (List.finRange n) port G.side live (!b)).length :=
  matchingCapacity G (List.finRange n) List.mem_finRange (List.nodup_finRange n)
    shore port live mate sep pm b

def sideVal (b : Bool) : Int := if b then 1 else 0
def signed (b : Bool) : Int := 2 * sideVal b - 1

def imbalance {V : Type} (G : Graph V) (xs : List V) : Int :=
  (xs.map fun x => signed (G.side x)).sum

-- Internals exclude the two endpoints. The inductive relation says exactly
-- that consecutive graph vertices are adjacent. Simplicity is not required
-- for the signed-count identity (it is needed when using vertex sets).
inductive WalkThrough {V : Type} (G : Graph V) : V → List V → V → Prop where
  | direct {p q} : G.adj p q → WalkThrough G p [] q
  | step {p u rest q} : G.adj p u → WalkThrough G u rest q → WalkThrough G p (u :: rest) q

theorem edgeSideSum {V : Type} (G : Graph V) {p q : V} (h : G.adj p q) :
    sideVal (G.side p) + sideVal (G.side q) = 1 := by
  have hne := G.opposite p q h
  cases hp : G.side p <;> cases hq : G.side q <;> simp_all [sideVal]

/-- The imbalance consumed by the path internals is 1 minus the number of
A endpoints. This is the parity bridge used in every lifted cycle. -/
theorem pathImbalance {V : Type} (G : Graph V) {p q : V} {xs : List V}
    (h : WalkThrough G p xs q) :
    imbalance G xs = 1 - sideVal (G.side p) - sideVal (G.side q) := by
  induction h with
  | direct h =>
    have he := edgeSideSum G h
    simp [imbalance]
    omega
  | @step p u rest q he _ ih =>
    have es := edgeSideSum G he
    simp only [imbalance, List.map_cons, List.sum_cons] at ih ⊢
    simp only [signed] at ih ⊢
    omega

-- Decompose the cardinality of each color in a region into surviving and
-- deleted vertices. This is a genuine finite-set identity for nodup xs.
theorem splitCount {V : Type} (xs : List V) (region side live : V → Bool) (b : Bool) :
    (vertices xs region side (fun _ => true) b).length =
    (vertices xs region side live b).length + (vertices xs region side (fun x => !live x) b).length := by
  induction xs with
  | nil => simp [vertices]
  | cons x xs ih =>
    cases hr : region x <;> cases hs : side x <;> cases hl : live x <;> cases b <;>
      simp [vertices, hr, hs, hl] at ih ⊢ <;> omega

/-- Signed residual Hall capacity derived from an actual perfect matching. -/
theorem residualCapacity {n : Nat} (G : Graph (Fin n))
    (shore port live : Fin n → Bool) (mate : Fin n → Fin n)
    (sep : Separate G shore port) (pm : PerfectOn G live mate) :
    let xs := List.finRange n;
    let fa : Int := ((vertices xs shore G.side live true).length : Nat);
    let fb : Int := ((vertices xs shore G.side live false).length : Nat);
    let pa : Int := ((vertices xs port G.side live true).length : Nat);
    let pb : Int := ((vertices xs port G.side live false).length : Nat);
    -pa ≤ fa - fb ∧ fa - fb ≤ pb := by
  have ha := finiteMatchingCapacity G shore port live mate sep pm true
  have hb := finiteMatchingCapacity G shore port live mate sep pm false
  simp only [Bool.not_true, Bool.not_false] at ha hb
  dsimp
  omega

-- The one S-edge variant: the F path starts at the A end of that edge,
-- the R path at its B end, and they share their other endpoint. The third
-- endpoint consumes one extra B port. e is the number of A endpoints of F.
-- hUpper is precisely the upper residual inequality, after pathImbalance
-- and splitCount, with a=|A∩S| and b=|B∩S|.
theorem separatorEdgeCapacity (a b f jA jB tA tB e : Int)
    (hLower : -(a-jA-tA-e) ≤ f-(jB-jA+1-e))
    (hUpper : f-(jB-jA+1-e) ≤ b-jB-tB-(2-e)-1) :
    jB+tA ≤ a+f-1 ∧ jA+tB ≤ b-f-2 := by omega

theorem smallResidualEdgeTargets (k a g : Int)
    (h : (k=6 ∧ a=3 ∧ g=3) ∨ (k=7 ∧ a=3 ∧ g=4)) :
    a-1 ≥ 2 ∧ k-g-1 = 2 := by omega

theorem eightMixedEdgeTarget (k g : Int) (hk : k=8) (hg : g=4) :
    2+1 = k-g-1 := by omega

theorem eightPrivateAllocation : (8 : Int)-3-3 = 2 ∧ 3+2+2 ≥ 2*3+1 := by decide

-- Counting missing incidences. Each row misses at most one or two columns.
theorem oneLowColumn (d : Int) (hd : d ≥ 10) : 2*(d-3) > d-1 := by omega
theorem twoLowColumns (d : Int) (hd : d ≥ 10) : 3*(d-3) > 2*d := by omega
theorem enoughGoodRows (d : Int) (hd : d ≥ 10) : d-6 ≥ 4 ∧ d-3 ≥ 7 := by omega

theorem hallMono (d m : Int) (hd : d ≥ 10) (hm : 2*m ≤ d-1 ∧ d-1 ≤ 2*m+1) :
    (d-2)+m > d ∧ (d-1)+m > d+1 ∧ 4*(d-5) > d-1 ∧ m ≥ 4 := by omega

theorem closureThresholds (d : Int) (hd : d ≥ 10) :
    2*(d-1) ≥ d+1 ∧ (d-1)+2 ≥ d+1 ∧ (d-2)+2 ≥ d ∧ (d-2)+3 ≥ d+1 := by omega

end GapOne28
#print axioms GapOne28.matchingCapacity
#print axioms GapOne28.finiteMatchingCapacity
#print axioms GapOne28.pathImbalance
#print axioms GapOne28.splitCount
#print axioms GapOne28.residualCapacity
#print axioms GapOne28.separatorEdgeCapacity
#print axioms GapOne28.smallResidualEdgeTargets
#print axioms GapOne28.eightMixedEdgeTarget
#print axioms GapOne28.eightPrivateAllocation
#print axioms GapOne28.oneLowColumn
#print axioms GapOne28.twoLowColumns
#print axioms GapOne28.enoughGoodRows
#print axioms GapOne28.hallMono
#print axioms GapOne28.closureThresholds
