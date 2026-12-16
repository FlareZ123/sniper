import Std

namespace MedialSeven106

def tri (k : Nat) : Nat := k*(k+1)/2

theorem layerTangent (k : Nat) (hk : k <= 6) :
    5*k <= 2*tri k + 4 ∧ (5*k = 2*tri k + 4 ↔ k = 2) := by
  have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 := by omega
  rcases h with h|h|h|h|h|h|h <;> subst k <;> decide

def excess (k : Nat) : Nat := 2*tri k + 4 - 5*k

theorem layerExcess (k : Nat) (hk : k <= 6) :
    5*k + excess k = 2*tri k + 4 ∧ (excess k = 0 ↔ k=2) := by
  have h := layerTangent k hk
  unfold excess
  constructor
  · omega
  · constructor
    · intro hz
      exact h.2.mp (by omega)
    · intro he
      subst k
      decide

theorem sumLayer (L : List Nat) (hb : ∀ k ∈ L, k <= 6) :
    5*L.sum + (L.map excess).sum = 2*(L.map tri).sum + 4*L.length := by
  induction L with
  | nil => simp
  | cons k ks ih =>
    have hk : k <= 6 := hb k (by simp)
    have hs : ∀ u ∈ ks, u <= 6 := by
      intro u hu
      exact hb u (by simp [hu])
    have he := (layerExcess k hk).1
    have hi := ih hs
    simp only [List.sum_cons, List.map_cons, List.length_cons]
    omega

theorem sumZeroEvery (L : List Nat) (h : L.sum = 0) : ∀ k ∈ L, k = 0 := by
  induction L with
  | nil => simp
  | cons a t ih =>
    simp only [List.sum_cons] at h
    intro k hk
    simp only [List.mem_cons] at hk
    rcases hk with hka|hkt
    · omega
    · exact ih (by omega) k hkt

theorem offMassCap (L : List Nat) (hlen : L.length = 14)
    (hb : ∀ k ∈ L, k <= 6) (hcost : (L.map tri).sum <= 42) :
    L.sum <= 28 ∧ (L.sum = 28 → ∀ k ∈ L, k = 2) := by
  have h := sumLayer L hb
  constructor
  · omega
  · intro hm k hk
    have hz : (L.map excess).sum = 0 := by omega
    have hm' : excess k ∈ L.map excess := List.mem_map.mpr ⟨k,hk,rfl⟩
    exact (layerExcess k (hb k hk)).2.mp (sumZeroEvery _ hz _ hm')

def ch2 (k : Nat) : Nat := k*(k-1)/2

def mixedCost (e : Nat) : Nat := ch2 (12-e) + ch2 e

theorem mixedCostLower (e : Nat) (he : e <= 2) :
    46 + 9*(2-e) <= mixedCost e := by
  have h : e=0 ∨ e=1 ∨ e=2 := by omega
  rcases h with h|h|h <;> subst e <;> decide

theorem sumCapTwo (L : List Nat) (hb : ∀ e ∈ L, e <= 2) :
    L.sum <= 2*L.length := by
  induction L with
  | nil => simp
  | cons e es ih =>
    have he : e <= 2 := hb e (by simp)
    have hs : ∀ u ∈ es, u <= 2 := by
      intro u hu
      exact hb u (by simp [hu])
    have hi := ih hs
    simp only [List.sum_cons,List.length_cons]
    omega

theorem summedMixedCost (L : List Nat) (hb : ∀ e ∈ L, e <= 2) :
    46*L.length + 9*(2*L.length-L.sum) <= (L.map mixedCost).sum := by
  induction L with
  | nil => simp
  | cons e es ih =>
    have he : e <= 2 := hb e (by simp)
    have hs : ∀ u ∈ es, u <= 2 := by
      intro u hu
      exact hb u (by simp [hu])
    have hsum := sumCapTwo es hs
    have h1 := mixedCostLower e he
    have h2 := ih hs
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem tightStarProfile (e0 : Nat) (L : List Nat) (hlen : L.length=6)
    (he : e0 <= 2) (hb : ∀ e ∈ L, e <= 2)
    (hcap : L.sum + e0 <= 12)
    (hcost : ch2 (12-e0) + (L.map mixedCost).sum <= 347) :
    L.sum + e0 = 12 := by
  have h := summedMixedCost L hb
  have hh : e0=0 ∨ e0=1 ∨ e0=2 := by omega
  rcases hh with hh|hh|hh <;> subst e0 <;> simp [ch2] at hcost <;> omega

def signedSlots (g : List Nat) (r : Nat) : List Int :=
  ((g.filter (· > 0)).map (fun (x : Nat) => 2*((r:Int)-(x:Int)))) ++
  [2*((r:Int)-1)] ++
  (((List.range 12).filter (· != r)).map (fun (u : Nat) => (r:Int)+(u:Int)-6))

def insertI (a : Int) : List Int → List Int
  | [] => [a]
  | b::t => if a <= b then a::b::t else b :: insertI a t

def sortI : List Int → List Int
  | [] => []
  | a::t => insertI a (sortI t)

def regret (g : List Nat) (r h : Nat) : Int :=
  let L := signedSlots g r
  ((sortI L).take h).sum - (L.filter (· < 0)).sum

def starCases : List (List Nat × Nat) :=
  [([12,2,2,2,2,2,2],342),([11,1,2,2,2,2,2],340),
   ([10,0,2,2,2,2,2],342),([10,1,1,2,2,2,2],339)]

theorem starRegretCertificate :
    starCases.all (fun (g,M) =>
      (List.range 4).all (fun h =>
        decide (regret g 0 7 + regret g 1 h > 2*(347-(M:Int))))) = true := by decide

-- Capped nonstar pattern l_i = min(H_i,2), at star mass 4.
-- The canonical Fano line owners give the six nonstar capacities.
def fanoCaps (l : List Nat) : List Nat :=
  match l with
  | [a,b,c,d,e,f] => [5-c-e,5-c-f,5-d,5-a-f,5-b-d,5-e]
  | _ => []

def capOK (l : List Nat) : Bool :=
  let caps := fanoCaps l
  let valid := (List.zipWith (fun x c => decide (x <= c)) l caps).all id
  let maxSum := (List.zipWith (fun x c => if x = 2 then c else x) l caps).sum
  !valid || decide (maxSum <= 14)

def ternaryLists : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => [0,1,2].flatMap (fun x => (ternaryLists n).map (x :: ·))

theorem ternaryListsComplete (x : List Nat) (h : ∀ k ∈ x, k <= 2) :
    x ∈ ternaryLists x.length := by
  induction x with
  | nil => simp [ternaryLists]
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ k ∈ t, k <= 2 := by
      intro k hk
      exact h k (by simp [hk])
    have hi := ih ht
    have ha' : a ∈ [0,1,2] := by simp; omega
    simp only [List.length_cons,ternaryLists,List.mem_flatMap,List.mem_map]
    exact ⟨a,ha',t,hi,rfl⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fanoCapCertificate : (ternaryLists 6).all capOK = true := by decide

theorem fanoCapGeneral (l : List Nat) (hlen : l.length=6)
    (hb : ∀ k ∈ l, k <= 2) : capOK l = true := by
  have hm := ternaryListsComplete l hb
  rw [hlen] at hm
  exact List.all_eq_true.mp fanoCapCertificate l hm

#print axioms layerTangent
#print axioms offMassCap
#print axioms mixedCostLower
#print axioms tightStarProfile
#print axioms starRegretCertificate
#print axioms ternaryListsComplete
#print axioms fanoCapCertificate
#print axioms fanoCapGeneral
end MedialSeven106
