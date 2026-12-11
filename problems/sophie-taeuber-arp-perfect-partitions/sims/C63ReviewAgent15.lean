import Std
namespace Roldan15Review
set_option maxHeartbeats 1500000
abbrev Point := Int × Int
def cross (p q : Point) : Int := p.1*q.2-p.2*q.1
def walk : Point → List Point → Int
  | _, [] => 0
  | p, q::qs => cross p q + walk q qs
def area : List Point → Int
  | [] => 0
  | p::ps => walk p (ps++[p])

def cap (n s : Int) : List Point := [(-n,n-s),(s,n-s),(0,n),(-n,n)]
def rightPos (n s w : Int) : List Point := [(w,-n),(n,-n),(n,0),(s,n-s),(w,n-s)]
def leftPos (n s w : Int) : List Point := [(-n,n-s),(-n,0),(0,-n),(w,-n),(w,n-s)]
def rightNeg (n s w : Int) : List Point := [(w,-n-w),(0,-n),(n,-n),(n,0),(s,n-s),(w,n-s)]
def leftNeg (n s w : Int) : List Point := [(-n,n-s),(-n,0),(w,-n-w),(w,n-s)]

theorem cap_area (n s : Int) : area (cap n s) = (n+s)^2-n^2 := by
  simp [cap,area,walk,cross]; grind

theorem pos_sum (n s w : Int) : area (cap n s)+area (rightPos n s w)+area (leftPos n s w)=6*n^2 := by
  simp [cap,rightPos,leftPos,area,walk,cross]; grind

theorem neg_sum (n s w : Int) : area (cap n s)+area (rightNeg n s w)+area (leftNeg n s w)=6*n^2 := by
  simp [cap,rightNeg,leftNeg,area,walk,cross]; grind

theorem pos_gap (n s w : Int) : area (rightPos n s w)-area (leftPos n s w)=(2*n-s)*(s-4*w) := by
  simp [rightPos,leftPos,area,walk,cross]; grind

theorem neg_gap (n s w : Int) : area (rightNeg n s w)-area (leftNeg n s w)=(2*n-s)*s+2*(-w)*(2*(2*n-s)+w) := by
  simp [rightNeg,leftNeg,area,walk,cross]; grind

-- A Y in the chamber p,q >= 1, p+q < n, with the three ray directions
-- (1,0), (-1,1), (0,-1). The opposite ray class is obtained by inversion.
def ysmall (n p q : Int) : List Point := [(p,q),(n-q,q),(0,n),(p+q-n,n)]
def ylarge (n p q : Int) : List Point := [(p,q),(p+q-n,n),(-n,n),(-n,0),(0,-n),(p,-n)]
def ythird (n p q : Int) : List Point := [(p,q),(p,-n),(n,-n),(n,0),(n-q,q)]

theorem ysum (n p q : Int) : area (ysmall n p q)+area (ylarge n p q)+area (ythird n p q)=6*n^2 := by
  simp [ysmall,ylarge,ythird,area,walk,cross]; grind

theorem ygap (n p q : Int) : area (ylarge n p q)-area (ysmall n p q)=3*(p+q)*(2*n-p-q)+p*(3*p+4*q) := by
  simp [ysmall,ylarge,area,walk,cross]; grind

theorem y_lower (n p q : Int) (hp : 1≤p) (hq : 1≤q) (hd : p+q<n) :
  12*n-5 ≤ area (ylarge n p q)-area (ysmall n p q) := by
  rw [ygap]
  have h1 : 0 ≤ (p-1)*(3*p+4*q-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (p+q-2)*(6*n-3*(p+q)-2) := Int.mul_nonneg (by omega) (by omega)
  grind

-- An independent arithmetic proof of the strict candidate upper bound and
-- lower bound for remote chord lengths. Uses squared floor bounds only.
def absI (x : Int) := max x (-x)
theorem floor_middle (n m : Int) (hn : 2≤n) (hm : 0≤m)
    (h1 : m^2<3*n^2) (h2 : 3*n^2<(m+1)^2) : n<m ∧ 3*n≤2*m ∧ m<2*n := by
  constructor
  · by_cases h : n<m
    · exact h
    have H : 0≤(n-m)*(n+m+2) := Int.mul_nonneg (by omega) (by omega)
    have I : 0≤(n-2)*(2*n+2) := Int.mul_nonneg (by omega) (by omega)
    grind
  constructor
  · by_cases H : n=2
    · by_cases h : 3*n≤2*m
      · exact h
      have I : 0≤(2-m)*(m+4) := Int.mul_nonneg (by omega) (by omega)
      grind
    · by_cases h : 3*n≤2*m
      · exact h
      have I : 0≤(3*n-2*m-1)*(3*n+2*m+3) := Int.mul_nonneg (by omega) (by omega)
      have J : 0≤(n-3)*(3*n+3) := Int.mul_nonneg (by omega) (by omega)
      grind
  · by_cases h : m<2*n
    · exact h
    have H : 0≤(m-2*n)*(m+2*n) := Int.mul_nonneg (by omega) (by omega)
    have I : 0≤n*n := Int.mul_nonneg (by omega) (by omega)
    grind

theorem remote (n m x : Int) (hm : 0≤m) (hx : 0≤x)
    (h1 : m^2<3*n^2) (h2 : 3*n^2<(m+1)^2) (ha : x≠m) (hb : x≠m+1) :
    2*m ≤ absI (x^2-3*n^2) := by
  by_cases H : x<m
  · have I : 0≤(m-1-x)*(m-1+x) := Int.mul_nonneg (by omega) (by omega)
    unfold absI; rw [Int.max_def]; split <;> grind
  · have I : 0≤(x-m-2)*(x+m+2) := Int.mul_nonneg (by omega) (by omega)
    unfold absI; rw [Int.max_def]; split <;> grind

theorem nearest (n m : Int) (hn : 2≤n) (hm : 0≤m)
    (h1 : m^2<3*n^2) (h2 : 3*n^2<(m+1)^2) :
    ∃ x : Int, (x=m ∨ x=m+1) ∧ n<x ∧ x<2*n ∧ absI (x^2-3*n^2)≤m := by
  obtain ⟨hl,hm2,hu⟩ := floor_middle n m hn hm h1 h2
  by_cases H : 3*n^2-m^2≤m
  · refine ⟨m,Or.inl rfl,hl,hu,?_⟩
    unfold absI; rw [Int.max_def]; split <;> grind
  · have I : (m+1)^2-3*n^2≤m := by grind
    have J : m+1<2*n := by
      by_cases K : m+1<2*n
      · exact K
      have E : m+1=2*n := by omega
      have F : 0≤n*(n-2) := Int.mul_nonneg (by omega) (by omega)
      rw [E] at I
      have G : n^2≤m := by grind
      have H2 : 2*n≤n^2 := by grind
      omega
    refine ⟨m+1,Or.inr rfl,by omega,J,?_⟩
    unfold absI; rw [Int.max_def]; split <;> grind

#print axioms cap_area
#print axioms pos_sum
#print axioms neg_sum
#print axioms pos_gap
#print axioms neg_gap
#print axioms ysum
#print axioms ygap
#print axioms y_lower
#print axioms floor_middle
#print axioms remote
#print axioms nearest
end Roldan15Review
