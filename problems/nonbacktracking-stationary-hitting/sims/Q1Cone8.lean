import Std
set_option autoImplicit false
set_option linter.unusedVariables false
namespace Q1Cone8

theorem dvd_sub_mod_equal (u v q : Nat) (huv : u≤v) (hm : u%q=v%q) :
    q ∣ v-u := by
  refine ⟨v/q-u/q, ?_⟩
  rw [Nat.mul_sub]
  have h1 := Nat.mod_add_div u q
  have h2 := Nat.mod_add_div v q
  omega

theorem fraction_mod_cancel (u v D N q : Nat) (hND : N≤D)
    (hunit : q.Coprime v) (hm : u%q=v%q) (hcross : u*D=v*N) :
    q ∣ D-N := by
  have hmod : (N*v)%q=(D*v)%q := by
    calc
      (N*v)%q = (v*N)%q := by rw [Nat.mul_comm N v]
      _ = (u*D)%q := by rw [hcross]
      _ = (D*u)%q := by rw [Nat.mul_comm u D]
      _ = (D*v)%q := by rw [Nat.mul_mod D u q, Nat.mul_mod D v q, hm]
  have h := dvd_sub_mod_equal (N*v) (D*v) q (Nat.mul_le_mul_right v hND) hmod
  rw [← Nat.sub_mul] at h
  exact hunit.dvd_of_dvd_mul_right h

theorem divisor_two (k q : Nat) (hk : k<q) (hdiv : q ∣ 2*(k+1)) :
    q=k+1 ∨ q=2*(k+1) := by
  obtain ⟨j,hj⟩ := hdiv
  have hjpos : 0<j := by
    by_cases h : j=0
    · simp [h] at hj
    · omega
  by_cases h : j=1
  · right
    simpa [h] using hj.symm
  · left
    have h2 : 2≤j := by omega
    have hm := Nat.mul_le_mul_left q h2
    rw [← hj] at hm
    omega

theorem reduced_alpha_cases (k s p q r : Nat)
    (hk : 2≤k) (hs : k+1<s) (hp : 0<p) (hr : 0<r)
    (hqr : q=p+r) (hc : p.Coprime q)
    (hrel : q*s=k*r*s+p*(k+1))
    (hdiv : q ∣ 2*(k+1)) :
    q=k+1 ∧ p=k ∧ s=k*(k+1) := by
  have hspos : 0<s := by omega
  have hkr : k*r<q := by
    by_cases h : k*r<q
    · exact h
    · have hle : q≤k*r := by omega
      have hm := Nat.mul_le_mul_right s hle
      have hpp := Nat.mul_pos hp (by omega : 0<k+1)
      omega
  have hq : k<q := by
    have hm := Nat.mul_le_mul_left k (show 1≤r by omega)
    simp at hm
    omega
  cases divisor_two k q hq hdiv with
  | inl hq1 =>
    have hr1 : r=1 := by
      by_cases hh : r=1
      · exact hh
      · have hm := Nat.mul_le_mul_left k (show 2≤r by omega)
        omega
    have hp1 : p=k := by omega
    have hs1 : s=k*(k+1) := by
      rw [hq1,hr1,hp1] at hrel
      rw [Nat.mul_one, Nat.add_mul, Nat.one_mul] at hrel
      omega
    exact ⟨hq1,hp1,hs1⟩
  | inr hq2 =>
    have hr2 : r≤2 := by
      by_cases hh : r≤2
      · exact hh
      · have hm := Nat.mul_le_mul_left k (show 3≤r by omega)
        omega
    have hr1 : r=1 := by
      by_cases hh : r=1
      · exact hh
      · have hr' : r=2 := by omega
        have hp' : p=2*k := by omega
        have hpdiv : 2∣p := by rw [hp']; exact Nat.dvd_mul_right _ _
        have hqdiv : 2∣q := by rw [hq2]; exact Nat.dvd_mul_right _ _
        have h := Nat.dvd_gcd hpdiv hqdiv
        rw [hc.gcd_eq_one] at h
        have hh := Nat.le_of_dvd (by decide : 0<1) h
        omega
    have hp1 : p=2*k+1 := by omega
    have he : (k+2)*s=(2*k+1)*(k+1) := by
      rw [hq2,hr1,hp1,Nat.mul_one] at hrel
      have he1 : 2*(k+1)*s=k*s+(k+2)*s := by grind
      rw [he1] at hrel
      omega
    have hlo : (k+2)*(2*k-1)<(2*k+1)*(k+1) := by
      have h : (k+2)*(2*k-1)+3=(2*k+1)*(k+1) := by
        have h2 : 2*k-1+1=2*k := by omega
        have h3 := congrArg (fun z => (k+2)*z) h2
        rw [Nat.mul_add,Nat.mul_one] at h3
        have h4 : (k+2)*(2*k)=(2*k+1)*(k+1)+k-1 := by grind
        omega
      omega
    have hhi : (2*k+1)*(k+1)<(k+2)*(2*k) := by
      have h : (2*k+1)*(k+1)+(k-1)=(k+2)*(2*k) := by
        have h1 : k-1+1=k := by omega
        have h2 : (2*k+1)*(k+1)+k=(k+2)*(2*k)+1 := by grind
        omega
      omega
    by_cases hh : s≤2*k-1
    · have hm := Nat.mul_le_mul_left (k+2) hh
      omega
    · have hm := Nat.mul_le_mul_left (k+2) (show 2*k≤s by omega)
      omega

theorem raw_alpha_equations (k s p q : Nat)
    (hk : 2≤k) (hs : k+1<s) (hp : 0<p) (hq : 0<q)
    (hc : p.Coprime q)
    (hfrac : p*(k*s-(k+1))=q*(s*(k-1))) :
    p<q ∧ q ∣ k*s-(k+1) ∧ q*s=k*(q-p)*s+p*(k+1) := by
  have hks : k+1≤k*s := by
    have hm := Nat.mul_le_mul_right s (show 1≤k by omega)
    simp at hm
    omega
  have hminus : k*s-(k+1)+s*(k-1) - s*(k-1) = k*s-(k+1) := by omega
  have heq : s*(k-1)+s=k*s := by
    have hh : k-1+1=k := by omega
    have h := congrArg (fun z => s*z) hh
    rw [Nat.mul_add,Nat.mul_one] at h
    have hc' : s*k=k*s := Nat.mul_comm _ _
    omega
  have hsmall : s*(k-1)<k*s-(k+1) := by omega
  have hplq : p<q := by
    by_cases hh : p<q
    · exact hh
    · have h1 := Nat.mul_le_mul_right (s*(k-1)) (show q≤p by omega)
      have h2 := Nat.mul_lt_mul_of_pos_left hsmall hp
      omega
  have hqd : q∣k*s-(k+1) := by
    have h : q∣p*(k*s-(k+1)) := by rw [hfrac]; exact Nat.dvd_mul_right _ _
    exact hc.symm.dvd_of_dvd_mul_left h
  have h1 := congrArg (fun z => p*z) (show k*s-(k+1)+(k+1)=k*s by omega)
  rw [Nat.mul_add,hfrac] at h1
  have h2 := congrArg (fun z => q*z) heq
  rw [Nat.mul_add] at h2
  have h3 := congrArg (fun z => k*z*s) (show q-p+p=q by omega)
  rw [Nat.mul_add,Nat.add_mul] at h3
  have h4 : p*(k*s)=k*p*s := by grind
  have h5 : q*(k*s)=k*q*s := by grind
  rw [h4] at h1
  rw [h5] at h2
  omega

theorem cone_spoke_impossible (k s p q u v : Nat)
    (hk : 2≤k) (hs : k+1<s) (hp : 0<p) (hq : 0<q)
    (hc : p.Coprime q)
    (hfrac : p*(k*s-(k+1))=q*(s*(k-1)))
    (hunit : q.Coprime v) (hmod : u%q=v%q)
    (hcross : u*(s*(k+1)*(k+2))=v*(s*(k+2)+k*(k+1))) :
    False := by
  obtain ⟨hpq,hqd,hrel⟩ := raw_alpha_equations k s p q hk hs hp hq hc hfrac
  let D := s*(k+1)*(k+2)
  let N := s*(k+2)+k*(k+1)
  have heq : D=N+(k+2)*(k*s-(k+1))+2*(k+1) := by
    have hks : k+1≤k*s := by
      have hm := Nat.mul_le_mul_right s (show 1≤k by omega)
      simp at hm
      omega
    have h1 := congrArg (fun z => (k+2)*z) (show k*s-(k+1)+(k+1)=k*s by omega)
    rw [Nat.mul_add] at h1
    have h2 : D+(k+2)*(k+1)=N+(k+2)*(k*s)+2*(k+1) := by
      dsimp [D,N]; grind
    omega
  have hND : N≤D := by omega
  have hdiv := fraction_mod_cancel u v D N q hND hunit hmod hcross
  have hsum : D-N=(k+2)*(k*s-(k+1))+2*(k+1) := by omega
  rw [hsum] at hdiv
  have hmul := Nat.mul_dvd_mul_left (k+2) hqd
  have hmul' : q∣(k+2)*(k*s-(k+1)) := by
    obtain ⟨j,hj⟩ := hqd
    rw [hj]
    refine ⟨(k+2)*j, ?_⟩
    grind
  have h2 : q∣2*(k+1) := (Nat.dvd_add_iff_right hmul').2 hdiv
  obtain ⟨hqa,hpa,hsa⟩ := reduced_alpha_cases k s p q (q-p) hk hs hp
    (by omega) (by omega) hc hrel h2
  have hv : 0<v := by
    by_cases h : v=0
    · rw [h] at hunit
      have hh := hunit.gcd_eq_one
      simp at hh
      omega
    · omega
  have hcross2 : u*((k+1)*(k+2))=v*(k+3) := by
    rw [hsa] at hcross
    have h1 : u*(k*(k+1)*(k+1)*(k+2))=k*(k+1)*(u*((k+1)*(k+2))) := by grind
    have h2 : v*(k*(k+1)*(k+2)+k*(k+1))=k*(k+1)*(v*(k+3)) := by grind
    rw [h1,h2] at hcross
    exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos (by omega : 0<k) (by omega : 0<k+1)) hcross
  have hD : q∣(k+1)*(k+2) := by rw [hqa]; exact Nat.dvd_mul_right _ _
  have hDN : k+3≤(k+1)*(k+2) := by
    have h1 : (k+1)*(k+2)=k*(k+2)+(k+2) := by grind
    have h2 := Nat.mul_le_mul_right (k+2) (show 1≤k by omega)
    omega
  have hd := fraction_mod_cancel u v ((k+1)*(k+2)) (k+3) q hDN hunit hmod hcross2
  have hN : q∣k+3 := by
    have hh := Nat.dvd_sub hD hd
    have h : (k+1)*(k+2)-((k+1)*(k+2)-(k+3))=k+3 := by omega
    rwa [h] at hh
  have hq1 : q∣k+1 := by rw [hqa]; exact Nat.dvd_refl _
  have htwo := Nat.dvd_sub hN hq1
  have hh : k+3-(k+1)=2 := by omega
  rw [hh] at htwo
  have hl := Nat.le_of_dvd (by decide : 0<2) htwo
  omega

#print axioms fraction_mod_cancel
#print axioms divisor_two
#print axioms reduced_alpha_cases
#print axioms raw_alpha_equations
#print axioms cone_spoke_impossible
end Q1Cone8
