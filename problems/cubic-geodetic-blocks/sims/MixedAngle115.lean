import Std

namespace MixedAngle115

-- All inputs are integer counts; the graph incidence lemmas are analytic.
theorem local_color_balance
    (q c p h qi ci pi pdir fdir pp : Int)
    (hg : fdir = q - qi + pp + c - ci)
    (hm : pdir + pp = p - pi)
    (he : pdir + fdir = 2*h)
    (hh : 3*h = q+c+p) : qi+ci+pi=h := by omega

theorem local_angle_balance
    (c h qi ci pi bi vi pdir fdir : Int)
    (hcolor : qi+ci+pi=h)
    (hmate : fdir=c+2*qi+pi-bi-vi)
    (he : pdir+fdir=2*h) : ci+bi+vi=pdir+c+qi-h := by omega

theorem edge_conservation
    (q c h qi ci bi vi pdir q' c' h' qi' ci' bi' vi' pdir' b v b' v' : Int)
    (hq : q-qi=q'-qi') (hc : c-ci=c'-ci')
    (hb : b-bi=b'-bi') (hv : v-vi=v'-vi')
    (hs : c=b+v) (hs' : c'=b'+v')
    (hp : pdir=2*qi') (hp' : pdir'=2*qi)
    (ha : ci+bi+vi=pdir+c+qi-h)
    (ha' : ci'+bi'+vi'=pdir'+c'+qi'-h') :
    c+q+h=c'+q'+h' := by omega

theorem constant_p
    (q c h p q' c' h' p' f : Int)
    (hf : f=2*q+p+2*c) (hf' : f=2*q'+p'+2*c')
    (hh : 3*h=q+c+p) (hh' : 3*h'=q'+c'+p')
    (he : c+q+h=c'+q'+h') : p=p' := by omega

theorem q_cycle_incidence (U Z L Q1 Q2 nk : Int)
    (hu : U=nk) (hz : Z-U+L*Q1=2*nk)
    (hL : L*Q2=2*Z+U) : L*(Q2+2*Q1)=7*nk := by
  rw [Int.mul_add, Int.mul_comm 2 Q1, ← Int.mul_assoc, Int.mul_comm L Q1] at * <;> try omega

-- Exhaustive finite arithmetic; graph derivations are in the manuscript.
def valid (r k d : Nat) : Bool :=
  let S := 3 * 2^(r-1)
  let g := 2*r+1
  let L := g+2
  let E := g+3
  let n := 4*S-2-2*(d+k)
  k >= 1 && d >= k+1 && S >= 2*d+4*k+max (2*k) E &&
    (d+2*k)%3 == 0 && n*(S/2-k)%g == 0 && n*(d-k)%g == 0 &&
    7*n*k%L == 0 && n*(d+5*k)%L == 0 && n*(3*S/2+4*(d+k))%E == 0

def candidates (r : Nat) : List (Nat × Nat) := Id.run do
  let S := 3 * 2^(r-1)
  let mut out := []
  for k in List.range (S/8+1) do
    for d in List.range (S/2+1) do
      if valid r k d then out := (k,d)::out
  return out

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r5_empty : ∀ (k : Fin 7) (d : Fin 25), valid 5 k d = false := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r6_empty : ∀ (k : Fin 13) (d : Fin 49), valid 6 k d = false := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem r7_unique : ∀ (k : Fin 25) (d : Fin 97), valid 7 k d = true → (k.val,d.val) = (1,76) := by decide

#print axioms local_color_balance
#print axioms local_angle_balance
#print axioms edge_conservation
#print axioms constant_p
#print axioms q_cycle_incidence
#print axioms r5_empty
#print axioms r6_empty
#print axioms r7_unique
end MixedAngle115
