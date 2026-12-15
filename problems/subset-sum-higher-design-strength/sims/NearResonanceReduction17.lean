import NearResonance17
set_option maxHeartbeats 1500000
set_option maxRecDepth 10000
namespace Near17

-- The Bezout hypotheses state exactly the two inherited coprimalities.
theorem cancel_dvd (q a b u v : Int) (hu : u*a+v*q=1) (h : q ∣ a*b) : q ∣ b := by
  rcases h with ⟨w, hw⟩
  refine ⟨u*w+v*b, ?_⟩
  calc
    b = (u*a+v*q)*b := by rw [hu]; simp
    _ = q*(u*w+v*b) := by grind

theorem dvd_small (q x : Int) (hq : 0<q) (hl : -q<x) (hh : x<q) (h : q ∣ x) : x=0 := by
  rcases h with ⟨w,hw⟩
  by_cases hp : 0<w
  · have h1 := Int.mul_le_mul_of_nonneg_left (show 1<=w by omega) (show 0<=q by omega)
    omega
  by_cases hn : w<0
  · have h1 := Int.mul_le_mul_of_nonneg_left (show w<= -1 by omega) (show 0<=q by omega)
    omega
  have hw0 : w=0 := by omega
  simp [hw,hw0]

theorem prod_bounds (a b x y : Int) (ha : 0<a) (hb : 0<b)
    (hx : -a<x ∧ x<a) (hy : -b<y ∧ y<b) : -(a*b)<x*y ∧ x*y<a*b := by
  have hpos : 0<a*b := Int.mul_pos ha hb
  by_cases h1 : 0<=x
  · by_cases h2 : 0<=y
    · have h3 := Int.mul_nonneg h1 h2
      have h4 := Int.mul_lt_mul_of_pos_right hx.2 hb
      have h5 := Int.mul_le_mul_of_nonneg_left (show y<=b by omega) h1
      omega
    · have h3 := Int.mul_nonneg h1 (show 0<= -y by omega)
      have h4 := Int.mul_lt_mul_of_pos_right hx.2 hb
      have h5 := Int.mul_le_mul_of_nonneg_left (show -y<=b by omega) h1
      have h6 : x*(-y)= -(x*y) := by grind
      omega
  · by_cases h2 : 0<=y
    · have h3 := Int.mul_nonneg (show 0<= -x by omega) h2
      have h4 := Int.mul_lt_mul_of_pos_right (show -x<a by omega) hb
      have h5 := Int.mul_le_mul_of_nonneg_left (show y<=b by omega) (show 0<= -x by omega)
      have h6 : (-x)*y= -(x*y) := by grind
      omega
    · have h3 := Int.mul_nonneg (show 0<= -x by omega) (show 0<= -y by omega)
      have h4 := Int.mul_lt_mul_of_pos_right (show -x<a by omega) hb
      have h5 := Int.mul_le_mul_of_nonneg_left (show -y<=b by omega) (show 0<= -x by omega)
      have h6 : (-x)*(-y)=x*y := by grind
      omega

-- Fully integer negative-resonance reduction, sharpened using eta>0 and k<3Q.
theorem negative_reconstruct (q r D eta : Int)
    (hq : 8001*r*r<=q) (hr : 1<=r) (hD : 128*q<=D) (he : 1<=eta)
    (hgap : eta*(r*D+eta)<221*(q*q))
    (hres : (2*D*q+eta) ∣ (2*q-r)*(4*q-r)*(eta+2*q))
    (hunit : ∃ a b : Int, a*eta+b*q=1)
    (hunitr : ∃ a b : Int, a*r+b*q=1)
    (hcong : q ∣ eta*eta-D*D*r*r) :
    D*r*r=(4*q-3*r)*eta+(2*q-r)*(4*q-r) ∧ (r=2*eta ∨ r=4*eta) := by
  have hr2 := Int.mul_le_mul_of_nonneg_left hr (show 0<=r by omega)
  simp only [Int.mul_one] at hr2
  have hq' : 8001*(r*r)<=q := by simpa [Int.mul_assoc] using hq
  have hqpos : 0<q := by omega
  have hqr : 8001*r<=q := by omega
  have hq2 := Int.mul_pos hqpos hqpos
  have hDpos : 0<D := by omega
  have hRD := Int.mul_le_mul_of_nonneg_right hr (show 0<=D by omega)
  simp only [Int.one_mul] at hRD
  have h1 := Int.mul_le_mul_of_nonneg_left (show D<=r*D+eta by omega) (show 0<=eta by omega)
  have he2q : eta<2*q := by
    by_cases hn : eta<2*q
    · exact hn
    have hl := Int.mul_le_mul_of_nonneg_right (show 2*q<=eta by omega) (show 0<=D by omega)
    have hl2 := Int.mul_le_mul_of_nonneg_left hD (show 0<=2*q by omega)
    have hpol : 2*q*(128*q)=256*(q*q) := by grind
    have hpol2 : D*eta=eta*D := Int.mul_comm ..
    omega
  let U := (2*q-r)*(4*q-r)
  have hU1 : 7*(q*q) < U := by
    have h := Int.mul_lt_mul_of_pos_left (show 6*r<q by omega) hqpos
    have hpol0 : q*(6*r)=6*(q*r) := by grind
    have hrp := Int.mul_pos (show 0<r by omega) (show 0<r by omega)
    dsimp [U]
    have hpoly : (2*q-r)*(4*q-r)=8*(q*q)-6*(q*r)+r*r := by grind
    omega
  have hU2 : U<8*(q*q) := by
    have h := Int.mul_lt_mul_of_pos_right (show r<6*q by omega) (show 0<r by omega)
    have hpol0 : (6*q)*r=6*(q*r) := by grind
    dsimp [U]
    have hpoly : (2*q-r)*(4*q-r)=8*(q*q)-6*(q*r)+r*r := by grind
    omega
  rcases hres with ⟨F,hF⟩
  change U*(eta+2*q)=(2*D*q+eta)*F at hF
  have hdpos : 0<2*D*q+eta := by
    have hh := Int.mul_pos (show 0<2*D by omega) hqpos
    omega
  have hFpos : 0<F := by
    have hp := Int.mul_pos (show 0<U by omega) (show 0<eta+2*q by omega)
    by_cases hn : 0<F
    · exact hn
    have hh := Int.mul_nonneg (show 0<=2*D*q+eta by omega) (show 0<= -F by omega)
    have hpoly : (2*D*q+eta)*(-F)= -((2*D*q+eta)*F) := by grind
    omega
  have hFlt : F<q := by
    by_cases hn : F<q
    · exact hn
    have ha := Int.mul_le_mul_of_nonneg_left (show q<=F by omega) (show 0<=2*D*q+eta by omega)
    have hb := Int.mul_le_mul_of_nonneg_right hD (show 0<=2*q by omega)
    have hc : 256*(q*q)<=2*D*q+eta := by
      have hp : (128*q)*(2*q)=256*(q*q) := by grind
      have hp2 : D*(2*q)=2*D*q := by grind
      omega
    have hd := Int.mul_le_mul_of_nonneg_right hc (show 0<=q by omega)
    have he := Int.mul_lt_mul_of_pos_right hU2 (show 0<eta+2*q by omega)
    have hf := Int.mul_lt_mul_of_pos_left (show eta+2*q<4*q by omega) (show 0<8*(q*q) by omega)
    have hp : 8*(q*q)*(4*q)=32*(q*q*q) := by grind
    have hp2 : (256*(q*q))*q=256*(q*q*q) := by grind
    have hqqq := Int.mul_pos hq2 hqpos
    omega
  rcases hunit with ⟨a,b,hab⟩
  rcases hunitr with ⟨u,v,huv⟩
  have hresid : q ∣ eta*(F-r*r) := by
    refine ⟨(8*q-6*r)*eta+2*U-2*D*F,?_⟩
    dsimp [U] at *
    grind
  have hdiv := cancel_dvd q eta (F-r*r) a b hab hresid
  have hsmall : F-r*r=0 := dvd_small q _ hqpos (by omega) (by omega) hdiv
  have hFeq : F=r*r := by omega
  have hrec : D*r*r=(4*q-3*r)*eta+U := by
    have hh : 2*q*(D*r*r-((4*q-3*r)*eta+U))=0 := by
      rw [hFeq] at hF
      dsimp [U] at *
      grind
    have hh' := (Int.mul_eq_zero.mp hh).resolve_left (show 2*q≠0 by omega)
    omega
  have hDr : 7*(q*q)<D*r*r := by
    have h := Int.mul_pos (show 0<4*q-3*r by omega) (show 0<eta by omega)
    omega
  have helt : eta<32*r := by
    by_cases hn : eta<32*r
    · exact hn
    have ha := Int.mul_lt_mul_of_pos_right hDr (show 0<eta by omega)
    have hb := Int.mul_le_mul_of_nonneg_left (show 32*r<=eta by omega) (show 0<=7*(q*q) by omega)
    have hc := Int.mul_lt_mul_of_pos_right hgap (show 0<r by omega)
    have hdd := Int.mul_nonneg (Int.mul_nonneg (show 0<=eta by omega) (show 0<=eta by omega)) (show 0<=r by omega)
    have hp : 7*(q*q)*(32*r)=224*(q*q*r) := by grind
    have hp4 : (221*(q*q))*r=221*(q*q*r) := by grind
    have hp2 : D*r*r*eta=eta*r*D*r := by grind
    have hp3 : eta*(r*D+eta)*r=eta*r*D*r+eta*eta*r := by grind
    have hqqr := Int.mul_pos hq2 (show 0<r by omega)
    omega
  have hdiv2 : q ∣ r*(D*r+3*eta-r) := by
    refine ⟨4*eta+8*q-6*r,?_⟩
    dsimp [U] at hrec
    grind
  have hdiv3 := cancel_dvd q r (D*r+3*eta-r) u v huv hdiv2
  rcases hdiv3 with ⟨w,hw⟩
  rcases hcong with ⟨z,hz⟩
  have hdiv4 : q ∣ (2*eta-r)*(4*eta-r) := by
    refine ⟨-w*(D*r+r-3*eta)-z,?_⟩
    calc
      (2*eta-r)*(4*eta-r) = -(D*r+3*eta-r)*(D*r+r-3*eta)-(eta*eta-D*D*r*r) := by grind
      _ = q*(-w*(D*r+r-3*eta)-z) := by rw [hw,hz]; grind
  have ha : 0<63*r := by omega
  have hb : 0<127*r := by omega
  have hprod := prod_bounds (63*r) (127*r) (2*eta-r) (4*eta-r) ha hb (by omega) (by omega)
  have hp : (63*r)*(127*r)=8001*r*r := by grind
  have hzero := dvd_small q _ hqpos (by omega) (by omega) hdiv4
  have hh := Int.mul_eq_zero.mp hzero
  exact ⟨hrec, by omega⟩

theorem sq_cancel (e q n : Int) (hu : ∃ a b : Int, a*e+b*q=1)
    (hd : e ∣ n*q*q) : e ∣ n := by
  rcases hu with ⟨a,b,hab⟩
  have h : b*b*(q*q)+(a*a*e+2*a*b*q)*e=1 := by
    calc
      _ = (a*e+b*q)*(a*e+b*q) := by grind
      _ = 1 := by rw [hab]; decide
  have hd' : e ∣ (q*q)*n := by
    simpa [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm] using hd
  exact cancel_dvd e (q*q) n (b*b) (a*a*e+2*a*b*q) h hd'

theorem ratio_cancel (U e d c t C T : Int) (hU : U≠0)
    (h : t*e*d=c*U) (hh : T*e*d=C*U) : c*T=t*C := by
  have hzero : U*(c*T-t*C)=0 := by
    calc
      _ = T*(c*U)-t*(C*U) := by grind
      _ = 0 := by rw [← h, ← hh]; grind
  have hz := (Int.mul_eq_zero.mp hzero).resolve_left hU
  omega

theorem case2rec (q D eta : Int)
    (h : D*(2*eta)*(2*eta)=(4*q-3*(2*eta))*eta+(2*q-2*eta)*(4*q-2*eta)) :
    (2*D+1)*eta*eta=4*q*(q-eta) := by grind

theorem case2div (q D eta : Int)
    (h : (2*D+1)*eta*eta=4*q*(q-eta)) : eta ∣ 4*q*q := by
  refine ⟨(2*D+1)*eta+4*q,?_⟩
  grind

theorem case4div (q D eta : Int)
    (h : 4*D*eta*eta=2*q*q-5*q*eta+eta*eta) : eta ∣ 2*q*q := by
  refine ⟨4*D*eta+5*q-eta,?_⟩
  grind

theorem case0ratio (q D : Int) (h : 2*D=q*q-2*q-1) :
    4*2*(2*D*q+2)=(q+1)*((2*q-4)*(4*q-4)) := by grind

theorem case1ratio (q D : Int) (h : 4*D=2*q*q-5*q+1) :
    16*1*(2*D*q+1)=(2*q+1)*((2*q-4)*(4*q-4)) := by grind

theorem case2ratio (q D : Int) (h : 8*D=q*q-5*q+2) :
    16*2*(2*D*q+2)=(q+1)*((2*q-8)*(4*q-8)) := by grind

theorem noNegativeNear (q r D eta c t p j : Int)
    (hq : 8001*r*r<=q) (hr : 1<=r) (hD : 128*q<=D) (he : 1<=eta)
    (hodd : ∃ l : Int, q=2*l+1) (hj : 1<=j) (ht : t≠0)
    (hgap : eta*(r*D+eta)<221*(q*q))
    (hres : (2*D*q+eta) ∣ (2*q-r)*(4*q-r)*(eta+2*q))
    (hunit : ∃ a b : Int, a*eta+b*q=1)
    (hunitr : ∃ a b : Int, a*r+b*q=1)
    (hcong : q ∣ eta*eta-D*D*r*r)
    (hct : t*eta*(2*D*q+eta)=c*(2*q-r)*(4*q-r))
    (hd : c*(D*D*j)*(p-D*D*j)=D*D*t*(p-1))
    (hi : rawInverse q j D c t eta (-r) p = 0) : False := by
  have hres' := negative_reconstruct q r D eta hq hr hD he hgap hres hunit hunitr hcong
  rcases hres' with ⟨hrec, hcases⟩
  have hr2 := Int.mul_le_mul_of_nonneg_left hr (show 0<=r by omega)
  simp only [Int.mul_one] at hr2
  have hq' : 8001*(r*r)<=q := by simpa [Int.mul_assoc] using hq
  have hq8 : 8<=q := by omega
  have hD0 : D≠0 := by omega
  have hU : (2*q-r)*(4*q-r) ≠ 0 := Int.ne_of_gt (Int.mul_pos (by omega) (by omega))
  rcases hcases with h2 | h4
  · rw [h2] at hrec
    have hcase := case2rec q D eta hrec
    have hdiv := case2div q D eta hcase
    have he4 := sq_cancel eta q 4 hunit hdiv
    have he4' := Int.le_of_dvd (by decide : 0<(4:Int)) he4
    have hh : eta=1 ∨ eta=2 ∨ eta=3 ∨ eta=4 := by omega
    rcases hh with h | h | h | h
    · rw [h] at hcase
      have hh : 2*D+1=4*(q*q-q) := by grind
      omega
    · have ha : 2*D=q*q-2*q-1 := by rw [h] at hcase; grind
      have hr4 : r=4 := by omega
      have hs : 4*eta*(2*D*q+eta)=(q+1)*((2*q-r)*(4*q-r)) := by rw [h,hr4]; exact case0ratio q D ha
      have hratio := ratio_cancel ((2*q-r)*(4*q-r)) eta (2*D*q+eta) c t (q+1) 4 hU (by simpa [Int.mul_assoc] using hct) (by simpa [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm] using hs)
      rw [h,hr4] at hi
      exact noCase0 q j D c t p hq8 hj hD0 ht ha hratio hd hi
    · rw [h] at he4
      omega
    · rw [h] at hcase
      obtain ⟨l,hl⟩ := hodd
      rw [hl] at hcase
      have hh : 4*(2*D+1)=4*(l*l-l)-3 := by grind
      omega
  · rw [h4] at hrec
    have hcase : 4*D*eta*eta=2*q*q-5*q*eta+eta*eta := by grind
    have hdiv := case4div q D eta hcase
    have he2 := sq_cancel eta q 2 hunit hdiv
    have he2' := Int.le_of_dvd (by decide : 0<(2:Int)) he2
    have hh : eta=1 ∨ eta=2 := by omega
    rcases hh with h | h
    · have ha : 4*D=2*q*q-5*q+1 := by rw [h] at hcase; grind
      have hr4 : r=4 := by omega
      have hs : 16*eta*(2*D*q+eta)=(2*q+1)*((2*q-r)*(4*q-r)) := by rw [h,hr4]; exact case1ratio q D ha
      have hratio := ratio_cancel ((2*q-r)*(4*q-r)) eta (2*D*q+eta) c t (2*q+1) 16 hU (by simpa [Int.mul_assoc] using hct) (by simpa [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm] using hs)
      rw [h,hr4] at hi
      exact noCase1 q j D c t p hq8 hj hD0 ht ha hratio hd hi
    · have ha : 8*D=q*q-5*q+2 := by rw [h] at hcase; grind
      have hr8 : r=8 := by omega
      have hs : 16*eta*(2*D*q+eta)=(q+1)*((2*q-r)*(4*q-r)) := by rw [h,hr8]; exact case2ratio q D ha
      have hratio := ratio_cancel ((2*q-r)*(4*q-r)) eta (2*D*q+eta) c t (q+1) 16 hU (by simpa [Int.mul_assoc] using hct) (by simpa [Int.mul_comm,Int.mul_assoc,Int.mul_left_comm] using hs)
      rw [h,hr8] at hi
      exact noCase2 q j D c t p hq8 hj hD0 ht ha hratio hd hi

theorem baselineLowerIdentity (E p D:Int) :
  (E*E+4*E-8)*D*((E+1)*(p-2)*(p-2)-4*(E-1)*(p-1))
  -6*D*E*E*(p-2)*(p-2*E)-E*E*(E-1)*(D*p*(p+2)-4)
  = -(4*E+8)*D*p*p+(2*E*E-18*E+64)*D*E*p+(-16*E*E+32*E-64)*D*E+4*(E-1)*E*E := by grind

#print axioms negative_reconstruct
#print axioms noNegativeNear
#print axioms baselineLowerIdentity
end Near17
