import Std

namespace OrdinaryExcess18

-- Terminal-heavy critical-root reduction. The last three deficit
-- coefficients satisfy t <= 1+2p and p <= 1+2q.
theorem terminalBound (e t p q : Int)
    (hcover : t <= 2*(t+e)-2*p-q)
    (h1 : t <= 1+2*p) (h2 : p <= 1+2*q) : t <= 8*e+7 := by
  omega

theorem terminalHighCap (e t : Int)
    (h : 3*(t+1) <= e+2*t) : t <= e-3 := by omega

theorem massBound (e t E : Int)
    (hE : E=e+2*t) (ht : t<=8*e+7) : E<=17*e+14 := by omega

-- Once a tail gap reaches ell*s, all later gaps stay positive,
-- given the two lower inequalities from the nonnegative PLRS recurrence.
theorem positiveBlock (b : Nat -> Int) (ell n F : Nat) (s : Int)
    (hell : 1 <= ell) (hnF : n <= F) (hs : 0 < s)
    (hstart : (ell : Int)*s <= b n)
    (hstep : forall i, n < i -> i <= F -> b (i-1)-s <= b i)
    (htwo : forall i, n+ell <= i -> i <= F -> b (i-1)+b (i-ell)-s <= b i) :
    s <= b F := by
  have hlinear : forall j, n+j<=F -> (ell : Int)*s-(j : Int)*s <= b (n+j) := by
    intro j
    induction j with
    | zero => intro _; simpa using hstart
    | succ j ih =>
      intro hj
      have hp := ih (by omega)
      have hn := hstep (n+j+1) (by omega) (by omega)
      have heq : n+j+1-1=n+j := by omega
      rw [heq] at hn
      have hcast : ((j+1 : Nat) : Int)*s=(j : Int)*s+s := by
        simp [Int.add_mul]
      change (ell : Int)*s-((j+1 : Nat):Int)*s<=b (n+j+1)
      rw [hcast]
      omega
  have hpositive : forall j, n+j<=F -> s<=b (n+j) := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      intro hj
      by_cases hjell : j<ell
      · have hb := hlinear j hj
        have hm : ((j: Int)+1)*s <= (ell:Int)*s :=
          Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
        rw [Int.add_mul, Int.one_mul] at hm
        omega
      · have hj1 : j-1<j := by omega
        have hj2 : j-ell<j := by omega
        have h1 := ih (j-1) hj1 (by omega)
        have h2 := ih (j-ell) hj2 (by omega)
        have heq1 : n+j-1=n+(j-1) := by omega
        have heq2 : n+j-ell=n+(j-ell) := by omega
        have h := htwo (n+j) (by omega) hj
        rw [heq1, heq2] at h
        omega
  have h := hpositive (F-n) (by omega)
  have heq : n+(F-n)=F := by omega
  rwa [heq] at h

-- A late first negative therefore bounds each initial gap via the
-- nonterminal sum excess and arbitrary positive terminal coefficient.
theorem initialCap (N e ell b s x : Int)
    (hN : 1<=N) (he : 2<=e) (hell : 1<=ell)
    (hs : s=N+e-2) (hb : N*b-s<=x) (hx : x<ell*s) :
    b < (ell+1)*(e-1) := by
  have hsn : s<=N*(e-1) := by
    have h := Int.mul_nonneg (show 0<=N-1 by omega) (show 0<=e-2 by omega)
    rw [Int.sub_mul, Int.mul_sub, Int.one_mul] at h
    rw [Int.mul_sub, Int.mul_one]
    omega
  have hmul := Int.mul_le_mul_of_nonneg_left hsn (show 0<=ell+1 by omega)
  rw [Int.add_mul, Int.one_mul] at hmul
  have hlt : N*b < N*((ell+1)*(e-1)) := by
    rw [Int.mul_left_comm N (ell+1) (e-1)]
    omega
  exact Int.lt_of_mul_lt_mul_left hlt (by omega)

#print axioms terminalBound
#print axioms terminalHighCap
#print axioms massBound
#print axioms positiveBlock
#print axioms initialCap

end OrdinaryExcess18
