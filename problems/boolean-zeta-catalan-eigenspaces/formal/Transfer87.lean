import PolyDescent87

namespace OddCatalan87.Transfer
abbrev F5 := Fin 5
abbrev C (R : Type) := Nat → R

def z {R : Type} [OfNat R 0] : C R := fun _ => 0
def cst {R : Type} [OfNat R 0] (a : R) : C R := fun i => if i=0 then a else 0
def add {R : Type} [Add R] (p q : C R) : C R := fun i => p i+q i
def smul {R : Type} [Mul R] (a : R) (p : C R) : C R := fun i => a*p i
def sh {R : Type} [OfNat R 0] (p : C R) : C R := fun i => match i with
  | 0 => 0
  | j+1 => p j
def tail {R : Type} (p : C R) : C R := fun i => p (i+1)
def U {R : Type} [OfNat R 0] [Add R] : Nat → C R → C R
  | 0,p => cst (p 0)
  | m+1,p => add (cst (p 0)) (add (U m (tail p)) (sh (U m (tail p))))
def J {R : Type} [OfNat R 0] (m : Nat) (p : C R) : C R := fun i => if i≤m then p (m-i) else 0
def L {R : Type} [OfNat R 0] [Add R] (m : Nat) (p : C R) : C R := J m (U m (J m p))
def Bound {R : Type} [OfNat R 0] (m : Nat) (p : C R) : Prop := ∀ i, m<i → p i=0
def Eig {R : Type} [OfNat R 0] [OfNat R 3] [Add R] [Mul R] (m : Nat) (p : C R) : Prop :=
  add (U m p) (L m p) = smul 3 p
def Rev {R : Type} [OfNat R 0] [Mul R] (m : Nat) (e : R) (p : C R) : Prop := J m p=smul e p
def Sector {R : Type} [OfNat R 0] [OfNat R 1] [Neg R] [Mul R] (m : Nat) (p : C R) : Prop :=
  (m%4=3 ∧ Rev m 1 p) ∨ (m%4=1 ∧ Rev m (-1) p)
def cmap {R S : Type} (f : R→S) (p : C R) : C S := fun i => f (p i)

section Map
variable {R S : Type} [OfNat R 0] [OfNat S 0]

theorem map_z (f : R→S) (h0 : f 0=0) : cmap f z=z := by funext i; exact h0
theorem map_cst (f : R→S) (h0 : f 0=0) (a : R) : cmap f (cst a)=cst (f a) := by
  funext i
  by_cases h : i=0 <;> simp [cmap,cst,h,h0]
theorem map_sh (f : R→S) (h0 : f 0=0) (p : C R) : cmap f (sh p)=sh (cmap f p) := by
  funext i
  cases i with
  | zero => exact h0
  | succ i => rfl
omit [OfNat R 0] [OfNat S 0] in
theorem map_tail (f : R→S) (p : C R) : cmap f (tail p)=tail (cmap f p) := rfl

theorem map_J (f : R→S) (h0 : f 0=0) (m : Nat) (p : C R) : cmap f (J m p)=J m (cmap f p) := by
  funext i
  by_cases h : i≤m <;> simp [cmap,J,h,h0]
theorem map_bound (f : R→S) (h0 : f 0=0) (m : Nat) (p : C R) (h : Bound m p) : Bound m (cmap f p) := by
  intro i hi
  simp [cmap,h i hi,h0]

variable [Add R] [Add S]
omit [OfNat R 0] [OfNat S 0] in
theorem map_add (f : R→S) (ha : ∀ a b : R, f (a+b)=f a+f b) (p q : C R) : cmap f (add p q)=add (cmap f p) (cmap f q) := by
  funext i; exact ha (p i) (q i)
theorem map_U (f : R→S) (h0 : f 0=0) (ha : ∀ a b : R, f (a+b)=f a+f b) (m : Nat) (p : C R) :
    cmap f (U m p)=U m (cmap f p) := by
  induction m generalizing p with
  | zero => exact map_cst f h0 (p 0)
  | succ m ih => simp only [U,map_add f ha,map_cst f h0,map_sh f h0,ih,map_tail]; rfl
theorem map_L (f : R→S) (h0 : f 0=0) (ha : ∀ a b : R, f (a+b)=f a+f b) (m : Nat) (p : C R) :
    cmap f (L m p)=L m (cmap f p) := by simp only [L,map_J f h0,map_U f h0 ha]

variable [Mul R] [Mul S]
omit [OfNat R 0] [OfNat S 0] [Add R] [Add S] in
theorem map_smul (f : R→S) (a : R) (b : S) (hm : ∀ x : R, f (a*x)=b*f x) (p : C R) :
    cmap f (smul a p)=smul b (cmap f p) := by funext i; exact hm (p i)
theorem map_eig [OfNat R 3] [OfNat S 3] (f : R→S) (h0 : f 0=0)
    (ha : ∀ a b : R, f (a+b)=f a+f b) (h3 : ∀ a : R, f (3*a)=3*f a)
    (m : Nat) (p : C R) (h : Eig m p) : Eig m (cmap f p) := by
  have he := congrArg (cmap f) h
  change cmap f (add (U m p) (L m p))=cmap f (smul 3 p) at he
  rwa [map_add f ha,map_U f h0 ha,map_L f h0 ha,map_smul f 3 3 h3] at he
omit [Add R] [Add S] in
theorem map_rev (f : R→S) (h0 : f 0=0) (a : R) (b : S) (hm : ∀ x : R, f (a*x)=b*f x)
    (m : Nat) (p : C R) (h : Rev m a p) : Rev m b (cmap f p) := by
  have he := congrArg (cmap f) h
  change cmap f (J m p)=cmap f (smul a p) at he
  rwa [map_J f h0,map_smul f a b hm] at he
end Map

-- The polymorphic coefficient operators specialize to the actual F5 operators
-- checked in PolyDescent87 (not merely equal as finite-field value functions).
theorem U_F5 (m : Nat) (p : C F5) : U m p=Poly.U m p := by
  induction m generalizing p with
  | zero => rfl
  | succ m ih => rw [U,Poly.U,ih]; rfl
theorem J_F5 (m : Nat) (p : C F5) : J m p=Poly.J m p := rfl
theorem L_F5 (m : Nat) (p : C F5) : L m p=Poly.L m p := by simp only [L,Poly.L,J_F5,U_F5]
theorem eig_F5 (m : Nat) (p : C F5) (h : Eig m p) : Poly.Eig m p := by
  change add (U m p) (L m p)=smul 3 p at h
  rw [U_F5,L_F5] at h
  exact h
theorem sector_F5 (m : Nat) (p : C F5) (h : Sector m p) : Poly.Sector m p := by
  rcases h with ⟨hm,hj⟩ | ⟨hm,hj⟩
  · exact Or.inl ⟨hm,hj⟩
  · exact Or.inr ⟨hm,hj⟩

-- Reduction of every integer coefficient modulo 5, with a genuine ring-map
-- proof. In particular negative integers are reduced using Euclidean mod.
def red (a : Int) : F5 := ⟨(a%5).toNat,by have h:=Int.emod_lt_of_pos a (by decide : (0:Int)<5); omega⟩
theorem red_int (a : Int) : ((red a).val:Int)=a%5 := Int.toNat_of_nonneg (Int.emod_nonneg a (by decide))
theorem red_zero : red 0=0 := by decide
theorem red_one : red 1=1 := by decide
theorem red_three : red 3=3 := by decide
theorem red_neg_one : red (-1)=(-1:F5) := by decide
theorem red_add (a b : Int) : red (a+b)=red a+red b := by
  apply Fin.eq_of_val_eq
  apply Int.ofNat.inj
  rw [Fin.val_add]
  change (↑(red (a+b)).val:Int) = ↑(((red a).val+(red b).val)%5)
  rw [Int.natCast_emod,Int.natCast_add,red_int,red_int,red_int]
  exact Int.add_emod a b 5
theorem red_mul (a b : Int) : red (a*b)=red a*red b := by
  apply Fin.eq_of_val_eq
  apply Int.ofNat.inj
  rw [Fin.val_mul]
  change (↑(red (a*b)).val:Int) = ↑(((red a).val*(red b).val)%5)
  rw [Int.natCast_emod,Int.natCast_mul,red_int,red_int,red_int]
  exact Int.mul_emod a b 5
theorem red_eq_zero (a : Int) (h : red a=0) : a%5=0 := by
  rw [← red_int a,h]
  rfl

theorem integral_reduction (m : Nat) (p : C Int) (hp : Bound m p) (he : Eig m p) (hr : Sector m p) :
    ∀ i, p i%5=0 := by
  have hb : Bound m (cmap red p) := map_bound red red_zero m p hp
  have hE : Eig m (cmap red p) := map_eig red red_zero red_add (by intro a; rw [red_mul,red_three]) m p he
  have hR : Sector m (cmap red p) := by
    rcases hr with ⟨hm,hj⟩ | ⟨hm,hj⟩
    · exact Or.inl ⟨hm,map_rev red red_zero 1 1 (by intro a; rw [red_mul,red_one]) m p hj⟩
    · exact Or.inr ⟨hm,map_rev red red_zero (-1) (-1) (by intro a; rw [red_mul,red_neg_one]) m p hj⟩
  have hz : cmap red p=Poly.zero := Poly.all_degree_mod5_exclusion m _ hb (eig_F5 m _ hE) (sector_F5 m _ hR)
  intro i
  apply red_eq_zero
  exact congrFun hz i

-- Multiplication by a scalar commutes with the literal operators over Z and Q.
theorem ZU_smul (a : Int) (m : Nat) (p : C Int) : U m (smul a p)=smul a (U m p) :=
  (map_U (fun x : Int => a*x) (by simp) (by intro b c; grind) m p).symm
theorem ZL_smul (a : Int) (m : Nat) (p : C Int) : L m (smul a p)=smul a (L m p) :=
  (map_L (fun x : Int => a*x) (by simp) (by intro b c; grind) m p).symm
theorem ZJ_smul (a : Int) (m : Nat) (p : C Int) : J m (smul a p)=smul a (J m p) :=
  (map_J (fun x : Int => a*x) (by simp) m p).symm

theorem divide_five (m : Nat) (p : C Int) (hp : Bound m p) (he : Eig m p) (hr : Sector m p) :
    ∃ q : C Int, p=smul 5 q ∧ Bound m q ∧ Eig m q ∧ Sector m q := by
  let q : C Int := fun i => p i/5
  have hdiv := integral_reduction m p hp he hr
  have hq : p=smul 5 q := by
    funext i
    change p i=5*(p i/5)
    exact (Int.mul_ediv_cancel_of_dvd (Int.dvd_of_emod_eq_zero (hdiv i))).symm
  have hb : Bound m q := by intro i hi; simp [q,hp i hi]
  have hE : Eig m q := by
    rw [hq] at he
    change add (U m (smul 5 q)) (L m (smul 5 q))=smul 3 (smul 5 q) at he
    rw [ZU_smul,ZL_smul] at he
    funext i
    have hh := congrFun he i
    change 5*U m q i + 5*L m q i = 3*(5*q i) at hh
    change U m q i+L m q i=3*q i
    omega
  have hR : Sector m q := by
    have hrev (e : Int) (h : Rev m e p) : Rev m e q := by
      rw [hq] at h
      change J m (smul 5 q)=smul e (smul 5 q) at h
      rw [ZJ_smul] at h
      funext i
      have hh := congrFun h i
      change 5*J m q i=e*(5*q i) at hh
      change J m q i=e*q i
      have heq : 5*J m q i=5*(e*q i) := by grind
      omega
    rcases hr with ⟨hm,hj⟩ | ⟨hm,hj⟩
    · exact Or.inl ⟨hm,hrev 1 hj⟩
    · exact Or.inr ⟨hm,hrev (-1) hj⟩
  exact ⟨q,hq,hb,hE,hR⟩

-- No primitive-vector existence assumption: infinite divisibility is ruled
-- out by strong induction on the absolute value of each actual coefficient.
theorem integral_exclusion (m : Nat) (p : C Int) (hp : Bound m p) (he : Eig m p) (hr : Sector m p) : p=z := by
  funext i
  change p i=0
  generalize hn : (p i).natAbs=n
  induction n using Nat.strongRecOn generalizing p with
  | ind n ih =>
    by_cases hz : n=0
    · exact Int.natAbs_eq_zero.mp (hn.trans hz)
    · obtain ⟨q,hq,hb,hE,hR⟩ := divide_five m p hp he hr
      have hi := congrFun hq i
      change p i=5*q i at hi
      have hN : n=5*(q i).natAbs := by rw [← hn,hi,Int.natAbs_mul]; rfl
      have hlt : (q i).natAbs<n := by omega
      have hzero := ih (q i).natAbs hlt q hb hE hR rfl
      rw [hi,hzero]
      decide

#print axioms integral_reduction
#print axioms integral_exclusion

-- Common denominators for an arbitrary finite vector of actual Lean Rat's.
def denomProd (p : C Rat) : Nat → Nat
  | 0 => 1
  | n+1 => denomProd p n * (p n).den

theorem denomProd_pos (p : C Rat) (n : Nat) : 0<denomProd p n := by
  induction n with
  | zero => change 0<1; decide
  | succ n ih => exact Nat.mul_pos ih (p n).den_pos

theorem den_dvd_prod (p : C Rat) (n i : Nat) (hi : i<n) : (p i).den ∣ denomProd p n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i=n
    · subst i; exact Nat.dvd_mul_left _ _
    · exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_right _ _)

theorem rat_num_eq (a : Rat) : (a.num:Rat)=(a.den:Rat)*a := by
  have h : (a.num:Rat)/(a.den:Rat)=a := by
    simpa [Rat.divInt_eq_div,Rat.intCast_natCast] using Rat.num_divInt_den a
  have hn : (0:Rat)<(a.den:Rat) := Rat.natCast_pos.mpr a.den_pos
  have hd : (a.den:Rat)≠0 := by grind
  have hh := congrArg (fun x : Rat => x*(a.den:Rat)) h
  change (a.num:Rat)/(a.den:Rat)*(a.den:Rat)=a*(a.den:Rat) at hh
  rw [Rat.div_mul_cancel hd] at hh
  exact hh.trans (Rat.mul_comm _ _)

def castQ (a : Int) : Rat := a

theorem castQ_zero : castQ 0=0 := Rat.intCast_zero
theorem castQ_add (a b : Int) : castQ (a+b)=castQ a+castQ b := Rat.intCast_add a b
theorem castQ_mul (a b : Int) : castQ (a*b)=castQ a*castQ b := Rat.intCast_mul a b
theorem castQ_inj (a b : Int) (h : castQ a=castQ b) : a=b := Rat.intCast_inj.mp h

theorem clear_denoms (m : Nat) (p : C Rat) (hp : Bound m p) :
    ∃ d : Nat, ∃ q : C Int, 0<d ∧ Bound m q ∧ cmap castQ q=smul (d:Rat) p := by
  let d := denomProd p (m+1)
  let q : C Int := fun i => if i≤m then ((d/(p i).den:Nat):Int)*(p i).num else 0
  refine ⟨d,q,denomProd_pos _ _,?_,?_⟩
  · intro i hi
    simp [q,show ¬i≤m by omega]
  · funext i
    by_cases hi : i≤m
    · have hD : (p i).den*(d/(p i).den)=d := Nat.mul_div_cancel' (den_dvd_prod p (m+1) i (by omega))
      have hR := congrArg (fun n : Nat => (n:Rat)) hD
      simp only [Rat.natCast_mul] at hR
      simp only [cmap,q,ite_eq_left hi,smul]
      rw [castQ_mul]
      change (((d/(p i).den:Nat):Int):Rat)*((p i).num:Rat)=(d:Rat)*p i
      rw [Rat.intCast_natCast,rat_num_eq]
      grind
    · simp [cmap,q,hi,castQ_zero,smul,hp i (by omega)]

theorem cmap_inj {R S : Type} (f : R→S) (hf : ∀ a b, f a=f b→a=b) (p q : C R)
    (h : cmap f p=cmap f q) : p=q := by
  funext i
  exact hf _ _ (congrFun h i)

theorem Qscale_eig (m : Nat) (p : C Rat) (d : Rat) (h : Eig m p) : Eig m (smul d p) :=
  map_eig (fun x : Rat => d*x) (by grind) (by intro a b; grind) (by intro a; grind) m p h

theorem Qscale_rev (m : Nat) (p : C Rat) (d e : Rat) (h : Rev m e p) : Rev m e (smul d p) :=
  map_rev (fun x : Rat => d*x) (by grind) e e (by intro a; grind) m p h

theorem Qscale_sector (m : Nat) (p : C Rat) (d : Rat) (h : Sector m p) : Sector m (smul d p) := by
  rcases h with ⟨hm,hj⟩ | ⟨hm,hj⟩
  · exact Or.inl ⟨hm,Qscale_rev m p d 1 hj⟩
  · exact Or.inr ⟨hm,Qscale_rev m p d (-1) hj⟩

theorem reflect_eig (m : Nat) (q : C Int) (h : Eig m (cmap castQ q)) : Eig m q := by
  apply cmap_inj castQ castQ_inj
  change cmap castQ (add (U m q) (L m q))=cmap castQ (smul 3 q)
  rw [map_add castQ castQ_add,map_U castQ castQ_zero castQ_add,map_L castQ castQ_zero castQ_add,
    map_smul castQ 3 3 (by intro x; rw [castQ_mul]; rfl)]
  exact h

theorem reflect_rev (m : Nat) (q : C Int) (e : Int) (h : Rev m (castQ e) (cmap castQ q)) : Rev m e q := by
  apply cmap_inj castQ castQ_inj
  change cmap castQ (J m q)=cmap castQ (smul e q)
  rw [map_J castQ castQ_zero,map_smul castQ e (castQ e) (castQ_mul e)]
  exact h

theorem reflect_sector (m : Nat) (q : C Int) (h : Sector m (cmap castQ q)) : Sector m q := by
  rcases h with ⟨hm,hj⟩ | ⟨hm,hj⟩
  · exact Or.inl ⟨hm,reflect_rev m q 1 hj⟩
  · exact Or.inr ⟨hm,reflect_rev m q (-1) hj⟩

-- Entire characteristic-five descent plus reduction and denominator clearing
-- over actual rational coefficients, for every natural symmetric-power degree.
theorem rational_exclusion (m : Nat) (p : C Rat) (hp : Bound m p) (he : Eig m p) (hr : Sector m p) : p=z := by
  obtain ⟨d,q,hd,hq,hcast⟩ := clear_denoms m p hp
  have hE := Qscale_eig m p (d:Rat) he
  have hR := Qscale_sector m p (d:Rat) hr
  rw [← hcast] at hE hR
  have hzero := integral_exclusion m q hq (reflect_eig m q hE) (reflect_sector m q hR)
  rw [hzero,map_z castQ castQ_zero] at hcast
  funext i
  have h := congrFun hcast i
  change (0:Rat)=(d:Rat)*p i at h
  have hpos : (0:Rat)<(d:Rat) := Rat.natCast_pos.mpr hd
  have hn : (d:Rat)≠0 := by grind
  exact (Rat.mul_eq_zero.mp h.symm).resolve_left hn

#print axioms clear_denoms
#print axioms rational_exclusion
end OddCatalan87.Transfer
