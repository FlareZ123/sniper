import SaturatedPrimeAgent14
namespace Sniper.Agent14.Poly14
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- Saturated branch m=q(r+1)+r, r=4..67, q>=2, m<71r.
-- The 26 primes suffice on the entire saturated box, before any coprimality
-- or packing tests. The certificate is evaluated in the kernel.
def smallPrimeB (p : Nat) : Bool := (1 < p) && (List.range p).all (fun d => d<=1 || p%d != 0)

theorem smallPrimeB_sound (p : Nat) (h : smallPrimeB p=true) : PrimeNat p := by
  simp only [smallPrimeB,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at h
  refine ⟨h.1,?_⟩
  intro d hd
  by_cases he : d=p
  · exact Or.inr he
  have hdle : d<=p := Nat.le_of_dvd (by omega) hd
  have hd0 : 0<d := by
    by_cases hz : d=0
    · subst d
      simp at hd
      omega
    · omega
  have hm := h.2 d (List.mem_range.mpr (by omega))
  simp only [Bool.or_eq_true,decide_eq_true_eq,bne_iff_ne] at hm
  have hz := Nat.mod_eq_zero_of_dvd hd
  exact Or.inl (by omega)

def witnessPrimes : List Nat := [7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,97,131,179,191,239,241]

def satM (r q : Nat) : Nat := q*(r+1)+r

def witnessB (r q p : Nat) : Bool :=
  let m := satM r q
  let j := m%p
  (r<p) && (0<j) && (j<r) && ((m-j)%(p*p)!=0) && ((1-(-(q:Int))^j)%(p:Int)!=0)

def rowB (r : Nat) : Bool := (List.range 71).all (fun q => q<2 || satM r q>=71*r || witnessPrimes.any (witnessB r q))

theorem witness_primes_sound : witnessPrimes.all smallPrimeB=true := by decide

-- Separate eight rows per declaration, to keep normalization depth bounded.
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_0 : ((List.range 8).map (fun i => i+4)).all rowB=true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_1 : ((List.range 8).map (fun i => i+12)).all rowB=true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_2 : ((List.range 8).map (fun i => i+20)).all rowB=true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_3 : ((List.range 8).map (fun i => i+28)).all rowB=true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_4 : ((List.range 8).map (fun i => i+36)).all rowB=true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_5 : ((List.range 8).map (fun i => i+44)).all rowB=true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_6 : ((List.range 8).map (fun i => i+52)).all rowB=true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem sat_rows_7 : ((List.range 8).map (fun i => i+60)).all rowB=true := by decide

theorem sat_all_rows (r : Nat) (hr0 : 4<=r) (hr1 : r<=67) : rowB r=true := by
  have hrow (b : Nat) (hb : b<=r) (he : r<b+8) (h : ((List.range 8).map (fun i => i+b)).all rowB=true) : rowB r=true := by
    apply List.all_eq_true.mp h
    apply List.mem_map.mpr
    exact ⟨r-b,List.mem_range.mpr (by omega),by omega⟩
  by_cases h0 : r<12
  · exact hrow 4 hr0 (by omega) sat_rows_0
  by_cases h1 : r<20
  · exact hrow 12 (by omega) (by omega) sat_rows_1
  by_cases h2 : r<28
  · exact hrow 20 (by omega) (by omega) sat_rows_2
  by_cases h3 : r<36
  · exact hrow 28 (by omega) (by omega) sat_rows_3
  by_cases h4 : r<44
  · exact hrow 36 (by omega) (by omega) sat_rows_4
  by_cases h5 : r<52
  · exact hrow 44 (by omega) (by omega) sat_rows_5
  by_cases h6 : r<60
  · exact hrow 52 (by omega) (by omega) sat_rows_6
  exact hrow 60 (by omega) (by omega) sat_rows_7

theorem witness_exists (r q : Nat) (hr0 : 4<=r) (hr1 : r<=67) (hq : 2<=q) (hm : satM r q<71*r) :
    ∃ p, PrimeNat p ∧ r<p ∧ 0<satM r q%p ∧ satM r q%p<r ∧
      Once (p:Int) ((satM r q-satM r q%p:Nat):Int) ∧ ¬(p:Int)∣(1-(-(q:Int))^(satM r q%p)) := by
  have hq1 : q<71 := by
    by_cases hn : q<71
    · exact hn
    · have he : 71*r<=q*(r+1)+r := by
        have hx := Nat.mul_le_mul_right (r+1) (show 71<=q by omega)
        omega
      unfold satM at hm
      omega
  have h := List.all_eq_true.mp (sat_all_rows r hr0 hr1) q (List.mem_range.mpr hq1)
  simp only [Bool.or_eq_true,decide_eq_true_eq] at h
  have ha := h.resolve_left (by omega)
  obtain ⟨p,hp,hb⟩ := List.any_eq_true.mp ha
  have hprime := smallPrimeB_sound p (List.all_eq_true.mp witness_primes_sound p hp)
  simp only [witnessB,Bool.and_eq_true,decide_eq_true_eq,bne_iff_ne] at hb
  obtain ⟨⟨⟨⟨hrp,hj0⟩,hj⟩,hsq⟩,hn⟩ := hb
  refine ⟨p,hprime,hrp,hj0,hj,⟨?_,?_⟩,?_⟩
  · have hh : p∣satM r q-satM r q%p := by
      refine ⟨satM r q/p,?_⟩
      have he := Nat.mod_add_div (satM r q) p
      omega
    exact_mod_cast hh
  · intro hd
    have hd' : p*p∣satM r q-satM r q%p := by exact_mod_cast hd
    exact hsq (Nat.mod_eq_zero_of_dvd hd')
  · intro hd; exact hn (Int.emod_eq_zero_of_dvd hd)

-- Connect the exact finite certificate to the actual original predicate.
-- The only group existence premise is the standard prime quotient theorem.
variable {G : Type} [AddAb G] [DecidableEq G]
theorem saturated_box_impossible {A : List G} {r q : Nat} (h : PerfectExact A r)
    (hr0 : 4<=r) (hr1 : r<=67) (hq : 2<=q) (hm : A.length=satM r q) (hc : A.length<71*r)
    (quotient : forall p : Nat, PrimeNat p -> (p:Int)∣(h.carrier.length:Int) -> ∃ pi : G -> Int, CanonicalProjection pi p) : False := by
  rw [hm] at hc
  obtain ⟨p,hp,hrp,hj0,hj,honce,hn⟩ := witness_exists r q hr0 hr1 hq hc
  let j := satM r q%p
  have hmod : A.length%p=j := by rw [hm]
  have honce' : Once (p:Int) ((A.length-j:Nat):Int) := by simpa [hm,j] using honce
  have hN : (h.carrier.length:Int)=B A.length r 0 := by
    have hl := h.perfect.length_eq
    have he := choice_count A r
    simp only [List.length_map] at hl
    simpa [B,hl] using he
  have hd := (B_once_below p A.length r j 0 hp h.r_le hrp hmod hj (by omega) honce').1
  rw [← hN] at hd
  obtain ⟨pi,hpi⟩ := quotient p hp hd
  exact saturated_v1_impossible h hm hp hj0 hj hrp hmod honce' hn pi hpi

#print axioms witness_primes_sound
#print axioms sat_rows_0
#print axioms sat_rows_7
#print axioms witness_exists
#print axioms saturated_box_impossible
end Sniper.Agent14.Poly14
