import DeckExamples

namespace DeckCount.Crown

set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false

/-- The order is k+k and the input graph is the crown K_{k,k} minus a perfect matching. -/
def L (a : Fin k) : Fin (k+k) := Fin.castAdd k a
def R (a : Fin k) : Fin (k+k) := Fin.natAdd k a

@[simp] theorem cases_L {motive : Fin (k+k) → Sort u}
    (f : (i : Fin k) → motive (L i)) (g : (i : Fin k) → motive (R i)) (a : Fin k) :
    Fin.addCases f g (L a) = f a := Fin.addCases_left a

@[simp] theorem cases_R {motive : Fin (k+k) → Sort u}
    (f : (i : Fin k) → motive (L i)) (g : (i : Fin k) → motive (R i)) (a : Fin k) :
    Fin.addCases f g (R a) = g a := Fin.addCases_right a

@[simp] theorem L_ne_R (a b : Fin k) : L a ≠ R b := by
  intro h
  have hv := congrArg Fin.val h
  simp [L,R] at hv
  omega

@[simp] theorem L_eq (a b : Fin k) : L a = L b ↔ a=b := by simp [L,R,Fin.ext_iff]
@[simp] theorem R_eq (a b : Fin k) : R a = R b ↔ a=b := by simp [L,R,Fin.ext_iff]

/-- Addition and subtraction in the cyclic index set, implemented piecewise
    so the modular arithmetic follows from linear natural arithmetic. -/
def shift (a t : Fin k) : Fin k :=
  if h : a.val+t.val<k then ⟨a.val+t.val,h⟩
  else ⟨a.val+t.val-k,by omega⟩

def unshift (b t : Fin k) : Fin k :=
  if h : t.val≤b.val then ⟨b.val-t.val,by omega⟩
  else ⟨b.val+k-t.val,by omega⟩

theorem unshift_shift (a t : Fin k) : unshift (shift a t) t = a := by
  apply Fin.ext
  unfold shift unshift
  split <;> simp only <;> split <;> simp only <;> omega

theorem shift_unshift (b t : Fin k) : shift (unshift b t) t = b := by
  apply Fin.ext
  unfold shift unshift
  split <;> simp only <;> split <;> simp only <;> omega

theorem shift_comm (a t : Fin k) : shift a t = shift t a := by
  apply Fin.ext
  unfold shift
  split <;> split <;> simp only <;> omega

theorem shift_eq_iff (a t b : Fin k) : shift a t = b ↔ t = unshift b a := by
  rw [shift_comm a t]
  constructor
  · intro h
    rw [← h,unshift_shift]
  · intro h
    rw [h,shift_unshift]

variable {k : Nat} [NeZero k]

theorem shift_zero (t : Fin k) : shift 0 t = t := by
  apply Fin.ext
  simp [shift, t.isLt]

@[simp] theorem shift_eq_t (a t : Fin k) : shift a t = t ↔ a=0 := by
  constructor
  · intro h
    have he := congrArg (fun x => unshift x t) h
    have h0 := congrArg (fun x => unshift x t) (shift_zero t)
    rw [unshift_shift] at he h0
    exact he.trans h0.symm
  · rintro rfl
    exact shift_zero t

def crown (k : Nat) : Matrix (k+k) :=
  Fin.addCases (fun a => Fin.addCases (fun _ => false) (fun b => a != b))
    (fun a => Fin.addCases (fun b => a != b) (fun _ => false))

def target (k : Nat) [NeZero k] : Matrix (k+k) :=
  Fin.addCases (fun a => Fin.addCases (fun _ => false) (fun _ => a != 0))
    (fun _ => Fin.addCases (fun b => b != 0) (fun _ => false))

def permL (t : Fin k) : Perm (k+k) where
  toFun := Fin.addCases (fun a => L (shift a t)) R
  invFun := Fin.addCases (fun a => L (unshift a t)) R
  left_inv x := Fin.addCases (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,unshift_shift,L,R]) (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,L,R]) x
  right_inv x := Fin.addCases (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,shift_unshift,L,R]) (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,L,R]) x

def permR (t : Fin k) : Perm (k+k) where
  toFun := Fin.addCases (fun a => R (shift a t)) L
  invFun := Fin.addCases R (fun a => L (unshift a t))
  left_inv x := Fin.addCases (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,unshift_shift,L,R]) (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,L,R]) x
  right_inv x := Fin.addCases (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,L,R]) (fun a => by simp only [Fin.addCases_left,Fin.addCases_right,cases_L,cases_R,shift_unshift,L,R]) x

def align (k : Nat) : Align (k+k) := Fin.addCases permL permR

theorem crown_symm (x y : Fin (k+k)) : crown k x y = crown k y x := by
  refine Fin.addCases (fun a => ?_) (fun a => ?_) x <;>
    refine Fin.addCases (fun b => ?_) (fun b => ?_) y <;>
    simp only [crown,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R] <;> exact bne_comm

theorem crown_simple : Simple (crown k) := by
  exact ⟨fun x => Fin.addCases (fun a => by simp only [crown,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R]) (fun a => by simp only [crown,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R]) x,crown_symm⟩

theorem profile_symm (x y i : Fin (k+k)) : profileOf (padded (crown k)) (align k) x y i = profileOf (padded (crown k)) (align k) y x i := by
  exact (simple_relabel _ (simple_padded _ crown_simple i) (align k i)).2 x y

theorem target_symm (x y : Fin (k+k)) : target k x y = target k y x := by
  refine Fin.addCases (fun a => ?_) (fun a => ?_) x <;>
    refine Fin.addCases (fun b => ?_) (fun b => ?_) y <;>
    simp only [target,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R]

/-- The left-right edge occurs in both cards of index t precisely when
    a is not the fixed isolate and its shifted index is not b. -/
theorem profile_LR_L (a b t : Fin k) :
    profileOf (padded (crown k)) (align k) (L a) (R b) (L t) = (a != 0 && shift a t != b) := by
  simp only [profileOf,relabel,padded,crown,align,permL,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R]
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true,bne_iff_ne,L_eq,R_eq,shift_eq_t]
  constructor <;> intro h
  · exact ⟨fun he => h.1.1 ((L_eq _ _).mpr ((shift_eq_t _ _).mpr he)),h.2⟩
  · exact ⟨⟨fun he => h.1 ((shift_eq_t _ _).mp ((L_eq _ _).mp he)),fun he => L_ne_R _ _ he.symm⟩,h.2⟩

theorem profile_LR_R (a b t : Fin k) :
    profileOf (padded (crown k)) (align k) (L a) (R b) (R t) = (a != 0 && shift a t != b) := by
  simp only [profileOf,relabel,padded,crown,align,permR,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R]
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true,bne_iff_ne,L_eq,R_eq,shift_eq_t]
  constructor <;> intro h
  · exact ⟨fun he => h.1.1 ((R_eq _ _).mpr ((shift_eq_t _ _).mpr he)),h.2⟩
  · exact ⟨⟨fun he => h.1 ((shift_eq_t _ _).mp ((R_eq _ _).mp he)),L_ne_R _ _⟩,h.2⟩

theorem profile_LL (a b i : Fin k) :
    profileOf (padded (crown k)) (align k) (L a) (L b) (L i) = false ∧
    profileOf (padded (crown k)) (align k) (L a) (L b) (R i) = false := by
  simp only [profileOf,relabel,padded,crown,align,permL,permR,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R]
  simp

theorem profile_RR (a b i : Fin k) :
    profileOf (padded (crown k)) (align k) (R a) (R b) (L i) = false ∧
    profileOf (padded (crown k)) (align k) (R a) (R b) (R i) = false := by
  simp only [profileOf,relabel,padded,crown,align,permL,permR,Fin.addCases_left,Fin.addCases_right,cases_L,cases_R]
  simp

/-- Splitting Fin(k+k) into its two copies of Fin k preserves the enumeration. -/
theorem finRange_halves (k : Nat) : (List.finRange (k+k)).Perm
    ((List.finRange k).map L ++ (List.finRange k).map R) := by
  have hn : ((List.finRange k).map L ++ (List.finRange k).map R).Nodup := by
    rw [List.nodup_append]
    refine ⟨?_,?_,?_⟩
    · change List.Pairwise (fun a b => a ≠ b) _
      rw [List.pairwise_map]
      exact (List.nodup_finRange k).imp (fun h eq => h ((L_eq _ _).mp eq))
    · change List.Pairwise (fun a b => a ≠ b) _
      rw [List.pairwise_map]
      exact (List.nodup_finRange k).imp (fun h eq => h ((R_eq _ _).mp eq))
    · intro a ha b hb
      obtain ⟨a',_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨b',_,rfl⟩ := List.mem_map.mp hb
      exact L_ne_R a' b'
  apply (List.perm_ext_iff_of_nodup (List.nodup_finRange _) hn).mpr
  intro x
  constructor
  · intro _
    refine Fin.addCases (fun a => ?_) (fun a => ?_) x
    · apply List.mem_append_left
      exact List.mem_map.mpr ⟨a,List.mem_finRange a,rfl⟩
    · apply List.mem_append_right
      exact List.mem_map.mpr ⟨a,List.mem_finRange a,rfl⟩
  · intro _
    exact List.mem_finRange x

theorem count_shift_ne (a b : Fin k) :
    (List.finRange k).countP (fun t => shift a t != b) = k-1 := by
  let p : Fin k → Bool := fun t => shift a t != b
  have hp : ∀ t, (!p t) = true ↔ t = unshift b a := by
    intro t
    simp [p,shift_eq_iff]
  have hf : ((List.finRange k).filter (fun t => !p t)).Perm [unshift b a] := by
    apply (List.perm_ext_iff_of_nodup (List.Nodup.sublist List.filter_sublist (List.nodup_finRange k)) (by simp)).mpr
    intro t
    rw [List.mem_filter,hp]
    simp
  have hl := hf.length_eq
  have hs := count_partition (List.finRange k) p
  simp only [List.length_finRange,List.length_singleton] at hs hl
  change (List.finRange k).countP p = k-1
  omega

theorem count_cross (a b : Fin k) : countAt (profileOf (padded (crown k)) (align k)) (L a) (R b) =
    if a=0 then 0 else k+k-2 := by
  unfold countAt
  rw [(finRange_halves k).countP_eq,List.countP_append,List.countP_map,List.countP_map]
  simp only [Function.comp_def,profile_LR_L,profile_LR_R]
  by_cases ha : a=0
  · have hb : (a != 0) = false := by simp [ha]
    simp [hb,ha,List.countP_false,Function.const]
  · have hb : (a != 0) = true := bne_iff_ne.mpr ha
    simp [hb,ha,count_shift_ne]
    omega

theorem count_same_left (a b : Fin k) : countAt (profileOf (padded (crown k)) (align k)) (L a) (L b) = 0 := by
  apply List.countP_eq_zero.mpr
  intro i _
  refine Fin.addCases (fun t => ?_) (fun t => ?_) i
  · change ¬profileOf (padded (crown k)) (align k) (L a) (L b) (L t) = true
    rw [(profile_LL a b t).1]
    decide
  · change ¬profileOf (padded (crown k)) (align k) (L a) (L b) (R t) = true
    rw [(profile_LL a b t).2]
    decide

theorem count_same_right (a b : Fin k) : countAt (profileOf (padded (crown k)) (align k)) (R a) (R b) = 0 := by
  apply List.countP_eq_zero.mpr
  intro i _
  refine Fin.addCases (fun t => ?_) (fun t => ?_) i
  · change ¬profileOf (padded (crown k)) (align k) (R a) (R b) (L t) = true
    rw [(profile_RR a b t).1]
    decide
  · change ¬profileOf (padded (crown k)) (align k) (R a) (R b) (R t) = true
    rw [(profile_RR a b t).2]
    decide

theorem count_symm (x y : Fin (k+k)) :
    countAt (profileOf (padded (crown k)) (align k)) x y = countAt (profileOf (padded (crown k)) (align k)) y x := by
  unfold countAt
  apply List.countP_congr
  intro i _
  rw [profile_symm x y i]

theorem align_valid : Valid (profileOf (padded (crown k)) (align k)) := by
  intro x y
  refine Fin.addCases (fun a => ?_) (fun a => ?_) x <;>
    refine Fin.addCases (fun b => ?_) (fun b => ?_) y
  · exact Or.inl (count_same_left a b)
  · change countAt (profileOf (padded (crown k)) (align k)) (L a) (R b) = 0 ∨ countAt (profileOf (padded (crown k)) (align k)) (L a) (R b) = k+k-2
    rw [count_cross]
    split <;> simp
  · change countAt (profileOf (padded (crown k)) (align k)) (R a) (L b) = 0 ∨ countAt (profileOf (padded (crown k)) (align k)) (R a) (L b) = k+k-2
    rw [count_symm (R a) (L b),count_cross]
    split <;> simp
  · exact Or.inl (count_same_right a b)

theorem align_output (hk : 2≤k) : outMatrix (profileOf (padded (crown k)) (align k)) = target k := by
  funext x y
  refine Fin.addCases (fun a => ?_) (fun a => ?_) x <;>
    refine Fin.addCases (fun b => ?_) (fun b => ?_) y
  · change outMatrix (profileOf (padded (crown k)) (align k)) (L a) (L b) = target k (L a) (L b)
    simp only [outMatrix,count_same_left,target,cases_L]
    have h : ¬ 0=k+k-2 := by omega
    simp [h]
  · change outMatrix (profileOf (padded (crown k)) (align k)) (L a) (R b) = target k (L a) (R b)
    simp only [outMatrix,count_cross,target,cases_L,cases_R]
    by_cases ha : a=0
    · have h : ¬ 0=k+k-2 := by omega
      simp [ha,h]
    · simp [ha,bne_iff_ne]
  · change outMatrix (profileOf (padded (crown k)) (align k)) (R a) (L b) = target k (R a) (L b)
    simp only [outMatrix,count_symm (R a) (L b),count_cross,target,cases_L,cases_R]
    by_cases hb : b=0
    · have h : ¬ 0=k+k-2 := by omega
      simp [hb,h]
    · simp [hb,bne_iff_ne]
  · change outMatrix (profileOf (padded (crown k)) (align k)) (R a) (R b) = target k (R a) (R b)
    simp only [outMatrix,count_same_right,target,cases_R]
    have h : ¬ 0=k+k-2 := by omega
    simp [h]

/-- Crown input really is regular, with degree k-1 at every vertex. -/
def degree (G : Matrix n) (x : Fin n) : Nat := (List.finRange n).countP (G x)

theorem count_ne (a : Fin k) : (List.finRange k).countP (fun t => a != t) = k-1 := by
  have h := count_shift_ne (0 : Fin k) a
  calc
    _ = (List.finRange k).countP (fun t => shift 0 t != a) := by
      apply List.countP_congr
      intro t _
      rw [shift_zero,bne_comm]
    _ = _ := h

theorem crown_regular (x : Fin (k+k)) : degree (crown k) x = k-1 := by
  refine Fin.addCases (fun a => ?_) (fun a => ?_) x
  · change degree (crown k) (L a) = _
    unfold degree
    rw [(finRange_halves k).countP_eq,List.countP_append,List.countP_map,List.countP_map]
    simp [Function.comp_def,crown,count_ne,List.countP_false,Function.const]
  · change degree (crown k) (R a) = _
    unfold degree
    rw [(finRange_halves k).countP_eq,List.countP_append,List.countP_map,List.countP_map]
    simp [Function.comp_def,crown,count_ne,List.countP_false,Function.const]

theorem target_isolate (y : Fin (k+k)) : target k (L 0) y = false := by
  refine Fin.addCases (fun a => ?_) (fun a => ?_) y
  · change target k (L 0) (L a) = false
    simp [target]
  · change target k (L 0) (R a) = false
    simp [target]

theorem crown_not_target (hk : 2≤k) : ¬ Nonempty (Match (crown k) (target k)) := by
  intro ⟨p⟩
  have hd := crown_regular (p.val.toFun (L 0))
  have hp : 0 < (List.finRange (k+k)).countP (crown k (p.val.toFun (L 0))) := by
    change 0 < degree (crown k) (p.val.toFun (L 0))
    omega
  obtain ⟨y,_,hy⟩ := List.countP_pos_iff.mp hp
  have he := congrFun (congrFun p.property (L 0)) (p.val.invFun y)
  change crown k (p.val.toFun (L 0)) (p.val.toFun (p.val.invFun y)) = target k (L 0) (p.val.invFun y) at he
  rw [p.val.right_inv,hy,target_isolate] at he
  contradiction

/-- Sharpness at n=2d+2 for every positive degree d=k-1. -/
theorem crown_counterexample (hk : 2≤k) :
    Simple (crown k) ∧ (∀ x, degree (crown k) x = k-1) ∧
    ∃ S : Coherent (padded (crown k)), ¬ Nonempty (Match (crown k) (outMatrix (profileOf (padded (crown k)) S.val))) := by
  refine ⟨crown_simple,crown_regular,⟨align k,align_valid⟩,?_⟩
  change ¬Nonempty (Match (crown k) (outMatrix (profileOf (padded (crown k)) (align k))))
  rw [align_output hk]
  exact crown_not_target hk

#print axioms DeckCount.Crown.crown_counterexample
#print axioms DeckCount.Crown.align_output

end DeckCount.Crown
