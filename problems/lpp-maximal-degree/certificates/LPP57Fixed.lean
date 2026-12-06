import LPP57
open Lean.Grind
namespace LPP57
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {K : Type} [Field K] [DecidableEq K]

-- Input lists are ordered newest first: the published source recurrence
-- f_(n+1)(x_1,...,x_(n+1)) is evaluated at [x_(n+1),...,x_1].
def idBase : List K → K
  | [] => 0
  | x::_ => x

def fixGrow (F : List K → K) : List K → K := tr 0 1 ∘ extend (fun x => x⁻¹) F

def fixed : Nat → List K → K
  | 0 => idBase
  | n+1 => fixGrow (fixed n)

def sourceStep (u x : K) : K := tr 0 1 (u⁻¹+x⁻¹)
def sourceF : List K → K
  | [] => 0
  | x::xs => xs.foldl sourceStep x

theorem source_append (xs : List K) (h : xs≠[]) (x : K) :
    sourceF (xs++[x]) = sourceStep (sourceF xs) x := by
  cases xs with
  | nil => contradiction
  | cons a xs => simp [sourceF,List.foldl_append]

theorem fixed_source (n : Nat) (xs : List K) (h : xs.length=n+1) : fixed n xs=sourceF xs.reverse := by
  induction n generalizing xs with
  | zero =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      have hz : xs.length=0 := by simp only [List.length_cons,Nat.zero_add] at h; omega
      have hx := List.length_eq_zero_iff.mp hz
      subst xs; rfl
  | succ n ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      have hl : xs.length=n+1 := by simp at h; omega
      have hn : xs.reverse≠[] := by intro hh; have := congrArg List.length hh; simp [hl] at this
      simp only [fixed,fixGrow,Function.comp_apply,extend,List.reverse_cons,source_append _ hn,sourceStep,ih xs hl]

theorem fixed_LPP (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E) (n : Nat) : LPP E (n+1) (fixed n) := by
  induction n with
  | zero =>
    intro pre post h
    have hp : pre.length=0 := by omega
    have hq : post.length=0 := by omega
    have hp' := List.length_eq_zero_iff.mp hp
    have hq' := List.length_eq_zero_iff.mp hq
    subst pre post
    exact perm_id E
  | succ n ih => exact relabel_LPP E (extend_LPP E hn he ih (perm_inv E hn he)) (perm_tr E hn he 0 1)

theorem fixed_equiv {phi : K → K} (h : Symmetry phi) (n : Nat) (xs : List K) :
    phi (fixed n xs)=fixed n (xs.map phi) := by
  induction n generalizing xs with
  | zero => cases xs with | nil => exact h.zero | cons a as => rfl
  | succ n ih =>
    simp only [fixed,fixGrow,Function.comp_apply,sym_tr h _ _ _ h.zero h.one]
    cases xs with
    | nil => simp only [extend,List.map_nil,h.zero]
    | cons a as => simp only [extend,List.map_cons,h.add,h.inv,ih]

-- Signed coefficient distribution: its weighted moment is literally the
-- coefficient of the selected exponent vector, not a surrogate.
def CD (E : List K) (q : Nat) (ks : List Nat) (F : List K → K) (s : K) : K :=
    coeff E q ks (fun xs => if F xs=s then 1 else 0)

theorem CD_moment (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q : Nat) (ks : List Nat) (F : List K → K) :
    coeff E q ks F = sm E (fun s => s*CD E q ks F s) := by
  simp only [CD,← coeff_mul,← coeff_sm]
  apply coeff_congr
  intro xs hxs
  symm
  calc
    _ = sm E (fun s => if s=F xs then s else 0) := by
      apply sm_congr; intro s hs; by_cases h : s=F xs
      · subst s; simp; grind
      · simp [h,Ne.symm h]; grind
    _ = F xs := sm_delta E _ id hn (he _)

theorem CD_base (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q k : Nat) (s : K) : CD E q [k] idBase s = lag q s k := by
  simp only [CD,coeff,idBase]
  calc
    _ = sm E (fun a => if a=s then lag q a k else 0) := by
      apply sm_congr; intro a ha; by_cases h : a=s <;> simp [h] <;> grind
    _ = _ := sm_delta E s _ hn (he _)

theorem coeff_cons_swap (E : List K) (q k : Nat) (ks : List Nat) (F : List K → K) :
    coeff E q (k::ks) F = coeff E q ks (fun xs => sm E (fun a => lag q a k * F (a::xs))) := by
  simp only [coeff,coeff_sm,coeff_mul]

theorem CD_grow (E : List K) (hn : E.Nodup) (he : ∀ a : K, a ∈ E)
    (q k : Nat) (ks : List Nat) (F : List K → K) (s : K) :
    CD E q (k::ks) (fixGrow F) s =
      sm E (fun u => CD E q ks F u * lag q ((tr 0 1 s-u⁻¹)⁻¹) k) := by
  unfold CD
  rw [coeff_cons_swap]
  have inner (xs : List K) :
      sm E (fun a => lag q a k * (if fixGrow F (a::xs)=s then 1 else 0)) =
        lag q ((tr 0 1 s-(F xs)⁻¹)⁻¹) k := by
    calc
      _ = sm E (fun a => if a=(tr 0 1 s-(F xs)⁻¹)⁻¹ then lag q a k else 0) := by
        apply sm_congr; intro a ha
        have h : fixGrow F (a::xs)=s ↔ a=(tr 0 1 s-(F xs)⁻¹)⁻¹ := by
          simp only [fixGrow,Function.comp_apply,extend]
          constructor
          · intro hh
            have hh' : (F xs)⁻¹+a⁻¹=tr 0 1 s := by
              simpa only [tr_invol] using congrArg (tr 0 1) hh
            have hh'' : a⁻¹=tr 0 1 s-(F xs)⁻¹ := by grind
            exact (Field.inv_eq_iff_eq_iff _ _).1 hh''
          · intro hh
            have hh' := (Field.inv_eq_iff_eq_iff _ _).2 hh
            have hh'' : (F xs)⁻¹+a⁻¹=tr 0 1 s := by grind
            rw [hh'',tr_invol]
        simp only [h]; split <;> grind
      _ = _ := sm_delta E _ _ hn (he _)
  simp only [inner,CommSemiring.mul_comm (coeff E q ks _),← coeff_mul,← coeff_sm]
  apply coeff_congr
  intro xs hxs
  symm
  calc
    _ = sm E (fun u => if u=F xs then lag q ((tr 0 1 s-u⁻¹)⁻¹) k else 0) := by
      apply sm_congr; intro u hu; by_cases h : u=F xs
      · subst u; simp; grind
      · simp [h,Ne.symm h]; grind
    _ = _ := sm_delta E _ _ hn (he _)

theorem coeff_total_cap (ks : List Nat) (m : Nat) (h : ∀ k ∈ ks, k ≤ m)
    (hs : ks.sum=ks.length*m) : ks=List.replicate ks.length m := by
  induction ks with
  | nil => rfl
  | cons k ks ih =>
    have hk := h k (by simp)
    have ht : ∀ j ∈ ks, j≤m := by intro j hj; exact h j (by simp [hj])
    have hb := sum_bound ks m ht
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul] at hs
    have hk' : k=m := by omega
    have he : ks.sum=ks.length*m := by omega
    rw [hk']
    simp only [List.length_cons,List.replicate_succ]
    rw [ih ht he]
    simp

#print axioms fixed_source
#print axioms CD_moment
#print axioms CD_grow
end LPP57
