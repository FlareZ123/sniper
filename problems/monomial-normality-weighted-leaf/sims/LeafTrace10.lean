import Std

namespace LeafTrace10

set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Row := Bool × Bool × Bool × Bool

def val (b : Bool) : Int := if b then 1 else 0

def row (r : Row) (a b c d : Int) : Int :=
  val r.1*a + val r.2.1*b + val r.2.2.1*c + val r.2.2.2*d

def fits (rows : ι → Row) (u : ι → Int) (a b c d : Int) : Prop :=
  ∀ i, row (rows i) a b c d ≤ u i

def scaledFits (rows : ι → Row) (u : ι → Int) (q a b c d : Int) : Prop :=
  ∀ i, row (rows i) a b c d ≤ q*u i

-- A strict one-unit margin converts a rational row inequality to an integer one.
theorem ceil_row (q s u t : Int) (hq : 0<q) (h : s ≤ q*u)
    (hs : q*(t-1)<s) : t≤u := by
  by_cases hn : t≤u
  · exact hn
  · have hm := Int.mul_le_mul_of_nonneg_left (show u≤t-1 by omega) (show 0≤q by omega)
    omega

theorem row_add (r : Row) (a b c d A B C D : Int) :
    row r (a+A) (b+B) (c+C) (d+D) = row r a b c d + row r A B C D := by
  simp only [row, Int.mul_add]; omega

theorem row_scale (r : Row) (q a b c d : Int) :
    row r (q*a) (q*b) (q*c) (q*d) = q*row r a b c d := by
  simp only [row,Int.mul_add]
  rw [Int.mul_left_comm (val r.1) q a,Int.mul_left_comm (val r.2.1) q b,
      Int.mul_left_comm (val r.2.2.1) q c,Int.mul_left_comm (val r.2.2.2) q d]

theorem row_nonneg (r : Row) (a b c d : Int) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d) :
    0≤row r a b c d := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

-- The rounded selection in a 3-positive, degree-two residual can be any
-- two positive columns. Here the fourth weight is zero.
theorem two_of_three_ab (r : Row) (q A B C : Int)
    (hq : 0<q) (hA : 0<A) (hB : 0<B) (hC : 0<C)
    (ha : A<q) (hb : B<q) (hc : C<q) (hs : A+B+C=2*q) :
    q*(row r 1 1 0 0-1)<row r A B C 0 := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

theorem one_of_four_a (r : Row) (q A B C D : Int) (hq : 0<q)
    (hA : 0<A) (hB : 0≤B) (hC : 0≤C) (hD : 0≤D) :
    q*(row r 1 0 0 0-1)<row r A B C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

-- For 4 positive fractions of total 2, the pair CD always rounds unless
-- some capacity row is supported on exactly CD. No other row can block it.
theorem two_of_four_cd (r : Row) (q A B C D : Int)
    (hq : 0<q) (hA : 0<A) (hB : 0<B) (hC : 0<C) (hD : 0<D)
    (ha : A<q) (hb : B<q) (hc : C<q) (hd : D<q)
    (hs : A+B+C+D=2*q) (hrow : r ≠ (false,false,true,true)) :
    q*(row r 0 0 1 1-1)<row r A B C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp_all [row,val] <;> omega

theorem three_of_four_abc (r : Row) (q A B C D : Int)
    (hq : 0<q) (hA : 0≤A) (hB : 0≤B) (hC : 0≤C) (hD : 0≤D)
    (ha : A<q) (hb : B<q) (hc : C<q) (hd : D<q)
    (hs : A+B+C+D=3*q) :
    q*(row r 1 1 1 0-1)<row r A B C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

-- Permutation variants for residuals with a zero weight, and degree one.
-- Direct boolean case splits keep these lemmas independent of a finite index library.
theorem two_of_three_ac (r : Row) (q A C D : Int)
    (hq : 0<q) (hA : 0<A) (hC : 0<C) (hD : 0<D)
    (ha : A<q) (hc : C<q) (hd : D<q) (hs : A+C+D=2*q) :
    q*(row r 1 0 1 0-1)<row r A 0 C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

theorem two_of_three_bc (r : Row) (q B C D : Int)
    (hq : 0<q) (hB : 0<B) (hC : 0<C) (hD : 0<D)
    (hb : B<q) (hc : C<q) (hd : D<q) (hs : B+C+D=2*q) :
    q*(row r 0 1 1 0-1)<row r 0 B C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

theorem two_of_three_ab_czero (r : Row) (q A B D : Int)
    (hq : 0<q) (hA : 0<A) (hB : 0<B) (hD : 0<D)
    (ha : A<q) (hb : B<q) (hd : D<q) (hs : A+B+D=2*q) :
    q*(row r 1 1 0 0-1)<row r A B 0 D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

theorem one_of_four_b (r : Row) (q A B C D : Int) (hq : 0<q)
    (hA : 0≤A) (hB : 0<B) (hC : 0≤C) (hD : 0≤D) :
    q*(row r 0 1 0 0-1)<row r A B C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

theorem one_of_four_c (r : Row) (q A B C D : Int) (hq : 0<q)
    (hA : 0≤A) (hB : 0≤B) (hC : 0<C) (hD : 0≤D) :
    q*(row r 0 0 1 0-1)<row r A B C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

theorem one_of_four_d (r : Row) (q A B C D : Int) (hq : 0<q)
    (hA : 0≤A) (hB : 0≤B) (hC : 0≤C) (hD : 0<D) :
    q*(row r 0 0 0 1-1)<row r A B C D := by
  rcases r with ⟨x,y,z,w⟩
  cases x <;> cases y <;> cases z <;> cases w <;> simp [row,val] <;> omega

-- Four-generator residual rounding with no row exactly CD, any integer q.
theorem four_residual (rows : ι → Row) (u : ι → Int) (q h A B C D : Int)
    (hq : 0<q) (hA : 0≤A) (hB : 0≤B) (hC : 0≤C) (hD : 0≤D)
    (ha : A<q) (hb : B<q) (hc : C<q) (hd : D<q)
    (hs : A+B+C+D=q*h) (hf : scaledFits rows u q A B C D)
    (hrow : ∀ i, rows i ≠ (false,false,true,true)) :
    ∃ a b c d : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ 0≤d ∧ a+b+c+d=h ∧ fits rows u a b c d := by
  have hh0 : 0≤h := by
    apply Int.le_of_mul_le_mul_left (a:=q) (b:=0) (c:=h) _ hq
    simp only [Int.mul_zero]; omega
  have hh4 : h<4 := by
    apply (Int.mul_lt_mul_left hq).mp
    have e : q*4=q+q+q+q := by omega
    omega
  have hr : h=0 ∨ h=1 ∨ h=2 ∨ h=3 := by omega
  rcases hr with rfl | rfl | rfl | rfl
  · refine ⟨0,0,0,0,by omega,by omega,by omega,by omega,by omega,?_⟩
    intro i
    have hni := row_nonneg (rows i) A B C D hA hB hC hD
    have hh := hf i
    have h0 : 0≤u i := by
      apply Int.le_of_mul_le_mul_left (a:=q) (b:=0) (c:=u i) _ hq
      simp only [Int.mul_zero]; omega
    simp [row]; exact h0
  · by_cases hA0 : 0<A
    · refine ⟨1,0,0,0,by omega,by omega,by omega,by omega,by omega,?_⟩
      intro i; exact ceil_row _ _ _ _ hq (hf i) (one_of_four_a _ _ _ _ _ _ hq hA0 hB hC hD)
    · by_cases hB0 : 0<B
      · refine ⟨0,1,0,0,by omega,by omega,by omega,by omega,by omega,?_⟩
        intro i; exact ceil_row _ _ _ _ hq (hf i) (one_of_four_b _ _ _ _ _ _ hq hA hB0 hC hD)
      · by_cases hC0 : 0<C
        · refine ⟨0,0,1,0,by omega,by omega,by omega,by omega,by omega,?_⟩
          intro i; exact ceil_row _ _ _ _ hq (hf i) (one_of_four_c _ _ _ _ _ _ hq hA hB hC0 hD)
        · refine ⟨0,0,0,1,by omega,by omega,by omega,by omega,by omega,?_⟩
          intro i; exact ceil_row _ _ _ _ hq (hf i) (one_of_four_d _ _ _ _ _ _ hq hA hB hC (by simp at hs; omega))
  · by_cases hA0 : A=0
    · subst A
      refine ⟨0,1,1,0,by omega,by omega,by omega,by omega,by omega,?_⟩
      intro i; exact ceil_row _ _ _ _ hq (hf i) (two_of_three_bc _ _ _ _ _ hq (by omega) (by omega) (by omega) hb hc hd (by omega))
    · by_cases hB0 : B=0
      · subst B
        refine ⟨1,0,1,0,by omega,by omega,by omega,by omega,by omega,?_⟩
        intro i; exact ceil_row _ _ _ _ hq (hf i) (two_of_three_ac _ _ _ _ _ hq (by omega) (by omega) (by omega) ha hc hd (by omega))
      · by_cases hC0 : C=0
        · subst C
          refine ⟨1,1,0,0,by omega,by omega,by omega,by omega,by omega,?_⟩
          intro i; exact ceil_row _ _ _ _ hq (hf i) (two_of_three_ab_czero _ _ _ _ _ hq (by omega) (by omega) (by omega) ha hb hd (by omega))
        · by_cases hD0 : D=0
          · subst D
            refine ⟨1,1,0,0,by omega,by omega,by omega,by omega,by omega,?_⟩
            intro i; exact ceil_row _ _ _ _ hq (hf i) (two_of_three_ab _ _ _ _ _ hq (by omega) (by omega) (by omega) ha hb hc (by omega))
          · refine ⟨0,0,1,1,by omega,by omega,by omega,by omega,by omega,?_⟩
            intro i; exact ceil_row _ _ _ _ hq (hf i) (two_of_four_cd _ _ _ _ _ _ hq (by omega) (by omega) (by omega) (by omega) ha hb hc hd (by omega) (hrow i))
  · refine ⟨1,1,1,0,by omega,by omega,by omega,by omega,by omega,?_⟩
    intro i; exact ceil_row _ _ _ _ hq (hf i) (three_of_four_abc _ _ _ _ _ _ hq hA hB hC hD ha hb hc hd (by omega))

-- Whole quotients reduce arbitrary root powers to the preceding residual.
theorem four_normal (rows : ι → Row) (u : ι → Int) (q k A B C D : Int)
    (hq : 0<q) (hA : 0≤A) (hB : 0≤B) (hC : 0≤C) (hD : 0≤D)
    (hs : A+B+C+D=q*k) (hf : scaledFits rows u q A B C D)
    (hrow : ∀ i, rows i ≠ (false,false,true,true)) :
    ∃ a b c d : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ 0≤d ∧ a+b+c+d=k ∧ fits rows u a b c d := by
  let a := A/q; let b := B/q; let c := C/q; let d := D/q
  let X := A%q; let Y := B%q; let Z := C%q; let W := D%q
  let h := k-a-b-c-d
  let v : ι → Int := fun i => u i - row (rows i) a b c d
  have ha := Int.ediv_nonneg hA (by omega : 0≤q)
  have hb := Int.ediv_nonneg hB (by omega : 0≤q)
  have hc := Int.ediv_nonneg hC (by omega : 0≤q)
  have hd := Int.ediv_nonneg hD (by omega : 0≤q)
  have eA : q*a+X=A := Int.mul_ediv_add_emod A q
  have eB : q*b+Y=B := Int.mul_ediv_add_emod B q
  have eC : q*c+Z=C := Int.mul_ediv_add_emod C q
  have eD : q*d+W=D := Int.mul_ediv_add_emod D q
  have hsum : X+Y+Z+W=q*h := by
    change X+Y+Z+W=q*(k-a-b-c-d)
    simp only [Int.mul_sub]; omega
  have hfv : scaledFits rows v q X Y Z W := by
    intro i
    have hi := hf i
    rw [←eA,←eB,←eC,←eD,row_add,row_scale] at hi
    change row (rows i) X Y Z W ≤ q*(u i-row (rows i) a b c d)
    rw [Int.mul_sub]; omega
  obtain ⟨p,r,s,t,hp,hr,hs',ht,hst,hfit⟩ := four_residual rows v q h X Y Z W hq
    (Int.emod_nonneg A (by omega)) (Int.emod_nonneg B (by omega))
    (Int.emod_nonneg C (by omega)) (Int.emod_nonneg D (by omega))
    (Int.emod_lt_of_pos A hq) (Int.emod_lt_of_pos B hq)
    (Int.emod_lt_of_pos C hq) (Int.emod_lt_of_pos D hq) hsum hfv hrow
  refine ⟨a+p,b+r,c+s,d+t,by omega,by omega,by omega,by omega,?_,?_⟩
  · dsimp [h] at hst; omega
  · intro i; rw [row_add]; have hi := hfit i; dsimp [v] at hi; omega

-- Exact three-generator marked-count preservation. The mark is arbitrary:
-- for leaf attachment it marks precisely the generators missing both x,z.
def selection (z : Row) (q h A B C a b c : Int) : Prop :=
  0≤a ∧ a≤1 ∧ 0≤b ∧ b≤1 ∧ 0≤c ∧ c≤1 ∧ a+b+c=h ∧
  (a=1 → 0<A) ∧ (b=1 → 0<B) ∧ (c=1 → 0<C) ∧
  row z A B C 0 ≤ q*row z a b c 0

theorem choose_three (z : Row) (q h A B C : Int)
    (hq : 0<q) (hA : 0≤A) (hB : 0≤B) (hC : 0≤C)
    (ha : A<q) (hb : B<q) (hc : C<q) (hs : A+B+C=q*h) :
    ∃ a b c : Int, selection z q h A B C a b c := by
  have hh0 : 0≤h := by
    apply Int.le_of_mul_le_mul_left (a:=q) (b:=0) (c:=h) _ hq
    simp only [Int.mul_zero]; omega
  have hh3 : h<3 := by
    apply (Int.mul_lt_mul_left hq).mp
    have e : q*3=q+q+q := by omega
    omega
  have hh : h=0 ∨ h=1 ∨ h=2 := by omega
  have choices : selection z q h A B C 0 0 0 ∨ selection z q h A B C 1 0 0 ∨
    selection z q h A B C 0 1 0 ∨ selection z q h A B C 0 0 1 ∨
    selection z q h A B C 1 1 0 ∨ selection z q h A B C 1 0 1 ∨
    selection z q h A B C 0 1 1 := by
    rcases z with ⟨x,y,z,w⟩
    rcases hh with rfl | rfl | rfl <;> cases x <;> cases y <;> cases z <;> cases w <;>
      simp [selection,row,val] at * <;> omega
  rcases choices with h0 | h1 | h2 | h3 | h4 | h5 | h6
  · exact ⟨0,0,0,h0⟩
  · exact ⟨1,0,0,h1⟩
  · exact ⟨0,1,0,h2⟩
  · exact ⟨0,0,1,h3⟩
  · exact ⟨1,1,0,h4⟩
  · exact ⟨1,0,1,h5⟩
  · exact ⟨0,1,1,h6⟩

theorem selection_fits (z r : Row) (q h A B C a b c : Int)
    (hq : 0<q) (hA : 0≤A) (hB : 0≤B) (hC : 0≤C)
    (ha : A<q) (hb : B<q) (hc : C<q) (hs : A+B+C=q*h)
    (hsel : selection z q h A B C a b c) :
    q*(row r a b c 0-1)<row r A B C 0 := by
  rcases hsel with ⟨ha0,ha1,hb0,hb1,hc0,hc1,hsel,hpa,hpb,hpc,_⟩
  have ea : a=0 ∨ a=1 := by omega
  have eb : b=0 ∨ b=1 := by omega
  have ec : c=0 ∨ c=1 := by omega
  have he : q*h=q*(a+b+c) := by rw [hsel]
  rcases r with ⟨x,y,z',w⟩
  rcases ea with rfl | rfl <;> rcases eb with rfl | rfl <;> rcases ec with rfl | rfl
  all_goals try omega
  all_goals cases x <;> cases y <;> cases z' <;> cases w <;> simp [row,val] at * <;> omega

theorem three_marked (rows : ι → Row) (u : ι → Int) (z : Row)
    (q k A B C : Int) (hq : 0<q) (hA : 0≤A) (hB : 0≤B) (hC : 0≤C)
    (hs : A+B+C=q*k) (hf : scaledFits rows u q A B C 0) :
    ∃ a b c : Int, 0≤a ∧ 0≤b ∧ 0≤c ∧ a+b+c=k ∧ fits rows u a b c 0 ∧
      row z A B C 0 ≤ q*row z a b c 0 := by
  let a := A/q; let b := B/q; let c := C/q
  let X := A%q; let Y := B%q; let Z := C%q
  let h := k-a-b-c
  let v : ι → Int := fun i => u i-row (rows i) a b c 0
  have ha := Int.ediv_nonneg hA (by omega : 0≤q)
  have hb := Int.ediv_nonneg hB (by omega : 0≤q)
  have hc := Int.ediv_nonneg hC (by omega : 0≤q)
  have eA : q*a+X=A := Int.mul_ediv_add_emod A q
  have eB : q*b+Y=B := Int.mul_ediv_add_emod B q
  have eC : q*c+Z=C := Int.mul_ediv_add_emod C q
  have hsum : X+Y+Z=q*h := by
    change X+Y+Z=q*(k-a-b-c); simp only [Int.mul_sub]; omega
  have hX0 := Int.emod_nonneg A (by omega : q≠0)
  have hY0 := Int.emod_nonneg B (by omega : q≠0)
  have hZ0 := Int.emod_nonneg C (by omega : q≠0)
  have hX := Int.emod_lt_of_pos A hq
  have hY := Int.emod_lt_of_pos B hq
  have hZ := Int.emod_lt_of_pos C hq
  obtain ⟨p,r,s,hsel⟩ := choose_three z q h X Y Z hq hX0 hY0 hZ0 hX hY hZ hsum
  have hfit : fits rows v p r s 0 := by
    intro i
    have hi := hf i
    rw [←eA,←eB,←eC] at hi
    have e : row (rows i) (q*a+X) (q*b+Y) (q*c+Z) 0 =
        q*row (rows i) a b c 0+row (rows i) X Y Z 0 := by
      have ee := row_add (rows i) (q*a) (q*b) (q*c) 0 X Y Z 0
      simp only [Int.zero_add] at ee
      have eee := row_scale (rows i) q a b c 0
      simp only [Int.mul_zero] at eee
      omega
    change row (rows i) (q*a+X) (q*b+Y) (q*c+Z) 0 ≤ q*u i at hi
    rw [e] at hi
    apply ceil_row q (row (rows i) X Y Z 0) (v i) (row (rows i) p r s 0) hq
    · dsimp [v]; rw [Int.mul_sub]; omega
    · exact selection_fits z (rows i) q h X Y Z p r s hq hX0 hY0 hZ0 hX hY hZ hsum hsel
  rcases hsel with ⟨hp0,_,hr0,_,hs0,_,hcount,_,_,_,hmark⟩
  refine ⟨a+p,b+r,c+s,by omega,by omega,by omega,?_,?_,?_⟩
  · dsimp [h] at hcount; omega
  · intro i
    have e := row_add (rows i) a b c 0 p r s 0
    simp only [Int.zero_add] at e
    have hi := hfit i; dsimp [v] at hi
    change row (rows i) (a+p) (b+r) (c+s) 0 ≤ u i
    omega
  · rw [←eA,←eB,←eC]
    have e := row_add z (q*a) (q*b) (q*c) 0 X Y Z 0
    have ee := row_scale z q a b c 0
    have eee := row_add z a b c 0 p r s 0
    simp only [Int.zero_add,Int.mul_zero] at e ee eee
    rw [e,ee,eee,Int.mul_add]
    omega

-- Integer and real allocation have the same scalar inequalities. This
-- theorem checks the integer sufficiency directly; necessity is immediate.
theorem fresh_allocation (t00 t10 t01 dx dz b : Int)
    (ht0 : 0≤t00) (ht1 : 0≤t10) (ht2 : 0≤t01)
    (hx : 0≤dx) (hz : 0≤dz) (h1 : dx≤t00+t01) (h2 : dz≤t00+t10)
    (hb1 : dx≤b) (hb2 : dz≤b) (hb3 : dx+dz≤b+t00) :
    ∃ f00 f10 f01 : Int, 0≤f00 ∧ f00≤t00 ∧ 0≤f10 ∧ f10≤t10 ∧
      0≤f01 ∧ f01≤t01 ∧ dx≤f00+f01 ∧ dz≤f00+f10 ∧ f00+f10+f01≤b := by
  let f00 := min t00 (max dx dz)
  let f10 := max 0 (dz-f00)
  let f01 := max 0 (dx-f00)
  refine ⟨f00,f10,f01,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
    dsimp [f00,f10,f01] <;> omega

-- The two explicit old ideals: rows describe variable incidences.
def unweightedRows : Fin 7 → Row := fun i =>
  #[(true,true,false,false),(true,false,true,false),(true,false,false,true),
    (false,true,true,false),(false,true,false,true),(false,false,true,false),
    (false,false,false,true)][i.val]!

def weightedRows : Fin 5 → Row := fun i =>
  #[(true,true,false,false),(true,false,true,false),(true,false,false,true),
    (false,true,false,true),(false,false,true,true)][i.val]!

-- The weighted example has missing pair BC; put original D in slot B, and original B,C in slots C,D so the missing pair is CD for the general theorem.
def weightedRowsPerm : Fin 5 → Row := fun i =>
  #[(true,false,true,false),(true,false,false,true),(true,true,false,false),
    (false,true,true,false),(false,true,false,true)][i.val]!

theorem unweighted_rows_ok : ∀ i, unweightedRows i ≠ (false,false,true,true) := by decide

theorem weighted_rows_ok : ∀ i, weightedRowsPerm i ≠ (false,false,true,true) := by decide

-- The product witnesses in the original order are exact row identities.
theorem unweighted_root : ∀ i, row (unweightedRows i) 1 1 1 1 ≤ 2 := by decide

theorem weighted_root : ∀ i, row (weightedRows i) 1 1 1 1 ≤ 2 := by decide

-- In each example at k=2, x=z=1 and y budget <2 ell, one fresh
-- generator must omit both x and z. Such a generator cannot accompany any
-- old generator at the all-one old exponent vector. Repeated generators
-- are included by quantifying all four multiplicities.
theorem unweighted_no_pair (a b c d : Int) (ha : 0≤a) (hb : 0≤b)
    (hc : 0≤c) (hd : 0≤d) (hs : a+b+c+d=2) (hzero : 1≤a+b)
    (h0 : a+b≤1) (h1 : a+c≤1) (h2 : a+d≤1)
    (h3 : b+c≤1) (h4 : b+d≤1) : False := by omega

theorem weighted_no_pair (a b c d : Int) (ha : 0≤a) (hb : 0≤b)
    (hc : 0≤c) (hd : 0≤d) (hs : a+b+c+d=2) (hzero : 1≤a)
    (h0 : a+b≤1) (h1 : a+c≤1) (h2 : a+d≤1) : False := by omega

-- For every ell >= 2 the doubled witness has sufficient fresh budget,
-- but the unscaled monomial has insufficient budget for two fresh factors.
theorem weighted_y_budget (ell : Int) (he : 2≤ell) :
    3*ell ≤ 2*((3*ell+1)/2) ∧ (3*ell+1)/2 < 2*ell := by omega

#print axioms four_normal
#print axioms three_marked
#print axioms fresh_allocation
#print axioms unweighted_rows_ok
#print axioms weighted_rows_ok
#print axioms unweighted_root
#print axioms weighted_root
#print axioms unweighted_no_pair
#print axioms weighted_no_pair
#print axioms weighted_y_budget

end LeafTrace10
