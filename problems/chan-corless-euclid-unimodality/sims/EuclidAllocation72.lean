import Std
import EuclidKernel72
import EuclidRatio72

namespace EuclidAllocation72
open EuclidKernel72
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- All analytic-looking weights are exact rational numbers.
def RS : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | m+1, f => RS m f+f m

theorem RS_congr (m : Nat) (f g : Nat → Rat) (h : ∀ t, t<m → f t=g t) : RS m f=RS m g := by
  induction m with
  | zero => rfl
  | succ m ih => rw [RS,RS,ih (fun t ht=>h t (by omega)),h m (by omega)]

theorem RS_add (m : Nat) (f g : Nat → Rat) : RS m (fun t=>f t+g t)=RS m f+RS m g := by
  induction m with
  | zero => simp [RS,Rat.add_zero]
  | succ m ih => simp only [RS,ih]; grind

theorem RS_sub (m : Nat) (f g : Nat → Rat) : RS m (fun t=>f t-g t)=RS m f-RS m g := by
  induction m with
  | zero => simp [RS,Rat.sub_self]
  | succ m ih => simp only [RS,ih]; grind

theorem RS_mul (m : Nat) (a : Rat) (f : Nat → Rat) : RS m (fun t=>a*f t)=a*RS m f := by
  induction m with
  | zero => simp [RS,Rat.mul_zero]
  | succ m ih => simp only [RS,ih]; grind

theorem RS_zero (m : Nat) : RS m (fun _=>0)=0 := by induction m <;> simp_all [RS,Rat.add_zero]

theorem RS_le (m : Nat) (f g : Nat → Rat) (h : ∀ t, t<m → f t≤g t) : RS m f≤RS m g := by
  induction m with
  | zero => exact Rat.le_refl
  | succ m ih =>
    have h1 := ih (fun t ht=>h t (by omega)); have h2 := h m (by omega)
    simp only [RS]; grind

theorem RS_nonneg (m : Nat) (f : Nat → Rat) (h : ∀ t, t<m → 0≤f t) : 0≤RS m f := by
  have h1 := RS_le m (fun _=>0) f h
  rw [RS_zero] at h1
  exact h1

theorem RS_shift (m : Nat) (f : Nat → Rat) : RS (m+1) f=f 0+RS m (fun t=>f (t+1)) := by
  induction m with
  | zero => simp [RS,Rat.add_zero,Rat.zero_add]
  | succ m ih =>
    change RS (m+1) f+f (m+1)=f 0+(RS m (fun t=>f (t+1))+f (m+1))
    grind

theorem RS_reverse (m : Nat) (f : Nat → Rat) : RS (m+1) (fun t=>f (m-t))=RS (m+1) f := by
  induction m generalizing f with
  | zero => simp [RS]
  | succ m ih =>
    change RS (m+1) (fun t=>f (m+1-t))+f (m+1-(m+1))=RS (m+1+1) f
    have e : RS (m+1) (fun t=>f (m+1-t))=RS (m+1) (fun t=>f ((m-t)+1)) := by
      apply RS_congr
      intro t ht
      congr 1
      omega
    rw [e,ih (fun t=>f (t+1)),RS_shift (m+1) f]
    simp
    grind

theorem RS_int (m : Nat) (f : Nat → Int) : RS m (fun t=>(f t:Rat))=(S m f:Rat) := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [RS,S,ih,Rat.intCast_add]

theorem RS_single (m j : Nat) (f : Nat → Rat) (hj : j<m) (h : ∀ t, t<m → t≠j → f t=0) : RS m f=f j := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases he : j=m
    · subst j
      rw [RS,RS_congr m f (fun _=>0) (fun t ht=>h t (by omega) (by omega)),RS_zero]
      grind
    · rw [RS,ih (by omega) (fun t ht hn=>h t (by omega) hn),h m (by omega) (by omega)]
      grind

theorem RS_split (m k : Nat) (f : Nat → Rat) : RS (m+k) f=RS m f+RS k (fun t=>f (m+t)) := by
  induction k with
  | zero => simp [RS,Rat.add_zero]
  | succ k ih =>
    change RS (m+k) f+f (m+k)=RS m f+(RS k (fun t=>f (m+t))+f (m+k))
    grind

def I (i m : Nat) (f : Nat → Rat) : Rat := RS (m+1) (fun t=>f (i+t))

theorem I_peel (i m : Nat) (f : Nat → Rat) : I i (m+2) f=f i+f (i+m+2)+I (i+1) m f := by
  unfold I
  rw [RS_shift]
  have he : RS (m+2) (fun t=>f (i+(t+1)))=RS (m+1) (fun t=>f (i+1+t))+f (i+m+2) := by
    rw [RS]
    have e : RS (m+1) (fun t=>f (i+(t+1)))=RS (m+1) (fun t=>f (i+1+t)) := by
      apply RS_congr; intro t ht; congr 1; omega
    rw [e]
    congr 1
  rw [he]
  simp
  grind

theorem I_nonneg_of_pairs (i m : Nat) (f : Nat → Rat)
    (h : ∀ u, i≤u → 2*u≤2*i+m → 0≤f u+f (2*i+m-u)) : 0≤I i m f := by
  induction m using Nat.strongRecOn generalizing i with
  | ind m ih =>
    by_cases hm : m<2
    · have h0 := h i (by omega) (by omega)
      have hcase : m=0 ∨ m=1 := by omega
      rcases hcase with rfl|rfl
      · simp [I,RS,Rat.zero_add] at *
        have e : 2*i-i=i := by omega
        rw [e] at h0
        grind
      · simp [I,RS,Rat.zero_add] at *
        have e : 2*i+1-i=i+1 := by omega
        rw [e] at h0
        exact h0
    · have he : m=(m-2)+2 := by omega
      rw [he,I_peel]
      have h0 := h i (by omega) (by omega)
      have e : 2*i+m-i=i+(m-2)+2 := by omega
      rw [e] at h0
      have hi := ih (m-2) (by omega) (i+1) (by
        intro u hu hupper
        have e : 2*(i+1)+(m-2)=2*i+m := by omega
        rw [e] at hupper ⊢
        exact h u (by omega) hupper)
      grind

-- Single crossing: once an exterior pair is positive every inner pair is nonnegative.
theorem I_inner_nonneg (i m : Nat) (f : Nat → Rat)
    (h : 0≤I i m f)
    (hs : ∀ u v, i≤u → u≤v → 2*v≤2*i+m → 0<f u+f (2*i+m-u) → 0≤f v+f (2*i+m-v))
    (j : Nat) (hj : 2*j≤m) : 0≤I (i+j) (m-2*j) f := by
  induction j generalizing i m with
  | zero => simpa using h
  | succ j ih =>
    have hm : m≥2 := by omega
    have he : m=(m-2)+2 := by omega
    have hpair : 0≤I (i+1) (m-2) f := by
      by_cases hp : 0<f i+f (2*i+m-i)
      · apply I_nonneg_of_pairs
        intro u hu hv
        have e : 2*(i+1)+(m-2)=2*i+m := by omega
        rw [e] at hv ⊢
        exact hs i u (by omega) (by omega) hv hp
      · rw [he,I_peel] at h
        have e : 2*i+m-i=i+(m-2)+2 := by omega
        rw [e] at hp
        grind
    have hsc : ∀ u v, i+1≤u → u≤v → 2*v≤2*(i+1)+(m-2) → 0<f u+f (2*(i+1)+(m-2)-u) → 0≤f v+f (2*(i+1)+(m-2)-v) := by
      intro u v hu huv hv hp
      have e : 2*(i+1)+(m-2)=2*i+m := by omega
      rw [e] at hv hp ⊢
      exact hs u v (by omega) huv hv hp
    have hh := ih (i+1) (m-2) hpair hsc (by omega)
    have e1 : i+1+j=i+(j+1) := by omega
    have e2 : m-2-2*j=m-2*(j+1) := by omega
    rwa [e1,e2] at hh

-- Rational coefficients of the integer kernel.
def kr (u : Nat) (r : Int) : Rat := (K u r:Rat)

theorem kr_nonneg (u : Nat) (r : Int) : 0≤kr u r := Rat.intCast_nonneg.mpr (K_nonneg u r)

theorem kr_zero (u : Nat) (r : Int) (h : r<(u:Int) ∨ 2*(u:Int)<r) : kr u r=0 := by
  unfold kr; rw [K_zero u r h]; rfl

theorem kr_ratio (u : Nat) (r : Int) : ((r:Rat)-(u:Rat)+1)*kr u (r+1)=(2*(u:Rat)-(r:Rat))*kr u r := by
  have h := congrArg (fun x : Int=>(x:Rat)) (K_ratio u r)
  simpa only [Rat.intCast_mul,Rat.intCast_sub,Rat.intCast_add,Rat.intCast_natCast,Rat.intCast_ofNat,kr] using h

theorem kr_count (u : Nat) (r : Int) : ((r:Rat)-(u+1:Nat))*kr (u+1) r=(u+1:Nat)*kr u (r-2) := by
  have h := congrArg (fun x : Int=>(x:Rat)) (K_count u r)
  simpa only [Rat.intCast_mul,Rat.intCast_sub,Rat.intCast_natCast,Rat.intCast_add,Rat.intCast_ofNat,Rat.natCast_add,Rat.natCast_ofNat,kr] using h

theorem kr_TP2 (u v : Nat) (r : Int) (huv : u≤v) : kr v r*kr u (r+1)≤kr u r*kr v (r+1) := by
  have h := Rat.intCast_nonneg.mpr (K_TP2 u v r huv)
  simp only [Rat.intCast_sub,Rat.intCast_mul] at h
  unfold kr
  grind

theorem kr_step (u : Nat) (r : Int) : kr (u+1) r=kr u (r-1)+kr u (r-2) := by
  unfold kr
  rw [K,Rat.intCast_add]

theorem kr_pos (u : Nat) (r : Int) (hl : (u:Int)≤r) (hr : r≤2*(u:Int)) : 0<kr u r := Rat.intCast_pos.mpr (K_pos u r hl hr)

def P (n s u : Nat) : Rat := kr u (n:Int)*kr (s-u) ((n:Int)+1)
def LT (n s u : Nat) : Rat := kr u ((n:Int)+1)*kr (s-u) ((n:Int)+1)-kr u (n:Int)*kr (s-u) ((n:Int)+2)
def JT (n s u : Nat) : Rat := (1/(u:Rat)-1/((s-u:Nat):Rat))*P n s u
def T (n s u : Nat) : Rat := (n:Rat)/2*LT n s u+(n:Rat)^2*JT n s u-P n s u

def aa (n u : Nat) : Rat := ((n:Rat)+2-u)*((n:Rat)+1-u)
def bb (n u : Nat) : Rat := ((n:Rat)+2-u)*(2*(u:Rat)-n)
def cc (n u : Nat) : Rat := (2*(u:Rat)-n)*(2*(u:Rat)-n-1)

-- Avoid factorial division: adjacent-binomial identities give the positive scaling.
theorem scale3 (n u : Nat) (hn : 2≤n) (hl : n≤2*u) (hr : u≤n+2) :
    ∃ w : Rat, 0<w ∧ kr u (n:Int)=w*aa n u ∧ kr u ((n:Int)+1)=w*bb n u ∧ kr u ((n:Int)+2)=w*cc n u := by
  have h1 := kr_ratio u (n:Int)
  have h2 := kr_ratio u ((n:Int)+1)
  simp only [Rat.intCast_natCast,Rat.intCast_add,Rat.intCast_ofNat] at h1 h2
  by_cases hu : u≤n
  · have hA : 0<aa n u := by
      unfold aa
      have h := Rat.natCast_le_natCast.mpr hu
      apply Rat.mul_pos <;> grind
    have hK := kr_pos u (n:Int) (by omega) (by omega)
    let w := kr u (n:Int)/aa n u
    have hw : 0<w := by
      unfold w
      rw [Rat.div_def]
      exact Rat.mul_pos hK (Rat.inv_pos.mpr hA)
    have he : kr u (n:Int)=w*aa n u := (Rat.div_mul_cancel (Rat.ne_of_gt hA)).symm
    have hB : kr u ((n:Int)+1)=w*bb n u := by
      have hz : (n:Rat)+1-u ≠ 0 := by
        have h := Rat.natCast_le_natCast.mpr hu
        grind
      unfold aa at he
      unfold bb
      grind
    have hC : kr u ((n:Int)+2)=w*cc n u := by
      have hz : (n:Rat)+2-u ≠ 0 := by
        have h := Rat.natCast_le_natCast.mpr hu
        grind
      have h2' : (n:Rat)+1+1-u=(n:Rat)+2-u := by grind
      unfold bb at hB
      unfold cc
      grind
    exact ⟨w,hw,he,hB,hC⟩
  · have hc : u=n+1 ∨ u=n+2 := by omega
    rcases hc with rfl|rfl
    · have h0 := kr_zero (n+1) (n:Int) (Or.inl (by omega))
      have hB0 : 0<bb n (n+1) := by
        unfold bb
        simp only [Rat.natCast_add,Rat.natCast_ofNat]
        have h := Rat.natCast_nonneg (a:=n)
        have e : ((n:Rat)+2-((n:Rat)+1))*(2*((n:Rat)+1)-n)=(n:Rat)+2 := by grind
        rw [e]; grind
      let w := kr (n+1) ((n:Int)+1)/bb n (n+1)
      have hw : 0<w := by
        unfold w; rw [Rat.div_def]
        exact Rat.mul_pos (kr_pos _ _ (by omega) (by omega)) (Rat.inv_pos.mpr hB0)
      have hB : kr (n+1) ((n:Int)+1)=w*bb n (n+1) := (Rat.div_mul_cancel (Rat.ne_of_gt hB0)).symm
      have hA : kr (n+1) (n:Int)=w*aa n (n+1) := by
        unfold aa; simp only [Rat.natCast_add,Rat.natCast_ofNat]; grind
      have hC : kr (n+1) ((n:Int)+2)=w*cc n (n+1) := by
        unfold bb at hB
        unfold cc
        simp only [Rat.natCast_add,Rat.natCast_ofNat] at hB h2 ⊢
        have e : (n:Int)+1+1=(n:Int)+2 := by omega
        rw [e] at h2
        grind
      exact ⟨w,hw,hA,hB,hC⟩
    · have h0 := kr_zero (n+2) (n:Int) (Or.inl (by omega))
      have h1 := kr_zero (n+2) ((n:Int)+1) (Or.inl (by omega))
      have hC0 : 0<cc n (n+2) := by
        unfold cc; simp only [Rat.natCast_add,Rat.natCast_ofNat]
        have h := Rat.natCast_nonneg (a:=n)
        apply Rat.mul_pos <;> grind
      let w := kr (n+2) ((n:Int)+2)/cc n (n+2)
      have hw : 0<w := by
        unfold w; rw [Rat.div_def]
        exact Rat.mul_pos (kr_pos _ _ (by omega) (by omega)) (Rat.inv_pos.mpr hC0)
      have hC : kr (n+2) ((n:Int)+2)=w*cc n (n+2) := (Rat.div_mul_cancel (Rat.ne_of_gt hC0)).symm
      refine ⟨w,hw,?_,?_,hC⟩
      · unfold aa; simp only [Rat.natCast_add,Rat.natCast_ofNat]; grind
      · unfold bb; simp only [Rat.natCast_add,Rat.natCast_ofNat]; grind

-- A pair whose either index lies outside the three-column support is zero.
theorem T_outside (n s u : Nat) (hu : u≤s)
    (h : 2*u<n ∨ n+2<u ∨ 2*(s-u)<n ∨ n+2<s-u) : T n s u=0 ∧ T n s (s-u)=0 := by
  have e : s-(s-u)=u := by omega
  unfold T LT JT P
  rw [e]
  rcases h with h|h|h|h
  · rw [kr_zero u (n:Int) (Or.inr (by omega)),kr_zero u ((n:Int)+1) (Or.inr (by omega)),kr_zero u ((n:Int)+2) (Or.inr (by omega))]
    constructor <;> grind
  · rw [kr_zero u (n:Int) (Or.inl (by omega)),kr_zero u ((n:Int)+1) (Or.inl (by omega)),kr_zero u ((n:Int)+2) (Or.inl (by omega))]
    constructor <;> grind
  · rw [kr_zero (s-u) (n:Int) (Or.inr (by omega)),kr_zero (s-u) ((n:Int)+1) (Or.inr (by omega)),kr_zero (s-u) ((n:Int)+2) (Or.inr (by omega))]
    constructor <;> grind
  · rw [kr_zero (s-u) (n:Int) (Or.inl (by omega)),kr_zero (s-u) ((n:Int)+1) (Or.inl (by omega)),kr_zero (s-u) ((n:Int)+2) (Or.inl (by omega))]
    constructor <;> grind

-- Convert the polynomial numerator certificate to the actual paired summand.
theorem pair_scaled (n s u : Nat) (hu : 1≤u) (hv : u<s)
    (hn : 2≤n) (h1 : n≤2*u) (h2 : u≤n+2) (h3 : n≤2*(s-u)) (h4 : s-u≤n+2) :
    ∃ w : Rat, 0<w ∧ 2*(u:Rat)*((s-u:Nat):Rat)*(T n s u+T n s (s-u))=
      w*(EuclidRatio72.numerator (n:Int) (u:Int) ((s-u:Nat):Int):Rat) := by
  obtain ⟨w,hw,ha,hb,hc⟩ := scale3 n u hn h1 h2
  obtain ⟨z,hz,ha',hb',hc'⟩ := scale3 n (s-u) hn h3 h4
  refine ⟨w*z,Rat.mul_pos hw hz,?_⟩
  have he : s-(s-u)=u := by omega
  have hu0 : (u:Rat)≠0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (by omega))
  have hv0 : ((s-u:Nat):Rat)≠0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (by omega))
  have huI := Rat.mul_inv_cancel (u:Rat) hu0
  have hvI := Rat.mul_inv_cancel ((s-u:Nat):Rat) hv0
  unfold T LT JT P
  rw [he,ha,hb,hc,ha',hb',hc']
  unfold EuclidRatio72.numerator EuclidRatio72.A EuclidRatio72.B EuclidRatio72.C
  simp only [Rat.intCast_mul,Rat.intCast_add,Rat.intCast_sub,Rat.intCast_natCast,Rat.intCast_ofNat,Rat.intCast_pow]
  unfold aa bb cc
  grind

theorem pair_sign (n s u : Nat) (hu : 1≤u) (hv : u<s)
    (hn : 2≤n) (h1 : n≤2*u) (h2 : u≤n+2) (h3 : n≤2*(s-u)) (h4 : s-u≤n+2) :
    0≤T n s u+T n s (s-u) ↔ 0≤EuclidRatio72.numerator (n:Int) (u:Int) ((s-u:Nat):Int) := by
  obtain ⟨w,hw,he⟩ := pair_scaled n s u hu hv hn h1 h2 h3 h4
  have hpos : 0<2*(u:Rat)*((s-u:Nat):Rat) := Rat.mul_pos (Rat.mul_pos (by decide +kernel) (Rat.natCast_pos.mpr (by omega))) (Rat.natCast_pos.mpr (by omega))
  constructor
  · intro h
    have H := Rat.mul_nonneg (Rat.le_of_lt hpos) h
    rw [he] at H
    have H' := Rat.le_of_mul_le_mul_left (show w*0≤w*(EuclidRatio72.numerator (n:Int) (u:Int) ((s-u:Nat):Int):Rat) by simpa only [Rat.mul_zero] using H) hw
    exact Rat.intCast_nonneg.mp H'
  · intro h
    have H := Rat.mul_nonneg (Rat.le_of_lt hw) (Rat.intCast_nonneg.mpr h)
    rw [← he] at H
    exact Rat.le_of_mul_le_mul_left (show 2*(u:Rat)*((s-u:Nat):Rat)*0≤2*(u:Rat)*((s-u:Nat):Rat)*(T n s u+T n s (s-u)) by simpa only [Rat.mul_zero] using H) hpos

-- The actual rational pair sum has at most one sign change toward the center.
theorem T_single_crossing (n s u v : Nat) (hn : 6≤n) (hs : n+2≤s) (hs' : s≤2*n-1)
    (hu : 1≤u) (huv : u≤v) (hv : 2*v≤s) (hp : 0<T n s u+T n s (s-u)) :
    0≤T n s v+T n s (s-v) := by
  by_cases ho : 2*u<n ∨ n+2<u ∨ 2*(s-u)<n ∨ n+2<s-u
  · obtain ⟨h0,h1⟩ := T_outside n s u (by omega) ho
    rw [h0,h1,Rat.add_zero] at hp
    exact False.elim (Rat.lt_irrefl hp)
  by_cases ho' : 2*v<n ∨ n+2<v ∨ 2*(s-v)<n ∨ n+2<s-v
  · obtain ⟨h0,h1⟩ := T_outside n s v (by omega) ho'
    rw [h0,h1,Rat.add_zero]
    exact Rat.le_refl
  have H := (pair_sign n s u hu (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)).mp (Rat.le_of_lt hp)
  apply (pair_sign n s v (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)).mpr
  have h1 : 0≤((s-v:Nat):Int)-(v:Int) := by omega
  have h2 : ((s-v:Nat):Int)-(v:Int)≤((s-u:Nat):Int)-(u:Int) := by omega
  have h3 : (((s-v:Nat):Int)-(v:Int))^2≤(((s-u:Nat):Int)-(u:Int))^2 := by
    have h4 := Int.mul_nonneg (show 0≤(((s-u:Nat):Int)-(u:Int))-(((s-v:Nat):Int)-(v:Int)) by omega) (show 0≤(((s-u:Nat):Int)-(u:Int))+(((s-v:Nat):Int)-(v:Int)) by omega)
    grind
  exact EuclidRatio72.numerator_single_crossing (n:Int) (2*(n:Int)+1-(s:Int)) (u:Int) ((s-u:Nat):Int) (v:Int) ((s-v:Nat):Int) (by omega) (by omega) (by omega) (by omega) (by omega) h3 H

def R (n s i : Nat) : Rat := I i (s-2*i) (P n s)
def J (n s i : Nat) : Rat := I i (s-2*i) (JT n s)
def LL (n s i : Nat) : Rat := I i (s-2*i) (LT n s)
def Xterm (n s u : Nat) : Rat := kr (u-1) ((n:Int)-2)*kr (s-u) ((n:Int)+1)
def Yterm (n s u : Nat) : Rat := kr u (n:Int)*kr (s-u-1) ((n:Int)-1)
def XX (n s : Nat) : Rat := I 1 (s-2) (Xterm n s)
def YY (n s : Nat) : Rat := I 1 (s-2) (Yterm n s)

theorem LL_eq (n s i : Nat) (hi : 2*i≤s) : LL n s i=(L i (s-2*i) ((n:Int)+1):Rat) := by
  unfold LL I LT L
  rw [← RS_int]
  apply RS_congr
  intro t ht
  have e : s-(i+t)=i+(s-2*i)-t := by omega
  have e' : (n:Int)+1-1=(n:Int) := by omega
  have e'' : (n:Int)+1+1=(n:Int)+2 := by omega
  rw [e,e',e'']
  simp only [Rat.intCast_sub,Rat.intCast_mul,kr]

theorem LL_nonneg (n s i : Nat) (hs : n+2≤s) (hi : 2*i≤s) : 0≤LL n s i := by
  rw [LL_eq n s i hi]
  exact Rat.intCast_nonneg.mpr (L_interior i (s-2*i) _ (by omega))

theorem LL_full_zero (n s : Nat) (hn : 2≤n) (hs : n+2≤s) : LL n s 1=0 := by
  have he : s=(s-2)+2 := by omega
  have h : LL n s 0=0 := by
    rw [LL_eq n s 0 (by omega),L_full_zero _ _ (by omega)]
    rfl
  have h0 : LT n s 0=0 := by
    unfold LT
    rw [kr_zero 0 ((n:Int)+1) (Or.inr (by omega)),kr_zero 0 (n:Int) (Or.inr (by omega))]
    grind
  have hs0 : LT n s s=0 := by
    unfold LT
    rw [Nat.sub_self,kr_zero 0 ((n:Int)+1) (Or.inr (by omega)),kr_zero 0 ((n:Int)+2) (Or.inr (by omega))]
    grind
  unfold LL at h ⊢
  have he0 : s-2*0=(s-2)+2 := by omega
  rw [he0,I_peel] at h
  simp only [Nat.zero_add] at h
  have he1 : s-2+2=s := by omega
  rw [he1,h0,hs0] at h
  have e : s-2*1=s-2 := by omega
  rw [e]
  grind

theorem J_identity_term (n s u : Nat) (hu : 1≤u) (hv : u<s) :
    (n:Rat)*((n:Rat)+1)*JT n s u = P n s u+((n:Rat)+1)*Xterm n s u-(n:Rat)*Yterm n s u := by
  have eu : u-1+1=u := by omega
  have ev : s-u-1+1=s-u := by omega
  have h1 := kr_count (u-1) (n:Int)
  have h2 := kr_count (s-u-1) ((n:Int)+1)
  rw [eu] at h1
  rw [ev] at h2
  simp only [Rat.intCast_natCast,Rat.intCast_add,Rat.intCast_ofNat] at h1 h2
  have ee : (n:Int)+1-2=(n:Int)-1 := by omega
  rw [ee] at h2
  have hu0 : (u:Rat)≠0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (by omega))
  have hv0 : ((s-u:Nat):Rat)≠0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (by omega))
  have hU := Rat.mul_inv_cancel (u:Rat) hu0
  have hV := Rat.mul_inv_cancel ((s-u:Nat):Rat) hv0
  unfold JT P Xterm Yterm
  grind

theorem J_identity (n s : Nat) (hs : 2≤s) :
    (n:Rat)*((n:Rat)+1)*J n s 1=R n s 1+((n:Rat)+1)*XX n s-(n:Rat)*YY n s := by
  unfold J R XX YY I
  simp only [show s-2*1=s-2 by omega]
  rw [← RS_mul,← RS_mul,← RS_add,← RS_mul,← RS_sub]
  apply RS_congr
  intro t ht
  exact J_identity_term n s (1+t) (by omega) (by omega)

theorem XY_equal (n s : Nat) (hs : n+2≤s) : XX n s=YY n s := by
  have h : XX n s-YY n s=-(L 0 (s-2) ((n:Int)-1):Rat) := by
    unfold XX YY I
    rw [← RS_sub]
    have he : -(L 0 (s-2) ((n:Int)-1):Rat) = RS (s-2+1) (fun t=> kr t ((n:Int)-2)*kr (s-2-t) (n:Int)-kr t ((n:Int)-1)*kr (s-2-t) ((n:Int)-1)) := by
      unfold L
      rw [← RS_int]
      simp only [Nat.zero_add,Rat.intCast_sub,Rat.intCast_mul,← show (n:Int)-2=(n:Int)-1-1 by omega,show (n:Int)-1+1=(n:Int) by omega,kr]
      rw [RS_sub,RS_sub]
      grind
    rw [he]
    apply RS_congr
    intro t ht
    have e1 : 1+t-1=t := by omega
    have e2 : s-(1+t)-1=s-2-t := by omega
    have e3 : s-(1+t)=s-2-t+1 := by omega
    have e4 : 1+t=t+1 := by omega
    unfold Xterm Yterm
    rw [e1,e2,e3,e4,kr_step (s-2-t),kr_step t]
    have e5 : (n:Int)+1-1=(n:Int) := by omega
    have e6 : (n:Int)+1-2=(n:Int)-1 := by omega
    rw [e5,e6]
    grind
  have h0 : L 0 (s-2) ((n:Int)-1)=0 := L_full_zero _ _ (by omega)
  rw [h0] at h
  grind

theorem P_nonneg (n s u : Nat) : 0≤P n s u := Rat.mul_nonneg (kr_nonneg _ _) (kr_nonneg _ _)

theorem P_pair (n s u : Nat) (hu : 2*u≤s) : P n s (s-u)≤P n s u := by
  unfold P
  rw [show s-(s-u)=u by omega]
  exact kr_TP2 u (s-u) (n:Int) (by omega)

theorem X_nonneg (n s u : Nat) : 0≤Xterm n s u := Rat.mul_nonneg (kr_nonneg _ _) (kr_nonneg _ _)

theorem X_count_term (n s u : Nat) (hu : 1≤u) :
    (u:Rat)*Xterm n s u=((n:Rat)-(u:Rat))*P n s u := by
  have h := kr_count (u-1) (n:Int)
  rw [show u-1+1=u by omega] at h
  simp only [Rat.intCast_natCast] at h
  unfold Xterm P
  grind

theorem X_bound_term (n s u : Nat) (hu : 1≤u) :
    ((n:Rat)-(u:Rat))*P n s u≤(n:Rat)*Xterm n s u := by
  rw [← X_count_term n s u hu]
  by_cases hu' : u≤n
  · exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr hu') (X_nonneg _ _ _)
  · unfold Xterm
    rw [kr_zero (u-1) ((n:Int)-2) (Or.inl (by omega))]
    grind

theorem X_large_gap (n s : Nat) (hs : n+2≤s) (hs' : s≤2*n-2) : R n s 1≤(n:Rat)*XX n s := by
  let f : Nat→Rat := fun u=>((n:Rat)-(u:Rat)-1)*P n s u
  have hpair : ∀ u, 1≤u → 2*u≤s → 0≤f u+f (s-u) := by
    intro u hu hv
    have h := P_pair n s u hv
    have h1 := P_nonneg n s (s-u)
    have e : (u:Rat)+((s-u:Nat):Rat)=(s:Rat) := by
      rw [← Rat.natCast_add]
      congr 1; omega
    have h2 : 0≤(n:Rat)-(u:Rat)-1 := by
      have H := Rat.natCast_le_natCast.mpr (show u+1≤n by omega)
      simp only [Rat.natCast_add,Rat.natCast_ofNat] at H
      grind
    have h3 : 0≤2*(n:Rat)-(s:Rat)-2 := by
      have H := Rat.natCast_le_natCast.mpr (show s+2≤2*n by omega)
      simp only [Rat.natCast_add,Rat.natCast_mul,Rat.natCast_ofNat] at H
      grind
    have h4 := Rat.mul_nonneg h2 (show 0≤P n s u-P n s (s-u) by grind)
    have h5 := Rat.mul_nonneg h3 h1
    unfold f
    have heq : ((n:Rat)-(u:Rat)-1)*P n s u+((n:Rat)-((s-u:Nat):Rat)-1)*P n s (s-u) = ((n:Rat)-(u:Rat)-1)*(P n s u-P n s (s-u))+(2*(n:Rat)-(s:Rat)-2)*P n s (s-u) := by grind
    rw [heq]
    exact Rat.add_nonneg h4 h5
  have h := I_nonneg_of_pairs 1 (s-2) f (by
    intro u hu hv
    have e : 2*1+(s-2)=s := by omega
    rw [e] at hv ⊢
    exact hpair u hu hv)
  have h' : R n s 1≤I 1 (s-2) (fun u=>((n:Rat)-(u:Rat))*P n s u) := by
    unfold R I at h ⊢
    simp only [show s-2*1=s-2 by omega]
    have e : RS (s-2+1) (fun t=>f (1+t))=RS (s-2+1) (fun t=>((n:Rat)-((1+t:Nat):Rat))*P n s (1+t)-P n s (1+t)) := by
      apply RS_congr
      intro t ht
      unfold f
      grind
    rw [e,RS_sub] at h
    grind
  apply Rat.le_trans h'
  unfold XX I
  rw [← RS_mul]
  apply RS_le
  intro t ht
  exact X_bound_term n s (1+t) (by omega)

theorem kr_low (u : Nat) : kr u (u:Int)=1 := by
  unfold kr; rw [K_low]; rfl

theorem kr_low1 (u : Nat) : kr u ((u:Int)+1)=(u:Rat) := by
  have h := kr_ratio u (u:Int)
  rw [kr_low] at h
  simp only [Rat.intCast_natCast] at h
  grind

theorem kr_low2 (u : Nat) : 2*kr u ((u:Int)+2)=(u:Rat)*((u:Rat)-1) := by
  have h := kr_ratio u ((u:Int)+1)
  rw [kr_low1,show (u:Int)+1+1=(u:Int)+2 by omega] at h
  simp only [Rat.intCast_natCast,Rat.intCast_add,Rat.intCast_ofNat] at h
  grind

theorem RS_window (m l k : Nat) (hl : l+k≤m) (f : Nat→Rat)
    (h : ∀ t, t<m → (t<l ∨ l+k≤t) → f t=0) : RS m f=RS k (fun t=>f (l+t)) := by
  have e : m=l+(k+(m-l-k)) := by omega
  calc
    RS m f = RS l f+RS (k+(m-l-k)) (fun t=>f (l+t)) := by
      have H := RS_split l (k+(m-l-k)) f
      rwa [← e] at H
    _ = RS l f+(RS k (fun t=>f (l+t))+RS (m-l-k) (fun t=>f (l+(k+t)))) := by rw [RS_split k (m-l-k)]
    _ = RS k (fun t=>f (l+t)) := by
      rw [RS_congr l f (fun _=>0) (fun t ht=>h t (by omega) (Or.inl ht)),RS_zero]
      rw [RS_congr (m-l-k) _ (fun _=>0) (fun t ht=>h (l+(k+t)) (by omega) (Or.inr (by omega))),RS_zero]
      grind

theorem P_small_gap_support (n u : Nat) (hn : 3≤n) (hu : u<n-2 ∨ n<u) : P n (2*n-1) u=0 := by
  unfold P
  rcases hu with hu|hu
  · rw [kr_zero (2*n-1-u) ((n:Int)+1) (Or.inl (by omega))]; grind
  · rw [kr_zero u (n:Int) (Or.inl (by omega))]; grind

theorem X_small_gap_support (n u : Nat) (hn : 3≤n) (hu : u<n-2 ∨ n<u) : Xterm n (2*n-1) u=0 := by
  unfold Xterm
  rcases hu with hu|hu
  · rw [kr_zero (2*n-1-u) ((n:Int)+1) (Or.inl (by omega))]; grind
  · rw [kr_zero (u-1) ((n:Int)-2) (Or.inl (by omega))]; grind

theorem X_small_gap (n : Nat) (hn : 3≤n) : R n (2*n-1) 1≤(n:Rat)*XX n (2*n-1) := by
  have hR : R n (2*n-1) 1=P n (2*n-1) (n-2)+P n (2*n-1) (n-1)+P n (2*n-1) n := by
    unfold R I
    rw [RS_window _ (n-3) 3 (by omega) _ (by
      intro t ht hu
      apply P_small_gap_support n (1+t) hn
      omega)]
    simp only [RS,Nat.add_zero,show 1+(n-3)=n-2 by omega,show 1+(n-3+1)=n-1 by omega,show 1+(n-3+2)=n by omega]
    grind
  have hX : XX n (2*n-1)=Xterm n (2*n-1) (n-2)+Xterm n (2*n-1) (n-1)+Xterm n (2*n-1) n := by
    unfold XX I
    rw [RS_window _ (n-3) 3 (by omega) _ (by
      intro t ht hu
      apply X_small_gap_support n (1+t) hn
      omega)]
    simp only [RS,Nat.add_zero,show 1+(n-3)=n-2 by omega,show 1+(n-3+1)=n-1 by omega,show 1+(n-3+2)=n by omega]
    grind
  have e1 : 2*n-1-(n-2)=n+1 := by omega
  have e2 : 2*n-1-(n-1)=n := by omega
  have e3 : 2*n-1-n=n-1 := by omega
  have e4 : n-2-1=n-3 := by omega
  have e5 : n-1-1=n-2 := by omega
  have c1 : ((n-2:Nat):Int)+2=(n:Int) := by omega
  have c2 : ((n-1:Nat):Int)+1=(n:Int) := by omega
  have c3 : ((n-1:Nat):Int)+2=(n:Int)+1 := by omega
  have c4 : ((n-3:Nat):Int)+1=(n:Int)-2 := by omega
  have c5 : ((n-2:Nat):Int)=(n:Int)-2 := by omega
  have h1 := kr_low2 (n-2); rw [c1] at h1
  have h2 := kr_low1 (n-1); rw [c2] at h2
  have h3 := kr_low2 (n-1); rw [c3] at h3
  have h4 := kr_low1 (n-3); rw [c4] at h4
  have h5 := kr_low (n-2); rw [c5] at h5
  have h6 := kr_low (n+1)
  have c6 : ((n+1:Nat):Int)=(n:Int)+1 := by omega
  rw [c6] at h6
  have h7 := kr_low1 n
  have h8 := kr_low n
  have h9 := kr_zero (n-1) ((n:Int)-2) (Or.inl (by omega))
  unfold P at hR
  rw [e1,e2,e3,h6,h7,h8,h2] at hR
  unfold Xterm at hX
  rw [e1,e2,e3,e4,e5,h4,h5,h6,h7,h9] at hX
  have cn1 : ((n-1:Nat):Rat)=(n:Rat)-1 := by
    have H := congrArg (fun x : Int=>(x:Rat)) (show ((n-1:Nat):Int)=(n:Int)-1 by omega)
    simpa only [Rat.intCast_sub,Rat.intCast_natCast,Rat.intCast_ofNat] using H
  have cn2 : ((n-2:Nat):Rat)=(n:Rat)-2 := by
    have H := congrArg (fun x : Int=>(x:Rat)) c5
    simpa only [Rat.intCast_sub,Rat.intCast_natCast,Rat.intCast_ofNat] using H
  have cn3 : ((n-3:Nat):Rat)=(n:Rat)-3 := by
    have H := congrArg (fun x : Int=>(x:Rat)) (show ((n-3:Nat):Int)=(n:Int)-3 by omega)
    simpa only [Rat.intCast_sub,Rat.intCast_natCast,Rat.intCast_ofNat] using H
  rw [cn2] at h1
  rw [cn1] at h3
  rw [cn1] at hR
  rw [cn3] at hX
  have hnR : (3:Rat)≤(n:Rat) := Rat.natCast_le_natCast.mpr hn
  have hr : R n (2*n-1) 1=2*(n:Rat)^2-5*(n:Rat)+4 := by grind
  have hx : XX n (2*n-1)=2*(n:Rat)-3 := by grind
  rw [hr,hx]
  grind

theorem T_full_nonneg (n s : Nat) (hn : 2≤n) (hs : n+2≤s) (hs' : s≤2*n-1) : 0≤I 1 (s-2) (T n s) := by
  have H := J_identity n s (by omega)
  rw [← XY_equal n s hs] at H
  have hX : R n s 1≤(n:Rat)*XX n s := by
    by_cases h : s≤2*n-2
    · exact X_large_gap n s hs h
    · have e : s=2*n-1 := by omega
      rw [e]
      exact X_small_gap n (by omega)
  have hl := LL_full_zero n s hn hs
  have hT : I 1 (s-2) (T n s)=(n:Rat)/2*LL n s 1+(n:Rat)^2*J n s 1-R n s 1 := by
    unfold I T LL J R
    simp only [show s-2*1=s-2 by omega]
    rw [RS_sub,RS_add,RS_mul,RS_mul]
    rfl
  rw [hT,hl]
  have hnpos : 0<(n:Rat)+1 := by
    have hh := Rat.natCast_nonneg (a:=n)
    grind
  apply Rat.le_of_mul_le_mul_left (c:=(n:Rat)+1) _ hnpos
  have hE : ((n:Rat)+1)*((n:Rat)/2*0+(n:Rat)^2*J n s 1-R n s 1)=(n:Rat)*XX n s-R n s 1 := by
    have e := congrArg (fun x : Rat=>(n:Rat)*x) H
    grind
  rw [Rat.mul_zero,hE]
  grind

theorem T_middle (n s i : Nat) (hn : 2≤n) (hs : n+2≤s) (hs' : s≤2*n-1) (hi : 1≤i) (hi' : 2*i≤s) :
    0≤I i (s-2*i) (T n s) := by
  by_cases hn' : 6≤n
  · have H := I_inner_nonneg 1 (s-2) (T n s) (T_full_nonneg n s hn hs hs') (by
      intro u v hu huv hv hp
      have e : 2*1+(s-2)=s := by omega
      rw [e] at hv hp ⊢
      exact T_single_crossing n s u v hn' hs hs' hu huv hv hp) (i-1) (by omega)
    have e1 : 1+(i-1)=i := by omega
    have e2 : s-2-2*(i-1)=s-2*i := by omega
    rwa [e1,e2] at H
  · have en : n=3 ∨ n=4 ∨ n=5 := by omega
    rcases en with rfl|rfl|rfl
    · have es : s=5 := by omega
      subst s
      have ei : i=1 ∨ i=2 := by omega
      rcases ei with rfl|rfl <;> decide +kernel
    · have es : s=6 ∨ s=7 := by omega
      rcases es with rfl|rfl
      all_goals have ei : i=1 ∨ i=2 ∨ i=3 := by omega
      all_goals rcases ei with rfl|rfl|rfl <;> decide +kernel
    · have es : s=7 ∨ s=8 ∨ s=9 := by omega
      rcases es with rfl|rfl|rfl
      all_goals have ei : i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
      all_goals rcases ei with rfl|rfl|rfl|rfl <;> first | omega | decide +kernel

theorem T_middle_formula (n s i : Nat) (hn : 2≤n) (hs : n+2≤s) (hs' : s≤2*n-1) (hi : 1≤i) (hi' : 2*i≤s) :
    R n s i≤(n:Rat)/2*LL n s i+(n:Rat)^2*J n s i := by
  have h := T_middle n s i hn hs hs' hi hi'
  unfold I T at h
  rw [RS_sub,RS_add,RS_mul,RS_mul] at h
  change 0≤(n:Rat)/2*LL n s i+(n:Rat)^2*J n s i-R n s i at h
  grind

-- Exact symmetric pairing, with the center counted only once.
theorem I_pairs (i m : Nat) (f : Nat→Rat) :
    I i m f=RS ((m+1)/2) (fun t=>f (i+t)+f (2*i+m-(i+t)))+(if m%2=0 then f (i+m/2) else 0) := by
  induction m using Nat.strongRecOn generalizing i with
  | ind m ih =>
    by_cases hm : m<2
    · have hcase : m=0 ∨ m=1 := by omega
      rcases hcase with rfl|rfl
      · simp [I,RS,Rat.zero_add,Rat.add_zero]
      · simp [I,RS,Rat.zero_add,Rat.add_zero,show 2*i+1-i=i+1 by omega]
    · have e : m=(m-2)+2 := by omega
      have h := ih (m-2) (by omega) (i+1)
      have e1 : 2*(i+1)+(m-2)=2*i+m := by omega
      have e2 : (m-2)%2=m%2 := by omega
      have e3 : i+1+(m-2)/2=i+m/2 := by omega
      rw [e1,e2,e3] at h
      have h0 : I i m f=f i+f (i+m)+I (i+1) (m-2) f := by
        have H := I_peel i (m-2) f
        rw [← e,show i+(m-2)+2=i+m by omega] at H
        exact H
      rw [h0,h,show (m+1)/2=((m-2+1)/2)+1 by omega,RS_shift]
      have h1 : RS ((m-2+1)/2) (fun t=> f (i+(t+1))+f (2*i+m-(i+(t+1))))=RS ((m-2+1)/2) (fun t=>f (i+1+t)+f (2*i+m-(i+1+t))) := by
        apply RS_congr
        intro t ht
        rw [show i+(t+1)=i+1+t by omega]
      rw [h1]
      simp only [Nat.add_zero,show 2*i+m-i=i+m by omega]
      grind

def wt (u v : Nat) : Rat := 1/(u:Rat)-1/(v:Rat)

theorem wt_cross (u v : Nat) (hu : 1≤u) (hv : 1≤v) : (u:Rat)*(v:Rat)*wt u v=(v:Rat)-(u:Rat) := by
  have h1 := Rat.mul_inv_cancel (u:Rat) (Rat.ne_of_gt (Rat.natCast_pos.mpr (by omega)))
  have h2 := Rat.mul_inv_cancel (v:Rat) (Rat.ne_of_gt (Rat.natCast_pos.mpr (by omega)))
  unfold wt
  grind

theorem wt_nonneg (u v : Nat) (hu : 1≤u) (huv : u≤v) : 0≤wt u v := by
  have hp := Rat.mul_pos (Rat.natCast_pos.mpr (show 0<u by omega)) (Rat.natCast_pos.mpr (show 0<v by omega))
  have H := wt_cross u v hu (by omega)
  have hl := Rat.natCast_le_natCast.mpr huv
  apply Rat.le_of_mul_le_mul_left (c:=(u:Rat)*(v:Rat)) _ hp
  rw [Rat.mul_zero,H]
  grind

def G (n s i : Nat) : Rat := RS ((s-2*i+1)/2) (fun t=>2*wt (i+t) (s-(i+t))*LL n (s+1) (i+t+1))

theorem J_pairs (n s i : Nat) (hi : 2*i≤s) :
    J n s i=RS ((s-2*i+1)/2) (fun t=>wt (i+t) (s-(i+t))*(P n s (i+t)-P n s (s-(i+t)))) := by
  unfold J
  rw [I_pairs]
  have e : 2*i+(s-2*i)=s := by omega
  rw [e]
  have h0 : (if (s-2*i)%2=0 then JT n s (i+(s-2*i)/2) else 0)=0 := by
    by_cases he : (s-2*i)%2=0
    · rw [ite_eq_left he]
      unfold JT
      rw [show s-(i+(s-2*i)/2)=i+(s-2*i)/2 by omega]
      grind
    · rw [ite_eq_right he]
  rw [h0,Rat.add_zero]
  apply RS_congr
  intro t ht
  have h : s-(s-(i+t))=i+t := by omega
  unfold JT wt
  rw [h]
  grind

theorem LL_next_lower (n s u : Nat) (hs : n+1≤s) (hu : 2*u<s) :
    P n s u-P n s (s-u)≤LL n (s+1) (u+1) := by
  have hm : s+1-2*(u+1)=s-2*u-1 := by omega
  have h := L_shift_lower u (s-2*u-1) ((n:Int)+1) (by omega)
  rw [show u+(s-2*u-1)+1=s-u by omega,show (n:Int)+1-1=(n:Int) by omega] at h
  rw [LL_eq n (s+1) (u+1) (by omega),hm,L_eq_H]
  have h' := Rat.intCast_le_intCast.mpr h
  simp only [Rat.intCast_mul,Rat.intCast_sub] at h'
  unfold P kr
  rw [show s-(s-u)=u by omega]
  grind

theorem G_nonneg (n s i : Nat) (hs : n+1≤s) (hi : 1≤i) (hi' : 2*i≤s) : 0≤G n s i := by
  unfold G
  apply RS_nonneg
  intro t ht
  have h1 := wt_nonneg (i+t) (s-(i+t)) (by omega) (by omega)
  have h2 := LL_nonneg n (s+1) (i+t+1) (by omega) (by omega)
  exact Rat.mul_nonneg (Rat.mul_nonneg (by decide +kernel) h1) h2

theorem G_ge_J (n s i : Nat) (hs : n+1≤s) (hi : 1≤i) (hi' : 2*i≤s) : 2*J n s i≤G n s i := by
  rw [J_pairs n s i hi',← RS_mul]
  unfold G
  apply RS_le
  intro t ht
  have h1 := wt_nonneg (i+t) (s-(i+t)) (by omega) (by omega)
  have h2 := LL_next_lower n s (i+t) hs (by omega)
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.mul_nonneg (show (0:Rat)≤2 by decide) h1)
  have e : 2*(wt (i+t) (s-(i+t))*(P n s (i+t)-P n s (s-(i+t))))=(2*wt (i+t) (s-(i+t)))*(P n s (i+t)-P n s (s-(i+t))) := by grind
  rw [e]
  exact h3

theorem R_nonneg (n s i : Nat) : 0≤R n s i := by
  unfold R I
  apply RS_nonneg
  intro t ht
  exact P_nonneg _ _ _

theorem J_nonneg (n s i : Nat) (hi : 1≤i) (hi' : 2*i≤s) : 0≤J n s i := by
  rw [J_pairs n s i hi']
  apply RS_nonneg
  intro t ht
  exact Rat.mul_nonneg (wt_nonneg _ _ (by omega) (by omega)) (Rat.le_iff_sub_nonneg _ _ |>.mp (P_pair n s (i+t) (by omega)))

-- Support includes the full range where all coefficients are meaningful.
theorem P_zero_of_range (n s u : Nat) (h : u>n ∨ s-u>n+1 ∨ 2*u<n ∨ 2*(s-u)<n+1) : P n s u=0 := by
  unfold P
  rcases h with h|h|h|h
  · rw [kr_zero u (n:Int) (Or.inl (by omega))]; grind
  · rw [kr_zero (s-u) ((n:Int)+1) (Or.inl (by omega))]; grind
  · rw [kr_zero u (n:Int) (Or.inr (by omega))]; grind
  · rw [kr_zero (s-u) ((n:Int)+1) (Or.inr (by omega))]; grind

theorem I_at (i m j : Nat) (f : Nat→Rat) (hj : i≤j ∧ j≤i+m)
    (h : ∀ u, i≤u → u≤i+m → u≠j → f u=0) : I i m f=f j := by
  unfold I
  rw [RS_single (m+1) (j-i) _ (by omega)]
  · rw [show i+(j-i)=j by omega]
  · intro t ht hne
    exact h (i+t) (by omega) (by omega) (by omega)

theorem I_at_two (i m j : Nat) (f : Nat→Rat) (hj : i≤j ∧ j+1≤i+m)
    (h : ∀ u, i≤u → u≤i+m → u≠j → u≠j+1 → f u=0) : I i m f=f j+f (j+1) := by
  unfold I
  rw [RS_window (m+1) (j-i) 2 (by omega) _ (by
    intro t ht hnone
    exact h (i+t) (by omega) (by omega) (by omega) (by omega))]
  simp only [RS,Nat.add_zero,show i+(j-i)=j by omega,show i+(j-i+1)=j+1 by omega,Rat.zero_add]

theorem cast_sub (a b : Nat) (h : b≤a) : ((a-b:Nat):Rat)=(a:Rat)-(b:Rat) := by
  have H := congrArg (fun x : Int=>(x:Rat)) (show ((a-b:Nat):Int)=(a:Int)-(b:Int) by omega)
  simpa only [Rat.intCast_sub,Rat.intCast_natCast] using H

theorem kr_top (u : Nat) : kr u (2*(u:Int))=1 := by
  unfold kr; rw [K_top]; rfl

theorem kr_top1 (u : Nat) : kr u (2*(u:Int)-1)=(u:Rat) := by
  have h := kr_ratio u (2*(u:Int)-1)
  rw [show 2*(u:Int)-1+1=2*(u:Int) by omega,kr_top] at h
  simp only [Rat.intCast_natCast,Rat.intCast_mul,Rat.intCast_sub,Rat.intCast_ofNat] at h
  grind

theorem kr_top2 (u : Nat) : 2*kr u (2*(u:Int)-2)=(u:Rat)*((u:Rat)-1) := by
  have h := kr_ratio u (2*(u:Int)-2)
  rw [show 2*(u:Int)-2+1=2*(u:Int)-1 by omega,kr_top1] at h
  simp only [Rat.intCast_natCast,Rat.intCast_mul,Rat.intCast_sub,Rat.intCast_ofNat] at h
  grind

theorem R_J_even_lower (n i : Nat) (hn : 2≤n) (hi : 1≤i) (hi' : i<n) :
    R n (2*n) i=2*(n:Rat)-1 ∧ J n (2*n) i=2/((n:Rat)+1) := by
  have hp0 : P n (2*n) (n-1)=(n:Rat)-1 := by
    unfold P
    rw [show 2*n-(n-1)=n+1 by omega,← show ((n-1:Nat):Int)+1=(n:Int) by omega,kr_low1]
    rw [show ((n-1:Nat):Int)+1+1=((n+1:Nat):Int) by omega,kr_low,cast_sub n 1 (by omega)]
    grind
  have hp1 : P n (2*n) n=(n:Rat) := by
    unfold P
    rw [show 2*n-n=n by omega,kr_low,kr_low1]
    grind
  have hR : R n (2*n) i=P n (2*n) (n-1)+P n (2*n) n := by
    unfold R
    have H := I_at_two i (2*n-2*i) (n-1) (P n (2*n)) (by omega) (by
      intro u hu hU h1 h2
      apply P_zero_of_range
      omega)
    rwa [show n-1+1=n by omega] at H
  have hJ : J n (2*n) i=JT n (2*n) (n-1)+JT n (2*n) n := by
    unfold J
    have H := I_at_two i (2*n-2*i) (n-1) (JT n (2*n)) (by omega) (by
      intro u hu hU h1 h2
      unfold JT
      rw [P_zero_of_range n (2*n) u (by omega)]
      grind)
    rwa [show n-1+1=n by omega] at H
  rw [hp0,hp1] at hR
  constructor
  · grind
  · unfold JT at hJ
    rw [show 2*n-(n-1)=n+1 by omega,show 2*n-n=n by omega,hp0,hp1] at hJ
    simp only [Rat.natCast_add,Rat.natCast_ofNat,cast_sub n 1 (by omega)] at hJ
    have h1 : (n:Rat)-1≠0 := by
      have H := Rat.natCast_le_natCast.mpr hn
      grind
    have h2 : (n:Rat)+1≠0 := by
      have H := Rat.natCast_nonneg (a:=n)
      grind
    have h3 := Rat.mul_inv_cancel _ h1
    have h4 := Rat.mul_inv_cancel _ h2
    grind

theorem even_center (n : Nat) (hn : 2≤n) :
    R n (2*n) n=(n:Rat) ∧ J n (2*n) n=0 ∧ LL n (2*n) n=(n:Rat)*((n:Rat)+1)/2 := by
  have e : 2*n-2*n=0 := by omega
  unfold R J LL I
  rw [e]
  simp only [RS,Nat.add_zero,Rat.zero_add]
  unfold P JT LT
  rw [show 2*n-n=n by omega,kr_low,kr_low1]
  have h := kr_low2 n
  constructor
  · grind
  · constructor <;> grind

theorem R_J_high (n i : Nat) (hn : 2≤n) (hi : 1≤i) (hi' : 2*i≤2*n+1) :
    R n (2*n+1) i=1 ∧ J n (2*n+1) i=1/(n:Rat)-1/((n:Rat)+1) := by
  have hP : P n (2*n+1) n=1 := by
    unfold P
    rw [show 2*n+1-n=n+1 by omega,kr_low,← show ((n+1:Nat):Int)=(n:Int)+1 by omega,kr_low]
    grind
  constructor
  · unfold R
    rw [I_at i (2*n+1-2*i) n _ (by omega) (by
      intro u hu hU hne
      apply P_zero_of_range
      omega),hP]
  · unfold J
    rw [I_at i (2*n+1-2*i) n _ (by omega) (by
      intro u hu hU hne
      unfold JT
      rw [P_zero_of_range n (2*n+1) u (by omega)]
      grind)]
    unfold JT
    rw [hP,show 2*n+1-n=n+1 by omega]
    simp only [Rat.natCast_add,Rat.natCast_ofNat]
    grind

theorem R_above (n s i : Nat) (hs : 2*n+2≤s) (hi : 2*i≤s) : R n s i=0 := by
  unfold R I
  rw [RS_congr _ _ (fun _=>0)]
  · exact RS_zero _
  · intro t ht
    apply P_zero_of_range
    omega

theorem LL_top (n i : Nat) (hi : 2*i≤n+1) : LL n (n+1) i=if (n+1)%2=0 then 1 else -1 := by
  rw [LL_eq n (n+1) i hi]
  have e : (n:Int)+1=2*(i:Int)+((n+1-2*i:Nat):Int) := by omega
  rw [e,L_top]
  have e2 : (n+1-2*i)%2=(n+1)%2 := by omega
  rw [e2]
  split <;> rfl

theorem R_top_odd (m i : Nat) (hm : 2≤m) (hi : 1≤i) (hi' : i≤m) : R (2*m-1) (2*m) i=(m:Rat) := by
  unfold R
  rw [I_at i (2*m-2*i) m _ (by omega) (by
    intro u hu hU hne
    apply P_zero_of_range
    omega)]
  unfold P
  rw [show 2*m-m=m by omega,show ((2*m-1:Nat):Int)=2*(m:Int)-1 by omega,show 2*(m:Int)-1+1=2*(m:Int) by omega,kr_top1,kr_top]
  grind

theorem R_top_even (m i : Nat) (hm : 1≤m) (hi : 1≤i) (hi' : i≤m) : R (2*m) (2*m+1) i=(m:Rat)+1 := by
  unfold R
  rw [I_at i (2*m+1-2*i) m _ (by omega) (by
    intro u hu hU hne
    apply P_zero_of_range
    omega)]
  unfold P
  rw [show 2*m+1-m=m+1 by omega,show ((2*m:Nat):Int)=2*(m:Int) by omega,show 2*(m:Int)+1=2*((m+1:Nat):Int)-1 by omega,kr_top,kr_top1]
  simp only [Rat.natCast_add,Rat.natCast_ofNat]
  grind

theorem LL_top_next_even (m : Nat) : LL (2*m) (2*m+2) (m+1)=((m:Rat)+1)*((m:Rat)+2)/2 := by
  unfold LL I
  rw [show 2*m+2-2*(m+1)=0 by omega]
  simp only [RS,Nat.add_zero,Rat.zero_add]
  unfold LT
  rw [show 2*m+2-(m+1)=m+1 by omega,show ((2*m:Nat):Int)=2*((m+1:Nat):Int)-2 by omega,show 2*((m+1:Nat):Int)-2+1=2*((m+1:Nat):Int)-1 by omega,show 2*((m+1:Nat):Int)-2+2=2*((m+1:Nat):Int) by omega,kr_top1,kr_top]
  have h := kr_top2 (m+1)
  simp only [Rat.natCast_add,Rat.natCast_ofNat] at h ⊢
  grind

theorem RS_ge_term (m j : Nat) (f : Nat→Rat) (hj : j<m) (h : ∀ t, t<m → 0≤f t) : f j≤RS m f := by
  let g : Nat→Rat := fun t=>if t=j then f j else 0
  have he : RS m g=f j := by
    rw [RS_single m j g hj (by intro t ht hne; simp [g,hne])]
    simp [g]
  rw [← he]
  apply RS_le
  intro t ht
  unfold g
  by_cases e : t=j
  · subst t; simp
  · simp [e]; exact h t ht

theorem G_top_even (m i : Nat) (hm : 1≤m) (hi : 1≤i) (hi' : i≤m) :
    ((m:Rat)+2)/(m:Rat)≤G (2*m) (2*m+1) i := by
  unfold G
  have H := RS_ge_term ((2*m+1-2*i+1)/2) (m-i)
    (fun t=>2*wt (i+t) (2*m+1-(i+t))*LL (2*m) (2*m+1+1) (i+t+1)) (by omega) (by
      intro t ht
      exact Rat.mul_nonneg (Rat.mul_nonneg (by decide +kernel) (wt_nonneg _ _ (by omega) (by omega))) (LL_nonneg _ _ _ (by omega) (by omega)))
  simp only [show i+(m-i)=m by omega,show 2*m+1-m=m+1 by omega,show 2*m+1+1=2*m+2 by omega,LL_top_next_even] at H
  have he : 2*wt m (m+1)*(((m:Rat)+1)*((m:Rat)+2)/2)=((m:Rat)+2)/(m:Rat) := by
    have h0 : (m:Rat)≠0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (by omega))
    have h1 : (m:Rat)+1≠0 := by
      have H := Rat.natCast_nonneg (a:=m)
      grind
    have h2 := Rat.mul_inv_cancel _ h0
    have h3 := Rat.mul_inv_cancel _ h1
    unfold wt
    simp only [Rat.natCast_add,Rat.natCast_ofNat]
    grind
  rwa [he] at H

def lam (n s : Nat) : Rat := if s≤n+1 then 0 else if s≤2*n then (n:Rat)/((n:Rat)+1) else 1
def coneC (n : Nat) : Rat := 2/((n:Rat)*((n:Rat)+1))
def alloc (n s i : Nat) : Rat := (1-lam n s)*LL n s i-coneC n*R n s i+lam n (s+1)*G n s i

theorem npos (n : Nat) (hn : 1≤n) : 0<(n:Rat) := Rat.natCast_pos.mpr (by omega)
theorem np1pos (n : Nat) : 0<(n:Rat)+1 := by
  have h := Rat.natCast_nonneg (a:=n)
  grind

theorem lam_nonneg (n s : Nat) : 0≤lam n s := by
  unfold lam
  split
  · decide
  · split
    · rw [Rat.div_def]
      exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (Rat.inv_pos.mpr (np1pos n)))
    · decide

theorem lam_le_one (n s : Nat) : lam n s≤1 := by
  unfold lam
  split
  · decide
  · split
    · apply Rat.le_of_mul_le_mul_right (c:=(n:Rat)+1) _ (np1pos n)
      rw [Rat.div_mul_cancel (Rat.ne_of_gt (np1pos n))]
      grind
    · decide

theorem coneC_nonneg (n : Nat) (hn : 1≤n) : 0≤coneC n := by
  unfold coneC
  rw [Rat.div_def]
  exact Rat.le_of_lt (Rat.mul_pos (by decide +kernel) (Rat.inv_pos.mpr (Rat.mul_pos (npos n hn) (np1pos n))))

theorem scale_pos (n : Nat) (hn : 1≤n) : 0<(n:Rat)*((n:Rat)+1)/2 := by
  rw [Rat.div_def]
  exact Rat.mul_pos (Rat.mul_pos (npos n hn) (np1pos n)) (by decide +kernel)

-- All exact allocation coefficients in equation (4), for arbitrary n>=2.
theorem allocation_nonneg (n s i : Nat) (hn : 2≤n) (hs : n+1≤s) (hi : 1≤i) (hi' : 2*i≤s) : 0≤alloc n s i := by
  have hn0 := Rat.ne_of_gt (npos n (by omega))
  have hn1 := Rat.ne_of_gt (np1pos n)
  have hInv := Rat.mul_inv_cancel _ hn0
  have hInv' := Rat.mul_inv_cancel _ hn1
  have hInv'' := Rat.mul_inv_cancel ((n:Rat)*((n:Rat)+1)) (Rat.ne_of_gt (Rat.mul_pos (npos n (by omega)) (np1pos n)))
  have hG := G_nonneg n s i hs hi hi'
  have hGJ := G_ge_J n s i hs hi hi'
  by_cases htop : s=n+1
  · subst s
    have hl0 : lam n (n+1)=0 := by unfold lam; rw [ite_eq_left (by omega)]
    have hl1 : lam n (n+1+1)=(n:Rat)/((n:Rat)+1) := by unfold lam; rw [ite_eq_right (by omega),ite_eq_left (by omega)]
    have hl1n := lam_nonneg n (n+1+1)
    have hl := LL_top n i hi'
    by_cases he : n%2=0
    · let m := n/2
      have hm : 1≤m := by unfold m; omega
      have en : n=2*m := by unfold m; omega
      have hR : R n (n+1) i=(m:Rat)+1 := by rw [en]; exact R_top_even m i hm hi (by omega)
      have hGG : ((m:Rat)+2)/(m:Rat)≤G n (n+1) i := by rw [en]; exact G_top_even m i hm hi (by omega)
      have hL : LL n (n+1) i = -1 := by rw [hl,ite_eq_right (by omega)]
      have hN : (n:Rat)=2*(m:Rat) := by rw [en,Rat.natCast_mul,Rat.natCast_ofNat]
      have hM0 := Rat.ne_of_gt (npos m hm)
      have hM := Rat.mul_inv_cancel _ hM0
      have hM1 : 0<2*(m:Rat)+1 := by have H := npos m hm; grind
      have hM2 := Rat.mul_inv_cancel _ (Rat.ne_of_gt hM1)
      have hp := Rat.mul_pos (npos m hm) hM1
      have hpos : 0≤ -1-coneC n*((m:Rat)+1)+lam n (n+1+1)*(((m:Rat)+2)/(m:Rat)) := by
        apply Rat.le_of_mul_le_mul_left (c:=(m:Rat)*(2*(m:Rat)+1)) _ hp
        rw [Rat.mul_zero,hl1]
        unfold coneC
        have e : (m:Rat)*(2*(m:Rat)+1)*(-1-2/((n:Rat)*((n:Rat)+1))*((m:Rat)+1)+(n:Rat)/((n:Rat)+1)*(((m:Rat)+2)/(m:Rat)))=2*(m:Rat)-1 := by
          rw [hN] at hInv'' hInv' ⊢
          grind
        rw [e]
        have H : (1:Rat)≤(m:Rat) := Rat.natCast_le_natCast.mpr hm
        grind
      have hmul := Rat.mul_le_mul_of_nonneg_left hGG hl1n
      unfold alloc
      rw [hl0,hL,hR]
      grind
    · let m := (n+1)/2
      have hm : 2≤m := by unfold m; omega
      have en : n=2*m-1 := by unfold m; omega
      have es : n+1=2*m := by omega
      have hR : R n (n+1) i=(m:Rat) := by
        have h := R_top_odd m i hm hi (by omega)
        rwa [← en,← es] at h
      have hL : LL n (n+1) i=1 := by rw [hl,ite_eq_left (by omega)]
      have hN : (n:Rat)+1=2*(m:Rat) := by
        have h := congrArg (fun x : Nat=>(x:Rat)) es
        simpa only [Rat.natCast_add,Rat.natCast_mul,Rat.natCast_ofNat] using h
      have hpos : 0≤1-coneC n*(m:Rat) := by
        have hnpos := npos n (by omega)
        apply Rat.le_of_mul_le_mul_left (c:=(n:Rat)) _ hnpos
        rw [Rat.mul_zero]
        unfold coneC
        have e : (n:Rat)*(1-2/((n:Rat)*((n:Rat)+1))*(m:Rat))=(n:Rat)-1 := by grind
        rw [e]
        have H : (1:Rat)≤(n:Rat) := Rat.natCast_le_natCast.mpr (show 1≤n by omega)
        grind
      have hmul := Rat.mul_nonneg hl1n hG
      unfold alloc
      rw [hl0,hL,hR]
      grind
  · have hL := LL_nonneg n s i (by omega) hi'
    by_cases hmid : s≤2*n-1
    · have hT := T_middle_formula n s i hn (by omega) hmid hi hi'
      have hl0 : lam n s=(n:Rat)/((n:Rat)+1) := by unfold lam; rw [ite_eq_right (by omega),ite_eq_left (by omega)]
      have hl1 : lam n (s+1)=(n:Rat)/((n:Rat)+1) := by unfold lam; rw [ite_eq_right (by omega),ite_eq_left (by omega)]
      have hp := scale_pos n (by omega)
      apply Rat.le_of_mul_le_mul_left (c:=(n:Rat)*((n:Rat)+1)/2) _ hp
      rw [Rat.mul_zero]
      have e : (n:Rat)*((n:Rat)+1)/2*alloc n s i=(n:Rat)/2*LL n s i-R n s i+((n:Rat)^2/2)*G n s i := by
        unfold alloc coneC
        rw [hl0,hl1]
        grind
      rw [e]
      have hpow : 0≤(n:Rat)^2/2 := by
        rw [Rat.div_def]
        exact Rat.mul_nonneg (Rat.le_of_lt (Rat.pow_pos (npos n (by omega)))) (by decide +kernel)
      have H := Rat.mul_le_mul_of_nonneg_left hGJ hpow
      grind
    · by_cases hev : s=2*n
      · subst s
        have hl0 : lam n (2*n)=(n:Rat)/((n:Rat)+1) := by unfold lam; rw [ite_eq_right (by omega),ite_eq_left (by omega)]
        have hl1 : lam n (2*n+1)=1 := by unfold lam; rw [ite_eq_right (by omega),ite_eq_right (by omega)]
        have hp := scale_pos n (by omega)
        apply Rat.le_of_mul_le_mul_left (c:=(n:Rat)*((n:Rat)+1)/2) _ hp
        rw [Rat.mul_zero]
        have e : (n:Rat)*((n:Rat)+1)/2*alloc n (2*n) i=(n:Rat)/2*LL n (2*n) i-R n (2*n) i+((n:Rat)*((n:Rat)+1)/2)*G n (2*n) i := by
          unfold alloc coneC
          rw [hl0,hl1]
          grind
        rw [e]
        have H := Rat.mul_le_mul_of_nonneg_left hGJ (Rat.le_of_lt hp)
        by_cases hi2 : i=n
        · subst i
          obtain ⟨hR,hJ,hLL⟩ := even_center n hn
          rw [hR,hLL]
          have h1 := Rat.mul_nonneg (Rat.le_of_lt hp) hG
          have h2 : (2:Rat)≤(n:Rat) := Rat.natCast_le_natCast.mpr hn
          have h3 := Rat.mul_nonneg (show 0≤(n:Rat)-2 by grind) (show 0≤(n:Rat)+3 by have H := Rat.natCast_nonneg (a:=n); grind)
          have h4 := Rat.mul_nonneg (Rat.le_of_lt (npos n (by omega))) (show 0≤(n:Rat)^2+(n:Rat)-4 by grind)
          grind
        · obtain ⟨hR,hJ⟩ := R_J_even_lower n i hn hi (by omega)
          rw [hR]
          rw [hJ] at H
          have hG' : 2*(n:Rat)≤((n:Rat)*((n:Rat)+1)/2)*G n (2*n) i := by
            have e : ((n:Rat)*((n:Rat)+1)/2)*(2*(2/((n:Rat)+1)))=2*(n:Rat) := by grind
            rwa [e] at H
          have h1 := Rat.mul_nonneg (show 0≤(n:Rat)/2 by rw [Rat.div_def]; exact Rat.mul_nonneg Rat.natCast_nonneg (by decide +kernel)) hL
          grind
      · have hl0 : lam n s=1 := by unfold lam; rw [ite_eq_right (by omega),ite_eq_right (by omega)]
        have hl1 : lam n (s+1)=1 := by unfold lam; rw [ite_eq_right (by omega),ite_eq_right (by omega)]
        unfold alloc
        rw [hl0,hl1]
        by_cases hh : s=2*n+1
        · subst s
          obtain ⟨hR,hJ⟩ := R_J_high n i hn hi hi'
          rw [hR]
          rw [hJ] at hGJ
          have he : 2*(1/(n:Rat)-1/((n:Rat)+1))=coneC n := by unfold coneC; grind
          rw [he] at hGJ
          grind
        · rw [R_above n s i (by omega) hi']
          grind

#print axioms allocation_nonneg
#print axioms R_J_even_lower
#print axioms even_center
#print axioms R_J_high
#print axioms G_top_even
#print axioms I_pairs
#print axioms G_ge_J
#print axioms X_small_gap
#print axioms T_full_nonneg
#print axioms T_middle_formula
#print axioms LL_nonneg
#print axioms J_identity
#print axioms XY_equal
#print axioms X_large_gap
#print axioms pair_scaled
#print axioms T_single_crossing
#print axioms scale3
#print axioms T_outside
#print axioms I_inner_nonneg
#print axioms kr_TP2
end EuclidAllocation72
