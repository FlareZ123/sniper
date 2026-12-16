import Std

/- Exact optimization of the disjoint-sum v-function of Agent77's
   K(3,3) private-leaf ideal. Natural matching budget t = k-1.
   No assumption about an optimizer or a finite range of d,N,t. -/
namespace Maxima67

def tailGain (d r : Nat) : Nat := if r = 0 then 0 else if r = 1 then 1 else d+2

def cap (d : Nat) : Nat := 3*d+2

def gain (d t : Nat) : Nat := if t < 3 then tailGain d t else cap d

def packed (d t : Nat) : Nat := (t/3)*cap d + tailGain d (t%3)

def gainSum (d : Nat) : List Nat → Nat
  | [] => 0
  | t::ts => gain d t + gainSum d ts

def optGain (d N t : Nat) : Nat := if t < 3*N then packed d t else N*cap d

theorem residue_inequality (d a b : Nat) (hd : 2 ≤ d) (ha : a < 3) (hb : b < 3) :
    tailGain d a + tailGain d b ≤ ((a+b)/3)*cap d + tailGain d ((a+b)%3) := by
  have ha' : a=0 ∨ a=1 ∨ a=2 := by omega
  have hb' : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases ha' with rfl | rfl | rfl <;> rcases hb' with rfl | rfl | rfl <;>
    simp [tailGain, cap] <;> omega

theorem packed_superadditive (d a b : Nat) (hd : 2 ≤ d) :
    packed d a + packed d b ≤ packed d (a+b) := by
  have hdiv : (a+b)/3 = a/3+b/3+(a%3+b%3)/3 := by omega
  have hmod : (a+b)%3 = (a%3+b%3)%3 := by omega
  have h := residue_inequality d (a%3) (b%3) hd (by omega) (by omega)
  unfold packed
  rw [hdiv, hmod, Nat.add_mul, Nat.add_mul]
  omega

theorem gain_le_packed (d t : Nat) : gain d t ≤ packed d t := by
  by_cases h : t < 3
  · have hq : t/3=0 := by omega
    have hr : t%3=t := by omega
    simp [gain, packed, h, hq, hr]
  · have hq : 1 ≤ t/3 := by omega
    have hh := Nat.mul_le_mul_right (cap d) hq
    simp [gain, packed, h] at *
    omega

theorem gain_le_cap (d t : Nat) : gain d t ≤ cap d := by
  unfold gain
  split
  · unfold tailGain cap
    by_cases h0 : t = 0
    · simp [h0]
    · by_cases h1 : t = 1 <;> simp [h0,h1] <;> omega
  · exact Nat.le_refl _

theorem sum_le_packed (d : Nat) (ts : List Nat) (hd : 2 ≤ d) :
    gainSum d ts ≤ packed d ts.sum := by
  induction ts with
  | nil => simp [gainSum, packed, tailGain]
  | cons t ts ih =>
    have h1 := gain_le_packed d t
    have h2 := packed_superadditive d t ts.sum hd
    simp only [gainSum, List.sum_cons]
    omega

theorem sum_le_cap (d : Nat) (ts : List Nat) : gainSum d ts ≤ ts.length*cap d := by
  induction ts with
  | nil => simp [gainSum]
  | cons t ts ih =>
    have h := gain_le_cap d t
    simp only [gainSum, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem sum_le_opt (d N t : Nat) (ts : List Nat) (hd : 2 ≤ d)
    (hl : ts.length=N) (hs : ts.sum=t) : gainSum d ts ≤ optGain d N t := by
  unfold optGain
  split
  · rw [← hs]; exact sum_le_packed d ts hd
  · rw [← hl]; exact sum_le_cap d ts

theorem gainSum_append (d : Nat) (as bs : List Nat) :
    gainSum d (as++bs) = gainSum d as + gainSum d bs := by
  induction as with
  | nil => simp [gainSum]
  | cons a as ih => simp [gainSum, ih, Nat.add_assoc]

theorem gainSum_replicate (d n t : Nat) :
    gainSum d (List.replicate n t) = n*gain d t := by
  induction n with
  | zero => simp [gainSum]
  | succ n ih => simp [List.replicate_succ, gainSum, ih, Nat.add_mul, Nat.add_comm]

theorem sum_replicate_nat (n t : Nat) : (List.replicate n t).sum = n*t := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.add_mul, Nat.add_comm]

theorem attained (d N t : Nat) (hN : 0 < N) :
    ∃ ts : List Nat, ts.length=N ∧ ts.sum=t ∧ gainSum d ts=optGain d N t := by
  by_cases h : t < 3*N
  · let q := t/3
    let r := t%3
    have hq : q < N := by dsimp [q]; omega
    have hr : r < 3 := by dsimp [r]; omega
    have hqr : q*3+r=t := by dsimp [q,r]; omega
    let ts := List.replicate q 3 ++ [r] ++ List.replicate (N-q-1) 0
    refine ⟨ts, ?_, ?_, ?_⟩
    · simp [ts]; omega
    · simp [ts, List.sum_append, sum_replicate_nat]; omega
    · simp [ts, gainSum_append, gainSum_replicate, gainSum, gain, tailGain, hr,
        optGain, h, packed, q, r]
  · let s := t-3*(N-1)
    have hs : 3 ≤ s := by dsimp [s]; omega
    have ht : (N-1)*3+s=t := by dsimp [s]; omega
    let ts := List.replicate (N-1) 3 ++ [s]
    refine ⟨ts, ?_, ?_, ?_⟩
    · simp [ts]; omega
    · simp [ts, List.sum_append, sum_replicate_nat]; omega
    · have hN' : N-1+1=N := by omega
      simp [ts, gainSum_append, gainSum_replicate, gainSum, gain, show ¬ s<3 by omega, optGain, h]
      rw [← Nat.add_one_mul, hN']

theorem exact_optimum (d N t : Nat) (hd : 2 ≤ d) (hN : 0 < N) :
    (∀ ts : List Nat, ts.length=N → ts.sum=t → gainSum d ts ≤ optGain d N t) ∧
    (∃ ts : List Nat, ts.length=N ∧ ts.sum=t ∧ gainSum d ts=optGain d N t) := by
  exact ⟨fun ts hl hs => sum_le_opt d N t ts hd hl hs, attained d N t hN⟩

-- Integral degree function: 2t + N(3+3d) - optimum gain.
def v (d N t : Nat) : Int := (2 : Int)*t + (N : Int)*(3+3*(d : Int)) - (optGain d N t : Int)

theorem opt_at_boundary (d N : Nat) : optGain d N (3*N) = packed d (3*N) := by
  have hq : (3*N)/3=N := by omega
  have hr : (3*N)%3=0 := by omega
  simp [optGain, packed, hq, hr, tailGain]

theorem packed_step (d t : Nat) :
    (packed d (t+1) : Int) - (packed d t : Int) =
      if t%3=0 then 1 else if t%3=1 then (d : Int)+1 else 2*(d : Int) := by
  have hcase : t%3=0 ∨ t%3=1 ∨ t%3=2 := by omega
  rcases hcase with h | h | h
  · have hq : (t+1)/3=t/3 := by omega
    have hr : (t+1)%3=1 := by omega
    simp [packed, hq, hr, h, tailGain]
    omega
  · have hq : (t+1)/3=t/3 := by omega
    have hr : (t+1)%3=2 := by omega
    simp [packed, hq, hr, h, tailGain]
    omega
  · have hq : (t+1)/3=t/3+1 := by omega
    have hr : (t+1)%3=0 := by omega
    simp [packed, hq, hr, h, tailGain, Nat.add_mul, cap]
    omega

theorem v_step (d N t : Nat) :
    v d N (t+1) - v d N t =
      if t < 3*N then
        if t%3=0 then 1 else if t%3=1 then 1-(d : Int) else 2-2*(d : Int)
      else 2 := by
  by_cases h : t<3*N
  · have ht : optGain d N t = packed d t := by simp [optGain, h]
    have ht' : optGain d N (t+1) = packed d (t+1) := by
      by_cases hh : t+1<3*N
      · simp [optGain, hh]
      · have hb : t+1=3*N := by omega
        rw [hb]; exact opt_at_boundary d N
    have hs := packed_step d t
    simp [v, ht, ht', h]
    by_cases h0 : t%3=0
    · simp [h0] at hs ⊢; omega
    · by_cases h1 : t%3=1
      · simp [h0,h1] at hs ⊢; omega
      · simp [h0,h1] at hs ⊢; omega
  · have h' : ¬ t+1<3*N := by omega
    simp [v, optGain, h, h']
    omega

def peak (d N t : Nat) : Prop := 0<t ∧ v d N (t-1)<v d N t ∧ v d N (t+1)<v d N t

theorem peak_iff (d N t : Nat) (hd : 2 ≤ d) :
    peak d N t ↔ t%3=1 ∧ t<3*N := by
  by_cases ht : 0<t
  · have hs := v_step d N t
    have hp := v_step d N (t-1)
    have he : t-1+1=t := by omega
    rw [he] at hp
    unfold peak
    by_cases h : t<3*N
    · have hprev : t-1<3*N := by omega
      have hc : t%3=0 ∨ t%3=1 ∨ t%3=2 := by omega
      rcases hc with h0 | h1 | h2
      · have hr : (t-1)%3=2 := by omega
        simp [h, hprev, h0, hr] at hs hp ⊢
        omega
      · have hr : (t-1)%3=0 := by omega
        simp [h,hprev,h1,hr,ht] at hs hp ⊢
        omega
      · have hr : (t-1)%3=1 := by omega
        simp [h,hprev,h2,hr,ht] at hs hp ⊢
        omega
    · simp [h] at hs ⊢
      omega
  · have hz : t=0 := by omega
    simp [peak, hz]

theorem peak_index_iff (d N t : Nat) (hd : 2 ≤ d) :
    peak d N t ↔ ∃ j : Nat, j<N ∧ t=3*j+1 := by
  rw [peak_iff d N t hd]
  constructor
  · intro ⟨hr, ht⟩
    exact ⟨t/3, by omega, by omega⟩
  · intro ⟨j,hj,hj'⟩
    omega

#print axioms residue_inequality
#print axioms packed_superadditive
#print axioms gain_le_packed
#print axioms gain_le_cap
#print axioms sum_le_packed
#print axioms sum_le_cap
#print axioms sum_le_opt
#print axioms attained
#print axioms exact_optimum
#print axioms packed_step
#print axioms v_step
#print axioms peak_iff
#print axioms peak_index_iff
-- The graph here is on distinct COPY vertices, not on their types.
def M2 (E : Nat → Nat → Prop) (a b c d : Nat) : Prop :=
  E a b ∧ E c d ∧ [a,b,c,d].Nodup

def M3 (E : Nat → Nat → Prop) (a b c d e f : Nat) : Prop :=
  E a b ∧ E c d ∧ E e f ∧ [a,b,c,d,e,f].Nodup

-- A one-edge maximum avoiding p cannot coexist with three distinct
-- neighbors of p. Applied to exposed central copies of types 3+1.
theorem four_obstruction (E : Nat → Nat → Prop) (a b c p u v : Nat)
    (hd : [a,b,c,p].Nodup) (ha : E a p) (hb : E b p) (hc : E c p)
    (huv : E u v) (hu : u≠p) (hv : v≠p) (huv' : u≠v)
    (hmax : ∀ x y z w, ¬ M2 E x y z w) : False := by
  simp at hd
  have hf : (a≠u ∧ a≠v) ∨ (b≠u ∧ b≠v) ∨ (c≠u ∧ c≠v) := by grind
  rcases hf with hf | hf | hf
  · apply hmax u v a p
    refine ⟨huv,ha,?_⟩
    simp; grind
  · apply hmax u v b p
    refine ⟨huv,hb,?_⟩
    simp; grind
  · apply hmax u v c p
    refine ⟨huv,hc,?_⟩
    simp; grind

-- If a,b,c are independent and joined to both p,q, a graph of
-- matching number at most two has every edge incident to p or q.
theorem five_cover (E : Nat → Nat → Prop) (a b c p q : Nat)
    (hd : [a,b,c,p,q].Nodup)
    (hi : ∀ x y, x∈[a,b,c] → y∈[a,b,c] → ¬ E x y)
    (hap : E a p) (haq : E a q) (hbp : E b p) (hbq : E b q)
    (hcp : E c p) (hcq : E c q)
    (hmax : ∀ x y z w r s, ¬ M3 E x y z w r s)
    (u v : Nat) (he : E u v) (hne : u≠v) :
    u=p ∨ v=p ∨ u=q ∨ v=q := by
  simp at hd
  by_cases hn : u=p ∨ v=p ∨ u=q ∨ v=q
  · exact hn
  exfalso
  have havoid : u≠p ∧ v≠p ∧ u≠q ∧ v≠q := by grind
  have hi' : ¬ (u∈[a,b,c] ∧ v∈[a,b,c]) := fun h => hi u v h.1 h.2 he
  simp at hi'
  have hf : (a≠u ∧ a≠v ∧ b≠u ∧ b≠v) ∨
      (a≠u ∧ a≠v ∧ c≠u ∧ c≠v) ∨
      (b≠u ∧ b≠v ∧ c≠u ∧ c≠v) := by grind
  rcases hf with hf | hf | hf
  · apply hmax u v a p b q
    refine ⟨he,hap,hbq,?_⟩
    simp; grind
  · apply hmax u v a p c q
    refine ⟨he,hap,hcq,?_⟩
    simp; grind
  · apply hmax u v b p c q
    refine ⟨he,hbp,hcq,?_⟩
    simp; grind

-- A two-edge matching avoiding p cannot exist if {p,q} covers all edges.
theorem cover_forbids_exposure (E : Nat → Nat → Prop) (p q u v w z : Nat)
    (hcover : ∀ x y, E x y → x=p ∨ y=p ∨ x=q ∨ y=q)
    (hm : M2 E u v w z) (hu : u≠p) (hv : v≠p) (hw : w≠p) (hz : z≠p) : False := by
  obtain ⟨h1,h2,hd⟩ := hm
  have h1' := hcover u v h1
  have h2' := hcover w z h2
  simp at hd
  grind

-- Explicit central copy graphs. Square edges join distinct same-type copies.
def copyEdge (a b : Nat) : Bool := a == b || ((a<3) != (b<3))

def type5 (i : Fin 5) : Nat := [0,0,1,3,4][i.val]!
def type7 (i : Fin 7) : Nat := [0,0,1,2,3,4,5][i.val]!

def cert5 (i : Fin 5) : List (Fin 5 × Fin 5) :=
  match i.val with
  | 0 => [(1,3),(2,4)]
  | 1 => [(0,3),(2,4)]
  | 2 => [(0,3),(1,4)]
  | 3 => [(0,1),(2,4)]
  | _ => [(0,1),(2,3)]

def cert7 (i : Fin 7) : List (Fin 7 × Fin 7) :=
  match i.val with
  | 0 => [(1,4),(2,5),(3,6)]
  | 1 => [(0,4),(2,5),(3,6)]
  | 2 => [(0,4),(1,5),(3,6)]
  | 3 => [(0,4),(1,5),(2,6)]
  | 4 => [(0,1),(2,5),(3,6)]
  | 5 => [(0,1),(2,4),(3,6)]
  | _ => [(0,1),(2,4),(3,5)]

def ends {n : Nat} (es : List (Fin n × Fin n)) : List (Fin n) :=
  es.flatMap (fun (a,b) => [a,b])

def matchingCert {n : Nat} (ty : Fin n → Nat) (es : List (Fin n × Fin n)) (i : Fin n) (t : Nat) : Prop :=
  es.length=t ∧ (ends es).Nodup ∧ i∉ends es ∧
  es.all (fun (a,b) => a != b && copyEdge (ty a) (ty b)) = true

theorem central_five (i : Fin 5) : matchingCert type5 (cert5 i) i 2 := by
  have hc : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 := by omega
  rcases hc with h | h | h | h | h
  · have hi : i = (0 : Fin 5) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (1 : Fin 5) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (2 : Fin 5) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (3 : Fin 5) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (4 : Fin 5) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide

theorem central_seven (i : Fin 7) : matchingCert type7 (cert7 i) i 3 := by
  have hc : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 ∨ i.val=5 ∨ i.val=6 := by omega
  rcases hc with h | h | h | h | h | h | h
  · have hi : i = (0 : Fin 7) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (1 : Fin 7) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (2 : Fin 7) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (3 : Fin 7) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (4 : Fin 7) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (5 : Fin 7) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide
  · have hi : i = (6 : Fin 7) := Fin.ext h
    rw [hi]
    unfold matchingCert
    decide

#print axioms four_obstruction
#print axioms five_cover
#print axioms cover_forbids_exposure
#print axioms central_five
#print axioms central_seven
end Maxima67
