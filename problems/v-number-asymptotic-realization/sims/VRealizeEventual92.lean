import Std
set_option autoImplicit false
set_option linter.unusedVariables false
namespace VRealizeEventual92

abbrev XData := List (Nat × Nat)
def Valid (xs : XData) : Prop := ∀ u ∈ xs, u.1 = 3 ∨ u.1 = 4
def xdeg : XData → Nat
  | [] => 0
  | (_,x)::xs => x + xdeg xs
def xquot : XData → Nat
  | [] => 0
  | (e,x)::xs => x/e + xquot xs
def offset : XData → Nat
  | [] => 0
  | (e,_)::xs => e-1 + offset xs

def incX : Nat → XData → XData
  | _, [] => []
  | 0, (e,x)::xs => (e,x+1)::xs
  | i+1, u::xs => u::incX i xs

-- Counts of pure x_i^e_i factors and mixed x_i*y^4 factors.
inductive XPacks : XData → Nat → Nat → Prop where
  | nil : XPacks [] 0 0
  | cons {xs : XData} {e x p m P M : Nat} :
      e*p + m ≤ x → XPacks xs P M → XPacks ((e,x)::xs) (p+P) (m+M)

-- Complete ordinary monomial-power membership (at least k factors).
-- Z=z^2, H=y^2*z, Y=y^5, N=y^4*z; latter redundant but included.
def Member (k : Nat) (xs : XData) (y z : Nat) : Prop :=
  ∃ P M Z H Y N : Nat, XPacks xs P M ∧
    k ≤ P+M+Z+H+Y+N ∧ 4*M+2*H+5*Y+4*N ≤ y ∧ 2*Z+H+N ≤ z

def Socle (k : Nat) (xs : XData) (y z : Nat) : Prop :=
  ¬ Member k xs y z ∧ Member k xs (y+1) z ∧ Member k xs y (z+1) ∧
  ∀ i, i < xs.length → Member k (incX i xs) y z

def deg (xs : XData) (y z : Nat) : Nat := xdeg xs+y+z

def eff (xs : XData) (y z : Nat) : Nat := xquot xs + (z+y/2)/2

theorem packs_pure (xs : XData) (hv : Valid xs) : XPacks xs (xquot xs) 0 := by
  induction xs with
  | nil => exact XPacks.nil
  | cons u xs ih =>
    obtain ⟨e,x⟩ := u
    have he : e = 3 ∨ e = 4 := hv (e,x) (by simp)
    have ht : Valid xs := fun u hu => hv u (by simp [hu])
    have hmul : e*(x/e)+0 ≤ x := by rcases he with rfl | rfl <;> omega
    have h := XPacks.cons hmul (ih ht)
    simpa [xquot] using h

theorem packs_mixed (xs : XData) : XPacks xs 0 (xdeg xs) := by
  induction xs with
  | nil => exact XPacks.nil
  | cons u xs ih =>
    obtain ⟨e,x⟩ := u
    have hmul : e*0+x ≤ x := by simp
    simpa [xdeg] using XPacks.cons hmul ih

theorem packs_bounds {xs : XData} {P M : Nat} (h : XPacks xs P M) (hv : Valid xs) :
    P ≤ xquot xs ∧ 3*P+M ≤ xdeg xs := by
  induction h with
  | nil => simp [xquot,xdeg]
  | @cons xs e x p m P M hle hp ih =>
    have he : e = 3 ∨ e = 4 := hv (e,x) (by simp)
    have ht : Valid xs := fun u hu => hv u (by simp [hu])
    obtain ⟨hP,hD⟩ := ih ht
    simp only [xquot,xdeg]
    rcases he with rfl | rfl <;> constructor <;> omega

theorem deg_bound (xs : XData) (hv : Valid xs) : xdeg xs ≤ 4*xquot xs+offset xs := by
  induction xs with
  | nil => simp [xdeg,xquot,offset]
  | cons u xs ih =>
    obtain ⟨e,x⟩ := u
    have he : e = 3 ∨ e = 4 := hv (e,x) (by simp)
    have ht : Valid xs := fun u hu => hv u (by simp [hu])
    have h := ih ht
    simp only [xdeg,xquot,offset]
    rcases he with rfl | rfl <;> omega

theorem member_eff_upper {k : Nat} {xs : XData} {y z : Nat} (hv : Valid xs)
    (h : Member k xs y z) : k ≤ eff xs y z := by
  obtain ⟨P,M,Z,H,Y,N,hp,hk,hy,hz⟩ := h
  obtain ⟨hP,_⟩ := packs_bounds hp hv
  unfold eff
  omega

theorem eff_member {k : Nat} {xs : XData} {y z : Nat} (hv : Valid xs)
    (hz : y/2 ≤ z) (hk : k ≤ eff xs y z) : Member k xs y z := by
  refine ⟨xquot xs,0,(z-y/2)/2,y/2,0,0,packs_pure xs hv,?_,?_,?_⟩ <;>
    unfold eff at hk <;> omega

theorem member_iff_eff {k : Nat} {xs : XData} {y z : Nat} (hv : Valid xs)
    (hz : y/2 ≤ z) : Member k xs y z ↔ k ≤ eff xs y z :=
  ⟨member_eff_upper hv,eff_member hv hz⟩

-- Any small-degree witness is in the stable z-dominated region.
theorem low_degree_z {k b : Nat} {xs : XData} {y z : Nat} (hv : Valid xs)
    (hD : deg xs y z ≤ 2*k+b+1) (h : Member k xs y z) :
    2*k ≤ z+2*(b+1) := by
  obtain ⟨P,M,Z,H,Y,N,hp,hk,hy,hz⟩ := h
  obtain ⟨_,hP⟩ := packs_bounds hp hv
  unfold deg at hD
  omega

theorem valid_inc (xs : XData) (hv : Valid xs) (i : Nat) : Valid (incX i xs) := by
  induction xs generalizing i with
  | nil => simp [incX,Valid]
  | cons u xs ih =>
    obtain ⟨e,x⟩ := u
    have he : e = 3 ∨ e = 4 := hv (e,x) (by simp)
    have ht : Valid xs := fun u hu => hv u (by simp [hu])
    cases i with
    | zero =>
      intro u hu
      simp [incX] at hu
      rcases hu with rfl | hu
      · exact he
      · exact ht u hu
    | succ i =>
      intro u hu
      simp [incX] at hu
      rcases hu with rfl | hu
      · exact he
      · exact ih ht i u hu

-- If each coordinate increment raises the pure-power quotient, every residue
-- is maximal. This is the socle constraint for the x variables.
theorem xquot_jump_lower (xs : XData) (hv : Valid xs)
    (hj : ∀ i, i < xs.length → xquot xs < xquot (incX i xs)) :
    2*xquot xs+offset xs ≤ xdeg xs := by
  induction xs with
  | nil => simp [xquot,offset,xdeg]
  | cons u xs ih =>
    obtain ⟨e,x⟩ := u
    have he : e = 3 ∨ e = 4 := hv (e,x) (by simp)
    have ht : Valid xs := fun u hu => hv u (by simp [hu])
    have h0 := hj 0 (by simp)
    simp only [xquot,incX] at h0
    have htail : ∀ i, i < xs.length → xquot xs < xquot (incX i xs) := by
      intro i hi
      have h := hj (i+1) (by simp; omega)
      simp only [xquot,incX] at h
      omega
    have h := ih ht htail
    simp only [xquot,offset,xdeg]
    rcases he with rfl | rfl <;> omega

-- Main eventual lower bound. No claim is made for powers below this threshold.
theorem socle_lower (xs : XData) (hv : Valid xs) (k y z : Nat)
    (hk : 3*offset xs+3 ≤ k) (hs : Socle k xs y z) :
    2*k+offset xs ≤ deg xs y z := by
  apply Nat.le_of_not_gt
  intro hD
  obtain ⟨hn,hy,hz,hx⟩ := hs
  have hDz : deg xs (y+1) z ≤ 2*k+offset xs+1 := by unfold deg at *; omega
  have hlarge := low_degree_z hv hDz hy
  have hstable : (y+1)/2 ≤ z := by unfold deg at hD; omega
  have hstable0 : y/2 ≤ z := by omega
  have hnegEff : eff xs y z < k := by
    apply Nat.lt_of_not_ge
    intro hh
    exact hn (eff_member hv hstable0 hh)
  have hyEff := member_eff_upper hv hy
  have hzEff := member_eff_upper hv hz
  have hxEff : ∀ i, i < xs.length → xquot xs < xquot (incX i xs) := by
    intro i hi
    have h := member_eff_upper (valid_inc xs hv i) (hx i hi)
    unfold eff at h hnegEff
    omega
  have hX := xquot_jump_lower xs hv hxEff
  unfold eff at hyEff hzEff hnegEff
  unfold deg at *
  omega

theorem pure_member {k : Nat} {xs : XData} {y z : Nat} (hv : Valid xs)
    (hk : k ≤ xquot xs+y/5+z/2) : Member k xs y z := by
  exact ⟨xquot xs,0,z/2,0,y/5,0,packs_pure xs hv,by omega,by omega,by omega⟩

-- All degree >= 5k monomials belong to I^k once k >= 5b+1.
theorem reg_upper (xs : XData) (hv : Valid xs) (k y z : Nat)
    (hk : 5*offset xs+1 ≤ k) (hd : 5*k ≤ deg xs y z) : Member k xs y z := by
  by_cases hp : k ≤ xquot xs+y/5+z/2
  · exact pure_member hv hp
  · have hX := deg_bound xs hv
    have hQ : xquot xs+3*(z/2) ≤ offset xs := by unfold deg at hd; omega
    have hU : xdeg xs+z ≤ k := by omega
    refine ⟨0,xdeg xs,0,0,k-(xdeg xs+z),z,packs_mixed xs,?_,?_,?_⟩ <;>
      unfold deg at hd <;> omega

-- Canonical exponent vectors with each x coordinate at its last residue.
def base (es : List Nat) : XData := es.map (fun e => (e,e-1))
def zeros (es : List Nat) : XData := es.map (fun e => (e,0))
def good (es : List Nat) : Prop := ∀ e ∈ es, e = 3 ∨ e = 4

theorem base_valid (es : List Nat) (h : good es) : Valid (base es) := by
  intro u hu
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hu
  exact h e he

theorem zeros_valid (es : List Nat) (h : good es) : Valid (zeros es) := by
  intro u hu
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hu
  exact h e he

theorem base_data (es : List Nat) (h : good es) :
    xquot (base es) = 0 ∧ xdeg (base es) = offset (base es) := by
  induction es with
  | nil => simp [base,xquot,xdeg,offset]
  | cons e es ih =>
    have he := h e (by simp)
    have ht : good es := fun e he => h e (by simp [he])
    obtain ⟨hq,hd⟩ := ih ht
    change (e-1)/e+xquot (base es)=0 ∧ e-1+xdeg (base es)=e-1+offset (base es)
    rcases he with rfl | rfl <;> simp [hq,hd]

theorem zeros_data (es : List Nat) : xdeg (zeros es) = 0 ∧ xquot (zeros es) = 0 := by
  induction es with
  | nil => simp [zeros,xdeg,xquot]
  | cons e es ih =>
    obtain ⟨hd,hq⟩ := ih
    change 0+xdeg (zeros es)=0 ∧ 0/e+xquot (zeros es)=0
    simp [hd,hq]

theorem base_inc_quot (es : List Nat) (h : good es) (i : Nat)
    (hi : i < (base es).length) : xquot (incX i (base es)) = 1 := by
  induction es generalizing i with
  | nil => simp [base] at hi
  | cons e es ih =>
    have he := h e (by simp)
    have ht : good es := fun e he => h e (by simp [he])
    have hq := (base_data es ht).1
    have hepos : 0 < e := by omega
    have hsmall : (e-1)/e=0 := by rcases he with rfl | rfl <;> decide
    cases i with
    | zero =>
      change (e-1+1)/e + xquot (base es)=1
      rw [show e-1+1=e by omega, Nat.div_self hepos,hq]
    | succ i =>
      have hi' : i < (base es).length := by simp [base] at *; omega
      change (e-1)/e+xquot (incX i (base es))=1
      rw [hsmall,ih ht i hi']

theorem v_witness (es : List Nat) (hv : good es) (k : Nat) (hk : 1 ≤ k) :
    Socle k (base es) 1 (2*k-1) ∧ deg (base es) 1 (2*k-1) = 2*k+offset (base es) := by
  have hvalid := base_valid es hv
  obtain ⟨hq,hd⟩ := base_data es hv
  refine ⟨⟨?_,?_,?_,?_⟩,?_⟩
  · intro hm
    have h := member_eff_upper hvalid hm
    unfold eff at h
    omega
  · apply eff_member hvalid (by omega)
    unfold eff
    omega
  · apply eff_member hvalid (by omega)
    unfold eff
    omega
  · intro i hi
    apply eff_member (valid_inc _ hvalid i) (by omega)
    unfold eff
    rw [base_inc_quot es hv i hi]
    omega
  · unfold deg
    omega

theorem reg_witness (es : List Nat) (hv : good es) (k : Nat) (hk : 1 ≤ k) :
    ¬ Member k (zeros es) (5*k-1) 0 ∧ deg (zeros es) (5*k-1) 0 = 5*k-1 := by
  obtain ⟨hd,hq⟩ := zeros_data es
  refine ⟨?_,by unfold deg; omega⟩
  intro hm
  obtain ⟨P,M,Z,H,Y,N,hp,hk',hy,hz⟩ := hm
  obtain ⟨hP,hD⟩ := packs_bounds hp (zeros_valid es hv)
  omega

-- Link the x data of every tested monomial to one fixed list of generator
-- exponents. The final statement cannot vary the ideal between witnesses.
def shape (xs : XData) : List Nat := xs.map Prod.fst

theorem shape_base (es : List Nat) : shape (base es) = es := by
  induction es with
  | nil => rfl
  | cons e es ih => change e::shape (base es)=e::es; rw [ih]

theorem shape_zeros (es : List Nat) : shape (zeros es) = es := by
  induction es with
  | nil => rfl
  | cons e es ih => change e::shape (zeros es)=e::es; rw [ih]

theorem shape_valid (xs : XData) (es : List Nat) (hv : good es) (h : shape xs = es) : Valid xs := by
  intro u hu
  apply hv u.1
  rw [← h]
  exact List.mem_map.mpr ⟨u,hu,rfl⟩

theorem offset_shape (xs : XData) : offset xs = offset (base (shape xs)) := by
  induction xs with
  | nil => rfl
  | cons u xs ih =>
    obtain ⟨e,x⟩ := u
    change e-1+offset xs=e-1+offset (base (shape xs))
    rw [ih]

-- Full exponent-domain formulation of the fixed-a=2,c=5,d=0 family.
-- The four conjuncts are the lower and upper v-number and regularity bounds.
theorem eventual_exact (es : List Nat) (hv : good es) (k : Nat)
    (hk : 3*offset (base es)+3 ≤ k) (hk' : 5*offset (base es)+1 ≤ k) :
    (∀ xs y z, shape xs=es → Socle k xs y z → 2*k+offset (base es) ≤ deg xs y z) ∧
    (∃ xs y z, shape xs=es ∧ Socle k xs y z ∧ deg xs y z=2*k+offset (base es)) ∧
    (∀ xs y z, shape xs=es → 5*k ≤ deg xs y z → Member k xs y z) ∧
    (∃ xs y z, shape xs=es ∧ ¬ Member k xs y z ∧ deg xs y z=5*k-1) := by
  have hkpos : 1 ≤ k := by omega
  refine ⟨?_,?_,?_,?_⟩
  · intro xs y z hshape hs
    have hb := offset_shape xs
    rw [hshape] at hb
    have h := socle_lower xs (shape_valid xs es hv hshape) k y z (by omega) hs
    omega
  · obtain ⟨hs,hd⟩ := v_witness es hv k hkpos
    exact ⟨base es,1,2*k-1,shape_base es,hs,hd⟩
  · intro xs y z hshape hd
    have hb := offset_shape xs
    rw [hshape] at hb
    exact reg_upper xs (shape_valid xs es hv hshape) k y z (by omega) hd
  · obtain ⟨hm,hd⟩ := reg_witness es hv k hkpos
    exact ⟨zeros es,5*k-1,0,shape_zeros es,hm,hd⟩

theorem offset_replicate3 (m : Nat) : offset (base (List.replicate m 3)) = 2*m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    change 2+offset (base (List.replicate m 3))=2*(m+1)
    omega

theorem good_replicate3 (m : Nat) : good (List.replicate m 3) := by
  intro e he
  exact Or.inl (List.eq_of_mem_replicate he)

theorem offset_representation (b : Nat) (hb : b=0 ∨ 2≤b) :
    ∃ es, good es ∧ offset (base es)=b := by
  by_cases he : b%2=0
  · exact ⟨List.replicate (b/2) 3,good_replicate3 _,by rw [offset_replicate3]; omega⟩
  · let es := List.replicate ((b-3)/2) 3
    have hg : good es := good_replicate3 _
    refine ⟨4::es,?_,?_⟩
    · intro e hh
      simp only [List.mem_cons] at hh
      rcases hh with rfl | hh
      · exact Or.inr rfl
      · exact hg e hh
    · change 3+offset (base es)=b
      have h := offset_replicate3 ((b-3)/2)
      change offset (base es)=2*((b-3)/2) at h
      omega

-- The two remaining b=-1,1 values: two-variable I=(z²,y^p*z,y⁵),
-- p=1 or 3. Use exactly the analogous packing model.
def TwoMember (p k y z : Nat) : Prop :=
  ∃ Z H Y : Nat, k ≤ Z+H+Y ∧ p*H+5*Y ≤ y ∧ 2*Z+H ≤ z

def TwoSocle (p k y z : Nat) : Prop :=
  ¬ TwoMember p k y z ∧ TwoMember p k (y+1) z ∧ TwoMember p k y (z+1)

theorem two_v_lower (p k y z : Nat) (hp : p=1 ∨ p=3)
    (hs : TwoSocle p k y z) : 2*k+p-2 ≤ y+z := by
  obtain ⟨hn,hy,hz⟩ := hs
  obtain ⟨Z,H,Y,hk,hY,hZ⟩ := hy
  have hnonzero : 1 ≤ H+Y := by
    by_cases h : H+Y=0
    · have hH : H=0 := by omega
      have hYY : Y=0 := by omega
      exfalso
      exact hn ⟨Z,0,0,by omega,by simp,by omega⟩
    · omega
  rcases hp with rfl | rfl <;> omega

theorem two_v_witness (p k : Nat) (hp : p=1 ∨ p=3) (hk : 1≤k) :
    TwoSocle p k (p-1) (2*k-1) ∧ (p-1)+(2*k-1)=2*k+p-2 := by
  have hpos : 1 ≤ p := by omega
  refine ⟨⟨?_,?_,?_⟩,by omega⟩
  · intro hm
    obtain ⟨Z,H,Y,hk',hy,hz⟩ := hm
    rcases hp with rfl | rfl <;> omega
  · refine ⟨k-1,1,0,by omega,?_,by omega⟩
    simp
    omega
  · exact ⟨k,0,0,by omega,by simp,by omega⟩

theorem two_reg_upper (p k y z : Nat) (hp : p=1 ∨ p=3) (hk : 1≤k)
    (hd : 5*k ≤ y+z) : TwoMember p k y z := by
  by_cases hQ : k ≤ z/2+y/5
  · exact ⟨z/2,0,y/5,by omega,by simp; omega,by omega⟩
  · have hZ : z ≤ 1 := by omega
    have hU : z≤k := by omega
    refine ⟨0,z,k-z,by omega,?_,by omega⟩
    rcases hp with rfl | rfl <;> omega

theorem two_reg_witness (p k : Nat) (hk : 1≤k) : ¬ TwoMember p k (5*k-1) 0 := by
  intro hm
  obtain ⟨Z,H,Y,hk',hy,hz⟩ := hm
  have hH : H=0 := by omega
  rw [hH] at hy
  omega

#print axioms eventual_exact
#print axioms offset_representation
#print axioms two_v_lower
#print axioms two_v_witness
#print axioms two_reg_upper
#print axioms two_reg_witness
end VRealizeEventual92
