import Std

/- Arithmetic for a new signed-class mixed two-port star theorem. The
   graph decomposition, gluing and parity-factor theorem are analytic. -/
namespace PaletteMixedStar36

def mag (t : Int) : Int := if 0 <= t then t else -t

-- In the deficit formula, slack includes free-vertex correction or the
-- cut reserve; k retained positive edges contribute when both pins are adverse.
theorem adjacent_budget (eta slack M B e C k : Int)
    (he : eta % 2 = 0) (he0 : 0 <= e)
    (hM : M <= slack + 3) (hB : B <= slack + 2*k + 3)
    (h : 2*eta >= slack + 2*e + C)
    (hc : -M <= C ∨ (k <= e ∧ -B <= C)) : 0 <= eta := by
  omega

-- a,b are the fixed incidence-spin contributions; lam is residual cut size.
-- Rows: negative loop, positive loop, negative pair to other pin,
-- positive pair to other pin, pair to a free original.
theorem forced_residual_table (s a b lam : Int)
    (hs : s = -2 ∨ s = 2)
    (h : (lam = 4 ∧ a = 0 ∧ b = 0) ∨
         (lam = 4 ∧ a = -s ∧ b = 0) ∨
         (lam = 3 ∧ 2*a = -s ∧ 2*b = s) ∨
         (lam = 3 ∧ 2*a = -s ∧ 2*b = -s) ∨
         (lam = 3 ∧ 2*a = -s ∧ b = 0)) :
    let t := s-a
    let u := s-b
    ((0 <= t ∧ 0 <= u) ∨ (t <= 0 ∧ u <= 0)) ∧
    mag t <= lam ∧ mag u <= lam ∧ mag t + mag u <= lam+3 := by
  dsimp [mag]
  omega

theorem pin_degree (d p s f h : Int) (hp : 0 <= p ∧ p <= 1)
    (hs : s%4 = (2*p-d)%4) (hfit : -(d-h) <= s-f ∧ s-f <= d-h)
    (hh : (f+h)%2 = 0) :
    ∃ r : Int, 0 <= r ∧ r <= d-h ∧
      r%2 = (p-(f+h)/2)%2 ∧ 2*r-(d-h) = s-f := by
  refine ⟨(d-h+s-f)/2, ?_⟩
  omega

theorem mixed_degree_spin (d e s : Int) (hd : (d-e)%4=2)
    (hs : s=-2 ∨ s=2) : (2*d+s-(2*e+s))%8=4 := by omega

theorem forced_external_bit (d e s sigma : Int) (hd : (d-e)%4=0)
    (hs : s=-2 ∨ s=2) (hb : sigma=-1 ∨ sigma=1) :
    (2*d+s-(2*e+2*sigma))%8=4 ↔ 2*sigma = -s := by omega

-- Tight two-vertex signed class: offsets u,v absorb degrees and negative
-- loops, and v includes the negative nonloop multiplicity. Contributions
-- of counts A,B are A+B at one end and A-B at the other.
theorem tight_mixed_separation (p q u v c : Int)
    (hp : 1 <= p) (hq : 1 <= q) (hc : (u-v)%2=0) :
    ∃ a b : Int, 0 <= a ∧ a <= p ∧ 0 <= b ∧ b <= q ∧
      (u+a+b)%2=c%2 ∧ (v+a-b)%2=c%2 ∧
      (u+a+b-(v+a-b))%4=2 := by
  let b := ((2-u+v)/2)%2
  let a := (c-u-b)%2
  refine ⟨a,b,?_⟩
  dsimp [a,b]
  omega

theorem tight_large_mixed_targets (p q u v x y : Int)
    (hp : 1 <= p) (hq : 1 <= q) (hl : 3 <= p ∨ 3 <= q)
    (hc : (x-y-u+v)%2=0) :
    ∃ a b : Int, 0 <= a ∧ a <= p ∧ 0 <= b ∧ b <= q ∧
      (u+a+b)%4=x%4 ∧ (v+a-b)%4=y%4 := by
  let b := ((x-y-u+v)/2)%2
  let a := (x-u-b)%2
  have ha : 0 <= a ∧ a <= 1 := by dsimp [a]; omega
  have hb : 0 <= b ∧ b <= 1 := by dsimp [b]; omega
  have hdiff : (u-v+2*b)%4=(x-y)%4 := by dsimp [b]; omega
  have hpar : (x-u-a-b)%2=0 := by dsimp [a]; omega
  by_cases h0 : (x-u-a-b)%4=0
  · exact ⟨a,b,by omega⟩
  · rcases hl with hL | hL
    · exact ⟨a+2,b,by omega⟩
    · exact ⟨a,b+2,by omega⟩

-- One positive loop provides independent high-bit freedom once the
-- nonloop counts span four consecutive values.
theorem tight_loop_left_targets (p q u v x y : Int)
    (hp : 0 <= p) (hq : 0 <= q) (hn : 3 <= p+q)
    (hc : (x-y-u+v)%2=0) :
    ∃ a b j : Int, 0 <= a ∧ a <= p ∧ 0 <= b ∧ b <= q ∧
      0 <= j ∧ j <= 1 ∧ (u+a+b+2*j)%4=x%4 ∧
      (v+a-b)%4=y%4 := by
  let h := (y-v+q)%4-q
  let a := if 0 <= h then h else 0
  let b := if 0 <= h then 0 else -h
  let j := ((x-u-a-b)/2)%2
  refine ⟨a,b,j,?_⟩
  dsimp [j,a,b,h]
  split <;> omega

theorem tight_loop_right_targets (p q u v x y : Int)
    (hp : 0 <= p) (hq : 0 <= q) (hn : 3 <= p+q)
    (hc : (x-y-u+v)%2=0) :
    ∃ a b j : Int, 0 <= a ∧ a <= p ∧ 0 <= b ∧ b <= q ∧
      0 <= j ∧ j <= 1 ∧ (u+a+b)%4=x%4 ∧
      (v+a-b+2*j)%4=y%4 := by
  let h := (x-u)%4
  let a := if h <= p then h else p
  let b := h-a
  let j := ((y-v-a+b)/2)%2
  refine ⟨a,b,j,?_⟩
  dsimp [j,b,a,h]
  split <;> omega

-- The sole mixed zero-middle exception: two positive and two negative
-- pairs, no positive loops, opposite ambient residues. A proper internal
-- comparison forces both group counts to be one and both spins zero.
theorem double_group_rigid (n1 n2 a b : Int)
    (ha : 0 <= a ∧ a <= 2) (hb : 0 <= b ∧ b <= 2)
    (hres : n1%2 ≠ n2%2) (hc : (2+2*n1+a+b)%2=0)
    (hproper : (2+2*n1+a+b-(4+2*n2+a-b))%4=2) :
    a=1 ∧ b=1 ∧ (2+2*n1+a+b)%4=(2*n1)%4 ∧
      (4+2*n2+a-b)%4=(2*n2)%4 := by omega

theorem double_group_equal (n1 n2 x : Int)
    (he : n1%2=n2%2) (hx : x%2=0) :
    ∃ a b : Int, 0<=a ∧ a<=2 ∧ 0<=b ∧ b<=2 ∧
      (2+2*n1+a+b)%4=x%4 ∧
      (2+2*n1+a+b-(4+2*n2+a-b))%4=2 := by
  refine ⟨(x-2-2*n1)%4,0,?_⟩
  omega

theorem pure_pair_targets (p u v x : Int) (hp : 3 <= p) :
    ∃ a : Int, 0<=a ∧ a<=p ∧ (u+a)%4=x%4 ∧
      ((u+a)-(v+a))%4=(u-v)%4 := by
  exact ⟨(x-u)%4,by omega⟩

-- Residue representatives make the exact bounded-count test constant-size.
theorem count_truncate (a n : Int) (ha : 0<=a ∧ a<=n) :
    0 <= a%4 ∧ a%4 <= n ∧ a%4 <= 3 := by omega

theorem loop_truncate (a n : Int) (ha : 0<=a ∧ a<=n) :
    0 <= a%2 ∧ a%2 <= n ∧ a%2 <= 1 ∧ (2*(a%2))%4=(2*a)%4 := by omega

#print axioms adjacent_budget
#print axioms forced_residual_table
#print axioms pin_degree
#print axioms mixed_degree_spin
#print axioms forced_external_bit
#print axioms tight_mixed_separation
#print axioms tight_large_mixed_targets
#print axioms tight_loop_left_targets
#print axioms tight_loop_right_targets
#print axioms double_group_rigid
#print axioms double_group_equal
#print axioms pure_pair_targets
#print axioms count_truncate
#print axioms loop_truncate
end PaletteMixedStar36
