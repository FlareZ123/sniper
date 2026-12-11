import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace P4Unit8
abbrev E := Fin 15
def ids : List E := List.finRange 15
def pairs (n : Nat) := (List.range n).flatMap (fun a => ((List.range n).filter (fun b => a < b)).map (fun b => (a,b)))
def edgeIndex (n a b : Nat) : Nat := (pairs n).idxOf (min a b,max a b)
def pathMask (n a b c d : Nat) : Nat := 2^edgeIndex n a b + 2^edgeIndex n b c + 2^edgeIndex n c d
def paths (n : Nat) : List Nat := (List.range n).flatMap fun a => (List.range n).flatMap fun b => (List.range n).flatMap fun c => ((List.range n).filter fun d => a != b && a != c && a != d && b != c && b != d && c != d).map (pathMask n a b c)
def has (p : Nat) (e : E) : Bool := p.testBit e.val
def inHost (p h : Nat) : Bool := p &&& h == p
def Avoids (n h : Nat) (f : E → E) : Prop := ∀ p ∈ paths n, inHost p h = true → ∃ e, f e ≠ e ∧ has p e = true ∧ has p (f e) = true
def hitList (ps : List Nat) (e g : E) : List Nat := if e = g then [] else ps.filter (fun p => has p e && has p g)
def capWith (h c : Nat) (e : E) : Nat := if has h e then c else 0
def capUsed (ps : List Nat) (e : E) : Nat := if ps.any (fun p => has p e) then 1 else 0
def check (n h : Nat) (ps : List Nat) (cap : E → Nat) : Bool :=
  decide ps.Nodup && ps.all (fun p => (paths n).contains p && inHost p h) &&
  ids.all (fun e => ids.all (fun g => (hitList ps e g).length ≤ cap e)) &&
  decide ((ids.map cap).sum < ps.length)
theorem sum_le (es : List E) (ps : List Nat) (f : E → E) (cap : E → Nat)
    (hc : ∀ e ∈ es, (hitList ps e (f e)).length ≤ cap e) :
    (es.flatMap (fun e => hitList ps e (f e))).length ≤ (es.map cap).sum := by
  induction es with
  | nil => simp
  | cons e es ih =>
    simp only [List.flatMap_cons, List.length_append, List.map_cons, List.sum_cons]
    exact Nat.add_le_add (hc e (by simp)) (ih (fun g hg => hc g (by simp [hg])))
theorem obstruction (n h : Nat) (ps : List Nat) (cap : E → Nat)
    (hc : check n h ps cap = true) : ∀ f : E → E, ¬ Avoids n h f := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.contains_iff_mem] at hc
  obtain ⟨⟨⟨hn, hv⟩, hl⟩, hs⟩ := hc
  intro f ha
  have sub : ps ⊆ ids.flatMap (fun e => hitList ps e (f e)) := by
    intro p hp
    obtain ⟨e, hne, h1, h2⟩ := ha p (hv p hp).1 (hv p hp).2
    apply List.mem_flatMap.mpr
    refine ⟨e, List.mem_finRange e, ?_⟩
    simp [hitList, Ne.symm hne, hp, h1, h2]
  have hlen := hn.length_le_of_subset sub
  have hcap := sum_le ids ps f cap (fun e he => hl e he (f e) (List.mem_finRange (f e)))
  omega
def ps0 := [38,44,74,138,162,224,268,322,352,388,392,518,552,580,704,770,800]
def ps1 := [38,50,52,76,82,104,268,280,322,352,518,522,552,580,592,784,800]
def ps2 := [70,280,1036,1042,2058,2068,2368,8272,8452,11264]
def ps3 := [200,324,532,1036,1664,2432,2624,3088,8272,8960,10244]
def ps4 := [200,280,1042,1408,2368,3080,4106,5184,8272,10242,12544]
def ps5 := [70,1216,2068,2432,8210,8452,11264,16528,17664,18434,24640]
theorem case0 : ∀ f, ¬ Avoids 5 1006 f := obstruction 5 1006 ps0 (capWith 1006 2) (by decide)
theorem case1 : ∀ f, ¬ Avoids 5 894 f := obstruction 5 894 ps1 (capWith 894 2) (by decide)
theorem case2 : ∀ f, ¬ Avoids 6 11742 f := obstruction 6 11742 ps2 (capUsed ps2) (by decide)
theorem case3 : ∀ f, ¬ Avoids 6 12252 f := obstruction 6 12252 ps3 (capUsed ps3) (by decide)
theorem case4 : ∀ f, ¬ Avoids 6 15834 f := obstruction 6 15834 ps4 (capUsed ps4) (by decide)
theorem case5 : ∀ f, ¬ Avoids 6 28118 f := obstruction 6 28118 ps5 (capUsed ps5) (by decide)
def w5 (e : E) : E := match e.val with
  | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 2 | 5 => 0 | 7 => 1 | 9 => 3 | _ => e
def witnessCheck : Bool := ids.all (fun e => !has 687 e || (w5 e != e && has 687 (w5 e))) &&
  (paths 5).all (fun p => !inHost p 687 || ids.any (fun e => w5 e != e && has p e && has p (w5 e)))
theorem witness_checked : witnessCheck = true := by decide
theorem witness5 : (∀ e, has 687 e = true → w5 e ≠ e ∧ has 687 (w5 e) = true) ∧ Avoids 5 687 w5 := by
  have h := witness_checked
  simp only [witnessCheck, Bool.and_eq_true, List.all_eq_true, List.any_eq_true, Bool.or_eq_true, Bool.not_eq_true', bne_iff_ne] at h
  constructor
  · intro e he
    have hh := h.1 e (List.mem_finRange e)
    simp [he] at hh
    exact hh
  · intro p hp hh
    have hx := h.2 p hp
    simp [hh] at hx
    obtain ⟨e, _, he⟩ := hx
    exact ⟨e,he.1.1,he.1.2,he.2⟩
#print axioms obstruction
#print axioms case0
#print axioms case1
#print axioms case2
#print axioms case3
#print axioms case4
#print axioms case5
#print axioms witness5
end P4Unit8
