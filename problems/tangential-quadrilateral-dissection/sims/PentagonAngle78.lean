import Std
import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

/-! Independent threshold-SAT certificate for the exact 120-bin angle cover.
The analytic trigonometric enclosure is separate. This file connects actual
integer angles to the CNF and uses the proved sound LRAT checker. -/
namespace PentagonAngle78
open Std.Sat
open Std.Tactic.BVDecide
open Std.Sat
open Std.Tactic.BVDecide

abbrev Box := Nat × Nat × Nat × Nat
abbrev Lit := Nat × Bool

def v (g k : Nat) : Nat := g * 241 + k
def pos (g k : Nat) : Lit := (v g k, true)
def neg (g k : Nat) : Lit := (v g k, false)
def pref (xs : Nat → Nat) : Nat → Nat
  | 0 => 0
  | i+1 => pref xs i + xs i

def val (xs : Nat → Nat) (g : Nat) : Nat := if g < 10 then xs g else pref xs (g-10)
def assign (xs : Nat → Nat) (n : Nat) : Bool :=
  decide (n%241 ≤ val xs (n/241))

theorem assign_v (xs : Nat → Nat) (g k : Nat) (hk : k < 241) :
    assign xs (v g k) = decide (k ≤ val xs g) := by
  have h1 : v g k % 241 = k := by unfold v; omega
  have h2 : v g k / 241 = g := by unfold v; omega
  simp [assign, h1, h2]

def chain : List (List Lit) := (List.range 21).flatMap fun g =>
  [[pos g 0]] ++ (List.range 240).map fun k => [neg g (k+1), pos g k]
def domain : List (List Lit) := (List.range 10).map fun i => [neg i 120]
def ends : List (List Lit) := [[neg 10 1], [neg 20 240]]
def signs : List (List Lit) := (List.range 119).flatMap fun j =>
  [[neg 1 (j+1), pos 0 (j+1)], [neg 2 (j+1), pos 3 (j+1)]]
def edges (boxes : List Box) : List (List Lit) := (List.range 5).flatMap fun i =>
  let a := 2*i; let b := a+1; let c := (a+2)%10; let d := (a+3)%10
  ((List.range 119).map fun j => [neg a (j+1), neg b (119-j)]) ++
  boxes.map (fun p => [pos a (p.1+1), pos b (p.2.1+1),
    pos c (p.2.2.1+1), pos d (p.2.2.2+1)])
def adds : List (List Lit) := (List.range 10).flatMap fun i =>
  (List.range 241).flatMap fun k => (List.range 120).map fun l =>
    [neg (10+i) k, neg i l, pos (11+i) (min 240 (k+l))]
def clauses (boxes : List Box) : List (List Lit) :=
  chain ++ domain ++ ends ++ signs ++ edges boxes ++ adds

def cnf (boxes : List Box) : CNF Nat := ⟨((clauses boxes).map CNF.Clause.ofLiterals).toArray⟩

def Holds (xs : Nat → Nat) (l : List Lit) : Prop := ∃ q ∈ l, assign xs q.1 = q.2

theorem holds_pos (xs : Nat → Nat) (l : List Lit) (g k : Nat)
    (hk : k < 241) (hm : pos g k ∈ l) (h : k ≤ val xs g) : Holds xs l := by
  refine ⟨pos g k, hm, ?_⟩
  simp [pos, assign_v xs g k hk, h]

theorem holds_neg (xs : Nat → Nat) (l : List Lit) (g k : Nat)
    (hk : k < 241) (hm : neg g k ∈ l) (h : val xs g < k) : Holds xs l := by
  refine ⟨neg g k, hm, ?_⟩
  simp [neg, assign_v xs g k hk, Nat.not_le.mpr h]

theorem chain_holds (xs : Nat → Nat) (l : List Lit) (h : l ∈ chain) : Holds xs l := by
  simp only [chain, List.mem_flatMap, List.mem_range, List.mem_append, List.mem_singleton,
    List.mem_map] at h
  obtain ⟨g, hg, h⟩ := h
  rcases h with rfl | ⟨k, hk, rfl⟩
  · apply holds_pos xs _ g 0 (by decide) (by simp) (Nat.zero_le _)
  · by_cases hv : val xs g < k+1
    · exact holds_neg xs _ g (k+1) (by omega) (by simp) hv
    · exact holds_pos xs _ g k (by omega) (by simp) (by omega)

theorem domain_holds (xs : Nat → Nat) (hx : ∀ i<10, xs i < 120)
    (l : List Lit) (h : l ∈ domain) : Holds xs l := by
  simp only [domain, List.mem_map, List.mem_range] at h
  obtain ⟨i, hi, rfl⟩ := h
  exact holds_neg xs _ i 120 (by decide) (by simp) (by simpa [val, hi] using hx i hi)

theorem ends_holds (xs : Nat → Nat) (ht : pref xs 10 < 240)
    (l : List Lit) (h : l ∈ ends) : Holds xs l := by
  simp [ends] at h
  rcases h with rfl | rfl
  · exact holds_neg xs _ 10 1 (by decide) (by simp) (by simp [val, pref])
  · exact holds_neg xs _ 20 240 (by decide) (by simp) (by simpa [val] using ht)

theorem signs_holds (xs : Nat → Nat) (h01 : xs 1 ≤ xs 0) (h23 : xs 2 ≤ xs 3)
    (l : List Lit) (h : l ∈ signs) : Holds xs l := by
  simp only [signs, List.mem_flatMap, List.mem_range, List.mem_cons, List.not_mem_nil,
    or_false] at h
  obtain ⟨j,hj,h⟩ := h
  rcases h with rfl | rfl
  · by_cases h : xs 1 < j+1
    · exact holds_neg xs _ 1 (j+1) (by omega) (by simp) (by simpa [val] using h)
    · exact holds_pos xs _ 0 (j+1) (by omega) (by simp) (by simp [val]; omega)
  · by_cases h : xs 2 < j+1
    · exact holds_neg xs _ 2 (j+1) (by omega) (by simp) (by simpa [val] using h)
    · exact holds_pos xs _ 3 (j+1) (by omega) (by simp) (by simp [val]; omega)

def BoundedBox (p : Box) : Prop :=
  p.1 < 120 ∧ p.2.1 < 120 ∧ p.2.2.1 < 120 ∧ p.2.2.2 < 120

def Escapes (xs : Nat → Nat) (i : Nat) (p : Box) : Prop :=
  p.1 < xs (2*i) ∨ p.2.1 < xs (2*i+1) ∨
  p.2.2.1 < xs ((2*i+2)%10) ∨ p.2.2.2 < xs ((2*i+3)%10)

theorem edges_holds (xs : Nat → Nat) (boxes : List Box)
    (hp : ∀ i<5, xs (2*i) + xs (2*i+1) < 120)
    (hb : ∀ p ∈ boxes, BoundedBox p)
    (he : ∀ i<5, ∀ p ∈ boxes, Escapes xs i p)
    (l : List Lit) (h : l ∈ edges boxes) : Holds xs l := by
  simp only [edges, List.mem_flatMap, List.mem_range, List.mem_append, List.mem_map] at h
  obtain ⟨i,hi,h⟩ := h
  have ha : 2*i < 10 := by omega
  have hb' : 2*i+1 < 10 := by omega
  have hc : (2*i+2)%10 < 10 := by omega
  have hd : (2*i+3)%10 < 10 := by omega
  rcases h with ⟨j,hj,rfl⟩ | ⟨p,hp',rfl⟩
  · have hs := hp i hi
    by_cases hn : xs (2*i) < j+1
    · exact holds_neg xs _ (2*i) (j+1) (by omega) (by simp) (by simpa [val,ha] using hn)
    · exact holds_neg xs _ (2*i+1) (119-j) (by omega) (by simp) (by simp [val,hb']; omega)
  · obtain ⟨h0,h1,h2,h3⟩ := hb p hp'
    rcases he i hi p hp' with h | h | h | h
    · exact holds_pos xs _ (2*i) (p.1+1) (by omega) (by simp) (by simp [val,ha]; omega)
    · exact holds_pos xs _ (2*i+1) (p.2.1+1) (by omega) (by simp) (by simp [val,hb']; omega)
    · exact holds_pos xs _ ((2*i+2)%10) (p.2.2.1+1) (by omega) (by simp) (by simp [val,hc]; omega)
    · exact holds_pos xs _ ((2*i+3)%10) (p.2.2.2+1) (by omega) (by simp) (by simp [val,hd]; omega)

theorem adds_holds (xs : Nat → Nat) (l : List Lit) (h : l ∈ adds) : Holds xs l := by
  simp only [adds, List.mem_flatMap, List.mem_range, List.mem_map] at h
  obtain ⟨i,hi,k,hk,j,hj,rfl⟩ := h
  have h0 : val xs (10+i) = pref xs i := by simp [val]; omega
  have h1 : val xs i = xs i := by simp [val,hi]
  have h2 : val xs (11+i) = pref xs i + xs i := by
    have he : 11+i-10 = i+1 := by omega
    simp [val,he,pref]; omega
  by_cases ha : pref xs i < k
  · exact holds_neg xs _ (10+i) k hk (by simp) (by rw [h0]; exact ha)
  by_cases hb : xs i < j
  · exact holds_neg xs _ i j (by omega) (by simp) (by rw [h1]; exact hb)
  exact holds_pos xs _ (11+i) (min 240 (k+j)) (by omega) (by simp) (by rw [h2]; omega)

/-- A genuine all-bad lower-bin pentagon provides a satisfying assignment.
`Escapes` is required only for the selected certified good boxes, not every box. -/
theorem angles_make_sat (xs : Nat → Nat) (boxes : List Box)
    (hx : ∀ i<10, xs i < 120) (h01 : xs 1 ≤ xs 0) (h23 : xs 2 ≤ xs 3)
    (hp : ∀ i<5, xs (2*i) + xs (2*i+1) < 120) (ht : pref xs 10 < 240)
    (hb : ∀ p ∈ boxes, BoundedBox p) (he : ∀ i<5, ∀ p ∈ boxes, Escapes xs i p) :
    (cnf boxes).Sat (assign xs) := by
  apply CNF.sat_of_all_mem_sat
  intro c hc
  simp only [CNF.Internal.mem_iff, cnf, List.mem_toArray, List.mem_map] at hc
  obtain ⟨l,hl,rfl⟩ := hc
  apply CNF.Clause.sat_iff_exists_mem_eq.mpr
  suffices hh : Holds xs l by
    obtain ⟨q,hq,hv⟩ := hh
    exact ⟨q, by simpa [← CNF.Clause.mem_literals_iff] using hq, hv⟩
  simp only [clauses, List.mem_append] at hl
  rcases hl with (((((h | h) | h) | h) | h) | h)
  · exact chain_holds xs l h
  · exact domain_holds xs hx l h
  · exact ends_holds xs ht l h
  · exact signs_holds xs h01 h23 l h
  · exact edges_holds xs boxes hp hb he l h
  · exact adds_holds xs l h

/-- The soundness link uses Std's kernel-proved LRAT checker; the solver is untrusted. -/
theorem no_bad_cycle_of_check (boxes : List Box) (proof : Array LRAT.IntAction)
    (hc : LRAT.check proof (cnf boxes) = true) (xs : Nat → Nat)
    (hx : ∀ i<10, xs i < 120) (h01 : xs 1 ≤ xs 0) (h23 : xs 2 ≤ xs 3)
    (hp : ∀ i<5, xs (2*i) + xs (2*i+1) < 120) (ht : pref xs 10 < 240)
    (hb : ∀ p ∈ boxes, BoundedBox p) : ¬ (∀ i<5, ∀ p ∈ boxes, Escapes xs i p) := by
  intro he
  exact (CNF.unsat_iff_not_sat.mp (LRAT.check_sound proof (cnf boxes) hc)) _
    (angles_make_sat xs boxes hx h01 h23 hp ht hb he)

#print axioms angles_make_sat
#print axioms no_bad_cycle_of_check
end PentagonAngle78

namespace PentagonAngle78
open Std.Sat
open Std.Tactic.BVDecide

/-- Integer certificate for a componentwise upper box. These are exactly the
outward-rounded arrays and product test in A39. No floating point. -/
def good (sn cs tn : Array Int) (p : Box) : Bool :=
  let (a,b,c,d) := p
  let u := a+1; let y := b+1; let x := c+1; let w := d+1; let e := x+y
  let D : Int := 1000000000
  let f := cs[x]! + cs[e]! - (sn[e]! * tn[u]! + D - 1) / D
  let g := cs[y]! + cs[e]! - (sn[e]! * tn[w]! + D - 1) / D
  decide (2*e < 120 ∧ u < 120 ∧ w < 120 ∧ f > 0 ∧ g > 0 ∧
    f*g ≥ sn[x]!*sn[y]!)

theorem good_bounded (sn cs tn : Array Int) (p : Box) (h : good sn cs tn p = true) :
    BoundedBox p := by
  rcases p with ⟨a,b,c,d⟩
  simp only [good, decide_eq_true_eq] at h
  simp [BoundedBox]
  omega

/-- Checked positive boxes cover at least one of the five crossings of every
admissible integer angle tuple. The analytic angle enclosure then proves the
geometric anchor. -/
theorem covered_of_check (sn cs tn : Array Int) (boxes : List Box) (proof : Array LRAT.IntAction)
    (hc : LRAT.check proof (cnf boxes) = true)
    (hg : ∀ p ∈ boxes, good sn cs tn p = true) (xs : Nat → Nat)
    (hx : ∀ i<10, xs i < 120) (h01 : xs 1 ≤ xs 0) (h23 : xs 2 ≤ xs 3)
    (hp : ∀ i<5, xs (2*i) + xs (2*i+1) < 120) (ht : pref xs 10 < 240) :
    ∃ i<5, ∃ p ∈ boxes, xs (2*i) ≤ p.1 ∧ xs (2*i+1) ≤ p.2.1 ∧
      xs ((2*i+2)%10) ≤ p.2.2.1 ∧ xs ((2*i+3)%10) ≤ p.2.2.2 := by
  apply Classical.byContradiction
  intro hn
  apply no_bad_cycle_of_check boxes proof hc xs hx h01 h23 hp ht
    (fun p h => good_bounded sn cs tn p (hg p h))
  intro i hi p hm
  have h : ¬ (xs (2*i) ≤ p.1 ∧ xs (2*i+1) ≤ p.2.1 ∧
      xs ((2*i+2)%10) ≤ p.2.2.1 ∧ xs ((2*i+3)%10) ≤ p.2.2.2) :=
    fun hh => hn ⟨i,hi,p,hm,hh⟩
  simp only [Escapes]
  omega

#print axioms good_bounded
#print axioms covered_of_check

-- The IO is outside the proof. Only this verified checker accepts the proof.
def natWords (s : String) : IO (List Nat) := do
  let ts := (s.splitOn " ").filter (· != "")
  ts.mapM fun t => match t.toNat? with
    | some n => pure n
    | none => throw (IO.userError s!"Not a natural: {t}")

def readBoxes (path : System.FilePath) : IO (List Box) := do
  let s ← IO.FS.readFile path
  let lines := (s.splitOn "\n").filter (· != "")
  lines.mapM fun line => do
    match ← natWords line with
    | [a,b,c,d] => pure (a,b,c,d)
    | _ => throw (IO.userError s!"Malformed box {line}")

def readTable (path : System.FilePath) : IO (Array Int × Array Int × Array Int) := do
  let s ← IO.FS.readFile path
  match (s.splitOn "\n").filter (· != "") with
  | [header,sn,cs,tn] =>
    if header != "120 1000000000" then throw (IO.userError "Bad header")
    let sn := (← natWords sn).map Int.ofNat |>.toArray
    let cs := (← natWords cs).map Int.ofNat |>.toArray
    let tn := (← natWords tn).map Int.ofNat |>.toArray
    if sn.size != 60 || cs.size != 60 || tn.size != 120 then
      throw (IO.userError "Bad table sizes")
    pure (sn,cs,tn)
  | _ => throw (IO.userError "Bad table")

end PentagonAngle78

open PentagonAngle78 in
def main (args : List String) : IO Unit := do
  match args with
  | [tablePath,boxesPath,proofPath] =>
    let (sn,cs,tn) ← readTable tablePath
    let boxes ← readBoxes boxesPath
    unless boxes.all (good sn cs tn) do throw (IO.userError "Invalid certified good box")
    IO.println s!"All {boxes.length} upper boxes PASS exact integer signs"
    let f := cnf boxes
    IO.println s!"CNF has {f.clauses.size} clauses"
    let pr ← Std.Tactic.BVDecide.LRAT.loadLRATProof proofPath
    IO.println s!"Parsed {pr.size} LRAT actions"
    unless Std.Tactic.BVDecide.LRAT.check pr f do throw (IO.userError "LRAT check failed")
    IO.println "PASS: Lean verified LRAT checker accepts; covered_of_check gives angle-bin coverage"
  | _ => throw (IO.userError "usage: lean --run PentagonAngle78.lean bounds.txt boxes.txt proof.lrat")
