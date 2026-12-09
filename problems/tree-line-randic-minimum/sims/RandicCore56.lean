import Std

namespace RandicCore56

-- Integer radical enclosure, universally valid for every positive radicand.
def invLo (scale q : Nat) : Nat := Nat.sqrt (scale * scale / q)

theorem invLo_square (scale q : Nat) (hq : 0 < q) :
    invLo scale q * invLo scale q * q ≤ scale * scale ∧
    scale * scale < (invLo scale q + 1) * (invLo scale q + 1) * q := by
  constructor
  · exact (Nat.le_div_iff_mul_le hq).mp (Nat.sqrt_le _)
  · exact (Nat.div_lt_iff_lt_mul hq).mp (Nat.lt_succ_sqrt _)

-- The integer endpoints, when interpreted over positive real square roots,
-- enclose S/sqrt(q).  The real-number interpretation is analytic.
def S : Nat := 1000000
-- Explicit finite radical table permits kernel reduction without invoking the
-- well-founded Nat.sqrt implementation on each masked graph.
def table : Array Nat := #[0,1000000,707106,577350,500000,447213,408248,377964,353553,333333,316227,301511,288675,277350,267261,258198,250000,242535,235702,229415,223606,218217,213200,208514,204124,200000,196116,192450,188982,185695,182574,179605,176776,174077,171498,169030,166666]
def tableLo (q : Nat) : Nat := table[q]?.getD 0

theorem table_certificate : (List.range 36).all (fun i =>
    let q := i+1
    let l := tableLo q
    l*l*q ≤ S*S && S*S < (l+1)*(l+1)*q) = true := by decide

abbrev E := Nat × Nat

def touches (e f : E) : Bool :=
  e != f && (e.1 == f.1 || e.1 == f.2 || e.2 == f.1 || e.2 == f.2)

def lineDeg (es : List E) (e : E) : Nat := (es.filter (touches e)).length

def products (es : List E) : List Nat :=
  es.zipIdx.flatMap fun (e,i) =>
    ((es.drop (i+1)).filter (touches e)).map fun f => lineDeg es e * lineDeg es f

def lo (es : List E) : Nat := ((products es).map tableLo).sum

def hi (es : List E) : Nat := ((products es).map fun q => tableLo q + 1).sum

def broom : List E := [(0,1),(0,2),(0,3),(3,4)]
def path5 : List E := [(0,1),(1,2),(2,3),(3,4)]
def path4 : List E := [(0,1),(1,2),(2,3)]
def path3 : List E := [(0,1),(1,2)]

theorem broom_exact : products broom = [4,6,6,3] := by decide

theorem path5_exact : products path5 = [2,4,2] := by decide

theorem literal_disproof_certificate : hi broom < lo path5 := by decide

-- Small connected-root statement via literal masks, not tree-only words.
def edgeUniverse (n : Nat) : List E :=
  (List.range n).flatMap fun a =>
    ((List.range n).filter (fun b => a < b)).map fun b => (a,b)

def maskEdges (n mask : Nat) : List E :=
  ((edgeUniverse n).zipIdx.filter fun (_,i) => mask.testBit i).map Prod.fst

def adjacent (es : List E) (a b : Nat) : Bool := es.contains (a,b) || es.contains (b,a)

def reached (n : Nat) (es : List E) : List Nat :=
  (List.range n).foldl (fun r _ => (List.range n).filter
    (fun v => r.contains v || r.any (fun w => adjacent es v w))) [0]

def connected (n : Nat) (es : List E) : Bool := (reached n es).length == n

def rootDeg (n : Nat) (es : List E) (v : Nat) : Nat :=
  ((List.range n).filter (adjacent es v)).length

def numDeg (n : Nat) (es : List E) (d : Nat) : Nat :=
  ((List.range n).filter fun v => rootDeg n es v == d).length

def target (n : Nat) (es : List E) : Bool :=
  es.length == n-1 &&
    (if n == 3 then true else if n == 4 then numDeg n es 2 == 2
     else numDeg n es 3 == 1 && numDeg n es 2 == 1 && numDeg n es 1 == 3)

def targetEdges (n : Nat) : List E := if n == 3 then path3 else if n == 4 then path4 else broom

def smallGood (n mask : Nat) : Bool :=
  let es := maskEdges n mask
  let ps := products es
  let ts := products (targetEdges n)
  !connected n es || (ps.all (fun q => 0 < q && q ≤ 36) &&
    ((target n es && (List.range 37).all (fun q => ps.count q == ts.count q)) ||
      hi (targetEdges n) < lo es))

def exhaustive (n : Nat) : Bool := (List.range (2^(edgeUniverse n).length)).all (smallGood n)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small3 : exhaustive 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small4 : exhaustive 4 = true := by decide
-- The full n=5..7 mask census is the separately replayed C++ certificate.
-- These concrete source-witness incidence checks use the kernel only.
theorem broom_connected : connected 5 broom = true := by decide
theorem broom_shape : target 5 broom = true := by decide
theorem path5_connected : connected 5 path5 = true := by decide

-- Abstract exact recurrence behind the finite relaxed core DP.
structure Profile where
  mass : Nat
  mark : Bool
  cost : Nat

def marker (p : Profile) : Nat := if p.mark then 1 else 0

def massSum (xs : List Profile) : Nat := (xs.map Profile.mass).sum
def markSum (xs : List Profile) : Nat := (xs.map marker).sum
def costSum (xs : List Profile) : Nat := (xs.map Profile.cost).sum

-- Lookup returns some certified local lower numerator, or none if no
-- admissible profile exists. The recurrence takes the min over each split.
def coreDP (loc : Nat → Bool → Option Nat) : Nat → Nat → Nat → Option Nat
  | 0, m, k => if m == 0 && k == 0 then some 0 else none
  | i+1, m, k =>
    ((List.range (m+1)).flatMap fun a =>
      [false,true].filterMap fun mark => do
        let b := if mark then 1 else 0
        if b > k then none else
          let l ← loc a mark
          let z ← coreDP loc i (m-a) (k-b)
          some (l+z)).min?

private theorem min_some_le_of_mem (xs : List Nat) (a : Nat) (ha : a ∈ xs) :
    ∃ z, xs.min? = some z ∧ z ≤ a := by
  cases h : xs.min? with
  | none =>
    have e := List.min?_eq_none_iff.mp h
    subst xs
    simp at ha
  | some z => exact ⟨z, rfl, (List.min?_eq_some_iff.mp h).2 a ha⟩

-- Every actual sequence of core vertices has an exact-mass/marker DP
-- certificate no larger than the sum of its certified local costs.
theorem coreDP_sound (loc : Nat → Bool → Option Nat) (xs : List Profile)
    (h : ∀ p ∈ xs, ∃ l, loc p.mass p.mark = some l ∧ l ≤ p.cost) :
    ∃ z, coreDP loc xs.length (massSum xs) (markSum xs) = some z ∧ z ≤ costSum xs := by
  induction xs with
  | nil => exact ⟨0, rfl, Nat.le_refl _⟩
  | cons p ps ih =>
    obtain ⟨l, hl, hle⟩ := h p (by simp)
    obtain ⟨z, hz, hzle⟩ := ih (fun q hq => h q (by simp [hq]))
    simp only [List.length_cons, massSum, markSum, costSum, List.map_cons, List.sum_cons]
      at hz ⊢
    simp only [coreDP]
    let candidates := (List.range (p.mass + (List.map Profile.mass ps).sum + 1)).flatMap fun a =>
      [false,true].filterMap fun mark => do
        let b := if mark then 1 else 0
        if b > marker p + (List.map marker ps).sum then none else
          let l ← loc a mark
          let z ← coreDP loc ps.length (p.mass + (List.map Profile.mass ps).sum - a)
            (marker p + (List.map marker ps).sum - b)
          some (l+z)
    have hm : l+z ∈ candidates := by
      apply List.mem_flatMap.mpr
      refine ⟨p.mass, List.mem_range.mpr (by omega), ?_⟩
      apply List.mem_filterMap.mpr
      refine ⟨p.mark, by cases p.mark <;> simp, ?_⟩
      have hb : ¬ marker p > marker p + (List.map marker ps).sum := by omega
      change (if marker p > marker p + (List.map marker ps).sum then none else
        loc p.mass p.mark >>= fun a =>
          coreDP loc ps.length (p.mass + (List.map Profile.mass ps).sum - p.mass)
            (marker p + (List.map marker ps).sum - marker p) >>= fun b => some (a+b)) = some (l+z)
      simp [hb, hl, hz, Nat.add_sub_cancel_left]
    obtain ⟨w, hw, hwle⟩ := min_some_le_of_mem candidates (l+z) hm
    exact ⟨w, hw, Nat.le_trans hwle (Nat.add_le_add hle hzle)⟩

#print axioms invLo_square
#print axioms table_certificate
#print axioms broom_exact
#print axioms path5_exact
#print axioms literal_disproof_certificate
#print axioms small3
#print axioms small4
#print axioms broom_connected
#print axioms broom_shape
#print axioms path5_connected
#print axioms coreDP_sound
end RandicCore56
