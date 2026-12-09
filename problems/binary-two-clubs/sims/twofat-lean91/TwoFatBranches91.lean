import ScalarNonzero91
import ScalarZero91
import ZeroLead91
open Lean.Grind
namespace TwoFat91
variable {F : Type} [Field F] [IsCharP F 2]
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false

private theorem unit_ne (x y : F) (h : x*y=1) : x≠0 := by grind
private theorem mul_ne (x y : F) (hx:x≠0) (hy:y≠0) : x*y≠0 := by
  intro h; rcases Field.of_mul_eq_zero h with h | h <;> contradiction
private theorem pow_ne (x : F) (n : Nat) (hx:x≠0) : x^n≠0 := by
  intro h; exact hx (Field.of_pow_eq_zero x n h)
private theorem zero_mul_right (c x : F) (hc:c≠0) (h:c*x=0) : x=0 := by
  rcases Field.of_mul_eq_zero h with h|h
  · contradiction
  · exact h
private theorem cancel (c x y : F) (hc:c≠0) (h:c*x=c*y) : x=y := by
  have hz : c*(x+y)=0 := by grind
  have hxy := zero_mul_right c (x+y) hc hz
  grind

-- The three exact ideal-membership conclusions are supplied by the generated
-- ordinary kernel certificate. No assumption about a finite ambient field.
theorem nonzero_branch (l s d a b v w x y : F) (hs : s≠0)
 (H : MinorEqs l s d a b v w x y)
 (e1 : s^32+s^29+s^26+s^23+s^20+s^14+s^11+s^8+s^2=0)
 (e2 : d*s^2+s^28+s^25+s^19+s^10+s^7+s^4=0)
 (e3 : l*s^2+s^30+s^27+s^21+s^12=0) : False := by
  have hs2 := pow_ne s 2 hs
  have hp0 : s^2*Nonzero91.u1227100737 s=0 := by
    clear H hs hs2 e2 e3
    unfold Nonzero91.u1227100737; grind (ringSteps := 1000000)
  have hp := zero_mul_right (s^2) (Nonzero91.u1227100737 s) hs2 hp0
  have hd0 : s^2*(d+Nonzero91.u75628836 s)=0 := by
    clear H hs hs2 e1 e3 hp0 hp
    unfold Nonzero91.u75628836; grind (ringSteps := 1000000)
  have hl0 : s^2*(l+Nonzero91.u302515200 s)=0 := by
    clear H hs hs2 e1 e2 hp0 hp hd0
    unfold Nonzero91.u302515200; grind (ringSteps := 1000000)
  have hdval : d=Nonzero91.u75628836 s := by
    have h := zero_mul_right (s^2) (d+Nonzero91.u75628836 s) hs2 hd0
    clear H e1 e2 e3 hp0 hp hd0 hl0 hs hs2
    grind
  have hlval : l=Nonzero91.u302515200 s := by
    have h := zero_mul_right (s^2) (l+Nonzero91.u302515200 s) hs2 hl0
    clear H e1 e2 e3 hp0 hp hd0 hl0 hs hs2 hdval
    grind
  rw [hdval,hlval] at H
  let l0 := Nonzero91.u302515200 s
  let d0 := Nonzero91.u75628836 s
  have hfn : s*(v+w)=leads l0 s d0 11+r s d0*leads l0 s d0 13 := by
    calc
      _ = (a*b)*(v+w) := by rw [H.hab]
      _ = (a^2*w+b^2*v)+(a+b)*(a*w+b*v) := by grind
      _ = _ := by rw [H.hH,H.hasum,H.hK]
  have hf0 : s*Nonzero91.u262209 s=leads l0 s d0 11+r s d0*leads l0 s d0 13 := Nonzero91.f_eq s hp
  have hF := cancel s (v+w) (Nonzero91.u262209 s) hs (hfn.trans hf0.symm)
  have hGne : leads l0 s d0 9≠0 := unit_ne _ _ (Nonzero91.g_unit s hp)
  have hJ0 : leads l0 s d0 9*(x+y)=leads l0 s d0 19+Nonzero91.u262209 s*leads l0 s d0 25 := by
    calc
      _ = (v*w)*(x+y) := by rw [H.hvw]
      _ = (v^2*y+w^2*x)+(v+w)*(v*y+w*x) := by grind
      _ = _ := by rw [H.hN,hF,H.hR]
  have hJ := zero_mul_right _ _ hGne (hJ0.trans (Nonzero91.j_zero s hp))
  have hyx : y=x := by grind
  have hFne : Nonzero91.u262209 s≠0 := unit_ne _ _ (Nonzero91.f_unit s hp)
  have hRx : Nonzero91.u262209 s*x=leads l0 s d0 25 := by
    calc
      _ = (v+w)*x := by rw [hF]
      _ = v*x+w*x := by grind
      _ = v*y+w*x := by rw [hyx]
      _ = _ := H.hR
  have hX := cancel _ _ _ hFne (hRx.trans (Nonzero91.x_eq s hp).symm)
  have hdet := H.h31
  rw [hyx,determinant_symmetric,H.hasum,H.hab,hF,H.hvw,H.hK,hX,Nonzero91.det_zero s hp] at hdet
  exact (unit_ne _ _ (Nonzero91.h31_unit s hp)) hdet.symm

private theorem transpose5 (a b v w x y : F) : minor b a w v y x [0,1,2,3,4]=minor a b v w x y [0,1,2,3,4] := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]
  grind (ringSteps := 1000000)

theorem swapEqs (l s d a b v w x y : F) (H : MinorEqs l s d a b v w x y) : MinorEqs l s d b a w v y x := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · have h:=H.hab; grind
  · have h:=H.hasum; grind
  · have h:=H.hvw; grind
  · have h:=H.hH; grind
  · have h:=H.hK; grind
  · have h:=H.h15; grind
  · have h:=H.hxy; grind
  · have h:=H.hN; grind
  · have h:=H.hT; grind
  · have h:=H.hR; grind
  · rw [transpose5]; exact H.h31

private theorem zeroP (l d : F) (hdl : d*l=1) (he : (l^3+1)*leads l 0 d 25+leads l 0 d 19=0) : Zero91.u32833 l=0 := by
  rw [zLead25,zLead19] at he
  unfold Zero91.u32833
  grind (ringSteps := 1000000)

private theorem zero_ordered (l d a v w x y : F) (hl:l≠0) (hd:d≠0) (H : MinorEqs l 0 d a 0 v w x y) : False := by
  have ha : a=d := by have h:=H.hasum; unfold r at h; grind
  subst a
  have hw : w=l^3+1 := by
    have hh:=H.hK
    rw [zLead13] at hh
    have hh' : d*w=d*(l^3+1) := by grind
    exact cancel _ _ _ hd hh'
  have hdl0 : d*l^2*(d*l+1)=0 := by
    have h11:=H.hH
    rw [zLead11,hw] at h11
    grind
  have hdlne := mul_ne d (l^2) hd (pow_ne l 2 hl)
  have hdl : d*l=1 := by
    have h := zero_mul_right _ _ hdlne hdl0
    grind
  have hv : v=0 := by
    have h15:=H.h15
    rw [zLead15,zLead9,zLead13,hw] at h15
    unfold r at h15
    grind (ringSteps := 1000000)
  have he : (l^3+1)*leads l 0 d 25+leads l 0 d 19=0 := by
    have hN:=H.hN
    have hR:=H.hR
    rw [hv,hw] at hN hR
    grind
  have hp := zeroP l d hdl he
  have hdval : d=Zero91.u16416 l := by
    have hh : l*d=l*Zero91.u16416 l := by
      calc _ = 1 := by grind
           _ = _ := (Zero91.d_inverse l hp).symm
    exact cancel _ _ _ hl hh
  rw [hdval] at H
  have hF : v+w=l^3+1 := by grind
  have hFne : l^3+1≠0 := unit_ne _ _ (Zero91.f_unit l hp)
  have hRx : (l^3+1)*x=leads l 0 (Zero91.u16416 l) 25 := by
    have hR:=H.hR
    rw [hv,hw] at hR
    grind
  have hX := cancel _ _ _ hFne (hRx.trans (Zero91.x_eq l hp).symm)
  have hDne : Zero91.u16416 l≠0 := by rw [←hdval]; exact hd
  have hRne : r 0 (Zero91.u16416 l)≠0 := by unfold r; grind
  have hY : (r 0 (Zero91.u16416 l))^5*y=leads l 0 (Zero91.u16416 l) 21 := by
    have hT:=H.hT
    unfold r
    grind
  have hYval := cancel _ _ _ (pow_ne _ 5 hRne) (hY.trans (Zero91.y_eq l hp).symm)
  have hyx : y=x := hYval.trans hX.symm
  have hdet:=H.h31
  rw [hyx,determinant_symmetric,H.hasum,H.hab,H.hvw,H.hK,hF,hX,Zero91.det_zero l hp] at hdet
  exact (unit_ne _ _ (Zero91.h31_unit l hp)) hdet.symm

theorem zero_branch (l d a b v w x y : F) (hl:l≠0) (hd:d≠0) (H : MinorEqs l 0 d a b v w x y) : False := by
  rcases Field.of_mul_eq_zero H.hab with ha|hb
  · have HH := swapEqs l 0 d a b v w x y H
    rw [ha] at HH
    exact zero_ordered l d b w v y x hl hd HH
  · rw [hb] at H
    exact zero_ordered l d a v w x y hl hd H
#print axioms nonzero_branch
#print axioms zero_branch
end TwoFat91
