import Std
import OrbitCycle20

namespace PowerThreeFourFull20

-- This finite expression language generates exactly the integer-coefficient
-- polynomials; it has no arbitrary function or division constructor.
inductive P where
  | C : Int → P
  | X : P
  | add : P → P → P
  | mul : P → P → P

def P.eval : P → Int → Int
  | .C n, _ => n
  | .X, x => x
  | .add a b, x => a.eval x + b.eval x
  | .mul a b, x => a.eval x * b.eval x

instance : Add P := ⟨P.add⟩
instance : Mul P := ⟨P.mul⟩
instance : Sub P := ⟨fun p q => P.add p (P.mul (P.C (-1)) q)⟩

@[simp] theorem eval_C (a x : Int) : (P.C a).eval x = a := rfl
@[simp] theorem eval_X (x : Int) : P.X.eval x=x := rfl
@[simp] theorem eval_add (p q : P) (x : Int) : (p+q).eval x=p.eval x+q.eval x := rfl
@[simp] theorem eval_mul (p q : P) (x : Int) : (p*q).eval x=p.eval x*q.eval x := rfl
@[simp] theorem eval_sub (p q : P) (x : Int) : (p-q).eval x=p.eval x-q.eval x := by
  change p.eval x+(-1)*q.eval x=p.eval x-q.eval x
  grind

-- Finite coefficient lists (constant term first) are the usual Z[X] model.
def coeffEval (cs : List Int) (x : Int) : Int := match cs with
  | [] => 0
  | c::cs => c+x*coeffEval cs x

def P.ofCoeffs : List Int → P
  | [] => .C 0
  | c::cs => P.C c+P.X*P.ofCoeffs cs

theorem eval_ofCoeffs (cs : List Int) (x : Int) : (P.ofCoeffs cs).eval x=coeffEval cs x := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [P.ofCoeffs,coeffEval,ih]

def coeffAdd : List Int → List Int → List Int
  | [], bs => bs
  | as, [] => as
  | a::as,b::bs => (a+b)::coeffAdd as bs

theorem eval_coeffAdd (as bs : List Int) (x : Int) : coeffEval (coeffAdd as bs) x=coeffEval as x+coeffEval bs x := by
  induction as generalizing bs with
  | nil => simp [coeffAdd,coeffEval]
  | cons a as ih =>
    cases bs with
    | nil => simp [coeffAdd,coeffEval]
    | cons b bs => simp [coeffAdd,coeffEval,ih]; grind

def coeffMul : List Int → List Int → List Int
  | [], _ => []
  | a::as,bs => coeffAdd (bs.map (fun b => a*b)) (0::coeffMul as bs)

theorem eval_coeffScale (a : Int) (bs : List Int) (x : Int) :
    coeffEval (bs.map (fun b => a*b)) x=a*coeffEval bs x := by
  induction bs with
  | nil => simp [coeffEval]
  | cons b bs ih => simp [coeffEval,ih]; grind

theorem eval_coeffMul (as bs : List Int) (x : Int) : coeffEval (coeffMul as bs) x=coeffEval as x*coeffEval bs x := by
  induction as with
  | nil => simp [coeffMul,coeffEval]
  | cons a as ih => simp [coeffMul,eval_coeffAdd,eval_coeffScale,coeffEval,ih]; grind

def P.toCoeffs : P → List Int
  | .C c => [c]
  | .X => [0,1]
  | .add a b => coeffAdd a.toCoeffs b.toCoeffs
  | .mul a b => coeffMul a.toCoeffs b.toCoeffs

theorem eval_toCoeffs (p : P) (x : Int) : coeffEval p.toCoeffs x=p.eval x := by
  induction p with
  | C c => simp [P.toCoeffs,coeffEval]
  | X => simp [P.toCoeffs,coeffEval]
  | add a b ha hb => simp [P.toCoeffs,eval_coeffAdd,P.eval,ha,hb]
  | mul a b ha hb => simp [P.toCoeffs,eval_coeffMul,P.eval,ha,hb]

def P.comp (p q : P) : P := match p with
  | .C n => .C n
  | .X => q
  | .add a b => .add (a.comp q) (b.comp q)
  | .mul a b => .mul (a.comp q) (b.comp q)

@[simp] theorem eval_comp (p q : P) (x : Int) : (p.comp q).eval x=p.eval (q.eval x) := by
  induction p with
  | C n => rfl
  | X => rfl
  | add a b ha hb => simp [P.comp,P.eval,ha,hb]
  | mul a b ha hb => simp [P.comp,P.eval,ha,hb]

-- Integral divided difference, even when the two arguments coincide.
def P.quot (p : P) (r : Int) : P := match p with
  | .C _ => .C 0
  | .X => .C 1
  | .add a b => a.quot r+b.quot r
  | .mul a b => a.quot r*b+P.C (a.eval r)*b.quot r

theorem diff_factor (p : P) (r x : Int) : p.eval x-p.eval r=(x-r)*(p.quot r).eval x := by
  induction p with
  | C n => simp [P.quot]
  | X => simp [P.quot]
  | add a b ha hb =>
    simp only [P.eval,P.quot,eval_add]
    grind
  | mul a b ha hb =>
    simp only [P.eval,P.quot,eval_add]
    grind

theorem diff_dvd (p : P) (r x : Int) : (x-r) ∣ p.eval x-p.eval r :=
  ⟨(p.quot r).eval x,diff_factor p r x⟩

theorem eval_cong (p : P) (x y m : Int) (h : x%m=y%m) : p.eval x%m=p.eval y%m := by
  have hd : m ∣ x-y := Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h)
  have he := Int.dvd_trans hd (diff_dvd p y x)
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd he)

def iter (p : P) (x : Int) : Nat → Int
  | 0 => x
  | n+1 => p.eval (iter p x n)

def FirstHit (p : P) (x : Int) (n : Nat) : Prop :=
  0<n ∧ iter p x n=0 ∧ ∀ i<n, iter p x i≠0

theorem iter_add (p : P) (x : Int) (i j : Nat) : iter p x (i+j)=iter p (iter p x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => simp [iter,ih]

theorem iter_step_dvd (p : P) (r : Int) (n : Nat) : (p.eval r-r) ∣ iter p r n-r := by
  induction n with
  | zero => simp [iter]
  | succ n ih =>
    have he := Int.dvd_trans ih (diff_dvd p r (iter p r n))
    have hd := Int.dvd_add he (Int.dvd_refl (p.eval r-r))
    have heq : p.eval (iter p r n)-p.eval r+(p.eval r-r)=iter p r (n+1)-r := by simp [iter]; omega
    rwa [heq] at hd

theorem first_hit_distinct (p : P) (r : Int) (n : Nat) (h : FirstHit p r n)
    (i j : Nat) (hij : i<j) (hj : j≤n) : iter p r i≠iter p r j := by
  intro he
  have he1 := iter_add p r i (n-j)
  have he2 := iter_add p r j (n-j)
  rw [he,← he2,show j+(n-j)=n by omega,h.2.1] at he1
  exact h.2.2 _ (by omega) he1

-- An equivalent coefficient-list first-hit predicate, independent of P.
def coeffIter (cs : List Int) (x : Int) : Nat → Int
  | 0 => x
  | n+1 => coeffEval cs (coeffIter cs x n)

def CoeffFirstHit (cs : List Int) (r : Int) (n : Nat) : Prop :=
    0<n ∧ coeffIter cs r n=0 ∧ ∀ i<n, coeffIter cs r i≠0

theorem iter_toCoeffs (p : P) (x : Int) (n : Nat) : coeffIter p.toCoeffs x n=iter p x n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [coeffIter,iter,ih,eval_toCoeffs]

theorem iter_ofCoeffs (cs : List Int) (x : Int) (n : Nat) : iter (P.ofCoeffs cs) x n=coeffIter cs x n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [coeffIter,iter,ih,eval_ofCoeffs]

theorem firstHit_coeffs_iff (r : Int) (n : Nat) :
    (∃ p : P,FirstHit p r n) ↔ (∃ cs : List Int,CoeffFirstHit cs r n) := by
  constructor
  · rintro ⟨p,h⟩
    exact ⟨p.toCoeffs,by simpa [CoeffFirstHit,iter_toCoeffs,FirstHit] using h⟩
  · rintro ⟨cs,h⟩
    exact ⟨P.ofCoeffs cs,by simpa [FirstHit,iter_ofCoeffs,CoeffFirstHit] using h⟩

-- If the source uses positive preterminal entries, this adds no hypothesis:
-- any integral-polynomial first hit from a positive start has that property.
theorem first_hit_positive (p : P) (r : Int) (n : Nat) (hr : 0<r) (h : FirstHit p r n) :
    ∀ i<n, 0<iter p r i := by
  intro i hi
  induction i with
  | zero => exact hr
  | succ i ih =>
    have hp := ih (by omega)
    have htail := iter_add p r i (n-i)
    rw [show i+(n-i)=n by omega,h.2.1] at htail
    have hd := iter_step_dvd p (iter p r i) (n-i)
    rw [←htail,Int.zero_sub,Int.dvd_neg] at hd
    have hab := Nat.le_of_dvd (Int.natAbs_pos.mpr (by omega : iter p r i≠0)) (Int.natAbs_dvd_natAbs.mpr hd)
    have hpre := h.2.2 (i+1) hi
    change p.eval (iter p r i)≠0 at hpre
    change 0<p.eval (iter p r i)
    omega

-- Exact four-step predicate in terms of actual orbit values.
theorem four_hit_values (p : P) (r : Int) : FirstHit p r 4 ↔
    r≠0 ∧ p.eval r≠0 ∧ p.eval (p.eval r)≠0 ∧
    p.eval (p.eval (p.eval r))≠0 ∧ p.eval (p.eval (p.eval (p.eval r)))=0 := by
  constructor
  · intro h
    exact ⟨h.2.2 0 (by decide),h.2.2 1 (by decide),h.2.2 2 (by decide),h.2.2 3 (by decide),h.2.1⟩
  · intro h
    refine ⟨by decide,h.2.2.2.2,?_⟩
    intro i hi
    have he : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
    rcases he with he|he|he|he <;> subst i
    · exact h.1
    · exact h.2.1
    · exact h.2.2.1
    · exact h.2.2.2.1

-- The exact normalized polynomial is 1+z*Q(r+dz).
def normP (p : P) (r d : Int) : P := P.C 1+P.X*(p.quot r).comp (P.C r+P.C d*P.X)

theorem norm_eval (p : P) (r d z : Int) (hd : p.eval r=r+d) :
    p.eval (r+d*z)=r+d*(normP p r d).eval z := by
  have h := diff_factor p r (r+d*z)
  simp [normP]
  grind

-- Secants of the normalized polynomial have a common residue mod d.
theorem norm_secants (p : P) (r d z w : Int) :
    ∃ c : Int, (normP p r d).eval z-(normP p r d).eval w =
      (z-w)*((p.quot r).eval r+d*c) := by
  let E := P.X*P.X*((p.quot r).quot r).comp (P.C r+P.C d*P.X)
  have hE : ∀ x : Int, (normP p r d).eval x = 1+x*(p.quot r).eval r+d*E.eval x := by
    intro x
    have h := diff_factor (p.quot r) r (r+d*x)
    simp [normP,E]
    grind
  refine ⟨(E.quot w).eval z,?_⟩
  have h := diff_factor E w z
  rw [hE z,hE w]
  grind

def off (a k : Int) : Int := 1+a*(a-1)*k

def terminal (a k c : Int) : Int :=
  let b:=off a k
  1+(a-1)*b+(k-1)*b*(b-1)+c*b*(b-1)*(b-a)

theorem newton_values (g : P) (a b S : Int) (h0 : g.eval 0=1)
    (h1 : g.eval 1=a) (ha : g.eval a=b) (hb : g.eval b=S) :
    ∃ k c : Int, b=off a k ∧ S=terminal a k c := by
  let q := g.quot 0
  let u := q.quot 1
  have hq : ∀ z, g.eval z=1+z*q.eval z := by
    intro z
    have h := diff_factor g 0 z
    rw [h0] at h
    simp only [Int.sub_zero] at h
    dsimp [q]
    omega
  have hq1 : q.eval 1=a-1 := by
    have h := hq 1
    rw [h1] at h
    omega
  have hu : ∀ z, g.eval z=1+(a-1)*z+z*(z-1)*u.eval z := by
    intro z
    have h := diff_factor q 1 z
    rw [hq1] at h
    rw [hq]
    dsimp [u]
    grind
  let k := 1+u.eval a
  let c := (u.quot a).eval b
  have hb' : b=off a k := by
    have h := hu a
    rw [ha] at h
    simp [off,k]
    grind
  refine ⟨k,c,hb',?_⟩
  have h := hu b
  rw [hb] at h
  have h' := diff_factor u a b
  simp [terminal,c,k]
  rw [← hb']
  grind

theorem terminal_minus_one (a k c : Int) : terminal a k c-1=
    (a-1)*off a k*(1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1)) := by
  simp [terminal,off]
  grind

theorem terminal_q_dvd (a k c : Int) : (a-1) ∣ terminal a k c-1 := by
  rw [terminal_minus_one]
  exact ⟨off a k*(1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1)),by grind⟩

theorem terminal_b_dvd (a k c : Int) : off a k ∣ terminal a k c-1 := by
  rw [terminal_minus_one]
  exact ⟨(a-1)*(1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1)),by grind⟩

-- Divisor rigidity of powers of three, with no imported primality theorem.
theorem nat_dvd_pow3 (n v : Nat) (h : n ∣ 3^v) : ∃ j≤v, n=3^j := by
  induction v generalizing n with
  | zero =>
    simp only [Nat.pow_zero,Nat.dvd_one] at h
    exact ⟨0,by omega,by simpa using h⟩
  | succ v ih =>
    rw [Nat.pow_succ] at h
    by_cases hn : n%3=0
    · obtain ⟨n',hn'⟩ := Nat.dvd_of_mod_eq_zero hn
      rw [hn'] at h
      obtain ⟨m,hm⟩ := h
      have hm' : 3^v=n'*m := by
        apply Nat.mul_left_cancel (n:=3) (by decide)
        grind
      obtain ⟨j,hj,hj'⟩ := ih n' ⟨m,hm'⟩
      refine ⟨j+1,by omega,?_⟩
      rw [hn',hj',Nat.pow_succ,Nat.mul_comm]
    · have hcop := OrbitCycle20.coprime_three n hn
      obtain ⟨j,hj,hj'⟩ := ih n (hcop.dvd_of_dvd_mul_right h)
      exact ⟨j,by omega,hj'⟩

def Signed3 (a : Int) (s : Nat) : Prop := a=(3:Int)^s ∨ a= -(3:Int)^s

theorem signed3_abs {a : Int} {s : Nat} (h : Signed3 a s) : a.natAbs=3^s := by
  rcases h with h|h <;> rw [h] <;> simp [Int.natAbs_pow]

theorem signed3_of_abs {a : Int} {s : Nat} (h : a.natAbs=3^s) : Signed3 a s := by
  simpa [Signed3,Int.natCast_pow] using Int.natAbs_eq_iff.mp h

theorem dvd_pow3_signed (a : Int) (v : Nat) (h : a ∣ (3:Int)^v) : ∃ s≤v,Signed3 a s := by
  have hn := Int.natAbs_dvd_natAbs.mpr h
  rw [Int.natAbs_pow] at hn
  change a.natAbs ∣ 3^v at hn
  obtain ⟨s,hs,he⟩ := nat_dvd_pow3 _ _ hn
  exact ⟨s,hs,signed3_of_abs he⟩

theorem signed3_nonzero {a : Int} {s : Nat} (h : Signed3 a s) : a≠0 := by
  have hpos : 0<(3:Nat)^s := Nat.pow_pos (a:=3) (by decide)
  have hab := signed3_abs h
  exact Int.natAbs_pos.mp (by omega)

theorem signed3_ge {a : Int} {s : Nat} (h : Signed3 a s) (hs : 1≤s) : 3≤a.natAbs := by
  rw [signed3_abs h]
  exact Nat.pow_le_pow_right (n:=3) (by decide) hs

theorem signed3_divides_three {a : Int} {s : Nat} (h : Signed3 a s) (hs : 0<s) : (3:Int)∣a := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : s≠0)
  rcases h with h|h
  · rw [h,Int.pow_succ]; exact Int.dvd_mul_left _ _
  · rw [h,Int.dvd_neg,Int.pow_succ]; exact Int.dvd_mul_left _ _

theorem signed3_exponent_le {a b : Int} {s t : Nat} (ha : Signed3 a s) (hb : Signed3 b t)
    (h : a∣b) : s≤t := by
  have hab := Int.natAbs_dvd_natAbs.mpr h
  rw [signed3_abs ha,signed3_abs hb] at hab
  have hle := Nat.le_of_dvd (Nat.pow_pos (by decide)) hab
  by_cases hs : s≤t
  · exact hs
  · have hh := Nat.pow_lt_pow_right (a:=3) (by decide) (show t<s by omega)
    omega

theorem signed3_exponent_eq {a b : Int} {s t : Nat} (ha : Signed3 a s) (hb : Signed3 b t)
    (h : a.natAbs=b.natAbs) : s=t := by
  rw [signed3_abs ha,signed3_abs hb] at h
  exact (Nat.pow_right_inj (by decide : 1<3)).mp h

theorem signed3_factor_more {a b : Int} {s t : Nat} (ha : Signed3 a s) (hb : Signed3 b t)
    (h : s<t) : ∃ m : Int,b=a*(3*m) := by
  have ht : t=s+(t-s-1)+1 := by omega
  have hp : (3:Int)^t=(3:Int)^s*3*(3:Int)^(t-s-1) := by
    calc
      (3:Int)^t = (3:Int)^(s+(t-s-1)+1) := congrArg (fun j : Nat => (3:Int)^j) ht
      _ = _ := by rw [Int.pow_succ,Int.pow_add]; grind
  rcases ha with ha|ha <;> rcases hb with hb|hb
  · exact ⟨(3:Int)^(t-s-1),by rw [ha,hb,hp]; grind⟩
  · exact ⟨-((3:Int)^(t-s-1)),by rw [ha,hb,hp]; grind⟩
  · exact ⟨-((3:Int)^(t-s-1)),by rw [ha,hb,hp]; grind⟩
  · exact ⟨(3:Int)^(t-s-1),by rw [ha,hb,hp]; grind⟩

end PowerThreeFourFull20
