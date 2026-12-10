import Std.Tactic

-- The all-parameter certificate uses affine forms a*j+b. The finite
-- list checks all ceiling margins; this lemma lifts each to j >= 125.
theorem affine_margin_all (a b j : Int) (ha : 0 <= a)
    (hb : 0 <= a * 125 + b) (hj : 125 <= j) : 0 <= a*j+b := by
  have h := Int.mul_nonneg ha (show 0 <= j-125 by omega)
  rw [Int.mul_sub] at h
  omega

-- The relevant bounded-parameter arithmetic is exact, without native_decide.
def ceilQ (a b : Int) : Int := -((-a) / b)
def S (i : Int) : Int × Int :=
  if i = 0 then (0,0) else (5*i,ceilQ (7*i-17) 16)
def T (l : Int) : Int × Int :=
  if l = 0 then (0,0) else (16*l-2,ceilQ (7*l-34) 5)
def at0 (p : Int × Int) : Int := p.1*125+p.2

def pos (p : Int × Int) : Bool := decide (0 <= p.1 ∧ 0 <= at0 p)
def shared5 (h i l : Int) : Int × Int :=
  ((S i).1+80*h+7*(T l).1-104,(S i).2+7*h+7*(T l).2+37)
def shared6 (h i l : Int) : Int × Int :=
  (29*((S i).1+80*h)+(T l).1-93,29*((S i).2+7*h)+(T l).2+15)
def cap (p : Int × Int) : Int := ceilQ (at0 p) (160*125+14)
def ceilValid (p : Int × Int) : Bool :=
  let c := cap p
  pos (p.1-(c-1)*160,p.2-(c-1)*14-1) &&
  pos (c*160-p.1,c*14-p.2)
def floorValid (p : Int × Int) (i : Int) : Bool :=
  pos (p.1-i*80,p.2-i*7) && pos ((i+1)*80-p.1,(i+1)*7-p.2-1)
def ints (n : Nat) : List Int := (List.range n).map Int.ofNat

def validCell (h i l : Int) : Bool :=
  let a := shared5 h i l
  let b := shared6 h i l
  let gain := i+l+15*h-cap a-cap b
  ceilValid a && ceilValid b &&
  if h=1 ∧ i=16 ∧ l=5 then decide (gain=3 ∧ cap b=29)
  else decide (gain <= 2)

theorem all_corner_margins :
  (ints 2).all (fun h => (ints 17).all (fun i => (ints 6).all (fun l => validCell h i l))) = true := by decide

theorem private_floor_margins :
  (ints 17).all (fun i => floorValid (16*(S i).1,16*(S i).2+17) i) = true ∧
  (ints 6).all (fun l => floorValid (5*(T l).1+10,5*(T l).2+34) l) = true := by decide

theorem power_and_defect (j : Int) :
    (155*j-18)+1+(78*j-4)+0+4+28+3 = 233*j+14 ∧
    35+(160*j+13)+(20*j+69)+(160*j+13)+(104*j-37)+(93*j-15)-3*(160*j+14)+1=57*j+37 := by omega

theorem t_bound_margin (j : Int) (hj : 125 <= j) :
    6*(160*j+14)-10*(78*j+2)-(20*j+69)>0 := by omega

theorem early_below_R (j : Int) (hj : 125 <= j) :
    233*j+14 < 3*(80*j+7)-2 := by omega

#print axioms affine_margin_all
#print axioms all_corner_margins
#print axioms private_floor_margins
#print axioms power_and_defect
#print axioms t_bound_margin
#print axioms early_below_R
