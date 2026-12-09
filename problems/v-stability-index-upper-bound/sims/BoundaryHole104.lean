import Std

/- Concrete boundary-hole counterexample in five variables and degree 5.
   Capacity membership is literal generator-count divisibility. The finite
   quotient-distance table is certified by a Bellman inequality and predecessor
   witnesses, not assumed as an axiom. -/
namespace BoundaryHole104
abbrev Vec := Fin 5 → Nat
def vec (x0 x1 x2 x3 x4 : Nat) : Vec := fun i =>
  match i.val with
  | 0 => x0
  | 1 => x1
  | 2 => x2
  | 3 => x3
  | _ => x4

def sum5 (a : Vec) : Nat := a 0+a 1+a 2+a 3+a 4
def u : Vec := (vec 0 2 0 2 1)
def v : Vec := (vec 1 0 3 1 0)
def a (r : Nat) : Vec := (vec (4+5*r) 8 12 9 4)
def delta (i j : Fin 5) : Nat := if i=j then 1 else 0
def RepLE (k : Nat) (w : Vec) : Prop :=
  ∃ s t : Nat, ∃ p : Vec, s+t+sum5 p=k ∧
    ∀ j,s*u j+t*v j+5*p j≤w j

theorem fin5_cases (i : Fin 5) :
    i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by
  rcases i with ⟨i,hi⟩
  have hh : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  rcases hh with h|h|h|h|h <;> subst i
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))

theorem persistent_nonmember (r : Nat) : ¬RepLE (7+r) (a r) := by
  intro h
  obtain ⟨s,t,p,hk,hp⟩ := h
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  have h3 := hp 3
  have h4 := hp 4
  change s*0+t*1+5*p 0≤4+5*r at h0
  change s*2+t*0+5*p 1≤8 at h1
  change s*0+t*3+5*p 2≤12 at h2
  change s*2+t*1+5*p 3≤9 at h3
  change s*1+t*0+5*p 4≤4 at h4
  have hs : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 := by omega
  have ht : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  unfold sum5 at hk
  rcases hs with h|h|h|h|h <;> subst s <;>
    rcases ht with h|h|h|h|h <;> subst t <;> omega

theorem aug0 (r : Nat) : RepLE (7+r) (fun j=>a r j+delta 0 j) := by
  refine ⟨4,0,vec (1+r) (0) (2) (0) (0),?_,?_⟩
  · change 4+0+((1+r) + (0) + (2) + (0) + (0))=7+r
    omega
  · intro j
    rcases fin5_cases j with h|h|h|h|h <;> subst j
    · change 4*0+0*1+5*(1+r)≤(4+5*r)+1
      omega
    · change 4*2+0*0+5*(0)≤(8)+0
      omega
    · change 4*0+0*3+5*(2)≤(12)+0
      omega
    · change 4*2+0*1+5*(0)≤(9)+0
      omega
    · change 4*1+0*0+5*(0)≤(4)+0
      omega

theorem aug1 (r : Nat) : RepLE (7+r) (fun j=>a r j+delta 1 j) := by
  refine ⟨2,4,vec (r) (1) (0) (0) (0),?_,?_⟩
  · change 2+4+((r) + (1) + (0) + (0) + (0))=7+r
    omega
  · intro j
    rcases fin5_cases j with h|h|h|h|h <;> subst j
    · change 2*0+4*1+5*(r)≤(4+5*r)+0
      omega
    · change 2*2+4*0+5*(1)≤(8)+1
      omega
    · change 2*0+4*3+5*(0)≤(12)+0
      omega
    · change 2*2+4*1+5*(0)≤(9)+0
      omega
    · change 2*1+4*0+5*(0)≤(4)+0
      omega

theorem aug2 (r : Nat) : RepLE (7+r) (fun j=>a r j+delta 2 j) := by
  refine ⟨4,1,vec (r) (0) (2) (0) (0),?_,?_⟩
  · change 4+1+((r) + (0) + (2) + (0) + (0))=7+r
    omega
  · intro j
    rcases fin5_cases j with h|h|h|h|h <;> subst j
    · change 4*0+1*1+5*(r)≤(4+5*r)+0
      omega
    · change 4*2+1*0+5*(0)≤(8)+0
      omega
    · change 4*0+1*3+5*(2)≤(12)+1
      omega
    · change 4*2+1*1+5*(0)≤(9)+0
      omega
    · change 4*1+1*0+5*(0)≤(4)+0
      omega

theorem aug3 (r : Nat) : RepLE (7+r) (fun j=>a r j+delta 3 j) := by
  refine ⟨4,2,vec (r) (0) (1) (0) (0),?_,?_⟩
  · change 4+2+((r) + (0) + (1) + (0) + (0))=7+r
    omega
  · intro j
    rcases fin5_cases j with h|h|h|h|h <;> subst j
    · change 4*0+2*1+5*(r)≤(4+5*r)+0
      omega
    · change 4*2+2*0+5*(0)≤(8)+0
      omega
    · change 4*0+2*3+5*(1)≤(12)+0
      omega
    · change 4*2+2*1+5*(0)≤(9)+1
      omega
    · change 4*1+2*0+5*(0)≤(4)+0
      omega

theorem aug4 (r : Nat) : RepLE (7+r) (fun j=>a r j+delta 4 j) := by
  refine ⟨0,4,vec (r) (1) (0) (1) (1),?_,?_⟩
  · change 0+4+((r) + (1) + (0) + (1) + (1))=7+r
    omega
  · intro j
    rcases fin5_cases j with h|h|h|h|h <;> subst j
    · change 0*0+4*1+5*(r)≤(4+5*r)+0
      omega
    · change 0*2+4*0+5*(1)≤(8)+0
      omega
    · change 0*0+4*3+5*(0)≤(12)+0
      omega
    · change 0*2+4*1+5*(1)≤(9)+0
      omega
    · change 0*1+4*0+5*(1)≤(4)+1
      omega

theorem persistent_defect3 (r : Nat) :
    sum5 (a r)+1=5*(7+r)+3 ∧ ¬RepLE (7+r) (a r) ∧
    ∀ i,RepLE (7+r) (fun j=>a r j+delta i j) := by
  refine ⟨?_,persistent_nonmember r,?_⟩
  · change (4+5*r)+8+12+9+4+1=5*(7+r)+3
    omega
  · intro i
    rcases fin5_cases i with h|h|h|h|h <;> subst i
    · exact aug0 r
    · exact aug1 r
    · exact aug2 r
    · exact aug3 r
    · exact aug4 r

/- Quotient (Z/5)^3 with generators e1=(0,2,4), e2=(1,0,0),
   e3=(0,1,0), e4=(0,0,1), e5=(3,0,3), encoded as 25*x+5*y+z. -/
abbrev Q := Fin 125
def gx : Vec := (vec 0 1 0 0 3)
def gy : Vec := (vec 2 0 1 0 0)
def gz : Vec := (vec 4 0 0 1 3)

def code (x y z : Nat) : Q :=
  ⟨25*(x%5)+5*(y%5)+(z%5), by
    have hx := Nat.mod_lt x (by decide : 0<5)
    have hy := Nat.mod_lt y (by decide : 0<5)
    have hz := Nat.mod_lt z (by decide : 0<5)
    omega⟩

def step (q : Q) (i : Fin 5) : Q :=
  code (q.val/25+gx i) (q.val/5%5+gy i) (q.val%5+gz i)
def prev (q : Q) (i : Fin 5) : Q :=
  code (q.val/25+5-gx i) (q.val/5%5+5-gy i) (q.val%5+5-gz i)

def ds : List Nat := [0, 1, 2, 3, 4, 1, 2, 3, 4, 5, 2, 3, 4, 5, 1, 3, 4, 5, 6, 2, 4, 5, 6, 2, 3, 1, 2, 3, 4, 5, 2, 3, 4, 5, 6, 3, 4, 5, 6, 2, 4, 5, 6, 7, 3, 5, 6, 7, 3, 4, 2, 3, 4, 5, 6, 3, 4, 5, 6, 7, 4, 5, 6, 7, 3, 5, 6, 7, 8, 4, 6, 7, 8, 4, 5, 3, 4, 5, 1, 2, 4, 5, 6, 2, 3, 5, 6, 2, 3, 4, 6, 7, 3, 4, 5, 7, 3, 4, 5, 6, 4, 5, 6, 2, 3, 5, 6, 7, 3, 4, 6, 7, 3, 4, 5, 7, 8, 4, 5, 6, 8, 4, 5, 6, 7]
def dist (q : Q) : Nat := ds.getD q.val 100

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem dist_step : ∀ (q : Q) (i : Fin 5), dist (step q i)≤dist q+1 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem dist_pred : ∀ q : Q, q≠0 →
    ∃ i : Fin 5, step (prev q i) i=q ∧ dist (prev q i)+1=dist q := by decide

theorem dist_zero : dist (0:Q)=0 := by decide

inductive Walk : Nat → Q → Prop
  | zero : Walk 0 0
  | more {k q} (w : Walk k q) (i : Fin 5) : Walk (k+1) (step q i)

theorem dist_lower {k : Nat} {q : Q} (w : Walk k q) : dist q≤k := by
  induction w with
  | zero => simp [dist_zero]
  | more w i ih => exact Nat.le_trans (dist_step _ _) (Nat.add_le_add_right ih 1)

theorem dist_upper_aux (m : Nat) : ∀ q : Q, dist q=m → Walk m q := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro q hq
    by_cases hz : q=0
    · subst q
      rw [dist_zero] at hq
      subst m
      exact Walk.zero
    · obtain ⟨i,hi,hd⟩ := dist_pred q hz
      have hlt : dist (prev q i)<m := by omega
      have hw := ih (dist (prev q i)) hlt (prev q i) rfl
      have hw' := Walk.more hw i
      rw [hi,hd,hq] at hw'
      exact hw'

theorem dist_exact (q : Q) : Walk (dist q) q ∧ ∀ k, Walk k q → dist q≤k :=
  ⟨dist_upper_aux _ q rfl,fun _ w=>dist_lower w⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem no_short_local_max :
    ∀ q : Q, (∀ i : Fin 5, dist (step q i)<dist q) → 8≤dist q := by decide

theorem local_max_exists : ∃ q : Q, dist q=8 ∧
    ∀ i : Fin 5, dist (step q i)=4 := by
  refine ⟨116,?_⟩
  decide


/- A slack of degree E in augmentation i must avoid coordinate i.
   The following complete finite checks rule out every quotient class
   supporting all the required degree-0,1,2 slacks. -/
def Slack0 (q : Q) (i : Fin 5) : Prop := step q i=0
def Slack1 (q : Q) (i : Fin 5) : Prop :=
  ∃ j : Fin 5, j≠i ∧ step (0:Q) j=step q i
def Slack2 (q : Q) (i : Fin 5) : Prop :=
  ∃ j l : Fin 5, j≠i ∧ l≠i ∧ step (step (0:Q) j) l=step q i

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem no_slack0 : ∀ q : Q, ¬(∀ i : Fin 5, Slack0 q i) := by
  unfold Slack0
  decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem no_slack1 : ∀ q : Q, ¬(∀ i : Fin 5, Slack1 q i) := by
  unfold Slack1
  decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem no_slack2 : ∀ q : Q, ¬(∀ i : Fin 5, Slack2 q i) := by
  unfold Slack2
  decide

#print axioms BoundaryHole104.persistent_nonmember
#print axioms BoundaryHole104.persistent_defect3
#print axioms BoundaryHole104.dist_step
#print axioms BoundaryHole104.dist_pred
#print axioms BoundaryHole104.dist_exact
#print axioms BoundaryHole104.no_short_local_max
#print axioms BoundaryHole104.local_max_exists
#print axioms BoundaryHole104.no_slack0
#print axioms BoundaryHole104.no_slack1
#print axioms BoundaryHole104.no_slack2
end BoundaryHole104
