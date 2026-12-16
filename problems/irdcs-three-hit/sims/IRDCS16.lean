import Std

/-! Independent integer verification of the full-row trade in A40's proof.
The analytic matching and probabilistic arguments are not encoded here. -/
namespace IRDCS16

def Full (n a d k : Int) : Prop :=
  1 ≤ a ∧ a ≤ d ∧ 1 < d ∧ 1 ≤ k ∧
  a + (k-1)*d ≤ n ∧ n < a+k*d

def Cong (a d y : Int) : Prop := ∃ z : Int, y = a + z*d

theorem full_iff_index {n a d k y : Int} (h : Full n a d k)
    (hy : 1 ≤ y ∧ y ≤ n) :
    Cong a d y ↔ ∃ z : Int, 0 ≤ z ∧ z < k ∧ y = a+z*d := by
  rcases h with ⟨ha,had,hd,hk,hl,hu⟩
  constructor
  · rintro ⟨z,hz⟩
    have hp : 0 ≤ d := by omega
    have hz0 : 0 ≤ z := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_le_mul_of_nonneg_right (show z ≤ -1 by omega) hp
      simp at hm
      omega
    have hzk : z < k := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_le_mul_of_nonneg_right (show k ≤ z by omega) hp
      omega
    exact ⟨z,hz0,hzk,hz⟩
  · rintro ⟨z,_,_,hz⟩
    exact ⟨z,hz⟩

theorem literal_triple {n a d y : Int} (h : Full n a d 3)
    (hy : 1 ≤ y ∧ y ≤ n) :
    Cong a d y ↔ y ∈ [a,a+d,a+2*d] := by
  rw [full_iff_index h hy]
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro ⟨z,h0,h3,hz⟩
    have hc : z=0 ∨ z=1 ∨ z=2 := by omega
    rcases hc with h0|h1|h2 <;> subst z <;> simp_all
  · rintro (h0|h1|h2)
    · exact ⟨0,by decide,by decide,by simpa using h0⟩
    · exact ⟨1,by decide,by decide,by simpa using h1⟩
    · exact ⟨2,by decide,by decide,h2⟩

theorem literal_quartet {n a d y : Int} (h : Full n a d 4)
    (hy : 1 ≤ y ∧ y ≤ n) :
    Cong a d y ↔ y ∈ [a,a+d,a+2*d,a+3*d] := by
  rw [full_iff_index h hy]
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro ⟨z,h0,h4,hz⟩
    have hc : z=0 ∨ z=1 ∨ z=2 ∨ z=3 := by omega
    rcases hc with h0|h1|h2|h3 <;> subst z <;> simp_all
  · rintro (h0|h1|h2|h3)
    · exact ⟨0,by decide,by decide,by simpa using h0⟩
    · exact ⟨1,by decide,by decide,by simpa using h1⟩
    · exact ⟨2,by decide,by decide,h2⟩
    · exact ⟨3,by decide,by decide,h3⟩

def A (x p q r : Int) := x+2*q-4*p-7*r
def B (x p q r : Int) := x-2*q-2*p-5*r
def C (x r : Int) := x-9*r
def D (p q r : Int) := 2*p-q+2*r
def E (p q r : Int) := 2*p+2*q-r
def F (p q r : Int) := -p+2*q+2*r

def Box (n x p q r : Int) : Prop :=
  100 ≤ n ∧ 24*n ≤ 25*x ∧ x ≤ n ∧
  389*n ≤ 3000*p ∧ 3000*p ≤ 391*n ∧
  359*n ≤ 3000*q ∧ 3000*q ≤ 361*n ∧
  259*n ≤ 3000*r ∧ 3000*r ≤ 261*n

theorem full_trade {n x p q r : Int} (h : Box n x p q r) :
    Full n (A x p q r) (D p q r) 3 ∧
    Full n (B x p q r) (E p q r) 3 ∧
    Full n (C x r) (F p q r) 3 ∧
    Full n (A x p q r) (3*p) 3 ∧
    Full n (B x p q r) (3*q) 3 ∧
    Full n (C x r) (3*r) 4 := by
  unfold Box at h
  rcases h with ⟨hn,hx,hx',hp,hp',hq,hq',hr,hr'⟩
  simp only [Full,A,B,C,D,E,F]
  repeat' apply And.intro
  all_goals omega

theorem point_order {n x p q r : Int} (h : Box n x p q r) :
    B x p q r < A x p q r ∧ A x p q r < C x r ∧
    C x r < B x p q r+3*q ∧ B x p q r+3*q < C x r+3*r ∧
    C x r+3*r < A x p q r+3*p ∧ A x p q r+3*p < C x r+6*r ∧
    C x r+6*r < B x p q r+6*q ∧ B x p q r+6*q < A x p q r+6*p ∧
    A x p q r+6*p < x := by
  unfold Box at h
  rcases h with ⟨hn,hx,hx',hp,hp',hq,hq',hr,hr'⟩
  simp only [A,B,C]
  repeat' apply And.intro
  all_goals omega

theorem modulus_order {n x p q r : Int} (h : Box n x p q r) :
    3*r < F p q r ∧ F p q r < D p q r ∧
    D p q r < 3*q ∧ 3*q < 3*p ∧ 3*p < E p q r := by
  unfold Box at h
  rcases h with ⟨hn,hx,hx',hp,hp',hq,hq',hr,hr'⟩
  simp only [D,E,F]
  repeat' apply And.intro
  all_goals omega

theorem trade_membership (x p q r y : Int) :
  y ∈ [A x p q r, A x p q r+D p q r,A x p q r+2*D p q r,
       B x p q r,B x p q r+E p q r,B x p q r+2*E p q r,
       C x r,C x r+F p q r,C x r+2*F p q r,x] ↔
  y ∈ [A x p q r,A x p q r+3*p,A x p q r+6*p,
       B x p q r,B x p q r+3*q,B x p q r+6*q,
       C x r,C x r+3*r,C x r+6*r,C x r+9*r] := by
  simp only [List.mem_cons,List.not_mem_nil,or_false,A,B,C,D,E,F]
  constructor <;> intro h <;> omega

#print axioms full_iff_index
#print axioms literal_triple
#print axioms literal_quartet
#print axioms full_trade
#print axioms point_order
#print axioms modulus_order
#print axioms trade_membership
end IRDCS16
