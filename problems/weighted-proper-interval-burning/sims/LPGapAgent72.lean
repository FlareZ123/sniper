import Std

namespace LPGapAgent72

-- A connector is active if and only if its chosen radius reaches the markers.
def bit (b : Bool) : Nat := if b then 1 else 0

def act : List Bool → Nat
  | [] => 0
  | a :: xs => bit a + act xs

-- Count all markers from the left exterior inactive connector to the right.
def unhitFrom : Bool → List Bool → Nat
  | a, [] => if a then 0 else 1
  | a, b :: xs => (if !a && !b then 1 else 0) + unhitFrom b xs

def doubleFrom : Bool → List Bool → Nat
  | _, [] => 0
  | a, b :: xs => (if a && b then 1 else 0) + doubleFrom b xs

def defectFrom : Bool → List Bool → Nat
  | _, [] => 0
  | a, b :: xs => (if a == b then 1 else 0) + defectFrom b xs

def unhit (xs : List Bool) : Nat := unhitFrom false xs

def doubleHit (xs : List Bool) : Nat := doubleFrom false xs

def defects : List Bool → Nat
  | [] => 0
  | a :: xs => defectFrom a xs

theorem balanceFrom (a : Bool) (xs : List Bool) :
    unhitFrom a xs + 2 * act xs + bit a = xs.length + 1 + doubleFrom a xs := by
  induction xs generalizing a with
  | nil => cases a <;> decide
  | cons b xs ih =>
    have h := ih b
    cases a <;> cases b <;>
      simp [unhitFrom, doubleFrom, act, bit] at h ⊢ <;> omega

theorem markerBalance (xs : List Bool) :
    unhit xs + 2 * act xs = xs.length + 1 + doubleHit xs := by
  simpa [unhit, doubleHit, bit] using balanceFrom false xs

theorem defectsFromBound (a : Bool) (xs : List Bool) :
    defectFrom a xs ≤ unhitFrom a xs + doubleFrom a xs := by
  induction xs generalizing a with
  | nil => cases a <;> decide
  | cons b xs ih =>
    have h := ih b
    cases a <;> cases b <;>
      simp [defectFrom, unhitFrom, doubleFrom] at h ⊢ <;> omega

theorem defectsBound (xs : List Bool) :
    defects xs ≤ unhit xs + doubleHit xs := by
  cases xs with
  | nil => decide
  | cons a xs =>
    have h := defectsFromBound a xs
    cases a <;> simp [defects, unhit, doubleHit, unhitFrom, doubleFrom] <;> omega

theorem budgetDefects (xs : List Bool) (T C : Nat)
    (hlen : xs.length = 2*T) (hp : unhit xs ≤ C+1)
    (ha : act xs ≤ T+C) : defects xs ≤ 4*C+1 := by
  have h := markerBalance xs
  have hd := defectsBound xs
  omega

-- Strip connector parity. An adjacent equal connector pair becomes a phase change.
def orient (flip a : Bool) : Bool := if flip then !a else a

def phaseFrom (flip : Bool) : List Bool → List Bool
  | [] => []
  | a :: xs => orient flip a :: phaseFrom (!flip) xs

def changeFrom : Bool → List Bool → Nat
  | _, [] => 0
  | a, b :: xs => (if a != b then 1 else 0) + changeFrom b xs

def changes : List Bool → Nat
  | [] => 0
  | a :: xs => changeFrom a xs

theorem phaseFrom_eq (flip a : Bool) (xs : List Bool) :
    changeFrom (orient (!flip) a) (phaseFrom flip xs) = defectFrom a xs := by
  induction xs generalizing flip a with
  | nil => rfl
  | cons b xs ih =>
    have h := ih (!flip) b
    cases flip <;> cases a <;> cases b <;>
      simp [phaseFrom, orient, changeFrom, defectFrom] at h ⊢ <;> omega

theorem phaseChanges (xs : List Bool) :
    changes (phaseFrom false xs) = defects xs := by
  cases xs with
  | nil => rfl
  | cons a xs =>
    simpa [phaseFrom, changes, defects] using phaseFrom_eq true a xs

-- Deleting any number of phase bits never increases the number of changes.
theorem changeTriangle (a b : Bool) (xs : List Bool) :
    changeFrom a xs ≤ (if a != b then 1 else 0) + changeFrom b xs := by
  cases xs with
  | nil => simp [changeFrom]
  | cons c xs => cases a <;> cases b <;> cases c <;> simp [changeFrom] <;> omega

theorem changeSublistFrom {xs ys : List Bool} (h : xs.Sublist ys) (a : Bool) :
    changeFrom a xs ≤ changeFrom a ys := by
  induction h generalizing a with
  | slnil => exact Nat.le_refl _
  | cons b h ih =>
    exact Nat.le_trans (ih a) (by simpa [changeFrom] using changeTriangle a b _)
  | cons_cons b h ih =>
    simp only [changeFrom]
    exact Nat.add_le_add_left (ih b) _

theorem changes_cons_ge (a : Bool) (xs : List Bool) : changes xs ≤ changes (a :: xs) := by
  cases xs with
  | nil => simp [changes]
  | cons b xs => simp [changes, changeFrom]

theorem changesSublist {xs ys : List Bool} (h : xs.Sublist ys) : changes xs ≤ changes ys := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons a h ih => exact Nat.le_trans ih (changes_cons_ge a _)
  | cons_cons a h ih => exact changeSublistFrom h a

def alternating (b : Bool) : Nat → List Bool
  | 0 => []
  | n+1 => b :: alternating (!b) n

theorem altFrom (b : Bool) (n : Nat) :
    changeFrom (!b) (alternating b n) = n := by
  induction n generalizing b with
  | zero => rfl
  | succ n ih =>
    have h := ih (!b)
    cases b <;> simp [alternating, changeFrom] at h ⊢ <;> omega

theorem alternatingChanges (b : Bool) (n : Nat) :
    changes (alternating b n) = n - 1 := by
  cases n with
  | zero => rfl
  | succ n =>
    have h := altFrom (!b) n
    simpa [alternating, changes] using h

abbrev Pair := Bool × Bool

def rawPairs : List Pair → List Bool
  | [] => []
  | (a,b) :: ps => a :: b :: rawPairs ps

def phasePairs : List Pair → List Bool
  | [] => []
  | (a,b) :: ps => a :: (!b) :: phasePairs ps

theorem rawLength (ps : List Pair) : (rawPairs ps).length = 2*ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => cases p; simp [rawPairs, ih]; omega

theorem phasePairs_eq (ps : List Pair) : phaseFrom false (rawPairs ps) = phasePairs ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih => cases p; simp [rawPairs, phasePairs, phaseFrom, orient, ih]

theorem phasePairs_append (ps qs : List Pair) : phasePairs (ps++qs) = phasePairs ps ++ phasePairs qs := by
  induction ps with
  | nil => rfl
  | cons p ps ih => cases p; simp [phasePairs, ih]

def highCount (o : Bool) : List Pair → Nat
  | [] => 0
  | (a,b) :: ps => bit (if o then b else a) + highCount o ps

def witnesses (o : Bool) : List (List Pair) → Prop
  | [] => True
  | ps :: rest => o ∈ phasePairs ps ∧ witnesses (!o) rest

theorem witnessSublist (o : Bool) (blocks : List (List Pair)) (hw : witnesses o blocks) :
    (alternating o blocks.length).Sublist (phasePairs blocks.flatten) := by
  induction blocks generalizing o with
  | nil => exact List.Sublist.slnil
  | cons ps rest ih =>
    change o ∈ phasePairs ps ∧ witnesses (!o) rest at hw
    have h1 : [o].Sublist (phasePairs ps) := List.singleton_sublist.mpr hw.1
    have h2 := ih (!o) hw.2
    simpa [alternating, List.flatten_cons, phasePairs_append] using h1.append h2

-- Literal weighted path: marker i is adjacent to connectors i-1 and i.
inductive Vertex where
  | marker (i : Nat)
  | connector (i : Nat)
  deriving DecidableEq, Repr

def Adj : Vertex → Vertex → Prop
  | .marker i, .connector j => i = j ∨ i = j+1
  | .connector j, .marker i => i = j ∨ i = j+1
  | _, _ => False

def weight (W : Nat) (w : Nat → Nat) : Vertex → Nat
  | .marker _ => W
  | .connector i => w i

-- A walk's cost charges each departure, never the final vertex.
inductive Walk (W : Nat) (w : Nat → Nat) : Vertex → Vertex → Nat → Prop where
  | nil (s : Vertex) : Walk W w s s 0
  | step {s u t : Vertex} {d : Nat} :
      Adj s u → Walk W w u t d → Walk W w s t (weight W w s + d)

def Reaches (W : Nat) (w : Nat → Nat) (r : Nat) (s t : Vertex) : Prop :=
  ∃ d, d ≤ r ∧ Walk W w s t d

theorem heavyMarkerNoDeparture {W : Nat} {w : Nat → Nat} {i : Nat}
    {t : Vertex} {d : Nat} (h : Walk W w (.marker i) t d) (hd : d < W) :
    t = .marker i := by
  cases h with
  | nil => rfl
  | step ha ht => simp [weight] at hd; omega

-- Exact local reachability of the weighted path at any radius below W.
theorem localReach {W : Nat} {w : Nat → Nat} {r : Nat} (hr : r < W)
    {s t : Vertex} : Reaches W w r s t ↔ s=t ∨ ∃ i j,
      s = .connector i ∧ t = .marker j ∧ (j=i ∨ j=i+1) ∧ w i ≤ r := by
  constructor
  · intro ⟨d,hd,hw⟩
    cases hw with
    | nil => exact Or.inl rfl
    | @step s u t d ha ht =>
      cases s with
      | marker i => simp [weight] at hd; omega
      | connector i =>
        cases u with
        | connector j => simp [Adj] at ha
        | marker j =>
          simp only [weight] at hd
          have htarget := heavyMarkerNoDeparture ht (by omega)
          exact Or.inr ⟨i,j,rfl,htarget,ha,by omega⟩
  · intro h
    rcases h with h | ⟨i,j,rfl,rfl,ha,hw⟩
    · subst t; exact ⟨0,Nat.zero_le _,Walk.nil _⟩
    · exact ⟨w i,hw,by simpa [weight] using (Walk.step (W:=W) (w:=w) (d:=0) (s:=Vertex.connector i) (u:=Vertex.marker j) ha (Walk.nil (.marker j)))⟩

-- Distinct slot counting, with no restriction that a source uses its own band.
theorem slotCapacity (radii : List Nat) (H h : Nat)
    (hn : radii.Nodup) (hs : ∀ r ∈ radii, r < H) :
    radii.countP (fun r => h ≤ r) ≤ H-h := by
  rw [List.countP_eq_length_filter]
  let rs := radii.filter (fun r => h ≤ r)
  have hnd : rs.Nodup := List.Nodup.sublist List.filter_sublist hn
  have hsub : rs ⊆ List.range' h (H-h) := by
    intro r hm
    have hh := List.mem_filter.mp hm
    have hr := hs r hh.1
    have hlo : h ≤ r := by simpa using hh.2
    apply List.mem_range'.mpr
    exact ⟨r-h,by omega,by omega⟩
  simpa [rs] using hnd.length_le_of_subset hsub

-- At a positive threshold r inside a band, the equal mixture of the two
-- parity configurations has R full demands at l and R/2 at h in expectation.
-- The inequality is doubled, so the certificate uses only natural integers.
theorem fractionalBand (later R x : Nat) (hx : x < R) (he : R % 2 = 0) :
    2*later + (if x=0 then 2*R else if x ≤ R/2 then R else 0)
      ≤ 2*(later+R-x) := by
  split
  · rename_i h; omega
  · split <;> omega

-- Any fractional partition with m total expected pieces and a expected
-- non-singleton pieces needs m+2a >= N. The inequality is homogeneous and
-- this version represents arbitrary rationals by a common denominator.
theorem fractionalMinimum (T b den m a : Nat) (hd : 0 < den)
    (hcover : den*(4*T+1) ≤ m+2*a)
    (hm : m ≤ den*b) (ha : a+den*(T+1) ≤ den*b) : 2*T+1 ≤ b := by
  have hmul : den*(2*T+1) ≤ den*b := by
    simp only [Nat.mul_add, Nat.mul_one, Nat.mul_left_comm den 4 T, Nat.mul_left_comm den 2 T] at *
    omega
  exact Nat.le_of_mul_le_mul_left hmul hd

-- The exact upper witness adds C high connectors to the all-low choice.
-- Every extra activation covers a different 00 boundary; at most C extra
-- positive demands occur at any suffix. All remaining demands are zero.
theorem upperCapacity (T C r A0 Aextra : Nat)
    (hr : r ≤ 2*T+1) (h0 : A0 ≤ 2*T+1-r) (he : Aextra ≤ C) :
    A0+Aextra ≤ 2*T+C+2-r := by omega

theorem upperTotal (T C : Nat) : 2*T+(C+2) = 2*T+C+2 := by omega

-- Sharper suffix obstruction: every suffix of 2M connectors has 2M markers
-- to its right, counted excluding its left boundary. Each active connector
-- covers at most two of those markers. This uses all actual later activations,
-- not merely one per nonempty later pair.
def tailUnhit : List Bool → Nat
  | [] => 0
  | a :: xs => unhitFrom a xs

theorem tailUnhit_le (xs : List Bool) : tailUnhit xs ≤ unhit xs := by
  cases xs with
  | nil => decide
  | cons a xs => cases a <;> simp [tailUnhit, unhit, unhitFrom]

theorem tailUnhit_cons_ge (a : Bool) (xs : List Bool) :
    tailUnhit xs ≤ tailUnhit (a::xs) := by
  cases xs with
  | nil => simp [tailUnhit]
  | cons b xs => simp [tailUnhit, unhitFrom]

theorem tailUnhit_suffix (xs ys : List Bool) : tailUnhit ys ≤ tailUnhit (xs++ys) := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons a xs ih => exact Nat.le_trans ih (tailUnhit_cons_ge a _)

theorem tailCover (xs : List Bool) : xs.length ≤ tailUnhit xs + 2*act xs := by
  cases xs with
  | nil => decide
  | cons a xs =>
    have h := balanceFrom a xs
    simp only [tailUnhit, act, List.length_cons]
    omega

theorem rawPairs_append (ps qs : List Pair) : rawPairs (ps++qs) = rawPairs ps ++ rawPairs qs := by
  induction ps with
  | nil => rfl
  | cons p ps ih => cases p; simp [rawPairs, ih]

theorem act_append (xs ys : List Bool) : act (xs++ys) = act xs + act ys := by
  induction xs with
  | nil => simp [act]
  | cons a xs ih => simp [act, ih]; omega

theorem noLow_act (o : Bool) (ps : List Pair) (h : o ∉ phasePairs ps) :
    act (rawPairs ps) = highCount o ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    have ht : o ∉ phasePairs ps := by
      intro hm; apply h; simp [phasePairs, hm]
    have he := ih ht
    cases o <;> cases a <;> cases b <;>
      simp [phasePairs, rawPairs, act, highCount, bit] at h ⊢ <;> omega

def actualSuffixOK (C : Nat) (o : Bool) : List (List Pair) → Prop
  | [] => True
  | ps :: rest =>
      highCount o ps + act (rawPairs rest.flatten) ≤ ps.length + rest.flatten.length - ps.length/2 + C ∧
      actualSuffixOK C (!o) rest

theorem sharpSuffixWitnesses (C R : Nat) (o : Bool) (blocks : List (List Pair))
    (hr : 3*C+2 ≤ R) (he : R%2=0)
    (hlen : ∀ ps ∈ blocks, ps.length = R)
    (hp : tailUnhit (rawPairs blocks.flatten) ≤ C+1)
    (hcap : actualSuffixOK C o blocks) : witnesses o blocks := by
  induction blocks generalizing o with
  | nil => trivial
  | cons ps rest ih =>
    change highCount o ps + act (rawPairs rest.flatten) ≤ ps.length + rest.flatten.length - ps.length/2 + C ∧
      actualSuffixOK C (!o) rest at hcap
    have hl := hlen ps (by simp)
    have ht : tailUnhit (rawPairs rest.flatten) ≤ C+1 := by
      have hs := tailUnhit_suffix (rawPairs ps) (rawPairs rest.flatten)
      simp only [List.flatten_cons, rawPairs_append] at hp
      omega
    have hcov := tailCover (rawPairs (ps++rest.flatten))
    simp only [rawLength, List.length_append, rawPairs_append, act_append] at hcov
    have hp' : tailUnhit (rawPairs ps ++ rawPairs rest.flatten) ≤ C+1 := by
      simpa [List.flatten_cons, rawPairs_append] using hp
    have hw : o ∈ phasePairs ps := by
      by_cases hn : o ∈ phasePairs ps
      · exact hn
      · have hh := noLow_act o ps hn
        have hc := hcap.1
        omega
    exact ⟨hw, ih (!o) (by intro p hp; exact hlen p (by simp [hp])) ht hcap.2⟩

-- If C is below both claimed exact upper slacks, the actual slot suffix
-- capacities and the literal marker count are contradictory.
theorem noScheduleSharp (C R : Nat) (blocks : List (List Pair))
    (hJ : 4*C+3 ≤ blocks.length) (hR : 3*C+2 ≤ R) (he : R%2=0)
    (hlen : ∀ ps ∈ blocks, ps.length = R)
    (hp : unhit (rawPairs blocks.flatten) ≤ C+1)
    (ha : act (rawPairs blocks.flatten) ≤ blocks.flatten.length+C)
    (hcap : actualSuffixOK C true blocks) : False := by
  have hw := sharpSuffixWitnesses C R true blocks hR he hlen
    (Nat.le_trans (tailUnhit_le _) hp) hcap
  have hs := witnessSublist true blocks hw
  have hc := changesSublist hs
  rw [alternatingChanges, ← phasePairs_eq, phaseChanges] at hc
  have hd := budgetDefects (rawPairs blocks.flatten) blocks.flatten.length C (rawLength _) hp ha
  omega

-- The two floor/ceiling thresholds used in the exact analytic construction.
def gap (J R : Nat) : Nat := min ((J+1)/4) ((R+1)/3)

theorem belowGap (J R C : Nat) (h : C < gap J R) : 4*C+3 ≤ J ∧ 3*C+2 ≤ R := by
  simp only [gap, Nat.lt_min] at h
  omega

theorem widthThreshold (R C : Nat) (h : (R+1)/3 ≤ C) : R ≤ 3*C+1 := by omega

theorem switchThreshold (J C : Nat) (h : (J+1)/4 ≤ C) : (J-1)/2 ≤ 2*C := by omega

-- For the all-low upper construction, Z double-hit boundaries and Z+1
-- unhit markers can be repaired by q=max(0,Z-C) extra activations.
theorem switchRepair (Z C : Nat) (hz : Z ≤ 2*C) :
    Z-C ≤ C ∧ 1+Z-(Z-C) ≤ C+1 := by omega

-- Constant-phase omissions: removing g actives adds 2g unhit markers.
theorem constantRepair (R C : Nat) (he : R%2=0) (h : R ≤ 3*C) :
    2*(R/2-C) ≤ C := by omega

-- Critical case: R=3C+1; a single double-active pair hits both endpoints,
-- then g omissions use exactly the C+1 available unhit-marker sources.
theorem criticalRepair (R C : Nat) (he : R%2=0) (h : R=3*C+1) :
    2*(R/2-C)=C+1 ∧ 1 ≤ C := by omega

theorem criticalBandZero (R C g : Nat) (hg : g=R/2-C) :
    R+g ≥ R/2-C ∧ R+g ≥ 1+(R/2-C) ∨ R=0 := by omega

#print axioms noScheduleSharp
#print axioms belowGap
#print axioms localReach
#print axioms slotCapacity
#print axioms fractionalBand
#print axioms fractionalMinimum
#print axioms upperCapacity
#print axioms switchRepair
#print axioms constantRepair
#print axioms criticalRepair

end LPGapAgent72
