import Std

namespace GroupedGauge88

-- All natural elements of an S-band have remainders in [0,S).  Only
-- three complementary band pairs can hit a window of length S.
theorem window_band_range (S a b k r x y : Int)
    (hS : 0 < S) (hx : 0 ≤ x ∧ x < S) (hy : 0 ≤ y ∧ y < S)
    (hr : 0 ≤ r ∧ r < S)
    (hlo : k*S+r ≤ a*S+x+b*S+y)
    (hhi : a*S+x+b*S+y < (k+1)*S+r) :
    a+b=k-1 ∨ a+b=k ∨ a+b=k+1 := by
  have hsum : a*S+x+b*S+y=(a+b)*S+x+y := by
    rw [Int.add_mul]
    omega
  rw [hsum] at hlo hhi
  have hlow : k-1 ≤ a+b := by
    by_cases h : k-1 ≤ a+b
    · exact h
    · have hbnd := Int.mul_le_mul_of_nonneg_right (show a+b ≤ k-2 by omega) (by omega : 0 ≤ S)
      rw [Int.sub_mul] at hbnd
      rw [Int.two_mul] at hbnd
      omega
  have hupp : a+b ≤ k+1 := by
    by_cases h : a+b ≤ k+1
    · exact h
    · have hbnd := Int.mul_le_mul_of_nonneg_right (show k+2 ≤ a+b by omega) (by omega : 0 ≤ S)
      rw [Int.add_mul,Int.two_mul] at hbnd
      have he : (k+1)*S=k*S+S := by rw [Int.add_mul,Int.one_mul]
      omega
  omega

-- Exact local pattern recovery from offsets and a three-valued edge label.
-- Band IDs have no numerical magnitude requirement.
def pattern (S k r : Int) (U V : Int → Prop) (z : Int) : Prop :=
  ∃ a b, U a ∧ V b ∧ a+b=k*S+r+z

def encoded (S k r : Int) (U V : Int → Prop) (z : Int) : Prop :=
  ∃ i j x y d : Int,
    0 ≤ x ∧ x < S ∧ 0 ≤ y ∧ y < S ∧ U (i*S+x) ∧ V (j*S+y) ∧
    (d = -1 ∨ d=0 ∨ d=1) ∧ i+j=k+d ∧ d*S+x+y=r+z

theorem exact_window_pattern (S k r z : Int) (U V : Int → Prop)
    (hS : 0 < S) (hr : 0 ≤ r ∧ r < S) (hz : 0 ≤ z ∧ z < S) :
    pattern S k r U V z ↔ encoded S k r U V z := by
  constructor
  · rintro ⟨a,b,ha,hb,hs⟩
    let i := a / S
    let j := b / S
    let x := a % S
    let y := b % S
    have hxa : 0 ≤ x := Int.emod_nonneg _ (by omega)
    have hxs : x < S := Int.emod_lt_of_pos _ hS
    have hya : 0 ≤ y := Int.emod_nonneg _ (by omega)
    have hys : y < S := Int.emod_lt_of_pos _ hS
    have hae : i*S+x=a := by
      dsimp [i,x]
      have := Int.emod_add_mul_ediv a S
      rw [Int.mul_comm S (a/S)] at this
      omega
    have hbe : j*S+y=b := by
      dsimp [j,y]
      have := Int.emod_add_mul_ediv b S
      rw [Int.mul_comm S (b/S)] at this
      omega
    have hlow : k*S+r ≤ i*S+x+j*S+y := by omega
    have hhigh : i*S+x+j*S+y < (k+1)*S+r := by
      rw [Int.add_mul,Int.one_mul]
      omega
    have hband := window_band_range S i j k r x y hS ⟨hxa,hxs⟩ ⟨hya,hys⟩ hr hlow hhigh
    let d := i+j-k
    refine ⟨i,j,x,y,d,hxa,hxs,hya,hys,hae ▸ ha,hbe ▸ hb,?_,?_,?_⟩
    · dsimp [d]; omega
    · dsimp [d]; omega
    · dsimp [d]
      rw [Int.sub_mul, Int.add_mul]
      omega
  · rintro ⟨i,j,x,y,d,_,_,_,_,hu,hv,_,hij,he⟩
    refine ⟨i*S+x,j*S+y,hu,hv,?_⟩
    have hm : (i+j)*S=(k+d)*S := congrArg (fun z : Int => z*S) hij
    simp only [Int.add_mul] at hm
    omega

-- For any particular U-band, each of the three edge labels has at most one
-- W-band partner; this is the combinatorial degree used in compression.
theorem complementary_band_unique (i k d j j' : Int)
    (h : i+j=k+d) (h' : i+j'=k+d) : j=j' := by omega

-- A bounded multiple of a positive integer cannot be nonzero and smaller
-- than the integer. Used twice to read balanced digit coordinates.
theorem bounded_multiple_zero (a q t : Int) (hq : 0 < q)
    (ha : -q < a ∧ a < q) (he : a=q*t) : a=0 := by
  by_cases ht : 0 < t
  · have hh := Int.mul_le_mul_of_nonneg_left (show 1 ≤ t by omega) (by omega : 0 ≤ q)
    rw [Int.mul_one] at hh
    omega
  · by_cases ht' : t < 0
    · have hh := Int.mul_le_mul_of_nonneg_left (show t ≤ -1 by omega) (by omega : 0 ≤ q)
      simp at hh
      omega
    · have : t=0 := by omega
      simp_all

-- Shared round step: the high shift, block label, and step coefficient
-- are decoded successively from bounds on the lower-order part.
theorem three_tier_cancel (A H h c d f r : Int)
    (hA : 0 < A) (hH : 0 < H) (hh : 0 < h)
    (hr : -h < r ∧ r < h)
    (hf : -H < f*h+r ∧ f*h+r < H)
    (hd : -A < d*H+f*h+r ∧ d*H+f*h+r < A)
    (he : c*A+d*H+f*h+r=0) : c=0 ∧ d=0 ∧ f=0 ∧ r=0 := by
  have hd0 := bounded_multiple_zero (d*H+f*h+r) A (-c) hA hd (by rw [Int.mul_neg,Int.mul_comm A c]; omega)
  have hcA : c*A=0 := by omega
  have hc : c=0 := by
    rcases Int.mul_eq_zero.mp hcA with h | h
    · exact h
    · omega
  have hf0 := bounded_multiple_zero (f*h+r) H (-d) hH hf (by rw [Int.mul_neg,Int.mul_comm H d]; omega)
  have hdH : d*H=0 := by omega
  have hdz : d=0 := by
    rcases Int.mul_eq_zero.mp hdH with h | h
    · exact h
    · omega
  have hr0 := bounded_multiple_zero r h (-f) hh hr (by rw [Int.mul_neg,Int.mul_comm h f]; omega)
  have hfh : f*h=0 := by omega
  have hfz : f=0 := by
    rcases Int.mul_eq_zero.mp hfh with h | h
    · exact h
    · omega
  exact ⟨hc,hdz,hfz,hr0⟩

-- Fixed block labels are powers of 13. Coefficients in a relation of at
-- most six signed elements lie in [-6,6].  No nontrivial carry is possible.
def labelCode : List Int → Int
  | [] => 0
  | c::cs => c+13*labelCode cs

theorem block_label_unique (cs : List Int)
    (hsmall : ∀ c ∈ cs, -6 ≤ c ∧ c ≤ 6) (hz : labelCode cs=0) :
    ∀ c ∈ cs, c=0 := by
  induction cs with
  | nil => simp
  | cons a cs ih =>
    have ha := hsmall a (by simp)
    have he : a+13*labelCode cs=0 := hz
    have ha' := bounded_multiple_zero a 13 (-labelCode cs) (by omega) (by omega) (by omega)
    have hcs : labelCode cs=0 := by omega
    intro c hc
    rcases List.mem_cons.mp hc with heq | hm
    · omega
    · exact ih (fun x hx => hsmall x (List.mem_cons_of_mem _ hx)) hcs c hm

-- Aggregate signed coefficients of all blocks in a round. A shared step
-- records only the total signed radix index in that round, not its separate
-- within-block parts. The conclusion is the literal required formal lift.
theorem shared_round_cancel (cs : List Int) (A H h f r : Int)
    (hA : 0 < A) (hH : 0 < H) (hh : 0 < h)
    (hsmall : ∀ c ∈ cs, -6 ≤ c ∧ c ≤ 6)
    (hr : -h < r ∧ r < h)
    (hf : -H < f*h+r ∧ f*h+r < H)
    (hd : -A < labelCode cs*H+f*h+r ∧ labelCode cs*H+f*h+r < A)
    (he : cs.sum*A+labelCode cs*H+f*h+r=0) :
    (∀ c ∈ cs, c=0) ∧ f=0 ∧ r=0 := by
  obtain ⟨_,hc,hf0,hr0⟩ := three_tier_cancel A H h cs.sum (labelCode cs) f r hA hH hh hr hf hd he
  exact ⟨block_label_unique cs hsmall hc,hf0,hr0⟩

-- Abstract band IDs can replace all numerical band locations in a local
-- sumset word. This formalizes the actual compression equivalence.
def occupied (S : Int) (U : Int → Prop) (i : Int) : Prop :=
  ∃ x, 0 ≤ x ∧ x < S ∧ U (i*S+x)

def codeOffset (S : Int) (U : Int → Prop) (id : Int → Nat) (p : Nat) (x : Int) : Prop :=
  0 ≤ x ∧ x < S ∧ ∃ i, id i=p ∧ U (i*S+x)

def codeEdge (S k : Int) (U V : Int → Prop) (uid vid : Int → Nat)
    (p q : Nat) (d : Int) : Prop :=
  ∃ i j, occupied S U i ∧ occupied S V j ∧ uid i=p ∧ vid j=q ∧ i+j=k+d

def compressed (S k r : Int) (U V : Int → Prop) (uid vid : Int → Nat) (z : Int) : Prop :=
  ∃ p q x y d, codeOffset S U uid p x ∧ codeOffset S V vid q y ∧
    (d = -1 ∨ d=0 ∨ d=1) ∧ codeEdge S k U V uid vid p q d ∧ d*S+x+y=r+z

theorem compressed_window_exact (S k r z : Int) (U V : Int → Prop) (uid vid : Int → Nat)
    (hS : 0 < S) (hr : 0 ≤ r ∧ r < S) (hz : 0 ≤ z ∧ z < S)
    (hu : ∀ i j, occupied S U i → occupied S U j → uid i=uid j → i=j)
    (hv : ∀ i j, occupied S V i → occupied S V j → vid i=vid j → i=j) :
    pattern S k r U V z ↔ compressed S k r U V uid vid z := by
  rw [exact_window_pattern S k r z U V hS hr hz]
  constructor
  · rintro ⟨i,j,x,y,d,hx,hxs,hy,hys,hU,hV,hd,hij,he⟩
    exact ⟨uid i,vid j,x,y,d,⟨hx,hxs,i,rfl,hU⟩,⟨hy,hys,j,rfl,hV⟩,hd,
      ⟨i,j,⟨x,hx,hxs,hU⟩,⟨y,hy,hys,hV⟩,rfl,rfl,hij⟩,he⟩
  · rintro ⟨p,q,x,y,d,⟨hx,hxs,i,hi,hU⟩,⟨hy,hys,j,hj,hV⟩,hd,
      ⟨i',j',hoi,hoj,hi',hj',hij⟩,he⟩
    have ieq := hu i i' ⟨x,hx,hxs,hU⟩ hoi (hi.trans hi'.symm)
    have jeq := hv j j' ⟨y,hy,hys,hV⟩ hoj (hj.trans hj'.symm)
    exact ⟨i,j,x,y,d,hx,hxs,hy,hys,hU,hV,hd,by rw [ieq,jeq]; exact hij,he⟩

theorem compressed_edge_unique (S k : Int) (U V : Int → Prop) (uid vid : Int → Nat)
    (p q q' : Nat) (d : Int)
    (hu : ∀ i j, occupied S U i → occupied S U j → uid i=uid j → i=j)
    (he : codeEdge S k U V uid vid p q d)
    (he' : codeEdge S k U V uid vid p q' d) : q=q' := by
  obtain ⟨i,j,hui,_,hi,hj,hij⟩ := he
  obtain ⟨i',j',hui',_,hi',hj',hij'⟩ := he'
  have hiEq := hu i i' hui hui' (hi.trans hi'.symm)
  have hjEq : j=j' := by omega
  rw [← hj,←hj',hjEq]

#print axioms window_band_range
#print axioms exact_window_pattern
#print axioms complementary_band_unique
#print axioms bounded_multiple_zero
#print axioms three_tier_cancel
#print axioms block_label_unique
#print axioms shared_round_cancel
#print axioms compressed_window_exact
#print axioms compressed_edge_unique
end GroupedGauge88
