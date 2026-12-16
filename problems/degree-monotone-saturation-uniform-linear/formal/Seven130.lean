import Std
set_option warningAsError true
namespace Seven130

-- All quantities integral; p=4e-5n is allowed negative.
theorem gap_identity (p H D a EA t sA sC PA L h ec g : Int)
    (hp : 2*p = 2*D + 4*(EA+ec+t) - 4*H + sA+sC-4*L)
    (hh : H=a+h) (ha : 3*a+D=t+2*EA+sA+PA+L)
    (hg : g=4*(ec-h)+3*t+sC-h) :
    2*p-H-D=2*(D-a)+2*EA+g-PA-5*L := by omega

theorem bound_charge (p H D a EA t B PA L K g : Int)
    (hg : 2*p-H-D=2*(D-a)+2*EA+g-PA-5*L)
    (ht : t ≤ 3*a+D) (hc : a-K ≤ EA+t-B)
    (hk : 2*K ≤ a+2) (hD : a ≤ D) (hPA : PA ≤ D-a+4)
    (hEA : 0 ≤ EA) (hL : L ≤ 1)
    (hblocks : 12*g ≥ 12*(t-B)+(H-a)-t-228) :
    24*p-13*(H+D) ≥ -348 := by omega

theorem universal_density (n e p H D L : Int)
    (hp : p=4*e-5*n) (hn : 2*(H+D)=n+p+2*L)
    (h : 24*p-13*(H+D) ≥ -348) (hl : 0 ≤ L) :
    35*e ≥ 47*n-174 := by omega

theorem paired_identity (p H D a EA t sA PA L h ec sC : Int)
    (hp : 2*p = 2*D+4*(EA+ec+t)-4*H+sA+sC-4*L)
    (hh : H=a+h) (ha : 3*a+D=t+2*EA+sA+PA+L) :
    18*p-13*(H+D) = 16*(D-a)+14*EA-2*sA-11*PA-47*L+
      (36*(ec-h)+25*t+9*sC-13*h) := by omega

theorem paired_charge (p H D a EA PA L f : Int)
    (hp : 18*p-13*(H+D) = 16*(D-a)+14*EA-11*PA-47*L+f)
    (hd : a ≤ D) (he : 0 ≤ EA) (hl : L ≤ 1)
    (ha : PA ≤ D-a+4) (hf : -218 ≤ f) :
    18*p-13*(H+D) ≥ -309 := by omega

theorem paired_density (n e p H D L : Int)
    (hp : p=4*e-5*n) (hn : 2*(H+D)=n+p+2*L)
    (h : 18*p-13*(H+D) ≥ -309) (hl : 0 ≤ L) :
    46*e ≥ 64*n-309 := by omega

-- tuple entries (h,t,s,eB) surviving weighted path constraints
abbrev Row := Nat × Nat × Nat × Nat
def rows : List Row := [(1,1,2,0),(1,2,1,0),(1,3,0,0),
 (2,2,2,1),(2,3,1,1),(2,4,0,1),
 (3,3,0,2),(3,3,0,3),(3,3,2,2),(3,4,1,2),(3,5,0,2),
 (4,3,2,3),(4,4,0,4),(4,4,2,3),(4,5,1,3),(4,6,0,3),
 (5,5,0,5),(5,7,0,4)]

def checkRow (r : Row) : Bool :=
 let (h,t,s,eB) := r
 let g : Int := 4*((eB:Int)-h)+3*t+s-h
 let f : Int := 36*((eB:Int)-h)+25*t+9*s-13*h
 decide (12*g ≥ 12*((t:Int)-1)+h-t ∧ (s=0 → f ≥ 0))

theorem row_inequalities : rows.all checkRow = true := by decide

#print axioms gap_identity
#print axioms bound_charge
#print axioms universal_density
#print axioms paired_identity
#print axioms paired_charge
#print axioms paired_density
#print axioms row_inequalities
end Seven130
