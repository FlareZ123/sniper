import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace FourFan7
def peval : List Int → Int → Int
  | [], _ => 0
  | a :: as, x => a + x * peval as x

theorem diff_factor (as : List Int) (x y : Int) :
    ∃ z : Int, peval as x - peval as y = (x-y)*z := by
  induction as with
  | nil => exact ⟨0, by simp [peval]⟩
  | cons a as ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨peval as y + x*z, ?_⟩
    simp only [peval]
    grind

def cubic (x : Int) := x^3 - 4*x

theorem triple_center (x t : Int) :
    cubic (x-t)+cubic x+cubic (x+t) = 3*x*(x*x+2*t*t-4) := by
  unfold cubic
  grind

theorem double_center (x y : Int) :
    4*(cubic x+cubic y) = (x+y)^3+3*(x+y)*(x-y)^2-16*(x+y) := by
  unfold cubic
  grind

theorem cubic_one_pair (a x t s d : Int) (hd : d=8*x-s) :
    4*cubic a + 12*x^3 - s^3 - 48*x + 16*s + (24*x-3*s)*t^2 -
      (4*cubic a-500*x^3+80*x) =
    d*(s^2+8*x*s+64*x^2-16+3*t^2) := by
  grind

theorem cubic_two_pairs (a x t s1 s2 h : Int)
    (hs : s1+s2=4*x+2*a-2*h) :
    4*cubic a + 12*x^3 - s1^3 - s2^3 - 48*x + 16*(s1+s2) +
      (24*x-3*(s1+s2))*t^2 =
    (4*cubic a+12*x^3-s1^3-s2^3-48*x+16*(s1+s2)) +
      3*(4*x-2*a+2*h)*t^2 := by
  grind

theorem parent_impossible (a b c s h : Int)
    (hab : h < a+b) (hac : a+c ≤ h) (hs : s=2*c-b) : a+s ≤ h := by
  omega

#print axioms diff_factor
#print axioms triple_center
#print axioms double_center
#print axioms cubic_one_pair
#print axioms cubic_two_pairs
#print axioms parent_impossible
end FourFan7

namespace FourFan7.Table

def V := Int × Int
abbrev Form := List Int

def p : V := (1,0)
def q : V := (0,1)
def r : V := (1,1)
def s : V := (2,1)
def dirs := [p,q,r,s]
def sector : Nat → V
  | 0 => (1,1)
  | 1 => (-1,3)
  | 2 => (-2,3)
  | 3 => (-2,1)
  | 4 => (-1,-1)
  | 5 => (1,-3)
  | 6 => (2,-3)
  | _ => (2,-1)
def dot (a b : V) := a.1*b.1+a.2*b.2
def best (z : V) (ds : List V) : V :=
  ds.foldl (fun a b => if dot b z > dot a z then b else a) (0,0)
def form (ss : List Nat) (ds : List V) : Form :=
  (ss.filter (· != 4)).flatMap fun i => let a:=best (sector i) ds; [a.1,a.2]
def plus (a b : Form) := List.zipWith (· + ·) a b
def minus (a b : Form) := List.zipWith (· - ·) a b
def rankRows : Nat → List Form → Nat
  | 0, _ => 0
  | n+1, rows =>
    match rows.find? (fun row => row.headD 0 != 0) with
    | none => rankRows n (rows.map List.tail)
    | some pivot =>
      1 + rankRows n (rows.map fun row =>
        List.zipWith (fun a b => pivot.headD 0*a-row.headD 0*b) row.tail pivot.tail)
def rank (rows : List Form) := rankRows ((rows.headD []).length) rows

def isBit (mask i : Nat) : Bool := (mask / (2^i)) % 2 == 1
def support (mask : Nat) := (List.range 8).filter (isBit mask)
def validSupport (ss : List Nat) : Bool :=
  ss.contains 4 && ss.length >= 2 &&
  !(List.range 8).any (fun a => ss.all (fun b => ((b+8-a)%8)<4))
def pairForms (ss : List Nat) : List Form :=
  [[p,r],[p,s],[q,r],[r,s]].map (form ss)
def terms (ss : List Nat) (cut : Nat) : List (Form × Int) :=
  let wf := dirs.map (fun d => form ss [d])
  let pf := pairForms ss
  let tf := plus (form ss [p]) (form ss [r])
  (wf.map (·,(1 : Int))) ++
    (((List.range 4).filter (isBit cut)).map (fun i => (pf[i]!, (-1 : Int)))) ++
    (if isBit cut 4 then [(tf,(1 : Int))] else [])
def combined (ts : List (Form × Int)) : List (Form × Int) :=
  ((ts.map Prod.fst).eraseDups.map (fun f =>
    (f, (ts.filter (fun t => t.1 == f)).foldl (fun a t => a+t.2) 0))).filter (fun t => t.2 != 0)
def consistent (ss : List Nat) (cut : Nat) : Bool :=
  let pf:=pairForms ss
  let tf:=plus (form ss [p]) (form ss [r])
  let on := (terms ss cut).map Prod.fst
  (List.range 5).all (fun i => isBit cut i == on.contains ((pf ++ [tf])[i]!)) &&
    (!isBit cut 4 || (isBit cut 0 && isBit cut 1 && isBit cut 3))
def criterion (ts : List (Form × Int)) : Bool :=
  let R:=rank (ts.map Prod.fst)
  ts.any fun a => ts.any fun b =>
    let rest := ((ts.filter (fun t => t.1 != a.1 && t.1 != b.1)).map Prod.fst)
    a.1 != b.1 && ((a.2 == b.2 && rank rest + 2 == R) ||
      (a.2 == -b.2 && rank (minus a.1 b.1 :: rest) + 1 == R))
def goodCase (ss : List Nat) (cut : Nat) : Bool :=
  if !consistent ss cut then true else
  let ts:=combined (terms ss cut)
  ts.isEmpty || criterion ts ||
    (ss == [0,1,4,5] && (isBit cut 4 ||
      (isBit cut 0 == isBit cut 1 && isBit cut 2 == isBit cut 3)))
def goodMask (mask : Nat) : Bool :=
  let ss:=support mask
  !validSupport ss || (List.range 32).all (goodCase ss)

theorem table_complete : (List.range 256).all goodMask = true := by native_decide
#print axioms table_complete
end FourFan7.Table
