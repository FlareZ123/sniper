import GapUpper121

namespace TreeRank121
open PathGap121 PathWeakCapacity42 GapUpper121

/-- Preorder rank of the vertex at the given inorder position. -/
def treeRank : Tree → Nat → Nat
  | .empty, _ => 0
  | .node l s, i => if i<size l then 1+treeRank l i
                    else if i=size l then 0
                    else 1+size l+treeRank s (i-size l-1)

theorem treeRank_lt_size (t : Tree) (i : Nat) (hi : i<size t) : treeRank t i<size t := by
  induction t generalizing i with
  | empty => simp [size] at hi
  | node l s il is =>
    by_cases hl : i<size l
    · have H := il i hl
      simp [treeRank,hl,size]
      omega
    · by_cases he : i=size l
      · simp [treeRank,he,size]
      · have H := is (i-size l-1) (by simp [size] at hi; omega)
        simp [treeRank,hl,he,size]
        omega

theorem treeRank_inj (t : Tree) (i j : Nat) (hi : i<size t) (hj : j<size t)
    (he : treeRank t i=treeRank t j) : i=j := by
  induction t generalizing i j with
  | empty => simp [size] at hi
  | node l s il is =>
    by_cases hil : i<size l <;> by_cases hjl : j<size l
    · simp [treeRank,hil,hjl] at he
      exact il i j hil hjl he
    · have H := treeRank_lt_size l i hil
      by_cases hje : j=size l
      · simp [treeRank,hil,hje] at he
      · simp [treeRank,hil,hjl,hje] at he; omega
    · have H := treeRank_lt_size l j hjl
      by_cases hie : i=size l
      · simp [treeRank,hjl,hie] at he; omega
      · simp [treeRank,hil,hjl,hie] at he; omega
    · by_cases hie : i=size l <;> by_cases hje : j=size l
      · omega
      · simp [treeRank,hjl,hie,hje] at he; omega
      · simp [treeRank,hil,hie,hje] at he
      · simp [treeRank,hil,hjl,hie,hje] at he
        have H := is (i-size l-1) (j-size l-1)
          (by simp [size] at hi; omega) (by simp [size] at hj; omega) he
        omega

/-- List of in-radius ancestors, labelled by their literal path positions. -/
def ancList (r lo : Nat) : Tree → Nat → List Nat
  | .empty, _ => []
  | .node l s, i =>
    (if i≤size l+r ∧ size l≤i+r then [lo+size l] else []) ++
      (if i<size l then ancList r lo l i
       else if i=size l then []
       else ancList r (lo+size l+1) s (i-size l-1))

theorem ancList_length (r lo : Nat) (t : Tree) (i : Nat) :
    (ancList r lo t i).length=ancCount r t i := by
  induction t generalizing lo i with
  | empty => rfl
  | node l s il is =>
    simp only [ancList,ancCount,List.length_append,near]
    by_cases hd : i≤size l+r ∧ size l≤i+r <;>
      by_cases hl : i<size l <;> by_cases he : i=size l <;>
      simp [hd,hl,he,il,is]

def RankAgrees (rank : Nat→Nat) (lo base : Nat) (t : Tree) : Prop :=
  ∀ i, i<size t → rank (lo+i)=base+treeRank t i

/-- Every weak endpoint of a literal subinterval ordered by a preorder
    tree rank is one of its in-radius ancestors. -/
theorem ancestor_upper (rank : Nat→Nat) (r lo base : Nat) (t : Tree)
    (ha : RankAgrees rank lo base t) (i j : Nat) (hi : i<size t) (hj : j<size t)
    (hw : Reach rank r (lo+i) (lo+j)) : lo+j∈ancList r lo t i := by
  induction t generalizing lo base i j with
  | empty => simp [size] at hi
  | node l s il is =>
    have hs : size (.node l s)=size l+size s+1 := rfl
    have hlroot : rank (lo+size l)=base := by
      rw [ha (size l) (by omega)]
      simp [treeRank]
    have hnroot : j≠size l → base<rank (lo+j) := by
      intro hne
      rw [ha j hj]
      by_cases hlt : j<size l
      · simp [treeRank,hlt]; omega
      · simp [treeRank,hlt,hne]; omega
    by_cases he : j=size l
    · subst j
      have hd : i≤size l+r ∧ size l≤i+r := by have H := hw.1; omega
      simp [ancList,hd]
    · have hnotbetween : ¬(min i j≤size l ∧ size l≤max i j) := by
        intro H
        have H' := hw.2 (lo+size l) (by omega) (by omega)
        have H'' := hnroot he
        omega
      by_cases hil : i<size l
      · have hjl : j<size l := by omega
        have ha' : RankAgrees rank lo (base+1) l := by
          intro k hk
          rw [ha k (by omega)]
          simp [treeRank,hk]
          omega
        have H := il lo (base+1) ha' i j hil hjl hw
        simp [ancList,hil,H]
      · have hir : size l<i := by omega
        have hjr : size l<j := by omega
        have hi' : i-size l-1<size s := by omega
        have hj' : j-size l-1<size s := by omega
        let lo' := lo+size l+1
        let i' := i-size l-1
        let j' := j-size l-1
        have ei : lo'+i'=lo+i := by dsimp [lo',i']; omega
        have ej : lo'+j'=lo+j := by dsimp [lo',j']; omega
        have ha' : RankAgrees rank lo' (base+1+size l) s := by
          intro k hk
          have e : lo'+k=lo+(size l+1+k) := by dsimp [lo']; omega
          rw [e,ha (size l+1+k) (by omega)]
          simp only [treeRank,ite_eq_right (by omega : ¬size l+1+k<size l),
            ite_eq_right (by omega : ¬size l+1+k=size l),show size l+1+k-size l-1=k by omega]
          omega
        have H := is lo' (base+1+size l) ha' i' j' hi' hj' (by rwa [ei,ej])
        simp only [ancList,ite_eq_right hil,ite_eq_right (by omega : ¬i=size l),List.mem_append]
        right
        simpa [lo',i',j',ej] using H

end TreeRank121
