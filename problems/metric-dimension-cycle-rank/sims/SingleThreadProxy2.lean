import Std

namespace SingleThreadProxy2

-- All numbers are integral lengths/distances. The hypotheses are exactly the
-- scalar inequalities from the finite graph metric; no graph axioms are added.

theorem proxy_coordinate (a L d U V : Nat)
    (h : 2*a+d <= L) (hu : U <= d+V) :
    min (a+U) (L-a+V) = a+U := by
  apply Nat.min_eq_left
  omega

theorem slack_one_no_offset (A B C D dist j : Int)
    (hA : A = C+j) (hB : B = D+j)
    (hSupport : A+B <= dist+1) (hTriangle : dist <= C+D)
    (hj : 0 < j) : False := by omega

theorem mate_support (Dxr Dsr Dsx : Nat)
    (hMate : Dxr = 1) (hNotShadow : Dsx <= Dsr) :
    Dxr+Dsx <= Dsr+1 := by omega

theorem transfer_support (a Drx Dsx Drs : Nat)
    (h : Drx+Dsx <= Drs+1) :
    (a+Drx)+Dsx <= (a+Drs)+1 := by omega

theorem central_separation (a e d U V A B : Nat)
    (ha : 1 <= a) (he : e <= 1) (htri : d <= U+V)
    (hCentral : A+B <= d+e) :
    Not ((A,B) = (a+U,a+V)) := by
  intro h
  have hA := congrArg Prod.fst h
  have hB := congrArg Prod.snd h
  simp at hA hB
  omega

theorem left_separation (a t U : Nat) (ht : 0<t) (ht' : t<a) :
    a-t < a+U := by omega

theorem central_shorter (a d e : Nat) (ha : 1 <= a) (he : e <= 1) :
    d+e < d+2*a := by omega

theorem short_thread_support (L D t : Nat)
    (h : L <= D+1) (ht : t<=L) :
    t+(L-t) <= D+1 := by omega

theorem free_mate_separates (A B t L : Nat)
    (hA : 1<=A) (hB : 1<=B) (ht : 1<=t) (ht' : t<L) :
    1 < min (A+t) (B+L-t) := by
  have h1 : 1 < A+t := by omega
  have h2 : 1 < B+L-t := by omega
  omega

theorem reserved_component_budget (n c t I k : Int)
    (hTree : t >= n-(c-1-I)) (hGood : k >= t-I-1) :
    n-k <= c := by omega

end SingleThreadProxy2

#print axioms SingleThreadProxy2.proxy_coordinate
#print axioms SingleThreadProxy2.slack_one_no_offset
#print axioms SingleThreadProxy2.mate_support
#print axioms SingleThreadProxy2.transfer_support
#print axioms SingleThreadProxy2.central_separation
#print axioms SingleThreadProxy2.left_separation
#print axioms SingleThreadProxy2.central_shorter
#print axioms SingleThreadProxy2.short_thread_support
#print axioms SingleThreadProxy2.free_mate_separates
#print axioms SingleThreadProxy2.reserved_component_budget
