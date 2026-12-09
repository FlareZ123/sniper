import RepeatedPair15
import RepeatMinimumBase15
namespace RepeatMinimum15
set_option maxHeartbeats 500000
-- Existence of an integer gauge parameter, without an unproved divisibility step.
theorem gauge (d e X Y:Int) (hc:d.gcd e=1) (hm:d*X+e*Y=0) :
    ∃ k:Int, X=e*k ∧ Y= -d*k := by
  by_cases he : e=0
  · subst e
    rw [Int.gcd_zero_right] at hc
    rcases Int.natAbs_eq_iff.mp hc with hd|hd
    · refine ⟨-Y,?_,?_⟩ <;> grind
    · refine ⟨Y,?_,?_⟩ <;> grind
  · have hdvd : e ∣ d*X := ⟨-Y,by grind⟩
    have hg : e.gcd d=1 := by rw [Int.gcd_comm]; exact hc
    have hX : e ∣ X := by
      have H := (Int.dvd_gcd_mul_iff_dvd_mul (k:=e) (n:=d) (m:=X)).mpr hdvd
      simpa [hg] using H
    obtain ⟨k,hk⟩ := hX
    refine ⟨k,hk,?_⟩
    apply Int.eq_of_mul_eq_mul_left he
    grind

theorem cube_mod_two (x:Int) : x^3%2=x%2 := by
  have h : x%2=0 ∨ x%2=1 := by omega
  have hx : x^3=(x*x)*x := by grind
  rw [hx,Int.mul_emod,Int.mul_emod x x 2]
  rcases h with h|h <;> rw [h] <;> decide

def FixedRep (N:Int) : Prop := ∃ P Q R S T U:Int, ∀ x:Int,
    (x+P)^3+(-x+Q)^3+(3*x+R)^3+(-3*x+S)^3+(3*x+T)^3+(-3*x+U)^3=N

theorem no_small (N:Int) (h0:0<N) (h50:N<50) (hex:N%9=4 ∨ N%9=5) : ¬FixedRep N := by
  intro H
  obtain ⟨P,Q,R,S,T,U,H⟩ := H
  have H0 := H 0
  have H1 := H 1
  have Hm1 := H (-1)
  have hN : P^3+Q^3+R^3+S^3+T^3+U^3=N := by grind
  have hL : P+Q+9*(R+S+T+U)=0 := by grind
  have hQ : P^2-Q^2+3*(R^2-S^2+T^2-U^2)=0 := by grind
  have hn2 : N%2=0 := by
    have hP := cube_mod_two P
    have hQ' := cube_mod_two Q
    have hR := cube_mod_two R
    have hS := cube_mod_two S
    have hT := cube_mod_two T
    have hU := cube_mod_two U
    omega
  have hsN : N∈smallTargets := by simp [smallTargets]; omega
  let t:=R+S+T+U
  let D:=R+S
  let E:=T+U
  let u:=P-Q
  let v:=R-S
  let w:=T-U
  have ht : D+E=t := by dsimp [t,D,E]; omega
  have hC : P+Q= -9*t := by dsimp [t]; omega
  have hMix : (-9*t)*u+3*D*v+3*E*w=0 := by dsimp [D,E,u,v,w]; rw [← hC]; grind
  have hN4 : 4*N=(-9*t)^3+D^3+E^3+3*((-9*t)*u^2+D*v^2+E*w^2) := by
    rw [← hC]
    dsimp [D,E,u,v,w]
    grind
  have ht0 : t≠0 := by
    intro Ht
    rw [Ht] at ht hMix hN4
    have HE : E= -D := by omega
    have hm : D*(v-w)=0 := by rw [HE] at hMix; grind
    rcases Int.mul_eq_zero.mp hm with hd|hvw
    · rw [HE,hd] at hN4; grind
    · have h' : v=w := by omega
      rw [HE,h'] at hN4; grind
  let h:Int := Int.gcd D E
  have hgpos : 0 < D.gcd E := by
    by_cases hD:D=0
    · exact Int.gcd_pos_of_ne_zero_right D (by omega)
    · exact Int.gcd_pos_of_ne_zero_left E hD
  have hh : 0<h := by dsimp [h]; omega
  have hD : h∣D := Int.gcd_dvd_left D E
  have hE : h∣E := Int.gcd_dvd_right D E
  let d:=D/h
  let e:=E/h
  have hd : D=h*d := by dsimp [d]; exact (Int.mul_ediv_cancel' hD).symm
  have he : E=h*e := by dsimp [e]; exact (Int.mul_ediv_cancel' hE).symm
  have hcop : d.gcd e=1 := by
    dsimp [d,e]
    rw [Int.gcd_ediv hD hE]
    have hAbs : h.natAbs=D.gcd E := by simp [h]
    rw [hAbs,Nat.div_self hgpos]
  have hsum : h*(d+e)=t := by grind
  have hm : d*(v-3*u)+e*(w-3*u)=0 := by
    apply Int.eq_of_mul_eq_mul_left (show 3*h≠0 by omega)
    grind
  obtain ⟨k,hv,hw⟩ := gauge d e (v-3*u) (w-3*u) hcop hm
  have HN : 4*N=(-3^2*t)^3+(h*d)^3+(h*e)^3+3*((-3^2*t)*u^2+(h*d)*v^2+(h*e)*w^2) := by grind
  have hf := RepeatedPair15.factorization 1 3 t h d e k u v w N (by decide) (by grind) (by grind) (by grind) HN
  have hf' : 4*N=t*(-728*t*t+3*d*e*(k*k-h*h)) := by grind
  obtain ⟨_,Ht,Hh,Hk⟩ := factor_survivor N t h d e k hsN hh hsum hf'
  exact parity_eliminates t h d e k u v w Ht Hh Hk hsum (by omega) (by grind)
    (by dsimp [u]; rw [←hC]; omega)
    (by rw [←hd]; dsimp [D,v]; omega)
    (by rw [←he]; dsimp [E,w]; omega)

theorem fixedRep_neg (N:Int) (H:FixedRep N) : FixedRep (-N) := by
  obtain ⟨P,Q,R,S,T,U,H⟩ := H
  refine ⟨-P,-Q,-R,-S,-T,-U,?_⟩
  intro x
  have hh := H (-x)
  grind

theorem minimum_magnitude : FixedRep 50 ∧ FixedRep (-50) ∧
    ∀ N:Int, -50<N → N<50 → (N%9=4 ∨ N%9=5) → ¬FixedRep N := by
  have h : FixedRep 50 := ⟨-22,-23,-76,-19,23,77,witness50⟩
  refine ⟨h,fixedRep_neg 50 h,?_⟩
  intro N h1 h2 hex H
  by_cases hN:0<N
  · exact no_small N hN h2 hex H
  · exact no_small (-N) (by omega) (by omega) (by omega) (fixedRep_neg N H)

#print axioms gauge
#print axioms cube_mod_two
#print axioms no_small
#print axioms fixedRep_neg
#print axioms minimum_magnitude
end RepeatMinimum15
