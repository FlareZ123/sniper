import Std
import EuclidAllocation72

namespace EuclidPreserve72
open EuclidKernel72 EuclidAllocation72
set_option maxHeartbeats 0
set_option maxRecDepth 20000

-- Finite rational coefficient vectors and the ratio-drop invariant.
def ratio (a : Nat→Rat) (j : Nat) : Rat := a (j+1)/a j
def Cone (a : Nat→Rat) (d : Nat) : Prop :=
  1≤d ∧ a 0=0 ∧ (∀ j, 1≤j → j≤d → 0<a j) ∧ (∀ j, d<j → a j=0) ∧
  (∀ j, 1≤j → j<d → coneC j≤ratio a j-ratio a (j+1))

theorem cone_nonneg (a : Nat→Rat) (d : Nat) (h : Cone a d) (j : Nat) : 0≤a j := by
  obtain ⟨hd,h0,hp,hz,hr⟩ := h
  by_cases hj : j=0
  · rw [hj,h0]; exact Rat.le_refl
  by_cases hj' : j≤d
  · exact Rat.le_of_lt (hp j (by omega) hj')
  · rw [hz j (by omega)]; exact Rat.le_refl

theorem wt_step (u : Nat) (hu : 1≤u) : 2*wt u (u+1)=coneC u := by
  have h1 := Rat.mul_inv_cancel (u:Rat) (Rat.ne_of_gt (npos u hu))
  have h2 := Rat.mul_inv_cancel ((u:Rat)+1) (Rat.ne_of_gt (np1pos u))
  have h3 := Rat.mul_inv_cancel ((u:Rat)*((u:Rat)+1)) (Rat.ne_of_gt (Rat.mul_pos (npos u hu) (np1pos u)))
  unfold wt coneC
  simp only [Rat.natCast_add,Rat.natCast_ofNat]
  grind

theorem ratio_span (a : Nat→Rat) (d : Nat) (h : Cone a d) (u v : Nat) (hu : 1≤u) (huv : u≤v) (hv : v≤d) :
    2*wt u v≤ratio a u-ratio a v := by
  induction v generalizing u with
  | zero => omega
  | succ v ih =>
    by_cases he : u=v+1
    · subst u; unfold wt; grind
    · have h1 := ih u hu (by omega) (by omega)
      have h2 := h.2.2.2.2 v (by omega) (by omega)
      rw [← wt_step v (by omega)] at h2
      unfold wt at h1 h2 ⊢
      grind

def W (a : Nat→Rat) (s u : Nat) : Rat := a u*a (s-u)
def delta (a : Nat→Rat) (s i : Nat) : Rat := W a s i-W a s (i-1)

theorem W_zero (a : Nat→Rat) (s : Nat) (h : a 0=0) : W a s 0=0 := by unfold W; rw [h]; grind

theorem W_symm (a : Nat→Rat) (s u : Nat) (hu : u≤s) : W a s (s-u)=W a s u := by
  unfold W
  rw [show s-(s-u)=u by omega,Rat.mul_comm]

theorem delta_bound (a : Nat→Rat) (d : Nat) (h : Cone a d) (s i : Nat) (hi : 2≤i) (hi' : 2*i≤s) :
    2*wt (i-1) (s-i)*W a (s-1) (i-1)≤delta a s i := by
  have e : s-1-(i-1)=s-i := by omega
  have e' : s-(i-1)=(s-i)+1 := by omega
  by_cases hv : s-i≤d
  · have hp := h.2.2.1 (i-1) (by omega) (by omega)
    have hq := h.2.2.1 (s-i) (by omega) hv
    have H := ratio_span a d h (i-1) (s-i) (by omega) (by omega) hv
    have HH := Rat.mul_le_mul_of_nonneg_right H (Rat.mul_nonneg (Rat.le_of_lt hp) (Rat.le_of_lt hq))
    unfold ratio at HH
    rw [show i-1+1=i by omega] at HH
    have h1 := Rat.mul_inv_cancel (a (i-1)) (Rat.ne_of_gt hp)
    have h2 := Rat.mul_inv_cancel (a (s-i)) (Rat.ne_of_gt hq)
    unfold delta W
    rw [e,e']
    grind
  · have h1 := h.2.2.2.1 (s-i) (by omega)
    have h2 := h.2.2.2.1 ((s-i)+1) (by omega)
    unfold delta W
    rw [e,e',h1,h2]
    grind

theorem delta_nonneg (a : Nat→Rat) (d : Nat) (h : Cone a d) (s i : Nat) (hi : 1≤i) (hi' : 2*i≤s) : 0≤delta a s i := by
  by_cases he : i=1
  · subst i; unfold delta
    rw [show 1-1=0 by omega,W_zero a s h.2.1]
    unfold W
    have H := Rat.mul_nonneg (cone_nonneg a d h 1) (cone_nonneg a d h (s-1))
    grind
  · have H := delta_bound a d h s i (by omega) hi'
    have H1 := wt_nonneg (i-1) (s-i) (by omega) (by omega)
    have H2 : 0≤W a (s-1) (i-1) := Rat.mul_nonneg (cone_nonneg a d h _) (cone_nonneg a d h _)
    have H3 := Rat.mul_nonneg (Rat.mul_nonneg (show (0:Rat)≤2 by decide +kernel) H1) H2
    exact Rat.le_trans H3 H

theorem W_telescope (a : Nat→Rat) (s i : Nat) (h : a 0=0) : W a s i=RS i (fun t=>delta a s (t+1)) := by
  induction i with
  | zero => rw [W_zero a s h]; rfl
  | succ i ih =>
    rw [RS]
    rw [← ih]
    unfold delta
    rw [show i+1-1=i by omega]
    grind

-- Coefficient substitution, using the exact Pascal kernel.
def substF (a : Nat→Rat) (r : Nat) : Rat := RS (r+1) (fun u=>a u*kr u (r:Int))

theorem RS_trunc (m k : Nat) (f : Nat→Rat) (hk : k≤m) (hz : ∀ j, k≤j → f j=0) : RS m f=RS k f := by
  have he : m=k+(m-k) := by omega
  have h := RS_split k (m-k) f
  rw [← he] at h
  rw [h,RS_congr (m-k) _ (fun _=>0) (by intro t ht; exact hz (k+t) (by omega)),RS_zero,Rat.add_zero]

theorem subst_nonneg (a : Nat→Rat) (d r : Nat) (h : Cone a d) : 0≤substF a r := by
  unfold substF
  apply RS_nonneg
  intro t ht
  exact Rat.mul_nonneg (cone_nonneg a d h t) (kr_nonneg _ _)

theorem subst_positive (a : Nat→Rat) (d r : Nat) (h : Cone a d) (hr : 1≤r) (hr' : r≤2*d) : 0<substF a r := by
  let j := (r+1)/2
  have hj : 1≤j ∧ j≤d ∧ j≤r ∧ r≤2*j := by unfold j; omega
  have h0 := RS_ge_term (r+1) j (fun u=>a u*kr u (r:Int)) (by omega) (by intro t ht; exact Rat.mul_nonneg (cone_nonneg a d h t) (kr_nonneg _ _))
  have h1 := Rat.mul_pos (h.2.2.1 j hj.1 hj.2.1) (kr_pos j (r:Int) (by omega) (by omega))
  unfold substF
  grind

theorem subst_zero (a : Nat→Rat) (d r : Nat) (h : Cone a d) (hr : 2*d<r) : substF a r=0 := by
  unfold substF
  rw [RS_congr _ _ (fun _=>0)]
  · exact RS_zero _
  · intro u hu
    by_cases he : u≤d
    · rw [kr_zero u (r:Int) (Or.inr (by omega))]; grind
    · rw [h.2.2.2.1 u (by omega)]; grind

theorem subst_const (a : Nat→Rat) (h : a 0=0) : substF a 0=0 := by
  unfold substF
  simp only [RS,h,Rat.mul_zero,Rat.zero_mul,Rat.zero_add]

-- Change from rectangular products to sums along antidiagonals.
theorem RS_antidiag (m : Nat) (f : Nat→Nat→Rat) :
    RS (m+1) (fun s=>RS (s+1) (fun u=>f u (s-u)))=RS (m+1) (fun u=>RS (m+1-u) (f u)) := by
  induction m with
  | zero => simp [RS,Rat.zero_add]
  | succ m ih =>
    change RS (m+1) (fun s=>RS (s+1) (fun u=>f u (s-u)))+RS (m+2) (fun u=>f u (m+1-u)) = RS (m+1) (fun u=>RS (m+2-u) (f u))+RS (m+2-(m+1)) (f (m+1))
    rw [ih]
    have H : RS (m+1) (fun u=>RS (m+2-u) (f u))=RS (m+1) (fun u=>RS (m+1-u) (f u))+RS (m+1) (fun u=>f u (m+1-u)) := by
      rw [← RS_add]
      apply RS_congr
      intro u hu
      rw [show m+2-u=(m+1-u)+1 by omega,RS]
    rw [H,show m+2-(m+1)=1 by omega]
    change _+ (RS (m+1) (fun u=>f u (m+1-u))+f (m+1) (m+1-(m+1))) = _
    simp only [Nat.sub_self,RS,Rat.zero_add]
    grind

theorem RS_diag_product (M p q : Nat) (f g : Nat→Rat) (hM : p+q≤M)
    (hf : ∀ u, p<u → f u=0) (hg : ∀ v, q<v → g v=0) :
    RS (M+1) (fun s=>RS (s+1) (fun u=>f u*g (s-u)))=RS (p+1) f*RS (q+1) g := by
  rw [RS_antidiag M (fun u v=>f u*g v)]
  have h : RS (M+1) (fun u=>RS (M+1-u) (fun v=>f u*g v))=RS (M+1) (fun u=>f u*RS (q+1) g) := by
    apply RS_congr
    intro u hu
    rw [RS_mul]
    by_cases he : u≤p
    · rw [RS_trunc (M+1-u) (q+1) g (by omega) (by intro j hj; exact hg j (by omega))]
    · rw [hf u (by omega)]; grind
  rw [h,RS_trunc (M+1) (p+1) _ (by omega) (by intro j hj; rw [hf j (by omega)]; grind)]
  have e : RS (p+1) (fun u=>f u*RS (q+1) g)=RS (q+1) g*RS (p+1) f := by
    rw [← RS_mul]
    apply RS_congr
    intro t ht
    exact Rat.mul_comm _ _
  rw [e,Rat.mul_comm]

-- Summation by parts on a symmetric interval.  The central weight appears once.
theorem I_weighted (i m : Nat) (w f : Nat→Rat)
    (hs : ∀ u, i≤u → u≤i+m → w (2*i+m-u)=w u) :
    I i m (fun u=>w u*f u)=w i*I i m f+RS (m/2) (fun t=>(w (i+t+1)-w (i+t))*I (i+t+1) (m-2*(t+1)) f) := by
  induction m using Nat.strongRecOn generalizing i with
  | ind m ih =>
    by_cases hm : m<2
    · have hcase : m=0 ∨ m=1 := by omega
      rcases hcase with rfl|rfl
      · simp [I,RS,Rat.zero_add,Rat.add_zero]
      · have h := hs i (by omega) (by omega)
        rw [show 2*i+1-i=i+1 by omega] at h
        simp [I,RS,Rat.zero_add,Rat.add_zero,h]
        grind
    · have e : m=(m-2)+2 := by omega
      have hw : w (i+m)=w i := by
        have h := hs i (by omega) (by omega)
        rwa [show 2*i+m-i=i+m by omega] at h
      have h := ih (m-2) (by omega) (i+1) (by
        intro u hu hv
        rw [show 2*(i+1)+(m-2)=2*i+m by omega]
        exact hs u (by omega) (by omega))
      have he1 : I i m (fun u=>w u*f u)=w i*f i+w (i+m)*f (i+m)+I (i+1) (m-2) (fun u=>w u*f u) := by
        have H := I_peel i (m-2) (fun u=>w u*f u)
        rw [← e,show i+(m-2)+2=i+m by omega] at H
        exact H
      have he2 : I i m f=f i+f (i+m)+I (i+1) (m-2) f := by
        have H := I_peel i (m-2) f
        rw [← e,show i+(m-2)+2=i+m by omega] at H
        exact H
      rw [he1,he2,hw,h,show m/2=(m-2)/2+1 by omega,RS_shift]
      have hh : RS ((m-2)/2) (fun t=>(w (i+1+t+1)-w (i+1+t))*I (i+1+t+1) (m-2-2*(t+1)) f)=RS ((m-2)/2) (fun t=>(w (i+(t+1)+1)-w (i+(t+1)))*I (i+(t+1)+1) (m-2*(t+1+1)) f) := by
        apply RS_congr
        intro t ht
        rw [show i+1+t=i+(t+1) by omega,show m-2-2*(t+1)=m-2*(t+1+1) by omega]
      rw [hh]
      simp only [Nat.add_zero,show 2*(0+1)=2 by decide]
      grind

theorem weighted_delta (a : Nat→Rat) (s : Nat) (f : Nat→Rat) (h : a 0=0) :
    RS (s+1) (fun u=>W a s u*f u)=RS (s/2) (fun t=>delta a s (t+1)*I (t+1) (s-2*(t+1)) f) := by
  have H := I_weighted 0 s (W a s) f (by intro u hu hv; simpa using W_symm a s u (by omega))
  unfold I at H
  simp only [Nat.zero_add,W_zero a s h,Rat.zero_mul,Rat.zero_add] at H
  unfold delta I
  simp only [show ∀ t : Nat, t+1-1=t by omega]
  exact H

-- Triangular exchange of the allocation sums.
theorem RS_prefix_swap (k : Nat) (c d : Nat→Rat) :
    RS k (fun t=>c t*RS (t+1) d)=RS k (fun q=>d q*RS (k-q) (fun j=>c (q+j))) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change RS k (fun t=>c t*RS (t+1) d)+c k*RS (k+1) d = RS k (fun q=>d q*RS (k+1-q) (fun j=>c (q+j)))+d k*RS (k+1-k) (fun j=>c (k+j))
    rw [ih]
    have he : RS k (fun q=>d q*RS (k+1-q) (fun j=>c (q+j)))=RS k (fun q=>d q*RS (k-q) (fun j=>c (q+j)))+RS k (fun q=>c k*d q) := by
      rw [← RS_add]
      apply RS_congr
      intro q hq
      rw [show k+1-q=(k-q)+1 by omega,RS,show q+(k-q)=k by omega]
      grind
    rw [he,RS_mul,show k+1-k=1 by omega]
    simp only [RS,Nat.add_zero,Rat.zero_add]
    grind

theorem lamLL_nonneg (n s i : Nat) (hi : 2*i≤s) : 0≤lam n s*LL n s i := by
  by_cases hs : s≤n+1
  · have h : lam n s=0 := by unfold lam; rw [ite_eq_left hs]
    rw [h,Rat.zero_mul]
    exact Rat.le_refl
  · exact Rat.mul_nonneg (lam_nonneg n s) (LL_nonneg n s i (by omega) hi)

def chargeL (n : Nat) (a : Nat→Rat) (s : Nat) : Rat := RS (s/2) (fun t=>lam n s*LL n s (t+1)*delta a s (t+1))
def chargeG (n : Nat) (a : Nat→Rat) (s : Nat) : Rat := RS (s/2) (fun t=>lam n (s+1)*G n s (t+1)*delta a s (t+1))

theorem charge_step (n : Nat) (a : Nat→Rat) (d : Nat) (h : Cone a d) (s : Nat) (hs : 1≤s) : chargeG n a (s-1)≤chargeL n a s := by
  by_cases hs' : s<2
  · have e : s=1 := by omega
    subst s
    exact Rat.le_refl
  let k := s/2-1
  let c : Nat→Rat := fun t=>2*wt (t+1) (s-1-(t+1))*lam n s*LL n s (t+2)
  let D : Nat→Rat := fun t=>delta a (s-1) (t+1)
  have he : s/2=k+1 := by unfold k; omega
  have hL : RS k (fun t=>c t*RS (t+1) D)≤chargeL n a s := by
    unfold chargeL
    rw [he,RS_shift]
    have h0 := Rat.mul_nonneg (lamLL_nonneg n s 1 (by omega)) (delta_nonneg a d h s 1 (by omega) (by omega))
    have H : RS k (fun t=>c t*RS (t+1) D)≤RS k (fun t=>lam n s*LL n s (t+1+1)*delta a s (t+1+1)) := by
      apply RS_le
      intro t ht
      have hd : 2*wt (t+1) (s-1-(t+1))*W a (s-1) (t+1)≤delta a s (t+2) := by
        have H := delta_bound a d h s (t+2) (by omega) (by unfold k at ht; omega)
        rwa [show t+2-1=t+1 by omega,show s-(t+2)=s-1-(t+1) by omega] at H
      have H := Rat.mul_le_mul_of_nonneg_left hd (lamLL_nonneg n s (t+2) (by unfold k at ht; omega))
      have hW := W_telescope a (s-1) (t+1) h.2.1
      rw [hW] at H
      unfold c D
      rw [show t+1+1=t+2 by omega]
      have ee : lam n s*LL n s (t+2)*(2*wt (t+1) (s-1-(t+1))*RS (t+1) (fun t=>delta a (s-1) (t+1))) = (2*wt (t+1) (s-1-(t+1))*lam n s*LL n s (t+2))*RS (t+1) (fun t=>delta a (s-1) (t+1)) := by grind
      rwa [ee] at H
    simp only [Nat.zero_add]
    grind
  have hG : chargeG n a (s-1)=RS k (fun q=>D q*RS (k-q) (fun j=>c (q+j))) := by
    unfold chargeG
    rw [show s-1+1=s by omega]
    have hk : k≤(s-1)/2 := by unfold k; omega
    rw [RS_trunc ((s-1)/2) k _ hk (by
      intro q hq
      have he : (s-1-2*(q+1)+1)/2=0 := by unfold k at hq; omega
      unfold G
      rw [he,RS]
      grind)]
    apply RS_congr
    intro q hq
    unfold G D c
    have e : (s-1-2*(q+1)+1)/2=k-q := by unfold k at hq ⊢; omega
    rw [e]
    have h1 : RS (k-q) (fun j=>2*wt (q+j+1) (s-1-(q+j+1))*lam n s*LL n s (q+j+2))=lam n s*RS (k-q) (fun t=>2*wt (q+1+t) (s-1-(q+1+t))*LL n (s-1+1) (q+1+t+1)) := by
      rw [← RS_mul]
      apply RS_congr
      intro t ht
      rw [show q+1+t=q+t+1 by omega,show q+t+1+1=q+t+2 by omega,show s-1+1=s by omega]
      grind
    rw [h1]
    grind
  rw [hG,← RS_prefix_swap]
  exact hL

theorem LL_high_zero (n s i : Nat) (hs : 2*n+2<s) (hi : 2*i≤s) : LL n s i=0 := by
  unfold LL I
  rw [RS_congr _ _ (fun _=>0)]
  · exact RS_zero _
  · intro t ht
    unfold EuclidAllocation72.LT
    have h1 : kr (i+t) ((n:Int)+1)*kr (s-(i+t)) ((n:Int)+1)=0 := by
      by_cases h : i+t≤n+1
      · rw [kr_zero (s-(i+t)) ((n:Int)+1) (Or.inl (by omega))]; grind
      · rw [kr_zero (i+t) ((n:Int)+1) (Or.inl (by omega))]; grind
    have h2 : kr (i+t) (n:Int)*kr (s-(i+t)) ((n:Int)+2)=0 := by
      by_cases h : i+t≤n
      · rw [kr_zero (s-(i+t)) ((n:Int)+2) (Or.inl (by omega))]; grind
      · rw [kr_zero (i+t) (n:Int) (Or.inl (by omega))]; grind
    rw [h1,h2]
    grind

theorem chargeG_high (n : Nat) (a : Nat→Rat) (s : Nat) (hs : 2*n+2≤s) : chargeG n a s=0 := by
  unfold chargeG
  rw [RS_congr _ _ (fun _=>0)]
  · exact RS_zero _
  · intro t ht
    have hG : G n s (t+1)=0 := by
      unfold G
      rw [RS_congr _ _ (fun _=>0)]
      · exact RS_zero _
      · intro j hj
        rw [LL_high_zero n (s+1) (t+1+j+1) (by omega) (by omega)]
        grind
    rw [hG]
    grind

theorem charges_global (n : Nat) (a : Nat→Rat) (d M : Nat) (h : Cone a d) (hM : 2*n+2≤M) :
    RS (M+1) (chargeG n a)≤RS (M+1) (chargeL n a) := by
  rw [RS,chargeG_high n a M hM,Rat.add_zero,RS_shift]
  have h0 : chargeL n a 0=0 := rfl
  rw [h0,Rat.zero_add]
  apply RS_le
  intro t ht
  have H := charge_step n a d h (t+1) (by omega)
  rwa [show t+1-1=t by omega] at H

theorem LL_low_zero (n s i : Nat) (hs : s<n+1) (hi : 2*i≤s) : LL n s i=0 := by
  rw [LL_eq n s i hi,L_above _ _ _ (by omega)]
  rfl

theorem R_low_zero (n s i : Nat) (hs : s<n+1) (hi : 2*i≤s) : R n s i=0 := by
  unfold R I
  rw [RS_congr _ _ (fun _=>0)]
  · exact RS_zero _
  · intro t ht
    apply P_zero_of_range
    omega

theorem allocation_all (n s i : Nat) (hn : 2≤n) (hi : 1≤i) (hi' : 2*i≤s) : 0≤alloc n s i := by
  by_cases hs : n+1≤s
  · exact allocation_nonneg n s i hn hs hi hi'
  · unfold alloc
    rw [LL_low_zero n s i (by omega) hi',R_low_zero n s i (by omega) hi']
    have hL : lam n (s+1)=0 := by unfold lam; rw [ite_eq_left (by omega)]
    rw [hL]
    grind

-- Exact polynomial product identity, valid on the finite-support kernel without a cutoff in t.
theorem b_product (a : Nat→Rat) (p q M : Nat) (hM : p+q≤M) :
    substF a p*substF a q=RS (M+1) (fun s=>RS (s+1) (fun u=>W a s u*(kr u (p:Int)*kr (s-u) (q:Int)))) := by
  have H := RS_diag_product M p q (fun u=>a u*kr u (p:Int)) (fun v=>a v*kr v (q:Int)) hM (by
    intro u hu; rw [kr_zero u (p:Int) (Or.inl (by omega))]; grind) (by
    intro v hv; rw [kr_zero v (q:Int) (Or.inl (by omega))]; grind)
  unfold substF
  rw [← H]
  apply RS_congr
  intro s hs
  apply RS_congr
  intro u hu
  unfold W
  grind

def Ds (n : Nat) (a : Nat→Rat) (s : Nat) : Rat := RS (s/2) (fun t=>LL n s (t+1)*delta a s (t+1))
def Rs (n : Nat) (a : Nat→Rat) (s : Nat) : Rat := RS (s/2) (fun t=>R n s (t+1)*delta a s (t+1))
def baseS (n : Nat) (a : Nat→Rat) (s : Nat) : Rat := RS (s/2) (fun t=>((1-lam n s)*LL n s (t+1)-coneC n*R n s (t+1))*delta a s (t+1))
def allocS (n : Nat) (a : Nat→Rat) (s : Nat) : Rat := RS (s/2) (fun t=>alloc n s (t+1)*delta a s (t+1))

theorem D_expand (n : Nat) (a : Nat→Rat) (h : a 0=0) (M : Nat) (hM : 2*n+2≤M) :
    substF a (n+1)^2-substF a n*substF a (n+2)=RS (M+1) (Ds n a) := by
  have e : substF a (n+1)^2=substF a (n+1)*substF a (n+1) := by grind
  rw [e,b_product a (n+1) (n+1) M (by omega),b_product a n (n+2) M (by omega),← RS_sub]
  apply RS_congr
  intro s hs
  rw [← RS_sub]
  have H : RS (s+1) (fun t=>W a s t*(kr t ((n+1:Nat):Int)*kr (s-t) ((n+1:Nat):Int))-W a s t*(kr t (n:Int)*kr (s-t) ((n+2:Nat):Int)))=RS (s+1) (fun t=>W a s t*EuclidAllocation72.LT n s t) := by
    apply RS_congr
    intro t ht
    unfold EuclidAllocation72.LT
    simp only [show ((n+1:Nat):Int)=(n:Int)+1 by omega,show ((n+2:Nat):Int)=(n:Int)+2 by omega]
    grind
  rw [H,weighted_delta a s (EuclidAllocation72.LT n s) h]
  unfold Ds LL
  apply RS_congr
  intro t ht
  exact Rat.mul_comm _ _

theorem R_expand (n : Nat) (a : Nat→Rat) (h : a 0=0) (M : Nat) (hM : 2*n+2≤M) :
    substF a n*substF a (n+1)=RS (M+1) (Rs n a) := by
  rw [b_product a n (n+1) M (by omega)]
  apply RS_congr
  intro s hs
  have e : RS (s+1) (fun u=>W a s u*(kr u (n:Int)*kr (s-u) ((n+1:Nat):Int)))=RS (s+1) (fun u=>W a s u*P n s u) := by
    apply RS_congr
    intro u hu
    unfold P
    simp only [show ((n+1:Nat):Int)=(n:Int)+1 by omega,show ((n+2:Nat):Int)=(n:Int)+2 by omega]
  rw [e,weighted_delta a s (P n s) h]
  unfold Rs R
  apply RS_congr
  intro t ht
  exact Rat.mul_comm _ _

theorem split_D_R (n : Nat) (a : Nat→Rat) (s : Nat) : Ds n a s-coneC n*Rs n a s=baseS n a s+chargeL n a s := by
  unfold Ds Rs baseS chargeL
  rw [← RS_mul,← RS_sub,← RS_add]
  apply RS_congr
  intro t ht
  grind

theorem split_alloc (n : Nat) (a : Nat→Rat) (s : Nat) : allocS n a s=baseS n a s+chargeG n a s := by
  unfold allocS baseS chargeG
  rw [← RS_add]
  apply RS_congr
  intro t ht
  unfold alloc
  grind

theorem allocS_nonneg (n : Nat) (a : Nat→Rat) (d s : Nat) (hn : 2≤n) (h : Cone a d) : 0≤allocS n a s := by
  unfold allocS
  apply RS_nonneg
  intro t ht
  exact Rat.mul_nonneg (allocation_all n s (t+1) hn (by omega) (by omega)) (delta_nonneg a d h s (t+1) (by omega) (by omega))

theorem cross_after_subst (n : Nat) (a : Nat→Rat) (d : Nat) (hn : 2≤n) (h : Cone a d) :
    coneC n*(substF a n*substF a (n+1))≤substF a (n+1)^2-substF a n*substF a (n+2) := by
  let M := 2*n+2
  have hD := D_expand n a h.2.1 M (by unfold M; omega)
  have hR := R_expand n a h.2.1 M (by unfold M; omega)
  rw [hD,hR]
  have hcharge := charges_global n a d M h (by unfold M; omega)
  have hpos : 0≤RS (M+1) (allocS n a) := RS_nonneg _ _ (by intro s hs; exact allocS_nonneg n a d s hn h)
  have h1 : RS (M+1) (allocS n a)=RS (M+1) (baseS n a)+RS (M+1) (chargeG n a) := by
    rw [← RS_add]
    apply RS_congr
    intro s hs
    exact split_alloc n a s
  have h2 : RS (M+1) (Ds n a)-coneC n*RS (M+1) (Rs n a)=RS (M+1) (baseS n a)+RS (M+1) (chargeL n a) := by
    rw [← RS_mul,← RS_sub,← RS_add]
    apply RS_congr
    intro s hs
    exact split_D_R n a s
  grind

theorem ratio_cross (a b c C : Rat) (ha : 0<a) (hb : 0<b) : C≤b/a-c/b ↔ C*(a*b)≤b^2-a*c := by
  have h1 := Rat.mul_inv_cancel a (Rat.ne_of_gt ha)
  have h2 := Rat.mul_inv_cancel b (Rat.ne_of_gt hb)
  have he : (b/a-c/b)*(a*b)=b^2-a*c := by grind
  constructor
  · intro h
    have H := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (Rat.mul_pos ha hb))
    rwa [he] at H
  · intro h
    apply Rat.le_of_mul_le_mul_right (c:=a*b) _ (Rat.mul_pos ha hb)
    rwa [he]

theorem subst_first (a : Nat→Rat) (h : a 0=0) :
    substF a 1=a 1 ∧ substF a 2=a 1+a 2 ∧ substF a 3=2*a 2+a 3 := by
  have h11 : kr 1 1=1 := by decide +kernel
  have h12 : kr 1 2=1 := by decide +kernel
  have h22 : kr 2 2=1 := by decide +kernel
  have h13 : kr 1 3=0 := by decide +kernel
  have h23 : kr 2 3=2 := by decide +kernel
  have h33 : kr 3 3=1 := by decide +kernel
  unfold substF
  simp only [RS,h,h11,h12,h22,h13,h23,h33]
  constructor
  · grind
  · constructor <;> grind

theorem cross_first (a : Nat→Rat) (d : Nat) (h : Cone a d) :
    coneC 1*(substF a 1*substF a 2)≤substF a 2^2-substF a 1*substF a 3 := by
  obtain ⟨hb1,hb2,hb3⟩ := subst_first a h.2.1
  have hc : coneC 1=1 := by decide +kernel
  rw [hc,hb1,hb2,hb3]
  by_cases hd : d=1
  · have h2 := h.2.2.2.1 2 (by omega)
    have h3 := h.2.2.2.1 3 (by omega)
    rw [h2,h3]
    grind
  · have hd1 := h.1
    have hp := h.2.2.1 1 (by omega) (by omega)
    have hq := h.2.2.1 2 (by omega) (by omega)
    have H := h.2.2.2.2 1 (by omega) (by omega)
    rw [hc] at H
    have hh := (ratio_cross (a 1) (a 2) (a 3) 1 hp hq).mp H
    grind

-- The full invariant preservation theorem, not a finite numerical check.
theorem preserve (a : Nat→Rat) (d : Nat) (h : Cone a d) : Cone (substF a) (2*d) := by
  refine ⟨by have := h.1; omega,subst_const a h.2.1,?_,?_,?_⟩
  · intro j hj hj'
    exact subst_positive a d j h hj hj'
  · intro j hj
    exact subst_zero a d j h hj
  · intro j hj hj'
    have hp := subst_positive a d j h hj (by omega)
    have hq := subst_positive a d (j+1) h (by omega) (by omega)
    apply (ratio_cross _ _ _ _ hp hq).mpr
    by_cases he : j=1
    · subst j
      exact cross_first a d h
    · exact cross_after_subst j a d (by omega) h

def initF (r : Nat) : Rat := if r=1 then 1 else 0
def iterF : Nat→Nat→Rat
  | 0 => initF
  | t+1 => substF (iterF t)

theorem init_cone : Cone initF 1 := by
  refine ⟨by omega,by decide +kernel,?_,?_,?_⟩
  · intro j hj hj'
    have he : j=1 := by omega
    subst j
    decide +kernel
  · intro j hj
    unfold initF
    rw [ite_eq_right (by omega)]
  · intro j hj hj'; omega

theorem iter_cone (t : Nat) : Cone (iterF t) (2^t) := by
  induction t with
  | zero => exact init_cone
  | succ t ih =>
    have H := preserve (iterF t) (2^t) ih
    rw [Nat.pow_succ,Nat.mul_comm]
    exact H

-- Quantitative all-index log-concavity of every substitution iterate.
theorem iter_strict_LC (t j : Nat) (hj : 1≤j) (hj' : j<2^t) :
    iterF t j*iterF t (j+2)<(iterF t (j+1))^2 := by
  have h := iter_cone t
  have hp := h.2.2.1 j hj (by omega)
  have hq := h.2.2.1 (j+1) (by omega) (by omega)
  have H := (ratio_cross _ _ _ _ hp hq).mp (h.2.2.2.2 j hj hj')
  have hc : 0<coneC j := by
    unfold coneC
    rw [Rat.div_def]
    exact Rat.mul_pos (by decide +kernel) (Rat.inv_pos.mpr (Rat.mul_pos (npos j hj) (np1pos j)))
  have HH := Rat.mul_pos hc (Rat.mul_pos hp hq)
  grind

#print axioms preserve
#print axioms iter_cone
#print axioms iter_strict_LC
#print axioms charge_step
#print axioms charges_global
#print axioms D_expand
#print axioms R_expand
#print axioms cross_after_subst
#print axioms ratio_span
#print axioms delta_bound
#print axioms RS_diag_product
#print axioms weighted_delta
end EuclidPreserve72
