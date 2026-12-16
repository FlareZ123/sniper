import Std

namespace MinusTwoRatio68

-- Arithmetic certificates used in the proof, not a formalization of monoid semantics.

theorem lowerMod (p h j : Nat) (hp : p+1=2*h) (hj : 1<=j ∧ j<h) :
    (2*j)%p=2*j := by
  apply Nat.mod_eq_of_lt
  omega

theorem upperMod (p h j : Nat) (hp : p+1=2*h) (hj : h<=j ∧ j<p) :
    (2*j)%p=2*j-p := by
  have he : 2*j=(2*j-p)+p := by omega
  calc
    (2*j)%p = ((2*j-p)+p)%p := congrArg (fun x : Nat => x%p) he
    _ = (2*j-p)%p := by rw [Nat.add_mod_right]
    _ = 2*j-p := Nat.mod_eq_of_lt (by omega)

theorem middleRecord (p h : Nat) (hp : p+1=2*h) (hh : 3<=h) :
    (2*h)%p=1 ∧ ∀ j : Nat, 1<=j → j<h → 1<(2*j)%p := by
  constructor
  · rw [upperMod p h h hp (by omega)]
    omega
  · intro j hj1 hj2
    rw [lowerMod p h j hp ⟨hj1,hj2⟩]
    omega

theorem noLaterRecord (p h j : Nat) (hp : p+1=2*h) (hj : h<j ∧ j<p) :
    1<(2*j)%p := by
  rw [upperMod p h j hp (by omega)]
  omega

theorem pairHeight (p h : Nat) (hp : p+1=2*h) : h+h=p+1 := by omega

theorem pairQuota (a p h : Nat) (ha : 1<=a) (hh : 3<=h) (hp : p+1=2*h) :
    2*(a*h-1)=a*p-2+a := by
  have he : a*p+a=2*(a*h) := by
    calc
      a*p+a = a*(p+1) := by rw [Nat.mul_add,Nat.mul_one]
      _ = a*(2*h) := by rw [hp]
      _ = 2*(a*h) := by rw [← Nat.mul_assoc,Nat.mul_comm a 2,Nat.mul_assoc]
  have hap : 2<=a*p := by
    have hm := Nat.mul_le_mul_right p ha
    rw [Nat.one_mul] at hm
    omega
  have hah : 1<=a*h := Nat.mul_pos (by omega) (by omega)
  omega

theorem countEarly (p h r t c n z : Nat) (_hh : 3<=h) (hp : p+1=2*h)
    (ht : t+2<=h) (hn : n<=h) (hz : n<=z)
    (hH : p*c+z<=p*r+t+1) : c+n<=r+h-1 := by
  have hc : c<=r := by
    by_cases hcr : c<=r
    · exact hcr
    · have hm:=Nat.mul_le_mul_left p (show r+1<=c by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      omega
  by_cases he : c=r
  · subst c
    omega
  · omega

theorem countLate (p h r t c n z : Nat) (hh : 3<=h) (hp : p+1=2*h)
    (ht : t<p) (hn : n<=h) (hz : n<=z)
    (hH : p*c+z<=p*r+t+1) : c+n<=r+h := by
  have hc : c<=r+1 := by
    by_cases hcr : c<=r+1
    · exact hcr
    · have hm:=Nat.mul_le_mul_left p (show r+2<=c by omega)
      rw [Nat.mul_add] at hm
      omega
  by_cases hcr : c<=r
  · omega
  · have he : c=r+1 := by omega
    subst c
    rw [Nat.mul_add,Nat.mul_one] at hH
    omega

theorem countBoundary (p h r c n z : Nat) (hh : 3<=h) (hp : p+1=2*h)
    (hn : n<=h) (hz : n<=z) (he : c+n=r+h)
    (hH : p*c+z<=p*r+h) : c=r ∧ n=h ∧ z=h := by
  have hc : c<=r := by
    by_cases hcr : c<=r
    · exact hcr
    · have hm:=Nat.mul_le_mul_left p (show r+1<=c by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      omega
  have hc' : c=r := by omega
  subst c
  omega

theorem selectEarly (p r t c z : Nat) (hz : z<=p) (_ht : t+2<=p)
    (hH : p*r+t+2<=p*c+z) : r+1<=c ∨ (c=r ∧ t+2<=z) := by
  by_cases hc : r+1<=c
  · exact Or.inl hc
  · have he : c=r := by
      by_cases he' : c=r
      · exact he'
      · have hm:=Nat.mul_le_mul_left p (show c+1<=r by omega)
        rw [Nat.mul_add,Nat.mul_one] at hm
        omega
    subst c
    exact Or.inr ⟨rfl,by omega⟩

theorem normalizedWitness (p h j c b l : Nat) (hh : 3<=h) (hp : p+1=2*h)
    (hb : b<=1) (hH : p*c+h*b+l=p*j+h) (hl : c+b+l<j+h) :
    c=j ∧ b=1 ∧ l=0 := by
  have hc : c<=j := by
    by_cases hc' : c<=j
    · exact hc'
    · have hm:=Nat.mul_le_mul_left p (show j+1<=c by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      omega
  by_cases hb0 : b=0
  · subst b
    simp only [Nat.mul_zero,Nat.add_zero] at hH hl
    have he : p*j=p*c+p*(j-c) := by
      rw [← Nat.mul_add]
      congr 1
      omega
    by_cases hc' : c=j
    · subst c; omega
    · have hm:=Nat.mul_le_mul_left (p-1) (show 1<=j-c by omega)
      rw [Nat.mul_one] at hm
      have hp' : p*(j-c)=(p-1)*(j-c)+(j-c) := by
        calc
          p*(j-c) = ((p-1)+1)*(j-c) := by congr 1; omega
          _ = (p-1)*(j-c)+(j-c) := by rw [Nat.add_mul,Nat.one_mul]
      omega
  · have hb1 : b=1 := by omega
    subst b
    simp only [Nat.mul_one] at hH
    have he : p*j=p*c+p*(j-c) := by
      rw [← Nat.mul_add]
      congr 1
      omega
    by_cases hc' : c=j
    · subst c; omega
    · have hm:=Nat.mul_le_mul_left (p-1) (show 1<=j-c by omega)
      rw [Nat.mul_one] at hm
      have hp' : p*(j-c)=(p-1)*(j-c)+(j-c) := by
        calc
          p*(j-c) = ((p-1)+1)*(j-c) := by congr 1; omega
          _ = (p-1)*(j-c)+(j-c) := by rw [Nat.add_mul,Nat.one_mul]
      omega

theorem ordinaryQuotaMismatch (a h j D : Nat) (ha : 1<=a) (hh : 3<=h) :
    j*D+(a*h-1)<j*D+a*h := by
  have hpos : 0<a*h := Nat.mul_pos ha (by omega)
  omega

theorem carryGapBudget (d g S B Z A : Int) (_hg : 0<g) (hd : 3*g<=d)
    (hS : 0<S) (hB : 0<=B) (hZ : Z<=3*g) (hA : A=2*d+Z-S-B) : A<3*d := by omega

theorem boundaryLight (g S B M beta Z R : Int) (hg : 0<g) (hS : 0<S) (hB : 0<=B)
    (hZ : Z=g ∨ Z=3*g) (hchi : S+B<=Z) (hbeta : 4*g-Z+S<=beta)
    (hR : R=4*g-Z+S+B) : 0<R ∧ R<=4*g ∧
      M-beta<=M+B-R ∧ M+B-R<M := by omega

theorem carryNecessary (g S beta Z R d A1 A2 : Int)
    (hR : R<=beta) (hA : 2*d+4*g-R<=A1+A2)
    (hbudget : A1+A2<=2*d+Z-S) : 4*g-Z+S<=beta := by omega

theorem separated (g S Z d A : Int) (_hg : 0<g) (hS : 0<S)
    (hd : 3*g<=d) (hz : Z<=3*g) (hs : Z-S<2*g)
    (hA : A=2*d+Z-S) : A<3*d ∧ A<2*d+2*g := by omega

theorem smallRayGood (k g e : Int) (hg : 0<g) (hk : 5*g<=k) (he : e<=2*g) :
    e<k-2*g := by omega

theorem subsetResidueSmall (h E B b : Nat) (hh : 3<=h) (he : E<2*b)
    (hB : h*B<=(h+1)*E) : B<3*b := by
  by_cases hb : B<3*b
  · exact hb
  · have hm:=Nat.mul_le_mul_left h (show 3*b<=B by omega)
    have he' : (h+1)*E<(h+1)*(2*b) := Nat.mul_lt_mul_of_pos_left he (by omega)
    have hprod : h*(3*b)=3*(h*b) := by rw [← Nat.mul_assoc,Nat.mul_comm h 3,Nat.mul_assoc]
    have hprod2 : (h+1)*(2*b)=2*(h*b)+2*b := by
      rw [Nat.add_mul,Nat.one_mul,← Nat.mul_assoc,Nat.mul_comm h 2,Nat.mul_assoc]
    have hb' : 3*b<=h*b := Nat.mul_le_mul_right b hh
    omega

#print axioms lowerMod
#print axioms upperMod
#print axioms middleRecord
#print axioms noLaterRecord
#print axioms pairHeight
#print axioms pairQuota
#print axioms countEarly
#print axioms countLate
#print axioms countBoundary
#print axioms selectEarly
#print axioms normalizedWitness
#print axioms ordinaryQuotaMismatch
#print axioms carryGapBudget
#print axioms boundaryLight
#print axioms carryNecessary
#print axioms separated
#print axioms smallRayGood
#print axioms subsetResidueSmall
end MinusTwoRatio68
