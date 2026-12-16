import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace PlanarTail29

-- Literal edge-subset semantics: a cycle is a connected nonempty
-- 2-regular edge subset; a terminal path is connected with endpoint
-- degrees 1 and every other used vertex of degree 2.
abbrev Edge := Nat × Nat

def subsets : List Edge → List (List Edge)
  | [] => [[]]
  | e::es => let ss := subsets es; ss ++ ss.map (e::·)

def deg (es : List Edge) (v : Nat) : Nat :=
  es.countP (fun e => e.1 == v || e.2 == v)

def grow (n : Nat) (es : List Edge) (seen : List Nat) : List Nat :=
  (List.range n).filter (fun v => seen.contains v || es.any (fun e =>
    (e.1 == v && seen.contains e.2) || (e.2 == v && seen.contains e.1)))

def connectedUsed (n : Nat) (es : List Edge) : Bool :=
  match es with
  | [] => false
  | (u,_)::_ =>
    let seen := (List.range n).foldl (fun vs _ => grow n es vs) [u]
    es.all (fun e => seen.contains e.1 && seen.contains e.2)

def isCycle (n : Nat) (es : List Edge) : Bool :=
  connectedUsed n es && (List.range n).all (fun v => deg es v == 0 || deg es v == 2)

def isPath (n u v : Nat) (es : List Edge) : Bool :=
  connectedUsed n es && deg es u == 1 && deg es v == 1 &&
    (List.range n).all (fun w => w == u || w == v || deg es w == 0 || deg es w == 2)

def counts (n u v : Nat) (es : List Edge) : Nat × Nat :=
  ((subsets es).countP (isPath n u v), (subsets es).countP (isCycle n))

def diamond : List Edge := [(0,2),(0,3),(1,2),(1,3),(2,3)]
def prism : List Edge := [(0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)]

theorem diamondData : counts 4 0 1 diamond = (4,3) := by decide

theorem trianglePrismData : counts 6 0 1 (prism.filter (· != (0,1))) = (7,7) := by decide

theorem matchingPrismData : counts 6 0 3 (prism.filter (· != (0,3))) = (8,6) := by decide

-- A genuine rung is a diamond (4,3), a prism with a triangle edge
-- removed (7,14), or a prism with a matching edge removed (8,22).
-- Coordinates are (number of terminal paths, cycle deficit).
-- Direct rungs have coordinates (1,0).
def Valid (S W : Nat) : Prop :=
  ∃ a b c d : Nat,
    4*a+7*b+8*c+d = S ∧ 3*a+14*b+22*c = W ∧
    2 ≤ a+b+c ∧ 4 ≤ a+b+c+d

def table : Array (Nat × Nat × Nat) := #[
 (3,1,0),(8,0,0),(1,0,1),(4,1,0),(9,0,0),(0,2,0),(5,1,0),
 (10,0,0),(1,2,0),(6,1,0),(11,0,0),(2,2,0),(7,1,0),(0,1,1),
 (3,2,0),(8,1,0),(1,1,1),(4,2,0),(9,1,0),(0,3,0),(5,2,0),
 (0,0,2),(1,3,0),(6,2,0),(1,0,2),(2,3,0),(7,2,0),(0,2,1),
 (3,3,0),(8,2,0),(1,2,1),(4,3,0),(9,2,0),(0,4,0),(5,3,0),
 (0,1,2),(1,4,0),(6,3,0),(1,1,2),(2,4,0),(7,3,0),(0,3,1),
 (3,4,0),(0,0,3),(1,3,1),(4,4,0),(1,0,3),(0,5,0),(5,4,0),
 (0,2,2),(1,5,0),(6,4,0),(1,2,2),(2,5,0),(7,4,0)]

def budget (W : Nat) := if W ≤ 73 then 50 else W-21

theorem tableCheck : ∀ i : Fin 55,
    let (a,b,c) := table[i.val]!
    let W := i.val+23
    3*a+14*b+22*c = W ∧ 2 ≤ a+b+c ∧
    4*a+7*b+8*c+(4-(a+b+c)) ≤ budget W := by
  decide

theorem seed (S W : Nat) (hs : budget W ≤ S) (hl : 23 ≤ W) (hu : W ≤ 77) :
    Valid S W := by
  let i : Fin 55 := ⟨W-23, by omega⟩
  have he : i.val+23 = W := by dsimp [i]; omega
  have h := tableCheck i
  rw [he] at h
  generalize heq : table[i.val]! = t at h
  rcases t with ⟨a,b,c⟩
  simp only at h
  rcases h with ⟨hw,hg,hb⟩
  refine ⟨a,b,c,S-(4*a+7*b+8*c),?_,hw,hg,?_⟩ <;> omega

theorem direct7 {S W : Nat} (h : Valid S W) : Valid (S+7) W := by
  rcases h with ⟨a,b,c,d,hp,hw,hg,hk⟩
  exact ⟨a,b,c,d+7,by omega,hw,hg,by omega⟩

theorem prism7 {S W : Nat} (h : Valid S W) : Valid (S+7) (W+14) := by
  rcases h with ⟨a,b,c,d,hp,hw,hg,hk⟩
  exact ⟨a,b+1,c,d,by omega,by omega,by omega,by omega⟩

-- Every deficit in [23,S+21] is realized for every S>=50.
theorem coverage (S W : Nat) (hs : 50 ≤ S) (hl : 23 ≤ W) (hu : W ≤ S+21) :
    Valid S W := by
  induction S using Nat.strongRecOn generalizing W with
  | ind S ih =>
    by_cases hS : S ≤ 56
    · apply seed S W _ hl (by omega)
      unfold budget
      split <;> omega
    · let s := S-7
      have hs' : 50 ≤ s := by dsimp [s]; omega
      have hslt : s < S := by dsimp [s]; omega
      have he : s+7=S := by dsimp [s]; omega
      by_cases hw : W ≤ s+21
      · have hh := direct7 (ih s hslt W hs' hl hw)
        rwa [he] at hh
      · have hlow : 23 ≤ W-14 := by dsimp [s] at hw; omega
        have hupp : W-14 ≤ s+21 := by dsimp [s]; omega
        have hh := prism7 (ih s hslt (W-14) hs' hlow hupp)
        have hW : W-14+14 = W := by omega
        rwa [he,hW] at hh

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n+n

theorem tri50 : tri 50 = 1225 := by decide

theorem tri_ge (n : Nat) (hn : 3 ≤ n) : n ≤ tri n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [tri]
    by_cases h : 3 ≤ n
    · have h' := ih h; omega
    · have he : n=2 := by omega
      subst n
      decide

-- Count C is represented by a ladder when C+W=tri S for valid data.
def Represents (C : Nat) : Prop := ∃ S W : Nat, Valid S W ∧ C+W=tri S

theorem coveredCounts (S C : Nat) (hs : 50 ≤ S) (hc : 1152 ≤ C)
    (hu : C+23 ≤ tri S) : Represents C := by
  induction S with
  | zero => omega
  | succ s ih =>
    by_cases h : 50 ≤ s
    · by_cases hc' : C+23 ≤ tri s
      · exact ih h hc'
      · rw [tri] at hu
        let W := tri s+s-C
        have hl : 23 ≤ W := by dsimp [W]; omega
        have hw : W ≤ s+1+21 := by dsimp [W]; omega
        refine ⟨s+1,W,coverage (s+1) W hs hl hw,?_⟩
        rw [tri]
        dsimp [W]; omega
    · have he : s+1=50 := by omega
      have ht : tri (s+1)=1225 := by rw [he,tri50]
      let W := 1225-C
      have hl : 23 ≤ W := by dsimp [W]; omega
      have hh : W ≤ 73 := by dsimp [W]; omega
      have hb : budget W ≤ s+1 := by unfold budget; rw [ite_eq_left hh,he]; omega
      refine ⟨s+1,W,seed (s+1) W hb hl (by omega),?_⟩
      rw [ht]; dsimp [W]; omega

theorem allCounts (C : Nat) (hc : 1152 ≤ C) : Represents C := by
  have h := tri_ge (C+50) (by omega)
  exact coveredCounts (C+50) C (by omega) hc (by omega)

#print axioms diamondData
#print axioms trianglePrismData
#print axioms matchingPrismData
#print axioms tableCheck
#print axioms seed
#print axioms coverage
#print axioms allCounts

end PlanarTail29
