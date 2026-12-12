import Std

/- Local arithmetic and combinatorial cores of the all-order k=3 proof.
   The game induction and its exceptional rescue appear in the manuscript. -/
namespace ThreeChoice

def generic (P : Nat) : Nat := (P+2)/4+1

theorem endpoint_drop (l j : Nat) (hj : 1 <= j) (hl : j <= l) :
    (l-j)+((j-1)-2)+(1+min (j-1) 2)=l := by omega

theorem internal_drop (l p q : Nat) (hl : p+q+1=l) :
    let g := 1+min p 2+min q 2-min l 2
    (p-2)+(q-2)+g=l-2 ∧ g<=3 := by
  dsimp
  omega

theorem internal_small_gain (l p q : Nat) (hl : p+q+1=l) :
    let g := 1+min p 2+min q 2-min l 2
    (l<=2 -> g=0) ∧ (l=3 -> g=1) ∧
    (4<=l -> ((p=0 ∨ q=0) -> g=1)) ∧
    (4<=l -> ((p=1 ∨ q=1) -> g=2)) ∧
    (2<=p -> 2<=q -> g=3) := by
  dsimp
  omega

theorem generic_step (P Q : Nat) (h : Q+4<=P) : generic Q+1<=generic P := by
  unfold generic
  omega

theorem r2_surplus (m Q : Nat) (hm : 1<=m) (h : Q+5<=4*m+2) :
    generic Q <= m := by unfold generic; omega

theorem r3_surplus (m Q : Nat) (hm : 1<=m) (h : Q+6<=4*m+3) :
    generic Q <= m := by unfold generic; omega

theorem r2_critical (m Q : Nat) (h : Q+4=4*m+2) :
    Q/4+1=m ∧ Q%4=2 := by omega

theorem r2_to_r3 (m Q : Nat) (h : Q+3=4*m+2) :
    Q/4+1=m ∧ Q%4=3 := by omega

theorem r3_to_r2 (m Q : Nat) (h : Q+5=4*m+3) :
    Q/4+1=m ∧ Q%4=2 := by omega

theorem r3_critical (m Q : Nat) (h : Q+4=4*m+3) :
    Q/4+1=m ∧ Q%4=3 := by omega

-- A tail of length l>=5 and four distinct eligible points always permits
-- an interior ignition j>=3 and a survivor y>=2 at distance at least two.
theorem tail_four (l a b c d : Nat) (hl : 5<=l) (ha : 1<=a)
    (hab : a<b) (hbc : b<c) (hcd : c<d) (hd : d<=l) :
    ∃ j y : Nat,
      (j=a ∨ j=b ∨ j=c ∨ j=d) ∧ (y=a ∨ y=b ∨ y=c ∨ y=d) ∧
      3<=j ∧ j<l ∧ 2<=y ∧ (j+2<=y ∨ y+2<=j) := by
  by_cases h1 : b+2<=c
  · exact ⟨c,b,by omega,by omega,by omega,by omega,by omega,by omega⟩
  by_cases h2 : c+2<=d
  · exact ⟨c,d,by omega,by omega,by omega,by omega,by omega,by omega⟩
  by_cases h3 : d<l
  · exact ⟨d,b,by omega,by omega,by omega,by omega,by omega,by omega⟩
  exact ⟨b,d,by omega,by omega,by omega,by omega,by omega,by omega⟩

-- Aggregate counts after propagation. e is the number of originally
-- positive endpoint gaps; f counts the positive remaining endpoint gaps.
-- i1,i2,i3,i4 count internal remaining gaps of lengths 1,2,3,>=4.
-- The three expressions bound #centers with ignition gain <1,<2,<3.
def D (e i1 i2 i3 i4 : Nat) := e+i1+2*(i2+i3+i4)
def bad1 (i1 i2 : Nat) := i1+2*i2
def bad2 (f i1 i2 i3 i4 : Nat) := f+i1+2*i2+3*i3+2*i4
def bad3 (f i1 i2 i3 i4 : Nat) := 2*f+i1+2*i2+3*i3+4*i4

theorem generic_bad_counts (e f t i1 i2 i3 i4 w4 : Nat)
    (he : e<=2) (hf : f<=e) (ht : f=0 -> t=0) (hw : i4=0 -> w4=0)
    (hP : 5<=e+t+i1+2*i2+3*i3+w4) :
    (D e i1 i2 i3 i4=1 -> bad3 f i1 i2 i3 i4<=2) ∧
    (D e i1 i2 i3 i4=2 -> bad2 f i1 i2 i3 i4<=2) ∧
    (D e i1 i2 i3 i4=3 -> bad1 i1 i2<=2) := by
  unfold D bad1 bad2 bad3
  omega

theorem r2_two_tail_bad (f i1 i2 i3 i4 : Nat) (hf : f<=2) :
    (D 2 i1 i2 i3 i4=4 -> bad1 i1 i2<=2) ∧
    (D 2 i1 i2 i3 i4=3 -> bad2 f i1 i2 i3 i4<=3) := by
  unfold D bad1 bad2
  omega

theorem r2_one_tail_bad (f i1 i2 i3 i4 : Nat) (hf : f<=1) :
    (D 1 i1 i2 i3 i4=4 -> bad1 i1 i2<=3) ∧
    (D 1 i1 i2 i3 i4=3 -> bad2 f i1 i2 i3 i4<=3 ∨ (f=1 ∧ i3=1)) ∧
    (D 1 i1 i2 i3 i4=2 -> bad3 f i1 i2 i3 i4<=3) := by
  unfold D bad1 bad2 bad3
  omega

theorem r3_two_tail_bad (f i1 i2 i3 i4 : Nat) (hf : f<=2) :
    (D 2 i1 i2 i3 i4=5 -> bad1 i1 i2<=3) ∧
    (D 2 i1 i2 i3 i4=4 -> bad2 f i1 i2 i3 i4<=4 ∨ i3=1) ∧
    (D 2 i1 i2 i3 i4=3 -> bad3 f i1 i2 i3 i4<=5) := by
  unfold D bad1 bad2 bad3
  omega

-- The two critical-side options cannot both produce the exceptional
-- unordered endpoint-length pair {4,7} at potential 11.
theorem avoid_exception (l r : Nat) (hl : 3<=l) (hr : 3<=r)
    (h : l+r=13) :
    ¬ (((l-2=4 ∧ r=7) ∨ (l-2=7 ∧ r=4)) ∧
       ((l=4 ∧ r-2=7) ∨ (l=7 ∧ r-2=4))) := by omega

theorem rescue_arithmetic (m : Nat) (hm : 3<=m) :
    4*m-2 >= 10 ∧ 4*m-7 >= 5 ∧
    (4*m-5)%4=3 ∧ (4*m-5)/4+1=m-1 ∧
    (4*m-10)%4=2 ∧ (4*m-10)/4+1=m-2 := by omega

#print axioms endpoint_drop
#print axioms internal_drop
#print axioms internal_small_gain
#print axioms generic_step
#print axioms r2_surplus
#print axioms r3_surplus
#print axioms r2_critical
#print axioms r2_to_r3
#print axioms r3_to_r2
#print axioms r3_critical
#print axioms tail_four
#print axioms generic_bad_counts
#print axioms r2_two_tail_bad
#print axioms r2_one_tail_bad
#print axioms r3_two_tail_bad
#print axioms avoid_exception
#print axioms rescue_arithmetic
end ThreeChoice
