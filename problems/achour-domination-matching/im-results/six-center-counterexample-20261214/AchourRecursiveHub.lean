import AchourSixCenters

/- Finite hub and arithmetic certificates for the exact six-copy recursion.
The all-size graph gluing and one-bridge inequality are proved analytically
in recursive-hub.md. This file checks the concrete hub under arbitrary
outside edge selections, the base covered-port witness, and the recurrences. -/
namespace AchourRecursiveHub
open AchourSixCenters

-- Each 4-cycle is A--x--b--y--A, with a spoke A--p and b--15.
def cycle (j : Nat) : List Edge :=
  [(5*j,5*j+1),(5*j+1,5*j+3),(5*j+3,5*j+2),(5*j+2,5*j)]
def block (j : Nat) : List Edge := cycle j ++ [(5*j,5*j+4),(5*j+3,15)]
def H : List Edge := block 0 ++ block 1 ++ block 2

def localCert (j : Nat) : Bool :=
  (enumerate (block j) 1).all (fun S => !listCovers (cycle j) S)
theorem cert0 : localCert 0 = true := by decide
theorem cert1 : localCert 1 = true := by decide
theorem cert2 : localCert 2 = true := by decide

def iso (j : Nat) : Bool := (cycle j).all (fun a =>
  H.all (fun b => !touch a b || (block j).contains b))
theorem iso0 : iso 0 = true := by decide
theorem iso1 : iso 1 = true := by decide
theorem iso2 : iso 2 = true := by decide

def inc (j : Nat) : Bool := (cycle j).all H.contains
theorem inc0 : inc 0 = true := by decide
theorem inc1 : inc 1 = true := by decide
theorem inc2 : inc 2 = true := by decide

-- Arbitrary external edges are permitted, provided none touches a cycle
-- obligation. Child attachment edges satisfy this since they touch only
-- hub vertices 4,9,14.
theorem blockCharge (j : Nat) (Ext : List Edge) (s : Edge → Bool)
    (hc : covers (H ++ Ext) s)
    (he : ∀ a, a ∈ cycle j → ∀ b, b ∈ Ext → touch a b = false)
    (hi : inc j = true) (his : iso j = true) (hcert : localCert j = true) :
    2 ≤ (selected (block j) s).length := by
  apply charge (cycle j) (block j) s 1 hcert
  intro a ha
  have hah : a ∈ H := List.contains_iff_mem.mp (List.all_eq_true.mp hi a ha)
  obtain ⟨b,hb,hs,ht⟩ := hc a (List.mem_append_left _ hah)
  have hbh : b ∈ H := by
    rcases List.mem_append.mp hb with hh | hx
    · exact hh
    · have hfalse := he a ha b hx
      simp [ht] at hfalse
  have hx := List.all_eq_true.mp (List.all_eq_true.mp his a ha) b hbh
  simp [ht] at hx
  exact ⟨b,hx,hs,ht⟩

theorem robustHubLower (Ext : List Edge) (s : Edge → Bool)
    (hc : covers (H ++ Ext) s)
    (he : ∀ j, j < 3 → ∀ a, a ∈ cycle j → ∀ b, b ∈ Ext → touch a b = false) :
    6 ≤ (selected H s).length := by
  have h0 := blockCharge 0 Ext s hc (he 0 (by decide)) inc0 iso0 cert0
  have h1 := blockCharge 1 Ext s hc (he 1 (by decide)) inc1 iso1 cert1
  have h2 := blockCharge 2 Ext s hc (he 2 (by decide)) inc2 iso2 cert2
  simp [selected,H,List.filter_append,List.length_append] at h0 h1 h2 ⊢
  omega

-- Exact maximal matching of the hub; all three attachment ports covered.
def HM : List Edge := [(0,4),(3,15),(5,9),(6,8),(10,14),(11,13)]
def hs (e : Edge) : Bool := HM.contains e
def hit (v : Nat) (M : List Edge) : Bool := M.any (fun e => e.1 == v || e.2 == v)
theorem hubWitness : maximal H hs ∧ (selected H hs).length = 6 ∧
    hit 4 HM = true ∧ hit 9 HM = true ∧ hit 14 HM = true := by
  refine ⟨(maximal_iff H hs).2 ⟨matchCheckSound H hs (by decide),coverCheckSound H hs (by decide)⟩,by decide,by decide,by decide,by decide⟩

def hv : List Nat := List.range 16
def hdeg (v : Nat) : Nat := (hv.filter (adj H v)).length
def hcenters : List Nat := [0,5,10,15]
def hgroups : List (List Nat) := [[0,1,2,4],[5,6,7,9],[10,11,12,14],[15,3,8,13]]
def nh (c : Nat) : List Nat := hv.filter (closed H c)
theorem hubStructure :
    (H.map (fun e => (min e.1 e.2,max e.1 e.2))).Nodup ∧
    H.all (fun e => e.1 < 16 && e.2 < 16 && e.1 != e.2) = true ∧
    H.length = 18 ∧ hv.length = 16 ∧
    hv.all (fun v => hdeg v ≤ 3) = true ∧
    hv.all (fun v => if [4,9,14].contains v then hdeg v == 1 else decide (2 ≤ hdeg v)) = true ∧
    (hcenters.map nh).flatten.Perm hv ∧
    (hcenters.map nh).all (fun N => N.length == 4) = true ∧
    hcenters.all (fun u => hcenters.all (fun v => !adj H u v)) = true := by decide

-- Attachment edge orientation: one hub port and one outside vertex.
def port (v : Nat) : Prop := v = 4 ∨ v = 9 ∨ v = 14
theorem attachmentSafe (j : Nat) (hj : j < 3) (a : Edge) (ha : a ∈ cycle j)
    (p w : Nat) (hp : port p) (hw : 16 ≤ w) : touch a (p,w) = false := by
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj' with rfl | rfl | rfl <;>
    simp [cycle] at ha <;>
    rcases ha with rfl | rfl | rfl | rfl <;>
    rcases hp with rfl | rfl | rfl <;>
    simp [touch] <;> omega

theorem attachmentSafeReverse (j : Nat) (hj : j < 3) (a : Edge) (ha : a ∈ cycle j)
    (p w : Nat) (hp : port p) (hw : 16 ≤ w) : touch a (w,p) = false := by
  have h := attachmentSafe j hj a ha p w hp hw
  simpa [touch,Bool.or_comm,Bool.or_left_comm] using h

-- The base graph admits an optimal matching covering the two retained ports.
def baseBlock : List Edge := [(2,3),(5,10),(6,11),(7,8)]
def baseM : List Edge := baseBlock ++ shift 12 baseBlock ++ [(0,12),(1,13)]
def baseSel (a : Edge) : Bool := baseM.contains a
theorem basePortWitness : maximal G baseSel ∧ (selected G baseSel).length = 10 ∧
    hit 2 baseM = true ∧ hit 14 baseM = true ∧ deg 2 = 2 ∧ deg 14 = 2 ∧
    cs 2 = false ∧ cs 14 = false := by
  refine ⟨(maximal_iff G baseSel).2 ⟨matchCheckSound G baseSel (by decide),coverCheckSound G baseSel (by decide)⟩,
    by decide,by decide,by decide,by decide,by decide,by decide,by decide⟩

def centers : Nat → Nat
  | 0 => 6
  | h+1 => 6*centers h+4

def sats : Nat → Nat
  | 0 => 10
  | h+1 => 6*sats h+6

theorem recFormula (h : Nat) : 5*centers h+4 = 34*6^h ∧ 5*sats h+6 = 56*6^h := by
  induction h with
  | zero => decide
  | succ h ih =>
    simp only [centers,sats,Nat.pow_succ]
    omega

theorem centersEven (h : Nat) : centers h % 2 = 0 := by
  cases h with
  | zero => decide
  | succ h => simp [centers]; omega

theorem exactGap (h : Nat) : sats h = (3*centers h+1)/2 + 6^h := by
  have hf := recFormula h
  have he := centersEven h
  omega

#print axioms cert0
#print axioms cert1
#print axioms cert2
#print axioms robustHubLower
#print axioms hubWitness
#print axioms hubStructure
#print axioms attachmentSafe
#print axioms attachmentSafeReverse
#print axioms basePortWitness
#print axioms recFormula
#print axioms centersEven
#print axioms exactGap
end AchourRecursiveHub
