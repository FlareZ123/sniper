import Std

namespace GirthSevenCore14
abbrev Edge := Nat × Nat

def n : Nat := 14
def V : List Nat := List.range n
def E : List Edge := [(0,1),(0,2),(3,4),(3,5),(6,7),(6,8),(6,9),(10,11),(10,12),(10,13),(1,4),(2,7),(2,11),(5,8),(5,12),(9,13)]
def adj (u v : Nat) : Bool := E.contains (u,v) || E.contains (v,u)
def closed (v : Nat) : Nat := (V.filter (fun u => u == v || adj u v)).foldl (fun x u => x ||| (1 <<< u)) 0
-- An edge is ve-dominated iff the mask meets the union of its endpoints' closed neighborhoods.
def emasks : List Nat := E.map (fun (u,v) => closed u ||| closed v)
def isolatedEdges (s : Nat) : Bool := emasks.all (fun e => (e &&& s) != 0)
def indep (s : Nat) : Bool := E.all (fun (u,v) => !(s.testBit u && s.testBit v))
def cardinal (s : Nat) : Nat := (V.filter s.testBit).length
-- Each selected vertex must have an edge for which it is the only selected ve-dominator.
def minimalIso (s : Nat) : Bool := isolatedEdges s && V.all (fun v => !s.testBit v || emasks.any (fun e => (e &&& s) == (1 <<< v)))
def check (s : Nat) : Bool := !minimalIso s || cardinal s == 4

def masks (k : Nat) : List Nat := (List.range 256).map (fun i => 256*k+i)
def chunk (k : Nat) : Bool := (masks k).all check
set_option maxRecDepth 20000
set_option maxHeartbeats 0
-- Small independent chunks are chosen so kernel computation never needs a native-code axiom.
theorem chunk_0 : chunk 0 = true := by decide
theorem chunk_1 : chunk 1 = true := by decide
theorem chunk_2 : chunk 2 = true := by decide
theorem chunk_3 : chunk 3 = true := by decide
theorem chunk_4 : chunk 4 = true := by decide
theorem chunk_5 : chunk 5 = true := by decide
theorem chunk_6 : chunk 6 = true := by decide
theorem chunk_7 : chunk 7 = true := by decide
theorem chunk_8 : chunk 8 = true := by decide
theorem chunk_9 : chunk 9 = true := by decide
theorem chunk_10 : chunk 10 = true := by decide
theorem chunk_11 : chunk 11 = true := by decide
theorem chunk_12 : chunk 12 = true := by decide
theorem chunk_13 : chunk 13 = true := by decide
theorem chunk_14 : chunk 14 = true := by decide
theorem chunk_15 : chunk 15 = true := by decide
theorem chunk_16 : chunk 16 = true := by decide
theorem chunk_17 : chunk 17 = true := by decide
theorem chunk_18 : chunk 18 = true := by decide
theorem chunk_19 : chunk 19 = true := by decide
theorem chunk_20 : chunk 20 = true := by decide
theorem chunk_21 : chunk 21 = true := by decide
theorem chunk_22 : chunk 22 = true := by decide
theorem chunk_23 : chunk 23 = true := by decide
theorem chunk_24 : chunk 24 = true := by decide
theorem chunk_25 : chunk 25 = true := by decide
theorem chunk_26 : chunk 26 = true := by decide
theorem chunk_27 : chunk 27 = true := by decide
theorem chunk_28 : chunk 28 = true := by decide
theorem chunk_29 : chunk 29 = true := by decide
theorem chunk_30 : chunk 30 = true := by decide
theorem chunk_31 : chunk 31 = true := by decide
theorem chunk_32 : chunk 32 = true := by decide
theorem chunk_33 : chunk 33 = true := by decide
theorem chunk_34 : chunk 34 = true := by decide
theorem chunk_35 : chunk 35 = true := by decide
theorem chunk_36 : chunk 36 = true := by decide
theorem chunk_37 : chunk 37 = true := by decide
theorem chunk_38 : chunk 38 = true := by decide
theorem chunk_39 : chunk 39 = true := by decide
theorem chunk_40 : chunk 40 = true := by decide
theorem chunk_41 : chunk 41 = true := by decide
theorem chunk_42 : chunk 42 = true := by decide
theorem chunk_43 : chunk 43 = true := by decide
theorem chunk_44 : chunk 44 = true := by decide
theorem chunk_45 : chunk 45 = true := by decide
theorem chunk_46 : chunk 46 = true := by decide
theorem chunk_47 : chunk 47 = true := by decide
theorem chunk_48 : chunk 48 = true := by decide
theorem chunk_49 : chunk 49 = true := by decide
theorem chunk_50 : chunk 50 = true := by decide
theorem chunk_51 : chunk 51 = true := by decide
theorem chunk_52 : chunk 52 = true := by decide
theorem chunk_53 : chunk 53 = true := by decide
theorem chunk_54 : chunk 54 = true := by decide
theorem chunk_55 : chunk 55 = true := by decide
theorem chunk_56 : chunk 56 = true := by decide
theorem chunk_57 : chunk 57 = true := by decide
theorem chunk_58 : chunk 58 = true := by decide
theorem chunk_59 : chunk 59 = true := by decide
theorem chunk_60 : chunk 60 = true := by decide
theorem chunk_61 : chunk 61 = true := by decide
theorem chunk_62 : chunk 62 = true := by decide
theorem chunk_63 : chunk 63 = true := by decide

theorem chunks_complete (k : Nat) (hk : k < 64) : chunk k = true := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 ∨ k = 12 ∨ k = 13 ∨ k = 14 ∨ k = 15 ∨ k = 16 ∨ k = 17 ∨ k = 18 ∨ k = 19 ∨ k = 20 ∨ k = 21 ∨ k = 22 ∨ k = 23 ∨ k = 24 ∨ k = 25 ∨ k = 26 ∨ k = 27 ∨ k = 28 ∨ k = 29 ∨ k = 30 ∨ k = 31 ∨ k = 32 ∨ k = 33 ∨ k = 34 ∨ k = 35 ∨ k = 36 ∨ k = 37 ∨ k = 38 ∨ k = 39 ∨ k = 40 ∨ k = 41 ∨ k = 42 ∨ k = 43 ∨ k = 44 ∨ k = 45 ∨ k = 46 ∨ k = 47 ∨ k = 48 ∨ k = 49 ∨ k = 50 ∨ k = 51 ∨ k = 52 ∨ k = 53 ∨ k = 54 ∨ k = 55 ∨ k = 56 ∨ k = 57 ∨ k = 58 ∨ k = 59 ∨ k = 60 ∨ k = 61 ∨ k = 62 ∨ k = 63 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · simpa only [h] using chunk_0
  · simpa only [h] using chunk_1
  · simpa only [h] using chunk_2
  · simpa only [h] using chunk_3
  · simpa only [h] using chunk_4
  · simpa only [h] using chunk_5
  · simpa only [h] using chunk_6
  · simpa only [h] using chunk_7
  · simpa only [h] using chunk_8
  · simpa only [h] using chunk_9
  · simpa only [h] using chunk_10
  · simpa only [h] using chunk_11
  · simpa only [h] using chunk_12
  · simpa only [h] using chunk_13
  · simpa only [h] using chunk_14
  · simpa only [h] using chunk_15
  · simpa only [h] using chunk_16
  · simpa only [h] using chunk_17
  · simpa only [h] using chunk_18
  · simpa only [h] using chunk_19
  · simpa only [h] using chunk_20
  · simpa only [h] using chunk_21
  · simpa only [h] using chunk_22
  · simpa only [h] using chunk_23
  · simpa only [h] using chunk_24
  · simpa only [h] using chunk_25
  · simpa only [h] using chunk_26
  · simpa only [h] using chunk_27
  · simpa only [h] using chunk_28
  · simpa only [h] using chunk_29
  · simpa only [h] using chunk_30
  · simpa only [h] using chunk_31
  · simpa only [h] using chunk_32
  · simpa only [h] using chunk_33
  · simpa only [h] using chunk_34
  · simpa only [h] using chunk_35
  · simpa only [h] using chunk_36
  · simpa only [h] using chunk_37
  · simpa only [h] using chunk_38
  · simpa only [h] using chunk_39
  · simpa only [h] using chunk_40
  · simpa only [h] using chunk_41
  · simpa only [h] using chunk_42
  · simpa only [h] using chunk_43
  · simpa only [h] using chunk_44
  · simpa only [h] using chunk_45
  · simpa only [h] using chunk_46
  · simpa only [h] using chunk_47
  · simpa only [h] using chunk_48
  · simpa only [h] using chunk_49
  · simpa only [h] using chunk_50
  · simpa only [h] using chunk_51
  · simpa only [h] using chunk_52
  · simpa only [h] using chunk_53
  · simpa only [h] using chunk_54
  · simpa only [h] using chunk_55
  · simpa only [h] using chunk_56
  · simpa only [h] using chunk_57
  · simpa only [h] using chunk_58
  · simpa only [h] using chunk_59
  · simpa only [h] using chunk_60
  · simpa only [h] using chunk_61
  · simpa only [h] using chunk_62
  · simpa only [h] using chunk_63

theorem all_masks (s : Nat) (hs : s < 16384) : check s = true := by
  have hk : s / 256 < 64 := Nat.div_lt_of_lt_mul (by omega)
  have h := List.all_eq_true.mp (chunks_complete (s / 256) hk) s
  apply h
  apply List.mem_map.mpr
  refine ⟨s % 256, List.mem_range.mpr (Nat.mod_lt _ (by decide)), ?_⟩
  exact Nat.div_add_mod s 256

theorem uniform_minimal (s : Nat) (hs : s < 16384) (hm : minimalIso s = true) : cardinal s = 4 := by
  have hc := all_masks s hs
  simp [check, hm] at hc
  exact hc

-- Certificate graph is finite and all vertices have degree at least two.
theorem degrees : V.map (fun v => (V.filter (adj v)).length) = [2,2,3,2,2,3,3,2,2,2,3,2,2,2] := by decide

def distinctPaths (k : Nat) (p : List Nat) : List (List Nat) :=
  match k with
  | 0 => [p]
  | k+1 => (V.filter (fun v => adj (p.headD 0) v && !p.contains v)).flatMap (fun v => distinctPaths k (v::p))
def cycleOf (k : Nat) : Bool := V.any (fun r => (distinctPaths (k-1) [r]).any (fun p => adj (p.headD 0) r))
theorem girth_seven : ([3,4,5,6].all (fun k => !cycleOf k)) = true ∧ cycleOf 7 = true := by decide
-- A common-size independent isolator exists, in fact an efficient dominating set.
theorem existence : let s := (1 <<< 0) ||| (1 <<< 3) ||| (1 <<< 6) ||| (1 <<< 10); minimalIso s = true ∧ indep s = true ∧ cardinal s = 4 := by decide

-- An exterior star h=14 has representative leaves 15,16. Any additional h-leaves
-- are irrelevant: h is dominated by the selected 15, so all their star edges are covered.
def attachmentBase : List Edge := E ++ [(14,15),(14,16)]
def attachmentCases : List (List Edge × List Nat) :=
  [([(7,15)],[0,5,13,15]), ([(9,15)],[1,8,11,15]),
   ([(7,15),(12,16)],[0,5,13,15]), ([(7,15),(13,16)],[0,5,13,15])]
def adjOn (es : List Edge) (u v : Nat) : Bool := es.contains (u,v) || es.contains (v,u)
def domOn (es : List Edge) (s : List Nat) (v : Nat) : Bool := s.contains v || s.any (adjOn es v)
def independentOn (es : List Edge) (s : List Nat) : Bool := es.all (fun (u,v) => !(s.contains u && s.contains v))
def isolatesOn (es : List Edge) (s : List Nat) : Bool := es.all (fun (u,v) => domOn es s u || domOn es s v)
theorem attachment_certificate : attachmentCases.all (fun (es,s) =>
  s.length == 4 && s.Nodup && s.contains 15 &&
  independentOn (attachmentBase ++ es) s && isolatesOn (attachmentBase ++ es) s) = true := by decide

#print axioms chunk_0
#print axioms chunk_63
#print axioms chunks_complete
#print axioms uniform_minimal
#print axioms degrees
#print axioms girth_seven
#print axioms existence
#print axioms attachment_certificate
end GirthSevenCore14
