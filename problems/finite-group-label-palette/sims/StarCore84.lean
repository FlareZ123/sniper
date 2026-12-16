import Std
set_option maxHeartbeats 3000000

namespace StarCore84
abbrev Mask := UInt64

def sh0 (m : Mask) : Mask := ((m &&& 0x7777777777777777) <<< 1) ||| ((m &&& 0x8888888888888888) >>> 3)
def sh1 (m : Mask) : Mask := ((m &&& 0x0fff0fff0fff0fff) <<< 4) ||| ((m &&& 0xf000f000f000f000) >>> 12)
def sh2 (m : Mask) : Mask := (m <<< 16) ||| (m >>> 48)
def shift (m : Mask) (a b c : Nat) : Mask :=
  (List.range c).foldl (fun x _ => sh2 x)
    ((List.range b).foldl (fun x _ => sh1 x) ((List.range a).foldl (fun x _ => sh0 x) m))

structure Group where
  a : Nat
  b : Nat
  c : Nat
  p : Bool
  deriving Repr, DecidableEq

def gadd (m : Mask) (g : Group) : Mask :=
  (List.range (g.a+1)).foldl (fun ans a =>
    (List.range (g.b+1)).foldl (fun ans b =>
      (List.range (g.c+1)).foldl (fun ans c =>
        if (a+b+c)%2 = g.p.toNat then ans ||| shift m a b c else ans) ans) ans) 0

def sumMask (m : Mask) (gs : List Group) := gs.foldl gadd m
def rect (m : Mask) (a b : Nat) : Mask :=
  (List.range (a+1)).foldl (fun ans i => (List.range (b+1)).foldl (fun ans j => ans ||| shift m i j 0) ans) 0

def W : Mask := 0x40000120020
def W2 : Mask := 0x432
def evenMask : Mask := 0x5a5aa5a55a5aa5a5
def oddMask : Mask := 0xa5a55a5aa5a55a5a

def full (m : Mask) : Bool := m == evenMask || m == oddMask
def full2 (m : Mask) : Bool := m == 0xffff
def oneOrZero (x : Mask) : Bool := (x &&& (x-1)) == 0
def ge31 (m : Mask) : Bool := oneOrZero (evenMask ^^^ m) || oneOrZero (oddMask ^^^ m)

def group (a b c : Nat) (p : Bool) : Group := ⟨a,b,c,p⟩
def pList : List Bool := [false,true]
def u01 p := group 1 1 0 p
def u02 p := group 1 0 1 p
def u12 p := group 0 1 1 p
def c220 p := group 2 2 0 p
def c211 p := group 2 1 1 p
def c221 p := group 2 2 1 p
def c222 p := group 2 2 2 p

def size (g : Group) : Nat := g.a+g.b+g.c
def admissible (g : Group) : Bool :=
  (([g.a,g.b,g.c].filter (· > 0)).length >= 2) &&
  (size g == 2 || (g.a==1 && g.b==1 && g.c==1) || size g >= 4)
def small : List Group := ((List.range 3).flatMap fun a => (List.range 3).flatMap fun b =>
  (List.range 3).flatMap fun c => pList.map fun p => group a b c p).filter admissible
def rich := small.filter (fun g => size g >= 3)
def units := small.filter (fun g => size g == 2)
def oddRich := rich.filter (fun g => size g % 2 == 1)
def evenCap (gs : List Group) : Bool :=
  (gs.foldl (fun s g => s+g.a) 0)%2==0 &&
  (gs.foldl (fun s g => s+g.b) 0)%2==0 &&
  (gs.foldl (fun s g => s+g.c) 0)%2==0

theorem proj_rect : full2 (rect W2 2 2) && full2 (rect W2 3 1) && full2 (rect W2 1 3) := by decide
theorem proj_rect21 : rect W2 2 1 = (0xdffe : Mask) := by decide

theorem proj_group : pList.all (fun p =>
    full2 (rect (gadd W2 (group 1 2 0 p)) 2 0) &&
    full2 (rect (gadd W2 (group 2 2 0 p)) 0 2) &&
    full2 (rect (gadd W2 (group 1 2 0 p)) 1 2) &&
    full2 (rect (gadd W2 (group 2 2 0 p)) 2 0) &&
    full2 (rect (gadd W2 (group 2 2 0 p)) 1 1)) = true := by decide

theorem sixport_even : full (gadd W (c222 false)) = true := by decide
theorem sixport_rich : pList.all (fun p => rich.all (fun d => full (sumMask W [c222 p,d]))) = true := by decide
theorem sixport_unit : pList.all (fun p => units.all (fun d => ge31 (sumMask W [c222 p,d]))) = true := by decide

theorem c221_odd_rich : pList.all (fun p => oddRich.all (fun d => full (sumMask W [c221 p,d]))) = true := by decide

theorem c211_rich_pair : pList.all (fun p => rich.all (fun d =>
    !evenCap [c211 p,d] || full (sumMask W [c211 p,d]) || (p && d == c211 true))) = true := by decide

theorem c211_rich_third : pList.all (fun p => rich.all (fun d => small.all (fun e =>
    let m := sumMask W [c211 p,d,e]
    full m || (ge31 m && !evenCap [c211 p,d,e])))) = true := by decide

theorem c211_even_units : pList.all (fun p => pList.all (fun q => pList.all (fun r => pList.all (fun s =>
    full (sumMask W [c211 p,u01 q,u01 r,u12 s]))))) = true := by decide

theorem c211_diamond_even : pList.all (fun q => pList.all (fun r =>
    full (sumMask W [c211 false,u01 q,u02 r]))) = true := by decide

theorem c211_diamond_extra : pList.all (fun q => pList.all (fun r => units.all (fun e =>
    ge31 (sumMask W [c211 true,u01 q,u02 r,e])))) = true := by decide

def richK := rich.filter (fun g => g.c > 0)
def evenRichK := richK.filter (fun g => size g % 2 == 0)
def oddRichK := richK.filter (fun g => size g % 2 == 1)

theorem c220_rich_pair : pList.all (fun p => richK.all (fun d =>
    !evenCap [c220 p,d] || full (sumMask W [c220 p,d]) ||
    (p && (d == group 0 2 2 true || d == group 2 0 2 true)))) = true := by decide

theorem c220_odd_rich : pList.all (fun p => oddRichK.all (fun d => oddRich.all (fun e =>
    full (sumMask W [c220 p,d,e])))) = true := by decide

theorem c220_even_rich_third : pList.all (fun p => evenRichK.all (fun d => small.all (fun e =>
    let m := sumMask W [c220 p,d,e]
    full m || (ge31 m && !evenCap [c220 p,d,e])))) = true := by decide

theorem c220_unit_triangle : pList.all (fun p => pList.all (fun q =>
    full (sumMask W [c220 p,u01 q,u02 false,u12 false]))) = true := by decide

theorem c220_unit_double : pList.all (fun p => pList.all (fun q => pList.all (fun r =>
    full (sumMask W [c220 p,u02 false,u02 q,u12 false,u12 r])))) = true := by decide

def mainGroups := ((List.range 3).flatMap fun a => (List.range 3).flatMap fun b => pList.map fun p => group a b 2 p).filter (fun g => g.a+g.b > 0)
def mainPair (d e : Group) : Bool := (d.a+e.a)%2 == (d.b+e.b)%2 && d.a+d.b+e.a+e.b >= 4

theorem boundary_high_core : mainGroups.all (fun d => mainGroups.all (fun e =>
    !mainPair d e || !evenCap [d,e] || d.a+e.a < 2 || d.b+e.b < 2 ||
    full (sumMask W [d,e]) || (d.a+e.a==2 && d.b+e.b==2))) = true := by decide

theorem boundary_high_rich : mainGroups.all (fun d => mainGroups.all (fun e =>
    !mainPair d e || pList.all (fun p => full (sumMask W [d,e,c220 p])))) = true := by decide

theorem boundary_high_odd_unit : mainGroups.all (fun d => mainGroups.all (fun e =>
    !mainPair d e || evenCap [d,e] || pList.all (fun p => full (sumMask W [d,e,u01 p])))) = true := by decide

theorem boundary_high_even_units : mainGroups.all (fun d => mainGroups.all (fun e =>
    !mainPair d e || !evenCap [d,e] || pList.all (fun p => pList.all (fun q => full (sumMask W [d,e,u01 p,u01 q]))))) = true := by decide

end StarCore84
