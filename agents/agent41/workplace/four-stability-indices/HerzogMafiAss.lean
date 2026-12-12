import Std
namespace HerzogMafiAss

def AMem (c k X Y Z U : Nat) : Prop :=
  ∃ a b d : Nat, a+b+d=k ∧ (c+1)*a≤X ∧ b≤Y ∧ c*a+b≤Z ∧
    (2*c-1)*b+(2*c+1)*d≤U

def AM (c k X Z : Nat) := min k (min (X/(c+1)) (Z/c))
def BM (c k Y Z a : Nat) := min Y (min (k-a) (Z-c*a))

theorem am_le (c k X Z a : Nat) (hc : 0<c) :
    a≤AM c k X Z ↔ a≤k ∧ (c+1)*a≤X ∧ c*a≤Z := by
  simp only [AM,Nat.le_min]
  rw [Nat.mul_comm (c+1) a, Nat.mul_comm c a]
  rw [Nat.le_div_iff_mul_le (by omega : 0<c+1), Nat.le_div_iff_mul_le hc]

theorem bm_le (c k Y Z a b : Nat) (ha : a≤k) (hz : c*a≤Z) :
    b≤BM c k Y Z a ↔ b≤Y ∧ a+b≤k ∧ c*a+b≤Z := by
  simp only [BM,Nat.le_min]
  omega

theorem muldiff (c a A : Nat) (h : a≤A) : c*A=c*a+c*(A-a) := by
  calc
    c*A = c*(a+(A-a)) := congrArg (fun x => c*x) (by omega)
    _ = _ := Nat.mul_add ..

theorem amem_greedy (c k X Y Z U : Nat) (hc : 0<c) :
    AMem c k X Y Z U ↔
    (2*c+1)*(k-AM c k X Z)≤U+2*BM c k Y Z (AM c k X Z) := by
  let A := AM c k X Z
  let B := BM c k Y Z A
  have hA := (am_le c k X Z A hc).mp (Nat.le_refl _)
  have hB := (bm_le c k Y Z A B hA.1 hA.2.2).mp (Nat.le_refl _)
  have hc' : (2*c-1)+2=2*c+1 := by omega
  constructor
  · rintro ⟨a,b,d,habd,hx,hy,hz,hu⟩
    have ha : a≤A := (am_le c k X Z a hc).mpr ⟨by omega,hx,by omega⟩
    let t := A-a
    have ht : A=a+t := by omega
    have hct : c*A=c*a+c*t := muldiff c a A ha
    have hct' : t≤c*t := by
      simpa using Nat.mul_le_mul_right t (show 1≤c by omega)
    have hb : b≤B+c*t := by
      change b≤min Y (min (k-A) (Z-c*A))+c*t
      omega
    have hdecomp : (2*c+1)*(k-a) = (2*c-1)*b+2*b+(2*c+1)*d := by
      have he : k-a=b+d := by omega
      rw [he,Nat.mul_add]
      have h := congrArg (fun x => x*b) hc'
      rw [Nat.add_mul] at h
      omega
    have hdecomp' : (2*c+1)*(k-a) = (2*c+1)*(k-A)+(2*c+1)*t := by
      have he : k-a=(k-A)+t := by omega
      rw [he,Nat.mul_add]
    have hcost : (2*c+1)*t=2*(c*t)+t := by
      rw [Nat.add_mul,Nat.one_mul,Nat.mul_assoc]
    change (2*c+1)*(k-A)≤U+2*B
    omega
  · intro hm
    change (2*c+1)*(k-A)≤U+2*B at hm
    let d := k-A-B
    have hd : k-A=B+d := by omega
    have hcost : (2*c+1)*(k-A)=(2*c-1)*B+2*B+(2*c+1)*d := by
      rw [hd,Nat.mul_add]
      have h := congrArg (fun x => x*B) hc'
      rw [Nat.add_mul] at h
      omega
    exact ⟨A,B,d,by omega,hA.2.1,hB.1,hB.2.2,by omega⟩

-- Changing only a coordinate that does not alter A or B cannot change membership.
def ASocle (c k X Y Z U : Nat) : Prop :=
  ¬AMem c k X Y Z U ∧ AMem c k (X+1) Y Z U ∧ AMem c k X (Y+1) Z U ∧
    AMem c k X Y (Z+1) U ∧ AMem c k X Y Z (U+1)

theorem a_no_full_socle (c k X Y Z U : Nat) (hc : 0<c) : ¬ASocle c k X Y Z U := by
  rintro ⟨hn,hx,hy,hz,hu⟩
  rw [amem_greedy c k X Y Z U hc] at hn
  rw [amem_greedy c k (X+1) Y Z U hc] at hx
  rw [amem_greedy c k X (Y+1) Z U hc] at hy
  rw [amem_greedy c k X Y (Z+1) U hc] at hz
  let a := AM c k X Z
  let b := BM c k Y Z a
  let ax := AM c k (X+1) Z
  let az := AM c k X (Z+1)
  have ha := (am_le c k X Z a hc).mp (Nat.le_refl _)
  have hax := (am_le c k (X+1) Z ax hc).mp (Nat.le_refl _)
  have haz := (am_le c k X (Z+1) az hc).mp (Nat.le_refl _)
  have hxx : a≤ax := (am_le c k (X+1) Z a hc).mpr ⟨ha.1,by omega,ha.2.2⟩
  have hzz : a≤az := (am_le c k X (Z+1) a hc).mpr ⟨ha.1,ha.2.1,by omega⟩
  change ¬((2*c+1)*(k-a)≤U+2*b) at hn
  change (2*c+1)*(k-ax)≤U+2*BM c k Y Z ax at hx
  change (2*c+1)*(k-a)≤U+2*BM c k (Y+1) Z a at hy
  change (2*c+1)*(k-az)≤U+2*BM c k Y (Z+1) az at hz
  have hxlt : a+1≤ax := by
    apply Classical.byContradiction
    intro h
    have he : ax=a := by omega
    rw [he] at hx
    exact hn hx
  have hylt : Y<min (k-a) (Z-c*a) := by
    apply Classical.byContradiction
    intro h
    have he : BM c k (Y+1) Z a=b := by
      change min (Y+1) (min (k-a) (Z-c*a))=min Y (min (k-a) (Z-c*a))
      omega
    rw [he] at hy
    exact hn hy
  have hb : b=Y := by
    change min Y (min (k-a) (Z-c*a))=Y
    omega
  have hzlt : a+1≤az := by
    apply Classical.byContradiction
    intro h
    have he : az=a := by omega
    rw [he] at hz
    have hb' : BM c k Y (Z+1) a=b := by
      change min Y (min (k-a) (Z+1-c*a))=b
      omega
    rw [hb'] at hz
    exact hn hz
  have hXa : (c+1)*(a+1)≤X := Nat.le_trans (Nat.mul_le_mul_left (c+1) hzlt) haz.2.1
  have hZa : c*(a+1)≤Z := Nat.le_trans (Nat.mul_le_mul_left c hxlt) hax.2.2
  have h := (am_le c k X Z (a+1) hc).mpr ⟨by omega,hXa,hZa⟩
  change a+1≤a at h
  omega

-- Localize away y: every generator product of length k has y exponent at most k.
def ASocleXZU (c k X Z U : Nat) : Prop :=
  ¬AMem c k X k Z U ∧ AMem c k (X+1) k Z U ∧
    AMem c k X k (Z+1) U ∧ AMem c k X k Z (U+1)

theorem a_xzu_necessary (c k X Z U : Nat) (hc : 0<c)
    (hs : ASocleXZU c k X Z U) : c+1≤k := by
  obtain ⟨hn,hx,hz,hu⟩ := hs
  rw [amem_greedy c k X k Z U hc] at hn
  rw [amem_greedy c k (X+1) k Z U hc] at hx
  rw [amem_greedy c k X k (Z+1) U hc] at hz
  let a := AM c k X Z
  let ax := AM c k (X+1) Z
  let az := AM c k X (Z+1)
  have ha := (am_le c k X Z a hc).mp (Nat.le_refl _)
  have hax := (am_le c k (X+1) Z ax hc).mp (Nat.le_refl _)
  have haz := (am_le c k X (Z+1) az hc).mp (Nat.le_refl _)
  have hxx : a≤ax := (am_le c k (X+1) Z a hc).mpr ⟨ha.1,by omega,ha.2.2⟩
  have hzz : a≤az := (am_le c k X (Z+1) a hc).mpr ⟨ha.1,ha.2.1,by omega⟩
  change ¬((2*c+1)*(k-a)≤U+2*BM c k k Z a) at hn
  change (2*c+1)*(k-ax)≤U+2*BM c k k Z ax at hx
  change (2*c+1)*(k-az)≤U+2*BM c k k (Z+1) az at hz
  have hxlt : a+1≤ax := by
    apply Classical.byContradiction
    intro h
    have he : ax=a := by omega
    rw [he] at hx
    exact hn hx
  have hZe : c*(a+1)≤Z := Nat.le_trans (Nat.mul_le_mul_left c hxlt) hax.2.2
  have haz_eq : az=a := by
    apply Classical.byContradiction
    intro h
    have hgt : a+1≤az := by omega
    have hX : (c+1)*(a+1)≤X := Nat.le_trans (Nat.mul_le_mul_left (c+1) hgt) haz.2.1
    have hh := (am_le c k X Z (a+1) hc).mpr ⟨by omega,hX,hZe⟩
    change a+1≤a at hh
    omega
  rw [haz_eq] at hz
  have hcap : Z-c*a<k-a := by
    apply Classical.byContradiction
    intro h
    have he : BM c k k Z a=BM c k k (Z+1) a := by
      change min k (min (k-a) (Z-c*a))=min k (min (k-a) (Z+1-c*a))
      omega
    rw [←he] at hz
    exact hn hz
  rw [Nat.mul_add,Nat.mul_one] at hZe
  omega

theorem a_xzu_sufficient (c k : Nat) (hc : 0<c) (hk : c+1≤k) :
    ASocleXZU c k c c ((2*c+1)*k-2*c-1) := by
  let U := (2*c+1)*k-2*c-1
  have h1 : (2*c+1)*k=(2*c+1)*(k-1)+(2*c+1) := by
    calc
      _ = (2*c+1)*((k-1)+1) := congrArg (fun x => (2*c+1)*x) (by omega)
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  have ha : AM c k c c=0 := by
    have h := (am_le c k c c (AM c k c c) hc).mp (Nat.le_refl _)
    apply Classical.byContradiction
    intro hne
    have hh := Nat.mul_le_mul_left (c+1) (show 1≤AM c k c c by omega)
    rw [Nat.mul_one] at hh
    omega
  have hb : BM c k k c 0=c := by simp [BM]; omega
  change ¬AMem c k c k c U ∧ AMem c k (c+1) k c U ∧
    AMem c k c k (c+1) U ∧ AMem c k c k c (U+1)
  refine ⟨?_,?_,?_,?_⟩
  · rw [amem_greedy c k c k c U hc,ha,hb,Nat.sub_zero]
    omega
  · refine ⟨1,0,k-1,by omega,by simp,by omega,by simp,?_⟩
    simp only [Nat.mul_zero,Nat.zero_add]
    omega
  · refine ⟨0,c+1,k-(c+1),by omega,by simp,by omega,by simp,?_⟩
    have he : k=c+1+(k-(c+1)) := by omega
    have hp : (2*c+1)*k=(2*c+1)*(c+1)+(2*c+1)*(k-(c+1)) := by
      calc
        _ = (2*c+1)*(c+1+(k-(c+1))) := congrArg (fun x => (2*c+1)*x) he
        _ = _ := Nat.mul_add ..
    have hh := congrArg (fun x => x*(c+1)) (show (2*c-1)+2=2*c+1 by omega)
    rw [Nat.add_mul] at hh
    omega
  · rw [amem_greedy c k c k c (U+1) hc,ha,hb,Nat.sub_zero]
    omega

theorem a_xzu_iff (c k : Nat) (hc : 0<c) :
    (∃ X Z U, ASocleXZU c k X Z U) ↔ c+1≤k := by
  constructor
  · rintro ⟨X,Z,U,h⟩
    exact a_xzu_necessary c k X Z U hc h
  · intro hk
    exact ⟨_,_,_,a_xzu_sufficient c k hc hk⟩

-- Localize away z: the cap (c+1)*k suffices for all length-k products.
def ASocleXYU (c k X Y U : Nat) : Prop :=
  ¬AMem c k X Y ((c+1)*k) U ∧ AMem c k (X+1) Y ((c+1)*k) U ∧
    AMem c k X (Y+1) ((c+1)*k) U ∧ AMem c k X Y ((c+1)*k) (U+1)

theorem a_xyu_exists (c k : Nat) (hc : 0<c) (hk : 0<k) :
    ASocleXYU c k c 0 ((2*c+1)*k-1) := by
  let Z := (c+1)*k
  let U := (2*c+1)*k-1
  have h1 : (2*c+1)*k=(2*c+1)*(k-1)+(2*c+1) := by
    calc
      _ = (2*c+1)*((k-1)+1) := congrArg (fun x => (2*c+1)*x) (by omega)
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  have hz : c+1≤Z := by
    simpa [Z] using Nat.mul_le_mul_left (c+1) (show 1≤k by omega)
  change ¬AMem c k c 0 Z U ∧ AMem c k (c+1) 0 Z U ∧
    AMem c k c 1 Z U ∧ AMem c k c 0 Z (U+1)
  refine ⟨?_,?_,?_,?_⟩
  · rintro ⟨a,b,d,habd,hX,hY,hZ,hU⟩
    have ha : a=0 := by
      apply Classical.byContradiction
      intro hne
      have hh := Nat.mul_le_mul_left (c+1) (show 1≤a by omega)
      rw [Nat.mul_one] at hh
      omega
    have hd : d=k := by omega
    rw [hd] at hU
    omega
  · exact ⟨1,0,k-1,by omega,by simp,by simp,by simp; omega,by simp; omega⟩
  · exact ⟨0,1,k-1,by omega,by simp,by omega,by simp; omega,by simp; omega⟩
  · exact ⟨0,0,k,by omega,by simp,by simp,by simp,by simp; omega⟩

-- Localize away x: all length-k products have x exponent at most (c+1)k.
def ASocleYZU (c k Y Z U : Nat) : Prop :=
  ¬AMem c k ((c+1)*k) Y Z U ∧ AMem c k ((c+1)*k) (Y+1) Z U ∧
    AMem c k ((c+1)*k) Y (Z+1) U ∧ AMem c k ((c+1)*k) Y Z (U+1)

theorem a_yzu_c1_impossible (k Y Z U : Nat) : ¬ASocleYZU 1 k Y Z U := by
  rintro ⟨hn,hy,hz,hu⟩
  rw [amem_greedy _ _ _ _ _ _ (by decide : 0<1)] at hn hy
  have ha : AM 1 k ((1+1)*k) Z=min k Z := by simp [AM]
  rw [ha] at hn hy
  have hb (Y' : Nat) : BM 1 k Y' Z (min k Z)=0 := by simp [BM]; omega
  rw [hb Y] at hn
  rw [hb (Y+1)] at hy
  exact hn hy

theorem a_yzu_exists (c k : Nat) (hc : 2≤c) (hk : 0<k) :
    ASocleYZU c k 0 (c-1) ((2*c+1)*k-1) := by
  let X := (c+1)*k
  let U := (2*c+1)*k-1
  have h1 : (2*c+1)*k=(2*c+1)*(k-1)+(2*c+1) := by
    calc
      _ = (2*c+1)*((k-1)+1) := congrArg (fun x => (2*c+1)*x) (by omega)
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  have hx : c+1≤X := by simpa [X] using Nat.mul_le_mul_left (c+1) (show 1≤k by omega)
  change ¬AMem c k X 0 (c-1) U ∧ AMem c k X 1 (c-1) U ∧
    AMem c k X 0 (c-1+1) U ∧ AMem c k X 0 (c-1) (U+1)
  refine ⟨?_,?_,?_,?_⟩
  · rintro ⟨a,b,d,habd,hX,hY,hZ,hU⟩
    have ha : a=0 := by
      apply Classical.byContradiction
      intro hne
      have hh := Nat.mul_le_mul_left c (show 1≤a by omega)
      rw [Nat.mul_one] at hh
      omega
    have hd : d=k := by omega
    rw [hd] at hU
    omega
  · exact ⟨0,1,k-1,by omega,by simp,by omega,by simp; omega,by simp; omega⟩
  · exact ⟨1,0,k-1,by omega,by simp; omega,by simp,by simp; omega,by simp; omega⟩
  · exact ⟨0,0,k,by omega,by simp,by simp,by simp,by simp; omega⟩

theorem a_yzu_iff (c k : Nat) (hc : 0<c) (hk : 0<k) :
    (∃ Y Z U, ASocleYZU c k Y Z U) ↔ 2≤c := by
  constructor
  · rintro ⟨Y,Z,U,h⟩
    by_cases h2 : 2≤c
    · exact h2
    · have he : c=1 := by omega
      rw [he] at h
      exact False.elim (a_yzu_c1_impossible k Y Z U h)
  · intro h
    exact ⟨_,_,_,a_yzu_exists c k h hk⟩

#print axioms a_yzu_iff
#print axioms a_xzu_iff
#print axioms a_xyu_exists
#print axioms amem_greedy
#print axioms a_no_full_socle
end HerzogMafiAss
