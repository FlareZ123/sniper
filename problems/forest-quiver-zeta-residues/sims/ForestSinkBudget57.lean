import Std

/- Integer core of the sink-budget obstruction. The graph-to-face and
   cyclotomic valuation reductions are analytic inputs, not axioms here. -/
namespace ForestSinkBudget57

def isSink (d : Int) : Int := if d = 0 then 1 else 0

theorem localQuotient (a t d z : Int)
    (ha : 0 < a) (ht : a < t) (hd : 0 ≤ d)
    (hmax : a * (d - 1) < 2 * t)
    (hp : 0 < a * (d - 1) + t * z) :
    2 - d - isSink d ≤ z := by
  have ht0 : 0 ≤ t := by omega
  by_cases h0 : d = 0
  · subst d
    simp [isSink] at hp ⊢
    by_cases hz : 1 ≤ z
    · exact hz
    · have hzz : z ≤ 0 := by omega
      have hmul := Int.mul_nonpos_of_nonneg_of_nonpos ht0 hzz
      omega
  by_cases h1 : d = 1
  · subst d
    simp [isSink] at hp ⊢
    by_cases hz : 1 ≤ z
    · exact hz
    · have hzz : z ≤ 0 := by omega
      have hmul := Int.mul_nonpos_of_nonneg_of_nonpos ht0 hzz
      omega
  by_cases h2 : d = 2
  · subst d
    simp [isSink] at hp ⊢
    by_cases hz : 0 ≤ z
    · exact hz
    · have hzz : z ≤ -1 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hzz ht0
      simp at hmul
      omega
  · have hd3 : 3 ≤ d := by omega
    simp [isSink, h0]
    by_cases hz : -1 ≤ z
    · omega
    · have hzz : z ≤ -2 := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hzz ht0
      omega

theorem localMass (a t d z : Int)
    (ha : 0 < a) (ht : a < t) (hd : 0 ≤ d)
    (hmax : a * (d - 1) < 2 * t)
    (hp : 0 < a * (d - 1) + t * z) :
    t - (t-a)*(d-1) - t*isSink d ≤ a*(d-1)+t*z := by
  have h := localQuotient a t d z ha ht hd hmax hp
  have ht0 : 0 ≤ t := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left h ht0
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_one] at hmul ⊢
  omega

structure Block where
  degree : Int
  mass : Int
  marked : Bool

def sumMass : List Block → Int
  | [] => 0
  | b::bs => b.mass + sumMass bs

def sumDelta : List Block → Int
  | [] => 0
  | b::bs => b.degree - 1 + sumDelta bs

def sinkCount : List Block → Int
  | [] => 0
  | b::bs => isSink b.degree + sinkCount bs

theorem listCharge (a t : Int) (bs : List Block)
    (h : ∀ b ∈ bs, t - (t-a)*(b.degree-1) - t*isSink b.degree ≤ b.mass) :
    t*(bs.length : Int) - (t-a)*sumDelta bs - t*sinkCount bs ≤ sumMass bs := by
  induction bs with
  | nil => simp [sumMass, sumDelta, sinkCount]
  | cons b bs ih =>
    have hb := h b (by simp)
    have hbs : ∀ x ∈ bs, t - (t-a)*(x.degree-1) - t*isSink x.degree ≤ x.mass := by
      intro x hx
      exact h x (by simp [hx])
    have hi := ih hbs
    simp only [List.length_cons, Int.natCast_succ, sumMass, sumDelta,
      sinkCount, Int.mul_add, Int.mul_one] at *
    omega

/-- Each zero component and each positive sink block uses a distinct
    original sink. `S` is the total number of original sinks; `s=Z-1`. -/
theorem sinkCharge (a t G g0 s S mass : Int)
    (_ha : 0 ≤ a) (ht : 0 ≤ t) (_hs : 0 ≤ s)
    (hcount : g0+s+1 ≤ S)
    (hmass : t*G - (t-a)*s - t*g0 ≤ mass) :
    t*(G-S+1)+a*s ≤ mass := by
  have hmul := Int.mul_le_mul_of_nonneg_left hcount ht
  simp only [Int.mul_add, Int.mul_one, Int.mul_sub, Int.sub_mul] at hmul hmass ⊢
  omega

theorem sinkFaceBound (a t k U N G g0 s S mass : Int)
    (ha : 0 ≤ a) (hk : 0 < k) (ht : k < t) (hs : 0 ≤ s)
    (hcount : g0+s+1 ≤ S)
    (hmass : t*G - (t-a)*s - t*g0 ≤ mass)
    (hstrict : mass < k*U)
    (hgrid : k*(U-1) = t*N) :
    G-1 ≤ N+S-2 := by
  have ht0 : 0 ≤ t := by omega
  have hc := sinkCharge a t G g0 s S mass ha ht0 hs hcount hmass
  have hnon := Int.mul_nonneg ha hs
  by_cases hg0 : G-1 ≤ N+S-2
  · exact hg0
  · have hg : N+1 ≤ G-S+1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hg ht0
    simp only [Int.mul_add, Int.mul_one, Int.mul_sub] at hm hgrid hc
    omega

/-- The block marker is true precisely when the original block contains
    at least one original sink. Sink-free blocks have nonnegative excess. -/
def markCount : List Block → Int
  | [] => 0
  | b::bs => (if b.marked then 1 else 0)+markCount bs

def unmarkedCount : List Block → Int
  | [] => 0
  | b::bs => (if b.marked then 0 else 1)+unmarkedCount bs

def unmarkedMass : List Block → Int
  | [] => 0
  | b::bs => (if b.marked then 0 else b.mass)+unmarkedMass bs

def unmarkedDelta : List Block → Int
  | [] => 0
  | b::bs => (if b.marked then 0 else b.degree-1)+unmarkedDelta bs

def positiveDelta : List Block → Int
  | [] => 0
  | b::bs => (if 1 < b.degree then b.degree-1 else 0)+positiveDelta bs

theorem countSplit (bs : List Block) :
    markCount bs + unmarkedCount bs = (bs.length : Int) := by
  induction bs with
  | nil => simp [markCount, unmarkedCount]
  | cons b bs ih =>
    cases h : b.marked <;>
      simp [markCount, unmarkedCount, h] at * <;> omega

theorem excessSplit (bs : List Block) (h : ∀ b ∈ bs, 0 ≤ b.degree) :
    positiveDelta bs = sumDelta bs + sinkCount bs := by
  induction bs with
  | nil => simp [positiveDelta,sumDelta,sinkCount]
  | cons b bs ih =>
    have hb := h b (by simp)
    have hbs : ∀ x ∈ bs, 0 ≤ x.degree := by
      intro x hx; exact h x (by simp [hx])
    have hi := ih hbs
    by_cases h0 : b.degree = 0
    · simp [positiveDelta,sumDelta,sinkCount,isSink,h0] at * <;> omega
    · by_cases h1 : b.degree = 1
      · simp [positiveDelta,sumDelta,sinkCount,isSink,h1] at * <;> omega
      · have hb2 : 1 < b.degree := by omega
        simp [positiveDelta,sumDelta,sinkCount,isSink,h0,hb2] at *
        omega

theorem markBudget (bs : List Block)
    (hmark : ∀ b ∈ bs, b.degree = 0 → b.marked = true) :
    sinkCount bs ≤ markCount bs := by
  induction bs with
  | nil => simp [sinkCount,markCount]
  | cons b bs ih =>
    have hb := hmark b (by simp)
    have hbs : ∀ x ∈ bs, x.degree = 0 → x.marked = true := by
      intro x hx; exact hmark x (by simp [hx])
    have hi := ih hbs
    by_cases h0 : b.degree=0
    · have hm := hb h0
      simp [sinkCount,markCount,isSink,h0,hm] at * <;> omega
    · cases hm : b.marked <;>
        simp [sinkCount,markCount,isSink,h0,hm] at * <;> omega

theorem unmarkedExcess (bs : List Block) (h : ∀ b ∈ bs, 0 ≤ b.degree)
    (hmark : ∀ b ∈ bs, b.degree = 0 → b.marked = true) :
    unmarkedDelta bs ≤ positiveDelta bs := by
  induction bs with
  | nil => simp [unmarkedDelta,positiveDelta]
  | cons b bs ih =>
    have hb := h b (by simp)
    have hbmark := hmark b (by simp)
    have hbs : ∀ x ∈ bs, 0 ≤ x.degree := by
      intro x hx; exact h x (by simp [hx])
    have hm : ∀ x ∈ bs, x.degree=0 → x.marked=true := by
      intro x hx; exact hmark x (by simp [hx])
    have hi := ih hbs hm
    cases hmk : b.marked
    · have hn : b.degree ≠ 0 := by
        intro h0
        have hbad := hbmark h0
        simp [hmk] at hbad
      by_cases h1 : 1 < b.degree
      · simp only [unmarkedDelta,positiveDelta,hmk,Bool.false_eq_true,ite_false,ite_eq_left h1]
        omega
      · simp only [unmarkedDelta,positiveDelta,hmk,Bool.false_eq_true,ite_false,ite_eq_right h1]
        omega
    · by_cases h1 : 1 < b.degree
      · simp only [unmarkedDelta,positiveDelta,hmk,ite_true,ite_eq_left h1]
        omega
      · simp only [unmarkedDelta,positiveDelta,hmk,ite_true,ite_eq_right h1]
        omega

theorem unmarkedCharge (a t : Int) (bs : List Block)
    (h : ∀ b ∈ bs, t - (t-a)*(b.degree-1) - t*isSink b.degree ≤ b.mass)
    (hmark : ∀ b ∈ bs, b.degree=0 → b.marked=true) :
    t*unmarkedCount bs - (t-a)*unmarkedDelta bs ≤ unmarkedMass bs := by
  induction bs with
  | nil => simp [unmarkedCount,unmarkedDelta,unmarkedMass]
  | cons b bs ih =>
    have hb := h b (by simp)
    have hbm := hmark b (by simp)
    have hbs : ∀ x ∈ bs, t - (t-a)*(x.degree-1) - t*isSink x.degree ≤ x.mass := by
      intro x hx; exact h x (by simp [hx])
    have hm : ∀ x ∈ bs, x.degree=0 → x.marked=true := by
      intro x hx; exact hmark x (by simp [hx])
    have hi := ih hbs hm
    cases hmk : b.marked
    · have hn : b.degree≠0 := by
        intro h0; have hbad := hbm h0; simp [hmk] at hbad
      simp only [isSink,hn,ite_false,Int.mul_zero,Int.sub_zero] at hb
      simp only [unmarkedCount,unmarkedDelta,unmarkedMass,hmk,Bool.false_eq_true,
        ite_false,Int.mul_add,Int.mul_one]
      omega
    · simp [unmarkedCount,unmarkedDelta,unmarkedMass,hmk] at *
      omega

/-- Kernel-checked mass bound for the full marked list of good face
    blocks. `budget` is the scaled mass of original non-sink vertices,
    `S` is the number of original sinks, `s = Z-1`. -/
theorem nonsinkMassBound (a t s S budget : Int) (bs : List Block)
    (ha : 0 ≤ a) (ht : a ≤ t) (_hs : 0 ≤ s)
    (h : ∀ b ∈ bs, t - (t-a)*(b.degree-1) - t*isSink b.degree ≤ b.mass)
    (hd : ∀ b ∈ bs, 0 ≤ b.degree)
    (hmark : ∀ b ∈ bs, b.degree=0 → b.marked=true)
    (hdegree : sumDelta bs = s)
    (hcount : markCount bs + s + 1 ≤ S)
    (hbudget : unmarkedMass bs ≤ budget) :
    t*((bs.length : Int)-1) ≤ budget+(2*t-a)*(S-1)-t-t*s := by
  have ht0 : 0 ≤ t := by omega
  have hta : 0 ≤ t-a := by omega
  have hsplit := countSplit bs
  have hex := excessSplit bs hd
  have hm := markBudget bs hmark
  have hu := unmarkedExcess bs hd hmark
  have hc := unmarkedCharge a t bs h hmark
  have h1 : unmarkedDelta bs ≤ S-1 := by omega
  have h2 : (bs.length : Int)-S+s+1 ≤ unmarkedCount bs := by omega
  have h3 := Int.mul_le_mul_of_nonneg_left h1 hta
  have h4 := Int.mul_le_mul_of_nonneg_left h2 ht0
  simp only [Int.two_mul,Int.mul_sub,Int.mul_add,Int.sub_mul,Int.add_mul,Int.mul_one] at h3 h4 hc ⊢
  omega

theorem firstMass1089 : ¬ ((10 : Int)*(11-1)*1 ≤ 3*(11-1)*2+10*(5-2)) := by decide
theorem firstRank3 : ¬ ((15 : Int)*(151-1)*1 ≤ 2*(151-1)*3+15*(5-2)) := by decide
theorem firstExterior20over9 : ¬ ((20 : Int)*(41-1)*1 ≤ 9*(41-1)*2+20*(4-2)) := by decide
theorem firstExterior20over7 : ¬ ((20 : Int)*(41-1)*1 ≤ 7*(41-1)*2+20*(4-2)) := by decide

-- Cleared exact scale sums from the independent degree-count optimizer.
theorem cap7605 : (7 : Nat)*12+46 < 13*12 := by decide
theorem cap11979 : (5 : Nat)*10*11+30*10+272 < 10*11^2 := by decide
theorem cap44217 : (6 : Nat)*16*17+40*16+618 < 16*17^2 := by decide
theorem cap105903 : (18 : Nat)*40+592 < 40*41 := by decide

#print axioms localQuotient
#print axioms localMass
#print axioms listCharge
#print axioms sinkCharge
#print axioms sinkFaceBound
#print axioms countSplit
#print axioms excessSplit
#print axioms markBudget
#print axioms unmarkedExcess
#print axioms unmarkedCharge
#print axioms nonsinkMassBound
#print axioms firstMass1089
#print axioms firstRank3
#print axioms firstExterior20over9
#print axioms firstExterior20over7
#print axioms cap7605
#print axioms cap11979
#print axioms cap44217
#print axioms cap105903
end ForestSinkBudget57
