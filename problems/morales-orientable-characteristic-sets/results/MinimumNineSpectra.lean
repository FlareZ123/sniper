import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open Lean.Grind
namespace MinimumNineSpectra
-- Exact sign tables indexed by subset bitmask. Only sorted distinct
-- supports are stored; chi extends by alternation.
def masks (p : Nat) : Nat × Nat :=
  match p with
  | 2 => (3121748748016125242495059240731557933424647859945907135628361788848102839659569891162587460984394037240483531264661992423179286280261053293035520, 4361043437467815348637953050583728277076133814398536273607012330864950680677992744464809420553536305201081551024069232053226759226654720)
  | 3 => (3121796383572449216626772609353128764090537212559504780784533115056356547542947866208932708606487866995443989307828680888232134083956651835031552, 43662132184874842699453133350818897182814992036470154220808213885039559819317063679177435308517066066071222484365474153956900864)
  | 5 => (47831802779582008381529277055036709960637062550412390083240264096006895575838106599252585679412524577979646003519127494628442488482480291840, 4361032346789033640672493696245914352817563392877866348815646934417118527106775928706301476040820023390512450273756220804132923687043072)
  | _ => (0,0)
def chi (p a b c d : Nat) : Int :=
  if a==b || a==c || a==d || b==c || b==d || c==d then 0 else
  let i := (1 <<< a) + (1 <<< b) + (1 <<< c) + (1 <<< d)
  let s : Int := if (masks p).1.testBit i then 1 else if (masks p).2.testBit i then -1 else 0
  let n : Nat := (if a>b then 1 else 0)+(if a>c then 1 else 0)+(if a>d then 1 else 0)+
    (if b>c then 1 else 0)+(if b>d then 1 else 0)+(if c>d then 1 else 0)
  if n%2==0 then s else -s

def gp (p x y a b c d : Nat) : Bool :=
  let u := chi p x y a b * chi p x y c d
  let v := -(chi p x y a c * chi p x y b d)
  let w := chi p x y a d * chi p x y b c
  (u==0 && v==0 && w==0) ||
    ((u==1 || v==1 || w==1) && (u == -1 || v == -1 || w == -1))

def sortedQuads : List (Nat × Nat × Nat × Nat) := [
  (0,1,2,3), (0,1,2,4), (0,1,2,5), (0,1,2,6), (0,1,2,7), (0,1,2,8), (0,1,3,4),
  (0,1,3,5), (0,1,3,6), (0,1,3,7), (0,1,3,8), (0,1,4,5), (0,1,4,6), (0,1,4,7),
  (0,1,4,8), (0,1,5,6), (0,1,5,7), (0,1,5,8), (0,1,6,7), (0,1,6,8), (0,1,7,8),
  (0,2,3,4), (0,2,3,5), (0,2,3,6), (0,2,3,7), (0,2,3,8), (0,2,4,5), (0,2,4,6),
  (0,2,4,7), (0,2,4,8), (0,2,5,6), (0,2,5,7), (0,2,5,8), (0,2,6,7), (0,2,6,8),
  (0,2,7,8), (0,3,4,5), (0,3,4,6), (0,3,4,7), (0,3,4,8), (0,3,5,6), (0,3,5,7),
  (0,3,5,8), (0,3,6,7), (0,3,6,8), (0,3,7,8), (0,4,5,6), (0,4,5,7), (0,4,5,8),
  (0,4,6,7), (0,4,6,8), (0,4,7,8), (0,5,6,7), (0,5,6,8), (0,5,7,8), (0,6,7,8),
  (1,2,3,4), (1,2,3,5), (1,2,3,6), (1,2,3,7), (1,2,3,8), (1,2,4,5), (1,2,4,6),
  (1,2,4,7), (1,2,4,8), (1,2,5,6), (1,2,5,7), (1,2,5,8), (1,2,6,7), (1,2,6,8),
  (1,2,7,8), (1,3,4,5), (1,3,4,6), (1,3,4,7), (1,3,4,8), (1,3,5,6), (1,3,5,7),
  (1,3,5,8), (1,3,6,7), (1,3,6,8), (1,3,7,8), (1,4,5,6), (1,4,5,7), (1,4,5,8),
  (1,4,6,7), (1,4,6,8), (1,4,7,8), (1,5,6,7), (1,5,6,8), (1,5,7,8), (1,6,7,8),
  (2,3,4,5), (2,3,4,6), (2,3,4,7), (2,3,4,8), (2,3,5,6), (2,3,5,7), (2,3,5,8),
  (2,3,6,7), (2,3,6,8), (2,3,7,8), (2,4,5,6), (2,4,5,7), (2,4,5,8), (2,4,6,7),
  (2,4,6,8), (2,4,7,8), (2,5,6,7), (2,5,6,8), (2,5,7,8), (2,6,7,8), (3,4,5,6),
  (3,4,5,7), (3,4,5,8), (3,4,6,7), (3,4,6,8), (3,4,7,8), (3,5,6,7), (3,5,6,8),
  (3,5,7,8), (3,6,7,8), (4,5,6,7), (4,5,6,8), (4,5,7,8), (4,6,7,8), (5,6,7,8)
]
def gpRow (p x y : Nat) : Bool := sortedQuads.all fun (a,b,c,d) =>
  if x==a || x==b || x==c || x==d || y==a || y==b || y==c || y==d then true
  else gp p x y a b c d

theorem gp_2_01 : gpRow 2 0 1 = true := by decide
theorem gp_2_02 : gpRow 2 0 2 = true := by decide
theorem gp_2_03 : gpRow 2 0 3 = true := by decide
theorem gp_2_04 : gpRow 2 0 4 = true := by decide
theorem gp_2_05 : gpRow 2 0 5 = true := by decide
theorem gp_2_06 : gpRow 2 0 6 = true := by decide
theorem gp_2_07 : gpRow 2 0 7 = true := by decide
theorem gp_2_08 : gpRow 2 0 8 = true := by decide
theorem gp_2_12 : gpRow 2 1 2 = true := by decide
theorem gp_2_13 : gpRow 2 1 3 = true := by decide
theorem gp_2_14 : gpRow 2 1 4 = true := by decide
theorem gp_2_15 : gpRow 2 1 5 = true := by decide
theorem gp_2_16 : gpRow 2 1 6 = true := by decide
theorem gp_2_17 : gpRow 2 1 7 = true := by decide
theorem gp_2_18 : gpRow 2 1 8 = true := by decide
theorem gp_2_23 : gpRow 2 2 3 = true := by decide
theorem gp_2_24 : gpRow 2 2 4 = true := by decide
theorem gp_2_25 : gpRow 2 2 5 = true := by decide
theorem gp_2_26 : gpRow 2 2 6 = true := by decide
theorem gp_2_27 : gpRow 2 2 7 = true := by decide
theorem gp_2_28 : gpRow 2 2 8 = true := by decide
theorem gp_2_34 : gpRow 2 3 4 = true := by decide
theorem gp_2_35 : gpRow 2 3 5 = true := by decide
theorem gp_2_36 : gpRow 2 3 6 = true := by decide
theorem gp_2_37 : gpRow 2 3 7 = true := by decide
theorem gp_2_38 : gpRow 2 3 8 = true := by decide
theorem gp_2_45 : gpRow 2 4 5 = true := by decide
theorem gp_2_46 : gpRow 2 4 6 = true := by decide
theorem gp_2_47 : gpRow 2 4 7 = true := by decide
theorem gp_2_48 : gpRow 2 4 8 = true := by decide
theorem gp_2_56 : gpRow 2 5 6 = true := by decide
theorem gp_2_57 : gpRow 2 5 7 = true := by decide
theorem gp_2_58 : gpRow 2 5 8 = true := by decide
theorem gp_2_67 : gpRow 2 6 7 = true := by decide
theorem gp_2_68 : gpRow 2 6 8 = true := by decide
theorem gp_2_78 : gpRow 2 7 8 = true := by decide
theorem gp_3_01 : gpRow 3 0 1 = true := by decide
theorem gp_3_02 : gpRow 3 0 2 = true := by decide
theorem gp_3_03 : gpRow 3 0 3 = true := by decide
theorem gp_3_04 : gpRow 3 0 4 = true := by decide
theorem gp_3_05 : gpRow 3 0 5 = true := by decide
theorem gp_3_06 : gpRow 3 0 6 = true := by decide
theorem gp_3_07 : gpRow 3 0 7 = true := by decide
theorem gp_3_08 : gpRow 3 0 8 = true := by decide
theorem gp_3_12 : gpRow 3 1 2 = true := by decide
theorem gp_3_13 : gpRow 3 1 3 = true := by decide
theorem gp_3_14 : gpRow 3 1 4 = true := by decide
theorem gp_3_15 : gpRow 3 1 5 = true := by decide
theorem gp_3_16 : gpRow 3 1 6 = true := by decide
theorem gp_3_17 : gpRow 3 1 7 = true := by decide
theorem gp_3_18 : gpRow 3 1 8 = true := by decide
theorem gp_3_23 : gpRow 3 2 3 = true := by decide
theorem gp_3_24 : gpRow 3 2 4 = true := by decide
theorem gp_3_25 : gpRow 3 2 5 = true := by decide
theorem gp_3_26 : gpRow 3 2 6 = true := by decide
theorem gp_3_27 : gpRow 3 2 7 = true := by decide
theorem gp_3_28 : gpRow 3 2 8 = true := by decide
theorem gp_3_34 : gpRow 3 3 4 = true := by decide
theorem gp_3_35 : gpRow 3 3 5 = true := by decide
theorem gp_3_36 : gpRow 3 3 6 = true := by decide
theorem gp_3_37 : gpRow 3 3 7 = true := by decide
theorem gp_3_38 : gpRow 3 3 8 = true := by decide
theorem gp_3_45 : gpRow 3 4 5 = true := by decide
theorem gp_3_46 : gpRow 3 4 6 = true := by decide
theorem gp_3_47 : gpRow 3 4 7 = true := by decide
theorem gp_3_48 : gpRow 3 4 8 = true := by decide
theorem gp_3_56 : gpRow 3 5 6 = true := by decide
theorem gp_3_57 : gpRow 3 5 7 = true := by decide
theorem gp_3_58 : gpRow 3 5 8 = true := by decide
theorem gp_3_67 : gpRow 3 6 7 = true := by decide
theorem gp_3_68 : gpRow 3 6 8 = true := by decide
theorem gp_3_78 : gpRow 3 7 8 = true := by decide
theorem gp_5_01 : gpRow 5 0 1 = true := by decide
theorem gp_5_02 : gpRow 5 0 2 = true := by decide
theorem gp_5_03 : gpRow 5 0 3 = true := by decide
theorem gp_5_04 : gpRow 5 0 4 = true := by decide
theorem gp_5_05 : gpRow 5 0 5 = true := by decide
theorem gp_5_06 : gpRow 5 0 6 = true := by decide
theorem gp_5_07 : gpRow 5 0 7 = true := by decide
theorem gp_5_08 : gpRow 5 0 8 = true := by decide
theorem gp_5_12 : gpRow 5 1 2 = true := by decide
theorem gp_5_13 : gpRow 5 1 3 = true := by decide
theorem gp_5_14 : gpRow 5 1 4 = true := by decide
theorem gp_5_15 : gpRow 5 1 5 = true := by decide
theorem gp_5_16 : gpRow 5 1 6 = true := by decide
theorem gp_5_17 : gpRow 5 1 7 = true := by decide
theorem gp_5_18 : gpRow 5 1 8 = true := by decide
theorem gp_5_23 : gpRow 5 2 3 = true := by decide
theorem gp_5_24 : gpRow 5 2 4 = true := by decide
theorem gp_5_25 : gpRow 5 2 5 = true := by decide
theorem gp_5_26 : gpRow 5 2 6 = true := by decide
theorem gp_5_27 : gpRow 5 2 7 = true := by decide
theorem gp_5_28 : gpRow 5 2 8 = true := by decide
theorem gp_5_34 : gpRow 5 3 4 = true := by decide
theorem gp_5_35 : gpRow 5 3 5 = true := by decide
theorem gp_5_36 : gpRow 5 3 6 = true := by decide
theorem gp_5_37 : gpRow 5 3 7 = true := by decide
theorem gp_5_38 : gpRow 5 3 8 = true := by decide
theorem gp_5_45 : gpRow 5 4 5 = true := by decide
theorem gp_5_46 : gpRow 5 4 6 = true := by decide
theorem gp_5_47 : gpRow 5 4 7 = true := by decide
theorem gp_5_48 : gpRow 5 4 8 = true := by decide
theorem gp_5_56 : gpRow 5 5 6 = true := by decide
theorem gp_5_57 : gpRow 5 5 7 = true := by decide
theorem gp_5_58 : gpRow 5 5 8 = true := by decide
theorem gp_5_67 : gpRow 5 6 7 = true := by decide
theorem gp_5_68 : gpRow 5 6 8 = true := by decide
theorem gp_5_78 : gpRow 5 7 8 = true := by decide
theorem all_sorted_gp_2 : gpRow 2 0 1 = true ∧ gpRow 2 0 2 = true ∧ gpRow 2 0 3 = true ∧ gpRow 2 0 4 = true ∧ gpRow 2 0 5 = true ∧ gpRow 2 0 6 = true ∧ gpRow 2 0 7 = true ∧ gpRow 2 0 8 = true ∧ gpRow 2 1 2 = true ∧ gpRow 2 1 3 = true ∧ gpRow 2 1 4 = true ∧ gpRow 2 1 5 = true ∧ gpRow 2 1 6 = true ∧ gpRow 2 1 7 = true ∧ gpRow 2 1 8 = true ∧ gpRow 2 2 3 = true ∧ gpRow 2 2 4 = true ∧ gpRow 2 2 5 = true ∧ gpRow 2 2 6 = true ∧ gpRow 2 2 7 = true ∧ gpRow 2 2 8 = true ∧ gpRow 2 3 4 = true ∧ gpRow 2 3 5 = true ∧ gpRow 2 3 6 = true ∧ gpRow 2 3 7 = true ∧ gpRow 2 3 8 = true ∧ gpRow 2 4 5 = true ∧ gpRow 2 4 6 = true ∧ gpRow 2 4 7 = true ∧ gpRow 2 4 8 = true ∧ gpRow 2 5 6 = true ∧ gpRow 2 5 7 = true ∧ gpRow 2 5 8 = true ∧ gpRow 2 6 7 = true ∧ gpRow 2 6 8 = true ∧ gpRow 2 7 8 = true :=
  ⟨gp_2_01, gp_2_02, gp_2_03, gp_2_04, gp_2_05, gp_2_06, gp_2_07, gp_2_08, gp_2_12, gp_2_13, gp_2_14, gp_2_15, gp_2_16, gp_2_17, gp_2_18, gp_2_23, gp_2_24, gp_2_25, gp_2_26, gp_2_27, gp_2_28, gp_2_34, gp_2_35, gp_2_36, gp_2_37, gp_2_38, gp_2_45, gp_2_46, gp_2_47, gp_2_48, gp_2_56, gp_2_57, gp_2_58, gp_2_67, gp_2_68, gp_2_78⟩
#print axioms all_sorted_gp_2
theorem all_sorted_gp_3 : gpRow 3 0 1 = true ∧ gpRow 3 0 2 = true ∧ gpRow 3 0 3 = true ∧ gpRow 3 0 4 = true ∧ gpRow 3 0 5 = true ∧ gpRow 3 0 6 = true ∧ gpRow 3 0 7 = true ∧ gpRow 3 0 8 = true ∧ gpRow 3 1 2 = true ∧ gpRow 3 1 3 = true ∧ gpRow 3 1 4 = true ∧ gpRow 3 1 5 = true ∧ gpRow 3 1 6 = true ∧ gpRow 3 1 7 = true ∧ gpRow 3 1 8 = true ∧ gpRow 3 2 3 = true ∧ gpRow 3 2 4 = true ∧ gpRow 3 2 5 = true ∧ gpRow 3 2 6 = true ∧ gpRow 3 2 7 = true ∧ gpRow 3 2 8 = true ∧ gpRow 3 3 4 = true ∧ gpRow 3 3 5 = true ∧ gpRow 3 3 6 = true ∧ gpRow 3 3 7 = true ∧ gpRow 3 3 8 = true ∧ gpRow 3 4 5 = true ∧ gpRow 3 4 6 = true ∧ gpRow 3 4 7 = true ∧ gpRow 3 4 8 = true ∧ gpRow 3 5 6 = true ∧ gpRow 3 5 7 = true ∧ gpRow 3 5 8 = true ∧ gpRow 3 6 7 = true ∧ gpRow 3 6 8 = true ∧ gpRow 3 7 8 = true :=
  ⟨gp_3_01, gp_3_02, gp_3_03, gp_3_04, gp_3_05, gp_3_06, gp_3_07, gp_3_08, gp_3_12, gp_3_13, gp_3_14, gp_3_15, gp_3_16, gp_3_17, gp_3_18, gp_3_23, gp_3_24, gp_3_25, gp_3_26, gp_3_27, gp_3_28, gp_3_34, gp_3_35, gp_3_36, gp_3_37, gp_3_38, gp_3_45, gp_3_46, gp_3_47, gp_3_48, gp_3_56, gp_3_57, gp_3_58, gp_3_67, gp_3_68, gp_3_78⟩
#print axioms all_sorted_gp_3
theorem all_sorted_gp_5 : gpRow 5 0 1 = true ∧ gpRow 5 0 2 = true ∧ gpRow 5 0 3 = true ∧ gpRow 5 0 4 = true ∧ gpRow 5 0 5 = true ∧ gpRow 5 0 6 = true ∧ gpRow 5 0 7 = true ∧ gpRow 5 0 8 = true ∧ gpRow 5 1 2 = true ∧ gpRow 5 1 3 = true ∧ gpRow 5 1 4 = true ∧ gpRow 5 1 5 = true ∧ gpRow 5 1 6 = true ∧ gpRow 5 1 7 = true ∧ gpRow 5 1 8 = true ∧ gpRow 5 2 3 = true ∧ gpRow 5 2 4 = true ∧ gpRow 5 2 5 = true ∧ gpRow 5 2 6 = true ∧ gpRow 5 2 7 = true ∧ gpRow 5 2 8 = true ∧ gpRow 5 3 4 = true ∧ gpRow 5 3 5 = true ∧ gpRow 5 3 6 = true ∧ gpRow 5 3 7 = true ∧ gpRow 5 3 8 = true ∧ gpRow 5 4 5 = true ∧ gpRow 5 4 6 = true ∧ gpRow 5 4 7 = true ∧ gpRow 5 4 8 = true ∧ gpRow 5 5 6 = true ∧ gpRow 5 5 7 = true ∧ gpRow 5 5 8 = true ∧ gpRow 5 6 7 = true ∧ gpRow 5 6 8 = true ∧ gpRow 5 7 8 = true :=
  ⟨gp_5_01, gp_5_02, gp_5_03, gp_5_04, gp_5_05, gp_5_06, gp_5_07, gp_5_08, gp_5_12, gp_5_13, gp_5_14, gp_5_15, gp_5_16, gp_5_17, gp_5_18, gp_5_23, gp_5_24, gp_5_25, gp_5_26, gp_5_27, gp_5_28, gp_5_34, gp_5_35, gp_5_36, gp_5_37, gp_5_38, gp_5_45, gp_5_46, gp_5_47, gp_5_48, gp_5_56, gp_5_57, gp_5_58, gp_5_67, gp_5_68, gp_5_78⟩
#print axioms all_sorted_gp_5

variable {F : Type} [Field F]
-- The seven nonbasis determinant equations in an arbitrary normalized field representation.
theorem obstruction2 (e f g h k u t : F) (ht : t ≠ 0) (hh : h ≠ 0)
    (h1 : 1-e=0) (h2 : -f+u=0) (h3 : -k+t=0) (h4 : u+h=0)
    (h5 : -h*e+k-1=0) (h6 : f*h+g-h=0) (h7 : -f*t-u*g*e+g*t=0) :
    (2:F)=0 := by
  have he : e=1 := by grind
  have hk : k=t := by grind
  have hht : h=t-1 := by grind
  have hf : f=1-t := by grind
  have hu : u=1-t := by grind
  have hg : g=t*(t-1) := by grind
  have hprod : (2:F)*t*t*(t-1)=0 := by grind
  have htn : t-1 ≠ 0 := by grind
  grind
#print axioms obstruction2

-- All determinants used after the basis support fixes the three equal coordinates.
theorem obstruction3 (f g h k l m : F) (hf : f ≠ 0) (hh : h ≠ 0) (hk : k ≠ 0)
    (h1 : m=l*f) (h2 : h=g*l) (h3 : g=k*(1-f)) (h4 : m=(1-g)*f)
    (h5 : g*l*f-g*m+g-1+h*m-h-l*f-l*g+l+m=0)
    (h6 : h*m+k*g-k*m-l*g=0) : (3:F)=0 := by
  have hl : l=1-g := by
    have he : (l-(1-g))*f=0 := by grind
    grind
  have hprod : h*(m-2)=0 := by grind
  have hm : m=2 := by grind
  have hhk : h=k*(l-2) := by grind
  have hz : (3:F)*k=0 := by grind
  grind
#print axioms obstruction3

-- Nine normalized nonbasis equations for the characteristic-five witness.
theorem obstruction5 (e f g j t : F) (ht : t ≠ 0)
    (h1 : f=e*t) (h2 : g= -(e*t)) (h3 : j=1-t+e*t)
    (h4 : f*t-g*t+t=0) (h5 : e*g-e+f-g=0)
    (h6 : -e*j-e*f+f*j=0) : (5:F)=0 := by
  have hprod : ((2:F)*f+1)*t=0 := by grind
  have hf : (2:F)*f+1=0 := by grind
  have he : e= -(2:F) := by
    have hx : e*f+e=2*f := by grind
    have hy : e=4*f := by grind
    grind
  have ht4 : (4:F)*t=1 := by grind
  have hj : j=t := by grind
  have hnon : (2:F) ≠ 0 := by grind
  have hq : (2:F)*t*(1+t)=0 := by grind
  have htneg : t= -1 := by grind
  grind
#print axioms obstruction5
end MinimumNineSpectra
