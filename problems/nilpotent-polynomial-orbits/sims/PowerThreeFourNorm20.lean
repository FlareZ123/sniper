import PowerThreeFourCore20

namespace PowerThreeFourFull20

theorem pow3_odd (v : Nat) : (3:Nat)^v%2=1 := by
  rw [Nat.pow_mod]
  simp

theorem pow3_even_mod8 (v : Nat) (hv : v%2=0) : (3:Nat)^v%8=1 := by
  have he : v=2*(v/2) := by omega
  calc
    (3:Nat)^v%8 = (3:Nat)^(2*(v/2))%8 := congrArg (fun n : Nat => (3:Nat)^n%8) he
    _ = 1 := by rw [Nat.pow_mul,Nat.pow_mod]; simp

theorem coprime_two (m : Nat) (h : m%2=1) : m.Coprime 2 := by
  rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_comm m 2,Nat.gcd_rec,h]
  decide

-- Use the free four-cycles and three-cycles directly on composite moduli.
-- No primality or factorization assumptions occur in this lemma.
theorem exceptional_even_sign (v : Nat) (k : Int) (hv : v%2=0) (hk : k≠0)
    (hb : (1+6*k) ∣ -(3:Int)^v-1)
    (hd : (2*(3*k-1)) ∣ -(3:Int)^v-3) : False := by
  let b := (1+6*k).natAbs
  let d := (3*k-1).natAbs
  have hbpos : 0<b := by dsimp [b]; omega
  have hdpos : 0<d := by dsimp [d]; omega
  have hbodd : b%2=1 := by dsimp [b]; omega
  have hd3 : d%3≠0 := by dsimp [d]; omega
  have hB := Int.natAbs_dvd_natAbs.mpr hb
  have hD := Int.natAbs_dvd_natAbs.mpr hd
  have hpow : (0:Int)≤(3:Int)^v := Int.pow_nonneg (by decide)
  have hp1 : (-(3:Int)^v-1).natAbs=(3:Nat)^v+1 := by
    have he : -(3:Int)^v-1=-((3:Int)^v+1) := by omega
    rw [he,Int.natAbs_neg]
    have he' : (3:Int)^v+1 = ((3:Nat)^v+1 : Nat) := by simp
    rw [he']; exact Int.natAbs_natCast _
  have hp3 : (-(3:Int)^v-3).natAbs=(3:Nat)^v+3 := by
    have he : -(3:Int)^v-3=-((3:Int)^v+3) := by omega
    rw [he,Int.natAbs_neg]
    have he' : (3:Int)^v+3 = ((3:Nat)^v+3 : Nat) := by simp
    rw [he']; exact Int.natAbs_natCast _
  rw [hp1] at hB
  rw [hp3,Int.natAbs_mul] at hD
  change b ∣ (3:Nat)^v+1 at hB
  change 2*d ∣ (3:Nat)^v+3 at hD
  let w := (3:Nat)^(v/2)
  have hw : w%2=1 := pow3_odd _
  have hsq : (3:Nat)^v=w*w := by
    have he : v=2*(v/2) := by omega
    calc
      (3:Nat)^v = 3^(2*(v/2)) := congrArg (fun n : Nat => (3:Nat)^n) he
      _ = _ := by rw [Nat.mul_comm,Nat.pow_mul]; simp [w,Nat.pow_succ]
  rw [hsq] at hB
  have hb4 := OrbitCycle20.square_neg_one_residue b w hbpos hbodd hB
  have hmod8 : ((3:Nat)^v+3)%8=4 := by
    rw [Nat.add_mod,pow3_even_mod8 v hv]
  have hd4 : d%4≠0 := by
    intro h
    obtain ⟨j,hj⟩ := Nat.dvd_of_mod_eq_zero h
    have hh : 8 ∣ (3:Nat)^v+3 := by
      apply Nat.dvd_trans _ hD
      exact ⟨j,by omega⟩
    have := Nat.mod_eq_zero_of_dvd hh
    omega
  let m := if d%2=0 then d/2 else d
  have hmpos : 0<m := by dsimp [m]; split <;> omega
  have hmodd : m%2=1 := by dsimp [m]; split <;> omega
  have hm3 : m%3≠0 := by dsimp [m]; split <;> omega
  have hmd : m∣d := by
    dsimp [m]; split
    · exact ⟨2,by omega⟩
    · exact Nat.dvd_refl _
  let x := (w-1)/2
  have hwpos : 0<w := Nat.pow_pos (a:=3) (by decide)
  have hx : w=2*x+1 := by dsimp [x]; omega
  have hQ : (3:Nat)^v+3=4*(x*x+x+1) := by rw [hsq,hx]; grind
  have hmd' : m ∣ (3:Nat)^v+3 := Nat.dvd_trans hmd (Nat.dvd_trans (Nat.dvd_mul_left d 2) hD)
  rw [hQ] at hmd'
  have hcop : m.Coprime 4 := (coprime_two m hmodd).pow_right 2
  have hroot := hcop.dvd_of_dvd_mul_left hmd'
  have hmres := OrbitCycle20.cube_root_residue m x hmpos hm3 hroot
  by_cases hkpos : 0<k
  · have hbval : b= (1+6*k).toNat := by dsimp [b]; omega
    have hdval : d= (3*k-1).toNat := by dsimp [d]; omega
    have hke : k%2=0 := by omega
    have hdo : d%2=1 := by omega
    have hmval : m=d := by simp [m,hdo]
    omega
  · have hbval : b= (-(1+6*k)).toNat := by dsimp [b]; omega
    have hdval : d= (-(3*k-1)).toNat := by dsimp [d]; omega
    have hko : k%2=1 := by omega
    have hde : d%2=0 := by omega
    have hmval : m=d/2 := by simp [m,hde]
    omega


-- A normalized first-hit orbit, with the exponent information supplied by
-- divisibility of differences in the original integer-polynomial orbit.
structure NormalFour (p : P) (r : Int) where
  d : Int
  a : Int
  b : Int
  S : Int
  g : P
  hd : d≠0
  da : a≠0
  a1 : a≠1
  b1 : b≠1
  Sa : S≠a
  S0 : S≠0
  S1 : S≠1
  hr : 0<r
  d_dvd : d∣r
  da_dvd : (d*a)∣r
  rS : -r=d*S
  y1 : p.eval r=r+d
  y2 : p.eval (r+d)=r+d*a
  y3 : p.eval (r+d*a)=r+d*b
  y4 : p.eval (r+d*b)=0
  gn : g=normP p r d
  g0 : g.eval 0=1
  g1 : g.eval 1=a
  ga : g.eval a=b
  gb : g.eval b=S

-- Use Nonempty rather than a function returning data: no nonconstructive
-- selection from a divisibility proof is needed.
theorem normal_four (p : P) (r : Int) (hr : 0<r) (h : FirstHit p r 4) :
    Nonempty (NormalFour p r) := by
  let d := p.eval r-r
  have hy1 : p.eval r=r+d := by dsimp [d]; omega
  have h01 := first_hit_distinct p r 4 h 0 1 (by decide) (by decide)
  change r≠p.eval r at h01
  have hd : d≠0 := by dsimp [d]; omega
  have h2 := iter_step_dvd p r 2
  obtain ⟨a,ha⟩ := h2
  change p.eval (p.eval r)-r=d*a at ha
  have h3 := iter_step_dvd p r 3
  obtain ⟨b,hb⟩ := h3
  change p.eval (p.eval (p.eval r))-r=d*b at hb
  have h4 := iter_step_dvd p r 4
  rw [h.2.1,Int.zero_sub] at h4
  change d∣-r at h4
  obtain ⟨S,hS⟩ := h4
  have hy2 : p.eval (r+d)=r+d*a := by rw [←hy1]; omega
  have hy3 : p.eval (r+d*a)=r+d*b := by rw [←hy2,←hy1]; omega
  have hy4 : p.eval (r+d*b)=0 := by
    have he := h.2.1
    change p.eval (p.eval (p.eval (p.eval r)))=0 at he
    rw [hy1,hy2,hy3] at he
    exact he
  have hda : (d*a)∣r := by
    have he := iter_step_dvd (p.comp p) r 2
    change (p.comp p).eval r-r ∣ (p.comp p).eval ((p.comp p).eval r)-r at he
    simp only [eval_comp] at he
    rw [ha] at he
    have he4 := h.2.1
    change p.eval (p.eval (p.eval (p.eval r)))=0 at he4
    rw [he4,Int.zero_sub,Int.dvd_neg] at he
    exact he
  have h02 := first_hit_distinct p r 4 h 0 2 (by decide) (by decide)
  change r≠p.eval (p.eval r) at h02
  have h12 := first_hit_distinct p r 4 h 1 2 (by decide) (by decide)
  change p.eval r≠p.eval (p.eval r) at h12
  have h13 := first_hit_distinct p r 4 h 1 3 (by decide) (by decide)
  change p.eval r≠p.eval (p.eval (p.eval r)) at h13
  have h24 := first_hit_distinct p r 4 h 2 4 (by decide) (by decide)
  rw [h.2.1] at h24
  change p.eval (p.eval r)≠0 at h24
  have h14 := first_hit_distinct p r 4 h 1 4 (by decide) (by decide)
  rw [h.2.1] at h14
  change p.eval r≠0 at h14
  have ha0 : a≠0 := by intro he; rw [he,Int.mul_zero] at ha; omega
  have ha1 : a≠1 := by intro he; rw [he,Int.mul_one] at ha; omega
  have hb1 : b≠1 := by intro he; rw [he,Int.mul_one] at hb; omega
  have hSa : S≠a := by intro he; rw [he] at hS; omega
  have hS0 : S≠0 := by intro he; rw [he,Int.mul_zero] at hS; omega
  have hS1 : S≠1 := by intro he; rw [he,Int.mul_one] at hS; omega
  let g := normP p r d
  have hg0 : g.eval 0=1 := by simp [g,normP]
  have hg1 : g.eval 1=a := by
    have he := norm_eval p r d 1 hy1
    rw [Int.mul_one,hy2] at he
    apply (Int.mul_eq_mul_left_iff hd).mp
    change d*(normP p r d).eval 1=d*a
    omega
  have hga : g.eval a=b := by
    have he := norm_eval p r d a hy1
    rw [hy3] at he
    apply (Int.mul_eq_mul_left_iff hd).mp
    change d*(normP p r d).eval a=d*b
    omega
  have hgb : g.eval b=S := by
    have he := norm_eval p r d b hy1
    rw [hy4] at he
    apply (Int.mul_eq_mul_left_iff hd).mp
    change d*(normP p r d).eval b=d*S
    omega
  exact ⟨⟨d,a,b,S,g,hd,ha0,ha1,hb1,hSa,hS0,hS1,hr,Int.dvd_neg.mp ⟨S,hS⟩,hda,hS,
    hy1,hy2,hy3,hy4,rfl,hg0,hg1,hga,hgb⟩⟩

-- A bound needed in both normalization and sufficiency.
theorem off_large (a k : Int) (ha : 3≤a.natAbs) (hk : k≠0) : 5≤(off a k).natAbs := by
  have hq : 2≤(a-1).natAbs := by omega
  have hka : 1≤k.natAbs := by omega
  have he : (a*(a-1)*k).natAbs=a.natAbs*(a-1).natAbs*k.natAbs := by simp [Int.natAbs_mul]
  have hmul : 6≤a.natAbs*(a-1).natAbs*k.natAbs := by
    have h1 := Nat.mul_le_mul ha hq
    have h2 := Nat.mul_le_mul h1 hka
    simpa using h2
  have htri := Int.natAbs_sub_le (off a k) 1
  have hOff : off a k-1=a*(a-1)*k := by simp [off]; omega
  rw [hOff,he] at htri
  omega

-- a=-1 forces the 3-residue orbit 0 -> 1 -> 2, which cannot first
-- reach a multiple of 3 after two more transitions.
theorem unit_a_impossible (g : P) (a b S : Int) (ha : a= -1) (hS : 3∣S)
    (hg0 : g.eval 0=1) (hg1 : g.eval 1=a) (hga : g.eval a=b) (hgb : g.eval b=S) : False := by
  have hSmod := Int.emod_eq_zero_of_dvd hS
  have hcases : b%3=0 ∨ b%3=1 ∨ b%3=(-1:Int)%3 := by omega
  rcases hcases with h|h|h
  · have he := eval_cong g b 0 3 (by omega)
    rw [hgb,hg0,hSmod] at he
    omega
  · have he := eval_cong g b 1 3 (by omega)
    rw [hgb,hg1,ha,hSmod] at he
    omega
  · have he := eval_cong g b a 3 (by rw [ha]; exact h)
    rw [hgb,hga,hSmod] at he
    omega

-- If the normalized displacement has a factor three, the affine mod-3
-- slope is -1. Dividing the two secants by a shows S/a=2 mod 3.
theorem nonunit_d_impossible (p : P) (r d a b S : Int) (hd : (3:Int)∣d)
    (ha : (3:Int)∣a) (ha0 : a≠0) (hSa : ∃ m : Int,S=a*(3*m))
    (h0 : (normP p r d).eval 0=1) (h1 : (normP p r d).eval 1=a)
    (h2 : (normP p r d).eval a=b) (h3 : (normP p r d).eval b=S) : False := by
  obtain ⟨u,hu⟩ := norm_secants p r d 1 0
  obtain ⟨v,hv⟩ := norm_secants p r d a 0
  obtain ⟨w,hw⟩ := norm_secants p r d b 1
  rw [h1,h0] at hu
  rw [h2,h0] at hv
  rw [h3,h1] at hw
  let l := (p.quot r).eval r
  change a-1=(1-0)*(l+d*u) at hu
  change b-1=(a-0)*(l+d*v) at hv
  change S-a=(b-1)*(l+d*w) at hw
  obtain ⟨m,hm⟩ := hSa
  have he : a*(3*m)=a*(1+(l+d*v)*(l+d*w)) := by grind
  have he' := (Int.mul_eq_mul_left_iff ha0).mp he
  have hdm := Int.emod_eq_zero_of_dvd hd
  have ham := Int.emod_eq_zero_of_dvd ha
  have hl : l%3=2 := by
    have hh : a-1=l+d*u := by omega
    have hm' := congrArg (fun z : Int => z%3) hh
    rw [Int.sub_emod,Int.add_emod,Int.mul_emod,hdm,ham] at hm'
    omega
  have hv' : (l+d*v)%3=2 := by rw [Int.add_emod,Int.mul_emod,hl,hdm]; simp
  have hw' : (l+d*w)%3=2 := by rw [Int.add_emod,Int.mul_emod,hl,hdm]; simp
  have hfinal := congrArg (fun z : Int => z%3) he'
  rw [Int.mul_emod,Int.add_emod,Int.mul_emod (l+d*v),hv',hw'] at hfinal
  omega


theorem int_dvd_abs_le {a b : Int} (hb : b≠0) (h : a∣b) : a.natAbs≤b.natAbs :=
  Nat.le_of_dvd (Int.natAbs_pos.mpr hb) (Int.natAbs_dvd_natAbs.mpr h)

theorem signed3_same_sign_or_neg {a b : Int} {s : Nat} (ha : Signed3 a s) (hb : Signed3 b s)
    (hne : a≠b) : b= -a := by
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> omega

theorem primitive_normalized {p : P} {v : Nat} (N : NormalFour p ((3:Int)^v)) :
    ∃ s : Nat, ∃ k c : Int, 0<s ∧ s<v ∧ Signed3 N.a s ∧ Signed3 N.S v ∧
      (N.d=1 ∨ N.d= -1) ∧ k≠0 ∧ N.b=off N.a k ∧ N.S=terminal N.a k c := by
  obtain ⟨k,c,hb,hS⟩ := newton_values N.g N.a N.b N.S N.g0 N.g1 N.ga N.gb
  have hk : k≠0 := by
    intro he
    rw [he] at hb
    simp [off] at hb
    exact N.b1 hb
  have haD : N.a∣(3:Int)^v := Int.dvd_trans (Int.dvd_mul_left _ _) N.da_dvd
  have hSD : N.S∣(3:Int)^v := Int.dvd_neg.mp ⟨N.d,by rw [N.rS]; grind⟩
  obtain ⟨s,hsv,ha⟩ := dvd_pow3_signed _ _ haD
  obtain ⟨n,hnv,hSn⟩ := dvd_pow3_signed _ _ hSD
  have haS : N.a∣N.S := by
    apply (Int.mul_dvd_mul_iff_left N.hd).mp
    rw [←N.rS,Int.dvd_neg]
    exact N.da_dvd
  have hsn := signed3_exponent_le ha hSn haS
  have hn : 0<n := by
    apply Nat.pos_of_ne_zero
    intro he
    have he' : s=0 := by omega
    rw [he'] at ha
    rw [he] at hSn
    have hSa := N.Sa
    have hS1 := N.S1
    have ha1 := N.a1
    rcases ha with ha|ha <;> rcases hSn with hSn|hSn <;> simp only [Int.pow_zero] at ha hSn <;> omega
  have hs : 0<s := by
    apply Nat.pos_of_ne_zero
    intro he
    rw [he] at ha
    have haunit : N.a= -1 := by
      have := N.a1
      rcases ha with ha|ha <;> simp only [Int.pow_zero] at ha <;> omega
    exact unit_a_impossible N.g N.a N.b N.S haunit (signed3_divides_three hSn hn) N.g0 N.g1 N.ga N.gb
  have hage := signed3_ge ha hs
  have hlt : s<n := by
    by_cases h : s<n
    · exact h
    exfalso
    have he : n=s := by omega
    rw [he] at hSn
    have heS := signed3_same_sign_or_neg ha hSn (Ne.symm N.Sa)
    have hq : (N.a-1)∣N.S-1 := by rw [hS]; exact terminal_q_dvd _ _ _
    have h2 : (N.a-1)∣(-2:Int) := by
      have hsum := Int.dvd_add hq (Int.dvd_refl (N.a-1))
      have hq' : N.S-1+(N.a-1)= -2 := by omega
      rwa [hq'] at hsum
    have hqle := int_dvd_abs_le (by decide : (-2:Int)≠0) h2
    have ha3 : N.a=3 := by omega
    have hB : off N.a k∣N.S-1 := by rw [hS]; exact terminal_b_dvd _ _ _
    have hB' : off N.a k∣(-4:Int) := by
      have hS4 : N.S-1= -4 := by omega
      rwa [hS4] at hB
    have hBlarge := off_large N.a k hage hk
    have hBle := int_dvd_abs_le (by decide : (-4:Int)≠0) hB'
    omega
  obtain ⟨j,hjv,hdj⟩ := dvd_pow3_signed _ _ N.d_dvd
  have hdunit : N.d=1 ∨ N.d= -1 := by
    by_cases hj : j=0
    · rw [hj] at hdj
      rcases hdj with h|h <;> simp only [Int.pow_zero] at h <;> omega
    · have hdiv := signed3_divides_three hdj (by omega)
      have hdiva := signed3_divides_three ha hs
      have hmore := signed3_factor_more ha hSn hlt
      have hg0 := N.g0
      have hg1 := N.g1
      have hga := N.ga
      have hgb := N.gb
      rw [N.gn] at hg0 hg1 hga hgb
      exact False.elim (nonunit_d_impossible p _ N.d N.a N.b N.S hdiv hdiva N.da hmore hg0 hg1 hga hgb)
  have hSv : Signed3 N.S v := by
    have hpow : (0:Int)≤(3:Int)^v := Int.pow_nonneg (by decide)
    have hrel := N.rS
    rcases hdunit with hd|hd
    · right; rw [hd,Int.one_mul] at hrel; omega
    · left; rw [hd,Int.neg_mul,Int.one_mul] at hrel; omega
  have he := signed3_exponent_eq hSn hSv rfl
  exact ⟨s,k,c,hs,by omega,ha,hSv,hdunit,hk,hb,hS⟩

end PowerThreeFourFull20
