import Lean

/-! A standalone proof of the M = 3 (mod 12) consecutive-square obstruction.
    No Mathlib or external arithmetic axioms. -/
namespace ConsecutiveSquaresMod12

private theorem sqmod4 (x : Nat) : x*x % 4 = 0 ∨ x*x % 4 = 1 := by
  rw [Nat.mul_mod]
  have hx : x%4=0 ∨ x%4=1 ∨ x%4=2 ∨ x%4=3 := by omega
  rcases hx with h|h|h|h <;> simp [h]

private theorem square_mod4 (x : Nat) : x*x % 4 = x%2 := by
  rw [Nat.mul_mod]
  have hx : x%4=0 ∨ x%4=1 ∨ x%4=2 ∨ x%4=3 := by omega
  rcases hx with h|h|h|h <;> simp [h] <;> omega

private theorem odd_square_mod8 (x : Nat) (hx : x%2=1) : x*x%8=1 := by
  rw [Nat.mul_mod]
  have hs : x%8=1 ∨ x%8=3 ∨ x%8=5 ∨ x%8=7 := by omega
  rcases hs with h|h|h|h <;> simp [h]

private theorem int_even_square_mod4 (x : Int) (h : x%2=0) : (x*x)%4=0 := by
  let z := x/2
  have hx : x = 2*z := by dsimp [z]; omega
  have he : x*x = 4*(z*z) := by grind
  rw [he]; simp

-- A descent proof: replace the root by an even representative of absolute value < q.
-- The quotient (r^2+1)/q is then a smaller positive integer congruent to 3 mod 4.
theorem no_root_neg_one (q : Nat) (hq : q%4=3) (x : Int) : ¬ (q : Int) ∣ x*x+1 := by
  induction q using Nat.strongRecOn generalizing x with
  | ind q ih =>
    intro hd
    have hqpos : 0 < (q : Int) := by omega
    let r : Int := x % (q : Int)
    have hr0 : 0 ≤ r := Int.emod_nonneg _ (by omega)
    have hrq : r < (q : Int) := Int.emod_lt_of_pos _ hqpos
    let y : Int := if r%2=0 then r else r-(q:Int)
    have hylo : -(q:Int) < y := by dsimp [y]; split <;> omega
    have hyhi : y < (q:Int) := by dsimp [y]; split <;> omega
    have hyeven : y%2=0 := by dsimp [y]; split <;> omega
    have hymod : y % (q:Int) = x % (q:Int) := by
      dsimp [y,r]
      split
      · simp
      · rw [Int.sub_emod]; simp
    have hyd : (q:Int) ∣ y*y+1 := by
      rw [Int.dvd_iff_emod_eq_zero] at hd ⊢
      calc
        (y*y+1) % (q:Int) = ((y%(q:Int))*(y%(q:Int))+1)%(q:Int) := by
          rw [Int.add_emod, Int.mul_emod]; simp [Int.add_emod]
        _ = ((x%(q:Int))*(x%(q:Int))+1)%(q:Int) := by rw [hymod]
        _ = 0 := by
          rw [Int.add_emod, ← Int.mul_emod, ← Int.add_emod]
          exact hd
    obtain ⟨k,hk⟩ := hyd
    have hy2 : 0 ≤ y*y := by
      by_cases hn : 0≤y
      · exact Int.mul_nonneg hn hn
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    have hkpos : 0 < k := by
      by_cases hn : 0 < k
      · exact hn
      · have hm := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤(q:Int) by omega) (show k≤0 by omega)
        omega
    have hb := Int.mul_nonneg (show 0≤(q:Int)-1-y by omega) (show 0≤(q:Int)-1+y by omega)
    have hbe : ((q:Int)-1-y)*((q:Int)-1+y) = (q:Int)*(q:Int)-2*(q:Int)+1-y*y := by grind
    rw [hbe] at hb
    have hlt : y*y+1 < (q:Int)*(q:Int) := by omega
    have hklt : k < (q:Int) := by
      by_cases hn : k < (q:Int)
      · exact hn
      · have hm := Int.mul_le_mul_of_nonneg_left (show (q:Int)≤k by omega) (show 0≤(q:Int) by omega)
        omega
    have hq4 : (q:Int)%4=3 := by omega
    have hs4 : (y*y+1)%4=1 := by rw [Int.add_emod, int_even_square_mod4 y hyeven]; decide
    rw [hk, Int.mul_emod, hq4] at hs4
    have hk4 : k%4=3 := by
      have hm : k%4=0 ∨ k%4=1 ∨ k%4=2 ∨ k%4=3 := by omega
      rcases hm with hm|hm|hm|hm <;> simp [hm] at hs4 ⊢
    have hkcast : (k.toNat : Int)=k := Int.toNat_of_nonneg (by omega)
    have hkn : k.toNat%4=3 := by omega
    have hknlt : k.toNat<q := (Int.toNat_lt (by omega)).2 hklt
    apply ih k.toNat hknlt hkn y
    rw [hkcast]
    exact ⟨(q:Int), by rw [hk]; grind⟩

-- This elementary Bezout identity is proved from the recursive gcd in Lean core.
private theorem bezout (a b : Nat) : ∃ u v : Int, (Nat.gcd a b : Int)=u*(a:Int)+v*(b:Int) := by
  induction a using Nat.strongRecOn generalizing b with
  | ind a ih =>
    by_cases ha : a=0
    · subst a
      exact ⟨0,1,by simp⟩
    · have hlt : b%a<a := Nat.mod_lt _ (by omega)
      obtain ⟨u,v,hh⟩ := ih (b%a) hlt a
      have hm := congrArg (fun z : Nat => (z:Int)) (Nat.mod_add_div b a)
      simp only [Int.natCast_add, Int.natCast_mul] at hm
      refine ⟨v-u*((b/a:Nat):Int),u,?_⟩
      rw [Nat.gcd_rec]
      grind

-- Only the divisor definition of primality is needed; no imported number theory.
def Prime3 (p : Nat) : Prop := p%4=3 ∧ ∀ d : Nat, d∣p → d=1 ∨ d=p

private theorem mul_mod4_three (a b : Nat) (h : a*b%4=3) :
    (a%4=3 ∧ b%4=1) ∨ (a%4=1 ∧ b%4=3) := by
  rw [Nat.mul_mod] at h
  have ha : a%4=0 ∨ a%4=1 ∨ a%4=2 ∨ a%4=3 := by omega
  have hb : b%4=0 ∨ b%4=1 ∨ b%4=2 ∨ b%4=3 := by omega
  rcases ha with ha|ha|ha|ha <;> rcases hb with hb|hb|hb|hb <;> simp_all

private theorem prime3_factor (q : Nat) (hq : q%4=3) : ∃ p, Prime3 p ∧ p∣q := by
  classical
  induction q using Nat.strongRecOn with
  | ind q ih =>
    by_cases hp : Prime3 q
    · exact ⟨q,hp,Nat.dvd_refl q⟩
    · have hn : ¬ ∀ d : Nat, d∣q → d=1 ∨ d=q := fun h => hp ⟨hq,h⟩
      obtain ⟨d,hd⟩ := Classical.not_forall.mp hn
      have hdvd : d∣q := by
        by_cases h : d∣q
        · exact h
        · exact False.elim (hd (fun h' => False.elim (h h')))
      have hd1 : d≠1 := fun h => hd (fun _ => Or.inl h)
      have hdq : d≠q := fun h => hd (fun _ => Or.inr h)
      have hqpos : 0<q := by omega
      have hdpos : 0<d := by
        by_cases h : d=0
        · subst d; have := Nat.eq_zero_of_zero_dvd hdvd; omega
        · omega
      have hdlt : d<q := by have := Nat.le_of_dvd hqpos hdvd; omega
      obtain ⟨e,he⟩ := hdvd
      have hepos : 0<e := by
        by_cases h : e=0
        · simp [h] at he; omega
        · omega
      have he_dvd : e∣q := ⟨d,by rw [he]; exact Nat.mul_comm _ _⟩
      have helt : e<q := by
        have hl := Nat.mul_lt_mul_of_pos_right (show 1<d by omega) hepos
        simp [← he] at hl
        exact hl
      have hmul : d*e%4=3 := by rw [← he]; exact hq
      rcases mul_mod4_three d e hmul with h|h
      · obtain ⟨p,hp,hpd⟩ := ih d hdlt h.1
        exact ⟨p,hp,Nat.dvd_trans hpd ⟨e,he⟩⟩
      · obtain ⟨p,hp,hpd⟩ := ih e helt h.2
        exact ⟨p,hp,Nat.dvd_trans hpd he_dvd⟩

private theorem prime3_coprime {p a : Nat} (hp : Prime3 p) (h : ¬ p∣a) : Nat.Coprime p a := by
  rcases hp.2 (p.gcd a) (Nat.gcd_dvd_left p a) with h1|h1
  · exact h1
  · exact False.elim (h (h1 ▸ Nat.gcd_dvd_right p a))

-- A prime p = 3 mod 4 dividing a sum of squares divides both entries.
theorem prime3_divides_norm {p x y : Nat} (hp : Prime3 p) (h : p∣x*x+y*y) : p∣x ∧ p∣y := by
  have hp_y : p∣y := by
    by_cases hy : p∣y
    · exact hy
    · have hc : Nat.Coprime p y := prime3_coprime hp hy
      obtain ⟨u,v,huv⟩ := bezout p y
      have hbez : (1:Int)=u*(p:Int)+v*(y:Int) := by
        rw [show p.gcd y=1 from hc] at huv
        simpa using huv
      obtain ⟨k,hk⟩ := h
      have hkI := congrArg (fun z : Nat => (z:Int)) hk
      simp only [Int.natCast_add, Int.natCast_mul] at hkI
      have hroot : (p:Int) ∣ (v*(x:Int))*(v*(x:Int))+1 := by
        refine ⟨v*v*(k:Int)+u*(1+v*(y:Int)),?_⟩
        grind
      exact False.elim (no_root_neg_one p hp.1 (v*(x:Int)) hroot)
  have hy2 : p∣y*y := Nat.dvd_trans hp_y (Nat.dvd_mul_right _ _)
  have hx2 : p∣x*x := (Nat.dvd_add_iff_left hy2).mpr h
  have hp_x : p∣x := by
    by_cases hx : p∣x
    · exact hx
    · exact (prime3_coprime hp hx).dvd_of_dvd_mul_right hx2
  exact ⟨hp_x,hp_y⟩

-- A factor q = 3 mod 4 cannot have all its 3 mod 4 prime divisors
-- absent from the complementary factor c in a sum of two squares.
theorem norm_factor_three (q c x y : Nat) (hq : q%4=3)
    (he : x*x+y*y=q*c) (hc : ∀ p, Prime3 p → p∣q → ¬ p∣c) : False := by
  induction q using Nat.strongRecOn generalizing x y with
  | ind q ih =>
    obtain ⟨p,hp,hpd⟩ := prime3_factor q hq
    have hp0 : 0<p := by have := hp.1; omega
    have hp1 : 1<p := by have := hp.1; omega
    have hpn : p∣x*x+y*y := by rw [he]; exact Nat.dvd_trans hpd (Nat.dvd_mul_right _ _)
    obtain ⟨⟨a,ha⟩,⟨b,hb⟩⟩ := prime3_divides_norm hp hpn
    have hn : x*x+y*y=(p*p)*(a*a+b*b) := by grind
    have hpd2 : p*p∣q*c := ⟨a*a+b*b,by rw [← he]; exact hn⟩
    have hcop := prime3_coprime hp (hc p hp hpd)
    have hcop2 : Nat.Coprime (p*p) c := hcop.mul_left hcop
    have hqpd := hcop2.dvd_of_dvd_mul_right hpd2
    obtain ⟨r,hr⟩ := hqpd
    have hr0 : 0<r := by
      by_cases h : r=0
      · simp [h] at hr; omega
      · omega
    have hpp : 1<p*p := by
      have hm := Nat.mul_lt_mul_of_pos_right hp1 hp0
      exact Nat.lt_trans hp1 (by simpa using hm)
    have hrlt : r<q := by
      have hm := Nat.mul_lt_mul_of_pos_right hpp hr0
      simp [← hr] at hm
      exact hm
    have hp4 : p*p%4=1 := by rw [square_mod4]; have := hp.1; omega
    have hr4 : r%4=3 := by
      rw [hr,Nat.mul_mod,hp4] at hq
      simpa using hq
    have he2 : a*a+b*b=r*c := by
      apply Nat.mul_left_cancel (Nat.mul_pos hp0 hp0)
      calc
        p*p*(a*a+b*b) = x*x+y*y := hn.symm
        _ = q*c := he
        _ = p*p*(r*c) := by rw [hr]; grind
    apply ih r hrlt a b hr4 he2
    intro p' hp' hp'd
    exact hc p' hp' (Nat.dvd_trans hp'd ⟨p*p,by rw [hr]; grind⟩)

private theorem factor_two (n : Nat) (hn : 0<n) :
    ∃ b q : Nat, q%2=1 ∧ n=2^b*q := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hodd : n%2=1
    · exact ⟨0,n,hodd,by simp⟩
    · have h : n=2*(n/2) := by omega
      obtain ⟨b,q,hq,hb⟩ := ih (n/2) (by omega) (by omega)
      refine ⟨b+1,q,hq,?_⟩
      rw [Nat.pow_succ]
      grind

private theorem sum_square_mod4 (x y : Nat) : (x*x+y*y)%4 = x%2+y%2 := by
  rw [Nat.add_mod,square_mod4,square_mod4]
  omega

private theorem pow_two_four (b : Nat) (hb : 2≤b) : 2^b=4*2^(b-2) := by
  have h : b=(b-2)+2 := by omega
  calc
    2^b = 2^((b-2)+2) := congrArg (fun z : Nat => 2^z) h
    _ = 4*2^(b-2) := by rw [Nat.pow_add]; grind

-- The odd part of a nonzero sum of two squares is always 1 mod 4.
theorem odd_part_norm (b d x y : Nat) (hd : d%2=1) (he : x*x+y*y=2^b*d) : d%4=1 := by
  induction b using Nat.strongRecOn generalizing x y with
  | ind b ih =>
    by_cases hb0 : b=0
    · subst b
      simp at he
      have h := sum_square_mod4 x y
      rw [he] at h
      omega
    · by_cases hb1 : b=1
      · subst b
        simp at he
        have hs4 := sum_square_mod4 x y
        rw [he,Nat.mul_mod] at hs4
        have hd4 : d%4=1 ∨ d%4=3 := by omega
        have hs4' : x%2+y%2=2 := by rcases hd4 with h|h <;> simp [h] at hs4 <;> omega
        have hx : x%2=1 := by omega
        have hy : y%2=1 := by omega
        have h8 : (x*x+y*y)%8=2 := by rw [Nat.add_mod,odd_square_mod8 x hx,odd_square_mod8 y hy]
        rw [he,Nat.mul_mod] at h8
        have hd8 : d%8=1 ∨ d%8=3 ∨ d%8=5 ∨ d%8=7 := by omega
        rcases hd8 with h|h|h|h <;> simp [h] at h8 <;> omega
      · have hb : 2≤b := by omega
        have hp := pow_two_four b hb
        have hs4 := sum_square_mod4 x y
        rw [he,hp] at hs4
        have h4 : (4*2^(b-2)*d)%4=0 := by
          rw [show 4*2^(b-2)*d=4*(2^(b-2)*d) by grind]; simp
        rw [h4] at hs4
        have hx : x=2*(x/2) := by omega
        have hy : y=2*(y/2) := by omega
        have hn : x*x+y*y=4*((x/2)*(x/2)+(y/2)*(y/2)) := by grind
        have he2 : (x/2)*(x/2)+(y/2)*(y/2)=2^(b-2)*d := by
          apply Nat.mul_left_cancel (show 0<4 by decide)
          rw [← hn,he,hp]; grind
        exact ih (b-2) (by omega) (x/2) (y/2) he2

-- This is the centered Diophantine equation for M = 12*k+3.
theorem no_centered (k s t : Nat)
    (he : s*s=(4*k+1)*(3*t*t+(6*k+1)*(6*k+2))) : False := by
  let n : Nat := 6*k+1
  let m : Nat := 4*k+1
  let c : Nat := 2*t*t+m*n
  have hmn : 3*m=2*n+1 := by dsimp [n,m]; omega
  have hm4 : m%4=1 := by dsimp [m]; omega
  have hn2 : n%2=1 := by dsimp [n]; omega
  have hm2 : m%2=1 := by omega
  have hN : s*s+t*t=(n+1)*c := by
    dsimp [n,m,c]
    grind
  have hc2 : c%2=1 := by
    dsimp [c]
    rw [Nat.add_mod,show (2*t*t)%2=0 by rw [show 2*t*t=2*(t*t) by grind]; simp,
      Nat.mul_mod m n 2,hm2,hn2]
  obtain ⟨b,q,hq,hfact⟩ := factor_two (n+1) (by omega)
  have hb : 1≤b := by
    by_cases h : b=0
    · simp [h] at hfact
      omega
    · omega
  have hNorm : s*s+t*t=2^b*(q*c) := by rw [hN,hfact]; grind
  have hqc2 : (q*c)%2=1 := by rw [Nat.mul_mod,hq,hc2]
  have hqc4 := odd_part_norm b (q*c) s t hqc2 hNorm
  have hc4 : c%4=3 := by
    have hs4 := sum_square_mod4 s t
    by_cases h1 : b=1
    · have hnf : n+1=2*q := by simpa [h1] using hfact
      have hn4 : n%4=1 := by omega
      rw [hNorm,Nat.mul_mod,hqc4] at hs4
      simp [h1] at hs4
      have ht2 : t%2=1 := by omega
      dsimp [c]
      rw [show 2*t*t=2*(t*t) by grind,Nat.add_mod,Nat.mul_mod 2 (t*t) 4,
        square_mod4,ht2,Nat.mul_mod m n 4,hm4,hn4]
    · have hp := pow_two_four b (by omega)
      have hn4z : (n+1)%4=0 := by
        rw [hfact,hp,show 4*2^(b-2)*q=4*(2^(b-2)*q) by grind]
        simp
      have hn4 : n%4=3 := by omega
      rw [hNorm,hp,show 4*2^(b-2)*(q*c)=4*(2^(b-2)*(q*c)) by grind] at hs4
      simp at hs4
      have ht2 : t%2=0 := by omega
      dsimp [c]
      rw [show 2*t*t=2*(t*t) by grind,Nat.add_mod,Nat.mul_mod 2 (t*t) 4,
        square_mod4,ht2,Nat.mul_mod m n 4,hm4,hn4]
  have hq4 : q%4=3 := by
    rw [Nat.mul_mod,hc4] at hqc4
    have h : q%4=1 ∨ q%4=3 := by omega
    rcases h with h|h <;> simp [h] at hqc4 ⊢
  have hNorm' : s*s+t*t=q*(2^b*c) := by rw [hNorm]; grind
  apply norm_factor_three q (2^b*c) s t hq4 hNorm'
  intro p hp hpd hpc
  have hp0 : 0<p := by have := hp.1; omega
  have hp1 : 1<p := by have := hp.1; omega
  have hp2 : ¬ p∣2 := by
    intro h
    have := Nat.le_of_dvd (show 0<2 by decide) h
    have := hp.1
    omega
  have hcop := (prime3_coprime hp hp2).pow_right b
  have hpc' : p∣c := hcop.dvd_of_dvd_mul_left hpc
  have hpnorm : p∣s*s+t*t := by rw [hNorm']; exact Nat.dvd_trans hpd (Nat.dvd_mul_right _ _)
  have hpt : p∣t := (prime3_divides_norm hp hpnorm).2
  have hpt2 : p∣2*t*t := Nat.dvd_trans hpt (Nat.dvd_mul_left _ _)
  have hpmn : p∣m*n := (Nat.dvd_add_iff_right hpt2).mpr hpc'
  have hpn1 : p∣n+1 := by rw [hfact]; exact Nat.dvd_trans hpd (Nat.dvd_mul_left _ _)
  have hpn : ¬ p∣n := by
    intro h
    have h1 := Nat.dvd_sub hpn1 h
    have h1' : p∣1 := by simpa using h1
    have := Nat.le_of_dvd (show 0<1 by decide) h1'
    omega
  have hpm := (prime3_coprime hp hpn).dvd_of_dvd_mul_right hpmn
  have hp2n1 : p∣2*n+1 := by rw [← hmn]; exact Nat.dvd_trans hpm (Nat.dvd_mul_left _ _)
  have hp2n2 : p∣2*(n+1) := Nat.dvd_trans hpn1 (Nat.dvd_mul_left _ _)
  have h1 := Nat.dvd_sub hp2n2 hp2n1
  have h1' : p∣1 := by
    rw [show 2*(n+1)-(2*n+1)=1 by omega] at h1
    exact h1
  have := Nat.le_of_dvd (show 0<1 by decide) h1'
  omega

-- Exactly the sum of M consecutive natural-number squares from a^2.
def sumSquares (a : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => sumSquares a m+(a+m)*(a+m)

-- Polynomial identity with no truncated subtraction in Nat.
theorem six_sumSquares (a M : Nat) :
    6*sumSquares a M+6*a*M+3*M*M = 6*M*a*a+6*a*M*M+2*M*M*M+M := by
  induction M with
  | zero => simp [sumSquares]
  | succ m ih => rw [sumSquares]; grind

theorem centered_sum (a n : Nat) :
    3*sumSquares a (2*n+1)=(2*n+1)*(3*(a+n)*(a+n)+n*(n+1)) := by
  have h := six_sumSquares a (2*n+1)
  grind

-- The literal original problem, with stronger quantifiers allowing zero a,s.
theorem no_square_sum_mod12 (M a s : Nat) (hM : M%12=3) : sumSquares a M ≠ s*s := by
  intro he
  let k := M/12
  have hMk : M=12*k+3 := by dsimp [k]; omega
  have h := centered_sum a (6*k+1)
  rw [show 2*(6*k+1)+1=M by omega,he] at h
  apply no_centered k s (a+(6*k+1))
  grind

end ConsecutiveSquaresMod12

#print axioms ConsecutiveSquaresMod12.no_root_neg_one
#print axioms ConsecutiveSquaresMod12.prime3_divides_norm
#print axioms ConsecutiveSquaresMod12.norm_factor_three
#print axioms ConsecutiveSquaresMod12.odd_part_norm
#print axioms ConsecutiveSquaresMod12.no_centered
#print axioms ConsecutiveSquaresMod12.six_sumSquares
#print axioms ConsecutiveSquaresMod12.centered_sum
#print axioms ConsecutiveSquaresMod12.no_square_sum_mod12
