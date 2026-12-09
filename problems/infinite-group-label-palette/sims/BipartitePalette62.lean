import Std

namespace BipartitePalette62

-- Literal edge-incidence semantics. The endpoint indicators count each
-- endpoint; on loopless graphs this is the usual weighted degree.
abbrev SEdge := Nat × Nat × Int

def atV (v u : Nat) (s : Int) : Int := if v = u then s else 0

def weight (v : Nat) : List SEdge → Int
  | [] => 0
  | (a,b,s) :: es => atV v a s + atV v b s + weight v es

def chain (a : Nat) : List Nat → Int → List SEdge
  | [], _ => []
  | b::bs, s => (a,b,s) :: chain b bs (-s)

def endV (a : Nat) : List Nat → Nat
  | [] => a
  | b::bs => endV b bs

def endS (s : Int) : List Nat → Int
  | [] => s
  | _::bs => endS (-s) bs

theorem weight_append (v : Nat) (xs ys : List SEdge) :
    weight v (xs ++ ys) = weight v xs + weight v ys := by
  induction xs with
  | nil => simp [weight]
  | cons e es ih =>
    rcases e with ⟨a,b,s⟩
    simp [weight, ih]
    omega

theorem atV_neg (v u : Nat) (s : Int) : atV v u (-s) = -atV v u s := by
  by_cases h : v=u <;> simp [atV,h]

-- All intermediate endpoint contributions cancel, even for a walk.
theorem alternating_incidence (a b v : Nat) (bs : List Nat) (s : Int) :
    weight v (chain a (b::bs) s) = atV v a s + atV v (endV b bs) (endS s bs) := by
  induction bs generalizing a b s with
  | nil => simp [chain,weight,endV,endS]
  | cons c cs ih =>
    change atV v a s + atV v b s + weight v (chain b (c::cs) (-s)) =
      atV v a s + atV v (endV c cs) (endS (-s) cs)
    rw [ih b c (-s), atV_neg]
    omega

theorem endS_unit (s : Int) (bs : List Nat) (h : s=1 ∨ s= -1) :
    endS s bs = 1 ∨ endS s bs = -1 := by
  induction bs generalizing s with
  | nil => exact h
  | cons b bs ih =>
    simp only [endS]
    apply ih
    omega

structure SPath where
  start : Nat
  first : Nat
  rest : List Nat
  sign : Int

def pathEdges (q : SPath) : List SEdge := chain q.start (q.first::q.rest) q.sign

def pathEnds (q : SPath) : List (Nat × Int) :=
  [(q.start,q.sign),(endV q.first q.rest,endS q.sign q.rest)]

def endpointSum (v : Nat) : List (Nat × Int) → Int
  | [] => 0
  | (u,s)::us => atV v u s + endpointSum v us

theorem endpoint_append (v : Nat) (xs ys : List (Nat × Int)) :
    endpointSum v (xs++ys) = endpointSum v xs + endpointSum v ys := by
  induction xs with
  | nil => simp [endpointSum]
  | cons e es ih =>
    rcases e with ⟨u,s⟩
    simp [endpointSum,ih]
    omega

def allEdges : List SPath → List SEdge
  | [] => []
  | q::qs => pathEdges q ++ allEdges qs

def allEnds : List SPath → List (Nat × Int)
  | [] => []
  | q::qs => pathEnds q ++ allEnds qs

theorem all_incidence (v : Nat) (qs : List SPath) :
    weight v (allEdges qs) = endpointSum v (allEnds qs) := by
  induction qs with
  | nil => rfl
  | cons q qs ih =>
    simp only [allEdges,allEnds,weight_append,endpoint_append,ih]
    unfold pathEdges pathEnds
    rw [alternating_incidence]
    simp [endpointSum]

def endpointLabels (v : Nat) : List (Nat × Int) → List Int
  | [] => []
  | (u,s)::us => if v=u then s::endpointLabels v us else endpointLabels v us

theorem endpointSum_labels (v : Nat) (es : List (Nat × Int)) :
    endpointSum v es = (endpointLabels v es).sum := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    rcases e with ⟨u,s⟩
    by_cases h : v=u
    · subst u; simp [endpointSum,endpointLabels,atV,ih]
    · simp [endpointSum,endpointLabels,atV,h,ih]

def zeroEdges (es : List (Nat × Nat)) : List SEdge := es.map (fun (u,v) => (u,v,0))

theorem zero_weight (v : Nat) (es : List (Nat × Nat)) : weight v (zeroEdges es)=0 := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    rcases e with ⟨u,w⟩
    change atV v u 0 + atV v w 0 + weight v (zeroEdges es) = 0
    rw [ih]
    simp [atV]

-- The actual weighted-degree difference at every cross edge of the
-- graph follows from the endpoint certificate, including zero edges
-- outside the selected forest. Graph/path existence is analytic.
theorem bipartite_path_certificate
    (qs : List SPath) (unused : List (Nat × Nat)) (a b : Nat)
    (ha : endpointLabels a (allEnds qs) = [1] ∨
          endpointLabels a (allEnds qs) = [-1] ∨
          endpointLabels a (allEnds qs) = [1,1])
    (hb : endpointLabels b (allEnds qs) = []) :
    let es := allEdges qs ++ zeroEdges unused
    (weight a es - weight b es = 1 ∨ weight a es - weight b es = -1 ∨
       weight a es - weight b es = 2) := by
  dsimp only
  simp only [weight_append,zero_weight,Int.add_zero,all_incidence,endpointSum_labels,hb,List.sum_nil,Int.sub_zero]
  rcases ha with h|h|h <;> simp [h]

-- Two new pendant edges can be restored without changing the existing
-- parent sum; the new endpoints differ by exactly one or two.
def GoodDiff (a b : Int) : Prop := a-b=1 ∨ a-b= -1 ∨ a-b=2 ∨ a-b= -2

theorem restore_two_leaves (w : Int) (hw : -2 ≤ w ∧ w ≤ 2) :
    ∃ x y : Int, -1 ≤ x ∧ x ≤ 1 ∧ -1 ≤ y ∧ y ≤ 1 ∧
      x+y=0 ∧ GoodDiff w x ∧ GoodDiff w y := by
  by_cases h : w=0
  · exact ⟨1,-1,by omega,by omega,by omega,by omega,by omega,by simp [GoodDiff,h],by simp [GoodDiff,h]⟩
  · refine ⟨0,0,by omega,by omega,by omega,by omega,by omega,?_,?_⟩ <;> unfold GoodDiff <;> omega

-- Binary counts at a vertex. There are m child edges, l of them end
-- in leaves, and s fixed incoming class-one edges. If d = 1 mod p,
-- a leaf must have the opposite class when target x is zero or one.
def CountOK (p d s m l x t : Nat) : Prop :=
  t ≤ m ∧ (s+t)%p=x ∧
  (d%p=1 → x=0 → l≤t) ∧
  (d%p=1 → x=1 → t≤m-l)

theorem critical_tree_two_choices (p m l s : Nat)
    (hp : 3≤p) (hm : 1≤m) (hl : l≤m) (hs : s≤1)
    (hmod : m%p=0) :
    (∃ t, CountOK p (m+1) s m l s t) ∧
    (∃ t, CountOK p (m+1) s m l 2 t) ∧ s≠2 := by
  have hmp : p≤m := by
    by_cases h : m<p
    · have hmod' := Nat.mod_eq_of_lt h
      omega
    · omega
  have hsm : s%p=s := Nat.mod_eq_of_lt (by omega)
  have hadd : (s+m)%p=s := by rw [Nat.add_mod,hsm,hmod,Nat.add_zero,hsm]
  refine ⟨?_,?_,by omega⟩
  · by_cases h : s=0
    · refine ⟨m,?_,hadd,?_,?_⟩ <;> omega
    · have h1 : s=1 := by omega
      refine ⟨0,?_,?_,?_,?_⟩
      · omega
      · simpa using hsm
      · omega
      · omega
  · refine ⟨2-s,?_,?_,?_,?_⟩
    · omega
    · have hh : s+(2-s)=2 := by omega
      rw [hh,Nat.mod_eq_of_lt (by omega : 2<p)]
    · omega
    · omega

-- Every residue in a consecutive triple is distinct for p >= 3, with
-- a boundary s in {0,1,2}. This is enough for all noncritical cycles.
theorem mod_triple_distinct (p s : Nat) (hp : 3≤p) (hs : s≤2) :
    s%p≠(s+1)%p ∧ s%p≠(s+2)%p ∧ (s+1)%p≠(s+2)%p := by
  by_cases h5 : 5≤p
  · rw [Nat.mod_eq_of_lt (by omega : s<p), Nat.mod_eq_of_lt (by omega : s+1<p),
        Nat.mod_eq_of_lt (by omega : s+2<p)]
    omega
  · have hh : p=3 ∨ p=4 := by omega
    have ht : s=0 ∨ s=1 ∨ s=2 := by omega
    rcases hh with h|h <;> rcases ht with t|t|t <;> subst p <;> subst s <;> decide

theorem noncritical_cycle_triple (p m l s : Nat) (hp : 3≤p) (hm : 2≤m)
    (hs : s≤2) (hd : (m+2)%p≠1) :
    CountOK p (m+2) s m l (s%p) 0 ∧
    CountOK p (m+2) s m l ((s+1)%p) 1 ∧
    CountOK p (m+2) s m l ((s+2)%p) 2 := by
  simp [CountOK,hd,hm] <;> omega

theorem critical_large_cycle (p m l s x : Nat) (hp : 5≤p) (hm : p-1≤m)
    (hs : s≤2) (hx : 2≤x ∧ x≤4) :
    CountOK p (m+2) s m l x (x-s) := by
  refine ⟨by omega,?_,by omega,by omega⟩
  have hh : s+(x-s)=x := by omega
  rw [hh,Nat.mod_eq_of_lt (by omega : x<p)]

theorem critical_three_cycle (m l : Nat) (hm : 2≤m) (hl : l≤m) (hmod : m%3=2) :
    CountOK 3 (m+2) 1 m l 0 m ∧ CountOK 3 (m+2) 1 m l 1 0 ∧
    CountOK 3 (m+2) 1 m l 2 1 := by
  unfold CountOK
  omega

theorem critical_three_exception (m l s : Nat) (hm : 2≤m) (hs : s≤2) :
    CountOK 3 (m+2) s m l 2 (2-s) := by
  unfold CountOK
  omega

#print axioms alternating_incidence
#print axioms all_incidence
#print axioms bipartite_path_certificate
#print axioms restore_two_leaves
#print axioms critical_tree_two_choices
#print axioms mod_triple_distinct
#print axioms noncritical_cycle_triple
#print axioms critical_large_cycle
#print axioms critical_three_cycle
#print axioms critical_three_exception

end BipartitePalette62
