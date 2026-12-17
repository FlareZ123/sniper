import PathGap121

namespace GapUpper121
open PathGap121 PathWeakCapacity42

/-- Existence of a first crossing in a finite prefix. -/
theorem prefix_cross (F : Nat→Nat) (N M : Nat) (h0 : F 0<M) (hN : M≤F N) :
    ∃ k, k<N ∧ F k<M ∧ M≤F (k+1) := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases H : M≤F N
    · obtain ⟨k,hk,h₁,h₂⟩ := ih H
      exact ⟨k,by omega,h₁,h₂⟩
    · exact ⟨N,by omega,by omega,hN⟩

/-- Weighted-median split for p shallow initial positions (weights 2),
    followed by N-p ordinary positions (weights 1). -/
theorem weighted_cut (N p M : Nat) (hn : 0<N) (hm : 0<M)
    (hp : p≤N) (ht : N+p<2*M) :
    ∃ k, k<N ∧ k+min p k<M ∧ (N-k-1)+(p-k-1)<M := by
  by_cases hsmall : N+p<M
  · exact ⟨0,hn,by simp; omega,by omega⟩
  · let F := fun j : Nat => j+min p j
    have H₀ : F 0<M := by simp [F]; omega
    have Hₙ : M≤F N := by simp [F,Nat.min_eq_left hp]; omega
    obtain ⟨k,hk,h₁,h₂⟩ := prefix_cross F N M H₀ Hₙ
    refine ⟨k,hk,h₁,?_⟩
    dsimp [F] at h₂
    by_cases hp' : p≤k+1
    · rw [Nat.min_eq_left hp'] at h₂
      omega
    · rw [Nat.min_eq_right (by omega)] at h₂
      omega

/-- Sufficiency of the shallow-prefix capacity inequality. -/
theorem capped_tree_exists (h N p : Nat) (hp : p≤N) (hc : N+p+1≤2^h) :
    ∃ t : Tree, size t=N ∧ height t≤h ∧ ∀ i, i<p → depthAt t i<h := by
  induction h generalizing N p with
  | zero =>
    have he : N=0 := by simp at hc; omega
    subst N
    exact ⟨.empty,rfl,by simp [height],by omega⟩
  | succ h ih =>
    by_cases hz : N=0
    · subst N
      exact ⟨.empty,rfl,by simp [height],by omega⟩
    · have hM := one_le_pow_two h
      rw [Nat.pow_succ] at hc
      obtain ⟨k,hk,hkl,hkr⟩ := weighted_cut N p (2^h) (by omega) (by omega) hp (by omega)
      obtain ⟨l,hl,hlh,hlp⟩ := ih k (min p k) (Nat.min_le_right _ _) (by omega)
      obtain ⟨s,hs,hsh,hsp⟩ := ih (N-k-1) (p-k-1) (by omega) (by omega)
      refine ⟨.node l s,by simp [size,hl,hs]; omega,?_,?_⟩
      · simp only [height]
        have H : max (height l) (height s)≤h := Nat.max_le.mpr ⟨hlh,hsh⟩
        omega
      · intro i hi
        by_cases hil : i<k
        · have hm : i<min p k := by omega
          have H := hlp i hm
          simp [depthAt,hl,hil]
          omega
        · by_cases hie : i=k
          · have hh : 0<h := by
              by_cases hh' : h=0
              · subst h
                simp at hc
                omega
              · omega
            simp [depthAt,hl,hie]
            omega
          · have H := hsp (i-k-1) (by omega)
            simp [depthAt,hl,hil,hie]
            omega

theorem capped_suffix_tree_exists (h N p : Nat) (hp : p≤N) (hc : N+p+1≤2^h) :
    ∃ t : Tree, size t=N ∧ height t≤h ∧
      ∀ i, N-p≤i → i<N → depthAt t i<h := by
  obtain ⟨t,ht,hh,hd⟩ := capped_tree_exists h N p hp hc
  refine ⟨mirror t,by rw [mirror_size,ht],by rw [mirror_height]; exact hh,?_⟩
  intro i hi₁ hi₂
  rw [mirror_depth t i (by omega)]
  exact hd _ (by omega)

theorem depth_positive (t : Tree) (i : Nat) (hi : i<size t) : 1≤depthAt t i := by
  cases t with
  | empty => simp [size] at hi
  | node l s =>
    simp only [depthAt]
    split
    · omega
    · split <;> omega

theorem depth_le_height (t : Tree) (i : Nat) (hi : i<size t) : depthAt t i≤height t := by
  induction t generalizing i with
  | empty => simp [size] at hi
  | node l s il is =>
    simp only [depthAt,height]
    by_cases hl : i<size l
    · rw [ite_eq_left hl]
      have H := il i hl
      have H' := Nat.le_max_left (height l) (height s)
      omega
    · rw [ite_eq_right hl]
      by_cases he : i=size l
      · rw [ite_eq_left he]
        omega
      · rw [ite_eq_right he]
        have H := is (i-size l-1) (by simp [size] at hi; omega)
        have H' := Nat.le_max_right (height l) (height s)
        omega

/-- Count a vertex iff its distance from i is <=r. -/
def near (r i j : Nat) : Nat := if i≤j+r ∧ j≤i+r then 1 else 0

theorem near_le_one (r i j : Nat) : near r i j≤1 := by
  simp only [near]
  split <;> omega

def ancCount (r : Nat) : Tree→Nat→Nat
  | .empty, _ => 0
  | .node l s, i => near r i (size l) +
      if i<size l then ancCount r l i
      else if i=size l then 0
      else ancCount r s (i-size l-1)

theorem ancCount_le_depth (r : Nat) (t : Tree) (i : Nat) (hi : i<size t) :
    ancCount r t i≤depthAt t i := by
  induction t generalizing i with
  | empty => exact Nat.le_refl _
  | node l s il is =>
    have hn := near_le_one r i (size l)
    simp only [ancCount,depthAt]
    by_cases hl : i<size l
    · rw [ite_eq_left hl,ite_eq_left hl]
      have H := il i hl
      omega
    · rw [ite_eq_right hl,ite_eq_right hl]
      by_cases he : i=size l
      · rw [ite_eq_left he,ite_eq_left he]
        omega
      · rw [ite_eq_right he,ite_eq_right he]
        have H := is (i-size l-1) (by simp [size] at hi; omega)
        omega

def leftCost (r i : Nat) : Nat := if i+1≤r then 1 else 0
def rightCost (r d i : Nat) : Nat := if d≤i+1+r then 1 else 0

def gapCost (r d : Nat) (t : Tree) (i : Nat) : Nat :=
  ancCount r t i + leftCost r i + rightCost r d i

theorem gapCost_le_depth_add_two (r d : Nat) (t : Tree) (i : Nat) (hi : i<size t) :
    gapCost r d t i≤depthAt t i+2 := by
  have H := ancCount_le_depth r t i hi
  unfold gapCost leftCost rightCost
  split <;> split <;> omega

theorem gapCost_left (r a b : Nat) (l s : Tree) (hl : size l=a-1) (ha : 0<a)
    (i : Nat) (hi : i<size l) :
    gapCost r (a+b) (.node l s) i=gapCost r a l i+rightCost r (a+b) i := by
  have H : near r i (size l)=rightCost r a i := by
    simp only [near,rightCost]
    by_cases h : a≤i+1+r
    · rw [ite_eq_left h,ite_eq_left (by omega : i≤size l+r ∧ size l≤i+r)]
    · rw [ite_eq_right h,ite_eq_right (by omega : ¬(i≤size l+r ∧ size l≤i+r))]
  simp only [gapCost,ancCount,ite_eq_left hi,H]
  omega

theorem gapCost_right (r a b : Nat) (l s : Tree) (hl : size l=a-1) (ha : 0<a)
    (i : Nat) (_hi : i<size s) :
    gapCost r (a+b) (.node l s) (a+i)=gapCost r b s i+leftCost r (a+i) := by
  have H : near r (a+i) (size l)=leftCost r i := by
    simp only [near,leftCost]
    by_cases h : i+1≤r
    · rw [ite_eq_left h,ite_eq_left (by omega : a+i≤size l+r ∧ size l≤a+i+r)]
    · rw [ite_eq_right h,ite_eq_right (by omega : ¬(a+i≤size l+r ∧ size l≤a+i+r))]
  have hr : rightCost r (a+b) (a+i)=rightCost r b i := by
    simp only [rightCost]
    by_cases h : b≤i+1+r
    · rw [ite_eq_left h,ite_eq_left (by omega : a+b≤a+i+1+r)]
    · rw [ite_eq_right h,ite_eq_right (by omega : ¬a+b≤a+i+1+r)]
  simp only [gapCost,ancCount,ite_eq_right (by omega : ¬a+i<size l),
    ite_eq_right (by omega : ¬a+i=size l),show a+i-size l-1=i by omega,H,hr]
  omega

theorem gapCost_root (r d : Nat) (l s : Tree) : gapCost r d (.node l s) (size l)≤3 := by
  simp only [gapCost,ancCount,near,leftCost,rightCost]
  simp
  split <;> split <;> omega

/-- An early-ended gap tree with every interior cost <=q. -/
def GapGood (r q d : Nat) (t : Tree) : Prop :=
  size t=d-1 ∧ ∀ i, i<size t → gapCost r d t i≤q

/-- Every gap of length at most m can be built with depth <=h. -/
theorem short_gap_tree (r h d : Nat) (hd : 0<d) (hm : d≤2^h) :
    ∃ t, GapGood r (h+2) d t := by
  obtain ⟨t,ht,hh,_⟩ := capped_tree_exists h (d-1) 0 (by omega) (by omega)
  exact ⟨t,ht,by
    intro i hi
    have H := gapCost_le_depth_add_two r d t i hi
    have H' := depth_le_height t i hi
    omega⟩

/-- Concatenate two feasible long gaps with an earlier split. -/
theorem long_gap_join (r q a b : Nat) (hq : 3≤q) (ha : 0<a) (hb : 0<b)
    (hra : r≤a) (hrb : r≤b) (l s : Tree)
    (hl : GapGood r q a l) (hs : GapGood r q b s) : GapGood r q (a+b) (.node l s) := by
  refine ⟨by simp [size,hl.1,hs.1]; omega,?_⟩
  intro i hi
  by_cases hil : i<size l
  · rw [gapCost_left r a b l s hl.1 ha i hil]
    have H := hl.2 i hil
    have hzero : rightCost r (a+b) i=0 := by simp [rightCost,show ¬a+b≤i+1+r by have h := hl.1; omega]
    omega
  · by_cases he : i=size l
    · rw [he]
      exact Nat.le_trans (gapCost_root r (a+b) l s) hq
    · let j := i-a
      have hla := hl.1
      have hsa := hs.1
      have hj : j<size s := by simp [size] at hi; dsimp [j]; omega
      have e : i=a+j := by dsimp [j]; omega
      rw [e,gapCost_right r a b l s hl.1 ha j hj]
      have H := hs.2 j hj
      have hz : leftCost r (a+j)=0 := by simp [leftCost,show ¬a+j+1≤r by omega]
      omega

/-- Balanced two-child gap in the only nontrivial range (m,2m].
    The dyadic case requires even length; off-dyadic, every length works. -/
theorem medium_gap_tree (r h d : Nat) (hh : 1≤h) (hr : r≤2^h)
    (hd₁ : 2^h<d) (hd₂ : d≤2*2^h) (hpar : r<2^h ∨ d%2=0) :
    ∃ t, GapGood r (h+2) d t := by
  let a := d/2
  let b := d-a
  have ha : 0<a := by have H := one_le_pow_two h; dsimp [a]; omega
  have hb : 0<b := by dsimp [b,a]; omega
  have hab : a≤b ∧ b≤a+1 := by dsimp [b,a]; omega
  have ham : a≤2^h := by dsimp [a]; omega
  have hbm : b≤2^h := by dsimp [b,a]; omega
  have hd : a+b=d := by dsimp [a,b]; omega
  let p := r-b
  let p' := r-a
  have hp : p≤a-1 := by dsimp [p]; omega
  have hp' : p'≤b-1 := by dsimp [p']; omega
  have hcap : a+p≤2^h := by dsimp [p]; omega
  have hcap' : b+p'≤2^h := by
    dsimp [p']
    rcases hpar with hlt | he
    · omega
    · have hbal : a=b := by dsimp [a,b]; omega
      omega
  obtain ⟨l,hl,hlh,hlp⟩ := capped_suffix_tree_exists h (a-1) p hp (by omega)
  obtain ⟨s,hs,hsh,hsp⟩ := capped_tree_exists h (b-1) p' hp' (by omega)
  refine ⟨.node l s,⟨by simp [size,hl,hs]; omega,?_⟩⟩
  intro i hi
  by_cases hil : i<size l
  · rw [← hd,gapCost_left r a b l s hl ha i hil]
    have H := gapCost_le_depth_add_two r a l i hil
    have H' := depth_le_height l i hil
    by_cases hf : a+b≤i+1+r
    · have hdsh := hlp i (by dsimp [p]; omega) (by omega)
      simp only [rightCost,ite_eq_left hf]
      omega
    · simp only [rightCost,ite_eq_right hf]
      omega
  · by_cases he : i=size l
    · rw [he]
      have H := gapCost_root r d l s
      omega
    · let j := i-a
      have hj : j<size s := by simp [size] at hi; dsimp [j]; omega
      have e : i=a+j := by dsimp [j]; omega
      rw [e,← hd,gapCost_right r a b l s hl ha j hj]
      have H := gapCost_le_depth_add_two r b s j hj
      have H' := depth_le_height s j hj
      by_cases hf : a+j+1≤r
      · have hdsh := hsp j (by dsimp [p']; omega)
        simp only [leftCost,ite_eq_left hf]
        omega
      · simp only [leftCost,ite_eq_right hf]
        omega

/-- Constructive gap theorem: for r<=m, all short gaps; all long gaps off
    the dyadic boundary; and all even long gaps on the dyadic boundary. -/
theorem gap_good_exists (r h d : Nat) (hh : 1≤h) (hr : r≤2^h) (hd : 0<d)
    (hclass : d≤2^h ∨ r<2^h ∨ d%2=0) : ∃ t, GapGood r (h+2) d t := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    by_cases hshort : d≤2^h
    · exact short_gap_tree r h d hd hshort
    · have hpar : r<2^h ∨ d%2=0 := by omega
      by_cases hmedium : d≤2*2^h
      · exact medium_gap_tree r h d hh hr (by omega) hmedium hpar
      · have hpow : 2≤2^h ∧ 2^h%2=0 := by
          obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hh
          rw [show 1+k=k+1 by omega,Nat.pow_succ]
          have H := one_le_pow_two k
          omega
        obtain ⟨l,hl⟩ := ih (2^h) (by omega) (by omega) (Or.inl (by omega))
        have hclass' : d-2^h≤2^h ∨ r<2^h ∨ (d-2^h)%2=0 := by omega
        obtain ⟨s,hs⟩ := ih (d-2^h) (by omega) (by omega) hclass'
        have H := long_gap_join r (h+2) (2^h) (d-2^h) (by omega) (by omega) (by omega) hr (by omega) l s hl hs
        have e : 2^h+(d-2^h)=d := by omega
        rw [e] at H
        exact ⟨.node l s,H⟩

#print axioms capped_tree_exists
#print axioms gap_good_exists
end GapUpper121
