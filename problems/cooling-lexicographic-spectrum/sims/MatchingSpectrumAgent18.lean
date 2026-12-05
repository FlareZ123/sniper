import Std

namespace MatchingSpectrum

inductive Block where
  | S | D
  deriving DecidableEq, Repr
open Block

def events : List Block → Nat
  | [] => 0
  | S :: w => 1 + events w
  | D :: w => 2 + events w

-- Exactly the greedy compression groups S, DS, DD, terminal D.
def compressed : List Block → Nat
  | [] => 0
  | S :: w => 1 + compressed w
  | [D] => 1
  | D :: S :: w => 2 + compressed w
  | D :: D :: w => 3 + compressed w

def bonus : List Block → Nat
  | [] => 0
  | S :: w => bonus w
  | [D] => 1
  | [D,S] => 1
  | D :: S :: x :: w => bonus (x :: w)
  | D :: D :: w => bonus w

def bound (w : List Block) : Nat := compressed w + bonus w

def Srun (s : Nat) := List.replicate s S
def Drun (d : Nat) := List.replicate d D

def penalty (d : Nat) := d / 2 + (1 - d % 2)

theorem penalty_zero {d : Nat} (hd : 0 < d) : penalty d = 0 ↔ d = 1 := by
  unfold penalty
  omega

theorem endpoint_penalty {d s : Nat} (hd : 0 < d)
    (hnobonus : d % 2 = 0 ∨ 2 ≤ s) : 2 ≤ penalty d + s := by
  unfold penalty
  omega

theorem small_single_run {d l r : Nat} (hd : 0 < d)
    (hl : d % 2 = 0 ∨ 2 ≤ l) (hr : d % 2 = 0 ∨ 2 ≤ r)
    (hs : penalty d + l + r ≤ 3) :
    (d = 2 ∧ l+r ≤ 1) ∨ (d = 4 ∧ l=0 ∧ r=0) := by
  unfold penalty at *
  omega

theorem comp_Srun (s : Nat) (w : List Block) :
    compressed (Srun s ++ w) = s + compressed w := by
  induction s with
  | zero => simp [Srun]
  | succ s ih => simp [Srun, List.replicate_succ, compressed] at *; omega

-- A run with a positive S separator. Every completed D pair adds three
-- retained sources, and the optional odd D adds one beyond the S count.
theorem comp_run_sep (d s : Nat) (hs : 0 < s) (w : List Block) :
    compressed (Drun d ++ Srun s ++ w) = 3 * (d/2) + d%2 + s + compressed w := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    cases d with
    | zero => simpa [Drun] using comp_Srun s w
    | succ d =>
      cases d with
      | zero =>
        cases s with
        | zero => omega
        | succ s =>
          simp [Drun, Srun, List.replicate_succ, compressed]
          have h := comp_Srun s w
          unfold Srun at h
          omega
      | succ d =>
        have hp := ih d (by omega)
        simp [Drun, List.replicate_succ, compressed] at hp ⊢
        omega


theorem comp_run_end (d s : Nat) :
    compressed (Drun d ++ Srun s) = 3 * (d/2) + d%2 + s := by
  by_cases hs : 0 < s
  · simpa [compressed] using comp_run_sep d s hs []
  · have hs' : s=0 := by omega
    subst s
    simp [Srun]
    induction d using Nat.strongRecOn with
    | ind d ih =>
      cases d with
      | zero => simp [Drun, compressed]
      | succ d =>
        cases d with
        | zero => simp [Drun, compressed]
        | succ d =>
          have hp := ih d (by omega)
          simp [Drun, List.replicate_succ, compressed] at hp ⊢
          omega

theorem bonus_Srun (s : Nat) (w : List Block) : bonus (Srun s ++ w) = bonus w := by
  induction s with
  | zero => simp [Srun]
  | succ s ih => simp [Srun, List.replicate_succ, bonus] at *; exact ih

def endBonus (d s : Nat) : Nat := if d%2=1 ∧ s≤1 then 1 else 0

theorem bonus_run_end (d s : Nat) : bonus (Drun d ++ Srun s) = endBonus d s := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    cases d with
    | zero =>
      simp [Drun,endBonus]
      simpa [bonus] using bonus_Srun s []
    | succ d =>
      cases d with
      | zero =>
        cases s with
        | zero => simp [Drun, Srun, bonus, endBonus]
        | succ s =>
          cases s with
          | zero => simp [Drun, Srun, bonus, endBonus]
          | succ s =>
            simp [Drun, Srun, List.replicate_succ, bonus, endBonus]
            simpa [Srun, bonus] using bonus_Srun s []
      | succ d =>
        have hp := ih d (by omega)
        simp [Drun, List.replicate_succ, bonus] at hp ⊢
        rw [hp]
        unfold endBonus
        have he : (d+1+1)%2=d%2 := by omega
        rw [he]

theorem bonus_run_sep (d s : Nat) (hs : 0<s) (w : List Block) (hw : w≠[]) :
    bonus (Drun d ++ Srun s ++ w) = bonus w := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    cases d with
    | zero => simpa [Drun] using bonus_Srun s w
    | succ d =>
      cases d with
      | zero =>
        cases s with
        | zero => omega
        | succ s =>
          have hn : Srun s ++ w ≠ [] := by
            intro hh
            exact hw (List.append_eq_nil_iff.mp hh).2
          have hh : ∃ x xs, Srun s ++ w = x::xs := by
            cases h : Srun s ++ w with
            | nil => exact False.elim (hn h)
            | cons x xs => exact ⟨x,xs,rfl⟩
          obtain ⟨x,xs,hx⟩ := hh
          have eq : Drun 1 ++ Srun (s+1) ++ w = D::S::x::xs := by
            simp [Drun,Srun,List.replicate_succ] at hx ⊢
            exact hx
          rw [eq, bonus]
          rw [← hx, bonus_Srun]
      | succ d =>
        have hp := ih d (by omega)
        simpa [Drun,List.replicate_succ,bonus] using hp.trans (rfl : bonus w=bonus w)

-- The events and compression count of runs.
theorem events_append (x y : List Block) : events (x++y) = events x + events y := by
  induction x with
  | nil => simp [events]
  | cons b x ih => cases b <;> simp [events, ih] <;> omega

theorem events_Srun (s : Nat) : events (Srun s) = s := by
  induction s with
  | zero => rfl
  | succ s ih => simp [Srun,List.replicate_succ,events] at *; omega

theorem events_Drun (d : Nat) : events (Drun d) = 2*d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [Drun,List.replicate_succ,events] at *; omega

def encode (ps : List (Nat×Nat)) (d r : Nat) : List Block :=
  match ps with
  | [] => Drun d ++ Srun r
  | (x,s)::xs => Drun x ++ Srun s ++ encode xs d r

def good : List (Nat×Nat) → Prop
  | [] => True
  | (d,s)::xs => 0<d ∧ 0<s ∧ good xs

def defRuns : List (Nat×Nat) → Nat
  | [] => 0
  | (d,s)::xs => penalty d + (s-1) + defRuns xs

def firstD (ps : List (Nat×Nat)) (d : Nat) : Nat :=
  match ps with | [] => d | (x,_)::_ => x

def eCount (ps : List (Nat×Nat)) (d r : Nat) : Nat :=
  match ps with
  | [] => 2*d+r
  | (x,s)::xs => 2*x+s+eCount xs d r

def lCount (ps : List (Nat×Nat)) (d r : Nat) : Nat :=
  match ps with
  | [] => 3*(d/2)+d%2+r
  | (x,s)::xs => 3*(x/2)+x%2+s+lCount xs d r

theorem encode_nonempty (ps : List (Nat×Nat)) (d r : Nat) (hd : 0<d) (hg : good ps) : encode ps d r ≠ [] := by
  cases ps with
  | nil =>
    cases d with
    | zero => omega
    | succ d => simp [encode,Drun,List.replicate_succ]
  | cons p ps =>
    obtain ⟨x,s⟩ := p
    have hx : 0<x := hg.1
    cases x with
    | zero => omega
    | succ x => simp [encode,Drun,List.replicate_succ]

theorem events_encode (ps : List (Nat×Nat)) (d r : Nat) : events (encode ps d r) = eCount ps d r := by
  induction ps with
  | nil => simp [encode,eCount,events_append,events_Drun,events_Srun]
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp [encode,eCount,events_append,events_Drun,events_Srun,ih]; omega

theorem comp_encode (ps : List (Nat×Nat)) (d r : Nat) (hg : good ps) : compressed (encode ps d r) = lCount ps d r := by
  induction ps with
  | nil => exact comp_run_end d r
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp only [good] at hg
    simp only [encode,lCount]
    rw [comp_run_sep x s hg.2.1, ih hg.2.2]

theorem bonus_encode (ps : List (Nat×Nat)) (d r : Nat) (hd : 0<d) (hg : good ps) : bonus (encode ps d r) = endBonus d r := by
  induction ps with
  | nil => exact bonus_run_end d r
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp only [good] at hg
    simp only [encode]
    rw [bonus_run_sep x s hg.2.1 (encode ps d r) (encode_nonempty ps d r hd hg.2.2),ih hg.2.2]

theorem score_encode (ps : List (Nat×Nat)) (d r : Nat) (hg : good ps) :
    3*lCount ps d r + 1 = 2*eCount ps d r + defRuns ps + penalty d + r := by
  induction ps with
  | nil => simp [lCount,eCount,defRuns,penalty]; omega
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp only [good] at hg
    have h := ih hg.2.2
    simp only [lCount,eCount,defRuns,penalty] at *
    omega

-- Every actual word admits a maximal alternating-run decomposition.
theorem decompose (w : List Block) :
    (∃ l, w=Srun l) ∨ (∃ l ps d r, good ps ∧ 0<d ∧ w=Srun l ++ encode ps d r) := by
  induction w with
  | nil => exact Or.inl ⟨0,rfl⟩
  | cons b w ih =>
    rcases ih with ⟨l,hl⟩ | ⟨l,ps,d,r,hg,hd,hw⟩
    · cases b with
      | S => exact Or.inl ⟨l+1,by simp [Srun,List.replicate_succ,hl]⟩
      | D => exact Or.inr ⟨0,[],1,l,by trivial,by omega,by simp [Srun,Drun,encode,hl]⟩
    · cases b with
      | S => exact Or.inr ⟨l+1,ps,d,r,hg,hd,by simp [Srun,List.replicate_succ,hw]⟩
      | D =>
        cases l with
        | zero =>
          cases ps with
          | nil => exact Or.inr ⟨0,[],d+1,r,hg,by omega,by simp [Srun,Drun,List.replicate_succ,encode,hw]⟩
          | cons p ps =>
            obtain ⟨x,s⟩ := p
            have hnew : good ((x+1,s)::ps) := by
              simp only [good] at hg ⊢
              exact ⟨by omega,hg.2.1,hg.2.2⟩
            exact Or.inr ⟨0,(x+1,s)::ps,d,r,hnew,hd,by simp [Srun,Drun,List.replicate_succ,encode,hw]⟩
        | succ l =>
          exact Or.inr ⟨0,(1,l+1)::ps,d,r,⟨by omega,by omega,hg⟩,hd,by simp [Srun,Drun,encode,hw]⟩


def revParts : List (Nat×Nat) → Nat → List (Nat×Nat) × Nat
  | [],d => ([],d)
  | (x,s)::xs,d =>
    let p := revParts xs d
    (p.1 ++ [(p.2,s)],x)

theorem encode_snoc (ps : List (Nat×Nat)) (a s d r : Nat) :
    encode (ps++[(a,s)]) d r = encode ps a s ++ Drun d ++ Srun r := by
  induction ps with
  | nil => simp [encode,List.append_assoc]
  | cons p ps ih =>
    obtain ⟨x,y⟩ := p
    simp [encode,ih,List.append_assoc]

theorem encode_add_right (ps : List (Nat×Nat)) (d r l : Nat) :
    encode ps d r ++ Srun l = encode ps d (r+l) := by
  induction ps with
  | nil => simp [encode,Srun,List.append_assoc,List.replicate_append_replicate]
  | cons p ps ih =>
    obtain ⟨x,y⟩ := p
    simp only [encode]
    rw [List.append_assoc,List.append_assoc,ih]
    simp [List.append_assoc]

theorem reverse_runs (ps : List (Nat×Nat)) (d r : Nat) :
    (encode ps d r).reverse = Srun r ++ encode (revParts ps d).1 (revParts ps d).2 0 := by
  induction ps with
  | nil => simp [encode,revParts,Srun,Drun,List.reverse_append]
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp only [encode,List.reverse_append,ih,revParts]
    rw [encode_snoc]
    have hs : (Srun s).reverse=Srun s := by simp [Srun]
    have hx : (Drun x).reverse=Drun x := by simp [Drun]
    rw [hs,hx]
    have he := encode_add_right (revParts ps d).1 (revParts ps d).2 0 s
    simp only [Nat.zero_add] at he
    simp only [List.append_assoc, Srun, List.replicate_zero, List.append_nil]
    -- fold the S run so that the append identity applies
    change Srun r ++ (encode (revParts ps d).1 (revParts ps d).2 0 ++ (Srun s ++ Drun x)) = Srun r ++ (encode (revParts ps d).1 (revParts ps d).2 s ++ Drun x)
    rw [← List.append_assoc (encode (revParts ps d).1 (revParts ps d).2 0) (Srun s) (Drun x),he]

theorem reverse_full (l : Nat) (ps : List (Nat×Nat)) (d r : Nat) :
    (Srun l ++ encode ps d r).reverse = Srun r ++ encode (revParts ps d).1 (revParts ps d).2 l := by
  rw [List.reverse_append,reverse_runs,List.append_assoc]
  have h : (Srun l).reverse = Srun l := by simp [Srun]
  rw [h,encode_add_right]
  simp

theorem good_append (a b : List (Nat×Nat)) : good (a++b) ↔ good a ∧ good b := by
  induction a with
  | nil => simp [good]
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp [good,ih, and_assoc]

theorem good_rev (ps : List (Nat×Nat)) (d : Nat) (hg : good ps) (hd : 0<d) :
    good (revParts ps d).1 ∧ 0<(revParts ps d).2 := by
  induction ps with
  | nil => simpa [revParts,good] using hd
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp only [good] at hg
    have h := ih hg.2.2
    simp [revParts,good_append,good,h.1,h.2,hg.1,hg.2.1]

theorem defRuns_append (a b : List (Nat×Nat)) : defRuns (a++b) = defRuns a + defRuns b := by
  induction a with
  | nil => simp [defRuns]
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp [defRuns,ih]; omega

theorem defect_rev (ps : List (Nat×Nat)) (d : Nat) :
    defRuns (revParts ps d).1 + penalty (revParts ps d).2 = defRuns ps + penalty d := by
  induction ps with
  | nil => simp [revParts,defRuns]
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp [revParts,defRuns_append,defRuns]; omega

theorem last_rev (ps : List (Nat×Nat)) (d : Nat) : (revParts ps d).2 = firstD ps d := by
  cases ps with
  | nil => rfl
  | cons p ps => obtain ⟨x,s⟩ := p; rfl

theorem events_rev (w : List Block) : events w.reverse = events w := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    rw [List.reverse_cons,events_append,ih]
    cases x <;> simp [events] <;> omega

theorem full_score (l : Nat) (ps : List (Nat×Nat)) (d r : Nat) (hg : good ps) :
    3*compressed (Srun l ++ encode ps d r)+1 =
       2*events (Srun l ++ encode ps d r)+l+defRuns ps+penalty d+r := by
  rw [comp_Srun,comp_encode ps d r hg,events_append,events_Srun,events_encode]
  have h := score_encode ps d r hg
  omega

theorem comp_rev_full (l : Nat) (ps : List (Nat×Nat)) (d r : Nat) (hg : good ps) (hd : 0<d) :
    compressed (Srun l ++ encode ps d r).reverse = compressed (Srun l ++ encode ps d r) := by
  have h := full_score l ps d r hg
  have hrev := full_score r (revParts ps d).1 (revParts ps d).2 l (good_rev ps d hg hd).1
  rw [←reverse_full] at hrev
  rw [events_rev] at hrev
  have he := defect_rev ps d
  omega

theorem bonus_rev_full (l : Nat) (ps : List (Nat×Nat)) (d r : Nat) (hg : good ps) (hd : 0<d) :
    bonus (Srun l ++ encode ps d r).reverse = endBonus (firstD ps d) l := by
  rw [reverse_full,bonus_Srun,bonus_encode _ _ _ (good_rev ps d hg hd).2 (good_rev ps d hg hd).1,last_rev]

theorem bonus_full (l : Nat) (ps : List (Nat×Nat)) (d r : Nat) (hg : good ps) (hd : 0<d) :
    bonus (Srun l ++ encode ps d r) = endBonus d r := by
  rw [bonus_Srun,bonus_encode ps d r hd hg]

theorem no_bonus_iff (d s : Nat) : endBonus d s = 0 ↔ (d%2=0 ∨ 2≤s) := by
  unfold endBonus
  split <;> omega

theorem no_bonus_single (l : Nat) (ps : List (Nat×Nat)) (d r : Nat) (hg : good ps) (hd : 0<d)
    (h1 : endBonus d r = 0) (h2 : endBonus (firstD ps d) l = 0)
    (hs : l+defRuns ps+penalty d+r ≤ 3) : ps=[] := by
  cases ps with
  | nil => rfl
  | cons p ps =>
    obtain ⟨x,s⟩ := p
    have hd' := endpoint_penalty hd ((no_bonus_iff d r).mp h1)
    have hx := endpoint_penalty hg.1 ((no_bonus_iff x l).mp h2)
    simp only [defRuns] at hs
    omega

def alternating : Nat → List Block
  | 0 => [D]
  | k+1 => D::S::alternating k

theorem alt_events (k : Nat) : events (alternating k) = 3*k+2 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [alternating,events,ih]; omega

theorem zero_encode (ps : List (Nat×Nat)) (hg : good ps) (hz : defRuns ps=0) :
    encode ps 1 0 = alternating ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨x,s⟩ := p
    simp only [defRuns] at hz
    have hx : x=1 := (penalty_zero hg.1).mp (by omega)
    have hs : s=1 := by have := hg.2.1; omega
    have hz' : defRuns ps=0 := by omega
    subst x; subst s
    simp [encode,Drun,Srun,alternating,ih hg.2.2 hz']

-- A bound on the number of manual sources sharper than the old CL bound
-- for the special small/even cases. All literal block words are included.
theorem manual_bound (w : List Block) (n : Nat) (hn : 0<n) (hw : bound w≤n) :
    2*events w+1≤3*n := by
  rcases decompose w with ⟨l,rfl⟩ | ⟨l,ps,d,r,hg,hd,rfl⟩
  · unfold bound at hw
    have hc : compressed (Srun l)=l := by simpa [compressed] using comp_Srun l []
    rw [hc] at hw
    rw [events_Srun]
    omega
  · have hs := full_score l ps d r hg
    have hb := bonus_full l ps d r hg hd
    unfold bound at hw
    rw [hb] at hw
    by_cases h : endBonus d r = 0
    · have hp := endpoint_penalty hd ((no_bonus_iff d r).mp h)
      omega
    · omega


theorem saturated_even (w : List Block) (r : Nat) (hr : 2≤r)
    (he : events w=3*r-1) (hf : bound w≤2*r) (hb : bound w.reverse≤2*r) :
    w=alternating (r-1) ∨ (r=2 ∧ (w=[D,D,S] ∨ w=[S,D,D])) ∨ (r=3 ∧ w=[D,D,D,D]) := by
  rcases decompose w with ⟨l,rfl⟩ | ⟨l,ps,d,s,hg,hd,rfl⟩
  · have hc : compressed (Srun l)=l := by simpa [compressed] using comp_Srun l []
    rw [events_Srun] at he
    unfold bound at hf
    rw [hc] at hf
    by_cases hr2 : r=2
    · omega
    · omega
  · let W := Srun l ++ encode ps d s
    let R := l+defRuns ps+penalty d+s
    have hscore : 3*compressed W+1=2*events W+R := by
      have h := full_score l ps d s hg
      dsimp [W,R]
      omega
    change events W=3*r-1 at he
    change bound W≤2*r at hf
    change bound W.reverse≤2*r at hb
    have hrev : compressed W.reverse=compressed W := comp_rev_full l ps d s hg hd
    have hright : bonus W=endBonus d s := bonus_full l ps d s hg hd
    have hleft : bonus W.reverse=endBonus (firstD ps d) l := bonus_rev_full l ps d s hg hd
    unfold bound at hf hb
    rw [hright] at hf
    rw [hrev,hleft] at hb
    have hcases : R=0 ∨ R=3 := by omega
    rcases hcases with hzero | hthree
    · have hraw : l+defRuns ps+penalty d+s=0 := hzero
      have hl : l=0 := by omega
      have hs : s=0 := by omega
      have hp : defRuns ps=0 := by omega
      have hdd : d=1 := (penalty_zero hd).mp (by omega)
      have hw : W=alternating ps.length := by
        simp [W,hl,hs,hdd,Srun,zero_encode ps hg hp]
      have hv : ps.length=r-1 := by
        rw [hw,alt_events] at he
        omega
      exact Or.inl (hw.trans (congrArg alternating hv))
    · have hL : compressed W=2*r := by omega
      have hnb1 : endBonus d s=0 := by omega
      have hnb2 : endBonus (firstD ps d) l=0 := by omega
      have hraw : l+defRuns ps+penalty d+s=3 := hthree
      have hn : ps=[] := no_bonus_single l ps d s hg hd hnb1 hnb2 (by omega)
      have hspec : (d=2 ∧ l+s≤1) ∨ (d=4 ∧ l=0 ∧ s=0) := by
        apply small_single_run hd ((no_bonus_iff d l).mp (by simpa [hn,firstD] using hnb2)) ((no_bonus_iff d s).mp hnb1)
        simp [hn,defRuns] at hraw
        omega
      rcases hspec with ⟨hdd,hsum⟩ | ⟨hdd,hl,hs⟩
      · have ht : l+s=1 := by simp [hn,defRuns,hdd,penalty] at hraw; omega
        have hev : events W=5 := by
          simp [W,hn,encode,events_append,events_Srun,events_Drun,hdd]
          omega
        have hr2 : r=2 := by omega
        have hlr : (l=0 ∧ s=1) ∨ (l=1 ∧ s=0) := by omega
        right; left
        refine ⟨hr2,?_⟩
        rcases hlr with ⟨hl,hs⟩ | ⟨hl,hs⟩
        · left; simp [hn,encode,hdd,hl,hs,Srun,Drun]
        · right; simp [hn,encode,hdd,hl,hs,Srun,Drun]
      · have hw : W=[D,D,D,D] := by simp [W,hn,encode,hdd,hl,hs,Srun,Drun]
        have hev : events W=8 := by rw [hw]; rfl
        exact Or.inr (Or.inr ⟨by omega,hw⟩)

theorem saturated_three (w : List Block) (he : events w=4) (hf : bound w≤3) (hb : bound w.reverse≤3) : w=[D,D] := by
  rcases decompose w with ⟨l,rfl⟩ | ⟨l,ps,d,s,hg,hd,rfl⟩
  · have hc : compressed (Srun l)=l := by simpa [compressed] using comp_Srun l []
    rw [events_Srun] at he
    unfold bound at hf
    rw [hc] at hf
    omega
  · let W := Srun l ++ encode ps d s
    let R := l+defRuns ps+penalty d+s
    have hscore : 3*compressed W+1=2*events W+R := by
      have h := full_score l ps d s hg
      dsimp [W,R]
      omega
    change events W=4 at he
    change bound W≤3 at hf
    change bound W.reverse≤3 at hb
    have hrev : compressed W.reverse=compressed W := comp_rev_full l ps d s hg hd
    have hright : bonus W=endBonus d s := bonus_full l ps d s hg hd
    have hleft : bonus W.reverse=endBonus (firstD ps d) l := bonus_rev_full l ps d s hg hd
    unfold bound at hf hb
    rw [hright] at hf
    rw [hrev,hleft] at hb
    have hL : compressed W=3 := by omega
    have hnb1 : endBonus d s=0 := by omega
    have hnb2 : endBonus (firstD ps d) l=0 := by omega
    have hraw : l+defRuns ps+penalty d+s=2 := by
      change R=2
      omega
    have hn : ps=[] := no_bonus_single l ps d s hg hd hnb1 hnb2 (by omega)
    have hspec : (d=2 ∧ l+s≤1) ∨ (d=4 ∧ l=0 ∧ s=0) := by
      apply small_single_run hd ((no_bonus_iff d l).mp (by simpa [hn,firstD] using hnb2)) ((no_bonus_iff d s).mp hnb1)
      simp [hn,defRuns] at hraw
      omega
    rcases hspec with ⟨hdd,hsum⟩ | ⟨hdd,hl,hs⟩
    · have hls : l+s=0 := by simp [hn,defRuns,hdd,penalty] at hraw; omega
      have hl : l=0 := by omega
      have hs : s=0 := by omega
      simp [hn,encode,hdd,hl,hs,Srun,Drun]
    · simp [hn,defRuns,hdd,penalty,hl,hs] at hraw

#print axioms manual_bound
#print axioms saturated_even
#print axioms saturated_three

section Geometry
variable {V : Type}

-- A connected finite simple graph's distance has these properties. Rather
-- than assume a mysterious intermediate-value principle, use unit-edge walks.
inductive UnitWalk (d : V→V→Nat) : V→V→Prop
  | nil (x : V) : UnitWalk d x x
  | step {x y z : V} : d x y=1 → UnitWalk d y z → UnitWalk d x z

theorem integer_level (d : V→V→Nat) (F : V→Nat)
    (sym : ∀ x y, d x y=d y x)
    (lip : ∀ x y, F x≤F y+d x y)
    {x y : V} (walk : UnitWalk d x y) (k : Nat) (hx : F x≤k) (hy : k≤F y) :
    ∃ z, F z=k := by
  induction walk with
  | nil x => exact ⟨x,by omega⟩
  | @step x y z hxy _ ih =>
    by_cases h : F x=k
    · exact ⟨x,h⟩
    · have h1 := lip y x
      rw [sym y x,hxy] at h1
      exact ih (by omega) hy

-- Exactly the manual-source distance criterion and the terminal witness
-- criterion for the propagation-before-manual convention.
def Legal (d : V→V→Nat) (k : Nat) (x : Nat→V) : Prop :=
  ∀ i j, i<j → j<k → j-i+1≤d (x i) (x j)
def Uncooled (d : V→V→Nat) (k : Nat) (x : Nat→V) (z : V) : Prop :=
  ∀ i, i<k → k-1-i<d (x i) z

theorem terminal_margin (d : V→V→Nat) (sym : ∀ a b, d a b=d b a) (tri : ∀ a b c, d a c≤d a b+d b c)
    (k : Nat) (hk : 0<k) (x : Nat→V) (z : V)
    (hz : d (x (k-1)) z=1)
    (hm : ∀ i, i<k-1 → k-1-i+2≤d (x i) (x (k-1))) : Uncooled d k x z := by
  intro i hi
  by_cases he : i=k-1
  · subst i; omega
  · have hh := hm i (by omega)
    have ht := tri (x i) z (x (k-1))
    rw [sym z (x (k-1)),hz] at ht
    omega


-- Reverse an alternating D/S word and prepend the actual outside witness.
def prependReverse (z : V) (x : Nat→V) (q : Nat) : Nat→V
  | 0 => z
  | i+1 => x (q-1-i)

theorem alternating_witness (d : V→V→Nat) (sym : ∀ a b, d a b=d b a)
    (q : Nat) (hq : 2≤q) (x : Nat→V) (z : V)
    (hp : ∀ i j, i<j → j<q → j-i+1≤d (x i) (x j))
    (hf : ∀ j, 0<j → j<q → j+2≤d (x 0) (x j))
    (ht : ∀ i, i<q → q-i+1≤d z (x i))
    (hz : q+2≤d z (x 0)) :
    Legal d (q+1) (prependReverse z x q) ∧
    ∀ i, i<q → q-i+2≤d (prependReverse z x q i) (prependReverse z x q q) := by
  constructor
  · intro i j hij hj
    cases j with
    | zero => omega
    | succ j =>
      cases i with
      | zero =>
        simp [prependReverse]
        have h := ht (q-1-j) (by omega)
        omega
      | succ i =>
        simp [prependReverse]
        rw [sym (x (q-1-i)) (x (q-1-j))]
        have h := hp (q-1-j) (q-1-i) (by omega) (by omega)
        omega
  · intro i hi
    have hl : prependReverse z x q q=x 0 := by
      cases q with
      | zero => omega
      | succ q => simp [prependReverse]
    rw [hl]
    cases i with
    | zero => simpa [prependReverse] using hz
    | succ i =>
      simp only [prependReverse]
      rw [sym (x (q-1-i)) (x 0)]
      have h := hf (q-1-i) (by omega) (by omega)
      omega

-- The one-dimensional arrival potential used for the DDDD exception.
def potential4 (d : V→V→Nat) (z a b : V) (v : V) : Nat :=
  min (d z v) (min (d a v) (2+d b v))

theorem potential4_lip (d : V→V→Nat) (tri : ∀ a b c, d a c≤d a b+d b c)
    (sym : ∀ a b, d a b=d b a) (z a b : V) :
    ∀ u v, potential4 d z a b u≤potential4 d z a b v+d u v := by
  intro u v
  have hz := tri z v u
  have ha := tri a v u
  have hb := tri b v u
  rw [sym v u] at hz ha hb
  unfold potential4
  omega

theorem dddd_insertion (d : V→V→Nat)
    (tri : ∀ a b c, d a c≤d a b+d b c)
    (sym : ∀ a b, d a b=d b a) (zero : ∀ x, d x x=0)
    (z a b c f : V) (walk : UnitWalk d b c)
    (_hzb : 4≤d z b) (hzc : 6≤d z c) (hzf : 8≤d z f)
    (hab : 4≤d a b) (hac : 6≤d a c) (haf : 8≤d a f)
    (hbc : 4≤d b c) (hbf : 6≤d b f) :
    ∃ v, 4≤d z v ∧ 4≤d a v ∧ 2≤d b v ∧ 2≤d v c ∧ 4≤d v f := by
  let F := potential4 d z a b
  have hb : F b≤4 := by dsimp [F,potential4]; rw [zero b]; omega
  have hc : 4≤F c := by dsimp [F,potential4]; omega
  obtain ⟨v,hv⟩ := integer_level d F sym (potential4_lip d tri sym z a b) walk 4 hb hc
  change min (d z v) (min (d a v) (2+d b v))=4 at hv
  have h1 := tri z v c
  have h2 := tri a v c
  have h3 := tri b v c
  have h4 := tri z v f
  have h5 := tri a v f
  have h6 := tri b v f
  exact ⟨v,by omega,by omega,by omega,by omega,by omega⟩

def seq6 (z a b v c f : V) : Nat→V
  | 0 => z | 1 => a | 2 => b | 3 => v | 4 => c | _ => f

theorem dddd_schedule (d : V→V→Nat)
    (tri : ∀ a b c, d a c≤d a b+d b c)
    (sym : ∀ a b, d a b=d b a) (zero : ∀ x, d x x=0)
    (z a b c f : V) (walk : UnitWalk d b c) (neighbor : ∃ t, d f t=1)
    (hza : 2≤d z a) (hzb : 4≤d z b) (hzc : 6≤d z c) (hzf : 8≤d z f)
    (hab : 4≤d a b) (hac : 6≤d a c) (haf : 8≤d a f)
    (hbc : 4≤d b c) (hbf : 6≤d b f) (hcf : 4≤d c f) :
    ∃ x : Nat→V, Legal d 6 x ∧ ∃ t, Uncooled d 6 x t := by
  obtain ⟨v,hzv,hav,hbv,hvc,hvf⟩ := dddd_insertion d tri sym zero z a b c f walk hzb hzc hzf hab hac haf hbc hbf
  let x := seq6 z a b v c f
  have hlegal : Legal d 6 x := by
    intro i j hij hj
    have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
    have hj' : j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
    rcases hi with rfl|rfl|rfl|rfl|rfl <;> rcases hj' with rfl|rfl|rfl|rfl|rfl <;>
      simp [x,seq6] at * <;> omega
  obtain ⟨t,ht⟩ := neighbor
  have hlast : d (x (6-1)) t=1 := ht
  have hmargin : ∀ i, i<6-1 → 6-1-i+2≤d (x i) (x (6-1)) := by
    intro i hi
    have h : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
    rcases h with rfl|rfl|rfl|rfl|rfl <;> simp [x,seq6] <;> omega
  exact ⟨x,hlegal,t,terminal_margin d sym tri 6 (by omega) x t hlast hmargin⟩

def seq3 (z a b : V) : Nat→V
  | 0=>z | 1=>a | _=>b

theorem dd_schedule (d : V→V→Nat)
    (tri : ∀ a b c, d a c≤d a b+d b c)
    (sym : ∀ a b, d a b=d b a)
    (z a b : V) (neighbor : ∃ t, d b t=1)
    (hza : 2≤d z a) (hzb : 4≤d z b) (hab : 4≤d a b) :
    ∃ x : Nat→V, Legal d 3 x ∧ ∃ t, Uncooled d 3 x t := by
  let x := seq3 z a b
  have hlegal : Legal d 3 x := by
    intro i j hij hj
    have hi : i=0 ∨ i=1 := by omega
    have hj' : j=1 ∨ j=2 := by omega
    rcases hi with rfl|rfl <;> rcases hj' with rfl|rfl <;> simp [x,seq3] at * <;> omega
  obtain ⟨t,ht⟩ := neighbor
  have hlast : d (x (3-1)) t=1 := ht
  have hmargin : ∀ i, i<3-1 → 3-1-i+2≤d (x i) (x (3-1)) := by
    intro i hi
    have h : i=0 ∨ i=1 := by omega
    rcases h with rfl|rfl <;> simp [x,seq3] <;> omega
  exact ⟨x,hlegal,t,terminal_margin d sym tri 3 (by omega) x t hlast hmargin⟩

#print axioms alternating_witness
#print axioms dddd_schedule
#print axioms dd_schedule

-- The actual weighted temporal-block model, not an unrestricted distance
-- surrogate. The prefix event count is the first source time of a block.
def starts (w : List Block) (i : Nat) : Nat := events (w.take i)
def BlockLegal (d : V→V→Nat) (w : List Block) (x : Nat→V) : Prop :=
  ∀ i j, i<j → j<w.length → starts w (j+1)-starts w i≤d (x i) (x j)
def OutsideWitness (d : V→V→Nat) (w : List Block) (x : Nat→V) (z : V) : Prop :=
  ∀ i, i<w.length → events w-starts w i≤d (x i) z

theorem alt_length (k : Nat) : (alternating k).length=2*k+1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [alternating,ih]; omega

theorem alt_prefix (k t : Nat) (ht : t≤(alternating k).length) :
    starts (alternating k) t=t+(t+1)/2 := by
  induction k generalizing t with
  | zero =>
    have he : t=0 ∨ t=1 := by simp [alternating] at ht; omega
    rcases he with rfl|rfl <;> rfl
  | succ k ih =>
    cases t with
    | zero => rfl
    | succ t =>
      cases t with
      | zero => rfl
      | succ t =>
        have h : t≤(alternating k).length := by simp [alternating] at ht; omega
        have hh := ih t h
        simp [starts,alternating,events] at hh ⊢
        omega

theorem alt_external_extension (d : V→V→Nat)
    (sym : ∀ a b, d a b=d b a) (tri : ∀ a b c, d a c≤d a b+d b c)
    (neighbors : ∀ x, ∃ t, d x t=1)
    (k : Nat) (hk : 0<k) (x : Nat→V) (z : V)
    (hl : BlockLegal d (alternating k) x) (ht : OutsideWitness d (alternating k) x z) :
    ∃ y : Nat→V, Legal d (2*k+2) y ∧ ∃ t, Uncooled d (2*k+2) y t := by
  let q := 2*k+1
  have hq : 2≤q := by dsimp [q]; omega
  have hlen : (alternating k).length=q := alt_length k
  have hp : ∀ i j, i<j → j<q → j-i+1≤d (x i) (x j) := by
    intro i j hij hj
    have h := hl i j hij (by omega)
    rw [alt_prefix k (j+1) (by omega),alt_prefix k i (by omega)] at h
    omega
  have hf : ∀ j, 0<j → j<q → j+2≤d (x 0) (x j) := by
    intro j hj0 hj
    have h := hl 0 j hj0 (by omega)
    rw [alt_prefix k (j+1) (by omega),alt_prefix k 0 (by omega)] at h
    omega
  have htail : ∀ i, i<q → q-i+1≤d z (x i) := by
    intro i hi
    have h := ht i (by omega)
    rw [alt_events,alt_prefix k i (by omega),sym (x i) z] at h
    dsimp [q] at *
    omega
  have hz : q+2≤d z (x 0) := by
    have h := ht 0 (by omega)
    rw [alt_events,alt_prefix k 0 (by omega),sym (x 0) z] at h
    dsimp [q]
    omega
  obtain ⟨hl',hm⟩ := alternating_witness d sym q hq x z hp hf htail hz
  let y := prependReverse z x q
  have hlast : y q=x 0 := by
    dsimp [y,q]
    simp [prependReverse]
  obtain ⟨t,htt⟩ := neighbors (x 0)
  have hsurv : Uncooled d (q+1) y t := by
    apply terminal_margin d sym tri (q+1) (by omega) y t
    · simpa [hlast] using htt
    · simpa [y] using hm
  exact ⟨y,hl',t,hsurv⟩

-- Full exceptional-word exclusion in the block model, conditional only on
-- the reviewed greedy graph compression inequalities in the two directions.
theorem even_external_extension (d : V→V→Nat)
    (sym : ∀ a b, d a b=d b a) (tri : ∀ a b c, d a c≤d a b+d b c)
    (zero : ∀ a, d a a=0) (walks : ∀ a b, UnitWalk d a b)
    (neighbors : ∀ a, ∃ t, d a t=1)
    (w : List Block) (r : Nat) (hr : 3≤r)
    (he : events w=3*r-1) (hf : bound w≤2*r) (hb : bound w.reverse≤2*r)
    (x : Nat→V) (z : V) (hl : BlockLegal d w x) (ht : OutsideWitness d w x z) :
    ∃ y : Nat→V, Legal d (2*r) y ∧ ∃ t, Uncooled d (2*r) y t := by
  rcases saturated_even w r (by omega) he hf hb with ha | ⟨h2,_⟩ | ⟨h3,hw⟩
  · subst w
    obtain ⟨y,hy,t,htt⟩ := alt_external_extension d sym tri neighbors (r-1) (by omega) x z hl ht
    have h : 2*(r-1)+2=2*r := by omega
    rw [h] at hy htt
    exact ⟨y,hy,t,htt⟩
  · omega
  · subst r; subst w
    have hza := ht 3 (by decide)
    have hzb := ht 2 (by decide)
    have hzc := ht 1 (by decide)
    have hzf := ht 0 (by decide)
    have hab := hl 2 3 (by decide) (by decide)
    have hac := hl 1 3 (by decide) (by decide)
    have haf := hl 0 3 (by decide) (by decide)
    have hbc := hl 1 2 (by decide) (by decide)
    have hbf := hl 0 2 (by decide) (by decide)
    have hcf := hl 0 1 (by decide) (by decide)
    simp [starts,events] at hza hzb hzc hzf hab hac haf hbc hbf hcf
    rw [sym (x 3) z] at hza
    rw [sym (x 2) z] at hzb
    rw [sym (x 1) z] at hzc
    rw [sym (x 0) z] at hzf
    rw [sym (x 2) (x 3)] at hab
    rw [sym (x 1) (x 3)] at hac
    rw [sym (x 0) (x 3)] at haf
    rw [sym (x 1) (x 2)] at hbc
    rw [sym (x 0) (x 2)] at hbf
    rw [sym (x 0) (x 1)] at hcf
    exact dddd_schedule d tri sym zero z (x 3) (x 2) (x 1) (x 0) (walks _ _) (neighbors _) hza hzb hzc hzf hab hac haf hbc hbf hcf

theorem three_external_extension (d : V→V→Nat)
    (sym : ∀ a b, d a b=d b a) (tri : ∀ a b c, d a c≤d a b+d b c)
    (neighbors : ∀ a, ∃ t, d a t=1)
    (w : List Block) (he : events w=4) (hf : bound w≤3) (hb : bound w.reverse≤3)
    (x : Nat→V) (z : V) (hl : BlockLegal d w x) (ht : OutsideWitness d w x z) :
    ∃ y : Nat→V, Legal d 3 y ∧ ∃ t, Uncooled d 3 y t := by
  have hw := saturated_three w he hf hb
  subst w
  have hza := ht 1 (by decide)
  have hzb := ht 0 (by decide)
  have hab := hl 0 1 (by decide) (by decide)
  simp [starts,events] at hza hzb hab
  rw [sym (x 1) z] at hza
  rw [sym (x 0) z] at hzb
  rw [sym (x 0) (x 1)] at hab
  exact dd_schedule d tri sym z (x 1) (x 0) (neighbors _) hza hzb hab

#print axioms even_external_extension
#print axioms three_external_extension
end Geometry

section FiniteWitness
-- Literal adjacency and synchronous propagation on the seven-vertex spider.
-- The spine is 0--1--2--3--4--5, with leaf 6 attached at 3.
def spiderAdj (u v : Nat) : Bool :=
  decide ((u<6 ∧ v<6 ∧ (u+1=v ∨ v+1=u)) ∨ (u=3 ∧ v=6) ∨ (v=3 ∧ u=6))
def pairProductAdj (u v : Nat) : Bool := spiderAdj (u/2) (v/2)
def mark (m v : Nat) : Nat := m ||| (1 <<< v)
def spread (n : Nat) (adj : Nat→Nat→Bool) (m : Nat) : Nat :=
  (List.range n).foldl (fun acc v =>
    if (List.range n).any (fun u => m.testBit u && adj u v) then mark acc v else acc) m

def cool (n : Nat) (adj : Nat→Nat→Bool) : Nat→Nat→Nat
  | 0,_ => 0
  | fuel+1,m =>
    let full := (1 <<< n)-1
    if m=full then 0 else
    let next := spread n adj m
    if next=full then 1 else
      1+(List.range n).foldl (fun acc v =>
        if next.testBit v then acc else max acc (cool n adj fuel (mark next v))) 0

-- The fuel is n+1: each manual round marks a new vertex, and a final
-- propagation-only round is the only possible round without a manual pick.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem spider_base : cool 7 spiderAdj 8 0=4 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem spider_pair_product : cool 14 pairProductAdj 15 0=6 := by decide

#print axioms spider_base
#print axioms spider_pair_product
end FiniteWitness
end MatchingSpectrum
