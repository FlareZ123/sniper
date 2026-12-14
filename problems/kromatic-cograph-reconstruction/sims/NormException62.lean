import Std
set_option warningAsError true
namespace NormException62

def norm (a b : Int) : Int := a*a-2*b*b

-- All finite residue pairs, checked by ordinary kernel reduction.
theorem residue_odd : ∀ a b : Fin 8,
    (a.val : Int) % 2 = 1 →
      norm a.val b.val % 8 = 1 ∨ norm a.val b.val % 8 = 7 := by decide

theorem residue_even : ∀ a b : Fin 8,
    (b.val : Int) % 2 = 1 →
      (2*(a.val : Int)*a.val - (b.val : Int)*b.val) % 8 = 1 ∨
      (2*(a.val : Int)*a.val - (b.val : Int)*b.val) % 8 = 7 := by decide

theorem residue_mod4 : ∀ a b : Fin 4,
    norm a.val b.val % 4 = 0 →
      a.val % 2 = 0 ∧ b.val % 2 = 0 := by decide

theorem residue_mod2 : ∀ a b : Fin 2,
    norm a.val b.val % 2 = a.val := by decide

theorem norm_mod (a b n : Int) :
    norm a b % n = norm (a % n) (b % n) % n := by
  unfold norm
  rw [Int.sub_emod, Int.mul_emod a a n, Int.mul_emod (2*b) b n,
    Int.mul_emod 2 b n]
  -- The right side has the same reduced residues.
  symm
  rw [Int.sub_emod, Int.mul_emod (a%n) (a%n) n,
    Int.mul_emod (2*(b%n)) (b%n) n,
    Int.mul_emod 2 (b%n) n]
  simp only [Int.emod_emod]

def residue (x : Int) (n : Nat) (hn : 0 < n) : Fin n :=
  ⟨(x % (n : Int)).toNat, (Int.toNat_lt (Int.emod_nonneg x (by omega))).mpr
    (Int.emod_lt_of_pos x (by omega))⟩

theorem residue_cast (x : Int) (n : Nat) (hn : 0 < n) :
    ((residue x n hn).val : Int) = x % (n : Int) := by
  exact Int.toNat_of_nonneg (Int.emod_nonneg x (by omega))

theorem odd_mod8 (a b : Int) (ha : a%2=1) : norm a b % 8 = 1 ∨ norm a b % 8 = 7 := by
  have h := residue_odd (residue a 8 (by decide)) (residue b 8 (by decide))
  rw [residue_cast, residue_cast] at h
  have hd : (2:Int) ∣ 8 := by decide
  have h' := Int.emod_emod_of_dvd a hd
  change a%8%2=1 → norm (a%8) (b%8)%8=1 ∨ norm (a%8) (b%8)%8=7 at h
  rw [h',ha] at h
  rw [norm_mod]
  exact h (by decide)

theorem even_mod8 (a b : Int) (hb : b%2=1) :
    (2*a*a-b*b)%8=1 ∨ (2*a*a-b*b)%8=7 := by
  have h := residue_even (residue a 8 (by decide)) (residue b 8 (by decide))
  rw [residue_cast, residue_cast] at h
  have hd : (2:Int) ∣ 8 := by decide
  have h' := Int.emod_emod_of_dvd b hd
  change b%8%2=1 → (2*(a%8)*(a%8)-(b%8)*(b%8))%8=1 ∨ (2*(a%8)*(a%8)-(b%8)*(b%8))%8=7 at h
  rw [h',hb] at h
  have he : (2*a*a-b*b)%8=(2*(a%8)*(a%8)-(b%8)*(b%8))%8 := by
    rw [Int.sub_emod, Int.mul_emod (2*a) a 8, Int.mul_emod 2 a 8, Int.mul_emod b b 8]
    symm
    rw [Int.sub_emod, Int.mul_emod (2*(a%8)) (a%8) 8, Int.mul_emod 2 (a%8) 8,
      Int.mul_emod (b%8) (b%8) 8]
    simp only [Int.emod_emod]
  rw [he]
  exact h (by decide)

theorem norm_div4_even (a b : Int) (h : norm a b % 4=0) : a%2=0 ∧ b%2=0 := by
  have h0 := residue_mod4 (residue a 4 (by decide)) (residue b 4 (by decide))
  have hd : (2:Int) ∣ 4 := by decide
  rw [norm_mod] at h
  rw [residue_cast,residue_cast] at h0
  have hh := h0 h
  have h1 := Int.natCast_emod (residue a 4 (by decide)).val 2
  have h2 := Int.natCast_emod (residue b 4 (by decide)).val 2
  rw [hh.1] at h1
  rw [hh.2] at h2
  rw [residue_cast] at h1 h2
  change (0:Int)=a%4%2 at h1
  change (0:Int)=b%4%2 at h2
  rw [Int.emod_emod_of_dvd a hd] at h1
  rw [Int.emod_emod_of_dvd b hd] at h2
  exact ⟨h1.symm,h2.symm⟩

theorem norm_parity (a b : Int) : norm a b % 2 = a%2 := by
  have h := residue_mod2 (residue a 2 (by decide)) (residue b 2 (by decide))
  rw [residue_cast,residue_cast] at h
  rw [norm_mod]
  exact h

-- A kernel-checked norm obstruction for all integer values, without a bound.
-- Rational values follow by clearing a common denominator and removing powers of 2.
theorem integer_norm_odd_part (k : Nat) (a b n : Int)
    (hn : n%2=1) (h : norm a b = (2:Int)^k*n) : n%8=1 ∨ n%8=7 := by
  induction k using Nat.strongRecOn generalizing a b n with
  | ind k ih =>
    cases k with
    | zero =>
      simp at h
      have ha := norm_parity a b
      rw [h,hn] at ha
      have hh := odd_mod8 a b ha.symm
      simpa only [h] using hh
    | succ k =>
      cases k with
      | zero =>
        have h1 : norm a b = 2*n := by simpa using h
        have ha := norm_parity a b
        rw [h1] at ha
        have hae : a%2=0 := by omega
        let c := a/2
        have hc : a=2*c := by dsimp [c]; omega
        have hid : norm a b=2*(2*c*c-b*b) := by rw [hc]; unfold norm; grind
        have he : n=2*c*c-b*b := by
          rw [h1] at hid
          exact Int.eq_of_mul_eq_mul_left (by decide : (2:Int) ≠ 0) hid
        have hb : b%2=1 := by
          rcases Int.emod_two_eq b with hb | hb
          · have hb2 : b=2*(b/2) := by omega
            have he2 : n=2*(c*c-2*(b/2)*(b/2)) := by
              calc
                n = 2*c*c-b*b := he
                _ = 2*(c*c-2*(b/2)*(b/2)) := by grind
            omega
          · exact hb
        rw [he]
        exact even_mod8 c b hb
      | succ k =>
        have hp : (2:Int)^(k+2)=4*(2:Int)^k := by
          rw [Int.pow_add]; grind
        have h4 : norm a b = 4*((2:Int)^k*n) := by
          rw [show (k+1+1 : Nat)=k+2 by omega,hp] at h
          simpa only [Int.mul_assoc] using h
        have hm : norm a b % 4=0 := by rw [h4]; omega
        have ⟨ha,hb⟩ := norm_div4_even a b hm
        let c := a/2
        let d := b/2
        have hc : a=2*c := by dsimp [c]; omega
        have hd : b=2*d := by dsimp [d]; omega
        have hid : norm a b=4*norm c d := by rw [hc,hd]; unfold norm; grind
        have hh : norm c d=(2:Int)^k*n := by
          rw [h4] at hid
          exact (Int.eq_of_mul_eq_mul_left (by decide : (4:Int) ≠ 0) hid).symm
        exact ih k (by omega) c d n hn hh

-- A coefficient slice with positive z4-degree isolates precisely one term
-- of C(T), since the transformed higher exponents determine (m,e).
theorem high_slice_unique (m e m' e' : Nat)
    (h1 : 4*(m+e)=4*(m'+e')) (h2 : 4*e=4*e') : m=m' ∧ e=e' := by omega

def shiftedSlice (C : Nat → Nat → Int) (d : Int) (i j : Nat) : Int :=
  C i j + if i=2 ∧ j=2 then d else 0

-- Support-only version of the exact mod-4 polynomial argument.  Once
-- one positive-edge term of C(T) is fixed, its w,z slice has a nonzero
-- constant-offset coefficient and the only correction has even offsets.
theorem fourth_power_support (C : Nat → Nat → Int) (d : Int) (m e : Nat)
    (h00 : C 0 0 % 2=1)
    (hs : ∀ i j, shiftedSlice C d i j % 2=1 →
       (m+2+i)%2=0 ∧ (4*m+e+2+j)%2=0) :
    ∀ i j, C i j%2=1 → i%2=0 ∧ j%2=0 := by
  have h0 := hs 0 0 (by simpa [shiftedSlice] using h00)
  have hm : m%2=0 := by omega
  have he : e%2=0 := by omega
  intro i j hij
  by_cases h : i=2 ∧ j=2
  · omega
  · have hh := hs i j (by simpa [shiftedSlice,h] using hij)
    omega

-- The three parity characters on induced vertex and edge counts.
abbrev Profile := Bool × Bool

def plus (p q : Profile) : Profile := (p.1.xor q.1,p.2.xor q.2)
def sign (b : Bool) : Int := if b then -1 else 1
def chiTotal (_ : Profile) : Int := 1
def chiEdge (p : Profile) : Int := sign p.2
def chiBoth (p : Profile) : Int := sign (p.1.xor p.2)

def bicliqueParity : List Profile := [(false,false),(true,false),(true,false),(false,true)]

def sumChar (chi : Profile → Int) (l : List Profile) : Int := (l.map chi).sum

def combine (p q : List Profile) : List Profile := p.flatMap fun a => q.map (plus a)

def powerProfiles : Nat → List Profile
  | 0 => [(false,false)]
  | n+1 => combine bicliqueParity (powerProfiles n)

theorem chiTotal_mul (p q : Profile) : chiTotal (plus p q)=chiTotal p*chiTotal q := by rfl

theorem chiEdge_mul (p q : Profile) : chiEdge (plus p q)=chiEdge p*chiEdge q := by
  cases p with | mk a b =>
    cases q with | mk c d =>
      cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem chiBoth_mul (p q : Profile) : chiBoth (plus p q)=chiBoth p*chiBoth q := by
  cases p with | mk a b =>
    cases q with | mk c d =>
      cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem sumChar_scale (l : List Profile) (chi : Profile → Int) (k : Int) :
    sumChar (fun p => k*chi p) l=k*sumChar chi l := by
  induction l with
  | nil => simp [sumChar]
  | cons a l ih => simp [sumChar] at ih ⊢; grind

theorem sumChar_combine (chi : Profile → Int)
    (hm : ∀ p q, chi (plus p q)=chi p*chi q) (p q : List Profile) :
    sumChar chi (combine p q)=sumChar chi p*sumChar chi q := by
  induction p with
  | nil => simp [combine,sumChar]
  | cons a p ih =>
    have h1 : sumChar chi (q.map (plus a))=chi a*sumChar chi q := by
      simp only [sumChar,List.map_map,Function.comp_def,hm]
      exact sumChar_scale q chi (chi a)
    simp only [combine,List.flatMap_cons,sumChar,List.map_append,List.sum_append]
    change sumChar chi (q.map (plus a))+sumChar chi (combine p q) =
      (chi a+sumChar chi p)*sumChar chi q
    rw [h1,ih]
    grind

theorem charTotal_power (c : Nat) : sumChar chiTotal (powerProfiles c)=(4:Int)^c := by
  induction c with
  | zero => decide
  | succ c ih =>
    rw [powerProfiles,sumChar_combine chiTotal chiTotal_mul,ih,Int.pow_succ]
    change 4*(4:Int)^c=(4:Int)^c*4
    grind

theorem charEdge_power (c : Nat) : sumChar chiEdge (powerProfiles c)=(2:Int)^c := by
  induction c with
  | zero => decide
  | succ c ih =>
    rw [powerProfiles,sumChar_combine chiEdge chiEdge_mul,ih,Int.pow_succ]
    change 2*(2:Int)^c=(2:Int)^c*2
    grind

theorem charBoth_power (c : Nat) : sumChar chiBoth (powerProfiles c)=(-2:Int)^c := by
  induction c with
  | zero => decide
  | succ c ih =>
    rw [powerProfiles,sumChar_combine chiBoth chiBoth_mul,ih,Int.pow_succ]
    change (-2)*(-2:Int)^c=(-2:Int)^c*(-2)
    grind

-- For R=K_{2,2}, each of the four parity choices has multiplicity four.
def response1 (p : Profile) : Int := 4*sumChar (fun q => sign (p.2 && q.2)) bicliqueParity
def response2 (p : Profile) : Int :=
  4*sumChar (fun q => sign (p.2.xor (q.2.xor ((p.1 && q.1).xor (p.2 && q.2))))) bicliqueParity

theorem response1_exact (p : Profile) : response1 p=12+4*chiEdge p := by
  cases p with | mk m e => cases m <;> cases e <;> decide

theorem response2_exact (p : Profile) : response2 p=(-4)+4*chiEdge p+8*chiBoth p := by
  cases p with | mk m e => cases m <;> cases e <;> decide

theorem response1_sum (p : List Profile) : sumChar response1 p=12*sumChar chiTotal p+4*sumChar chiEdge p := by
  induction p with
  | nil => decide
  | cons a p ih =>
    simp only [sumChar,List.map_cons,List.sum_cons] at ih ⊢
    rw [response1_exact]
    change 12+4*chiEdge a+(p.map response1).sum=12*(1+(p.map chiTotal).sum)+4*(chiEdge a+(p.map chiEdge).sum)
    grind

theorem response2_sum (p : List Profile) : sumChar response2 p=(-4)*sumChar chiTotal p+4*sumChar chiEdge p+8*sumChar chiBoth p := by
  induction p with
  | nil => decide
  | cons a p ih =>
    simp only [sumChar,List.map_cons,List.sum_cons] at ih ⊢
    rw [response2_exact]
    change -4+4*chiEdge a+8*chiBoth a+(p.map response2).sum=(-4)*(1+(p.map chiTotal).sum)+4*(chiEdge a+(p.map chiEdge).sum)+8*(chiBoth a+(p.map chiBoth).sum)
    grind

theorem response1_power (c : Nat) : sumChar response1 (powerProfiles c)=12*4^c+4*2^c := by
  rw [response1_sum,charTotal_power,charEdge_power]

theorem response2_power (c : Nat) : sumChar response2 (powerProfiles c)=(-4)*4^c+4*2^c+8*(-2)^c := by
  rw [response2_sum,charTotal_power,charEdge_power,charBoth_power]

theorem pow2_factor8 (k : Nat) (hk : 3≤k) :
    (2:Int)^k=8*(2:Int)^(k-3) := by
  have h : k=k-3+3 := by omega
  calc
    (2:Int)^k=(2:Int)^(k-3+3) := congrArg (fun n : Nat => (2:Int)^n) h
    _ = 8*(2:Int)^(k-3) := by rw [Int.pow_add]; grind

theorem not_norm_negative_three (a b : Int) : norm a b ≠ -3 := by
  intro h
  have hh : norm a b=(2:Int)^0*(-3) := by simpa using h
  have hc := integer_norm_odd_part 0 a b (-3) (by decide) hh
  omega

theorem not_norm_isolates (t : Nat) (ht : 4≤t) (P a b : Int) :
    norm a b ≠ 6+(2:Int)^t*P := by
  intro h
  let n : Int := 3+(2:Int)^(t-1)*P
  have hpow : (2:Int)^t=2*(2:Int)^(t-1) := by
    have he : t=(t-1)+1 := by omega
    calc
      (2:Int)^t=(2:Int)^(t-1+1) := congrArg (fun k : Nat => (2:Int)^k) he
      _ = 2*(2:Int)^(t-1) := by rw [Int.pow_add]; grind
  have h8 : n%8=3 := by
    dsimp [n]
    rw [pow2_factor8 (t-1) (by omega)]
    rw [show 8*(2:Int)^(t-1-3)*P=8*((2:Int)^(t-1-3)*P) by grind]
    omega
  have hn : n%2=1 := by omega
  have hnorm : norm a b=(2:Int)^1*n := by rw [h,hpow]; dsimp [n]; grind
  have hh := integer_norm_odd_part 1 a b n hn hnorm
  omega

theorem not_norm_two_bicliques (k : Nat) (a b : Int) :
    norm a b ≠ (2:Int)^k*13 := by
  intro h
  have hh := integer_norm_odd_part k a b 13 (by decide) h
  omega

theorem not_norm_many_bicliques (c k : Nat) (hc : 4≤c) (a b : Int) :
    norm a b ≠ (2:Int)^k*(3-(2:Int)^c) := by
  intro h
  have h8 : (3-(2:Int)^c)%8=3 := by rw [pow2_factor8 c (by omega)]; omega
  have hn : (3-(2:Int)^c)%2=1 := by omega
  have hh := integer_norm_odd_part k a b (3-(2:Int)^c) hn h
  omega

-- The exact multiplicity-normalized sign sums used in the proof.
theorem response1_factor (c : Nat) :
    sumChar response1 (powerProfiles c)=(2:Int)^(c+2)*(3*(2:Int)^c+1) := by
  rw [response1_power,Int.pow_add]
  have h : (4:Int)^c=(2:Int)^c*(2:Int)^c := by
    rw [show (4:Int)=2*2 by decide,Int.mul_pow]
  rw [h]
  grind

theorem response2_factor_even (c : Nat) (hc : c%2=0) :
    sumChar response2 (powerProfiles c)=(2:Int)^(c+2)*(3-(2:Int)^c) := by
  rw [response2_power,Int.pow_add,Int.neg_pow,hc]
  have h : (4:Int)^c=(2:Int)^c*(2:Int)^c := by
    rw [show (4:Int)=2*2 by decide,Int.mul_pow]
  rw [h]
  grind

-- Each recursion represents the two choices of the newly considered vertex.
-- Thus sumBits counts all 2^n subsets, by their parity and multiplicity.
def sumBits : Nat → (Bool → Int) → Int
  | 0, f => f false
  | n+1, f => sumBits n f + sumBits n (fun b => f (!b))

theorem sumBits_uniform (n : Nat) (f : Bool → Int) :
    sumBits (n+1) f=(2:Int)^n*(f false+f true) := by
  induction n generalizing f with
  | zero => simp [sumBits]
  | succ n ih =>
    rw [sumBits,ih,ih,Int.pow_succ]
    change (2:Int)^n*(f false+f true)+(2:Int)^n*(f true+f false) =
      (2:Int)^n*2*(f false+f true)
    grind

def sumBiclique (a b : Nat) (f : Profile → Int) : Int :=
  sumBits a (fun r => sumBits b (fun s => f (r.xor s,r && s)))

theorem biclique_uniform (a b : Nat) (f : Profile → Int) :
    sumBiclique (a+1) (b+1) f=(2:Int)^(a+b)*sumChar f bicliqueParity := by
  unfold sumBiclique
  rw [sumBits_uniform,sumBits_uniform,sumBits_uniform,Int.pow_add]
  change (2:Int)^a*((2:Int)^b*(f (false,false)+f (true,false))+
      (2:Int)^b*(f (true,false)+f (false,true))) =
    (2:Int)^a*(2:Int)^b*(f (false,false)+(f (true,false)+(f (true,false)+(f (false,true)+0))))
  grind

#print axioms sumBits_uniform
#print axioms biclique_uniform
#print axioms integer_norm_odd_part
#print axioms high_slice_unique
#print axioms fourth_power_support
#print axioms response1_power
#print axioms response2_power
#print axioms response1_factor
#print axioms response2_factor_even
#print axioms not_norm_negative_three
#print axioms not_norm_isolates
#print axioms not_norm_two_bicliques
#print axioms not_norm_many_bicliques
end NormException62
