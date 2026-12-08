import Std

/-! Independent all-deletion rank-pair connectivity and generated-swap
certificate for the colored pattern lemma.  All arithmetic ranks are 1-based.
This is the interval-capacity model; it does not assert the full cs theorem. -/
namespace PairRanks52

inductive Link (E : Nat → Nat → Prop) : Nat → Nat → Prop where
  | refl (a : Nat) : Link E a a
  | edge {a b : Nat} : E a b → Link E a b
  | symm {a b : Nat} : Link E a b → Link E b a
  | trans {a b c : Nat} : Link E a b → Link E b c → Link E a c

def Feasible (N d a b x y z : Nat) : Prop :=
  x ≤ a-1 ∧ y ≤ b-a-1 ∧ z ≤ N-b ∧ x+y+z=d

def RankEdge (N d a b : Nat) (i j : Nat) : Prop :=
  ∃ x y z, Feasible N d a b x y z ∧ i=a-x ∧ j=b-x-y

theorem ranks_valid {N d a b x y z : Nat} (ha : 1≤a) (hab : a<b)
    (hb : b≤N) (h : Feasible N d a b x y z) :
    1≤a-x ∧ a-x<b-x-y ∧ b-x-y≤N-d := by
  rcases h with ⟨hx,hy,hz,hs⟩
  omega

theorem rank_edge {N d a b x y z : Nat} (h : Feasible N d a b x y z) :
    Link (RankEdge N d a b) (a-x) (b-x-y) :=
  Link.edge ⟨x,y,z,h,rfl,rfl⟩

/-- Transfer a deletion from the first interval to the later intervals.
    If the middle interval is empty, the two retained positions are adjacent,
    so the old second rank equals the new first rank. -/
theorem step_down {N d a b x y z : Nat} (ha : 1≤a) (hab : a<b)
    (hb : b≤N) (h : Feasible N d a b x y z) (hxpos : 0<x)
    (hroom : d < x+(b-a-1)+(N-b)) :
    ∃ y' z', Feasible N d a b (x-1) y' z' ∧
      Link (RankEdge N d a b) (a-x) (a-(x-1)) := by
  rcases h with ⟨hx,hy,hz,hs⟩
  have old : Feasible N d a b x y z := ⟨hx,hy,hz,hs⟩
  by_cases hyroom : y < b-a-1
  · have hnew : Feasible N d a b (x-1) (y+1) z := by
      refine ⟨?_,?_,?_,?_⟩ <;> omega
    refine ⟨y+1,z,hnew,?_⟩
    have heq : b-x-y=b-(x-1)-(y+1) := by omega
    exact Link.trans (rank_edge old) (Link.symm (heq ▸ rank_edge hnew))
  · have hzroom : z<N-b := by omega
    by_cases hmid : 0<b-a-1
    · have hmidf : Feasible N d a b x (y-1) (z+1) := by
        refine ⟨?_,?_,?_,?_⟩ <;> omega
      have hnew : Feasible N d a b (x-1) y (z+1) := by
        refine ⟨?_,?_,?_,?_⟩ <;> omega
      refine ⟨y,z+1,hnew,?_⟩
      have heq : b-x-(y-1)=b-(x-1)-y := by omega
      exact Link.trans (rank_edge hmidf) (Link.symm (heq ▸ rank_edge hnew))
    · have hnew : Feasible N d a b (x-1) y (z+1) := by
        refine ⟨?_,?_,?_,?_⟩ <;> omega
      refine ⟨y,z+1,hnew,?_⟩
      have heq : b-x-y=a-(x-1) := by omega
      exact heq ▸ rank_edge old

/-- All feasible first endpoints are linked, even for an arbitrary deletion
    count d, not just the two deletions used in the original colored lemma. -/
theorem connect_down {N d a b x x' y' z' : Nat}
    (ha : 1≤a) (hab : a<b) (hb : b≤N)
    (htarget : Feasible N d a b x' y' z') (hle : x'≤x)
    (y z : Nat) (h : Feasible N d a b x y z) :
    Link (RankEdge N d a b) (a-x) (a-x') := by
  induction x generalizing y z with
  | zero =>
    have heq : x'=0 := by omega
    subst x'; exact Link.refl _
  | succ x ih =>
    by_cases heq : x'=x+1
    · rw [heq]; exact Link.refl _
    · have hle' : x'≤x := by omega
      have hroom : d < (x+1)+(b-a-1)+(N-b) := by
        rcases htarget with ⟨_,hy,hz,hs⟩
        omega
      obtain ⟨yy,zz,hh,hl⟩ := step_down ha hab hb h (by omega) hroom
      have hh' : Feasible N d a b x yy zz := by simpa using hh
      have hl' : Link (RankEdge N d a b) (a-(x+1)) (a-x) := by simpa using hl
      exact Link.trans hl' (ih hle' yy zz hh')

theorem pair_connected {N d a b i j i' j' : Nat}
    (ha : 1≤a) (hab : a<b) (hb : b≤N)
    (e : RankEdge N d a b i j) (e' : RankEdge N d a b i' j') :
    Link (RankEdge N d a b) i i' := by
  rcases e with ⟨x,y,z,h,rfl,rfl⟩
  rcases e' with ⟨x',y',z',h',rfl,rfl⟩
  by_cases hle : x'≤x
  · exact connect_down ha hab hb h' hle y z h
  · exact Link.symm (connect_down ha hab hb h (by omega) y' z' h')

/-- Literal transpositions on natural ranks, acting identically elsewhere. -/
def swap (a b i : Nat) : Nat := if i=a then b else if i=b then a else i

theorem swap_symm (a b : Nat) : swap a b = swap b a := by
  funext i; by_cases hi : i=a <;> by_cases hj : i=b <;> simp [swap,hi,hj] <;> omega

theorem swap_self (a : Nat) : swap a a = id := by
  funext i; by_cases h : i=a <;> simp [swap,h]

theorem swap_conjugate (a b c : Nat) (hab : a≠b) (hbc : b≠c) (hac : a≠c) :
    swap a b ∘ swap b c ∘ swap a b = swap a c := by
  funext i
  have hba := Ne.symm hab
  have hcb := Ne.symm hbc
  have hca := Ne.symm hac
  by_cases hi : i=a
  · subst i; simp [Function.comp_def,swap,hab,hbc,hac,hba,hcb,hca]
  · by_cases hj : i=b
    · subst i; simp [Function.comp_def,swap,hab,hbc,hac,hba,hcb,hca]
    · by_cases hk : i=c
      · subst i; simp [Function.comp_def,swap,hab,hbc,hac,hba,hcb,hca]
      · simp [Function.comp_def,swap,hi,hj,hk]

inductive Generated (E : Nat → Nat → Prop) : (Nat → Nat) → Prop where
  | unit : Generated E id
  | generator {a b : Nat} : E a b → Generated E (swap a b)
  | product {f g : Nat → Nat} : Generated E f → Generated E g → Generated E (f ∘ g)

/-- Graph connectivity supplies literal transpositions, not only an abstract
    connectivity condition. Products act by ordinary function composition. -/
theorem connected_swap {E : Nat → Nat → Prop} {a b : Nat} (h : Link E a b) :
    Generated E (swap a b) := by
  induction h with
  | refl a => rw [swap_self]; exact Generated.unit
  | edge h => exact Generated.generator h
  | symm h ih => rw [swap_symm]; exact ih
  | @trans a b c _ _ ih1 ih2 =>
    by_cases hab : a=b
    · subst b; exact ih2
    · by_cases hbc : b=c
      · subst c; exact ih1
      · by_cases hac : a=c
        · subst c; rw [swap_self]; exact Generated.unit
        · rw [← swap_conjugate a b c hab hbc hac]
          exact Generated.product ih1 (Generated.product ih2 ih1)

#print axioms ranks_valid
#print axioms step_down
#print axioms connect_down
#print axioms pair_connected
#print axioms connected_swap
end PairRanks52
