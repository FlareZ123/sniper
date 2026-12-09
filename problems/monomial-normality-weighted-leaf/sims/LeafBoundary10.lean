import Std

namespace LeafBoundary10

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Five-cycle pair-packing rounding, exact at every scale q.
-- Edge i joins i to i+1, with subscripts modulo five.
def bit (b i : Nat) : Nat := if b.testBit i then 1 else 0

def size5 (b : Nat) : Nat := bit b 0 + bit b 1 + bit b 2 + bit b 3 + bit b 4

def coverCost (r0 r1 r2 r3 r4 : Nat) (s0 s1 s2 s3 s4 : Bool) : Nat :=
  (if s0 then r0 else 0) + (if s1 then r1 else 0) +
  (if s2 then r2 else 0) + (if s3 then r3 else 0) + (if s4 then r4 else 0) +
  (if !s0 && !s1 then 1 else 0) + (if !s1 && !s2 then 1 else 0) +
  (if !s2 && !s3 then 1 else 0) + (if !s3 && !s4 then 1 else 0) +
  (if !s4 && !s0 then 1 else 0)

def coverCode (r0 r1 r2 r3 r4 s : Nat) : Nat :=
  coverCost r0 r1 r2 r3 r4 (s.testBit 0) (s.testBit 1) (s.testBit 2) (s.testBit 3) (s.testBit 4)

-- A feasible unit-edge packing and a vertex/edge cover of equal cost,
-- except for the all-unit odd cycle (where the half-integral bound is used).
def certTable : Array (Nat × Nat) := #[
  (0,11), (0,11), (0,11), (0,21), (8,5), (8,5), (0,21), (8,5), (8,5),
  (0,11), (0,11), (0,11), (4,11), (4,11), (4,11), (4,18), (12,3), (12,3),
  (0,11), (0,11), (0,11), (4,11), (4,11), (4,11), (4,18), (12,3), (12,3),
  (0,13), (0,13), (0,13), (0,21), (8,5), (8,5), (0,21), (8,5), (8,5),
  (2,9), (2,9), (2,9), (2,21), (10,5), (10,5), (2,21), (10,5), (10,5),
  (2,9), (2,9), (2,9), (6,9), (6,9), (6,9), (6,17), (14,1), (14,1),
  (0,13), (0,13), (0,13), (0,21), (8,5), (8,5), (0,21), (8,5), (8,5),
  (2,9), (2,9), (2,9), (2,21), (10,5), (10,5), (2,21), (10,5), (10,5),
  (2,9), (2,9), (2,9), (6,9), (6,9), (6,9), (6,17), (14,1), (14,1),
  (0,22), (16,10), (16,10), (0,22), (8,22), (24,5), (0,22), (8,22), (24,5),
  (0,26), (16,10), (16,10), (4,18), (20,10), (20,10), (4,18), (12,18), (28,2),
  (0,26), (16,10), (16,10), (4,18), (20,10), (20,10), (4,18), (12,18), (28,2),
  (1,13), (1,13), (1,13), (1,20), (9,5), (9,5), (1,20), (9,5), (9,5),
  (1,26), (18,9), (18,9), (5,18), (5,5), (26,5), (5,18), (13,5), (13,5),
  (1,26), (18,9), (18,9), (5,18), (22,9), (22,9), (5,18), (13,18), (30,1),
  (1,13), (1,13), (1,13), (1,20), (9,5), (9,5), (1,20), (9,5), (9,5),
  (3,9), (3,9), (3,9), (3,20), (11,5), (11,5), (3,20), (11,5), (11,5),
  (3,9), (3,9), (3,9), (7,9), (7,9), (7,9), (7,16), (15,1), (15,1),
  (0,22), (16,10), (16,10), (0,22), (8,22), (24,6), (0,22), (8,22), (24,6),
  (0,26), (16,10), (16,10), (4,18), (20,10), (20,10), (4,18), (12,18), (28,2),
  (0,26), (16,10), (16,10), (4,18), (20,10), (20,10), (4,18), (12,18), (28,2),
  (1,20), (17,10), (17,10), (1,20), (9,20), (25,4), (1,20), (9,20), (25,4),
  (1,26), (17,10), (17,10), (5,18), (21,10), (21,10), (5,18), (13,18), (29,2),
  (1,26), (17,10), (17,10), (5,18), (21,10), (21,10), (5,18), (13,18), (29,2),
  (1,20), (17,12), (17,12), (1,20), (9,20), (25,4), (1,20), (9,20), (25,4),
  (3,20), (19,8), (19,8), (3,20), (11,20), (27,4), (3,20), (11,20), (27,4),
  (3,24), (19,8), (19,8), (7,16), (23,8), (23,8), (7,16), (15,16), (31,0)
]

def cert (r0 r1 r2 r3 r4 : Nat) : Nat × Nat :=
  certTable[81*r0 + 27*r1 + 9*r2 + 3*r3 + r4]!

def validCert (r0 r1 r2 r3 r4 : Nat) : Prop :=
  let (b,s) := cert r0 r1 r2 r3 r4
  bit b 4 + bit b 0 ≤ r0 ∧ bit b 0 + bit b 1 ≤ r1 ∧
  bit b 1 + bit b 2 ≤ r2 ∧ bit b 2 + bit b 3 ≤ r3 ∧ bit b 3 + bit b 4 ≤ r4 ∧
  (coverCode r0 r1 r2 r3 r4 s ≤ size5 b ∨
    (r0=1 ∧ r1=1 ∧ r2=1 ∧ r3=1 ∧ r4=1 ∧ size5 b=2))

instance (r0 r1 r2 r3 r4 : Nat) : Decidable (validCert r0 r1 r2 r3 r4) := by
  unfold validCert; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
-- Kernel reduction, not native_decide.
theorem cert_all : ∀ r0 r1 r2 r3 r4 : Fin 3,
    validCert r0.val r1.val r2.val r3.val r4.val := by decide

theorem cover_bound (q r0 r1 r2 r3 r4 m0 m1 m2 m3 m4 : Nat)
    (s0 s1 s2 s3 s4 : Bool)
    (hm0 : m0 ≤ q) (hm1 : m1 ≤ q) (hm2 : m2 ≤ q) (hm3 : m3 ≤ q) (hm4 : m4 ≤ q)
    (h0 : m4+m0 ≤ q*r0) (h1 : m0+m1 ≤ q*r1) (h2 : m1+m2 ≤ q*r2)
    (h3 : m2+m3 ≤ q*r3) (h4 : m3+m4 ≤ q*r4) :
    m0+m1+m2+m3+m4 ≤ q * coverCost r0 r1 r2 r3 r4 s0 s1 s2 s3 s4 := by
  cases s0 <;> cases s1 <;> cases s2 <;> cases s3 <;> cases s4 <;>
    simp [coverCost, Nat.mul_add] <;> omega

theorem bit_le_one (b i : Nat) : bit b i ≤ 1 := by
  unfold bit; split <;> omega

theorem residual_round (q r0 r1 r2 r3 r4 m0 m1 m2 m3 m4 : Nat)
    (hq : 0 < q)
    (hr0 : r0 ≤ 2) (hr1 : r1 ≤ 2) (hr2 : r2 ≤ 2) (hr3 : r3 ≤ 2) (hr4 : r4 ≤ 2)
    (hm0 : m0 < q) (hm1 : m1 < q) (hm2 : m2 < q) (hm3 : m3 < q) (hm4 : m4 < q)
    (h0 : m4+m0 ≤ q*r0) (h1 : m0+m1 ≤ q*r1) (h2 : m1+m2 ≤ q*r2)
    (h3 : m2+m3 ≤ q*r3) (h4 : m3+m4 ≤ q*r4) :
    ∃ b0 b1 b2 b3 b4 : Nat,
      b0 ≤ 1 ∧ b1 ≤ 1 ∧ b2 ≤ 1 ∧ b3 ≤ 1 ∧ b4 ≤ 1 ∧
      b4+b0 ≤ r0 ∧ b0+b1 ≤ r1 ∧ b1+b2 ≤ r2 ∧ b2+b3 ≤ r3 ∧ b3+b4 ≤ r4 ∧
      m0+m1+m2+m3+m4 < q*(b0+b1+b2+b3+b4+1) := by
  have hc := cert_all ⟨r0, by omega⟩ ⟨r1, by omega⟩ ⟨r2, by omega⟩ ⟨r3, by omega⟩ ⟨r4, by omega⟩
  change validCert r0 r1 r2 r3 r4 at hc
  unfold validCert at hc
  let b := (cert r0 r1 r2 r3 r4).1
  let s := (cert r0 r1 r2 r3 r4).2
  change bit b 4 + bit b 0 ≤ r0 ∧ bit b 0 + bit b 1 ≤ r1 ∧
    bit b 1 + bit b 2 ≤ r2 ∧ bit b 2 + bit b 3 ≤ r3 ∧ bit b 3 + bit b 4 ≤ r4 ∧
    (coverCode r0 r1 r2 r3 r4 s ≤ size5 b ∨
     (r0=1 ∧ r1=1 ∧ r2=1 ∧ r3=1 ∧ r4=1 ∧ size5 b=2)) at hc
  rcases hc with ⟨c0,c1,c2,c3,c4,hc⟩
  refine ⟨bit b 0,bit b 1,bit b 2,bit b 3,bit b 4,
    bit_le_one b 0,bit_le_one b 1,bit_le_one b 2,bit_le_one b 3,bit_le_one b 4,
    c0,c1,c2,c3,c4,?_⟩
  change m0+m1+m2+m3+m4 < q*(size5 b+1)
  rcases hc with hc | ⟨h0',h1',h2',h3',h4',hs⟩
  · have hb := cover_bound q r0 r1 r2 r3 r4 m0 m1 m2 m3 m4
      (s.testBit 0) (s.testBit 1) (s.testBit 2) (s.testBit 3) (s.testBit 4)
      (by omega) (by omega) (by omega) (by omega) (by omega) h0 h1 h2 h3 h4
    change m0+m1+m2+m3+m4 ≤ q*coverCode r0 r1 r2 r3 r4 s at hb
    have hl := Nat.mul_le_mul_left q hc
    rw [Nat.mul_add, Nat.mul_one]
    omega
  · rw [h0', Nat.mul_one] at h0
    rw [h1', Nat.mul_one] at h1
    rw [h2', Nat.mul_one] at h2
    rw [h3', Nat.mul_one] at h3
    rw [h4', Nat.mul_one] at h4
    rw [hs]
    omega

-- Removing integral quotients leaves a residual capacity in {0,1,2};
-- larger capacities can be truncated since the two incident remainders are <q.
theorem clip_cap (q d f g m n : Nat) (hq : 0<q)
    (hm : m<q) (hn : n<q) (h : q*f+m+q*g+n ≤ q*d) :
    f+g ≤ d ∧ m+n ≤ q*min 2 (d-(f+g)) := by
  have hf : q*(f+g) ≤ q*d := by rw [Nat.mul_add]; omega
  have hh := Nat.le_of_mul_le_mul_left hf hq
  refine ⟨hh, ?_⟩
  by_cases hx : 2 ≤ d-(f+g)
  · rw [Nat.min_eq_left hx]; omega
  · have hx' : d-(f+g) ≤ 2 := by omega
    rw [Nat.min_eq_right hx', Nat.mul_sub_left_distrib, Nat.mul_add]
    omega

theorem cycle5_round (q k d0 d1 d2 d3 d4 p0 p1 p2 p3 p4 : Nat)
    (hq : 0 < q)
    (h0 : p4+p0 ≤ q*d0) (h1 : p0+p1 ≤ q*d1) (h2 : p1+p2 ≤ q*d2)
    (h3 : p2+p3 ≤ q*d3) (h4 : p3+p4 ≤ q*d4)
    (hcost : q*(d0+d1+d2+d3+d4) ≤ q*k+p0+p1+p2+p3+p4) :
    ∃ a0 a1 a2 a3 a4 : Nat,
      a4+a0 ≤ d0 ∧ a0+a1 ≤ d1 ∧ a1+a2 ≤ d2 ∧ a2+a3 ≤ d3 ∧ a3+a4 ≤ d4 ∧
      d0+d1+d2+d3+d4 ≤ k+a0+a1+a2+a3+a4 := by
  let f0 := p0/q
  let m0 := p0%q
  have he0 : q*f0+m0=p0 := Nat.div_add_mod p0 q
  have hm0 : m0<q := Nat.mod_lt p0 hq
  let f1 := p1/q
  let m1 := p1%q
  have he1 : q*f1+m1=p1 := Nat.div_add_mod p1 q
  have hm1 : m1<q := Nat.mod_lt p1 hq
  let f2 := p2/q
  let m2 := p2%q
  have he2 : q*f2+m2=p2 := Nat.div_add_mod p2 q
  have hm2 : m2<q := Nat.mod_lt p2 hq
  let f3 := p3/q
  let m3 := p3%q
  have he3 : q*f3+m3=p3 := Nat.div_add_mod p3 q
  have hm3 : m3<q := Nat.mod_lt p3 hq
  let f4 := p4/q
  let m4 := p4%q
  have he4 : q*f4+m4=p4 := Nat.div_add_mod p4 q
  have hm4 : m4<q := Nat.mod_lt p4 hq
  let r0 := min 2 (d0-(f4+f0))
  have hr0 : r0≤2 := Nat.min_le_left _ _
  have hc0 := clip_cap q d0 f4 f0 m4 m0 hq hm4 hm0 (by omega)
  have hf0 : f4+f0≤d0 := hc0.1
  have hrem0 : m4+m0≤q*r0 := hc0.2
  let r1 := min 2 (d1-(f0+f1))
  have hr1 : r1≤2 := Nat.min_le_left _ _
  have hc1 := clip_cap q d1 f0 f1 m0 m1 hq hm0 hm1 (by omega)
  have hf1 : f0+f1≤d1 := hc1.1
  have hrem1 : m0+m1≤q*r1 := hc1.2
  let r2 := min 2 (d2-(f1+f2))
  have hr2 : r2≤2 := Nat.min_le_left _ _
  have hc2 := clip_cap q d2 f1 f2 m1 m2 hq hm1 hm2 (by omega)
  have hf2 : f1+f2≤d2 := hc2.1
  have hrem2 : m1+m2≤q*r2 := hc2.2
  let r3 := min 2 (d3-(f2+f3))
  have hr3 : r3≤2 := Nat.min_le_left _ _
  have hc3 := clip_cap q d3 f2 f3 m2 m3 hq hm2 hm3 (by omega)
  have hf3 : f2+f3≤d3 := hc3.1
  have hrem3 : m2+m3≤q*r3 := hc3.2
  let r4 := min 2 (d4-(f3+f4))
  have hr4 : r4≤2 := Nat.min_le_left _ _
  have hc4 := clip_cap q d4 f3 f4 m3 m4 hq hm3 hm4 (by omega)
  have hf4 : f3+f4≤d4 := hc4.1
  have hrem4 : m3+m4≤q*r4 := hc4.2
  obtain ⟨b0,b1,b2,b3,b4,_,_,_,_,_,hb0,hb1,hb2,hb3,hb4,hb⟩ :=
    residual_round q r0 r1 r2 r3 r4 m0 m1 m2 m3 m4 hq
      hr0 hr1 hr2 hr3 hr4 hm0 hm1 hm2 hm3 hm4 hrem0 hrem1 hrem2 hrem3 hrem4
  refine ⟨f0+b0,f1+b1,f2+b2,f3+b3,f4+b4,?_,?_,?_,?_,?_,?_⟩
  · have hh : r0 ≤ d0-(f4+f0) := Nat.min_le_right _ _
    omega
  · have hh : r1 ≤ d1-(f0+f1) := Nat.min_le_right _ _
    omega
  · have hh : r2 ≤ d2-(f1+f2) := Nat.min_le_right _ _
    omega
  · have hh : r3 ≤ d3-(f2+f3) := Nat.min_le_right _ _
    omega
  · have hh : r4 ≤ d4-(f3+f4) := Nat.min_le_right _ _
    omega
  · by_cases hg : d0+d1+d2+d3+d4 ≤ k+(f0+b0)+(f1+b1)+(f2+b2)+(f3+b3)+(f4+b4)
    · exact hg
    have hbad : k+(f0+b0)+(f1+b1)+(f2+b2)+(f3+b3)+(f4+b4)+1 ≤ d0+d1+d2+d3+d4 := by omega
    have hmul := Nat.mul_le_mul_left q hbad
    simp only [Nat.mul_add, Nat.mul_one] at hmul hb hcost
    omega

#print axioms cert_all
#print axioms cover_bound
#print axioms residual_round
#print axioms clip_cap
#print axioms cycle5_round

end LeafBoundary10
