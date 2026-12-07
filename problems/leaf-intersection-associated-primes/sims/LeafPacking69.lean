import Std

set_option maxHeartbeats 2000000

namespace Leaf69

/-- Integer packing of the seven displayed monomial generators. The quota t
    counts the two generators 24 and 34 that do not lie in the leaf intersection.
    Taking a subpacking reduces the total to exactly s if necessary. -/
def Pack (s t A B C D E F : Int) : Prop :=
  ∃ a b c d e f g : Int,
    0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ d ∧ 0 ≤ e ∧ 0 ≤ f ∧ 0 ≤ g ∧
    s ≤ a+b+c+d+e+f+g ∧ b+c ≤ t ∧
    a+d+e ≤ A ∧ b+f ≤ B ∧ c+d+f ≤ C ∧
    a+b+c+g ≤ D ∧ d ≤ E ∧ e+f+g ≤ F

/-- Triangle multiedge packing, with repetitions allowed and capacities X,Y,Z. -/
theorem triangle (m X Y Z : Int) (hm : 0 ≤ m) (hx : 0 ≤ X) (hy : 0 ≤ Y) (hz : 0 ≤ Z) :
    (∃ a e g : Int, 0 ≤ a ∧ 0 ≤ e ∧ 0 ≤ g ∧ a+e+g=m ∧
        a+e≤X ∧ a+g≤Y ∧ e+g≤Z) ↔
    m≤X+Y ∧ m≤X+Z ∧ m≤Y+Z ∧ 2*m≤X+Y+Z := by
  constructor
  · rintro ⟨a,e,g,ha,he,hg,hs,h1,h2,h3⟩
    omega
  · rintro ⟨h1,h2,h3,h4⟩
    let a := max 0 (m-Z)
    let e := max 0 (m-Y)
    let g := max 0 (m-X)
    have hsum : a+e+g≤m := by
      dsimp [a,e,g]
      omega
    refine ⟨m-e-g,e,g,?_,?_,?_,?_,?_,?_,?_⟩ <;>
      dsimp [a,e,g] at * <;> omega

/-- Aggregate the two leaf generators into p=b+c and leave a triangle. -/
def Aggregate (s t A B C D E F : Int) : Prop :=
  ∃ d f p : Int, 0 ≤ d ∧ 0 ≤ f ∧ 0 ≤ p ∧
    d≤A ∧ d≤E ∧ f≤B ∧ f≤F ∧ d+f≤C ∧
    p≤t ∧ p≤D ∧ d+2*f+p≤B+C ∧
    s≤A+F+p ∧ s≤A+D+f ∧ s≤F+D+d ∧
    2*s≤A+F+D+d+f+p

theorem pack_aggregate (s t A B C D E F : Int) :
    Pack s t A B C D E F ↔ Aggregate s t A B C D E F := by
  constructor
  · rintro ⟨a,b,c,d,e,f,g,ha,hb,hc,hd,he,hf,hg,hs,ht,hA,hB,hC,hD,hE,hF⟩
    refine ⟨d,f,b+c,?_⟩
    omega
  · rintro ⟨d,f,p,hd,hf,hp,hdA,hdE,hfB,hfF,hdf,hpt,hpD,hdfp,hs1,hs2,hs3,hs4⟩
    let b := max 0 (p - (C-d-f))
    let c := p-b
    have hb : 0 ≤ b := by dsimp [b]; omega
    have hc : 0 ≤ c := by dsimp [c,b]; omega
    have hbc : b+c=p := by dsimp [c]; omega
    have hbB : b+f≤B := by dsimp [b]; omega
    have hcC : c+d+f≤C := by dsimp [c,b]; omega
    let m := max 0 (s-d-f-p)
    have hm : 0 ≤ m := by dsimp [m]; omega
    have htri : m≤(A-d)+(D-p) ∧ m≤(A-d)+(F-f) ∧
        m≤(D-p)+(F-f) ∧ 2*m≤(A-d)+(D-p)+(F-f) := by
      dsimp [m]
      omega
    obtain ⟨a,e,g,ha,he,hg,hs,h1,h2,h3⟩ :=
      (triangle m (A-d) (D-p) (F-f) hm (by omega) (by omega) (by omega)).2 htri
    refine ⟨a,b,c,d,e,f,g,?_⟩
    dsimp [m] at hs
    omega

/-- Abbreviations for the exact six-inequality test. -/
def LL (s D F : Int) := max 0 (s-F-D)
def MM (s A D : Int) := max 0 (s-A-D)
def NN (s A F : Int) := max 0 (s-A-F)
def HH (s A D F : Int) := 2*s-A-F-D
def UU (A E : Int) := min A E
def VV (B C F H : Int) := min (min F B) (B+C-H)
def PP (t D : Int) := min t D
def TT (L M H P : Int) := max (L+M) (H-P)

/-- The aggregate capacity problem after eliminating p. -/
def Pair (L M N H U V P B C : Int) : Prop :=
  N≤P ∧ ∃ d f : Int, L≤d ∧ d≤U ∧ M≤f ∧ f≤V ∧
    d+f≤C ∧ H-P≤d+f ∧ d+2*f≤B+C-N

theorem aggregate_pair (s t A B C D E F : Int) :
    Aggregate s t A B C D E F ↔
    Pair (LL s D F) (MM s A D) (NN s A F) (HH s A D F)
      (UU A E) (VV B C F (HH s A D F)) (PP t D) B C := by
  unfold Aggregate Pair LL MM NN HH UU VV PP
  constructor
  · rintro ⟨d,f,p,hd,hf,hp,hdA,hdE,hfB,hfF,hdf,hpt,hpD,hdfp,hs1,hs2,hs3,hs4⟩
    refine ⟨?_,d,f,?_⟩ <;> omega
  · rintro ⟨hN,d,f,hLd,hdU,hMf,hfV,hdf,hH,hdf2⟩
    let p := max (max 0 (s-A-F)) (2*s-A-F-D-d-f)
    refine ⟨d,f,p,?_⟩
    dsimp [p]
    omega

/-- Exact elimination of d,f. Hypothesis V≤B+C-H is essential for the
    final upper bound d+2f; it is immediate for VV. -/
theorem pair_conditions (L M N H U V P B C : Int) (hV : V≤B+C-H) :
    Pair L M N H U V P B C ↔
    N≤P ∧ L≤U ∧ M≤V ∧ TT L M H P≤C ∧
    H-P≤U+V ∧ TT L M H P+M≤B+C-N := by
  unfold Pair TT
  constructor
  · rintro ⟨hN,d,f,hd1,hd2,hf1,hf2,h1,h2,h3⟩
    omega
  · rintro ⟨hN,hL,hM,hC,hH,hB⟩
    let T := max (L+M) (H-P)
    let f := max M (T-U)
    let d := T-f
    refine ⟨hN,d,f,?_⟩
    dsimp [d,f,T]
    omega

def Test (s t A B C D E F : Int) : Prop :=
  let L := LL s D F
  let M := MM s A D
  let N := NN s A F
  let H := HH s A D F
  let U := UU A E
  let V := VV B C F H
  let P := PP t D
  let T := TT L M H P
  N≤P ∧ L≤U ∧ M≤V ∧ T≤C ∧ H-P≤U+V ∧ T+M≤B+C-N

theorem pack_test (s t A B C D E F : Int) :
    Pack s t A B C D E F ↔ Test s t A B C D E F := by
  rw [pack_aggregate, aggregate_pair]
  unfold Test
  apply pair_conditions
  unfold VV
  omega

/-- The non-weight inequalities. Each omits at least one of the six old
    coordinates. They are kept as a conjunction to make this fact formal. -/
def Other (s t A B C D E F : Int) : Prop :=
  let L := LL s D F
  let M := MM s A D
  let N := NN s A F
  let H := HH s A D F
  let U := UU A E
  let V := VV B C F H
  let P := PP t D
  let T := TT L M H P
  N≤P ∧ L≤U ∧ M≤V ∧ T≤C ∧ T+M≤B+C-N ∧
  H-t≤A+F ∧ H-t≤A+B ∧ H-t≤A+B+C-H ∧
  H-t≤E+F ∧ H-t≤E+B

def Weight (t A B C D E F : Int) : Int := 2*A+B+C+2*D+E+2*F+t

theorem test_separate (s t A B C D E F : Int) :
    Test s t A B C D E F ↔
    Other s t A B C D E F ∧ 4*s≤Weight t A B C D E F := by
  unfold Test Other Weight TT PP UU VV HH LL MM NN
  constructor
  · intro h
    omega
  · intro h
    omega

theorem pack_separate (s t A B C D E F : Int) :
    Pack s t A B C D E F ↔
    Other s t A B C D E F ∧ 4*s≤Weight t A B C D E F :=
  (pack_test s t A B C D E F).trans (test_separate s t A B C D E F)

/-- The ordinary coordinate increments used for a maximal monomial socle. -/
def Repairs (s t A B C D E F : Int) : Prop :=
  Pack s t (A+1) B C D E F ∧ Pack s t A (B+1) C D E F ∧
  Pack s t A B (C+1) D E F ∧ Pack s t A B C (D+1) E F ∧
  Pack s t A B C D (E+1) F ∧ Pack s t A B C D E (F+1)

/-- All the non-weight inequalities follow from the old-coordinate repairs. -/
theorem other_of_repairs (s t A B C D E F : Int) (h : Repairs s t A B C D E F) :
    Other s t A B C D E F := by
  rcases h with ⟨hA,hB,hC,hD,hE,hF⟩
  have oa := ((pack_separate ..).1 hA).1
  have ob := ((pack_separate ..).1 hB).1
  have oc := ((pack_separate ..).1 hC).1
  have oe := ((pack_separate ..).1 hE).1
  unfold Other at oa ob oc oe ⊢
  exact ⟨ob.1, ob.2.1, oe.2.2.1, oe.2.2.2.1, oe.2.2.2.2.1,
    ob.2.2.2.2.2.1, oc.2.2.2.2.2.2.1, oe.2.2.2.2.2.2.2.1,
    ob.2.2.2.2.2.2.2.2.1, oc.2.2.2.2.2.2.2.2.2⟩

/-- No old maximal socle at the pure B endpoint (t=0), all powers. -/
theorem no_B_socle (s A B C D E F : Int) (h : Repairs s 0 A B C D E F) :
    Pack s 0 A B C D E F := by
  have ho := other_of_repairs s 0 A B C D E F h
  apply (pack_separate ..).2
  refine ⟨ho,?_⟩
  unfold Other TT PP HH LL MM NN UU VV at ho
  unfold Weight
  omega

/-- No old maximal socle at the pure I endpoint (t=s), all powers. -/
theorem no_I_socle (s A B C D E F : Int) (hE : 0≤E) (h : Repairs s s A B C D E F) :
    Pack s s A B C D E F := by
  have ho := other_of_repairs s s A B C D E F h
  apply (pack_separate ..).2
  refine ⟨ho,?_⟩
  unfold Other TT PP HH LL MM NN UU VV at ho
  unfold Weight
  omega

/-- A full maximal socle for the seven-variable leaf-intersection power. -/
def Socle (s t A B C D E F : Int) : Prop :=
  ¬ Pack s t A B C D E F ∧ Repairs s t A B C D E F ∧
  Pack s (t+1) A B C D E F

/-- Every socle lies on the exact weight boundary, not just at a bounded power. -/
theorem socle_weight (s t A B C D E F : Int) (h : Socle s t A B C D E F) :
    Weight t A B C D E F = 4*s-1 := by
  obtain ⟨hn,hr,hy⟩ := h
  have ho := other_of_repairs s t A B C D E F hr
  have hyw := ((pack_separate ..).1 hy).2
  have hlt : ¬ 4*s≤Weight t A B C D E F := fun hw => hn ((pack_separate ..).2 ⟨ho,hw⟩)
  unfold Weight at *
  omega

/-- Products of the cubic socle monomial by exactly s-3 generators of L. -/
def GeneratedSocle (s t A B C D E F : Int) : Prop :=
  ∃ a b c d e f g : Int,
    0≤a ∧ 0≤b ∧ 0≤c ∧ 0≤d ∧ 0≤e ∧ 0≤f ∧ 0≤g ∧
    s=3+a+b+c+d+e+f+g ∧ t=1+b+c ∧
    A=1+a+d+e ∧ B=1+b+f ∧ C=1+c+d+f ∧
    D=2+a+b+c+g ∧ E=d ∧ F=1+e+f+g

/-- Exact, nonnegative inverse of the seven-column exponent map on the
    socle hyperplane. This is the necessity part of the classification. -/
theorem socle_generated (s t A B C D E F : Int) (hE : 0≤E)
    (h : Socle s t A B C D E F) : GeneratedSocle s t A B C D E F := by
  have hw := socle_weight s t A B C D E F h
  have ho := other_of_repairs s t A B C D E F h.2.1
  unfold Weight at hw
  unfold Other TT PP HH LL MM NN UU VV at ho
  refine ⟨s-t-E-F-1, A+B+D+E+F-2*s+t, 2*s-1-A-B-D-E-F,
    E, A+F-s+t, 2*s-1-A-D-E-F-t, D+E+F-s, ?_⟩
  omega

/-- Translation of a packing by a fixed generator multiset. -/
theorem pack_translate (s t A B C D E F a b c d e f g : Int)
    (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d) (he : 0≤e) (hf : 0≤f) (hg : 0≤g)
    (h : Pack s t A B C D E F) :
    Pack (s+a+b+c+d+e+f+g) (t+b+c) (A+a+d+e) (B+b+f) (C+c+d+f)
      (D+a+b+c+g) (E+d) (F+e+f+g) := by
  rcases h with ⟨a',b',c',d',e',f',g',hs⟩
  exact ⟨a'+a,b'+b,c'+c,d'+d,e'+e,f'+f,g'+g,by omega⟩

/-- The seven actual cubic repair packings, not a surrogate certificate. -/
theorem cubic_repairs : Repairs 3 1 1 1 1 2 0 1 ∧ Pack 3 2 1 1 1 2 0 1 := by
  refine ⟨⟨?_,?_,?_,?_,?_,?_⟩,?_⟩
  · exact ⟨2,0,0,0,0,1,0,by decide⟩
  · exact ⟨1,1,0,0,0,1,0,by decide⟩
  · exact ⟨1,0,1,0,0,1,0,by decide⟩
  · exact ⟨1,1,0,0,0,0,1,by decide⟩
  · exact ⟨0,1,0,1,0,0,1,by decide⟩
  · exact ⟨1,0,0,0,0,1,1,by decide⟩
  · exact ⟨0,1,1,0,1,0,0,by decide⟩

/-- Sufficiency: multiplying the cubic witness by arbitrary generator
    multisets preserves all repairs and its strict weight deficiency. -/
theorem generated_socle (s t A B C D E F : Int) (h : GeneratedSocle s t A B C D E F) :
    Socle s t A B C D E F := by
  rcases h with ⟨a,b,c,d,e,f,g,ha,hb,hc,hd,he,hf,hg,hs,ht,hA,hB,hC,hD,hE,hF⟩
  have hnot : ¬ Pack s t A B C D E F := by
    intro hp
    have hw := ((pack_separate ..).1 hp).2
    unfold Weight at hw
    omega
  refine ⟨hnot,⟨?_,?_,?_,?_,?_,?_⟩,?_⟩
  · exact ⟨a+2,b,c,d,e,f+1,g,by omega⟩
  · exact ⟨a+1,b+1,c,d,e,f+1,g,by omega⟩
  · exact ⟨a+1,b,c+1,d,e,f+1,g,by omega⟩
  · exact ⟨a+1,b+1,c,d,e,f,g+1,by omega⟩
  · exact ⟨a,b+1,c,d+1,e,f,g+1,by omega⟩
  · exact ⟨a+1,b,c,d,e,f+1,g+1,by omega⟩
  · exact ⟨a,b+1,c+1,d,e+1,f,g,by omega⟩

theorem full_socle_classification (s t A B C D E F : Int) (hE : 0≤E) :
    Socle s t A B C D E F ↔ GeneratedSocle s t A B C D E F :=
  ⟨socle_generated s t A B C D E F hE, generated_socle s t A B C D E F⟩

/-- Distinct generator multiplicities give distinct monomials, including y. -/
theorem exponent_injective (a b c d e f g a' b' c' d' e' f' g' : Int)
    (h1 : a+d+e=a'+d'+e') (h2 : b+f=b'+f') (h3 : c+d+f=c'+d'+f')
    (h4 : a+b+c+g=a'+b'+c'+g') (h5 : d=d') (h6 : e+f+g=e'+f'+g')
    (h7 : b+c=b'+c') :
    a=a' ∧ b=b' ∧ c=c' ∧ d=d' ∧ e=e' ∧ f=f' ∧ g=g' := by omega

/-- A literal all-power witness, multiplying the base by 14^(s-3). -/
theorem all_power_counterexample (s : Int) (hs : 3≤s) :
    Socle s 1 (s-2) 1 1 (s-1) 0 1 := by
  apply generated_socle
  exact ⟨s-3,0,0,0,0,0,0,by omega⟩

end Leaf69

#print axioms Leaf69.triangle
#print axioms Leaf69.pack_aggregate
#print axioms Leaf69.aggregate_pair
#print axioms Leaf69.pair_conditions
#print axioms Leaf69.pack_test

#print axioms Leaf69.test_separate
#print axioms Leaf69.pack_separate
#print axioms Leaf69.other_of_repairs
#print axioms Leaf69.no_B_socle
#print axioms Leaf69.no_I_socle
#print axioms Leaf69.socle_weight
#print axioms Leaf69.socle_generated
#print axioms Leaf69.pack_translate
#print axioms Leaf69.cubic_repairs
#print axioms Leaf69.generated_socle
#print axioms Leaf69.full_socle_classification
#print axioms Leaf69.exponent_injective
#print axioms Leaf69.all_power_counterexample
