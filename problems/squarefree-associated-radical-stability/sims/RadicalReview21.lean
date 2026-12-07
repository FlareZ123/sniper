import Std

namespace RadicalReview21

-- The arbitrary-demand five-pentagon obstruction, with all five scalar
-- maxima and costs as independent natural-number parameters. This is the
-- arithmetic implication of the actual positive and negative tests.
theorem five_obstruction (k m0 m1 m2 m3 m4 f0 f1 f2 f3 f4 : Nat)
    (hm : m0+m1+m2+m3+m4 ≤ 20*k)
    (hf0 : 4*f0 ≤ 5*m0+2) (hf1 : 4*f1 ≤ 5*m1+2)
    (hf2 : 4*f2 ≤ 5*m2+2) (hf3 : 4*f3 ≤ 5*m3+2)
    (hf4 : 4*f4 ≤ 5*m4+2)
    (hn0 : 20*k < f1+f2+f3+f4)
    (hn1 : 20*k < f0+f2+f3+f4)
    (hn2 : 20*k < f0+f1+f3+f4)
    (hn3 : 20*k < f0+f1+f2+f4)
    (hn4 : 20*k < f0+f1+f2+f3) : False := by
  have ht : f0+f1+f2+f3+f4 = 25*k+2 := by omega
  have hb0 : f0 ≤ 5*k+1 := by omega
  have hb1 : f1 ≤ 5*k+1 := by omega
  have hb2 : f2 ≤ 5*k+1 := by omega
  have hb3 : f3 ≤ 5*k+1 := by omega
  have hb4 : f4 ≤ 5*k+1 := by omega
  have h0 : f0 ≤ m0+k := by omega
  have h1 : f1 ≤ m1+k := by omega
  have h2 : f2 ≤ m2+k := by omega
  have h3 : f3 ≤ m3+k := by omega
  have h4 : f4 ≤ m4+k := by omega
  omega

-- Cost for a uniform demand d on the pentagon. For odd d, the fixed
-- pattern is independent of d > 5, with five possible full blocks.
theorem fixed_pattern (d f e i : Nat) (hd : 7 ≤ d) (hf : f ≤ 5) :
    d*(5*f+4*e+2*i)+f ≤ 20*d ↔
      5*f+4*e+2*i < 20 ∨ (5*f+4*e+2*i = 20 ∧ f = 0) := by
  let w := 5*f+4*e+2*i
  change d*w+f ≤ 20*d ↔ w < 20 ∨ (w = 20 ∧ f = 0)
  rcases Nat.lt_trichotomy w 20 with h|h|h
  · have hm : d*w ≤ 19*d := by
      calc d*w ≤ d*19 := Nat.mul_le_mul_left d (by omega)
           _ = 19*d := Nat.mul_comm _ _
    omega
  · rw [h]
    omega
  · have hm : 21*d ≤ d*w := by
      calc 21*d = d*21 := Nat.mul_comm _ _
           _ ≤ d*w := Nat.mul_le_mul_left d (by omega)
    omega

-- Four-block pair scheduling. The cost formula is max(max b, ceil(sum b/2));
-- first prove its arithmetic saturation implication for arbitrary demands.
def cost4 (a b c d : Nat) : Nat := max (max (max a b) (max c d)) ((a+b+c+d+1)/2)
def cost3 (a b c : Nat) : Nat := max (max a (max b c)) ((a+b+c+1)/2)

theorem triple_bound (m a b c : Nat) (ha : a ≤ m) (hb : b ≤ m) (hc : c ≤ m) :
    2*cost3 a b c ≤ cost4 m a b c + m + 1 := by
  simp only [cost3, cost4, Nat.max_eq_left (show max b c ≤ m by omega), Nat.max_eq_left (show a ≤ m by omega)] at *
  omega

theorem triple_equality (m a b c : Nat) (ha : a ≤ m) (hb : b ≤ m) (hc : c ≤ m)
    (h : 2*cost3 a b c = cost4 m a b c + m + 1) :
    a = m ∧ b = m ∧ c = m ∧ m % 2 = 1 ∧ cost4 m a b c = 2*m := by
  unfold cost3 cost4 at *
  omega

theorem two_blocks (s m a b c n x y z : Nat)
    (ha : a ≤ m) (hb : b ≤ m) (hc : c ≤ m)
    (hx : x ≤ n) (hy : y ≤ n) (hz : z ≤ n)
    (hp1 : cost4 m a b c+n ≤ s) (hp2 : cost4 n x y z+m ≤ s)
    (hn : s < cost3 a b c+cost3 x y z) :
    m=n ∧ a=m ∧ b=m ∧ c=m ∧ x=m ∧ y=m ∧ z=m ∧ m%2=1 ∧ s=3*m := by
  have h1 := triple_bound m a b c ha hb hc
  have h2 := triple_bound n x y z hx hy hz
  have e1 : 2*cost3 a b c = cost4 m a b c+m+1 := by omega
  have e2 : 2*cost3 x y z = cost4 n x y z+n+1 := by omega
  obtain ⟨e3,e4,e5,e6,e7⟩ := triple_equality m a b c ha hb hc e1
  obtain ⟨e8,e9,e10,e11,e12⟩ := triple_equality n x y z hx hy hz e2
  omega

-- Uniform four-vertex block costs. Every proper radical squarefree test
-- is indexed by the two subset sizes, not by an assumed symmetric witness.
def uniformCost (d k : Nat) : Nat :=
  if k=0 then 0 else if k≤2 then d else if k=3 then (3*d+1)/2 else 2*d

theorem exact_pattern (d i j : Nat) (hd : d%2=1) (hi : i≤4) (hj : j≤4) :
    uniformCost d i+uniformCost d j ≤ 3*d ↔ i≤2 ∨ j≤2 := by
  have hi' : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj' : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi' with rfl|rfl|rfl|rfl|rfl <;> rcases hj' with rfl|rfl|rfl|rfl|rfl <;> simp [uniformCost] <;> omega

#print axioms five_obstruction
#print axioms fixed_pattern
#print axioms triple_bound
#print axioms triple_equality
#print axioms two_blocks
#print axioms exact_pattern

end RadicalReview21

namespace RadicalPacking21

-- A constructor chain is a literal sequence of rounds. Its four counts
-- are exact, and each round uses a subset of cardinality at most two.
inductive Packing : Nat → Nat → Nat → Nat → Nat → Prop where
  | nil : Packing 0 0 0 0 0
  | step {n a b c d p q r t : Nat} :
      Packing n a b c d → p≤1 → q≤1 → r≤1 → t≤1 → p+q+r+t≤2 →
      Packing (n+1) (a+p) (b+q) (c+r) (d+t)

theorem necessary {n a b c d : Nat} (h : Packing n a b c d) :
    a≤n ∧ b≤n ∧ c≤n ∧ d≤n ∧ a+b+c+d≤2*n := by
  induction h with
  | nil => simp
  | step h hp hq hr ht hs ih => omega

-- For n+1 available rounds, choose a subset of at most two positive
-- coordinates, including every coordinate equal to n+1. If at least two
-- coordinates are positive, use two. The residual fits in n rounds.
theorem pick (n a b c d : Nat) (ha:a≤n+1) (hb:b≤n+1) (hc:c≤n+1) (hd:d≤n+1)
    (hs:a+b+c+d≤2*(n+1)) :
    ∃ p q r t : Nat, p≤1 ∧ q≤1 ∧ r≤1 ∧ t≤1 ∧ p+q+r+t≤2 ∧
      p≤a ∧ q≤b ∧ r≤c ∧ t≤d ∧
      a-p≤n ∧ b-q≤n ∧ c-r≤n ∧ d-t≤n ∧ (a-p)+(b-q)+(c-r)+(d-t)≤2*n := by
  -- First choose a largest coordinate; break ties by index. Then choose a
  -- largest among the three others. The cases below exhaust the six top
  -- unordered pairs. If a selected count is zero the bit is zero.
  have main (x y u v : Nat) (hxu:u≤x) (hxv:v≤x) (hyu:u≤y) (hyv:v≤y)
      (hx:x≤n+1) (hy:y≤n+1) (hs':x+y+u+v≤2*(n+1)) :
      ∃ p q : Nat, p≤1 ∧ q≤1 ∧ p≤x ∧ q≤y ∧ x-p≤n ∧ y-q≤n ∧
        u≤n ∧ v≤n ∧ (x-p)+(y-q)+u+v≤2*n := by
    refine ⟨min 1 x, min 1 y, ?_⟩
    by_cases hz:x=0 <;> by_cases hw:y=0 <;> omega
  have top : (c≤a ∧ d≤a ∧ c≤b ∧ d≤b) ∨
      (b≤a ∧ d≤a ∧ b≤c ∧ d≤c) ∨ (b≤a ∧ c≤a ∧ b≤d ∧ c≤d) ∨
      (a≤b ∧ d≤b ∧ a≤c ∧ d≤c) ∨ (a≤b ∧ c≤b ∧ a≤d ∧ c≤d) ∨
      (a≤c ∧ b≤c ∧ a≤d ∧ b≤d) := by omega
  rcases top with h|h|h|h|h|h
  · obtain ⟨p,q,hp,hq,hpa,hqb,ha',hb',hc',hd',hs'⟩ := main a b c d h.1 h.2.1 h.2.2.1 h.2.2.2 ha hb hs
    exact ⟨p,q,0,0,by omega⟩
  · obtain ⟨p,q,hp,hq,hpa,hqc,ha',hc',hb',hd',hs'⟩ := main a c b d h.1 h.2.1 h.2.2.1 h.2.2.2 ha hc (by omega)
    exact ⟨p,0,q,0,by omega⟩
  · obtain ⟨p,q,hp,hq,hpa,hqd,ha',hd',hb',hc',hs'⟩ := main a d b c h.1 h.2.1 h.2.2.1 h.2.2.2 ha hd (by omega)
    exact ⟨p,0,0,q,by omega⟩
  · obtain ⟨p,q,hp,hq,hpb,hqc,hb',hc',ha',hd',hs'⟩ := main b c a d h.1 h.2.1 h.2.2.1 h.2.2.2 hb hc (by omega)
    exact ⟨0,p,q,0,by omega⟩
  · obtain ⟨p,q,hp,hq,hpb,hqd,hb',hd',ha',hc',hs'⟩ := main b d a c h.1 h.2.1 h.2.2.1 h.2.2.2 hb hd (by omega)
    exact ⟨0,p,0,q,by omega⟩
  · obtain ⟨p,q,hp,hq,hpc,hqd,hc',hd',ha',hb',hs'⟩ := main c d a b h.1 h.2.1 h.2.2.1 h.2.2.2 hc hd (by omega)
    exact ⟨0,0,p,q,by omega⟩

theorem sufficient (n a b c d : Nat) (ha:a≤n) (hb:b≤n) (hc:c≤n) (hd:d≤n)
    (hs:a+b+c+d≤2*n) : Packing n a b c d := by
  induction n generalizing a b c d with
  | zero =>
    have e1 : a=0 := by omega
    have e2 : b=0 := by omega
    have e3 : c=0 := by omega
    have e4 : d=0 := by omega
    subst a; subst b; subst c; subst d
    exact Packing.nil
  | succ n ih =>
    obtain ⟨p,q,r,t,hp,hq,hr,ht,hst,hpa,hqb,hrc,htd,ha',hb',hc',hd',hs'⟩ := pick n a b c d ha hb hc hd hs
    have h := ih (a-p) (b-q) (c-r) (d-t) ha' hb' hc' hd' hs'
    have h' := Packing.step h hp hq hr ht hst
    have ea : a-p+p=a := by omega
    have eb : b-q+q=b := by omega
    have ec : c-r+r=c := by omega
    have ed : d-t+t=d := by omega
    rwa [ea,eb,ec,ed] at h'

theorem cost_exact (n a b c d : Nat) : Packing n a b c d ↔ RadicalReview21.cost4 a b c d ≤ n := by
  constructor
  · intro h
    have := necessary h
    unfold RadicalReview21.cost4
    omega
  · intro h
    unfold RadicalReview21.cost4 at h
    apply sufficient <;> omega

#print axioms necessary
#print axioms pick
#print axioms sufficient
#print axioms cost_exact

end RadicalPacking21
