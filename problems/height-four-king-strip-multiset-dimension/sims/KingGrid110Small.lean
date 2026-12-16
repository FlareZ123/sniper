import Lean
import Std

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace KingGrid110Small

abbrev Point := Int × Int

def box (B L : Int) (p : Point) : Prop := 0 ≤ p.1 ∧ p.1 ≤ B ∧ 0 ≤ p.2 ∧ p.2 ≤ L

def absI (x : Int) : Int := max x (-x)

def distance (p q : Point) : Int := max (absI (p.1-q.1)) (absI (p.2-q.2))

def profile (s : List Point) (p : Point) : List Int := s.map (distance p)

def resolves (B L : Int) (s : List Point) : Prop :=
  ∀ p q, box B L p → box B L q → p ≠ q → ¬ (profile s p).Perm (profile s q)

def column (x : Nat) : List Point := [(x,0),(x,1),(x,2),(x,3)]
def grid (n : Nat) : List Point := (List.range n).flatMap column

theorem mem_column (x : Nat) (p : Point) : p ∈ column x ↔ p.1 = (x:Int) ∧ 0 ≤ p.2 ∧ p.2 ≤ 3 := by
  rcases p with ⟨a,b⟩
  simp [column]
  omega

theorem mem_grid {n : Nat} {p : Point} : p ∈ grid n ↔ box ((n:Int)-1) 3 p := by
  simp only [grid,List.mem_flatMap,List.mem_range,mem_column,box]
  constructor
  · rintro ⟨x,hx,he,hy,hz⟩
    omega
  · rintro ⟨ha,hb,hc,hd⟩
    refine ⟨p.1.toNat,by omega,by omega,hc,hd⟩

theorem perm_filter {s u : List Point} (hs : s.Nodup) (hu : u.Nodup)
    (hsub : ∀ a ∈ s, a ∈ u) : s.Perm (u.filter fun a => decide (a ∈ s)) := by
  have hfn : (u.filter fun a => decide (a ∈ s)).Nodup := hu.sublist List.filter_sublist
  apply List.perm_iff_count.mpr
  intro a
  by_cases ha : a ∈ s
  · have hf : a ∈ u.filter (fun a => decide (a ∈ s)) := List.mem_filter.mpr ⟨hsub a ha,by simp [ha]⟩
    rw [hs.count_of_mem ha,hfn.count_of_mem hf]
  · have hf : a ∉ u.filter (fun a => decide (a ∈ s)) := by simp [List.mem_filter,ha]
    rw [List.count_eq_zero.mpr ha,List.count_eq_zero.mpr hf]

-- A node covers every extension by at most k distinct entries of the remaining list.
def Covered (n k : Nat) (s u : List Point) : Prop :=
  ∀ t : List Point, t.Sublist u → t.length ≤ k → ¬ resolves ((n:Int)-1) 3 (s++t)

def leafCheck (n k : Nat) (s u : List Point) (p q : Point) : Bool :=
  decide ((0 ≤ p.1 ∧ p.1 ≤ (n:Int)-1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 3) ∧ (0 ≤ q.1 ∧ q.1 ≤ (n:Int)-1 ∧ 0 ≤ q.2 ∧ q.2 ≤ 3) ∧ p ≠ q) &&
  (profile s p).isPerm (profile s q) &&
  (k == 0 || u.all fun a => distance p a == distance q a)

theorem leaf_sound (n k : Nat) (s u : List Point) (p q : Point)
    (h : leafCheck n k s u p q = true) : Covered n k s u := by
  intro t ht hk hr
  simp only [leafCheck,Bool.and_eq_true,decide_eq_true_eq,List.isPerm_iff,
    Bool.or_eq_true,beq_iff_eq,List.all_eq_true] at h
  obtain ⟨⟨⟨hp,hq,hn⟩,hperm⟩,he⟩ := h
  have htail : profile t p = profile t q := by
    rcases he with hz | he
    · have hnil : t = [] := List.length_eq_zero_iff.mp (by omega)
      simp [hnil,profile]
    · exact List.map_congr_left (fun a ha => he a (ht.mem ha))
  apply hr p q hp hq hn
  simp only [profile,List.map_append] at *
  exact hperm.append (htail ▸ List.Perm.refl _)

theorem branch_sound (n k : Nat) (s u : List Point) (p : Point)
    (he : Covered n (k+1) s u) (hi : Covered n k (s++[p]) u) :
    Covered n (k+1) s (p::u) := by
  intro t ht hk
  rcases List.sublist_cons_iff.mp ht with h | ⟨r,rfl,h⟩
  · exact he t h hk
  · simpa [List.append_assoc] using hi r h (by simp at hk; omega)

inductive Cert where
| hit (p q : Point)
| fork (no yes : Cert)
  deriving Lean.ToExpr, Inhabited

def certCheck (n : Nat) : Nat → List Point → List Point → Cert → Bool
| k, s, u, .hit p q => leafCheck n k s u p q
| k+1, s, p::u, .fork a b => certCheck n (k+1) s u a && certCheck n k (s++[p]) u b
| _, _, _, .fork _ _ => false

theorem cert_sound (n k : Nat) (s u : List Point) (c : Cert)
    (h : certCheck n k s u c = true) : Covered n k s u := by
  induction c generalizing k s u with
  | hit p q => exact leaf_sound n k s u p q (by simpa [certCheck] using h)
  | fork a b ih1 ih2 =>
    cases k with
    | zero => simp [certCheck] at h
    | succ k =>
      cases u with
      | nil => simp [certCheck] at h
      | cons p u =>
        simp only [certCheck,Bool.and_eq_true] at h
        exact branch_sound n k s u p (ih1 _ _ _ h.1) (ih2 _ _ _ h.2)

-- The generator is not trusted. It finds pruning leaves; every leaf and every
-- branch is independently checked by the kernel via cert_sound.
def findHit (n k : Nat) (s u : List Point) : Option (Point × Point) :=
  (grid n).findSome? fun p =>
    ((grid n).find? fun q => leafCheck n k s u p q).map fun q => (p,q)

def genCert (n k : Nat) (s u : List Point) : Option Cert :=
  match findHit n k s u with
  | some (p,q) => some (.hit p q)
  | none => match k,u with
    | k+1,p::u => do
      let a ← genCert n (k+1) s u
      let b ← genCert n k (s++[p]) u
      return .fork a b
    | _,_ => none
termination_by u.length

def certSize : Cert → Nat
| .hit _ _ => 1
| .fork a b => 1 + certSize a + certSize b

open Lean Meta Elab Tactic in
-- Use small kernel-checked declarations to keep reduction memory bounded.
partial def proveCert (n k : Nat) (s u : List Point) (c : Cert) : MetaM Expr := do
  if certSize c ≤ 63 then
    let args := #[toExpr n, toExpr k, toExpr s, toExpr u, toExpr c]
    let checked := mkAppN (mkConst ``certCheck) args
    let ty ← mkEq checked (toExpr true)
    let h ← mkAuxTheorem ty (← mkEqRefl (toExpr true)) (kind? := some `certChunk)
    return mkAppN (mkConst ``cert_sound) (args.push h)
  else
    match k,u,c with
    | k+1,p::u,.fork a b =>
      let h1 ← proveCert n (k+1) s u a
      let h2 ← proveCert n k (s++[p]) u b
      return mkAppN (mkConst ``branch_sound) #[toExpr n,toExpr k,toExpr s,toExpr u,toExpr p,h1,h2]
    | _,_,_ => throwError "invalid certificate branch"

open Lean Meta Elab Tactic in
elab "certifySmall" n:num k:num : tactic => do
  let n := n.getNat
  let k := k.getNat
  let u := grid n
  let some c := genCert n k [] u | throwError "uncovered subset"
  logInfo m!"certificate nodes: {certSize c}"
  let pr ← proveCert n k [] u c
  closeMainGoal `certifySmall pr

theorem resolves_perm {B L : Int} {s t : List Point} (h : s.Perm t) :
    resolves B L s ↔ resolves B L t := by
  constructor <;> intro hr p q hp hq hn he
  · apply hr p q hp hq hn
    exact (h.map (distance p)).trans (he.trans (h.map (distance q)).symm)
  · apply hr p q hp hq hn
    exact (h.map (distance p)).symm.trans (he.trans (h.map (distance q)))

theorem small_lower {n k : Nat} (hgrid : (grid n).Nodup)
    (hcheck : Covered n k [] (grid n)) {s : List Point}
    (hs : s.Nodup) (hb : ∀ p ∈ s, box ((n:Int)-1) 3 p) (hr : resolves ((n:Int)-1) 3 s) :
    k < s.length := by
  by_cases hk : k < s.length
  · exact hk
  · exfalso
    have hp := perm_filter hs hgrid (fun a ha => mem_grid.mpr (hb a ha))
    have he := hp.length_eq
    have hbad := hcheck _ List.filter_sublist (by omega : (grid n |>.filter fun a => decide (a ∈ s)).length ≤ k)
    exact hbad (by simpa using (resolves_perm hp).mp hr)

-- Upper witnesses: directly check all pairs with literal Perm, not a surrogate metric.
def good (n : Nat) (s : List Point) : Bool := (grid n).all fun p =>
  (grid n).all fun q => p == q || !(profile s p).isPerm (profile s q)

theorem good_sound {n : Nat} {s : List Point} (h : good n s = true) : resolves ((n:Int)-1) 3 s := by
  intro p q hp hq hn hperm
  have h1 := List.all_eq_true.mp h p (mem_grid.mpr hp)
  have h2 := List.all_eq_true.mp h1 q (mem_grid.mpr hq)
  have htrue := List.isPerm_iff.mpr hperm
  simp [hn,htrue] at h2

theorem cover4 : Covered 4 5 [] (grid 4) := by certifySmall 4 5
theorem cover5 : Covered 5 4 [] (grid 5) := by certifySmall 5 4
theorem cover6 : Covered 6 4 [] (grid 6) := by certifySmall 6 4
theorem cover7 : Covered 7 4 [] (grid 7) := by certifySmall 7 4
theorem cover8 : Covered 8 4 [] (grid 8) := by certifySmall 8 4

def smallFormula (n : Nat) : Nat := if n=4 then 6 else 5

def witness (n : Nat) : List Point :=
  match n with
  | 4 => [(0,0),(0,1),(0,2),(1,1),(2,3),(3,2)]
  | 5 => [(0,0),(0,1),(0,3),(1,3),(4,0)]
  | 6 => [(0,0),(0,1),(1,3),(2,3),(5,0)]
  | 7 => [(0,0),(0,1),(1,2),(3,3),(6,0)]
  | 8 => [(0,0),(0,2),(1,0),(4,3),(7,0)]
  | _ => []

theorem small_upper {n : Nat} (h1 : 4≤n) (h2 : n≤8) :
    ∃ s : List Point, s.Nodup ∧ (∀ a ∈ s, box ((n:Int)-1) 3 a) ∧
      resolves ((n:Int)-1) 3 s ∧ s.length=smallFormula n := by
  refine ⟨witness n,?_,?_,good_sound ?_,?_⟩
  all_goals
    have hn : n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 := by omega
    rcases hn with rfl|rfl|rfl|rfl|rfl
  all_goals first | decide | simp [witness,box] | rfl

theorem small_lower_all {n : Nat} (h1 : 4≤n) (h2 : n≤8) {s : List Point}
    (hs : s.Nodup) (hb : ∀ a ∈ s, box ((n:Int)-1) 3 a) (hr : resolves ((n:Int)-1) 3 s) :
    smallFormula n ≤ s.length := by
  have hn : n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 := by omega
  rcases hn with rfl|rfl|rfl|rfl|rfl
  · have := small_lower (by decide : (grid 4).Nodup) cover4 hs hb hr
    simp [smallFormula]; omega
  · have := small_lower (by decide : (grid 5).Nodup) cover5 hs hb hr
    simp [smallFormula]; omega
  · have := small_lower (by decide : (grid 6).Nodup) cover6 hs hb hr
    simp [smallFormula]; omega
  · have := small_lower (by decide : (grid 7).Nodup) cover7 hs hb hr
    simp [smallFormula]; omega
  · have := small_lower (by decide : (grid 8).Nodup) cover8 hs hb hr
    simp [smallFormula]; omega

theorem height_four_exact_small {n : Nat} (h1 : 4≤n) (h2 : n≤8) :
    (∃ s : List Point, s.Nodup ∧ (∀ a ∈ s, box ((n:Int)-1) 3 a) ∧
      resolves ((n:Int)-1) 3 s ∧ s.length=smallFormula n) ∧
    (∀ s : List Point, s.Nodup → (∀ a ∈ s, box ((n:Int)-1) 3 a) →
      resolves ((n:Int)-1) 3 s → smallFormula n ≤ s.length) :=
  ⟨small_upper h1 h2, fun _ hs hb hr => small_lower_all h1 h2 hs hb hr⟩

#print axioms height_four_exact_small
#print axioms cover4
#print axioms cover5
#print axioms cover6
#print axioms cover7
#print axioms cover8
end KingGrid110Small
