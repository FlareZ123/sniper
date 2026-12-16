import PowerThreeFourNorm20

namespace PowerThreeFourFull20

def cubic (a k c : Int) : P := P.C 1+P.C (a-1)*P.X+
    P.C (k-1)*P.X*(P.X-P.C 1)+P.C c*P.X*(P.X-P.C 1)*(P.X-P.C a)

theorem cubic_eval (a k c z : Int) : (cubic a k c).eval z=
    1+(a-1)*z+(k-1)*z*(z-1)+c*z*(z-1)*(z-a) := by simp [cubic]

@[simp] theorem cubic_zero (a k c : Int) : (cubic a k c).eval 0=1 := by rw [cubic_eval]; simp
@[simp] theorem cubic_one (a k c : Int) : (cubic a k c).eval 1=a := by rw [cubic_eval]; simp; omega
@[simp] theorem cubic_a (a k c : Int) : (cubic a k c).eval a=off a k := by
  rw [cubic_eval]; simp [off]; grind
@[simp] theorem cubic_b (a k c : Int) : (cubic a k c).eval (off a k)=terminal a k c := by rw [cubic_eval]; rfl

theorem terminal_diff_dvd (a k c : Int) : (off a k-a)∣terminal a k c-a := by
  have h := diff_dvd (cubic a k c) a (off a k)
  rw [cubic_a,cubic_b] at h
  have h' := Int.dvd_add h (Int.dvd_refl (off a k-a))
  have he : terminal a k c-off a k+(off a k-a)=terminal a k c-a := by omega
  rwa [he] at h'

theorem pow_sub_one_dvd (a : Int) (n : Nat) : (a-1)∣a^n-1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Int.pow_succ]
    have he : a^n*a-1=(a^n-1)*a+(a-1) := by grind
    rw [he]
    exact Int.dvd_add (Int.dvd_mul_of_dvd_left ih) (Int.dvd_refl _)

theorem signed3_pow {a : Int} {s : Nat} (ha : Signed3 a s) (t : Nat) : Signed3 (a^t) (s*t) := by
  rcases ha with ha|ha
  · left; rw [ha,Int.pow_mul]
  · rw [ha,Int.neg_pow]
    by_cases h : t%2=0
    · left; rw [h,Int.pow_zero,Int.one_mul,Int.pow_mul]
    · have h' : t%2=1 := by omega
      right; rw [h',Int.pow_one,Int.pow_mul]; omega

theorem signed3_mul3 {a : Int} {n : Nat} (h : Signed3 a n) (l : Nat) : Signed3 (a*(3:Int)^l) (n+l) := by
  rcases h with h|h
  · left; rw [h,Int.pow_add]
  · right; rw [h,Int.pow_add,Int.neg_mul]

theorem signed3_div_pow_eq {a S : Int} {s v : Nat} (ha : Signed3 a s) (hS : Signed3 S v)
    (hs : 0<s) (hq : (a-1)∣S-1) : v=s*(v/s) ∧ (S=a^(v/s) ∨ S= -a^(v/s)) := by
  let t := v/s
  let l := v%s
  have hv : v=s*t+l := (Nat.div_add_mod v s).symm
  have hl : l<s := Nat.mod_lt _ hs
  have hpow := signed3_mul3 (signed3_pow ha t) l
  rw [←hv] at hpow
  have hsign : S=a^t*(3:Int)^l ∨ S= -(a^t*(3:Int)^l) := by
    rcases hS with hS|hS <;> rcases hpow with hpow|hpow <;> omega
  obtain ⟨e,he,heS⟩ : ∃ e : Int, (e=1∨e= -1)∧S=a^t*(e*(3:Int)^l) := by
    rcases hsign with h|h
    · exact ⟨1,Or.inl rfl,by rw [h,Int.one_mul]⟩
    · exact ⟨-1,Or.inr rfl,by rw [h]; grind⟩
  have hq' := Int.dvd_mul_of_dvd_left (c:=e*(3:Int)^l) (pow_sub_one_dvd a t)
  have hsub := Int.dvd_sub hq hq'
  have heq : S-1-(a^t-1)*(e*(3:Int)^l)=e*(3:Int)^l-1 := by grind
  rw [heq] at hsub
  have hl0 : l=0 := by
    by_cases h : l=0
    · exact h
    exfalso
    have hlpos : 0<l := by omega
    have h3l : 3≤(3:Nat)^l := Nat.pow_le_pow_right (n:=3) (by decide) hlpos
    have h3s : (3:Nat)^l*3≤(3:Nat)^s := by
      rw [←Nat.pow_succ]
      exact Nat.pow_le_pow_right (n:=3) (by decide) (by omega)
    have hla : ((3:Int)^l).natAbs=(3:Nat)^l := by simp [Int.natAbs_pow]
    have hapos : (0:Int)≤(3:Int)^l := Int.pow_nonneg (by decide)
    have hne : e*(3:Int)^l-1≠0 := by
      rcases he with he|he <;> rw [he] <;> omega
    have hlow := int_dvd_abs_le hne hsub
    have hupper := Int.natAbs_sub_le (e*(3:Int)^l) 1
    have hea : e.natAbs=1 := by rcases he with he|he <;> rw [he] <;> decide
    rw [Int.natAbs_mul,hea,hla,Nat.one_mul] at hupper
    have haq := Int.natAbs_add_le (a-1) 1
    have haq' : a-1+1=a := by omega
    rw [haq',signed3_abs ha] at haq
    omega
  have hv' : v=s*t := by omega
  refine ⟨hv',?_⟩
  rcases he with he|he
  · left; rw [he,hl0,Int.pow_zero,Int.one_mul,Int.mul_one] at heS; exact heS
  · right; rw [he,hl0,Int.pow_zero,Int.mul_one] at heS; rw [heS]; grind

theorem terminal_three_mod4 (k c : Int) : terminal 3 k c%4=3 := by
  have hkk : (k*(k-1))%2=0 := by
    rw [Int.mul_emod,Int.sub_emod]
    have he : k%2=0 ∨ k%2=1 := by omega
    rcases he with he|he <;> rw [he] <;> decide
  obtain ⟨u,hu⟩ := Int.dvd_of_emod_eq_zero hkk
  have h := terminal_minus_one 3 k c
  have he : terminal 3 k c = 1+2*(1+6*k)*(1+6*u+6*c*k*(3*k-1)) := by
    simp [off] at h
    grind
  rw [he]
  have ho : (1+6*k)%2=1 := by omega
  have hb : (1+6*u+6*c*k*(3*k-1))%2=1 := by
    have hterm : 6*c*k*(3*k-1)=6*(c*k*(3*k-1)) := by grind
    rw [hterm]; omega
  have hmod : ((1+6*k)*(1+6*u+6*c*k*(3*k-1)))%2=1 := by rw [Int.mul_emod,ho,hb]; decide
  have hval : 1+2*(1+6*k)*(1+6*u+6*c*k*(3*k-1))=1+2*((1+6*k)*(1+6*u+6*c*k*(3*k-1))) := by grind
  rw [hval]
  omega

theorem pow3_odd_mod4 (v : Nat) (hv : v%2=1) : (3:Int)^v%4=3 := by
  have he : v=2*(v/2)+1 := by omega
  have h : (3:Nat)^(2*(v/2))%4=1 := by rw [Nat.pow_mul,Nat.pow_mod]; simp
  have hn : (3:Nat)^v%4=3 := by
    calc
      (3:Nat)^v%4=(3:Nat)^(2*(v/2)+1)%4 := congrArg (fun n : Nat => (3:Nat)^n%4) he
      _ = 3 := by rw [Nat.pow_succ,Nat.mul_mod,h]
  have hp : (3:Int)^v=↑((3:Nat)^v) := by simp
  rw [hp]
  omega

-- At a=3 the sign is determined by the terminal equation, not merely by
-- divisibility by a-1. The exceptional even case uses the new cycle proof.
theorem terminal_three_negative_impossible (v : Nat) (k c : Int) (hk : k≠0)
    (h : terminal 3 k c= -(3:Int)^v) : False := by
  have hv : v%2=0 := by
    by_cases h' : v%2=0
    · exact h'
    exfalso
    have hv' : v%2=1 := by omega
    have hp := pow3_odd_mod4 v hv'
    have ht := terminal_three_mod4 k c
    rw [h] at ht
    omega
  have hb := terminal_b_dvd 3 k c
  rw [h] at hb
  change (1+6*k)∣-(3:Int)^v-1 at hb
  have hd := terminal_diff_dvd 3 k c
  rw [h] at hd
  have he : off 3 k-3=2*(3*k-1) := by simp [off]; grind
  rw [he] at hd
  exact exceptional_even_sign v k hv hk hb hd

theorem signed3_exponent_sign {a S : Int} {s v : Nat} (ha : Signed3 a s) (hS : Signed3 S v)
    (hs : 0<s) (k c : Int) (hk : k≠0) (hterm : S=terminal a k c) :
    v=s*(v/s) ∧ S=a^(v/s) := by
  have hq : (a-1)∣S-1 := by rw [hterm]; exact terminal_q_dvd _ _ _
  obtain ⟨hv,hsgn⟩ := signed3_div_pow_eq ha hS hs hq
  refine ⟨hv,?_⟩
  rcases hsgn with he|he
  · exact he
  exfalso
  have hp := pow_sub_one_dvd a (v/s)
  have h2 := Int.dvd_add hq hp
  have he' : S-1+(a^(v/s)-1)= -2 := by omega
  rw [he'] at h2
  have hqle := int_dvd_abs_le (by decide : (-2:Int)≠0) h2
  have hage := signed3_ge ha hs
  have ha3 : a=3 := by omega
  rw [ha3] at he hterm
  have hpow : (3:Int)^(v/s)=(3:Int)^v := by
    have hs1 : s=1 := by
      have hab := signed3_abs ha
      rw [ha3] at hab
      change 3=3^s at hab
      exact (Nat.pow_right_inj (a:=3) (n:=1) (by decide)).mp hab.symm
    have heq : v/s=v := by rw [hs1]; omega
    rw [heq]
  rw [hpow] at he
  exact terminal_three_negative_impossible v k c hk (hterm.symm.trans he)


def rep (a : Int) : Nat → Int
  | 0 => 0
  | t+1 => 1+a*rep a t

theorem rep_factor (a : Int) (t : Nat) : (a-1)*rep a t=a^t-1 := by
  induction t with
  | zero => simp [rep]
  | succ t ih => rw [rep,Int.pow_succ]; grind

theorem rep_parity (a : Int) (ha : a%2=1) (t : Nat) : rep a t%2=(t:Int)%2 := by
  induction t with
  | zero => simp [rep]
  | succ t ih => rw [rep,Int.add_emod,Int.mul_emod,ha,ih]; omega

theorem signed3_odd {a : Int} {s : Nat} (ha : Signed3 a s) : a%2=1 := by
  have hh := pow3_odd s
  have he : (3:Int)^s=↑((3:Nat)^s) := by simp
  rcases ha with ha|ha <;> rw [ha,he] <;> omega

theorem rep_terminal (a k c : Int) (t : Nat) (ha : a≠1)
    (h : terminal a k c=a^t) : rep a t=off a k*(1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1)) := by
  have h1 := rep_factor a t
  have h2 := terminal_minus_one a k c
  rw [h] at h2
  apply (Int.mul_eq_mul_left_iff (by omega : a-1≠0)).mp
  grind

theorem rep_adjacent (a k c : Int) (t : Nat) (ha0 : a≠0) (ha1 : a≠1)
    (h : terminal a k c=a^(t+1)) :
    rep a t=k*(a*k-1)*(1+(a-1)*(k-1+c*off a k)) := by
  have h1 := rep_terminal a k c (t+1) ha1 h
  rw [rep] at h1
  have he : off a k*(1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1))=
      1+a*(k*(a*k-1)*(1+(a-1)*(k-1+c*off a k))) := by
    simp [off]; grind
  rw [he] at h1
  apply (Int.mul_eq_mul_left_iff ha0).mp
  omega

theorem terminal_t_odd (a k c : Int) (t : Nat) (ha1 : a≠1) (ha : a%2=1)
    (h : terminal a k c=a^t) : t%2=1 := by
  have hh := rep_terminal a k c t ha1 h
  have hkk : (k*(k-1))%2=0 := by
    rw [Int.mul_emod,Int.sub_emod]
    have he : k%2=0∨k%2=1 := by omega
    rcases he with he|he <;> rw [he] <;> decide
  have hq : (a-1)%2=0 := by omega
  have hB : off a k%2=1 := by
    rw [off,Int.add_emod,Int.mul_emod,Int.mul_emod a,ha,hq]
    simp
  have hC : (1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1))%2=1 := by
    have he : 1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1)=
        1+a*(k*(k-1))+(a-1)*(c*a*k*(a*k-1)) := by grind
    rw [he,Int.add_emod,Int.add_emod 1,Int.mul_emod a,Int.mul_emod (a-1),ha,hkk,hq]
    simp
  have hp := rep_parity a ha t
  rw [hh,Int.mul_emod,hB,hC] at hp
  omega

-- No quotient three can occur for any signed odd base of magnitude >=3.
-- In fact the proof below does not need the base to be odd.
theorem quotient3_impossible (a k c : Int) (ha : 3≤a.natAbs) (hk : k≠0)
    (h : terminal a k c=a^3) : False := by
  have ha0 : a≠0 := by omega
  have ha1 : a≠1 := by omega
  have h2 := rep_adjacent a k c 2 ha0 ha1 h
  have hr2 : rep a 2=a+1 := by simp [rep]; omega
  rw [hr2] at h2
  have hd : k*(a*k-1)∣a+1 := ⟨_,h2⟩
  have hap : a+1≠0 := by omega
  have hle := int_dvd_abs_le hap hd
  have hka : k.natAbs≤1 := by
    by_cases h' : k.natAbs≤1
    · exact h'
    exfalso
    have hk2 : 2≤k.natAbs := by omega
    have hab := Int.natAbs_add_le a 1
    have hac := Int.natAbs_add_le (a*k-1) 1
    have he : a*k-1+1=a*k := by omega
    rw [he,Int.natAbs_mul] at hac
    rw [Int.natAbs_mul] at hle
    have hmul := Nat.mul_le_mul_left a.natAbs hk2
    have hmul' := Nat.mul_le_mul_right (a*k-1).natAbs hk2
    omega
  have hke : k=1∨k= -1 := by omega
  have h3 := rep_terminal a k c 3 ha1 h
  have hr3 : rep a 3=a*a+a+1 := by simp [rep]; grind
  rw [hr3] at h3
  have hB : off a k∣a*a+a+1 := ⟨_,h3⟩
  have hBlarge := off_large a k ha hk
  rcases hke with he|he
  · have hBsub := Int.dvd_sub hB (Int.dvd_refl (off a k))
    have hE : a*a+a+1-off a k=2*a := by rw [he,off]; grind
    rw [hE] at hBsub
    have hA := Int.dvd_mul_of_dvd_right (b:=a-1) hBsub
    have hBB : off a k∣2*off a k := Int.dvd_mul_left _ _
    have hD := Int.dvd_sub hBB hA
    have hE' : 2*off a k-(a-1)*(2*a)=2 := by rw [he,off]; grind
    rw [hE'] at hD
    have hsize := int_dvd_abs_le (by decide : (2:Int)≠0) hD
    omega
  · have hBsum := Int.dvd_add hB (Int.dvd_refl (off a k))
    have hE : a*a+a+1+off a k=2*(a+1) := by rw [he,off]; grind
    rw [hE] at hBsum
    have hA := Int.dvd_mul_of_dvd_right (b:=a-2) hBsum
    have hBB : off a k∣2*off a k := Int.dvd_mul_left _ _
    have hD := Int.dvd_add hBB hA
    have hE' : 2*off a k+(a-2)*(2*(a+1))= -2 := by rw [he,off]; grind
    rw [hE'] at hD
    have hsize := int_dvd_abs_le (by decide : (-2:Int)≠0) hD
    omega


def FourData (v s t : Nat) (a k c : Int) : Prop :=
    0<s ∧ 5≤t ∧ t%2=1 ∧ v=s*t ∧ Signed3 a s ∧ k≠0 ∧ terminal a k c=a^t

def OppSign (a e : Int) : Prop := (0<a ∧ e= -1) ∨ (a<0 ∧ e=1)

theorem sign_terminal {a : Int} {s t v : Nat} (ha : Signed3 a s) (ht : t%2=1) (hv : v=s*t) :
    (0<a ∧ a^t=(3:Int)^v) ∨ (a<0 ∧ a^t= -(3:Int)^v) := by
  have hpos : (0:Int)<(3:Int)^s := Int.pow_pos (by decide)
  rcases ha with he|he
  · left; refine ⟨by omega,?_⟩
    rw [he,hv,Int.pow_mul]
  · right; refine ⟨by omega,?_⟩
    rw [he,Int.neg_pow,ht,Int.pow_one,hv,Int.pow_mul]
    grind

-- The necessity theorem records the actual orbit, not just existence of a
-- terminal Diophantine equation.  In particular d is a unit with fixed sign.
theorem four_step_rigidity (v : Nat) (p : P) (h : FirstHit p ((3:Int)^v) 4) :
    ∃ (s t : Nat) (a k c e : Int), FourData v s t a k c ∧ OppSign a e ∧
      p.eval ((3:Int)^v)=(3:Int)^v+e ∧
      p.eval ((3:Int)^v+e)=(3:Int)^v+e*a ∧
      p.eval ((3:Int)^v+e*a)=(3:Int)^v+e*off a k ∧
      p.eval ((3:Int)^v+e*off a k)=0 := by
  have hr : (0:Int)<(3:Int)^v := Int.pow_pos (by decide)
  obtain ⟨N⟩ := normal_four p _ hr h
  obtain ⟨s,k,c,hs,hsv,ha,hS,hd,hk,hb,ht⟩ := primitive_normalized N
  obtain ⟨hv,hSa⟩ := signed3_exponent_sign ha hS hs k c hk ht
  let t:=v/s
  have hvt : v=s*t := hv
  have ht1 : 1<t := by
    by_cases h' : 1<t
    · exact h'
    exfalso
    have he : t=0∨t=1 := Nat.le_one_iff_eq_zero_or_eq_one.mp (Nat.le_of_not_gt h')
    rcases he with he|he <;> rw [he] at hvt <;> simp at hvt <;> omega
  have ha1 : N.a≠1 := N.a1
  have hodd := terminal_t_odd N.a k c t ha1 (signed3_odd ha) (ht.symm.trans hSa)
  have ht3 : t≠3 := by
    intro h'
    have he : terminal N.a k c=N.a^3 := by rw [←ht,hSa]; change N.a^t=N.a^3; rw [h']
    exact quotient3_impossible _ _ _ (signed3_ge ha hs) hk he
  have ht5 : 5≤t := by omega
  have hdata : FourData v s t N.a k c := ⟨hs,ht5,hodd,hvt,ha,hk,ht.symm.trans hSa⟩
  have hsgn := sign_terminal ha hodd hvt
  have hOpp : OppSign N.a N.d := by
    have hrel := N.rS
    rw [hSa] at hrel
    rcases hsgn with ⟨hp,he⟩|⟨hp,he⟩
    · left; refine ⟨hp,?_⟩
      rw [he] at hrel
      rcases hd with hd|hd
      · rw [hd,Int.one_mul] at hrel; omega
      · exact hd
    · right; refine ⟨hp,?_⟩
      rw [he] at hrel
      rcases hd with hd|hd
      · exact hd
      · rw [hd,Int.neg_mul,Int.one_mul,Int.neg_neg] at hrel; omega
  refine ⟨s,t,N.a,k,c,N.d,hdata,hOpp,N.y1,N.y2,?_,?_⟩
  · rw [←hb]; exact N.y3
  · rw [←hb]; exact N.y4

-- Construction of a genuine integer polynomial and exact first hit.
theorem four_step_construct (v s t : Nat) (a k c : Int) (h : FourData v s t a k c) :
    ∃ (p : P) (e : Int), FirstHit p ((3:Int)^v) 4 ∧ OppSign a e ∧
      p.eval ((3:Int)^v)=(3:Int)^v+e ∧
      p.eval ((3:Int)^v+e)=(3:Int)^v+e*a ∧
      p.eval ((3:Int)^v+e*a)=(3:Int)^v+e*off a k ∧
      p.eval ((3:Int)^v+e*off a k)=0 := by
  obtain ⟨hs,ht,hodd,hv,ha,hk,hterm⟩ := h
  let r := (3:Int)^v
  let S := a^t
  let b := off a k
  obtain ⟨e,he,hOpp,hS⟩ : ∃ e : Int, (e=1∨e= -1)∧OppSign a e∧e*S= -r := by
    rcases sign_terminal ha hodd hv with ⟨hp,hpow⟩|⟨hp,hpow⟩
    · exact ⟨-1,Or.inr rfl,Or.inl ⟨hp,rfl⟩,by dsimp [S,r]; rw [hpow]; grind⟩
    · exact ⟨1,Or.inl rfl,Or.inr ⟨hp,rfl⟩,by dsimp [S,r]; rw [hpow,Int.one_mul]⟩
  have he2 : e*e=1 := by rcases he with he|he <;> rw [he] <;> decide
  let g := cubic a k c
  let p := P.C r+P.C e*(g.comp (P.C e*(P.X-P.C r)))
  have hEval : ∀ z, p.eval (r+e*z)=r+e*g.eval z := by
    intro z
    simp [p]
    have heq : e*(r+e*z-r)=z := by grind
    rw [heq]
  have h1 : p.eval r=r+e := by
    have hh := hEval 0
    simpa [g] using hh
  have h2 : p.eval (r+e)=r+e*a := by
    have hh := hEval 1
    simpa [g] using hh
  have h3 : p.eval (r+e*a)=r+e*b := by
    simpa [g,b] using hEval a
  have h4 : p.eval (r+e*b)=0 := by
    have hh := hEval b
    have hg : g.eval b=S := by dsimp [g,b,S]; rw [cubic_b,hterm]
    rw [hg,hS] at hh
    omega
  have hSa : S.natAbs=(3:Nat)^v := signed3_abs (by rw [hv]; exact signed3_pow ha t)
  have hAa : a.natAbs=(3:Nat)^s := signed3_abs ha
  have hsv : s<v := by
    rw [hv]
    have h1 := Nat.mul_le_mul_left s (show 2≤t by omega)
    omega
  have hlt : a.natAbs<S.natAbs := by rw [hAa,hSa]; exact Nat.pow_lt_pow_right (by decide) hsv
  have haabs := signed3_ge ha hs
  have hS0 : S≠0 := by omega
  have hS1 : S≠1 := by omega
  have hSa' : S≠a := by intro hh; rw [hh] at hlt; omega
  have hSb : S≠b := by
    intro hh
    have hd := terminal_b_dvd a k c
    rw [hterm] at hd
    change b∣S-1 at hd
    rw [hh] at hd
    have hD := Int.dvd_sub (Int.dvd_refl b) hd
    have hEq : b-(b-1)=1 := by omega
    rw [hEq] at hD
    have hle := int_dvd_abs_le (by decide : (1:Int)≠0) hD
    have hB := off_large a k haabs hk
    change 5≤b.natAbs at hB
    omega
  have hnonzero : ∀ z, z≠S → r+e*z≠0 := by
    intro z hn hzero
    have hD : e*z=e*S := by omega
    have he0 : e≠0 := by omega
    exact hn ((Int.mul_eq_mul_left_iff he0).mp hD)
  have hr : r≠0 := by have hh := hnonzero 0 (Ne.symm hS0); simpa using hh
  have hr1 : r+e≠0 := by have hh := hnonzero 1 (Ne.symm hS1); simpa using hh
  have hr2 := hnonzero a (Ne.symm hSa')
  have hr3 := hnonzero b (Ne.symm hSb)
  have hhit : FirstHit p r 4 := by
    apply (four_hit_values p r).mpr
    rw [h1,h2,h3,h4]
    exact ⟨hr,hr1,hr2,hr3,rfl⟩
  exact ⟨p,e,hhit,hOpp,h1,h2,h3,h4⟩

-- The full source-equivalent iff, for every natural exponent (including 0).
theorem four_step_iff (v : Nat) : (∃ p : P, FirstHit p ((3:Int)^v) 4) ↔
    ∃ (s t : Nat) (a k c : Int), FourData v s t a k c := by
  constructor
  · rintro ⟨p,h⟩
    obtain ⟨s,t,a,k,c,e,hd,_,_,_,_,_⟩ := four_step_rigidity v p h
    exact ⟨s,t,a,k,c,hd⟩
  · rintro ⟨s,t,a,k,c,h⟩
    obtain ⟨p,e,h',_,_,_,_,_⟩ := four_step_construct v s t a k c h
    exact ⟨p,h'⟩

-- Literal coefficient-list form of the exact theorem.
theorem four_step_coeffs_iff (v : Nat) : (∃ cs : List Int,CoeffFirstHit cs ((3:Int)^v) 4) ↔
    ∃ (s t : Nat) (a k c : Int), FourData v s t a k c :=
  (firstHit_coeffs_iff _ _).symm.trans (four_step_iff v)

#print axioms firstHit_coeffs_iff
#print axioms first_hit_positive
#print axioms four_step_coeffs_iff
#print axioms normal_four
#print axioms newton_values
#print axioms exceptional_even_sign
#print axioms primitive_normalized
#print axioms signed3_exponent_sign
#print axioms terminal_t_odd
#print axioms quotient3_impossible
#print axioms four_step_rigidity
#print axioms four_step_construct
#print axioms four_step_iff
end PowerThreeFourFull20
