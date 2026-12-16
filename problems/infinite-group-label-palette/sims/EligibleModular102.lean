import Std.Tactic

set_option warningAsError true

namespace EligibleModular102

-- A free slot can receive either sign. Canceled pairs and balanced returns
-- contribute two active incidences but signed sum zero. A matched double
-- contributes one active incidence with the extreme hub's own sign.
-- At most one direct leaf is activated at an extreme, with opposite sign.
theorem extreme_budget (F B k a : Nat)
    (hk : k <= 1) (ha : a <= 1)
    (hq : (F + 2*B + k + a) % 4 = 1)
    (hf : a = 1 -> F > 0) :
    F >= 1-k+a ∧ F % 2 = (1-k+a) % 2 := by omega

theorem zero_budget (F B : Nat)
    (hq : (F + 2*B) % 4 = 2) : F % 2 = 0 := by omega

theorem free_sign_count (F j : Nat)
    (hj : j <= F) (hp : F % 2 = j % 2) :
    ∃ pos neg : Nat, pos + neg = F ∧ pos = neg+j := by
  refine ⟨(F+j)/2, (F-j)/2, ?_, ?_⟩ <;> omega

theorem canceled_sign (e x : Int) : x + e + (-e) = x := by omega

theorem switch_budget (x y : Nat) (hy : y > 0) :
    x+1 + (y-1) = x+y ∧ (x+1) + (y+1) = x+y+2 := by omega

theorem return_budget (r R : Nat) (h1 : r <= R) (h2 : R <= 2*r) :
    (R-r)+(2*r-R)=r ∧ 2*(R-r)+(2*r-R)=R ∧
    (2*r-R>0 ↔ R<2*r) := by omega

theorem large_return_interval (r q : Nat) (hr : r >= 3) (hq : q < 4) :
    ∃ R : Nat, r <= R ∧ R <= 2*r ∧ R % 4 = q := by
  refine ⟨r + ((q+4-r%4)%4), ?_, ?_, ?_⟩ <;> omega

theorem four_extra (q F : Nat) : (q+4)%4=q%4 ∧ (F>0 -> F+4>0) := by omega

-- A standard signed profile is encoded by its signed sum and the parities
-- of its minus/plus counts. A gap of 1 suffices; a gap of 2 or 4 suffices
-- if at least one of those two parities differs.
def safe (s : Int) (w : List Int) : Bool :=
  let delta := Int.natAbs (w.foldl (· + ·) 0 - s)
  let pm := w.count (-1) % 2
  let pp := w.count 1 % 2
  let hm := if s=1 then 0 else 1
  let hp := if s=(-1) then 0 else 1
  delta == 1 || ((delta == 2 || delta == 4) && (pm != hm || pp != hp))

def colors : List Int := [-1,0,1]
def active : List Int := [-1,1]

theorem inward_two : colors.all (fun s => colors.all (fun a =>
    (colors.filter (fun b => safe s [a,b])).length >= 2)) = true := by decide

theorem one_active_piece : colors.all (fun s => colors.all (fun t =>
    active.all (fun a =>
      (colors.any (fun c => safe s [a,0,c] && safe t [a,0,c])) &&
      (colors.any (fun c => safe s [a,c] && safe t [0,c])) &&
      (colors.any (fun c => safe s [0,c] && safe t [a,c]))))) = true := by decide

theorem matched_double : active.all (fun s =>
    safe s [s,-s,0] && safe (-s) [s,-s,0] &&
    colors.any (fun c => safe s [s,c] && safe (-s) [-s,c])) = true := by decide

theorem leaf_modes : active.all (fun s => safe s [0] && safe s [-s] && safe 0 [s]) = true := by decide

#print axioms extreme_budget
#print axioms zero_budget
#print axioms free_sign_count
#print axioms canceled_sign
#print axioms switch_budget
#print axioms return_budget
#print axioms large_return_interval
#print axioms four_extra
#print axioms inward_two
#print axioms one_active_piece
#print axioms matched_double
#print axioms leaf_modes
end EligibleModular102
