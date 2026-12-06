import Std

/-! Independent arithmetic and finite cycle-type certificate. The written proof
    identifies the cycle-type counts with labelled permutations, proves the
    split/merge map and its multiplicities, and uses the finite tail identity.
    No group-library theorem, native_decide, or extra axiom is assumed. -/
namespace SymmetricPsi73

set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

def involutions : Nat → Nat × Nat
  | 0 => (1, 0)
  | 1 => (1, 0)
  | n+2 => let (e,o) := involutions (n+1)
           let (f,p) := involutions n
           (e+(n+1)*p, o+(n+1)*f)

def E (n : Nat) := (involutions n).1
def O (n : Nat) := (involutions n).2

theorem e_step (n : Nat) : E (n+2) = E (n+1)+(n+1)*O n := by
  simp [E,O,involutions]

theorem o_step (n : Nat) : O (n+2) = O (n+1)+(n+1)*E n := by
  simp [E,O,involutions]

-- Four steps, indexed by the last degree of the preceding block.
theorem e_four (j : Nat) :
    E (j+5) = (j+3)^2*E (j+1)+(3*j+9)*O (j+1)+
              (j+1)*O j+(j+1)*(2*j+7)*E j := by
  rw [show j+5=(j+3)+2 by omega, e_step,
      show j+3+1=(j+2)+2 by omega,e_step,o_step,
      show j+2+1=(j+1)+2 by omega,e_step,o_step,
      show j+1+1=j+2 by omega,e_step,o_step]
  grind [Nat.pow_succ]

theorem o_four (j : Nat) :
    O (j+5) = (j+3)^2*O (j+1)+(3*j+9)*E (j+1)+
              (j+1)*E j+(j+1)*(2*j+7)*O j := by
  rw [show j+5=(j+3)+2 by omega, o_step,
      show j+3+1=(j+2)+2 by omega,o_step,e_step,
      show j+2+1=(j+1)+2 by omega,o_step,e_step,
      show j+1+1=j+2 by omega,o_step,e_step]
  grind [Nat.pow_succ]

def Both (d n : Nat) : Prop := d ∣ E n ∧ d ∣ O n

theorem both_next (d n : Nat) (h1 : Both d (n+1)) (h0 : Both d n) :
    Both d (n+2) := by
  constructor
  · rw [e_step]; exact Nat.dvd_add h1.1 (Nat.dvd_mul_left_of_dvd h0.2 _)
  · rw [o_step]; exact Nat.dvd_add h1.2 (Nat.dvd_mul_left_of_dvd h0.1 _)

def Block (k : Nat) : Prop :=
  Both (2^k) (4*k) ∧ Both (2^k) (4*k+1) ∧
  Both (2^k) (4*k+2) ∧ Both (2^k) (4*k+3)

private theorem up (k r c a : Nat) (hc : 2^r ∣ c) (ha : 2^k ∣ a) :
    2^(k+r) ∣ c*a := by
  rw [Nat.add_comm k r, Nat.pow_add]
  exact Nat.mul_dvd_mul hc ha

theorem block (k : Nat) : Block k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    match k with
    | 0 => unfold Block Both; decide
    | 1 => unfold Block Both; decide
    | t+2 =>
      have h := ih (t+1) (by omega)
      have hprev := ih t (by omega)
      let j := 4*t+3
      have hj1 : j+1=4*(t+1) := by dsimp [j]; omega
      have hj5 : j+5=4*(t+2) := by dsimp [j]; omega
      have hj0 : j=4*t+3 := rfl
      have h2 : 2^1 ∣ (j+3)^2 := by
        have hd : 2 ∣ j+3 := ⟨2*t+3, by dsimp [j]; omega⟩
        simp only [Nat.pow_one]
        rw [Nat.pow_succ, Nat.pow_one]
        exact Nat.dvd_mul_right_of_dvd hd _
      have h3 : 2^1 ∣ 3*j+9 := ⟨6*t+9, by dsimp [j]; omega⟩
      have h4 : 2^2 ∣ j+1 := ⟨t+1, by dsimp [j]; omega⟩
      have h5 : 2^2 ∣ (j+1)*(2*j+7) := Nat.dvd_mul_right_of_dvd h4 _
      have b0 : Both (2^(t+2)) (4*(t+2)) := by
        constructor
        · rw [←hj5,e_four,hj1,hj0]
          exact Nat.dvd_add (Nat.dvd_add (Nat.dvd_add
            (up (t+1) 1 _ _ h2 h.1.1) (up (t+1) 1 _ _ h3 h.1.2))
            (up t 2 _ _ h4 hprev.2.2.2.2)) (up t 2 _ _ h5 hprev.2.2.2.1)
        · rw [←hj5,o_four,hj1,hj0]
          exact Nat.dvd_add (Nat.dvd_add (Nat.dvd_add
            (up (t+1) 1 _ _ h2 h.1.2) (up (t+1) 1 _ _ h3 h.1.1))
            (up t 2 _ _ h4 hprev.2.2.2.1)) (up t 2 _ _ h5 hprev.2.2.2.2)
      have b1 : Both (2^(t+2)) (4*(t+2)+1) := by
        have he : 4*(t+2)+1=(4*(t+1)+3)+2 := by omega
        have hc : 2^1 ∣ 4*(t+1)+3+1 := ⟨2*(t+2), by omega⟩
        rw [he]
        constructor
        · rw [e_step,show 4*(t+1)+3+1=4*(t+2) by omega]
          exact Nat.dvd_add b0.1 (up (t+1) 1 _ _ hc h.2.2.2.2)
        · rw [o_step,show 4*(t+1)+3+1=4*(t+2) by omega]
          exact Nat.dvd_add b0.2 (up (t+1) 1 _ _ hc h.2.2.2.1)
      have b2 := both_next _ (4*(t+2)) b1 b0
      have b3 := both_next _ (4*(t+2)+1) b2 b1
      exact ⟨b0,b1,b2,b3⟩

theorem involution_dvd (n : Nat) : Both (2^(n/4)) n := by
  have h := block (n/4)
  have he : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
  rcases he with h0|h1|h2|h3
  · have eq : n=4*(n/4) := by omega
    exact (congrArg (Both (2^(n/4))) eq).mpr h.1
  · have eq : n=4*(n/4)+1 := by omega
    exact (congrArg (Both (2^(n/4))) eq).mpr h.2.1
  · have eq : n=4*(n/4)+2 := by omega
    exact (congrArg (Both (2^(n/4))) eq).mpr h.2.2.1
  · have eq : n=4*(n/4)+3 := by omega
    exact (congrArg (Both (2^(n/4))) eq).mpr h.2.2.2

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem factorial_even (n : Nat) : 2^(n/2) ∣ fact n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => decide
    | 1 => decide
    | j+2 =>
      have h := ih j (by omega)
      have hp : 2 ∣ (j+2)*(j+1) := by
        rcases Nat.mod_two_eq_zero_or_one j with h0|h1
        · have hd : 2 ∣ j+2 := ⟨j/2+1, by omega⟩
          exact Nat.dvd_mul_right_of_dvd hd _
        · have hd : 2 ∣ j+1 := ⟨j/2+1, by omega⟩
          exact Nat.dvd_mul_left_of_dvd hd _
      rw [show (j+2)/2=j/2+1 by omega,Nat.pow_succ,Nat.mul_comm (2^(j/2)) 2]
      change 2*2^(j/2) ∣ (j+2)*((j+1)*fact j)
      rw [←Nat.mul_assoc]
      exact Nat.mul_dvd_mul hp h

def arrangements (xs : List Nat) : Nat := (xs.map (fun k => fact (k-1))).prod

theorem arrangements_dvd (xs : List Nat) (h : ∀ k ∈ xs, 3 ≤ k) :
    2^((xs.sum+3)/4) ∣ arrangements xs := by
  induction xs with
  | nil => decide
  | cons k ks ih =>
    have hk := h k (by simp)
    have hs : ∀ a ∈ ks, 3 ≤ a := fun a ha => h a (by simp [ha])
    have hd : 2^((k+3)/4) ∣ fact (k-1) :=
      Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) (factorial_even (k-1))
    have hh := Nat.mul_dvd_mul hd (ih hs)
    have hpow : (k+ks.sum+3)/4 ≤ (k+3)/4+(ks.sum+3)/4 := by omega
    have ht := Nat.dvd_trans (Nat.pow_dvd_pow 2 hpow) (Nat.pow_add 2 _ _ ▸ hh)
    simpa [arrangements] using ht

structure Class where
  remaining : Nat
  lengths : List Nat
  supportChoices : Nat
  deriving Repr

def lc (xs : List Nat) := xs.foldr Nat.lcm 1

def oddLong (xs : List Nat) := (xs.map (fun k => k-1)).sum % 2 == 1

def valid (n : Nat) (c : Class) : Prop :=
  c.remaining+c.lengths.sum=n ∧ ∀ k ∈ c.lengths, 3 ≤ k

def contribution (s : Nat) (c : Class) : Nat :=
  c.supportChoices * arrangements c.lengths * (Nat.lcm 2 (lc c.lengths))^s *
    (if oddLong c.lengths then E c.remaining else O c.remaining)

theorem contribution_dvd (n s : Nat) (c : Class) (h : valid n c) :
    2^(n/4+s) ∣ contribution s c := by
  have hc : 2^(c.remaining/4) ∣
      (if oddLong c.lengths then E c.remaining else O c.remaining) := by
    have hh := involution_dvd c.remaining
    split <;> first | exact hh.1 | exact hh.2
  have ha := Nat.dvd_mul_left_of_dvd (arrangements_dvd c.lengths h.2) c.supportChoices
  have hl : 2^s ∣ (Nat.lcm 2 (lc c.lengths))^s := by
    induction s with
    | zero => simp
    | succ r ih =>
      rw [Nat.pow_succ,Nat.pow_succ]
      exact Nat.mul_dvd_mul ih (Nat.dvd_lcm_left 2 (lc c.lengths))
  have hd := Nat.mul_dvd_mul (Nat.mul_dvd_mul ha hl) hc
  have hp : n/4+s ≤ (c.lengths.sum+3)/4+s+c.remaining/4 := by
    have hn := h.1
    omega
  rw [←Nat.pow_add,←Nat.pow_add] at hd
  exact Nat.dvd_trans (Nat.pow_dvd_pow 2 hp) hd

def oddMoment (s : Nat) (cs : List Class) := (cs.map (contribution s)).sum

theorem oddMoment_dvd (n s : Nat) (cs : List Class) (h : ∀ c ∈ cs, valid n c) :
    2^(n/4+s) ∣ oddMoment s cs := by
  induction cs with
  | nil => exact Nat.dvd_zero _
  | cons c cs ih =>
    exact Nat.dvd_add (contribution_dvd n s c (h c (by simp)))
      (ih (fun a ha => h a (by simp [ha])))

-- The two inverse class ratios, after clearing denominators. A and B denote
-- sizes of target even and source odd conjugacy classes, respectively.
theorem split_bound (k a A B : Nat)
    (h : (a+1)*B=k*A) : B ≤ k*A := by
  have hh : B ≤ (a+1)*B := by simpa using Nat.mul_le_mul_right B (by omega : 1≤a+1)
  omega

theorem merge_bound (k a b m A B : Nat) (hk : 0<k)
    (h : (2*k*(a+1)*(b+1))*B=3*m*A) : 2*B ≤ (3*k*m)*A := by
  have h1 : 2 ≤ 2*k*(a+1)*(b+1) := by
    have x : 1≤k := hk
    calc
      2=2*1*1*1 := by decide
      _ ≤ 2*k*1*1 := by exact Nat.mul_le_mul_right 1 (Nat.mul_le_mul_right 1 (Nat.mul_le_mul_left 2 x))
      _ ≤ 2*k*(a+1)*1 := by exact Nat.mul_le_mul_right 1 (Nat.mul_le_mul_left (2*k) (by omega))
      _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  have hh := Nat.mul_le_mul_right B h1
  rw [h] at hh
  have h2 : 3*m*A ≤ (3*k*m)*A := by
    exact Nat.mul_le_mul_right A (Nat.mul_le_mul_right m (by simpa using Nat.mul_le_mul_left 3 hk))
  exact Nat.le_trans hh h2

-- A charge is bounded by the mass of its target cycles. Adding the two
-- inverse routes gives at most n times the target class size.
theorem total_preimage_bound (n A Bsplit Bmerge : Nat)
    (hs : 2*Bsplit ≤ n*A) (hm : 2*Bmerge ≤ n*A) : Bsplit+Bmerge ≤ n*A := by omega

theorem n_lt_power (n : Nat) (hn : 20 ≤ n) : n < 2^(n/4) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 24
    · have h' : n=20 ∨ n=21 ∨ n=22 ∨ n=23 := by omega
      rcases h' with h'|h'|h'|h' <;> subst n <;> decide
    · have hp := ih (n-4) (by omega) (by omega)
      have he : n/4 = (n-4)/4+1 := by omega
      rw [he,Nat.pow_succ]
      omega

-- The exact cycle model: partitions in nondecreasing order with total n.
def parts : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n=0 then [[]] else []
  | f+1, n, lo => if n=0 then [[]] else
    (List.range' lo (n+1-lo)).flatMap (fun k => (parts f (n-k) k).map (List.cons k))

def z : List Nat → Nat
  | [] => 1
  | k::ks => k*(1+ks.count k)*z ks

def typOrder (p : List Nat) := p.foldr Nat.lcm 1

def oddType (n : Nat) (p : List Nat) : Bool := (n-p.length)%2 == 1

-- (threshold, even weight, odd half-order weight)
def weightedType (n : Nat) (p : List Nat) : Nat × Nat × Nat :=
  let w := fact n / z p
  let q := typOrder p
  if oddType n p then (q/2,0,w) else (q,w,0)

def types (n : Nat) : List (Nat × Nat × Nat) := (parts n n 1).map (weightedType n)

-- Descending sort and one scan: at every positive threshold in the union
-- of supports, check that the odd half-order tail is <= C times even tail.
-- Equal thresholds are accumulated together before comparison.
def scan (C : Nat) : List (Nat × Nat × Nat) → Nat → Nat → Nat → Bool → Bool
  | [], t, A, B, strict => (B ≤ C*A) && (strict || B<C*A) && (t>0)
  | (u,a,b)::xs, t, A, B, strict =>
      if u=t then scan C xs t (A+a) (B+b) strict
      else (u<t) && (B≤C*A) && scan C xs u (A+a) (B+b) (strict || B<C*A)

def evenWeight (s : Nat) (xs : List (Nat × Nat × Nat)) : Nat :=
  (xs.map (fun x => x.1^s*x.2.1)).sum

def oddWeight (s : Nat) (xs : List (Nat × Nat × Nat)) : Nat :=
  (xs.map (fun x => x.1^s*x.2.2)).sum

-- Soundness of the descending tail scan for every positive integer moment.
-- The accumulator is the total mass above or at t. Moving it to u<t
-- contributes (t^s-u^s)*(C*A-B) to the difference of weighted sums.
theorem scan_sound (C s : Nat) (hs : 0<s) (xs : List (Nat × Nat × Nat))
    (t A B : Nat) (flag : Bool) (h : scan C xs t A B flag = true) :
    oddWeight s xs+t^s*B ≤ C*(evenWeight s xs+t^s*A) ∧
    (flag=false → oddWeight s xs+t^s*B < C*(evenWeight s xs+t^s*A)) := by
  induction xs generalizing t A B flag with
  | nil =>
    simp [scan] at h
    have hb := h.1.1
    have hp : 0<t^s := Nat.pow_pos h.2
    have hle := Nat.mul_le_mul_left (t^s) hb
    constructor
    · simp [oddWeight,evenWeight]
      simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hle
    · intro hf
      have hlt : B<C*A := by
        rcases h.1.2 with hyes|hlt
        · simp [hf] at hyes
        · exact hlt
      have ht := Nat.mul_lt_mul_of_pos_left hlt hp
      simp [oddWeight,evenWeight]
      simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using ht
  | cons x xs ih =>
    obtain ⟨u,a,b⟩ := x
    by_cases he : u=t
    · subst u
      simp [scan] at h
      have hi := ih t (A+a) (B+b) flag h
      have heven : evenWeight s ((t,a,b)::xs)+t^s*A = evenWeight s xs+t^s*(A+a) := by
        simp [evenWeight,List.map,List.sum_cons,Nat.mul_add]; omega
      have hodd : oddWeight s ((t,a,b)::xs)+t^s*B = oddWeight s xs+t^s*(B+b) := by
        simp [oddWeight,List.map,List.sum_cons,Nat.mul_add]; omega
      rw [heven,hodd]
      exact hi
    · simp [scan,he] at h
      have hu : u<t := h.1.1
      have hB : B≤C*A := h.1.2
      have hi := ih u (A+a) (B+b) (flag || decide (B<C*A)) h.2
      let d := t^s-u^s
      have hw : u^s<t^s := Nat.pow_lt_pow_left hu (by omega)
      have hd : 0<d := Nat.sub_pos_of_lt hw
      have hdw : d+u^s=t^s := Nat.sub_add_cancel (Nat.le_of_lt hw)
      have heven : evenWeight s ((u,a,b)::xs)+t^s*A =
          d*A+(evenWeight s xs+u^s*(A+a)) := by
        simp [evenWeight,List.map,List.sum_cons,Nat.mul_add]
        rw [←hdw,Nat.add_mul]
        omega
      have hodd : oddWeight s ((u,a,b)::xs)+t^s*B =
          d*B+(oddWeight s xs+u^s*(B+b)) := by
        simp [oddWeight,List.map,List.sum_cons,Nat.mul_add]
        rw [←hdw,Nat.add_mul]
        omega
      rw [heven,hodd,Nat.mul_add C (d*A) (evenWeight s xs+u^s*(A+a))]
      have hlow : d*B≤C*(d*A) := by
        simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using Nat.mul_le_mul_left d hB
      constructor
      · exact Nat.add_le_add hlow hi.1
      · intro hf
        by_cases hlt : B<C*A
        · have hs' : d*B<C*(d*A) := by
            simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using Nat.mul_lt_mul_of_pos_left hlt hd
          exact Nat.add_lt_add_of_lt_of_le hs' hi.1
        · have hflag : (flag || decide (B<C*A))=false := by simp [hf,hlt]
          exact Nat.add_lt_add_of_le_of_lt hlow (hi.2 hflag)

def addType (x : Nat × Nat × Nat) : List (Nat × Nat × Nat) → List (Nat × Nat × Nat)
  | [] => [x]
  | y::ys =>
    if x.1=y.1 then (x.1,x.2.1+y.2.1,x.2.2+y.2.2)::ys
    else if x.1>y.1 then x::y::ys
    else y::addType x ys

theorem addType_even (s : Nat) (x : Nat × Nat × Nat) (ys : List (Nat × Nat × Nat)) :
    evenWeight s (addType x ys) = x.1^s*x.2.1+evenWeight s ys := by
  induction ys with
  | nil => simp [addType,evenWeight]
  | cons y ys ih =>
    obtain ⟨t,a,b⟩ := x
    obtain ⟨u,c,d⟩ := y
    by_cases he : t=u
    · subst u
      simp [addType,evenWeight,Nat.mul_add]
      omega
    · by_cases hg : t>u
      · simp [addType,he,hg,evenWeight]
      · simp [addType,he,hg,evenWeight] at *
        omega

theorem addType_odd (s : Nat) (x : Nat × Nat × Nat) (ys : List (Nat × Nat × Nat)) :
    oddWeight s (addType x ys) = x.1^s*x.2.2+oddWeight s ys := by
  induction ys with
  | nil => simp [addType,oddWeight]
  | cons y ys ih =>
    obtain ⟨t,a,b⟩ := x
    obtain ⟨u,c,d⟩ := y
    by_cases he : t=u
    · subst u
      simp [addType,oddWeight,Nat.mul_add]
      omega
    · by_cases hg : t>u
      · simp [addType,he,hg,oddWeight]
      · simp [addType,he,hg,oddWeight] at *
        omega

theorem hist_even (s : Nat) (xs acc : List (Nat × Nat × Nat)) :
    evenWeight s (xs.foldl (fun ys x => addType x ys) acc) =
      evenWeight s xs+evenWeight s acc := by
  induction xs generalizing acc with
  | nil => simp [evenWeight]
  | cons x xs ih =>
    rw [List.foldl_cons,ih,addType_even]
    simp [evenWeight]
    omega

theorem hist_odd (s : Nat) (xs acc : List (Nat × Nat × Nat)) :
    oddWeight s (xs.foldl (fun ys x => addType x ys) acc) =
      oddWeight s xs+oddWeight s acc := by
  induction xs generalizing acc with
  | nil => simp [oddWeight]
  | cons x xs ih =>
    rw [List.foldl_cons,ih,addType_odd]
    simp [oddWeight]
    omega

def hist (n : Nat) := (types n).foldl (fun acc x => addType x acc) []

def tailCheck (n : Nat) : Bool :=
  match hist n with
  | [] => false
  | (t,a,b)::xs => scan (2^(n/4)) xs t a b false

-- Finite cases are not extrapolated. All large degrees use the split/merge
-- theorem. `decide +kernel` asks the kernel, not native execution, to check.
theorem tail3 : tailCheck 3 = true := by decide +kernel
theorem tail4 : tailCheck 4 = true := by decide +kernel
theorem tail5 : tailCheck 5 = true := by decide +kernel
theorem tail6 : tailCheck 6 = true := by decide +kernel
theorem tail7 : tailCheck 7 = true := by decide +kernel
theorem tail8 : tailCheck 8 = true := by decide +kernel
theorem tail9 : tailCheck 9 = true := by decide +kernel
theorem tail10 : tailCheck 10 = true := by decide +kernel
theorem tail11 : tailCheck 11 = true := by decide +kernel
theorem tail12 : tailCheck 12 = true := by decide +kernel
theorem tail13 : tailCheck 13 = true := by decide +kernel
theorem tail14 : tailCheck 14 = true := by decide +kernel
theorem tail15 : tailCheck 15 = true := by decide +kernel
theorem tail16 : tailCheck 16 = true := by decide +kernel
theorem tail17 : tailCheck 17 = true := by decide +kernel
theorem tail18 : tailCheck 18 = true := by decide +kernel
theorem tail19 : tailCheck 19 = true := by decide +kernel

theorem finite_tail (n : Nat) (hl : 3 ≤ n) (hu : n < 20) : tailCheck n = true := by
  have h : n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨
    n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst n <;>
    first | exact tail3 | exact tail4 | exact tail5 | exact tail6 | exact tail7 | exact tail8 |
      exact tail9 | exact tail10 | exact tail11 | exact tail12 | exact tail13 | exact tail14 |
      exact tail15 | exact tail16 | exact tail17 | exact tail18 | exact tail19

theorem finite_moments (n s : Nat) (hn : 3≤n) (hn' : n<20) (hs : 0<s) :
    oddWeight s (types n) < 2^(n/4)*evenWeight s (types n) := by
  have h := finite_tail n hn hn'
  have he : evenWeight s (hist n)=evenWeight s (types n) := by
    unfold hist
    rw [hist_even]
    simp [evenWeight]
  have ho : oddWeight s (hist n)=oddWeight s (types n) := by
    unfold hist
    rw [hist_odd]
    simp [oddWeight]
  rw [←he,←ho]
  unfold tailCheck at h
  generalize heq : hist n = xs at h ⊢
  cases xs with
  | nil => simp at h
  | cons x xs =>
    obtain ⟨t,a,b⟩ := x
    have h' := (scan_sound (2^(n/4)) s hs xs t a b false h).2 rfl
    simp [oddWeight,evenWeight] at *
    have heq' : t^s*a + (List.map (fun x => x.1^s*x.2.1) xs).sum =
        (List.map (fun x => x.1^s*x.2.1) xs).sum + t^s*a := by omega
    rw [heq']
    omega

theorem final_nondivisibility (n s A B : Nat) (ha : A%2=1) (hb : 0<B)
    (hd : 2^(n/4+s) ∣ B) (hbound : B < 2^(n/4+s)*A) : ¬ A ∣ A+B := by
  intro h
  have hAB : A ∣ B := (Nat.dvd_add_iff_right (Nat.dvd_refl A)).mpr h
  obtain ⟨q,hq⟩ := hAB
  have hcop : Nat.Coprime 2 A := by
    unfold Nat.Coprime
    rw [Nat.gcd_rec,ha,Nat.gcd_one_left]
  have hc := Nat.Coprime.pow_left (n/4+s) hcop
  have hqdiv : 2^(n/4+s) ∣ q := hc.dvd_of_dvd_mul_left (hq ▸ hd)
  have hqpos : 0<q := by
    cases q with
    | zero => simp at hq; omega
    | succ r => omega
  have hqge := Nat.le_of_dvd hqpos hqdiv
  have hle := Nat.mul_le_mul_left A hqge
  rw [←hq] at hle
  have he : A*2^(n/4+s)=2^(n/4+s)*A := Nat.mul_comm _ _
  omega

#print axioms involution_dvd
#print axioms arrangements_dvd
#print axioms contribution_dvd
#print axioms oddMoment_dvd
#print axioms split_bound
#print axioms merge_bound
#print axioms total_preimage_bound
#print axioms n_lt_power
#print axioms scan_sound
#print axioms finite_tail
#print axioms finite_moments
#print axioms final_nondivisibility

end SymmetricPsi73
