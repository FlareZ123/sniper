import SaturatedPrimeAgent14
import PrimeQuotientGeneralAgent14
import ParityCoeffAgent14

namespace Sniper.Agent14.Poly14
variable {G : Type} [AddAb G] [DecidableEq G]

-- Fully general group prime quotient (no valuation assumption).
theorem canonical_projection_prime {A : List G} {r p : Nat} (h : PerfectExact A r)
    (hp : PrimeNat p) (hN : p∣h.carrier.length) :
    ∃ pi : G -> Int, CanonicalProjection pi p := by
  letI : PrimeQuotient.Laws G := ⟨AddAb.assoc,AddAb.comm,AddAb.zero_add,AddAb.neg_add⟩
  obtain ⟨f,hf⟩ := PrimeQuotient.prime_quotient h.carrier h.carrier_nodup h.carrier_all p hp hN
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

-- Nonzero prime torsion in exactly the group model of PerfectExact.
theorem prime_torsion_perfect {A : List G} {r p : Nat} (h : PerfectExact A r)
    (hp : PrimeNat p) (hN : p∣h.carrier.length) :
    ∃ x : G, x≠0 ∧ smul p x=0 := by
  letI : PrimeQuotient.Laws G := ⟨AddAb.assoc,AddAb.comm,AddAb.zero_add,AddAb.neg_add⟩
  obtain ⟨x,hx,he⟩ := PrimeQuotient.prime_torsion h.carrier h.carrier_nodup h.carrier_all p hp hN
  have heq (k : Nat) : smul k x=PrimeQuotient.mul k x := by
    induction k with
    | zero => rfl
    | succ k ih => change x+smul k x=x+PrimeQuotient.mul k x; rw [ih]
  exact ⟨x,hx,(heq p).trans he⟩

-- Map integer labels to the order-two character of their residues.
def sgn (x : Int) : Int := if x%2=0 then 1 else -1

theorem sgn_cases (x : Int) : sgn x=1 ∨ sgn x= -1 := by
  unfold sgn; split <;> simp

theorem sgn_add (x y : Int) : sgn (x+y)=sgn x*sgn y := by
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hy : y%2=0 ∨ y%2=1 := by omega
  unfold sgn
  rw [Int.add_emod]
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> simp [hx,hy]

theorem sgn_sum_prod (xs : List Int) : sgn xs.sum=(xs.map sgn).prod := by
  induction xs with
  | nil => decide
  | cons x xs ih => simp [sgn_add,ih]

theorem coeff_elem (xs : List Int) (k : Nat) : Parity.coeff xs k=elem xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [elem_empty]
  | cons x xs ih => cases k <;> simp [elem_rec,ih]

theorem elem_sign_test (xs : List Int) (r : Nat) :
    elem (xs.map sgn) r=testMoment xs r sgn := by
  rw [elem,choice_map,ls_map,testMoment]
  apply ls_congr
  intro s hs
  exact (sgn_sum_prod s).symm

theorem sgn_indicator (x : Int) : sgn x=(if x%2=0 then 1 else 0)-(if x%2=1 then 1 else 0) := by
  have hx : x%2=0 ∨ x%2=1 := by omega
  rcases hx with hx|hx <;> simp [sgn,hx]

-- Uniformity in the actual perfect subset-sum model annihilates this character.
theorem parity_coeff_zero {A : List G} {r : Nat} (h : PerfectExact A r)
    (pi : G -> Int) (hp : CanonicalProjection pi 2) :
    Parity.coeff ((A.map pi).map sgn) r=0 := by
  rw [coeff_elem,elem_sign_test]
  have he : testMoment (A.map pi) r sgn =
      testMoment (A.map pi) r (fun x => if x%2=0 then 1 else 0)-
      testMoment (A.map pi) r (fun x => if x%2=1 then 1 else 0) := by
    unfold testMoment
    rw [← ls_sub]
    apply ls_congr; intro s hs; exact sgn_indicator s.sum
  have h0 := actual_projection_count h pi 2 hp 0
  have h1 := actual_projection_count h pi 2 hp 1
  change testMoment (A.map pi) r (fun x => if x%2=0 then 1 else 0)=fibreMass h pi 0 at h0
  change testMoment (A.map pi) r (fun x => if x%2=1 then 1 else 0)=fibreMass h pi 1 at h1
  rw [he,h0,h1]
  have h2 := fibre_equal h pi 2 hp 1 ((residues_mem 2 1).mpr (by decide))
  omega

theorem choose_residual : choose 245 7=9642134806920 := by
  have h0 := choose_zero 245
  have h1 := choose_step 245 0 (by decide)
  have h2 := choose_step 245 1 (by decide)
  have h3 := choose_step 245 2 (by decide)
  have h4 := choose_step 245 3 (by decide)
  have h5 := choose_step 245 4 (by decide)
  have h6 := choose_step 245 5 (by decide)
  have h7 := choose_step 245 6 (by decide)
  change 1*choose 245 1=245*choose 245 0 at h1
  change 2*choose 245 2=244*choose 245 1 at h2
  change 3*choose 245 3=243*choose 245 2 at h3
  change 4*choose 245 4=242*choose 245 3 at h4
  change 5*choose 245 5=241*choose 245 4 at h5
  change 6*choose 245 6=240*choose 245 5 at h6
  change 7*choose 245 7=239*choose 245 6 at h7
  omega

theorem prime_two : PrimeNat 2 := by
  refine ⟨by decide,?_⟩
  intro d hd
  have hle := Nat.le_of_dvd (by decide : 0<2) hd
  have hpos : 0<d := by
    by_cases hz : d=0
    · simp [hz] at hd
    · omega
  omega

-- The unique nonsaturated arithmetic survivor of A9's noncentral sieve.
theorem residual_245_7_impossible {A : List G} (h : PerfectExact A 7) (hm : A.length=245) : False := by
  have hN := h.perfect.length_eq
  simp only [List.length_map] at hN
  have hc := choice_count A 7
  rw [hm,choose_residual,hN] at hc
  have hd : 2∣h.carrier.length := by omega
  obtain ⟨pi,hpi⟩ := canonical_projection_prime h prime_two hd
  have hz := parity_coeff_zero h pi hpi
  apply Parity.residual_coeff_nonzero ((A.map pi).map sgn) (by simp [hm]) _ hz
  intro a ha
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
  exact sgn_cases b

#print axioms canonical_projection_prime
#print axioms prime_torsion_perfect
#print axioms parity_coeff_zero
#print axioms choose_residual
#print axioms residual_245_7_impossible
end Sniper.Agent14.Poly14
