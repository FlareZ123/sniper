import Std

namespace TameReduction44

/-- Factorizations are literal finite coordinate vectors, not just lengths. -/
abbrev Vec (k : Nat) := Fin k → Nat

def sumV : {k : Nat} → Vec k → Nat
  | 0, _ => 0
  | _+1, f => f 0 + sumV (fun i => f i.succ)

def vadd {k : Nat} (u v : Vec k) : Vec k := fun i => u i + v i
def vsub {k : Nat} (u v : Vec k) : Vec k := fun i => u i - v i
def unit {k : Nat} (j : Fin k) : Vec k := fun i => if i=j then 1 else 0
def len {k : Nat} (u : Vec k) := sumV u
def value {k : Nat} (g u : Vec k) := sumV (fun i => g i * u i)
def dist {k : Nat} (u v : Vec k) := max (len (vsub u v)) (len (vsub v u))

theorem sumV_add {k : Nat} (u v : Vec k) : sumV (vadd u v) = sumV u + sumV v := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change u 0+v 0+sumV (vadd (fun i : Fin k => u i.succ) (fun i : Fin k => v i.succ)) = _
    rw [ih]
    change _ = (u 0+sumV (fun i : Fin k => u i.succ))+(v 0+sumV (fun i : Fin k => v i.succ))
    omega

theorem sumV_zero (k : Nat) : sumV (fun _ : Fin k => 0) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [sumV,ih]

theorem sumV_unit {k : Nat} (j : Fin k) : sumV (unit j)=1 := by
  induction k with
  | zero => exact Fin.elim0 j
  | succ k ih =>
    by_cases h : j.val=0
    · have h0 : j=0 := Fin.ext h
      subst j
      change unit (0 : Fin (k+1)) 0 + sumV (fun i : Fin k => unit (0 : Fin (k+1)) i.succ)=1
      have he : (fun i : Fin k => unit (0 : Fin (k+1)) i.succ) = fun _ => 0 := by
        funext i; simp [unit, Fin.succ_ne_zero]
      rw [he,sumV_zero]
      simp [unit]
    · let j' : Fin k := ⟨j.val-1, by have := j.isLt; omega⟩
      have hj' : j'.succ=j := Fin.ext (by simp [j']; omega)
      change unit j 0 + sumV (fun i : Fin k => unit j i.succ)=1
      have h0 : unit j 0=0 := by
        unfold unit; split
        · rename_i he; have := congrArg Fin.val he; simp at this; omega
        · rfl
      have he : (fun i : Fin k => unit j i.succ) = unit j' := by
        funext i
        unfold unit
        rw [← hj']
        simp
      rw [h0,he,ih]

theorem value_unit {k : Nat} (g : Vec k) (j : Fin k) : value g (unit j)=g j := by
  induction k with
  | zero => exact Fin.elim0 j
  | succ k ih =>
    by_cases h : j.val=0
    · have h0 : j=0 := Fin.ext h
      subst j
      change g 0*unit (0 : Fin (k+1)) 0+sumV (fun i : Fin k => g i.succ*unit (0 : Fin (k+1)) i.succ)=g 0
      have he : (fun i : Fin k => g i.succ*unit (0 : Fin (k+1)) i.succ) = fun _ => 0 := by
        funext i; simp [unit, Fin.succ_ne_zero]
      rw [he,sumV_zero]; simp [unit]
    · let j' : Fin k := ⟨j.val-1, by have := j.isLt; omega⟩
      have hj' : j'.succ=j := Fin.ext (by simp [j']; omega)
      change g 0*unit j 0+sumV (fun i : Fin k => g i.succ*unit j i.succ)=g j
      have h0 : unit j 0=0 := by
        unfold unit; split
        · rename_i he; have := congrArg Fin.val he; simp at this; omega
        · rfl
      have he : (fun i : Fin k => g i.succ*unit j i.succ) = fun i => g i.succ*unit j' i := by
        funext i
        unfold unit
        rw [← hj']
        simp
      rw [h0,he]
      change g 0*0 + value (fun i : Fin k => g i.succ) (unit j')=g j
      rw [ih,hj']; simp

theorem len_add {k : Nat} (u v : Vec k) : len (vadd u v)=len u+len v := sumV_add u v

theorem value_add {k : Nat} (g u v : Vec k) : value g (vadd u v)=value g u+value g v := by
  unfold value
  have he : (fun i => g i * vadd u v i) = vadd (fun i => g i*u i) (fun i => g i*v i) := by
    funext i; simp [vadd,Nat.mul_add]
  rw [he,sumV_add]

theorem sub_add_cancel {k : Nat} (z b : Vec k) (h : ∀ i, b i ≤ z i) :
    vadd b (vsub z b)=z := by
  funext i; unfold vadd vsub; have := h i; omega

theorem unit_le {k : Nat} (z : Vec k) (j : Fin k) (h : 0<z j) : ∀ i, unit j i ≤ z i := by
  intro i
  by_cases e : i=j
  · subst i; simp [unit]; omega
  · simp [unit,e]

theorem len_remove {k : Nat} (z : Vec k) (j : Fin k) (h : 0<z j) : len (vsub z (unit j))+1=len z := by
  have he := sub_add_cancel z (unit j) (unit_le z j h)
  have := congrArg len he
  rw [len_add] at this
  have h1 : len (unit j)=1 := sumV_unit j
  omega

theorem value_remove {k : Nat} (g z : Vec k) (j : Fin k) (h : 0<z j) :
    value g (vsub z (unit j))+g j=value g z := by
  have he := sub_add_cancel z (unit j) (unit_le z j h)
  have := congrArg (value g) he
  rw [value_add,value_unit] at this
  omega

theorem dist_translate {k : Nat} (u v r : Vec k) : dist (vadd u r) (vadd v r)=dist u v := by
  have h1 : vsub (vadd u r) (vadd v r)=vsub u v := by funext i; simp only [vadd,vsub]; omega
  have h2 : vsub (vadd v r) (vadd u r)=vsub v u := by funext i; simp only [vadd,vsub]; omega
  unfold dist; rw [h1,h2]

theorem dist_disjoint {k : Nat} (u v : Vec k) (h : ∀ i, u i=0 ∨ v i=0) :
    dist u v=max (len u) (len v) := by
  have h1 : vsub u v=u := by funext i; rcases h i with hz|hz <;> simp [vsub,hz]
  have h2 : vsub v u=v := by funext i; rcases h i with hz|hz <;> simp [vsub,hz]
  unfold dist; rw [h1,h2]

def DivTarget {k : Nat} (g : Vec k) (j : Fin k) (z : Vec k) : Prop :=
  ∃ w : Vec k, value g z=g j+value g w

def MissingBullet {k : Nat} (g : Vec k) (j : Fin k) (b : Vec k) : Prop :=
  b j=0 ∧ DivTarget g j b ∧ ∀ i, 0<b i → ¬DivTarget g j (vsub b (unit i))

def TameBound {k : Nat} (g : Vec k) (N : Nat) : Prop :=
  ∀ (z : Vec k) (j : Fin k), DivTarget g j z →
    ∃ w : Vec k, value g w=value g z ∧ 0<w j ∧ dist z w≤N

def BulletBound {k : Nat} (g : Vec k) (N : Nat) : Prop :=
  ∀ (b : Vec k) (j : Fin k), MissingBullet g j b →
    ∃ w : Vec k, value g w=value g b ∧ 0<w j ∧ max (len b) (len w)≤N

theorem div_of_contains {k : Nat} (g z : Vec k) (j : Fin k) (h : 0<z j) : DivTarget g j z := by
  exact ⟨vsub z (unit j),by have := value_remove g z j h; omega⟩

theorem div_congr {k : Nat} (g z w : Vec k) (j : Fin k) (h : value g z=value g w) :
    DivTarget g j z ↔ DivTarget g j w := by unfold DivTarget; rw [h]

theorem bullet_disjoint {k : Nat} (g b w : Vec k) (j : Fin k) (hb : MissingBullet g j b)
    (he : value g w=value g b) (hw : 0<w j) : ∀ i, b i=0 ∨ w i=0 := by
  intro i
  by_cases hbi : b i=0
  · exact Or.inl hbi
  by_cases hwi : w i=0
  · exact Or.inr hwi
  have hne : j≠i := by intro h; rw [← h] at hbi; exact hbi hb.1
  have hvalb := value_remove g b i (by omega)
  have hvalw := value_remove g w i (by omega)
  have hEq : value g (vsub b (unit i))=value g (vsub w (unit i)) := by omega
  have hcontain : 0 < (vsub w (unit i)) j := by simp [vsub,unit,hne,hw]
  have hdiv := div_of_contains g (vsub w (unit i)) j hcontain
  exact False.elim (hb.2.2 i (by omega) ((div_congr g _ _ j hEq).mpr hdiv))

/-- Every missing-target divisible factorization contains a minimal bullet. -/
theorem find_bullet {k : Nat} (g z : Vec k) (j : Fin k) (hz : z j=0)
    (hd : DivTarget g j z) : ∃ b : Vec k, MissingBullet g j b ∧ ∀ i, b i≤z i := by
  classical
  by_cases h : ∀ i, 0<z i → ¬DivTarget g j (vsub z (unit i))
  · exact ⟨z,⟨hz,hd,h⟩,fun i => Nat.le_refl _⟩
  · have hx : ∃ i, 0<z i ∧ DivTarget g j (vsub z (unit i)) := by
      apply Classical.byContradiction
      intro hn; apply h; intro i hi hdiv; exact hn ⟨i,hi,hdiv⟩
    obtain ⟨i,hi,hdiv⟩ := hx
    let z' := vsub z (unit i)
    have hz' : z' j=0 := by simp [z',vsub,hz]
    have hlen : len z'<len z := by
      dsimp [z']; have := len_remove z i hi; omega
    obtain ⟨b,hb,hb'⟩ := find_bullet g z' j hz' hdiv
    exact ⟨b,hb,fun l => Nat.le_trans (hb' l) (Nat.sub_le _ _)⟩
termination_by len z

theorem bullet_reduction {k : Nat} (g : Vec k) (N : Nat) : TameBound g N ↔ BulletBound g N := by
  constructor
  · intro ht b j hb
    obtain ⟨w,he,hw,hD⟩ := ht b j hb.2.1
    have disj := bullet_disjoint g b w j hb he hw
    rw [dist_disjoint b w disj] at hD
    exact ⟨w,he,hw,hD⟩
  · intro ht z j hd
    by_cases hz : 0<z j
    · refine ⟨z,rfl,hz,?_⟩
      have h0 : vsub z z=fun _ => 0 := by funext i; simp [vsub]
      simp [dist,h0,len,sumV_zero]
    · obtain ⟨b,hb,hle⟩ := find_bullet g z j (by omega) hd
      obtain ⟨w,he,hw,hD⟩ := ht b j hb
      let r := vsub z b
      have hz' : vadd b r=z := sub_add_cancel z b hle
      refine ⟨vadd w r, ?_, ?_, ?_⟩
      · rw [← hz',value_add,value_add,he]
      · change 0<w j+r j; omega
      · rw [← hz',dist_translate,dist_disjoint b w (bullet_disjoint g b w j hb he hw)]
        exact hD

/-- The arithmetic distance equals the source's gcd/minimum-coordinate distance. -/
theorem source_distance {k : Nat} (z w : Vec k) : dist z w =
    max (len (fun i => z i-min (z i) (w i))) (len (fun i => w i-min (z i) (w i))) := by
  have h1 : vsub z w=(fun i => z i-min (z i) (w i)) := by funext i; unfold vsub; omega
  have h2 : vsub w z=(fun i => w i-min (z i) (w i)) := by funext i; unfold vsub; omega
  unfold dist; rw [h1,h2]

#print axioms source_distance
#print axioms find_bullet
#print axioms bullet_disjoint
#print axioms bullet_reduction

end TameReduction44
