import Std
namespace Agent76
/- Arithmetic core of the matroid-rank argument. Rank functions are measured
   on a fixed vertex set and their increments are nonnegative. Every extra
   edge is either internal or cross, so the sum of those two ranks increases
   by at most one; the graphic rank of a connected graph is unchanged. -/
theorem rank_deficit_mono (e i x r e' i' x' : Int)
    (he : e' = e + 1) (hi : i ≤ i') (hx : x ≤ x')
    (hstep : i' - i + (x' - x) ≤ 1) :
    e - i - x - r ≤ e' - i' - x' - r := by omega

theorem rank_extend (e i x r e' i' x' : Int)
    (he : e ≤ e') (hstep : i' - i + (x' - x) ≤ e' - e)
    (hbound : e' ≤ i' + x' + r) : e ≤ i + x + r := by omega

theorem mixed_rank (w e i x r : Int) (hw : 3 ≤ w)
    (he : e ≤ 3*w-6) (hi : i = w-2) (hx : w-1 ≤ x)
    (hr : r = w-1) : e ≤ i+x+r := by omega

theorem one_side_rank (w e : Int) (hw : 2 ≤ w)
    (he : e ≤ 2*w-3) : e ≤ (w-1) + 0 + (w-1) := by omega

theorem two_vertex_rank (e i x : Int) (he : e ≤ 1)
    (hi : 0 ≤ i) (hx : 0 ≤ x) : e ≤ i+x+1 := by omega

theorem union_bounds (e1 i1 x1 r1 e2 i2 x2 r2 : Int)
    (h1 : e1 ≤ i1+x1+r1) (h2 : e2 ≤ i2+x2+r2) :
    e1+e2 ≤ i1+i2+(x1+x2)+(r1+r2) := by omega

/- The exact three-colour construction uses one rooted forest per colour.
   Set R = 2(n+1); edges have length 2R. Marked outgoing leaf arcs have
   offset one. Every other arc with tail depth d has offset n+1-d. -/
def offset (n d : Nat) (marked : Bool) : Nat := if marked then 1 else n+1-d

theorem offset_bounds (n d : Nat) (hd : d < n) (b : Bool) :
    1 ≤ offset n d b ∧ offset n d b < 2*(n+1) := by
  cases b <;> simp [offset] <;> omega

theorem nonmarked_increases (n d : Nat) (hd : d+1 < n) (b : Bool) :
    offset n (d+1) b < offset n d false := by
  cases b <;> simp [offset] <;> omega

theorem two_far (R a b : Nat) (ha : a < R) (hb : b < R) :
    2*R < (2*R-a)+(2*R-b) := by omega

theorem consecutive (R a b : Nat) (ha : a < R) (hab : a < b) :
    2*R < (2*R-a)+b := by omega

theorem coverage (R a d : Nat) (ha : 1 ≤ a) (hd : d ≤ 1) (hr : 1 ≤ R) :
    2*R ≤ (R+a)+(R-d) := by omega

#print axioms rank_deficit_mono
#print axioms rank_extend
#print axioms mixed_rank
#print axioms one_side_rank
#print axioms two_vertex_rank
#print axioms union_bounds
#print axioms offset_bounds
#print axioms nonmarked_increases
#print axioms two_far
#print axioms consecutive
#print axioms coverage
end Agent76
