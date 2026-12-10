import Std.Tactic
set_option warningAsError true
namespace MixedExact102

def colors : List Int := [-1,0,1]
def types : List Int := colors

def safe (s : Int) (w : List Int) : Bool :=
  let d := Int.natAbs (w.foldl (· + ·) 0 - s)
  let pm := w.count (-1) % 2
  let pp := w.count 1 % 2
  d == 1 || ((d == 2 || d == 4) && (pm != (if s=1 then 0 else 1) || pp != (if s=(-1) then 0 else 1)))

def eligible (s t a b : Int) : Bool :=
  a != b && colors.any (fun c => safe s [a,b,c] && safe t [a,b,c])

def ordinary (s t a b : Int) : Bool := safe s [a,b] && safe t [a,b]

theorem eligible_fill : types.all (fun s => types.all (fun t => colors.all (fun a => colors.all (fun b =>
  !eligible s t a b || colors.any (fun c => safe s [a,c] && safe t [b,c]))))) = true := by decide

theorem eligible_neutral : types.all (fun s => types.all (fun t => eligible s t (-1) 0 && eligible s t 1 0)) = true := by decide

theorem ordinary_neutral_extreme : ([-1,1] : List Int).all (fun s => ([-1,1] : List Int).all (fun t => ordinary s t 0 0)) = true := by decide

theorem ordinary_neutral_zero : ordinary 0 0 (-1) 0 && ordinary 0 0 1 0 = true := by decide

theorem ordinary_neutral_mixed : ([-1,1] : List Int).all (fun s => ordinary s 0 s s && ordinary s 0 (-s) 0 && ordinary s 0 0 (-s) && ordinary 0 s s s && ordinary 0 s (-s) 0 && ordinary 0 s 0 (-s)) = true := by decide

theorem residue_lift (q r l : Nat) : (q+4*r+8*l)%4=q%4 := by omega

theorem active_signed_parity (a b : Int) : (a+b)%2=(a-b)%2 := by omega

theorem signed_count (F z : Int) (_hF : 0<=F) (hz : -F<=z ∧ z<=F) (hp : (F-z)%2=0) :
  ∃ x y : Int, 0<=x ∧ 0<=y ∧ x+y=F ∧ x-y=z := by
  refine ⟨(F+z)/2,(F-z)/2,?_⟩ <;> omega

theorem return_lift (r R k : Nat) (h1 : r<=R) (h2 : R<=2*r) :
  r+2*k <= R+4*k ∧ R+4*k<=2*(r+2*k) ∧
  2*(r+2*k)-(R+4*k)=2*r-R ∧ (R+4*k)%4=R%4 := by omega

#print axioms eligible_fill
#print axioms eligible_neutral
#print axioms ordinary_neutral_extreme
#print axioms ordinary_neutral_zero
#print axioms ordinary_neutral_mixed
#print axioms residue_lift
#print axioms active_signed_parity
#print axioms signed_count
#print axioms return_lift
end MixedExact102
