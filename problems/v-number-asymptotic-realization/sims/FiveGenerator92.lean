import Std

/-! Agent92: five-generator joint stability gadget. Literal generators have
x-exponents 0, 2, F, B, B+F. The exact k-fold sumset is proved for every k.
F=2*v+1, B=F*(r+1). The monomial staircase bridge is analytic (or use
Agent55's already verified generic StairSocle lemma). -/
namespace FiveGenerator92

inductive PowSet (F B : Nat) : Nat → Nat → Prop where
  | zero : PowSet F B 0 0
  | step {k s : Nat} (hs : PowSet F B k s) (j a b : Nat)
      (hj : j+b ≤ 1) (ha : a+b ≤ 1) :
      PowSet F B (k+1) (s+B*j+F*a+2*b)

def Region (F B k s : Nat) : Prop :=
  ∃ j a b : Nat, j+b ≤ k ∧ a+b ≤ k ∧ s = B*j+F*a+2*b

theorem pow_region {F B k s : Nat} (h : PowSet F B k s) : Region F B k s := by
  induction h with
  | zero => exact ⟨0,0,0,by omega,by omega,by simp⟩
  | @step k s hs j a b hj ha ih =>
    rcases ih with ⟨j',a',b',hj',ha',he⟩
    refine ⟨j'+j,a'+a,b'+b,by omega,by omega,?_⟩
    rw [he]
    simp only [Nat.mul_add]
    omega

theorem region_pow {F B k s : Nat} : Region F B k s → PowSet F B k s := by
  induction k generalizing s with
  | zero =>
    rintro ⟨j,a,b,hj,ha,he⟩
    have hj0 : j=0 := by omega
    have ha0 : a=0 := by omega
    have hb0 : b=0 := by omega
    subst j; subst a; subst b
    simp at he
    subst s
    exact PowSet.zero
  | succ k ih =>
    rintro ⟨j,a,b,hj,ha,he⟩
    by_cases h : b=0
    · subst b
      let j0 := min j 1
      let a0 := min a 1
      have hjs : j = j-j0+j0 := by dsimp [j0]; omega
      have has : a = a-a0+a0 := by dsimp [a0]; omega
      have hj' : j-j0 ≤ k := by dsimp [j0]; omega
      have ha' : a-a0 ≤ k := by dsimp [a0]; omega
      have hp : PowSet F B k (B*(j-j0)+F*(a-a0)) :=
        ih ⟨j-j0,a-a0,0,by omega,by omega,by simp⟩
      have hs := PowSet.step hp j0 a0 0 (by dsimp [j0]; omega) (by dsimp [a0]; omega)
      have eq : B*(j-j0)+F*(a-a0)+B*j0+F*a0+2*0 = s := by
        have hmj : B*j = B*(j-j0)+B*j0 := by
          calc B*j = B*(j-j0+j0) := congrArg (B*·) hjs
            _ = _ := Nat.mul_add ..
        have hma : F*a = F*(a-a0)+F*a0 := by
          calc F*a = F*(a-a0+a0) := congrArg (F*·) has
            _ = _ := Nat.mul_add ..
        omega
      exact eq ▸ hs
    · have hp : PowSet F B k (B*j+F*a+2*(b-1)) :=
        ih ⟨j,a,b-1,by omega,by omega,rfl⟩
      have hs := PowSet.step hp 0 0 1 (by omega) (by omega)
      have eq : B*j+F*a+2*(b-1)+B*0+F*0+2*1 = s := by simp; omega
      exact eq ▸ hs

theorem pow_iff_region (F B k s : Nat) : PowSet F B k s ↔ Region F B k s :=
  ⟨pow_region,region_pow⟩

theorem grid {F B k j a : Nat} (hj : j ≤ k) (ha : a ≤ k) :
    PowSet F B k (B*j+F*a) := by
  apply region_pow
  exact ⟨j,a,0,by omega,by omega,by simp⟩

theorem cluster_bound {F B k s : Nat} (hF : 2 ≤ F) (hs : PowSet F B k s) :
    ∃ j ≤ k, B*j ≤ s ∧ s ≤ B*j+F*k := by
  rcases pow_region hs with ⟨j,a,b,hj,ha,he⟩
  refine ⟨j,by omega,by omega,?_⟩
  have h1 := Nat.mul_le_mul_left F ha
  rw [Nat.mul_add] at h1
  have h2 := Nat.mul_le_mul_right b hF
  omega

def Gap (F B k x y : Nat) : Prop :=
  PowSet F B k x ∧ PowSet F B k y ∧ x<y ∧
  ∀ z, PowSet F B k z → x<z → y≤z

-- A coarse-grid successor in the last cluster starting at or before x,
-- or the next cluster start, bounds every positive consecutive gap.
theorem gap_upper {F B k x y : Nat} (hF : 2 ≤ F) (hB : F ≤ B)
    (hg : Gap F B k x y) : y-x ≤ max F (B-F*k) := by
  rcases hg with ⟨hx,hy,hxy,hnext⟩
  rcases cluster_bound hF hx with ⟨j0,hj0,hx0,hx1⟩
  have hBpos : 0<B := by omega
  let j := min k (x/B)
  have hj : j≤k := Nat.min_le_left ..
  have hjdiv : j≤x/B := Nat.min_le_right ..
  have hj0div : j0≤x/B := (Nat.le_div_iff_mul_le hBpos).mpr (by simpa [Nat.mul_comm] using hx0)
  have hj0j : j0≤j := Nat.le_min.mpr ⟨hj0,hj0div⟩
  have hxb : B*j≤x := by
    have h := (Nat.le_div_iff_mul_le hBpos).mp hjdiv
    simpa [Nat.mul_comm] using h
  have hxe : x≤B*j+F*k := by
    have h := Nat.mul_le_mul_left B hj0j
    omega
  by_cases hlt : x < B*j+F*k
  · let d := x-B*j
    have hds : d+B*j=x := Nat.sub_add_cancel hxb
    let a := d/F+1
    have hadiv : d/F<k := (Nat.div_lt_iff_lt_mul (show 0<F by omega)).mpr (by simpa [Nat.mul_comm] using (show d<F*k by omega))
    have ha : a≤k := by dsimp [a]; omega
    have hz : PowSet F B k (B*j+F*a) := grid hj ha
    have heq : F*(d/F)+d%F=d := Nat.div_add_mod d F
    have hmod := Nat.mod_lt d (show 0<F by omega)
    have hfa : F*a=F*(d/F)+F := by simp [a,Nat.mul_add]
    have hxz : x<B*j+F*a := by omega
    have hzy := hnext (B*j+F*a) hz hxz
    have hmax := Nat.le_max_left F (B-F*k)
    omega
  · have he : x=B*j+F*k := by omega
    rcases cluster_bound hF hy with ⟨j1,hj1,hy0,hy1⟩
    have hjk : j<k := by
      by_cases h : j<k
      · exact h
      · have hj' : j=k := by omega
        have hm := Nat.mul_le_mul_left B hj1
        rw [hj'] at he
        omega
    have hjEq : j=x/B := by dsimp [j] at hjk ⊢; omega
    have hsmall : x<B*(j+1) := by
      have h := (Nat.div_lt_iff_lt_mul hBpos).mp (show x/B<j+1 by omega)
      simpa [Nat.mul_comm] using h
    have hz : PowSet F B k (B*(j+1)) := by
      simpa using (grid (F:=F) (B:=B) (k:=k) (j:=j+1) (a:=0) (by omega) (by omega))
    have hzy := hnext (B*(j+1)) hz hsmall
    rw [Nat.mul_add] at hzy hsmall
    simp at hzy hsmall
    have hm := Nat.le_max_right F (B-F*k)
    omega

theorem last_gap {F B k : Nat} (hF : 2≤F) (hB : F≤B) (hk : 1≤k) :
    Gap F B k (B*k+F*(k-1)) (B*k+F*k) := by
  refine ⟨grid (by omega) (by omega),grid (by omega) (by omega),?_,?_⟩
  · have h : F*k=F*(k-1)+F := by
      calc F*k = F*((k-1)+1) := by congr 1; omega
        _ = _ := by simp [Nat.mul_add]
    omega
  · intro z hz hlt
    rcases pow_region hz with ⟨j,a,b,hj,ha,he⟩
    by_cases hjk : j=k
    · have hb : b=0 := by omega
      have hak : a=k ∨ a≤k-1 := by omega
      rcases hak with h | h
      · simp [hjk,hb,h] at he
        omega
      · have hm := Nat.mul_le_mul_left F h
        simp [hjk,hb] at he
        omega
    · have hj' : j+1≤k := by omega
      have hm := Nat.mul_le_mul_left B hj'
      rw [Nat.mul_add] at hm
      simp at hm
      have h1 := Nat.mul_le_mul_left F ha
      rw [Nat.mul_add] at h1
      have h2 := Nat.mul_le_mul_right b hF
      have h3 : F*k=F*(k-1)+F := by
        calc F*k = F*((k-1)+1) := by congr 1; omega
          _ = _ := by simp [Nat.mul_add]
      omega

theorem separated_gap {F B k : Nat} (hF : 2≤F) (hk : 1≤k)
    (hsep : F*k<B) : Gap F B k (F*k) B := by
  refine ⟨?_,?_,hsep,?_⟩
  · simpa using (grid (F:=F) (B:=B) (k:=k) (j:=0) (a:=k) (by omega) (by omega))
  · simpa using (grid (F:=F) (B:=B) (k:=k) (j:=1) (a:=0) (by omega) (by omega))
  · intro z hz hlt
    rcases cluster_bound hF hz with ⟨j,hj,hz0,hz1⟩
    by_cases h : j=0
    · simp [h] at hz1
      omega
    · have hm := Nat.mul_le_mul_left B (show 1≤j by omega)
      simp at hm
      omega

theorem gap_max_exact {F B k : Nat} (hF : 2≤F) (hB : F≤B) (hk : 1≤k) :
    (∀ x y, Gap F B k x y → y-x≤max F (B-F*k)) ∧
    ∃ x y, Gap F B k x y ∧ y-x=max F (B-F*k) := by
  refine ⟨fun _ _ hg => gap_upper hF hB hg,?_⟩
  by_cases h : B-F*k≤F
  · refine ⟨B*k+F*(k-1),B*k+F*k,last_gap hF hB hk,?_⟩
    have he : F*k=F*(k-1)+F := by
      calc F*k = F*((k-1)+1) := by congr 1; omega
        _ = _ := by simp [Nat.mul_add]
    rw [Nat.max_eq_left h]
    omega
  · exact ⟨F*k,B,separated_gap hF hk (by omega),by rw [Nat.max_eq_right (by omega)]⟩

-- Modular obstruction, adapted from A55's independently checked arithmetic.
theorem no_unit_mod (F v k d e : Int) (hF : F=2*v+1)
    (hk : 0≤k) (hkv : k<v) (hd1 : -k≤d) (hd2 : d≤k)
    (heq : F*e+2*d=1) : False := by
  have hfpos : 0≤F := by omega
  have hlo : -F<F*e := by omega
  have hhi : F*e<F := by omega
  by_cases hp : 1≤e
  · have h := Int.mul_le_mul_of_nonneg_left hp hfpos
    simp at h
    omega
  · by_cases hn : e≤-1
    · have h := Int.mul_le_mul_of_nonneg_left hn hfpos
      simp at h
      omega
    · have hz : e=0 := by omega
      simp [hz] at heq
      omega

theorem no_unit_gap {v C k x y : Nat} (hkv : k<v)
    (hx : PowSet (2*v+1) ((2*v+1)*C) k x)
    (hy : PowSet (2*v+1) ((2*v+1)*C) k y) : y≠x+1 := by
  intro hxy
  rcases pow_region hx with ⟨jx,ax,bx,hjx,hax,hex⟩
  rcases pow_region hy with ⟨jy,ay,byy,hjy,hay,hey⟩
  have hb1 : bx≤k := by omega
  have hb2 : byy≤k := by omega
  let F : Int := (2*(v:Int)+1)
  let e : Int := (C:Int)*(jy:Int)+(ay:Int)-((C:Int)*(jx:Int)+(ax:Int))
  let d : Int := (byy:Int)-(bx:Int)
  have h1 : (x:Int)=F*((C:Int)*(jx:Int)+(ax:Int))+2*(bx:Int) := by
    have h := congrArg (fun n : Nat => (n:Int)) hex
    push_cast at h
    simpa [F,Int.mul_assoc,Int.mul_add] using h
  have h2 : (y:Int)=F*((C:Int)*(jy:Int)+(ay:Int))+2*(byy:Int) := by
    have h := congrArg (fun n : Nat => (n:Int)) hey
    push_cast at h
    simpa [F,Int.mul_assoc,Int.mul_add] using h
  have heq : F*e+2*d=1 := by
    dsimp [e,d]
    rw [Int.mul_sub,Int.mul_sub]
    omega
  exact no_unit_mod F v k d e rfl (by omega) (by omega)
    (by dsimp [d]; omega) (by dsimp [d]; omega) heq

theorem one_gap {v B k : Nat} (hv : 1≤v) (hkv : v≤k) :
    Gap (2*v+1) B k (2*v) (2*v+1) := by
  have hx : PowSet (2*v+1) B k (2*v) := region_pow ⟨0,0,v,by omega,by omega,by simp⟩
  have hy : PowSet (2*v+1) B k (2*v+1) := by
    simpa using (grid (F:=2*v+1) (B:=B) (k:=k) (j:=0) (a:=1) (by omega) (by omega))
  exact ⟨hx,hy,by omega,fun z hz hlt => by omega⟩

theorem two_gap_before {v C k : Nat} (hk : 1≤k) (hkv : k<v) :
    Gap (2*v+1) ((2*v+1)*C) k 0 2 := by
  have hx : PowSet (2*v+1) ((2*v+1)*C) k 0 := by
    simpa using (grid (F:=2*v+1) (B:=(2*v+1)*C) (k:=k) (j:=0) (a:=0) (by omega) (by omega))
  have hy : PowSet (2*v+1) ((2*v+1)*C) k 2 := region_pow ⟨0,0,1,by omega,by omega,by simp⟩
  refine ⟨hx,hy,by omega,?_⟩
  intro z hz hlt
  by_cases h : 2≤z
  · exact h
  · exact False.elim (no_unit_gap hkv hx hz (by omega))

theorem gap_min_exact {v C k : Nat} (hv : 1≤v) (hk : 1≤k) :
    let g := if k<v then 2 else 1
    (∀ x y, Gap (2*v+1) ((2*v+1)*C) k x y → g≤y-x) ∧
    ∃ x y, Gap (2*v+1) ((2*v+1)*C) k x y ∧ y-x=g := by
  dsimp
  by_cases hkv : k<v
  · simp only [ite_eq_left hkv]
    refine ⟨?_,⟨0,2,two_gap_before hk hkv,by omega⟩⟩
    intro x y hg
    rcases hg with ⟨hx,hy,hxy,hn⟩
    have h := no_unit_gap hkv hx hy
    omega
  · simp only [ite_eq_right hkv]
    refine ⟨?_,⟨2*v,2*v+1,one_gap hv (by omega),by omega⟩⟩
    intro x y hg
    exact Nat.sub_pos_of_lt hg.2.2.1

theorem maxgap_stabilizes_iff {F r k : Nat} (hF : 1≤F) :
    max F (F*(r+1)-F*k)=F ↔ r≤k := by
  have he : F*(k+1)=F*k+F := by simp [Nat.mul_add]
  constructor
  · intro h
    have hl := Nat.le_max_right F (F*(r+1)-F*k)
    rw [h] at hl
    have hm : F*(r+1)≤F*(k+1) := by omega
    have hr := Nat.le_of_mul_le_mul_left hm (show 0<F by omega)
    omega
  · intro h
    have hm := Nat.mul_le_mul_left F (show r+1≤k+1 by omega)
    exact Nat.max_eq_left (by omega)

#print axioms pow_iff_region
#print axioms gap_max_exact
#print axioms gap_min_exact
#print axioms maxgap_stabilizes_iff
end FiveGenerator92
