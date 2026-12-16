import Std

namespace FallingExtrema105

-- All numbers are signed integers; no truncated subtraction is used.
def Good (i j x y h : Int) : Prop := i-j <= h ∧ x-y <= h

def Cap (A B a b : Int) := min (A+a) (B+b)

theorem uniform_relax (i j x y h s t a b : Int)
    (hi : t <= i) (hj : j <= a+s) (hx : 0 <= x) (hy : y <= b)
    (g : Good i j x y h) : Good t (a+s) 0 b h := by
  rcases g with ⟨g1,g2⟩
  exact ⟨by omega, by omega⟩

theorem uniform_cap (A B a b s t : Int) (h : t-s = B-A) :
    B - max (t-(a+s)) (-b) = Cap A B a b := by
  unfold Cap
  omega

theorem cap_upper (A B a b i j x y s t : Int)
    (h : t-s = B-A) (hi : t <= i) (hj : j <= a+s)
    (hx : 0 <= x) (hy : y <= b) :
    B-max (i-j) (x-y) <= Cap A B a b := by
  unfold Cap
  omega

-- A permutation inversion graph has at most s-1 inversion neighbours on
-- the left. The two separation inequalities imply every possible
-- orientation satisfies every degree cap.
theorem maximal_separation (A B d s z i j x y Iz J1 Xz Y1 : Int)
    (hA : A <= s-1) (hd : d <= A+B) (hs : s <= z)
    (hi : i <= Iz) (hj : J1+s-1 <= j) (hx : x <= Xz) (hy : Y1 <= y)
    (hJ : Iz <= J1) (hY : Xz+z-1 <= Y1) :
    d <= B-max (i-j) (x-y) := by omega

-- Necessity follows from the reverse matching with every edge forward,
-- checking s=1 and s=z. These are exactly the two extremal capacities.
theorem separation_necessary (z Iz J1 X1 Yz I1 Jz Xz Y1 : Int)
    (hfirst : z-1 <= (z-1)-max (Iz-J1) (X1-Yz))
    (hlast : z-1 <= 0-max (I1-Jz) (Xz-Y1)) :
    Iz <= J1 ∧ Xz+z-1 <= Y1 := by omega

theorem ambient_threshold (n r z Iz J1 Xz Y1 : Int)
    (hi : z <= Iz) (hj : J1 <= r-z+1) (hx : 0 <= Xz)
    (hy : Y1 <= n-r) (hJ : Iz <= J1) (hY : Xz+z-1 <= Y1) :
    3*z-2 <= n := by omega

-- Consider adjacent upper positions s,s+1 in descending deletion order,
-- matched to t>u. Before deleting either, hU and hT are counts of already
-- removed lower indices below u,t. Current lower index order gives
-- iu-hU < it-hT. The smaller original lower step was deleted first.
theorem swap_adjacent_positions
    (iu it js jt xs xt yu yt hu ht : Int)
    (hj : js+1 <= jt) (hx : xs <= xt) (hy : yu <= yt)
    (hh : hu <= ht) (horder : iu-hu+1 <= it-ht)
    (gfirst : Good iu jt xt yu hu) (gsecond : Good it js xs yt (ht+1)) :
    Good it jt xt yt ht ∧ Good iu js xs yu hu := by
  rcases gfirst with ⟨g1,g2⟩
  rcases gsecond with ⟨g3,g4⟩
  exact ⟨⟨by omega, by omega⟩, ⟨by omega, by omega⟩⟩

-- Adjacent lower values t,t+1 at upper positions i<j. Other lower values
-- are outside the pair, so their removal counts are unchanged by swapping.
-- hJ,hI count removals strictly below t at the two times.
theorem swap_adjacent_values
    (it it1 ji jj xi xj yt yt1 hi hj i j : Int)
    (hJ : ji+(j-i) <= jj) (hI : it+1 <= it1)
    (hX : xi <= xj) (hY : yt <= yt1)
    (hmono : hj <= hi) (hcount : hi-hj <= j-i-1)
    (gfirst : Good it jj xj yt hj)
    (gsecond : Good it1 ji xi yt1 (hi+1)) :
    Good it1 jj xj yt1 hj ∧ Good it ji xi yt hi := by
  rcases gfirst with ⟨g1,g2⟩
  rcases gsecond with ⟨g3,g4⟩
  exact ⟨⟨by omega, by omega⟩, ⟨by omega, by omega⟩⟩

-- The adjacent transposition of k,k+1 has just one inversion.
-- With all other matches diagonal, descending upper deletion is valid
-- exactly when these two extra inequalities hold.
theorem simple_reflection
    (ik ik1 jk jk1 xk xk1 yk yk1 : Int)
    (hi : ik <= ik1) (hj : jk <= jk1) (hx : xk <= xk1) (hy : yk <= yk1)
    (gk : Good ik jk xk yk 0) (gk1 : Good ik1 jk1 xk1 yk1 0) :
    (Good ik1 jk xk yk1 1 ∧ Good ik jk1 xk1 yk 0) ↔
    (ik1 <= jk+1 ∧ xk1 <= yk) := by
  rcases gk with ⟨g1,g2⟩
  rcases gk1 with ⟨g3,g4⟩
  constructor
  · intro h
    rcases h with ⟨⟨h1,h2⟩,⟨h3,h4⟩⟩
    exact ⟨by omega,by omega⟩
  · intro h
    rcases h with ⟨h1,h2⟩
    exact ⟨⟨by omega,by omega⟩,⟨by omega,by omega⟩⟩

-- Lehmer adjacent ascent criterion, using exact decomposition into the
-- next comparison bit and the number of smaller entries in the tail.
theorem ascent_code (a b : Nat) (asc : Bool)
    (h : if asc then a <= b else b < a) : (a <= b) ↔ asc = true := by
  cases asc <;> simp_all <;> omega

-- Count all pairs of weakly increasing code rows of length k, whose
-- alphabet is [0,m-k], with lower row <= upper row. This finite recursion
-- directly enumerates the two rows without generating permutations.
def rowRuns (m : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | k+1, a0, b0 =>
      ((List.range (m+1)).drop a0).foldl (fun acc a =>
        acc + ((List.range (a+1)).drop b0).foldl (fun q b =>
          q + rowRuns m k a b) 0) 0

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

-- Small independent exact checks of the general ballot count used for
-- common-ascent runs. The analytic proof is supplied in the manuscript.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem row_run_counts : (List.range 8).all (fun m =>
    (List.range (m+1)).all (fun k =>
      rowRuns (m-k) k 0 0 * fact k * fact (k+1) * fact (m-k) * fact (m+1-k)
        == fact m * fact (m+1))) = true := by decide

#print axioms uniform_relax
#print axioms uniform_cap
#print axioms cap_upper
#print axioms maximal_separation
#print axioms separation_necessary
#print axioms ambient_threshold
#print axioms swap_adjacent_positions
#print axioms swap_adjacent_values
#print axioms simple_reflection
#print axioms ascent_code
#print axioms row_run_counts

end FallingExtrema105
