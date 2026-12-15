import FamilyASpan19
open Lean.Grind

/-! Small finite-field linear algebra for the one-step capacity repair.
The pivot construction is explicit; no abstract rank or matroid axiom. -/
namespace DavenportFamilyALinear19
open DavenportCoefficient117 DavenportFamilyAAffine19 DavenportFamilyASpan19 DavenportFamilyAQuota19 DavenportFamilyAPolar19 DavenportFamilyAGroups19 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportExact42 DavenportLiteralCoefficient117

abbrev VecF (n : Nat) := Fin n → F
abbrev W := VecF 5

def zv {n : Nat} : VecF n := fun _ => 0
def av {n : Nat} (a b : VecF n) : VecF n := fun i => a i+b i
def sv {n : Nat} (c : F) (a : VecF n) : VecF n := fun i => c*a i
def dv {n : Nat} (a b : VecF n) : VecF n := fun i => a i-b i
def unit {n : Nat} (i : Fin n) : VecF n := fun k => if i=k then 1 else 0

def vsum {n : Nat} : List (VecF n) → VecF n
  | [] => zv
  | a::as => av a (vsum as)

def inds (n : Nat) : List (Fin n) := List.ofFn fun i => i

theorem inds_mem (n : Nat) (i : Fin n) : i∈inds n := by simp [inds]
theorem inds_len (n : Nat) : (inds n).length=n := by simp [inds]
theorem inds_nd (n : Nat) : (inds n).Nodup := by
  unfold inds
  rw [List.nodup_iff_pairwise_ne,List.pairwise_iff_getElem]
  intro i j hi hj hij h
  simp only [List.getElem_ofFn] at h
  have he := congrArg Fin.val h
  change i=j at he
  omega

def invF (c : F) : F := c*c*c

theorem invF_good : ∀ c : F, c≠0 → invF c*c=1 := by decide

theorem sum_units {n : Nat} (is : List (Fin n)) (hn : is.Nodup) (c : VecF n) (k : Fin n) :
    vsum (is.map (fun i => sv (c i) (unit i))) k = if k∈is then c k else 0 := by
  induction is with
  | nil => simp [vsum,zv]
  | cons i is ih =>
    obtain ⟨hi,hn'⟩ := List.nodup_cons.mp hn
    simp only [List.map_cons,vsum,av,sv,unit,ih hn',List.mem_cons]
    by_cases h : k=i
    · subst k; simp [hi,Fin.mul_one,Fin.add_zero]
    · have h' : i≠k := Ne.symm h
      simp [h,h',Fin.mul_zero,Fin.zero_add]

theorem decompose {n : Nat} (x : VecF n) : vsum ((inds n).map (fun i => sv (x i) (unit i)))=x := by
  funext k
  rw [sum_units _ (inds_nd n),ite_eq_left (inds_mem n k)]

structure LinearF {n : Nat} (f : VecF n → F) : Prop where
  add : ∀ a b, f (av a b)=f a+f b
  scale : ∀ c a, f (sv c a)=c*f a

theorem linear_zero {n : Nat} {f : VecF n → F} (h : LinearF f) : f zv=0 := by
  have he : sv 0 (zv : VecF n)=zv := by funext i; simp [sv,zv,Fin.zero_mul]
  have h' := h.scale 0 (zv : VecF n)
  rw [he,Fin.zero_mul] at h'
  exact h'

theorem linear_sub {n : Nat} {f : VecF n → F} (h : LinearF f) (a b : VecF n) : f (dv a b)=f a-f b := by
  have he : dv a b=av a (sv (-1) b) := by funext i; simp only [dv,av,sv]; grind
  rw [he,h.add,h.scale]; grind

theorem linear_sum {n : Nat} {f : VecF n → F} (h : LinearF f) (xs : List (VecF n)) :
    f (vsum xs)=sumF (xs.map f) := by
  induction xs with
  | nil => exact linear_zero h
  | cons a xs ih => simp only [vsum,h.add,ih,List.map_cons,sumF]

theorem sumF_all_zero (xs : List F) (h : ∀ x∈xs,x=0) : sumF xs=0 := by
  exact sumF_zero xs h

theorem unit_detect {n : Nat} (f : VecF n → F) (h : LinearF f) (hn : ∃ x, f x≠0) : ∃ j : Fin n, f (unit j)≠0 := by
  apply Classical.byContradiction
  intro hh
  have hz : ∀ j : Fin n, f (unit j)=0 := by
    intro j; apply Classical.byContradiction; intro hj; exact hh ⟨j,hj⟩
  obtain ⟨x,hx⟩ := hn
  apply hx
  rw [←decompose x,linear_sum h]
  apply sumF_zero
  intro y hy
  obtain ⟨z,hz',rfl⟩ := List.mem_map.mp hy
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hz'
  rw [h.scale,hz,Fin.mul_zero]

def kernelBasis (f : V → F) (j : Fin 4) (i : Fin 4) : V := dv (unit i) (sv (invF (f (unit j))*f (unit i)) (unit j))

theorem kernelBasis_zero (f : V→F) (h : LinearF f) (j i : Fin 4) (hj : f (unit j)≠0) : f (kernelBasis f j i)=0 := by
  unfold kernelBasis
  rw [linear_sub h,h.scale]
  have hi := invF_good _ hj
  grind

theorem kernelBasis_coord (f : V→F) (j i k : Fin 4) (hk : k≠j) : kernelBasis f j i k=unit i k := by
  have h' : j≠k := Ne.symm hk
  simp only [kernelBasis,dv,sv,unit,h',ite_false,Fin.mul_zero]
  grind

theorem span_vsum {α : Type} (is : List α) (c : α→F) (b : α→V) :
    Span (is.map b) (vsum (is.map (fun i => sv (c i) (b i)))) := by
  induction is with
  | nil => exact Span.zero
  | cons i is ih => exact Span.cons _ _ _ _ ih

theorem kernel_span (f : V→F) (h : LinearF f) (j : Fin 4) (hj : f (unit j)≠0) (x : V) (hx : f x=0) :
    Span (((inds 4).filter (fun i => decide (i≠j))).map (kernelBasis f j)) x := by
  let is := (inds 4).filter (fun i => decide (i≠j))
  let s := vsum (is.map (fun i => sv (x i) (kernelBasis f j i)))
  have hs : f s=0 := by
    unfold s
    rw [linear_sum h]
    apply sumF_zero
    intro z hz
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hz
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hw
    rw [h.scale,kernelBasis_zero f h j i hj,Fin.mul_zero]
  have hc : ∀ k : Fin 4, k≠j → s k=x k := by
    intro k hk
    have he : ∀ ls : List (Fin 4), vsum (ls.map (fun i => sv (x i) (kernelBasis f j i))) k = vsum (ls.map (fun i => sv (x i) (unit i))) k := by
      intro ls; induction ls with
      | nil => rfl
      | cons i ls ih => simp only [List.map_cons,vsum,av,sv,kernelBasis_coord f j i k hk,ih]
    unfold s
    rw [he,sum_units _ ((inds_nd 4).sublist List.filter_sublist)]
    have hm : k∈is := List.mem_filter.mpr ⟨inds_mem 4 k,by simp [hk]⟩
    rw [ite_eq_left hm]
  have hd : dv x s=sv (dv x s j) (unit j) := by
    funext k
    by_cases hk : k=j
    · subst k; simp [sv,unit,Fin.mul_one]
    · have h' : j≠k := Ne.symm hk
      simp only [sv,unit,h',ite_false,Fin.mul_zero,dv,hc k hk]
      grind
  have hz := congrArg f hd
  rw [linear_sub h,hx,hs,h.scale] at hz
  have hmul := invF_good _ hj
  have hjz : dv x s j=0 := by grind
  have heq : s=x := by
    funext k
    by_cases hk : k=j
    · subst k; simp only [dv] at hjz; grind
    · exact hc k hk
  rw [←heq]
  exact span_vsum is x _

theorem kernelBasis_len (j : Fin 4) : ((inds 4).filter (fun i => decide (i≠j))).length=3 := by decide +revert

-- A genuine linear functional cannot vanish on 16 top-form factors.
theorem phi_not_in_kernel (f : V→F) (h : LinearF f) (hn : ∃ x, f x≠0)
    (xs : List V) (hlen : xs.length=16) (hxs : ∀ x∈xs,f x=0) : phi xs=0 := by
  obtain ⟨j,hj⟩ := unit_detect f h hn
  let bs := ((inds 4).filter (fun i => decide (i≠j))).map (kernelBasis f j)
  have hsp : ∀ x∈xs, Span bs x := fun x hx => kernel_span f h j hj x (hxs x hx)
  have hl : bs.length=3 := by
    change (((inds 4).filter (fun i => decide (i≠j))).map (kernelBasis f j)).length=3
    rw [List.length_map,kernelBasis_len]
  have he := phi_span_vanish bs xs [] hsp (by simp [hlen]) (by omega)
  simpa using he

-- Augmentation and projection, with a separate final coordinate.
def aug (x : V) : W := fun i => if h : i.val<4 then x ⟨i.val,h⟩ else 1
def lift (x : V) : W := fun i => if h : i.val<4 then x ⟨i.val,h⟩ else 0
def odd (x : W) : V := fun i => x ⟨i.val,by omega⟩

theorem aug_eq (x : V) : aug x=av (lift x) (unit 4) := by
  funext i
  have hi : i.val<4 ∨ i=4 := by omega
  rcases hi with h|rfl
  · have hn : (4:Fin 5)≠i := by omega
    simp [aug,lift,av,unit,h,hn,Fin.add_zero]
  · have h4 : ¬(4:Fin 5).val<4 := by decide
    simp [aug,lift,av,unit,h4,Fin.zero_add]

theorem lift_add (a b : V) : lift (av a b)=av (lift a) (lift b) := by
  funext i; by_cases h : i.val<4 <;> simp [lift,av,h,Fin.add_zero]

theorem lift_scale (c : F) (a : V) : lift (sv c a)=sv c (lift a) := by
  funext i; by_cases h : i.val<4 <;> simp [lift,sv,h,Fin.mul_zero]

theorem lift_zero : lift zeroV=zv := by funext i; by_cases h : i.val<4 <;> simp [lift,zeroV,zv,h]

theorem odd_aug (x : V) : odd (aug x)=x := by funext i; simp [odd,aug,i.isLt]

theorem odd_unit4 : odd (unit 4)=zeroV := by
  funext i
  have hn : (4:Fin 5)≠⟨i.val,by omega⟩ := by
    intro h
    have hh := congrArg Fin.val h
    change 4=i.val at hh
    omega
  simp [odd,unit,zeroV,hn]

theorem odd_add (x y : W) : odd (av x y)=av (odd x) (odd y) := rfl

theorem odd_scale (c : F) (x : W) : odd (sv c x)=sv c (odd x) := rfl

theorem lift_odd_decompose (x : W) : x=av (lift (odd x)) (sv (x 4) (unit 4)) := by
  funext i
  have hi : i.val<4 ∨ i=4 := by omega
  rcases hi with h|rfl
  · have hn : (4:Fin 5)≠i := by omega
    simp [av,lift,odd,sv,unit,h,hn,Fin.mul_zero,Fin.add_zero]
  · have h4 : ¬(4:Fin 5).val<4 := by decide
    simp [av,lift,sv,unit,h4,Fin.mul_one,Fin.zero_add]

theorem sum_aug (ys : List V) : vsum (ys.map aug)=av (lift (sumV ys)) (sv (Fin.ofNat 5 ys.length) (unit 4)) := by
  induction ys with
  | nil => funext i; simp [vsum,zv,sumV,lift_zero,av,sv,Fin.zero_mul,Fin.add_zero]
  | cons y ys ih =>
    simp only [List.map_cons,vsum,ih,sumV,List.length_cons,aug_eq]
    funext i
    have hi : i.val<4 ∨ i=4 := by omega
    rcases hi with h|rfl
    · have hn : (4:Fin 5)≠i := by omega
      simp [av,lift,sv,unit,h,hn,addV,Fin.mul_zero,Fin.add_zero]
    · have h4 : ¬(4:Fin 5).val<4 := by decide
      simp [av,lift,sv,unit,h4,Fin.mul_one,Fin.zero_add]
      apply Fin.ext
      simp [Fin.val_add,Fin.ofNat]
      omega

theorem canonicalA_singletons (ys : B→V) : canonicalSingletons 8 ys=aSingletons (fun i => ys (keyA i)) := by
  unfold canonicalSingletons aSingletons
  rw [keys8_map,List.map_map]
  rfl

-- Full affine span of the actual odd labels, using the rank obstruction.
theorem no_aug_annihilator (xs : List CRTVec) (hc : Canonical 8 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (f : W→F) (hf : LinearF f) (hn : ∃ w, f w≠0) : ∃ x∈xs, f (aug x.2)≠0 := by
  apply Classical.byContradiction
  intro hbad
  have hz : ∀ x∈xs, f (aug x.2)=0 := by
    intro x hx; apply Classical.byContradiction; intro hh; exact hbad ⟨x,hx,hh⟩
  have hsum : f (vsum ((xs.map Prod.snd).map aug))=0 := by
    rw [linear_sum hf]
    apply sumF_zero
    intro z hz'
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hz'
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    exact hz x hx
  have hzero := (sumV_zero _).mpr ha.2.1.2
  rw [sum_aug,hzero,lift_zero,hf.add,linear_zero hf,hf.scale,List.length_map,hl] at hsum
  have hlast : f (unit 4)=0 := by
    change (0:F)+3*f (unit 4)=0 at hsum
    grind
  let L : V→F := fun x => f (lift x)
  have hL : LinearF L := ⟨fun a b => by simp only [L,lift_add,hf.add],fun c a => by simp only [L,lift_scale,hf.scale]⟩
  have hLn : ∃ x, L x≠0 := by
    obtain ⟨w,hw⟩ := hn
    refine ⟨odd w,?_⟩
    intro he
    apply hw
    rw [lift_odd_decompose w,hf.add,hf.scale,hlast,Fin.mul_zero,Fin.add_zero]
    exact he
  have hLz : ∀ x∈xs,L x.2=0 := by
    intro x hx
    have h := hz x hx
    rw [aug_eq,hf.add,hlast,Fin.add_zero] at h
    exact h
  obtain ⟨ys,ps,hcount,hperm,hgood,hatom⟩ := compress_canonical 8 (Or.inr rfl) xs hc ha hl
  rw [canonicalA_singletons] at hatom hperm
  have h15 : ps.length=15 := by omega
  have hzero' : ∀ x∈ps.map blockSumCRT,x.1=fun _ => 0 := by
    intro x hx; obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx; exact (hgood q hq).2
  have hphi := full_affine _ (fun i => ys (keyA i)) hatom hzero' (by simp [h15]) 0
  let factors := ys (keyA 0)::(ps.map blockSumCRT).map Prod.snd
  have hfac : ∀ v∈factors,L v=0 := by
    intro v hv
    rcases List.mem_cons.mp hv with rfl|hv
    · have hm : (abin 0,ys (keyA 0))∈aSingletons (fun i => ys (keyA i)) := List.mem_map.mpr ⟨0,by decide,rfl⟩
      exact hLz _ (hperm.mem_iff.mpr (List.mem_append_right _ hm))
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
      obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
      have hq2 := (hgood q hq).1
      cases q with
      | nil => simp at hq2
      | cons a q =>
        cases q with
        | nil => simp at hq2
        | cons b q =>
          have he : q=[] := by simpa using hq2
          subst q
          have ha' : a∈xs := hperm.mem_iff.mpr (List.mem_append_left _ (List.mem_flatten.mpr ⟨[a,b],hq,by simp⟩))
          have hb' : b∈xs := hperm.mem_iff.mpr (List.mem_append_left _ (List.mem_flatten.mpr ⟨[a,b],hq,by simp⟩))
          have heq : (blockSumCRT [a,b]).2=av a.2 b.2 := by funext k; apply Fin.ext; simp [blockSumCRT,blockSum,coordSum,av,Fin.val_add]
          rw [heq,hL.add,hLz a ha',hLz b hb']; decide
  have hv := phi_not_in_kernel L hL hLn factors (by simp [factors,h15]) hfac
  change phi factors=4 at hphi
  rw [hv] at hphi
  contradiction

#print axioms kernel_span
#print axioms phi_not_in_kernel
#print axioms no_aug_annihilator
end DavenportFamilyALinear19
