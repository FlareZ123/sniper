import Lean
open Std
namespace BraceGap3

structure Port where
  f : Nat
  r : Nat
  s : Nat -- number of neighbors in the opposite color of the separator
  deriving DecidableEq, Repr

def Good (k c : Nat) (x : Port) : Prop :=
  x.s ≤ k-c ∧ k+1 ≤ x.f+x.r+x.s

def FH (p : Nat) (x : Port) : Bool := decide (p+2 ≤ x.f)
def RH (q : Nat) (x : Port) : Bool := decide (q+2 ≤ x.r)
def FW (p : Nat) (x : Port) : Bool := decide (p+1 ≤ x.f)
def RW (q : Nat) (x : Port) : Bool := decide (q+1 ≤ x.r)

-- If the H-index upper-threshold counts do not cover the color, there is
-- a port outside both of them. The lemma does not assume distinct records.
theorem uncovered (xs : List Port) (p q : Nat)
    (h : xs.countP (FH p)+xs.countP (RH q)<xs.length) :
    ∃ x ∈ xs, x.f≤p+1 ∧ x.r≤q+1 := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.countP_cons, List.length_cons] at h
    by_cases hf : p+2≤x.f <;> by_cases hr : q+2≤x.r
    · have h' : xs.countP (FH p)+xs.countP (RH q)<xs.length := by
        simp [FH,RH,hf,hr] at h
        omega
      obtain ⟨y,hy,hyp,hyq⟩ := ih h'
      exact ⟨y,List.mem_cons_of_mem _ hy,hyp,hyq⟩
    · have h' : xs.countP (FH p)+xs.countP (RH q)<xs.length := by
        simp [FH,RH,hf,hr] at h
        omega
      obtain ⟨y,hy,hyp,hyq⟩ := ih h'
      exact ⟨y,List.mem_cons_of_mem _ hy,hyp,hyq⟩
    · have h' : xs.countP (FH p)+xs.countP (RH q)<xs.length := by
        simp [FH,RH,hf,hr] at h
        omega
      obtain ⟨y,hy,hyp,hyq⟩ := ih h'
      exact ⟨y,List.mem_cons_of_mem _ hy,hyp,hyq⟩
    · exact ⟨x,List.mem_cons_self,by omega,by omega⟩

theorem hindex_gap (xs : List Port) (k c p q : Nat) (hc : c=xs.length)
    (hck : c≤k) (hg : ∀ x∈xs, Good k c x)
    (hf : xs.countP (FH p)≤p) (hr : xs.countP (RH q)≤q) : c≤p+q+1 := by
  by_cases h : c≤p+q+1
  · exact h
  · obtain ⟨x,hx,hxp,hxq⟩ := uncovered xs p q (by omega)
    have hh := hg x hx
    unfold Good at hh
    omega

theorem deficit_saturates (xs : List Port) (k c p q : Nat) (hc : c=xs.length)
    (hck : c≤k) (hg : ∀ x∈xs, Good k c x)
    (hf : xs.countP (FH p)≤p) (hr : xs.countP (RH q)≤q) (hd : c=p+q+1) :
    ∃ x∈xs, x.f=p+1 ∧ x.r=q+1 ∧ x.s=k-c := by
  obtain ⟨x,hx,hxp,hxq⟩ := uncovered xs p q (by omega)
  have h := hg x hx
  unfold Good at h
  exact ⟨x,hx,by omega,by omega,by omega⟩

-- Coverage: at a deficit-one color, every port belongs to FW or RH,
-- and also to RW or FH. The weak-threshold eligible pool has a spare.
theorem count_cover (xs : List Port) (u v : Port → Bool)
    (h : ∀ x∈xs, u x=true ∨ v x=true) :
    xs.length≤xs.countP u+xs.countP v := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x List.mem_cons_self
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [List.length_cons,List.countP_cons]
    cases hu : u x <;> cases hv : v x <;> simp_all <;> omega

theorem deficit_reserve (xs : List Port) (k c p q : Nat) (hc : c=xs.length)
    (hck : c≤k) (hg : ∀ x∈xs, Good k c x)
    (hf : xs.countP (FH p)≤p) (hr : xs.countP (RH q)≤q) (hd : c=p+q+1) :
    p+1≤xs.countP (FW p) ∧ q+1≤xs.countP (RW q) := by
  have h1 := count_cover xs (FW p) (RH q) (by
    intro x hx
    have hh := hg x hx
    unfold Good at hh
    simp [FW,RH]
    omega)
  have h2 := count_cover xs (RW q) (FH p) (by
    intro x hx
    have hh := hg x hx
    unfold Good at hh
    simp [RW,FH]
    omega)
  omega

-- A saturated port is adjacent to every opposite-color separator port in
-- a simple graph: the length of the Boolean adjacency list is cOpp and all
-- cOpp entries are true. This proves that exact count implication.
theorem all_edges (xs : List Bool) (h : xs.countP id=xs.length) :
    ∀ x∈xs, x=true := by
  exact List.countP_eq_length.mp h

-- The exact cycle-capacity arithmetic. All counts are integers (the graph
-- proof obtains the balance equation by counting the two ends of F edges).
-- s shared endpoints, b beneficial F-C to R-D separator bridges; s+b=2.
-- fA,fB,rA are all interior separator-port counts, not only prescribed ones.
theorem bridge_capacity (g delta aUsed fA fB rA sharedA bridges j l : Int)
    (hmatch : delta+aUsed≤g)
    (hbal : 2*delta=2*fB-2*fA+2-2*sharedA)
    (hports : aUsed=fA+rA+sharedA+bridges)
    (hj : j≤fB) (hl : l≤rA) : j+l+1+bridges≤g := by omega

-- Exact spare label demand, from the path thresholds in the manuscript.
def F (j : Nat) : Nat := if j≤2 then 0 else if j≤4 then 2 else j-3
def R (j : Nat) : Nat := if j≤2 then 0 else if j≤4 then 4 else j-1

theorem even_allocation (j l : Nat) (h : 8≤j+l) (hj : 1≤j) : F j+R l+2≤j+l := by
  by_cases hj2 : j≤2 <;> by_cases hj4 : j≤4 <;> by_cases hl2 : l≤2 <;> by_cases hl4 : l≤4 <;> simp [F, R, *] <;> omega

theorem odd_low_allocation (j l : Nat) (h : 8≤j+l) : F j+R l+1≤j+l := by
  by_cases hj2 : j≤2 <;> by_cases hj4 : j≤4 <;> by_cases hl2 : l≤2 <;> by_cases hl4 : l≤4 <;> simp [F, R, *] <;> omega

theorem bridge_one_allocation (j l : Nat) (h : 7≤j+l) : F j+R l+1≤j+l := by
  by_cases hj2 : j≤2 <;> by_cases hj4 : j≤4 <;> by_cases hl2 : l≤2 <;> by_cases hl4 : l≤4 <;> simp [F, R, *] <;> omega

theorem bridge_two_allocation (j l : Nat) : F j+R l≤j+l+1 := by
  by_cases hj2 : j≤2 <;> by_cases hj4 : j≤4 <;> by_cases hl2 : l≤2 <;> by_cases hl4 : l≤4 <;> simp [F, R, *] <;> omega

theorem odd_high_allocation (j l : Nat) (h : 9≤j+l) (hj : 2≤j)
    (h3 : j≠3) (hl3 : l≠3) : F j+R l+3≤j+l := by
  by_cases hj2 : j≤2 <;> by_cases hj4 : j≤4 <;> by_cases hl2 : l≤2 <;> by_cases hl4 : l≤4 <;> simp [F, R, *] <;> omega

theorem high_endpoint (t : Nat) (ht : 9≤t) : F 1+R (t-1)-1≤t-3 := by
  simp [F,R,show ¬t-1≤2 by omega,show ¬t-1≤4 by omega]
  omega

theorem high_choice (p q t : Nat) (ht : 9≤t) (hp : 2≤p) (hs : t+1≤p+q) :
    ∃ j, 2≤j ∧ j≤p ∧ j≤t ∧ t-j≤q ∧ j≠3 ∧ t-j≠3 := by
  let j := max 2 (t-q)
  have hj : 2≤j ∧ j≤p ∧ j≤t ∧ t-j≤q := by
    dsimp [j]; omega
  by_cases h : j=3 ∨ t-j=3
  · have hh : j+1≤p ∧ j+1≤t ∧ j+1≠3 ∧ t-(j+1)≠3 := by
      dsimp [j] at *; omega
    exact ⟨j+1,by omega,hh.1,hh.2.1,by omega,hh.2.2.1,hh.2.2.2⟩
  · exact ⟨j,hj.1,hj.2.1,hj.2.2.1,hj.2.2.2,by omega,by omega⟩

theorem low_deficits (k m p q r s c d : Nat) (hm : 2≤m) (hk : k=2*m+1) (hcd : c+d=k)
    (hc : c≤p+s+1) (hd : d≤q+r+1) (hpl : p+q<m) (hhi : r+s≤m+1) :
    (p+q=m-1 ∨ p+q=m-2) ∧
    (p+q=m-2 → r+s=m+1 ∧ c=p+s+1 ∧ d=q+r+1) ∧
    (p+q=m-1 → c=p+s+1 ∨ d=q+r+1) := by omega

#print axioms uncovered
#print axioms hindex_gap
#print axioms deficit_saturates
#print axioms count_cover
#print axioms deficit_reserve
#print axioms all_edges
#print axioms bridge_capacity
#print axioms even_allocation
#print axioms odd_low_allocation
#print axioms bridge_one_allocation
#print axioms bridge_two_allocation
#print axioms odd_high_allocation
#print axioms high_endpoint
#print axioms high_choice
#print axioms low_deficits
end BraceGap3
