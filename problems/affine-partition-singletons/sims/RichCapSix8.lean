import Std

namespace RichCapSix8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false

-- All natural h-vectors satisfying the plane Hilbert growth / plateau bounds.
def choose2 (s : Nat) : Nat := s * (s-1) / 2
def capRich (s : Nat) : Nat := if s=1 then 6 else if s=2 then 16 else if s=3 then 22 else 31
def capPoor (s : Nat) : Nat := if s=1 then 6 else 8
def H (a : List Nat) (d : Nat) : Nat := (a.take (d+1)).sum

def top (a : List Nat) (drop : Bool) : Nat :=
  if drop then a.getLastD 0 else a.length+1

def stepOK (n : Nat) (cap : Nat → Nat) (a : List Nat) (left : Nat)
    (drop : Bool) (s : Nat) : Bool :=
  (0<s && s≤left && s≤top a drop) &&
  (!(a.getLast? == some s && s<a.length) ||
    s*a.length-choose2 s+n-a.sum ≤ cap s)

def nextDrop (a : List Nat) (drop : Bool) (s : Nat) : Bool :=
  drop || s < a.length+1

def finished (full : Nat) (a : List Nat) : Bool :=
  H a full == choose2 (full+2)

def enumerate (n : Nat) (cap : Nat → Nat) (full : Nat) :
    Nat → List Nat → Nat → Bool → List (List Nat)
  | 0,a,left,_ => if left=0 && finished full a then [a] else []
  | fuel+1,a,left,drop =>
    if left=0 then (if finished full a then [a] else [])
    else (List.range (min left (top a drop)+1)).flatMap fun s =>
      if stepOK n cap a left drop s then
        enumerate n cap full fuel (a++[s]) (left-s) (nextDrop a drop s)
      else []

-- A declarative legal sequence of additions: the state records the prefix,
-- remaining mass, and whether Hilbert growth has first dropped.
inductive ValidRun (n : Nat) (cap : Nat → Nat) (full : Nat) :
    List Nat → Nat → Bool → List Nat → Prop where
  | done {a : List Nat} {drop : Bool} (hf : finished full a = true) :
      ValidRun n cap full a 0 drop a
  | step {a : List Nat} {left s : Nat} {drop : Bool} {out : List Nat}
      (hs : stepOK n cap a left drop s = true)
      (ht : ValidRun n cap full (a++[s]) (left-s) (nextDrop a drop s) out) :
      ValidRun n cap full a left drop out

theorem enumerate_complete {n cap full a left drop out}
    (h : ValidRun n cap full a left drop out) {fuel : Nat} (hf : left ≤ fuel) :
    out ∈ enumerate n cap full fuel a left drop := by
  induction h generalizing fuel with
  | done h =>
    cases fuel <;> simp [enumerate,h]
  | @step a left s drop out hs ht ih =>
    have hp : 0 < s := by
      simp only [stepOK,Bool.and_eq_true,decide_eq_true_eq] at hs
      exact hs.1.1.1
    have hl : s ≤ left := by
      simp only [stepOK,Bool.and_eq_true,decide_eq_true_eq] at hs
      exact hs.1.1.2
    have ht' : s ≤ top a drop := by
      simp only [stepOK,Bool.and_eq_true,decide_eq_true_eq] at hs
      exact hs.1.2
    cases fuel with
    | zero => omega
    | succ fuel =>
      have hn : left ≠ 0 := by omega
      have hm : s < min left (top a drop)+1 := by omega
      simp only [enumerate,hn,ite_false,List.mem_flatMap]
      refine ⟨s,List.mem_range.mpr hm,?_⟩
      simp only [hs,ite_true]
      apply ih
      omega

def allH (n : Nat) (cap : Nat → Nat) (full : Nat) : List (List Nat) :=
  enumerate n cap full n [] n false

theorem valid_mem {n cap full a} (h : ValidRun n cap full [] n false a) :
    a ∈ allH n cap full := enumerate_complete h (Nat.le_refl n)

def B : List (List Nat) := allH 31 capRich 4
def X : List (List Nat) := allH 25 capRich 3
def Y : List (List Nat) := allH 8 capPoor 1

theorem hvec_counts : (B.length,X.length,Y.length) = (16,14,4) := by decide +kernel

def ranksX (a : List Nat) : List Nat := [7,6,5,4,3].map (H a)
def minimaX : List Nat := [24,21,18,14,10]
def ranksY (a : List Nat) : List Nat := [2,1,0].map (H a)
def minimaY : List Nat := [5,3,1]

theorem B_check : B.all (fun a => 30 ≤ H a 8) = true := by decide +kernel
theorem X_check : X.all (fun a => (List.zipWith (fun x y => decide (x ≤ y)) minimaX (ranksX a)).all id) = true := by decide +kernel
theorem Y_check : Y.all (fun a => (List.zipWith (fun x y => decide (x ≤ y)) minimaY (ranksY a)).all id) = true := by decide +kernel

theorem X_unique : X.filter (fun a => ranksX a == minimaX) = [[1,2,3,4,4,4,3,3,1]] := by decide +kernel

theorem actual_X_unique {a : List Nat} (hv : ValidRun 25 capRich 3 [] 25 false a)
    (hr : ranksX a = minimaX) : a = [1,2,3,4,4,4,3,3,1] := by
  have hm : a ∈ X := valid_mem hv
  have hf : a ∈ X.filter (fun a => ranksX a == minimaX) :=
    List.mem_filter.mpr ⟨hm,by simp [hr]⟩
  rw [X_unique] at hf
  simpa using hf

-- These are the nine independent block ranks in the triangular evaluation.
theorem rank_saturation (b x7 x6 x5 x4 x3 y2 y1 y0 : Nat)
    (hb : 30≤b) (h7 : 24≤x7) (h6 : 21≤x6) (h5 : 18≤x5)
    (h4 : 14≤x4) (h3 : 10≤x3) (hy2 : 5≤y2) (hy1 : 3≤y1) (hy0 : 1≤y0)
    (hcap : b+x7+x6+x5+x4+x3+y2+y1+y0≤126) :
    b=30 ∧ x7=24 ∧ x6=21 ∧ x5=18 ∧ x4=14 ∧ x3=10 ∧ y2=5 ∧ y1=3 ∧ y0=1 := by
  omega

theorem plateau22 : 3*(6+1)-choose2 3+25-21=22 := by decide

#print axioms enumerate_complete
#print axioms hvec_counts
#print axioms B_check
#print axioms X_check
#print axioms Y_check
#print axioms X_unique
#print axioms actual_X_unique
#print axioms rank_saturation
#print axioms plateau22
end RichCapSix8
