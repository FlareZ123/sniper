import LPP57Fixed
open Lean.Grind
namespace LPP57F7
open LPP57
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
abbrev F := Fin 7

def inv7 (a : F) : F := a^(5:Nat)
def zp7 (a : F) : Int → F
  | .ofNat n => a^n
  | .negSucc n => inv7 (a^(n+1))

theorem inv7_invol : ∀ a : F, inv7 (inv7 a)=a := by decide

@[instance_reducible] def fld7 : Field F where
  toCommRing := inferInstance
  inv := inv7
  div := fun a b => a*inv7 b
  zpow := ⟨zp7⟩
  div_eq_mul_inv := by intros; rfl
  zero_ne_one := by decide
  inv_zero := by decide
  mul_inv_cancel := by
    intro a ha
    have H : ∀ a : F, a≠0 → a*inv7 a=1 := by decide
    exact H a ha
  zpow_zero := by intro a; exact Semiring.pow_zero _
  zpow_succ := by intro a n; change a^(n+1)=a^n*a; exact Semiring.pow_succ _ _
  zpow_neg := by
    intro a n
    cases n with
    | ofNat n => cases n with
      | zero => change a^(0:Nat)=inv7 (a^(0:Nat)); rw [Semiring.pow_zero]; decide
      | succ n => rfl
    | negSucc n => change a^(n+1)=inv7 (inv7 (a^(n+1))); rw [inv7_invol]

local instance : Field F := fld7

def enum7 : List F := List.finRange 7
theorem enum_nodup : enum7.Nodup := by decide
theorem enum_all : ∀ a : F, a∈enum7 := by decide
theorem sum_zero : sm enum7 id=0 := by decide

def tLit (a : F) : F := a+sm (List.range 6) (fun k => a^k)
theorem t_match : ∀ a : F, tLit a=tr 0 1 a := by decide

def signedTransfer (w : F → F) (s : F) : F :=
    sm enum7 (fun u => w u * lag 7 ((tLit s-u⁻¹)⁻¹) 5)

-- Forward vectors were computed independently from the source formula.
-- Each row uses the sign (-1)^n of the Lagrange coefficient products.
def topRow : Nat → F → F
  | 0 => fun s => (#[0,6,5,4,3,2,1] : Array F)[s.val]!
  | 1 => fun s => (#[5,0,3,6,6,3,5] : Array F)[s.val]!
  | 2 => fun s => (#[6,2,0,0,3,1,2] : Array F)[s.val]!
  | 3 => fun s => (#[0,3,0,4,1,3,3] : Array F)[s.val]!
  | 4 => fun s => (#[2,3,5,4,1,1,5] : Array F)[s.val]!
  | 5 => fun s => (#[2,1,5,2,0,0,4] : Array F)[s.val]!
  | 6 => fun s => (#[4,6,1,5,2,5,5] : Array F)[s.val]!
  | 7 => fun s => (#[6,2,1,0,2,6,4] : Array F)[s.val]!
  | 8 => fun s => (#[2,3,6,2,1,3,4] : Array F)[s.val]!
  | 9 => fun s => (#[1,1,6,4,6,4,6] : Array F)[s.val]!
  | _ => fun _ => 0

def defectRow : Nat → F → F
  | 0 => fun s => (#[0,6,3,5,5,3,6] : Array F)[s.val]!
  | 1 => fun s => (#[4,0,4,3,4,3,3] : Array F)[s.val]!
  | 2 => fun s => (#[5,3,3,0,2,4,4] : Array F)[s.val]!
  | 3 => fun s => (#[5,5,1,5,0,3,2] : Array F)[s.val]!
  | 4 => fun s => (#[0,0,4,0,3,6,1] : Array F)[s.val]!
  | 5 => fun s => (#[1,0,3,6,0,0,4] : Array F)[s.val]!
  | 6 => fun s => (#[3,6,4,0,6,5,4] : Array F)[s.val]!
  | 7 => fun s => (#[6,3,4,0,0,6,2] : Array F)[s.val]!
  | 8 => fun s => (#[2,4,6,0,3,6,0] : Array F)[s.val]!
  | 9 => fun s => (#[6,2,4,5,0,4,0] : Array F)[s.val]!
  | _ => fun _ => 0

theorem top_initial : ∀ s : F, topRow 0 s=lag 7 s 5 := by decide
theorem defect_initial : ∀ s : F, defectRow 0 s=lag 7 s 4 := by decide
theorem top_step : ∀ n : Fin 9, ∀ s : F, topRow (n.val+1) s=signedTransfer (topRow n.val) s := by decide
theorem defect_step : ∀ n : Fin 9, ∀ s : F, defectRow (n.val+1) s=signedTransfer (defectRow n.val) s := by decide

def es (k n : Nat) : List Nat := List.replicate n 5++[k]

theorem signedRow_correct (row : Nat → F → F) (k : Nat)
    (hi : ∀ s : F, row 0 s=lag 7 s k)
    (ht : ∀ n : Fin 9, ∀ s : F, row (n.val+1) s=signedTransfer (row n.val) s)
    (n : Nat) (hn : n≤9) (s : F) : CD enum7 7 (es k n) (fixed n) s=row n s := by
  induction n generalizing s with
  | zero => rw [es,List.replicate_zero,List.nil_append,fixed,CD_base enum7 enum_nodup enum_all,hi]
  | succ n ih =>
    rw [show es k (n+1)=5::es k n by simp [es,List.replicate_succ],fixed,CD_grow enum7 enum_nodup enum_all]
    rw [ht ⟨n,by omega⟩ s]
    unfold signedTransfer
    apply sm_congr
    intro u hu
    rw [ih (by omega) u,t_match]

theorem top_coeff_zero : coeff enum7 7 (List.replicate 10 5) (fixed 9)=0 := by
  rw [show List.replicate 10 5=es 5 9 by decide,CD_moment enum7 enum_nodup enum_all]
  have he : (fun s => s*CD enum7 7 (es 5 9) (fixed 9) s)=(fun s => s*topRow 9 s) := by
    funext s; rw [signedRow_correct topRow 5 top_initial top_step 9 (by decide) s]
  apply Eq.trans (sm_congr enum7 _ _ (by intro s hs; exact congrFun he s))
  decide

theorem defect_coeff_three : coeff enum7 7 (es 4 9) (fixed 9)=3 := by
  rw [CD_moment enum7 enum_nodup enum_all]
  have he : (fun s => s*CD enum7 7 (es 4 9) (fixed 9) s)=(fun s => s*defectRow 9 s) := by
    funext s; rw [signedRow_correct defectRow 4 defect_initial defect_step 9 (by decide) s]
  apply Eq.trans (sm_congr enum7 _ _ (by intro s hs; exact congrFun he s))
  decide

theorem exact49 : ExactDegree 7 10 49 (fun ks => coeff enum7 7 ks (fixed 9)) := by
  constructor
  · intro ks hks hR hd
    by_cases h : 6 ∈ ks
    · exact coeff_high_zero enum7 7 10 (by decide) sum_zero _ (fixed_LPP enum7 enum_nodup enum_all 9) ks hks h
    · have h5 : ∀ k ∈ ks, k≤5 := by intro k hk; have hh := hR k hk; have hh' : k≠6 := fun h' => h (h' ▸ hk); omega
      have hs := sum_bound ks 5 h5
      have he : ks.sum=ks.length*5 := by omega
      rw [coeff_total_cap ks 5 h5 he,hks]; exact top_coeff_zero
  · refine ⟨es 4 9,by decide,?_,by decide,?_⟩
    · intro k hk; simp [es] at hk; rcases hk with h | h <;> omega
    · change coeff enum7 7 (es 4 9) (fixed 9) ≠0; rw [defect_coeff_three]; decide

theorem fermat7 : ∀ a : F, a≠0 → a^(7-1:Nat)=1 := by decide
theorem ps7 : ∀ e : Nat, e<2*(7-1) → sm enum7 (fun a => a^e)=if e=7-1 then -1 else 0 := by
  have H : ∀ e : Fin 12, sm enum7 (fun a => a^e.val)=if e.val=6 then -1 else 0 := by decide
  intro e he; exact H ⟨e,he⟩

-- Independent end-to-end conclusion with explicit source correspondence.
-- The source order is reversed only for the tensor indexing; reversal
-- is a variable renaming and cannot alter degree.
theorem source_counterexample :
    (∀ xs : List F, xs.length=10 → polyEval 7 xs (fun ks => coeff enum7 7 ks (fixed 9))=sourceF xs.reverse) ∧
    LPP enum7 10 (fixed 9) ∧
    ExactDegree 7 10 49 (fun ks => coeff enum7 7 ks (fixed 9)) ∧
    (∀ C : List Nat → F, (∀ xs : List F, xs.length=10 → polyEval 7 xs C=sourceF xs.reverse) →
      ∀ ks, ks.length=10 → Reduced 7 ks → C ks=coeff enum7 7 ks (fixed 9)) := by
  have hcard : (OfNat.ofNat 7 : F)=0 := by decide
  refine ⟨?_,fixed_LPP enum7 enum_nodup enum_all 9,exact49,?_⟩
  · intro xs hx; rw [reconstruct enum7 enum_nodup enum_all 7 (by decide) hcard fermat7 xs (fixed 9),fixed_source 9 xs hx]
  · intro C hC ks hks hR
    apply unique_reduced enum7 enum_nodup enum_all 7 10 (by decide) fermat7 ps7 (fixed 9) C _ ks hks hR
    intro xs hx; rw [hC xs hx,fixed_source 9 xs hx]

#print axioms t_match
#print axioms signedRow_correct
#print axioms source_counterexample
end LPP57F7
