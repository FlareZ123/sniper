import SaturatedFiniteAgent14
import PrimeQuotientAgent14

namespace Sniper.Agent14.Poly14
variable {G : Type} [AddAb G] [DecidableEq G]

-- A cardinality valuation of one suffices; no prime-quotient premise.
theorem canonical_projection_once {A : List G} {r p : Nat} (h : PerfectExact A r)
    (hp : PrimeNat p) (hN : Once (p:Int) (h.carrier.length:Int)) :
    ∃ pi : G -> Int, CanonicalProjection pi p := by
  letI : PrimeQuotient.Laws G := ⟨AddAb.assoc,AddAb.comm,AddAb.zero_add,AddAb.neg_add⟩
  have hd : p∣h.carrier.length := Int.natCast_dvd_natCast.mp hN.1
  obtain ⟨k,hk⟩ := hd
  have hpk : ¬p∣k := by
    intro hh
    obtain ⟨l,hl⟩ := hh
    apply hN.2
    refine ⟨(l:Int),?_⟩
    rw [hk,hl]
    simp [Int.mul_assoc]
  obtain ⟨f,hf⟩ := PrimeQuotient.prime_quotient_once h.carrier h.carrier_nodup h.carrier_all p k hp hk hpk
  refine ⟨fun x => (f x:Int),⟨⟨?_,?_⟩,?_,?_⟩⟩
  · simp [hf.zero]
  · intro a b
    have he : (f (a+b):Int)=((f a:Int)+(f b:Int))%(p:Int) := by exact_mod_cast hf.add a b
    have hm : (f (a+b):Int)%(p:Int)=((f a:Int)+(f b:Int))%(p:Int) := by rw [he,Int.emod_emod]
    have heq := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hm
    change (p:Int) ∣ (f (a+b):Int)-(f a:Int)-(f b:Int)
    rw [show (f (a+b):Int)-(f a:Int)-(f b:Int)=(f (a+b):Int)-((f a:Int)+(f b:Int)) by omega]
    exact Int.dvd_iff_emod_eq_zero.mpr heq
  · intro x
    exact ⟨by omega,by exact_mod_cast hf.bounded x⟩
  · intro b hb0 hbp
    obtain ⟨x,hx⟩ := hf.onto b.toNat (by omega)
    exact ⟨x,by omega⟩

theorem saturated_v1_unconditional {A : List G} {r q j p : Nat} (h : PerfectExact A r)
    (hs : A.length=q*(r+1)+r) (hp : PrimeNat p) (hj0 : 0<j) (hj : j<r) (hr : r<p)
    (hmod : A.length%p=j) (honce : Once (p:Int) ((A.length-j:Nat):Int))
    (hnonres : ¬(p:Int)∣(1-(-(q:Int))^j)) : False := by
  have hN : (h.carrier.length:Int)=B A.length r 0 := by
    have hl := h.perfect.length_eq
    have he := choice_count A r
    simp only [List.length_map] at hl
    simpa [B,hl] using he
  have ho := B_once_below p A.length r j 0 hp h.r_le hr hmod hj (by omega) honce
  rw [← hN] at ho
  obtain ⟨pi,hpi⟩ := canonical_projection_once h hp ho
  exact saturated_v1_impossible h hs hp hj0 hj hr hmod honce hnonres pi hpi

theorem saturated_box_unconditional {A : List G} {r q : Nat} (h : PerfectExact A r)
    (hr0 : 4<=r) (hr1 : r<=67) (hq : 2<=q) (hm : A.length=satM r q)
    (hc : A.length<71*r) : False := by
  rw [hm] at hc
  obtain ⟨p,hp,hrp,hj0,hj,honce,hn⟩ := witness_exists r q hr0 hr1 hq hc
  let j := satM r q%p
  have hmod : A.length%p=j := by rw [hm]
  have honce' : Once (p:Int) ((A.length-j:Nat):Int) := by simpa [hm,j] using honce
  exact saturated_v1_unconditional h hm hp hj0 hj hrp hmod honce' hn

#print axioms canonical_projection_once
#print axioms saturated_v1_unconditional
#print axioms saturated_box_unconditional
end Sniper.Agent14.Poly14
