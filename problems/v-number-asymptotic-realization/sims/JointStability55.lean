import Std

/-! A two-variable Artinian staircase realizing arbitrary regularity and v-stability.
The literal single-generator set consists of B*j+F*a+2*b with j,b in {0,1},
 b <= a, a+2*b <= 3. Its k-fold sumset is characterized without bounded search.
F=2*v+1, B=F*(3*r+1). The field-independent commutative-algebra bridge is analytic. -/
namespace JointStability55

inductive PowSet (F B : Nat) : Nat → Nat → Prop where
  | zero : PowSet F B 0 0
  | step {k s : Nat} (hs : PowSet F B k s) (j a b : Nat)
      (hj : j ≤ 1) (ha : b ≤ a) (hab : a + 2*b ≤ 3) :
      PowSet F B (k+1) (s + B*j + F*a + 2*b)

def Region (F B k s : Nat) : Prop :=
  ∃ j a b : Nat, j ≤ k ∧ b ≤ a ∧ a+2*b ≤ 3*k ∧ s = B*j + F*a + 2*b

theorem pow_region {F B k s : Nat} : PowSet F B k s → Region F B k s := by
  intro h
  induction h with
  | zero => exact ⟨0,0,0,by omega,by omega,by omega,by simp⟩
  | @step k s hs j a b hj ha hab ih =>
    rcases ih with ⟨j',a',b',hj',ha',hab',he⟩
    refine ⟨j'+j,a'+a,b'+b,by omega,by omega,by omega,?_⟩
    rw [he]
    simp only [Nat.mul_add]
    omega

theorem region_pow {F B k s : Nat} : Region F B k s → PowSet F B k s := by
  induction k generalizing s with
  | zero =>
    rintro ⟨j,a,b,hj,ha,hab,he⟩
    have hj0 : j = 0 := by omega
    have ha0 : a = 0 := by omega
    have hb0 : b = 0 := by omega
    subst j; subst a; subst b
    simp at he
    subst s
    exact PowSet.zero
  | succ k ih =>
    rintro ⟨j,a,b,hj,ha,hab,he⟩
    let j0 := min j 1
    let j' := j-j0
    have hjs : j = j'+j0 := by dsimp [j',j0]; omega
    have hj' : j' ≤ k := by dsimp [j',j0]; omega
    have hj0 : j0 ≤ 1 := Nat.min_le_right ..
    by_cases hb : b = 0
    · subst b
      let a0 := min a 3
      let a' := a-a0
      have has : a = a'+a0 := by dsimp [a',a0]; omega
      have ha' : a' ≤ 3*k := by dsimp [a',a0]; omega
      have ha0 : a0 ≤ 3 := Nat.min_le_right ..
      have hp : PowSet F B k (B*j'+F*a') :=
        ih ⟨j',a',0,hj',by omega,by omega,by simp⟩
      have h := PowSet.step hp j0 a0 0 hj0 (by omega) (by omega)
      have eq : B*j'+F*a' + B*j0+F*a0+2*0 = s := by
        rw [he,hjs,has]
        simp only [Nat.mul_add]
        omega
      exact eq ▸ h
    · have hbs : b = b-1+1 := by omega
      have has : a = a-1+1 := by omega
      have ha' : b-1 ≤ a-1 := by omega
      have hab' : a-1+2*(b-1) ≤ 3*k := by omega
      have hp : PowSet F B k (B*j'+F*(a-1)+2*(b-1)) :=
        ih ⟨j',a-1,b-1,hj',ha',hab',rfl⟩
      have h := PowSet.step hp j0 1 1 hj0 (by omega) (by omega)
      have eq : B*j'+F*(a-1)+2*(b-1)+B*j0+F*1+2*1 = s := by
        have hjm : B*j = B*j'+B*j0 := by
          calc B*j = B*(j'+j0) := congrArg (B*·) hjs
            _ = _ := Nat.mul_add ..
        have ham : F*a = F*(a-1)+F*1 := by
          calc F*a = F*(a-1+1) := congrArg (F*·) has
            _ = _ := Nat.mul_add ..
        omega
      exact eq ▸ h

theorem pow_iff_region (F B k s : Nat) : PowSet F B k s ↔ Region F B k s :=
  ⟨pow_region,region_pow⟩

-- All coarse-grid points in each translated cluster are present.
theorem grid {F B k j a : Nat} (hj : j ≤ k) (ha : a ≤ 3*k) :
    PowSet F B k (B*j+F*a) := by
  apply region_pow
  exact ⟨j,a,0,hj,by omega,by omega,by simp⟩

-- Every cluster is contained in its closed interval of width 3*F*k.
theorem cluster_bound {F B k s : Nat} (hF : 1 ≤ F) (hs : PowSet F B k s) :
    ∃ j ≤ k, B*j ≤ s ∧ s ≤ B*j+F*(3*k) := by
  rcases pow_region hs with ⟨j,a,b,hj,ha,hab,he⟩
  refine ⟨j,hj,by omega,?_⟩
  have h1 := Nat.mul_le_mul_left F hab
  rw [Nat.mul_add] at h1
  have h2 := Nat.mul_le_mul_right (2*b) hF
  simp at h2
  omega

def Gap (F B k x y : Nat) : Prop :=
  PowSet F B k x ∧ PowSet F B k y ∧ x < y ∧
  ∀ z, PowSet F B k z → x < z → y ≤ z

theorem first_gap {F B k : Nat} (hF : 1 ≤ F) (hB : F ≤ B) (hk : 1 ≤ k) :
    Gap F B k 0 F := by
  refine ⟨?_,?_,by omega,?_⟩
  · simpa using (grid (F:=F) (B:=B) (j:=0) (a:=0) (k:=k) (by omega) (by omega))
  · simpa using (grid (F:=F) (B:=B) (j:=0) (a:=1) (k:=k) (by omega) (by omega))
  · intro z hz hpos
    rcases pow_region hz with ⟨j,a,b,hj,ha,hab,he⟩
    by_cases hj0 : j = 0
    · subst j
      by_cases ha0 : a = 0
      · have hb0 : b = 0 := by omega
        simp [ha0,hb0] at he
        omega
      · have h := Nat.mul_le_mul_left F (show 1 ≤ a by omega)
        simp at h
        omega
    · have h := Nat.mul_le_mul_left B (show 1 ≤ j by omega)
      simp at h
      omega

-- Exact maximum-gap upper bound, valid for arbitrary positive B >= F.
theorem gap_upper {F B k x y : Nat} (hF : 1 ≤ F) (hB : F ≤ B)
    (hg : Gap F B k x y) : y-x ≤ max F (B-F*(3*k)) := by
  rcases hg with ⟨hx,hy,hxy,hnext⟩
  rcases cluster_bound hF hx with ⟨j0,hj0,hx0,hx1⟩
  have hBpos : 0 < B := by omega
  let j := min k (x/B)
  have hj : j ≤ k := Nat.min_le_left ..
  have hjdiv : j ≤ x/B := Nat.min_le_right ..
  have hj0div : j0 ≤ x/B := (Nat.le_div_iff_mul_le hBpos).mpr (by simpa [Nat.mul_comm] using hx0)
  have hj0j : j0 ≤ j := Nat.le_min.mpr ⟨hj0,hj0div⟩
  have hxb : B*j ≤ x := by
    have h := (Nat.le_div_iff_mul_le hBpos).mp hjdiv
    simpa [Nat.mul_comm] using h
  have hxe : x ≤ B*j+F*(3*k) := by
    have h := Nat.mul_le_mul_left B hj0j
    omega
  by_cases hlt : x < B*j+F*(3*k)
  · let d := x-B*j
    have hds : d+B*j=x := Nat.sub_add_cancel hxb
    let a := d/F+1
    have hadiv : d/F < 3*k := (Nat.div_lt_iff_lt_mul (show 0<F by omega)).mpr (by simpa [Nat.mul_comm] using (show d < F*(3*k) by omega))
    have ha : a ≤ 3*k := by dsimp [a]; omega
    have hz : PowSet F B k (B*j+F*a) := grid hj ha
    have heq : F*(d/F)+d%F = d := Nat.div_add_mod d F
    have hmod := Nat.mod_lt d (show 0<F by omega)
    have hfa : F*a = F*(d/F)+F := by simp [a,Nat.mul_add]
    have hxz : x < B*j+F*a := by omega
    have hzy := hnext (B*j+F*a) hz hxz
    have hmax := Nat.le_max_left F (B-F*(3*k))
    omega
  · have he : x = B*j+F*(3*k) := by omega
    rcases cluster_bound hF hy with ⟨j1,hj1,hy0,hy1⟩
    have hjk : j < k := by
      by_cases h : j < k
      · exact h
      · have hj' : j = k := by omega
        have hm := Nat.mul_le_mul_left B hj1
        rw [hj'] at he
        omega
    have hjEq : j = x/B := by dsimp [j] at hjk ⊢; omega
    have hsmall : x < B*(j+1) := by
      have h := (Nat.div_lt_iff_lt_mul hBpos).mp (show x/B < j+1 by omega)
      simpa [Nat.mul_comm] using h
    have hz : PowSet F B k (B*(j+1)) := by
      simpa using (grid (F:=F) (B:=B) (k:=k) (j:=j+1) (a:=0) (by omega) (by omega))
    have hzy := hnext (B*(j+1)) hz hsmall
    rw [Nat.mul_add] at hzy hsmall
    simp at hzy hsmall
    have hm := Nat.le_max_right F (B-F*(3*k))
    omega

-- If the clusters do not overlap, the first two have a literal empty gap.
theorem separated_gap {F B k : Nat} (hF : 1 ≤ F) (hk : 1 ≤ k)
    (hsep : F*(3*k) < B) : Gap F B k (F*(3*k)) B := by
  refine ⟨?_,?_,hsep,?_⟩
  · simpa using (grid (F:=F) (B:=B) (k:=k) (j:=0) (a:=3*k) (by omega) (by omega))
  · simpa using (grid (F:=F) (B:=B) (k:=k) (j:=1) (a:=0) (by omega) (by omega))
  · intro z hz hlt
    rcases cluster_bound hF hz with ⟨j,hj,hz0,hz1⟩
    by_cases h : j=0
    · simp [h] at hz1
      omega
    · have hm := Nat.mul_le_mul_left B (show 1 ≤ j by omega)
      simp at hm
      omega

theorem gap_max_exact {F B k : Nat} (hF : 1 ≤ F) (hB : F ≤ B) (hk : 1 ≤ k) :
    (∀ x y, Gap F B k x y → y-x ≤ max F (B-F*(3*k))) ∧
    ∃ x y, Gap F B k x y ∧ y-x = max F (B-F*(3*k)) := by
  refine ⟨fun _ _ hg => gap_upper hF hB hg,?_⟩
  by_cases h : B-F*(3*k) ≤ F
  · exact ⟨0,F,first_gap hF hB hk,by rw [Nat.max_eq_left h]; omega⟩
  · have hs : F*(3*k) < B := by omega
    exact ⟨F*(3*k),B,separated_gap hF hk hs,by rw [Nat.max_eq_right (by omega)]⟩

-- Congruence obstruction: before v factors, residue 2*b cannot be one away
-- from another permitted residue modulo the odd modulus 2*v+1.
theorem no_unit_mod (F v k d e : Int) (hF : F = 2*v+1)
    (hk : 0 ≤ k) (hkv : k < v) (hd1 : -k ≤ d) (hd2 : d ≤ k)
    (heq : F*e+2*d=1) : False := by
  have hfpos : 0 ≤ F := by omega
  have hlo : -F < F*e := by omega
  have hhi : F*e < F := by omega
  by_cases hp : 1 ≤ e
  · have h := Int.mul_le_mul_of_nonneg_left hp hfpos
    simp at h
    omega
  · by_cases hn : e ≤ -1
    · have h := Int.mul_le_mul_of_nonneg_left hn hfpos
      simp at h
      omega
    · have hz : e = 0 := by omega
      simp [hz] at heq
      omega

theorem no_unit_gap {v C k x y : Nat} (hkv : k < v)
    (hx : PowSet (2*v+1) ((2*v+1)*C) k x)
    (hy : PowSet (2*v+1) ((2*v+1)*C) k y) : y ≠ x+1 := by
  intro hxy
  rcases pow_region hx with ⟨jx,ax,bx,hjx,hax,habx,hex⟩
  rcases pow_region hy with ⟨jy,ay,byy,hjy,hay,haby,hey⟩
  have hb1 : bx ≤ k := by omega
  have hb2 : byy ≤ k := by omega
  let F : Int := (2*(v:Int)+1)
  let e : Int := (C:Int)*(jy:Int)+(ay:Int)-((C:Int)*(jx:Int)+(ax:Int))
  let d : Int := (byy:Int)-(bx:Int)
  have h1 : (x:Int) = F*((C:Int)*(jx:Int)+(ax:Int))+2*(bx:Int) := by
    have h := congrArg (fun n : Nat => (n:Int)) hex
    push_cast at h
    simpa [F,Int.mul_assoc,Int.mul_add] using h
  have h2 : (y:Int) = F*((C:Int)*(jy:Int)+(ay:Int))+2*(byy:Int) := by
    have h := congrArg (fun n : Nat => (n:Int)) hey
    push_cast at h
    simpa [F,Int.mul_assoc,Int.mul_add] using h
  have heq : F*e+2*d=1 := by
    dsimp [e,d]
    rw [Int.mul_sub,Int.mul_sub]
    omega
  exact no_unit_mod F v k d e rfl (by omega) (by omega)
    (by dsimp [d]; omega) (by dsimp [d]; omega) heq

-- A difference of one exists from v factors onward, even if the clusters overlap.
theorem one_gap {v B k : Nat} (hv : 1 ≤ v) (hkv : v ≤ k) :
    Gap (2*v+1) B k ((2*v+1)*v+2*v) ((2*v+1)*(v+1)) := by
  have hx : PowSet (2*v+1) B k ((2*v+1)*v+2*v) := by
    apply region_pow
    exact ⟨0,v,v,by omega,by omega,by omega,by simp⟩
  have hy : PowSet (2*v+1) B k ((2*v+1)*(v+1)) := by
    simpa using (grid (F:=2*v+1) (B:=B) (k:=k) (j:=0) (a:=v+1) (by omega) (by omega))
  have he : (2*v+1)*(v+1) = (2*v+1)*v+2*v+1 := by
    rw [Nat.mul_add]
    simp
    omega
  exact ⟨hx,hy,by omega,fun z hz hlt => by omega⟩

-- A difference of two is already present at k=1; without a unit difference
-- these are consecutive and give the sharp minimum.
theorem two_gap_before {v C k : Nat} (_hv : 1 ≤ v) (hk : 1 ≤ k) (hkv : k < v) :
    Gap (2*v+1) ((2*v+1)*C) k (2*v+1) (2*v+3) := by
  have hx : PowSet (2*v+1) ((2*v+1)*C) k (2*v+1) := by
    simpa using (grid (F:=2*v+1) (B:=(2*v+1)*C) (k:=k) (j:=0) (a:=1) (by omega) (by omega))
  have hy : PowSet (2*v+1) ((2*v+1)*C) k (2*v+3) := by
    apply region_pow
    exact ⟨0,1,1,by omega,by omega,by omega,by simp⟩
  refine ⟨hx,hy,by omega,?_⟩
  intro z hz hlt
  by_cases h : 2*v+3 ≤ z
  · exact h
  · have hEq : z = (2*v+1)+1 := by omega
    exact False.elim (no_unit_gap hkv hx hz hEq)

theorem gap_min_exact {v C k : Nat} (hv : 1 ≤ v) (hk : 1 ≤ k) :
    let g := if k < v then 2 else 1
    (∀ x y, Gap (2*v+1) ((2*v+1)*C) k x y → g ≤ y-x) ∧
    ∃ x y, Gap (2*v+1) ((2*v+1)*C) k x y ∧ y-x = g := by
  dsimp
  by_cases hkv : k < v
  · simp only [ite_eq_left hkv]
    refine ⟨?_,⟨2*v+1,2*v+3,two_gap_before hv hk hkv,by omega⟩⟩
    intro x y hg
    rcases hg with ⟨hx,hy,hxy,hn⟩
    have h := no_unit_gap hkv hx hy
    omega
  · simp only [ite_eq_right hkv]
    refine ⟨?_,⟨(2*v+1)*v+2*v,(2*v+1)*(v+1),one_gap hv (by omega),?_⟩⟩
    · intro x y hg
      exact Nat.sub_pos_of_lt hg.2.2.1
    · rw [Nat.mul_add]
      simp
      omega

-- Sharp stabilization of the maximal gap for B=F*(3*r+1).
theorem maxgap_stabilizes_iff {F r k : Nat} (hF : 1 ≤ F) :
    max F (F*(3*r+1)-F*(3*k)) = F ↔ r ≤ k := by
  have hEq : F*(3*k+1) = F*(3*k)+F := by simp [Nat.mul_add]
  constructor
  · intro h
    have hl := Nat.le_max_right F (F*(3*r+1)-F*(3*k))
    rw [h] at hl
    have hm : F*(3*r+1) ≤ F*(3*k+1) := by omega
    have hr := Nat.le_of_mul_le_mul_left hm (show 0<F by omega)
    omega
  · intro h
    have hm := Nat.mul_le_mul_left F (show 3*r+1 ≤ 3*k+1 by omega)
    exact Nat.max_eq_left (by omega)

-- Literal staircase membership for a binary equigenerated monomial ideal.
def StairMem (P : Nat → Prop) (D x y : Nat) : Prop :=
  ∃ p, P p ∧ p ≤ x ∧ D-p ≤ y

def StairSocle (P : Nat → Prop) (D x y : Nat) : Prop :=
  ¬StairMem P D x y ∧ StairMem P D (x+1) y ∧ StairMem P D x (y+1)

def Adjacent (P : Nat → Prop) (p q : Nat) : Prop :=
  P p ∧ P q ∧ p<q ∧ ∀ z, P z → p<z → q≤z

-- All maximal standard monomials, and no others, come from consecutive
-- generator exponents. This holds for every bounded predicate, not a census.
theorem socle_iff_adjacent {P : Nat → Prop} {D x y : Nat}
    (hbound : ∀ p, P p → p ≤ D) :
    StairSocle P D x y ↔
    ∃ p q, Adjacent P p q ∧ x+1=q ∧ y+1=D-p := by
  constructor
  · intro h
    rcases h with ⟨hout,hx,hy⟩
    rcases hx with ⟨q,hq,hqx,hqy⟩
    rcases hy with ⟨p,hp,hpx,hpy⟩
    have hqgt : x<q := by
      by_cases h : q≤x
      · exact False.elim (hout ⟨q,hq,h,hqy⟩)
      · omega
    have hpgt : y<D-p := by
      by_cases h : D-p≤y
      · exact False.elim (hout ⟨p,hp,hpx,h⟩)
      · omega
    have hpeq := hbound p hp
    refine ⟨p,q,⟨hp,hq,by omega,?_⟩,by omega,by omega⟩
    intro z hz hpz
    by_cases hqz : q≤z
    · exact hqz
    · exact False.elim (hout ⟨z,hz,by omega,by omega⟩)
  · rintro ⟨p,q,⟨hp,hq,hpq,hnext⟩,hx,hy⟩
    have hpD := hbound p hp
    have hqD := hbound q hq
    refine ⟨?_,⟨q,hq,by omega,by omega⟩,⟨p,hp,by omega,by omega⟩⟩
    rintro ⟨z,hz,hzx,hzy⟩
    have hzD := hbound z hz
    have hpz : p<z := by omega
    have h := hnext z hz hpz
    omega

theorem socle_degree {P : Nat → Prop} {D x y : Nat}
    (hbound : ∀ p, P p → p≤D) (hs : StairSocle P D x y) :
    ∃ p q, Adjacent P p q ∧ x+y+2=D+(q-p) := by
  rcases (socle_iff_adjacent hbound).mp hs with ⟨p,q,hg,hx,hy⟩
  have hp := hbound p hg.1
  have hpq := hg.2.2.1
  exact ⟨p,q,hg,by omega⟩

theorem gap_socle {P : Nat → Prop} {D p q : Nat}
    (hbound : ∀ p, P p → p≤D) (hg : Adjacent P p q) :
    StairSocle P D (q-1) (D-p-1) ∧ (q-1)+(D-p-1)+2=D+(q-p) := by
  have hpq := hg.2.2.1
  have hqD := hbound q hg.2.1
  refine ⟨(socle_iff_adjacent hbound).mpr ⟨p,q,hg,by omega,by omega⟩,by omega⟩

-- Bounded generator sets containing the pure powers have finite staircase;
-- every standard monomial extends to a socle point by a finite ascent.
theorem standard_extends {P : Nat → Prop} {D x y : Nat}
    (h0 : P 0) (hD : P D) (hout : ¬StairMem P D x y) :
    ∃ X Y, x≤X ∧ y≤Y ∧ StairSocle P D X Y := by
  have hxb : x<D := by
    by_cases h : D≤x
    · exact False.elim (hout ⟨D,hD,h,by omega⟩)
    · omega
  have hyb : y<D := by
    by_cases h : D≤y
    · exact False.elim (hout ⟨0,h0,by omega,by omega⟩)
    · omega
  let n := 2*D-x-y
  have main (n : Nat) : ∀ X Y, 2*D-X-Y=n → ¬StairMem P D X Y →
      ∃ U V, X≤U ∧ Y≤V ∧ StairSocle P D U V := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro X Y hn hO
      have hX : X<D := by
        by_cases h : D≤X
        · exact False.elim (hO ⟨D,hD,h,by omega⟩)
        · omega
      have hY : Y<D := by
        by_cases h : D≤Y
        · exact False.elim (hO ⟨0,h0,by omega,by omega⟩)
        · omega
      by_cases hXm : StairMem P D (X+1) Y
      · by_cases hYm : StairMem P D X (Y+1)
        · exact ⟨X,Y,by omega,by omega,hO,hXm,hYm⟩
        · have hn' : 2*D-X-(Y+1)<n := by omega
          rcases ih (2*D-X-(Y+1)) hn' X (Y+1) rfl hYm with ⟨U,V,hU,hV,hS⟩
          exact ⟨U,V,by omega,by omega,hS⟩
      · have hn' : 2*D-(X+1)-Y<n := by omega
        rcases ih (2*D-(X+1)-Y) hn' (X+1) Y rfl hXm with ⟨U,V,hU,hV,hS⟩
        exact ⟨U,V,by omega,by omega,hS⟩
  exact main n x y rfl hout

-- Specialization of the staircase to our actual k-fold generator set.
theorem powset_bound {F B k s : Nat} (hF : 1≤F) (hs : PowSet F B k s) :
    s≤k*(B+3*F) := by
  rcases cluster_bound hF hs with ⟨j,hj,h1,h2⟩
  have h := Nat.mul_le_mul_left B hj
  have he : k*(B+3*F)=B*k+F*(3*k) := by
    rw [Nat.mul_add]
    ac_rfl
  omega

theorem powset_endpoints (F B k : Nat) :
    PowSet F B k 0 ∧ PowSet F B k (k*(B+3*F)) := by
  constructor
  · simpa using (grid (F:=F) (B:=B) (k:=k) (j:=0) (a:=0) (by omega) (by omega))
  · have h := grid (F:=F) (B:=B) (k:=k) (j:=k) (a:=3*k) (by omega) (by omega)
    have he : k*(B+3*F)=B*k+F*(3*k) := by rw [Nat.mul_add]; ac_rfl
    simpa [he] using h

-- Literal socle degrees: extrema of all standard monomials and all
-- maximal-ideal monomial colon witnesses, not just of the exponent gaps.
theorem joint_socle_extrema {r v k : Nat} (hr : 1≤r) (hv : 1≤v) (hk : 1≤k) :
    let F := 2*v+1
    let B := F*(3*r+1)
    let D := k*(B+3*F)
    let G := max F (B-F*(3*k))
    let g := if k<v then 2 else 1
    (∀ x y, StairSocle (PowSet F B k) D x y → D+g ≤ x+y+2 ∧ x+y+2 ≤ D+G) ∧
    (∃ x y, StairSocle (PowSet F B k) D x y ∧ x+y+2=D+g) ∧
    (∃ x y, StairSocle (PowSet F B k) D x y ∧ x+y+2=D+G) ∧
    (∀ x y, ¬StairMem (PowSet F B k) D x y → x+y+2 ≤ D+G) := by
  dsimp only
  let F := 2*v+1
  let B := F*(3*r+1)
  let D := k*(B+3*F)
  let G := max F (B-F*(3*k))
  let g := if k<v then 2 else 1
  change (∀ x y, StairSocle (PowSet F B k) D x y → D+g ≤ x+y+2 ∧ x+y+2 ≤ D+G) ∧
    (∃ x y, StairSocle (PowSet F B k) D x y ∧ x+y+2=D+g) ∧
    (∃ x y, StairSocle (PowSet F B k) D x y ∧ x+y+2=D+G) ∧
    (∀ x y, ¬StairMem (PowSet F B k) D x y → x+y+2 ≤ D+G)
  have hF : 1≤F := by dsimp [F]; omega
  have hB : F≤B := by
    have h := Nat.mul_le_mul_left F (show 1≤3*r+1 by omega)
    simpa [B] using h
  have hbound : ∀ s, PowSet F B k s → s≤D := fun s hs => powset_bound hF hs
  have hmin : (∀ x y, Gap F B k x y → g≤y-x) ∧
      ∃ x y, Gap F B k x y ∧ y-x=g := gap_min_exact (C:=3*r+1) hv hk
  have hmax := gap_max_exact hF hB hk
  have hsBounds : ∀ x y, StairSocle (PowSet F B k) D x y → D+g ≤ x+y+2 ∧ x+y+2≤D+G := by
    intro x y hs
    rcases socle_degree hbound hs with ⟨p,q,hg,he⟩
    have hl := hmin.1 p q hg
    have hu := hmax.1 p q hg
    change q-p≤G at hu
    omega
  refine ⟨hsBounds,?_,?_,?_⟩
  · rcases hmin.2 with ⟨p,q,hg,he⟩
    have h := gap_socle hbound hg
    exact ⟨q-1,D-p-1,h.1,by omega⟩
  · rcases hmax.2 with ⟨p,q,hg,he⟩
    change q-p=G at he
    have h := gap_socle hbound hg
    exact ⟨q-1,D-p-1,h.1,by omega⟩
  · intro x y hout
    have he := powset_endpoints F B k
    rcases standard_extends he.1 he.2 hout with ⟨X,Y,hX,hY,hS⟩
    have h := (hsBounds X Y hS).2
    omega

#print axioms pow_iff_region
#print axioms gap_max_exact
#print axioms gap_min_exact
#print axioms maxgap_stabilizes_iff
#print axioms socle_iff_adjacent
#print axioms socle_degree
#print axioms gap_socle
#print axioms standard_extends
#print axioms powset_bound
#print axioms powset_endpoints
#print axioms joint_socle_extrema

end JointStability55
