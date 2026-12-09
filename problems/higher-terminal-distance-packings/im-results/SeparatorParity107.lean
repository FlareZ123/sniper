import Std

/-! Independent arithmetic and finite weighted-tree reconstruction of the
higher-terminal separator theorem. No graph-metric facts are postulated as
axioms. The graph-to-tree certificate is supplied as a hypothesis where used.
-/
namespace Separator107
universe u
variable {α : Type u}

def sm (f : α → Nat) (xs : List α) : Nat := (xs.map f).sum

@[simp] theorem sm_nil (f : α → Nat) : sm f [] = 0 := rfl
@[simp] theorem sm_cons (f : α → Nat) (x : α) (xs : List α) :
    sm f (x::xs) = f x + sm f xs := rfl

theorem sm_append (f : α → Nat) (xs ys : List α) :
    sm f (xs ++ ys) = sm f xs + sm f ys := by
  simp [sm, List.sum_append]

theorem sm_le (f g : α → Nat) (xs : List α)
    (h : ∀ x ∈ xs, f x ≤ g x) : sm f xs ≤ sm g xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [sm_cons]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem sm_add (f g : α → Nat) (xs : List α) :
    sm (fun x => f x + g x) xs = sm f xs + sm g xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sm_cons, ih]; omega

theorem sm_mul (f : α → Nat) (c : Nat) (xs : List α) :
    sm (fun x => c * f x) xs = c * sm f xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sm_cons, ih, Nat.mul_add]

theorem sm_mul_right (f : α → Nat) (c : Nat) (xs : List α) :
    sm (fun x => f x * c) xs = sm f xs * c := by
  simpa only [Nat.mul_comm] using sm_mul f c xs

theorem sm_prod_le (f g : α → Nat) (xs : List α) :
    sm (fun x => f x * g x) xs ≤ sm f xs * sm g xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [sm_cons, Nat.mul_add, Nat.add_mul]
    omega

theorem sm_member_le (f : α → Nat) (xs : List α) (x : α) (h : x ∈ xs) :
    f x ≤ sm f xs := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    simp only [List.mem_cons] at h
    simp only [sm_cons]
    rcases h with rfl | hh
    · omega
    · have h' := ih hh
      omega

def pSum (bs : List (Nat × Nat)) : Nat := sm Prod.fst bs
def eSum (bs : List (Nat × Nat)) : Nat := sm Prod.snd bs
def peSum (bs : List (Nat × Nat)) : Nat := sm (fun b => b.1*b.2) bs

theorem heavy_branch_arithmetic (p q e f w : Nat)
    (hw : 1 ≤ w) (he : w+f ≤ e) (hc : 2*(p+e) ≤ p+q+w+e+f) :
    2*(p*e+q*f)+p+q ≤ (p+q)*(w+e+f) := by
  let d := e-(w+f)
  have hd : e = w+f+d := by omega
  have hpq : p ≤ q := by omega
  have hqd : p*d ≤ q*d := Nat.mul_le_mul_right d hpq
  have hqw : q ≤ q*w := by
    have h := Nat.mul_le_mul_left q hw
    simpa using h
  rw [hd]
  simp only [Nat.mul_add, Nat.add_mul]
  omega

/-- Branch inequality in the centroid argument. Each pair is (odd mass, even
mass); w is the positive even root mass. No tree, graph or metric is assumed. -/
theorem centroid_branch (bs : List (Nat × Nat)) (w : Nat) (hw : 1 ≤ w)
    (hc : ∀ b ∈ bs, 2*(b.1+b.2) ≤ pSum bs+w+eSum bs) :
    2*peSum bs + pSum bs ≤ pSum bs*(w+eSum bs) := by
  classical
  by_cases hh : ∃ b ∈ bs, w+eSum bs ≤ 2*b.2
  · obtain ⟨b,hb,hheavy⟩ := hh
    obtain ⟨ls,rs,heq⟩ := List.eq_append_cons_of_mem hb
    have hsplit : bs = ls ++ b :: rs := heq.1
    let rest := ls ++ rs
    have hp : pSum bs = b.1+pSum rest := by
      rw [hsplit]
      simp only [pSum, sm_append, sm_cons, rest]; omega
    have he : eSum bs = b.2+eSum rest := by
      rw [hsplit]
      simp only [eSum, sm_append, sm_cons, rest]; omega
    have hpe : peSum bs = b.1*b.2+peSum rest := by
      rw [hsplit]
      simp only [peSum, sm_append, sm_cons, rest]; omega
    have hrest : peSum rest ≤ pSum rest*eSum rest := sm_prod_le Prod.fst Prod.snd rest
    have hcent := hc b hb
    rw [hp,he] at hcent
    rw [he] at hheavy
    rw [hp,he,hpe]
    have he' : w+eSum rest ≤ b.2 := by omega
    have hcent' : 2*(b.1+b.2) ≤ b.1+pSum rest+w+b.2+eSum rest := by omega
    have ha := heavy_branch_arithmetic b.1 (pSum rest) b.2 (eSum rest) w hw he' hcent'
    simp only [Nat.add_assoc] at ha ⊢
    omega
  · let E := w+eSum bs
    have hall : ∀ b ∈ bs, 2*b.2+1 ≤ E := by
      intro b hb
      have hn : ¬ E ≤ 2*b.2 := by
        intro h
        exact hh ⟨b,hb,h⟩
      omega
    have hsum : sm (fun b : Nat × Nat => b.1*(2*b.2+1)) bs ≤
        sm (fun b : Nat × Nat => b.1*E) bs :=
      sm_le _ _ _ (fun b hb => Nat.mul_le_mul_left b.1 (hall b hb))
    have hl : sm (fun b : Nat × Nat => b.1*(2*b.2+1)) bs = 2*peSum bs+pSum bs := by
      have hfun : (fun b : Nat × Nat => b.1*(2*b.2+1)) =
          (fun b : Nat × Nat => 2*(b.1*b.2)+b.1) := by
        funext b
        rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm b.1 2, Nat.mul_assoc]
      rw [hfun, sm_add, sm_mul]
      rfl
    rw [hl, sm_mul_right] at hsum
    exact hsum

#print axioms heavy_branch_arithmetic
#print axioms centroid_branch

/-! Weighted finite rooted trees, with no restriction that adjacent colors
alternate. Cost counts each color-changing edge once for each unit of
weight below it, including an optional edge from an external parent. -/
mutual
inductive WTree where
  | node (weight : Nat) (color : Bool) (children : WForest)
inductive WForest where
  | nil
  | cons (head : WTree) (tail : WForest)
end

mutual
def mass : WTree → Nat
  | .node w _ fs => w + fmass fs
def fmass : WForest → Nat
  | .nil => 0
  | .cons t ts => mass t + fmass ts
end
mutual
def pmass : WTree → Nat
  | .node w c fs => (if c then w else 0)+fpmass fs
def fpmass : WForest → Nat
  | .nil => 0
  | .cons t ts => pmass t+fpmass ts
end
mutual
def emass : WTree → Nat
  | .node w c fs => (if c then 0 else w)+femass fs
def femass : WForest → Nat
  | .nil => 0
  | .cons t ts => emass t+femass ts
end
mutual
def positive : WTree → Prop
  | .node w _ fs => 1 ≤ w ∧ fpositive fs
def fpositive : WForest → Prop
  | .nil => True
  | .cons t ts => positive t ∧ fpositive ts
end
mutual
def changeCost (parent : Bool) : WTree → Nat
  | .node w c fs => (if parent = c then 0 else w+fmass fs) + fchangeCost c fs
def fchangeCost (parent : Bool) : WForest → Nat
  | .nil => 0
  | .cons t ts => changeCost parent t + fchangeCost parent ts
end

def branchPairs : WForest → List (Nat × Nat)
  | .nil => []
  | .cons t ts => (pmass t,emass t)::branchPairs ts

def fpe : WForest → Nat
  | .nil => 0
  | .cons t ts => pmass t*emass t+fpe ts

mutual
theorem mass_sum (t : WTree) : mass t=pmass t+emass t := by
  cases t with
  | node w c fs =>
    have h := fmass_sum fs
    cases c <;> simp [mass, pmass, emass, h] <;> omega
 theorem fmass_sum (fs : WForest) : fmass fs=fpmass fs+femass fs := by
  cases fs with
  | nil => rfl
  | cons t ts =>
    simp [fmass,fpmass,femass,mass_sum t,fmass_sum ts]
    omega
end

theorem branch_sums (fs : WForest) :
    pSum (branchPairs fs)=fpmass fs ∧ eSum (branchPairs fs)=femass fs ∧
    peSum (branchPairs fs)=fpe fs := by
  induction fs using WForest.rec (motive_1 := fun _ => True) with
  | node => trivial
  | nil => exact ⟨rfl,rfl,rfl⟩
  | cons t ts _ ih =>
    rcases ih with ⟨hp,he,hpe⟩
    exact ⟨by simpa only [branchPairs,pSum,sm_cons,fpmass] using congrArg (pmass t + ·) hp,
      by simpa only [branchPairs,eSum,sm_cons,femass] using congrArg (emass t + ·) he,
      by simpa only [branchPairs,peSum,sm_cons,fpe] using congrArg (pmass t*emass t + ·) hpe⟩

theorem fpe_le (fs : WForest) : fpe fs ≤ fpmass fs*femass fs := by
  have ⟨hp,he,hpe⟩ := branch_sums fs
  have h := sm_prod_le Prod.fst Prod.snd (branchPairs fs)
  change peSum (branchPairs fs) ≤ pSum (branchPairs fs)*eSum (branchPairs fs) at h
  rw [hp,he,hpe] at h
  exact h

mutual
 theorem change_bound (t : WTree) (parent : Bool) (ht : positive t) :
    changeCost parent t ≤ 2*(pmass t*emass t)+(if parent then emass t else pmass t) := by
  cases t with
  | node w c fs =>
    obtain ⟨hw,hf⟩ := ht
    have hb := fchange_bound fs c hf
    have hp := fpe_le fs
    have hm := fmass_sum fs
    have hwe := Nat.mul_le_mul_right (femass fs) hw
    have hwp := Nat.mul_le_mul_left (fpmass fs) hw
    cases parent <;> cases c <;>
      simp only [changeCost,pmass,emass,Bool.false_eq_true,Bool.true_eq_false,
        ite_false,ite_true,Nat.zero_add,hm,Nat.mul_add,Nat.add_mul] at hb ⊢ <;>
      simp only [Nat.one_mul,Nat.mul_one] at hwe hwp <;> omega
 theorem fchange_bound (fs : WForest) (parent : Bool) (hf : fpositive fs) :
    fchangeCost parent fs ≤ 2*fpe fs+(if parent then femass fs else fpmass fs) := by
  cases fs with
  | nil => cases parent <;> decide
  | cons t ts =>
    obtain ⟨ht,hs⟩ := hf
    have h1 := change_bound t parent ht
    have h2 := fchange_bound ts parent hs
    cases parent <;> simp [fchangeCost,fpe,femass,fpmass] at * <;> omega
end

/-- The actual weighted centroid parity lemma, for any finite rooted colored
tree. The branch condition says each root branch has at most half the total
mass. The root is even. The cost equals the weighted path color-change sum.
This formulation does not require contracting monochromatic subtrees. -/
theorem weighted_centroid_parity (w : Nat) (fs : WForest)
    (hw : 1 ≤ w) (hf : fpositive fs)
    (hc : ∀ b ∈ branchPairs fs, 2*(b.1+b.2) ≤ mass (.node w false fs)) :
    changeCost false (.node w false fs) ≤ pmass (.node w false fs)*emass (.node w false fs) := by
  have hs := branch_sums fs
  have hm := fmass_sum fs
  have hb : ∀ b ∈ branchPairs fs, 2*(b.1+b.2) ≤
      pSum (branchPairs fs)+w+eSum (branchPairs fs) := by
    intro b hb
    have h := hc b hb
    simp only [mass,hm] at h
    rw [hs.1,hs.2.1]
    omega
  have hcent := centroid_branch (branchPairs fs) w hw hb
  rw [hs.1,hs.2.1,hs.2.2] at hcent
  have hcost := fchange_bound fs false hf
  simp [changeCost,pmass,emass] at hcost ⊢
  omega

#print axioms mass_sum
#print axioms change_bound
#print axioms weighted_centroid_parity
end Separator107
