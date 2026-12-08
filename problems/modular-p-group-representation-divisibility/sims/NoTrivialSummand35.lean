import Std

/-! Arithmetic companion to A35's no-trivial-summand valuation theorem.
The finite-field identities, formal q-series and valuation arguments are analytic. -/
namespace NoTrivialSummand35

def tri2 (x : Int) : Int := x*(x-1)
def j2 (t : Int) : Int := 2*(t/2)*((t-1)/2)
def base (r H t : Int) : Int := r*(r+1)*H^2-r*H+r*H*t

theorem transfer (D M a x : Int) :
  tri2 (D+x+a)+tri2 (M-x)-tri2 D-tri2 M =
  2*x*(D-M+x)+2*a*(D+x)+tri2 a := by
  unfold tri2
  grind

theorem strip_corner (r H t : Int) :
  tri2 ((r+1)*H+t)+tri2 (r*H) = 2*base r H t+tri2 (H+t) := by
  unfold tri2 base
  grind

theorem shift (x k : Int) :
  j2 (x+2*k)=j2 x+2*k*(x-1)+2*k^2 := by
  unfold j2
  have h1 : (x+2*k)/2=x/2+k := by omega
  have h2 : (x+2*k-1)/2=(x-1)/2+k := by omega
  have h3 : x/2+(x-1)/2=x-1 := by omega
  rw [h1,h2]
  grind

theorem reflected (x : Int) : j2 (-x)=j2 x+2*x := by
  have h := shift x (-x)
  have he : x+2*(-x) = -x := by omega
  rw [he] at h
  grind

theorem balance_grid (r H t a : Int) :
  j2 (2*r*H+t-2*a)+2*r*(H+a)^2 =
    2*base r H t+j2 t+2*(r+1)*a^2-2*(t-1)*a := by
  have h := shift t (r*H-a)
  have he : t+2*(r*H-a)=2*r*H+t-2*a := by grind
  rw [he] at h
  unfold base
  grind

theorem low_gain (r H t a b : Int) :
  j2 (2*r*H+t+a+b)+2*r*(H-a)*(H-b) =
  2*base r H t+j2 (t+a+b)+2*r*a*b := by
  have h := shift (t+a+b) (r*H)
  have he : t+a+b+2*(r*H)=2*r*H+t+a+b := by grind
  rw [he] at h
  unfold base
  grind

theorem high_gain (r H t a b : Int) :
  j2 (2*r*H+t-2-a-b)+2*r*(H+1+a)*(H+1+b) =
  2*base r H t+j2 (t-2-a-b)+2*r*(1+a)*(1+b) := by
  have h := shift (t-2-a-b) (r*H)
  have he : t-2-a-b+2*(r*H)=2*r*H+t-2-a-b := by grind
  rw [he] at h
  unfold base
  grind

theorem gain_reflection (r t a b : Int) :
  j2 (t-2-a-b)+2*r*(1+a)*(1+b) -
  (j2 (t+a+b)+2*r*a*b) = 2*(a+b+1)*(r+2-t) := by
  have h := shift (t+a+b) (-(a+b+1))
  have he : t+a+b+2*(-(a+b+1))=t-2-a-b := by omega
  rw [he] at h
  grind

theorem corner_gain (r t a : Int) :
  (r+1)*(a+1)^2-(t-1)*(a+1)-((r+1)*a^2-(t-1)*a) =
  (r+1)*(2*a+1)-(t-1) := by grind

theorem first_tail_error (H e a : Int) (hH : H>=4) (he : e-2*a>= -4) :
  e+2*(H-a)+3 >= H+2 := by omega

theorem critical_tail_error (H g a b : Int) (hH : H>=8) (hg : g>=2*(a+b))
    (ha : a>=0) (hb : b>=0) :
  g+2*(H-a)+3>=H+10 ∧ g+2*H-a-b+2>=H+10 := by omega

def J (x : Nat) : Nat := (x/2)*((x-1)/2)
def theta (l : Nat) : Int := if l%2=0 then 37 else 138
def tailTerm (l a : Nat) : Int :=
  let b := l-a
  let g := J (5+l)-J 5+3*a*b
  (-1 : Int)^(l+6) * theta (5+l) *
    (2^(g-a)+2^(g-b)-2^(g+a+1)-2^(g+b+1))
def tailRow (l : Nat) : Int := ((List.range (l+1)).map (tailTerm l)).foldl (·+·) 0 % 512

theorem tail_rows : (List.range 9).map tailRow = [236,308,32,192,0,0,0,0,0] := by decide

theorem tail_valuation : (((List.range 9).map tailRow).foldl (·+·) 0)%512=256 := by decide

#print axioms transfer
#print axioms strip_corner
#print axioms shift
#print axioms reflected
#print axioms balance_grid
#print axioms low_gain
#print axioms high_gain
#print axioms gain_reflection
#print axioms corner_gain
#print axioms first_tail_error
#print axioms critical_tail_error
#print axioms tail_rows
#print axioms tail_valuation
end NoTrivialSummand35
