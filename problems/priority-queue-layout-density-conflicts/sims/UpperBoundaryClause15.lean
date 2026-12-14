import Std
namespace UpperBoundaryClause15

inductive V (k : Nat) where
  | a : Fin k → V k
  | l : Fin k → V k
  | x : Fin k → V k
  | y : Fin k → V k
  | r : Fin (k+2) → V k
  | w : Fin k → V k
  | z : Fin k → V k
  deriving DecidableEq

def anchor {k : Nat} : V k → Int
  | .a i => 3*((k : Int)-(i.val : Int))
  | .l i => 3*((k : Int)-(i.val : Int))+1
  | .x i => 3*((k : Int)-(i.val : Int))+2
  | .y i => 3*(k : Int)+4+4*(i.val : Int)
  | .r i => if i.val=0 then 3*(k : Int)+3 else 3*(k : Int)+1+4*(i.val : Int)
  | .w i => 3*(k : Int)+6+4*(i.val : Int)
  | .z i => 3*(k : Int)+7+4*(i.val : Int)

def height {k : Nat} : V k → Int
  | .a i => (i.val : Int)
  | .l i => (k : Int)+(i.val : Int)
  | .x i => 6*(k : Int)+2*(i.val : Int)+2
  | .y i => 2*(k : Int)+(i.val : Int)
  | .r i => 4*(k : Int)+(i.val : Int)
  | .w i => 3*(k : Int)+(i.val : Int)
  | .z i => 6*(k : Int)+2*(i.val : Int)+3

def reach {k : Nat} : V k → Int
  | .a i => anchor (.x i)
  | .l i => anchor (.l i)
  | .x i => anchor (.z i)
  | .y i => anchor (.w i)
  | .r i => if i.val < k+1 then 3*(k : Int)+1+4*((i.val : Int)+1) else anchor (.r i)
  | .w i => anchor (.z i)
  | .z i => anchor (.z i)

def edge {k : Nat} (u v : V k) : Prop :=
  anchor u < anchor v ∧ anchor v ≤ reach u ∧ height u < height v

def intended {k : Nat} : V k → V k → Prop
  | .a i, .l j => i.val=j.val
  | .a i, .x j => i.val=j.val
  | .x i, .z j => i.val=j.val
  | .y i, .r j => i.val+1=j.val
  | .y i, .w j => i.val=j.val
  | .r i, .r j => i.val+1=j.val
  | .r i, .z j => i.val=j.val+1
  | .w i, .z j => i.val=j.val
  | _, _ => False

set_option maxHeartbeats 0 in
 theorem exact_edges {k : Nat} (u v : V k) : edge u v ↔ intended u v := by
  cases u <;> cases v <;> rename_i i j <;> have hi := i.isLt <;> have hj := j.isLt <;> simp only [edge, intended, anchor, height, reach] <;> (repeat' split) <;> constructor <;> intro hh <;> first | contradiction | omega

def wireLegal (l r a x z w y : Nat) : Prop :=
  l≤1 ∧ r≤2 ∧ a≤1 ∧ (x=1 ∨ x=2) ∧ (z=1 ∨ z=2) ∧
  (w=1 ∨ w=2) ∧ (y=1 ∨ y=2) ∧
  a≠l ∧ a≠x ∧ x≠z ∧ z≠w ∧ w≠y ∧ r≠y ∧ r≠z

theorem exact_wire (l r : Nat) (hl : l≤1) (hr : r≤2) :
  (∃ a x z w y, wireLegal l r a x z w y) ↔ l=1 ∨ r≠1 := by
  constructor
  · rintro ⟨a,x,z,w,y,h⟩
    unfold wireLegal at h
    omega
  · intro h
    by_cases h0 : l=0
    · refine ⟨1,2,1,2,1,?_⟩
      unfold wireLegal
      omega
    · by_cases h1 : r=1
      · refine ⟨0,1,2,1,2,?_⟩
        unfold wireLegal
        omega
      · refine ⟨0,2,1,2,1,?_⟩
        unfold wireLegal
        omega

def pathOK (k : Nat) (b : Nat → Bool) (c : Nat → Nat) : Prop :=
  c 0 = 0 ∧ c (k+1) = 2*(1-((k+1)%2)) ∧
  (∀ j, j≤k+1 → c j≤2) ∧
  (∀ j, 1≤j → j≤k → b j=false → c j≠1) ∧
  (∀ j, j<k+1 → c j≠c (j+1))

theorem forced_parity (k : Nat) (c : Nat → Nat) (h0 : c 0=0)
    (hp : ∀ j, j≤k+1 → c j=0 ∨ c j=2)
    (he : ∀ j, j<k+1 → c j≠c (j+1)) :
    ∀ j, j≤k+1 → c j=2*(j%2) := by
  intro j
  induction j with
  | zero => intro _; simpa using h0
  | succ j ih =>
    intro hj
    have H := ih (by omega)
    have P := hp (j+1) (by omega)
    have E := he j (by omega)
    change c (j+1)=2*((j+1)%2)
    omega

theorem exact_clause (k : Nat) (b : Nat → Bool) :
    (∃ c, pathOK k b c) ↔ ∃ i, 1≤i ∧ i≤k ∧ b i=true := by
  constructor
  · rintro ⟨c,h0,hend,hpal,hrestr,hedge⟩
    by_cases h : ∃ i, 1≤i ∧ i≤k ∧ b i=true
    · exact h
    · exfalso
      have hp : ∀ j, j≤k+1 → c j=0 ∨ c j=2 := by
        intro j hj
        by_cases hz : j=0
        · subst j; exact Or.inl h0
        · by_cases hm : j=k+1
          · subst j; omega
          · have hb : b j=false := by
              cases H : b j with
              | false => rfl
              | true => exact False.elim (h ⟨j,by omega,by omega,H⟩)
            have H := hrestr j (by omega) (by omega) hb
            have P := hpal j hj
            omega
      have H := forced_parity k c h0 hp hedge (k+1) (by omega)
      omega
  · rintro ⟨i,hi,hik,hb⟩
    let c : Nat → Nat := fun j => if j<i then 2*(j%2) else if j=i then 1 else 2*(1-j%2)
    refine ⟨c, ?_, ?_, ?_, ?_, ?_⟩
    · simp [c, show 0<i by omega]
    · simp [c, show ¬k+1<i by omega, show k+1≠i by omega]
    · intro j _
      simp only [c]
      (repeat' split) <;> omega
    · intro j _ _ hfalse
      have H : j≠i := by intro e; subst j; simp [hb] at hfalse
      simp only [c]
      (repeat' split) <;> first | contradiction | omega
    · intro j _
      simp only [c]
      (repeat' split) <;> first | contradiction | omega

#print axioms exact_edges
#print axioms exact_wire
#print axioms forced_parity
#print axioms exact_clause
end UpperBoundaryClause15

namespace UpperIdealIndispensable15
inductive V (k : Nat) where
  | a : Fin k → V k
  | l : Fin k → V k
  | x : Fin k → V k
  | y : Fin k → V k
  | r : Fin k → V k
  deriving DecidableEq

def anchor {k : Nat} : V k → Int
  | .a i => 3*((k : Int)-1-(i.val : Int))
  | .l i => 3*((k : Int)-1-(i.val : Int))+1
  | .x i => 3*((k : Int)-1-(i.val : Int))+2
  | .y i => 3*(k : Int)+2*(i.val : Int)
  | .r i => 3*(k : Int)+2*(i.val : Int)+1

def height {k : Nat} : V k → Int
  | .a i => 4*(i.val : Int)+1
  | .l i => 4*(k : Int)+2*(i.val : Int)+1
  | .x i => 4*(i.val : Int)+2
  | .y i => 4*(i.val : Int)+3
  | .r i => 4*(k : Int)+2*(i.val : Int)+2

def reach {k : Nat} : V k → Int
  | .a i => anchor (.x i)
  | .l i => anchor (.l i)
  | .x i => anchor (.y i)
  | .y i => anchor (.r i)
  | .r i => anchor (.r i)

def edge {k : Nat} (u v : V k) : Prop :=
  anchor u < anchor v ∧ anchor v ≤ reach u ∧ height u < height v

def intended {k : Nat} : V k → V k → Prop
  | .a i, .l j => i.val=j.val
  | .a i, .x j => i.val=j.val
  | .x i, .y j => i.val=j.val
  | .x i, .l j => j.val<i.val
  | .x i, .r j => j.val<i.val
  | .y i, .r j => i.val=j.val
  | _, _ => False

set_option maxHeartbeats 0 in
 theorem exact_edges {k : Nat} (u v : V k) : edge u v ↔ intended u v := by
  cases u <;> cases v <;> rename_i i j <;> have hi := i.isLt <;> have hj := j.isLt <;> simp only [edge, intended, anchor, height, reach] <;> constructor <;> intro hh <;> first | contradiction | omega

def isP {k : Nat} : V k → Prop
  | .l _ | .r _ => True
  | _ => False

theorem upper_ideal {k : Nat} (u v : V k) (hu : ¬isP u) (hv : isP v) : height u < height v := by
  cases u <;> cases v <;> rename_i i j <;> have hi := i.isLt <;> have hj := j.isLt <;> simp only [isP] at hu hv <;> simp only [height] <;> first | contradiction | omega

theorem independent {k : Nat} (u v : V k) (hu : isP u) (hv : isP v) : ¬edge u v := by
  rw [exact_edges]
  cases u <;> cases v <;> simp_all [isP,intended]

def flip {k : Nat} (t : Option (Fin k)) (i : Fin k) : Nat := if t=some i then 1 else 0

def col {k : Nat} (t : Option (Fin k)) : V k → Nat
  | .a i => 1-flip t i
  | .l i => flip t i
  | .x i => 2-flip t i
  | .y i => 1+flip t i
  | .r i => flip t i

theorem flip_range {k : Nat} (t : Option (Fin k)) (i : Fin k) : flip t i≤1 := by
  unfold flip; split <;> omega

theorem flip_unique {k : Nat} (t : Option (Fin k)) (i j : Fin k) (h : i.val ≠ j.val) : ¬ (flip t i=1 ∧ flip t j=1) := by
  unfold flip
  intro hpair
  by_cases hi : t=some i
  · by_cases hj : t=some j
    · have eq : i=j := Option.some.inj (hi.symm.trans hj)
      exact h (congrArg Fin.val eq)
    · simp [hj] at hpair
  · simp [hi] at hpair

set_option maxHeartbeats 0 in
 theorem witness_proper {k : Nat} (t : Option (Fin k)) (u v : V k) (he : edge u v) : col t u ≠ col t v := by
  rw [exact_edges] at he
  cases u <;> cases v <;> rename_i i j <;> simp only [intended] at he <;> try contradiction
  all_goals
    have hi := flip_range t i
    have hj := flip_range t j
    by_cases h : i.val=j.val
    · have eq : i=j := Fin.ext h
      subst j
      simp only [col]
      omega
    · have H := flip_unique t i j h
      simp only [col]
      omega

theorem baseline_wire (l a x y r : Nat) (hl : l=0) (ha : a≤1)
    (hx : x=1∨x=2) (hy : y=1∨y=2)
    (e1 : a≠l) (e2 : a≠x) (e3 : x≠y) (e4 : y≠r) : r≠1 := by omega

#print axioms exact_edges
#print axioms upper_ideal
#print axioms independent
#print axioms witness_proper
#print axioms baseline_wire
end UpperIdealIndispensable15
