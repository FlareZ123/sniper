import Std

namespace OmegaTwoGen35

def primary (u v b : Int) : Int := if v = 0 then u else u+b

def secondary (a q r v : Int) : Int := v+a*(q+if r=0 then 0 else 1)

def target (a b q r v : Int) : Int := a*(q*b+r)+v*b

-- The arithmetic normalization of the two pure bullets.
theorem strict_zero (a b q r : Int) (ha : 0<a) (hab : a<b)
    (hq : 0<=q) (hr : 0<=r) (hrb : r<b) :
    secondary a q r 0 > primary (q*b+r) 0 b ↔
    0<r ∧ r<=a-1-(b-a)*q := by
  have hd : 0<b-a := by omega
  have hn := Int.mul_nonneg (Int.le_of_lt hd) hq
  by_cases h : r=0
  · simp [secondary, primary,h]
    rw [Int.sub_mul, Int.mul_comm b q] at hn
    omega
  · simp [secondary,primary,h]
    rw [Int.sub_mul, Int.mul_comm b q, Int.mul_add]
    simp
    omega

theorem strict_nonzero (a b q r v : Int) (ha : 0<a) (hab : a<b)
    (hq : 0<=q) (hr : 0<=r) (hv : 0<v) (hva : v<a) :
    secondary a q r v > primary (q*b+r) v b ↔
    0<r ∧ r<=v-1-(b-a)*(q+1) := by
  have hd : 0<b-a := by omega
  have hn := Int.mul_nonneg (Int.le_of_lt hd) hq
  have hnv : v<b := by omega
  by_cases h : r=0
  · simp [secondary, primary,h,(by omega : v ≠ 0)]
    rw [Int.sub_mul, Int.mul_comm b q] at hn
    omega
  · simp [secondary,primary,h,(by omega : v ≠ 0)]
    simp only [Int.sub_mul, Int.mul_add, Int.mul_one, Int.mul_comm b q]
    omega


-- κ=1 describes strict disagreement; κ=0 describes a tied or better
-- secondary bullet, on the positive target domain.
def qualifies (a b q r v κ : Int) : Prop :=
  primary (q*b+r) v b + κ <= secondary a q r v

def cutoff (a b κ : Int) : Int := a*(a*((a-κ-1)/(b-a)+1)-κ)

theorem qualifies_zero (a b q r κ : Int) (ha : 0<a) (hab : a<b)
    (hq : 0<=q) (hr : 0<=r) (hu : 0<q*b+r) (hk : 0<=κ) :
    qualifies a b q r 0 κ ↔ 0<r ∧ r<=a-κ-(b-a)*q := by
  have hd : 0<b-a := by omega
  have hb : 0<b := by omega
  by_cases h : r=0
  · have hq' : 0<q := by
      by_cases hzero : q=0
      · simp [hzero,h] at hu
      · omega
    have hn := Int.mul_pos hd hq'
    rw [Int.sub_mul, Int.mul_comm b q] at hn
    simp [qualifies,secondary,primary,h]
    omega
  · simp [qualifies,secondary,primary,h]
    simp only [Int.sub_mul,Int.mul_add,Int.mul_one,Int.mul_comm b q]
    omega

theorem qualifies_nonzero (a b q r v κ : Int) (ha : 0<a) (hab : a<b)
    (hq : 0<=q) (hr : 0<=r) (hv : 0<v) (hva : v<a) (hk : 0<=κ) :
    qualifies a b q r v κ ↔ 0<r ∧ r<=v-κ-(b-a)*(q+1) := by
  have hd : 0<b-a := by omega
  have hn := Int.mul_nonneg (Int.le_of_lt hd) hq
  have hnv : v<b := by omega
  have hvne : v≠0 := by omega
  by_cases h : r=0
  · simp [qualifies,secondary,primary,h,hvne]
    rw [Int.sub_mul, Int.mul_comm b q] at hn
    omega
  · simp [qualifies,secondary,primary,h,hvne]
    simp only [Int.sub_mul,Int.mul_add,Int.mul_one,Int.mul_comm b q]
    omega

theorem cutoff_upper_zero (a b q r κ : Int) (ha : 2<=a) (hab : a<b)
    (hq : 0<=q) (hr : 0<r) (hk : 0<=κ) (hk1 : κ<=1)
    (he : r<=a-κ-(b-a)*q) : target a b q r 0 <= cutoff a b κ := by
  have hd : 0<b-a := by omega
  have haq : q*(b-a)<=a-κ-1 := by
    rw [Int.mul_comm q (b-a)]
    omega
  have hqQ := (Int.le_ediv_iff_mul_le hd).2 haq
  have hmul := Int.mul_le_mul_of_nonneg_left hqQ (show 0<=a by omega)
  have he' : q*b+r<=a*q+a-κ := by
    rw [Int.sub_mul, Int.mul_comm b q] at he
    omega
  have he'' : q*b+r<=a*((a-κ-1)/(b-a)+1)-κ := by
    rw [Int.mul_add,Int.mul_one]
    omega
  simpa [target,cutoff] using Int.mul_le_mul_of_nonneg_left he'' (show 0<=a by omega)

theorem cutoff_upper_nonzero (a b q r v κ : Int) (ha : 2<=a) (hab : a<b)
    (hq : 0<=q) (hr : 0<r) (hv : 0<v) (hva : v<a) (hk : 0<=κ) (hk1 : κ<=1)
    (he : r<=v-κ-(b-a)*(q+1)) : target a b q r v < cutoff a b κ := by
  have hd : 0<b-a := by omega
  have hb : 0<=b := by omega
  have ha0 : 0<=a := by omega
  have hqQ := (Int.le_ediv_iff_mul_le hd).2 (show (q+1)*(b-a)<=a-κ-1 by
    rw [Int.mul_comm (q+1) (b-a)]
    omega)
  have hmul := Int.mul_le_mul_of_nonneg_left hqQ ha0
  have he' : q*b+r <= a*(q+1)-b+v-κ := by
    simp only [Int.sub_mul,Int.mul_add,Int.mul_one,Int.mul_comm b q] at he
    rw [Int.mul_add,Int.mul_one]
    omega
  have he'' : q*b+r <= a*((a-κ-1)/(b-a))-b+v-κ := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left he'' ha0
  have h2 := Int.mul_le_mul_of_nonneg_right (show v<=a-1 by omega) hb
  have h3 := Int.mul_le_mul_of_nonneg_left (show v<=a-1 by omega) ha0
  simp only [Int.mul_sub,Int.mul_add,Int.sub_mul,Int.one_mul,Int.mul_one] at h1 h2 h3
  simp only [target,cutoff,Int.mul_sub,Int.mul_add,Int.mul_one]
  omega

theorem cutoff_witness (a b κ : Int) (ha : 2<=a) (hab : a<b) (hk : 0<=κ) (hk1 : κ<=1) :
    ∃ q r : Int, 0<=q ∧ 0<r ∧ r<b ∧
      qualifies a b q r 0 κ ∧ target a b q r 0 = cutoff a b κ := by
  let Q := (a-κ-1)/(b-a)
  let R := a-κ-(b-a)*Q
  have hd : 0<b-a := by omega
  have hQ : 0<=Q := Int.ediv_nonneg (by omega) (by omega)
  have hprod := Int.ediv_mul_le (a-κ-1) (show b-a≠0 by omega)
  change Q*(b-a)<=a-κ-1 at hprod
  rw [Int.mul_comm Q (b-a)] at hprod
  have hnon := Int.mul_nonneg (show 0<=b-a by omega) hQ
  have hR : 0<R := by dsimp [R]; omega
  have hRb : R<b := by dsimp [R]; omega
  have hu : 0<Q*b+R := by
    have h := Int.mul_nonneg hQ (show 0<=b by omega)
    omega
  refine ⟨Q,R,hQ,hR,hRb,?_,?_⟩
  · apply (qualifies_zero a b Q R κ (by omega) hab hQ (by omega) hu hk).2
    exact ⟨hR,by dsimp [R]; omega⟩
  · simp only [target,cutoff,Int.zero_mul,Int.add_zero]
    change a*(Q*b+R)=a*(a*(Q+1)-κ)
    congr 1
    simp only [R,Int.sub_mul,Int.mul_comm b Q,Int.mul_add,Int.mul_one]
    omega

#print axioms qualifies_zero
#print axioms qualifies_nonzero
#print axioms cutoff_upper_zero
#print axioms cutoff_upper_nonzero
#print axioms cutoff_witness


-- Semantic bridge from the actual additive monoid and literal bullet predicate.
def Mem (a b x : Int) : Prop := ∃ u v : Int, 0<=u ∧ 0<=v ∧ x=u*a+v*b

def Bullet (a b x p t : Int) : Prop :=
  0<=p ∧ 0<=t ∧ Mem a b (p*a+t*b-x) ∧
  (0<p → ¬ Mem a b (p*a+t*b-x-a)) ∧
  (0<t → ¬ Mem a b (p*a+t*b-x-b))

theorem representations (a b u v U V : Int) (ha : 0<a) (hg : a.gcd b=1)
    (he : u*a+v*b=U*a+V*b) : ∃ k : Int, V=v+a*k ∧ U=u-b*k := by
  have he' : b*(V-v)=a*(u-U) := by
    simp only [Int.mul_sub,Int.mul_comm b V,Int.mul_comm b v,Int.mul_comm a u,Int.mul_comm a U]
    omega
  have hd : a ∣ b*(V-v) := ⟨u-U,he'⟩
  have hd' := (Int.dvd_gcd_mul_iff_dvd_mul (k:=a) (n:=b) (m:=V-v)).2 hd
  rw [hg] at hd'
  simp at hd'
  obtain ⟨k,hk⟩ := hd'
  refine ⟨k,by omega,?_⟩
  rw [hk,← Int.mul_assoc,Int.mul_comm b a,Int.mul_assoc] at he'
  have hu := Int.eq_of_mul_eq_mul_left (show a≠0 by omega) he'
  omega

theorem mem_normalized (a b u v : Int) (ha : 0<a) (hb : 0<b) (hg : a.gcd b=1)
    (hv : 0<=v) (hva : v<a) : Mem a b (u*a+v*b) ↔ 0<=u := by
  constructor
  · intro hm
    obtain ⟨U,V,hU,hV,he⟩ := hm
    obtain ⟨k,h1,h2⟩ := representations a b u v U V ha hg he
    have hk : 0<=k := by
      by_cases hn : k<0
      · have h := Int.mul_le_mul_of_nonneg_left (show k<= -1 by omega) (show 0<=a by omega)
        simp at h
        omega
      · omega
    have hprod := Int.mul_nonneg (show 0<=b by omega) hk
    omega
  · intro hu
    exact ⟨u,v,hu,hv,rfl⟩

theorem normalized_exists (a b x : Int) (ha : 0<a) (hb : 0<b)
    (hx : Mem a b x) : ∃ u v : Int, 0<=u ∧ 0<=v ∧ v<a ∧ x=u*a+v*b := by
  obtain ⟨U,V,hU,hV,he⟩ := hx
  let k := V/a
  let v := V%a
  have hk : 0<=k := Int.ediv_nonneg hV (by omega)
  have hv : 0<=v := Int.emod_nonneg V (by omega)
  have hva : v<a := Int.emod_lt_of_pos V ha
  have hdiv := Int.ediv_mul_add_emod V a
  change k*a+v=V at hdiv
  have hkprod := Int.mul_nonneg hk (show 0<=b by omega)
  refine ⟨U+k*b,v,by omega,hv,hva,?_⟩
  rw [he,← hdiv]
  simp only [Int.add_mul,Int.mul_assoc,Int.mul_comm b a]
  omega

-- The two threshold membership tests; the second uses the symmetric
-- normal form with coefficient of a in [0,b).
theorem first_threshold (a b u v p : Int) (ha : 0<a) (hb : 0<b) (hg : a.gcd b=1)
    (hv : 0<=v) (hva : v<a) :
    Mem a b (p*a-(u*a+v*b)) ↔ primary u v b<=p := by
  by_cases hz : v=0
  · subst v
    simp only [primary,ite_true,Int.zero_mul,Int.add_zero]
    have he : p*a-u*a=(p-u)*a+0*b := by simp [Int.sub_mul]
    rw [he,mem_normalized a b (p-u) 0 ha hb hg (by omega) ha]
    omega
  · have he : p*a-(u*a+v*b)=(p-u-b)*a+(a-v)*b := by
      simp only [Int.sub_mul,Int.mul_comm b a]
      omega
    rw [he,mem_normalized a b (p-u-b) (a-v) ha hb hg (by omega) (by omega)]
    simp [primary,hz]
    omega

theorem mem_swap (a b x : Int) : Mem a b x ↔ Mem b a x := by
  constructor <;> intro h <;> obtain ⟨u,v,hu,hv,he⟩ := h <;>
    exact ⟨v,u,hv,hu,by rw [he,Int.add_comm]⟩

theorem second_threshold (a b q r v t : Int) (ha : 0<a) (hb : 0<b) (hg : a.gcd b=1)
    (hr : 0<=r) (hrb : r<b) :
    Mem a b (t*b-((q*b+r)*a+v*b)) ↔ secondary a q r v<=t := by
  have hg' : b.gcd a=1 := by rw [Int.gcd_comm]; exact hg
  rw [mem_swap a b]
  by_cases hz : r=0
  · subst r
    simp only [secondary,ite_true,Int.add_zero]
    have he : t*b-(q*b*a+v*b)=(t-v-q*a)*b+0*a := by
      simp only [Int.sub_mul,Int.zero_mul,Int.add_zero,Int.mul_assoc,Int.mul_comm b a]
      omega
    rw [he,mem_normalized b a (t-v-q*a) 0 hb ha hg' (by omega) hb]
    rw [Int.mul_comm q a]
    omega
  · have he : t*b-((q*b+r)*a+v*b)=(t-v-(q+1)*a)*b+(b-r)*a := by
      simp only [Int.sub_mul,Int.add_mul,Int.one_mul,Int.mul_assoc,Int.mul_comm b a]
      omega
    rw [he,mem_normalized b a (t-v-(q+1)*a) (b-r) hb ha hg' (by omega) (by omega)]
    simp only [secondary,if_neg hz]
    rw [Int.mul_comm (q+1) a]
    omega

#print axioms representations
#print axioms mem_normalized
#print axioms normalized_exists
#print axioms first_threshold
#print axioms second_threshold


theorem primary_nonneg (u v b : Int) (hu : 0<=u) (hb : 0<=b) : 0<=primary u v b := by
  by_cases h : v=0 <;> simp [primary,h] <;> omega

theorem secondary_nonneg (a q r v : Int) (ha : 0<=a) (hq : 0<=q) (hv : 0<=v) : 0<=secondary a q r v := by
  by_cases h : r=0
  · simp [secondary,h]
    have hp := Int.mul_nonneg ha hq
    omega
  · simp [secondary,h]
    have hp := Int.mul_nonneg ha (show 0<=q+1 by omega)
    omega

theorem pure_first (a b u v p : Int) (ha : 0<a) (hb : 0<b) (hg : a.gcd b=1)
    (hu : 0<=u) (hv : 0<=v) (hva : v<a) :
    Bullet a b (u*a+v*b) p 0 ↔ p=primary u v b := by
  have hpn := primary_nonneg u v b hu (by omega)
  have he : p*a+0*b-(u*a+v*b)-a=(p-1)*a-(u*a+v*b) := by
    simp only [Int.zero_mul,Int.add_zero,Int.sub_mul,Int.one_mul]
    omega
  unfold Bullet
  rw [he]
  simp only [Int.zero_mul,Int.add_zero,Int.le_refl, true_and, Int.lt_irrefl, false_implies, and_true]
  rw [first_threshold a b u v p ha hb hg hv hva,first_threshold a b u v (p-1) ha hb hg hv hva]
  constructor
  · rintro ⟨hp,hpge,hmin⟩
    by_cases h : 0<p
    · have hnot := hmin h
      omega
    · omega
  · intro hp
    omega

theorem pure_second (a b q r v t : Int) (ha : 0<a) (hb : 0<b) (hg : a.gcd b=1)
    (hq : 0<=q) (hr : 0<=r) (hrb : r<b) (hv : 0<=v) :
    Bullet a b ((q*b+r)*a+v*b) 0 t ↔ t=secondary a q r v := by
  have hpn := secondary_nonneg a q r v (by omega) hq hv
  have he : 0*a+t*b-((q*b+r)*a+v*b)-b=(t-1)*b-((q*b+r)*a+v*b) := by
    simp only [Int.zero_mul,Int.zero_add,Int.sub_mul,Int.one_mul]
    omega
  unfold Bullet
  rw [he]
  simp only [Int.zero_mul,Int.zero_add,Int.le_refl,true_and,Int.lt_irrefl,false_implies,and_true]
  rw [second_threshold a b q r v t ha hb hg hr hrb,second_threshold a b q r v (t-1) ha hb hg hr hrb]
  constructor
  · rintro ⟨ht,htge,hmin⟩
    by_cases h : 0<t
    · have hnot := hmin h
      omega
    · omega
  · intro ht
    omega

theorem mixed_exact (a b x p t : Int) (hp : 0<p) (ht : 0<t) (h : Bullet a b x p t) : p*a+t*b=x := by
  obtain ⟨_,_,⟨U,V,hU,hV,he⟩,h1,h2⟩ := h
  have hu : U=0 := by
    by_cases hU' : 0<U
    · exfalso
      apply h1 hp
      refine ⟨U-1,V,by omega,hV,?_⟩
      rw [Int.sub_mul,Int.one_mul]
      omega
    · omega
  have hv : V=0 := by
    by_cases hV' : 0<V
    · exfalso
      apply h2 ht
      refine ⟨U,V-1,hU,by omega,?_⟩
      rw [Int.sub_mul,Int.one_mul]
      omega
    · omega
  simp [hu,hv] at he
  omega

theorem exact_length_upper (a b u v p t : Int) (ha : 0<a) (hab : a<b)
    (hg : a.gcd b=1) (hv : 0<=v) (hva : v<a) (ht : 0<=t)
    (he : u*a+v*b=p*a+t*b) : p+t<=u+v := by
  obtain ⟨k,h1,h2⟩ := representations a b u v p t ha hg he
  have hk : 0<=k := by
    by_cases hn : k<0
    · have h := Int.mul_le_mul_of_nonneg_left (show k<= -1 by omega) (show 0<=a by omega)
      simp at h
      omega
    · omega
  have h := Int.mul_nonneg (show 0<=b-a by omega) hk
  rw [Int.sub_mul] at h
  omega

def Maximum (a b x M : Int) : Prop :=
    (∃ p t : Int, Bullet a b x p t ∧ p+t=M) ∧
    (∀ p t : Int, Bullet a b x p t → p+t<=M)

theorem omega_formula (a b q r v : Int) (ha : 2<=a) (hab : a<b) (hg : a.gcd b=1)
    (hq : 0<=q) (hr : 0<=r) (hrb : r<b) (hv : 0<=v) (hva : v<a) :
    Maximum a b ((q*b+r)*a+v*b) (max (primary (q*b+r) v b) (secondary a q r v)) := by
  have ha0 : 0<a := by omega
  have hb : 0<b := by omega
  have hu : 0<=q*b+r := by
    have hp := Int.mul_nonneg hq (show 0<=b by omega)
    omega
  have hfirst := (pure_first a b (q*b+r) v (primary (q*b+r) v b) ha0 hb hg hu hv hva).2 rfl
  have hsecond := (pure_second a b q r v (secondary a q r v) ha0 hb hg hq hr hrb hv).2 rfl
  constructor
  · by_cases h : primary (q*b+r) v b<=secondary a q r v
    · exact ⟨0,secondary a q r v,hsecond,by omega⟩
    · exact ⟨primary (q*b+r) v b,0,hfirst,by omega⟩
  · intro p t h
    by_cases hp : p=0
    · subst p
      have he := (pure_second a b q r v t ha0 hb hg hq hr hrb hv).1 h
      omega
    · by_cases ht : t=0
      · subst t
        have he := (pure_first a b (q*b+r) v p ha0 hb hg hu hv hva).1 h
        omega
      · have he := mixed_exact a b ((q*b+r)*a+v*b) p t (by have := h.1; omega) (by have := h.2.1; omega) h
        have hle := exact_length_upper a b (q*b+r) v p t ha0 hab hg hv hva h.2.1 he.symm
        have hpp : q*b+r+v<=primary (q*b+r) v b := by
          by_cases h0 : v=0 <;> simp [primary,h0] <;> omega
        omega

-- A threshold κ=1 asks for a strict discrepancy of the actual maximum
-- from the eventual primary bullet; κ=0 asks for a maximal pure b bullet.
def Exception (a b κ x : Int) : Prop :=
    0<x ∧ ∃ q r v : Int, 0<=q ∧ 0<=r ∧ r<b ∧ 0<=v ∧ v<a ∧
      x=target a b q r v ∧ qualifies a b q r v κ

theorem target_eq (a b q r v : Int) : target a b q r v=(q*b+r)*a+v*b := by
  simp [target,Int.mul_comm a (q*b+r)]

theorem last_exception (a b κ : Int) (ha : 2<=a) (hab : a<b) (hk : 0<=κ) (hk1 : κ<=1) :
    Exception a b κ (cutoff a b κ) ∧ ∀ x : Int, Exception a b κ x → x<=cutoff a b κ := by
  constructor
  · obtain ⟨q,r,hq,hr,hrb,he,hx⟩ := cutoff_witness a b κ ha hab hk hk1
    have hpositive : 0<target a b q r 0 := by
      have hp := Int.mul_nonneg hq (show 0<=b by omega)
      have hh := Int.mul_pos (show 0<a by omega) (show 0<q*b+r by omega)
      simpa [target] using hh
    exact ⟨by omega,q,r,0,hq,by omega,hrb,by omega,by omega,hx.symm,he⟩
  · intro x he
    obtain ⟨hx,q,r,v,hq,hr,hrb,hv,hva,hx',he⟩ := he
    by_cases h : v=0
    · subst v
      have hu : 0<q*b+r := by
        by_cases hn : q*b+r<=0
        · have hh := Int.mul_nonneg (show 0<=a by omega) (show 0<= -(q*b+r) by omega)
          simp only [Int.mul_neg] at hh
          simp [target] at hx'
          omega
        · omega
      obtain ⟨hr',he'⟩ := (qualifies_zero a b q r κ (by omega) hab hq hr hu hk).1 he
      have hbound := cutoff_upper_zero a b q r κ ha hab hq hr' hk hk1 he'
      omega
    · obtain ⟨hr',he'⟩ := (qualifies_nonzero a b q r v κ (by omega) hab hq hr (by omega) hva hk).1 he
      have hbound := cutoff_upper_nonzero a b q r v κ ha hab hq hr' (by omega) hva hk hk1 he'
      omega

#print axioms pure_first
#print axioms pure_second
#print axioms mixed_exact
#print axioms exact_length_upper
#print axioms omega_formula
#print axioms last_exception


theorem normal_qr_exists (a b x : Int) (ha : 0<a) (hb : 0<b) (hx : Mem a b x) :
    ∃ q r v : Int, 0<=q ∧ 0<=r ∧ r<b ∧ 0<=v ∧ v<a ∧ x=target a b q r v := by
  obtain ⟨u,v,hu,hv,hva,he⟩ := normalized_exists a b x ha hb hx
  refine ⟨u/b,u%b,v,Int.ediv_nonneg hu (by omega),Int.emod_nonneg u (by omega),Int.emod_lt_of_pos u hb,hv,hva,?_⟩
  rw [target_eq,Int.ediv_mul_add_emod]
  exact he

theorem maximum_unique (a b x M N : Int) (hM : Maximum a b x M) (hN : Maximum a b x N) : M=N := by
  obtain ⟨⟨p,t,hb,hl⟩,hMbound⟩ := hM
  have h1 := hN.2 p t hb
  obtain ⟨⟨P,T,hb',hl'⟩,_⟩ := hN
  have h2 := hMbound P T hb'
  omega

-- The primary affine continuation is independent of normal-form choice.
theorem normalized_unique (a b u v U V : Int) (ha : 0<a) (hg : a.gcd b=1)
    (hv : 0<=v) (hva : v<a) (hV : 0<=V) (hVa : V<a)
    (he : u*a+v*b=U*a+V*b) : u=U ∧ v=V := by
  obtain ⟨k,h1,h2⟩ := representations a b u v U V ha hg he
  have hk : k=0 := by
    by_cases hn : k<0
    · have h := Int.mul_le_mul_of_nonneg_left (show k<= -1 by omega) (show 0<=a by omega)
      simp at h
      omega
    · by_cases hp : 0<k
      · have h := Int.mul_le_mul_of_nonneg_left (show 1<=k by omega) (show 0<=a by omega)
        simp at h
        omega
      · omega
  simp [hk] at h1 h2
  omega

def AffineContinuation (a b x f : Int) : Prop :=
    ∃ u v : Int, 0<=u ∧ 0<=v ∧ v<a ∧ x=u*a+v*b ∧ f=primary u v b

theorem affine_unique (a b x f g : Int) (ha : 0<a) (hg : a.gcd b=1)
    (hf : AffineContinuation a b x f) (hf' : AffineContinuation a b x g) : f=g := by
  obtain ⟨u,v,hu,hv,hva,hx,hf⟩ := hf
  obtain ⟨U,V,hU,hV,hVa,hx',hg'⟩ := hf'
  obtain ⟨h1,h2⟩ := normalized_unique a b u v U V ha hg hv hva hV hVa (by omega)
  subst U
  subst V
  omega

theorem affine_step (a b x f : Int) (hf : AffineContinuation a b x f) :
    AffineContinuation a b (x+a) (f+1) := by
  obtain ⟨u,v,hu,hv,hva,hx,hf⟩ := hf
  refine ⟨u+1,v,by omega,hv,hva,?_,?_⟩
  · rw [Int.add_mul,Int.one_mul]
    omega
  · by_cases hz : v=0 <;> simp [primary,hz] at hf ⊢ <;> omega

def ActualDisagreement (a b x : Int) : Prop :=
    0<x ∧ ∃ M f : Int, Maximum a b x M ∧ AffineContinuation a b x f ∧ M≠f

theorem disagreement_iff (a b x : Int) (ha : 2<=a) (hab : a<b) (hg : a.gcd b=1) :
    ActualDisagreement a b x ↔ Exception a b 1 x := by
  constructor
  · rintro ⟨hx,M,f,hM,⟨u,v,hu,hv,hva,hx',hf⟩,hne⟩
    let q := u/b
    let r := u%b
    have hb : 0<b := by omega
    have hq : 0<=q := Int.ediv_nonneg hu (by omega)
    have hr : 0<=r := Int.emod_nonneg u (by omega)
    have hrb : r<b := Int.emod_lt_of_pos u hb
    have he := Int.ediv_mul_add_emod u b
    change q*b+r=u at he
    have hformula := omega_formula a b q r v ha hab hg hq hr hrb hv hva
    rw [he,← hx'] at hformula
    have hM' := maximum_unique a b x M (max (primary u v b) (secondary a q r v)) hM hformula
    refine ⟨hx,q,r,v,hq,hr,hrb,hv,hva,?_,?_⟩
    · rw [target_eq,he,← hx']
    · unfold qualifies
      rw [he]
      omega
  · rintro ⟨hx,q,r,v,hq,hr,hrb,hv,hva,hx',hqual⟩
    have hu : 0<=q*b+r := by
      have hp := Int.mul_nonneg hq (show 0<=b by omega)
      omega
    have hformula := omega_formula a b q r v ha hab hg hq hr hrb hv hva
    rw [target_eq] at hx'
    rw [← hx'] at hformula
    refine ⟨hx,max (primary (q*b+r) v b) (secondary a q r v),primary (q*b+r) v b,hformula,
      ⟨q*b+r,v,hu,hv,hva,hx',rfl⟩,?_⟩
    unfold qualifies at hqual
    omega

theorem actual_last_disagreement (a b : Int) (ha : 2<=a) (hab : a<b) (hg : a.gcd b=1) :
    ActualDisagreement a b (cutoff a b 1) ∧
      ∀ x : Int, ActualDisagreement a b x → x<=cutoff a b 1 := by
  have h := last_exception a b 1 ha hab (by omega) (by omega)
  exact ⟨(disagreement_iff a b _ ha hab hg).2 h.1,
    fun x hx => h.2 x ((disagreement_iff a b x ha hab hg).1 hx)⟩

def PureSecondMaximum (a b x : Int) : Prop :=
    0<x ∧ Mem a b x ∧ ∃ t : Int, Bullet a b x 0 t ∧ Maximum a b x t

theorem pure_second_max_iff (a b x : Int) (ha : 2<=a) (hab : a<b) (hg : a.gcd b=1) :
    PureSecondMaximum a b x ↔ Exception a b 0 x := by
  constructor
  · rintro ⟨hx,hm,t,ht,hM⟩
    obtain ⟨q,r,v,hq,hr,hrb,hv,hva,hx'⟩ := normal_qr_exists a b x (by omega) (by omega) hm
    rw [target_eq] at hx'
    rw [hx'] at ht hM
    have he := (pure_second a b q r v t (by omega) (by omega) hg hq hr hrb hv).1 ht
    have hformula := omega_formula a b q r v ha hab hg hq hr hrb hv hva
    have hmax := maximum_unique a b _ t _ hM hformula
    refine ⟨hx,q,r,v,hq,hr,hrb,hv,hva,by rw [target_eq,hx'],?_⟩
    unfold qualifies
    omega
  · rintro ⟨hx,q,r,v,hq,hr,hrb,hv,hva,hx',hqual⟩
    rw [target_eq] at hx'
    have hu : 0<=q*b+r := by
      have hp := Int.mul_nonneg hq (show 0<=b by omega)
      omega
    have ht := (pure_second a b q r v (secondary a q r v) (by omega) (by omega) hg hq hr hrb hv).2 rfl
    have hformula := omega_formula a b q r v ha hab hg hq hr hrb hv hva
    have hM : max (primary (q*b+r) v b) (secondary a q r v)=secondary a q r v := by
      unfold qualifies at hqual
      omega
    rw [hM,← hx'] at hformula
    rw [← hx'] at ht
    exact ⟨hx,⟨q*b+r,v,hu,hv,hx'⟩,secondary a q r v,ht,hformula⟩

theorem actual_last_pure_second (a b : Int) (ha : 2<=a) (hab : a<b) (hg : a.gcd b=1) :
    PureSecondMaximum a b (cutoff a b 0) ∧
      ∀ x : Int, PureSecondMaximum a b x → x<=cutoff a b 0 := by
  have h := last_exception a b 0 ha hab (by omega) (by omega)
  exact ⟨(pure_second_max_iff a b _ ha hab hg).2 h.1,
    fun x hx => h.2 x ((pure_second_max_iff a b x ha hab hg).1 hx)⟩

#print axioms normal_qr_exists
#print axioms affine_step
#print axioms affine_unique
#print axioms actual_last_disagreement
#print axioms actual_last_pure_second

end OmegaTwoGen35
