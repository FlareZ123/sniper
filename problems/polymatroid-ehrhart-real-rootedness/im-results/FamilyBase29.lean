import PolySign29
import PolymatroidHankel29
open Lean.Grind Newton29 PolySign29
namespace Family29
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

structure HP (n : Nat) where
  cs : P
  bound : cs.length ≤ n+1

def zero (n : Nat) : HP n := ⟨[],by simp⟩
def one : HP 0 := ⟨[1],by decide⟩
def linear (a b : Int) : HP 1 := ⟨[a,b],by simp⟩
def hadd {n} (p q : HP n) : HP n := ⟨add p.cs q.cs,by
  have h := add_len p.cs q.cs
  have hp := p.bound; have hq := q.bound
  omega⟩
def hscale {n} (a : Int) (p : HP n) : HP n := ⟨scale a p.cs,by rw [scale_len]; exact p.bound⟩
def hmul {n m} (p : HP n) (q : HP m) : HP (n+m) := ⟨mul p.cs q.cs,by
  have h := mul_len p.cs q.cs
  have hp := p.bound; have hq := q.bound
  omega⟩
def hpow {n} (p : HP n) (k : Nat) : HP (n*k) := ⟨pow p.cs k,pow_len _ _ _ p.bound⟩
def hcast {n m} (h : n=m) (p : HP n) : HP m := ⟨p.cs,by simpa [← h] using p.bound⟩

def value {n} (p : HP n) (s t : Int) : Int := ev p.cs n s t

@[simp] theorem value_zero (n) (s t : Int) : value (zero n) s t = 0 := by simp [value,zero,ev]
@[simp] theorem value_one (s t : Int) : value one s t = 1 := rfl
@[simp] theorem value_linear (a b s t : Int) : value (linear a b) s t = a*t+b*s := by simp [value,linear,ev,Int.mul_comm,Int.pow_one]
@[simp] theorem value_add {n} (p q : HP n) (s t : Int) : value (hadd p q) s t = value p s t+value q s t := ev_add _ _ _ _ _
@[simp] theorem value_scale {n} (a : Int) (p : HP n) (s t : Int) : value (hscale a p) s t = a*value p s t := ev_scale _ _ _ _ _
@[simp] theorem value_mul {n m} (p : HP n) (q : HP m) (s t : Int) : value (hmul p q) s t = value p s t*value q s t := ev_mul _ _ _ _ _ _ p.bound q.bound
@[simp] theorem value_pow {n} (p : HP n) (k : Nat) (s t : Int) : value (hpow p k) s t = (value p s t)^k := ev_pow _ _ _ _ _ p.bound
@[simp] theorem value_cast {n m} (h : n=m) (p : HP n) (s t : Int) : value (hcast h p) s t = value p s t := by subst m; rfl

-- A finite sum indexed by Fin, with no partial indexing.
def hsum {n : Nat} : (k : Nat) → (Fin k → HP n) → HP n
  | 0,_ => zero n
  | k+1,f => hadd (hsum k (fun i => f i.castSucc)) (f ⟨k,by omega⟩)

def isum : (k : Nat) → (Fin k → Int) → Int
  | 0,_ => 0
  | k+1,f => isum k (fun i => f i.castSucc)+f ⟨k,by omega⟩

@[simp] theorem value_sum {n} (k : Nat) (f : Fin k → HP n) (s t : Int) :
    value (hsum k f) s t = isum k (fun i => value (f i) s t) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [hsum,isum,value_add,ih]

theorem isum_rs (k : Nat) (f : Nat → Int) : isum k (fun i => f i.val) = rs f k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [isum,rs,Fin.val_castSucc,ih]

theorem isum_congr (k : Nat) (f g : Fin k → Int) (h : ∀ i, f i=g i) : isum k f = isum k g := by
  rw [funext h]

theorem isum_scale (k : Nat) (a : Int) (f : Fin k → Int) : isum k (fun i => a*f i)=a*isum k f := by
  induction k with
  | zero => simp [isum]
  | succ k ih => simp only [isum,ih]; grind

def fact : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*fact k

def choose3 (r : Nat) : Nat := [1,3,3,1][r]?.getD 0

def L : Int := Int.ofNat (fact 18 * (fact 73 / fact 37))

def weight (k e r s : Nat) : Int := Int.ofNat (choose3 r * (fact 18 / fact (s-r)) * (fact 73 / fact (36+2*k-s+e)))

-- Falling factorial of u/v-offset, homogenized to the indicated degree.
def fall (u v : HP 1) (offset : Nat) : (k : Nat) → HP k
  | 0 => one
  | k+1 => hmul (fall u v offset k) (hadd u (hscale (-(Int.ofNat (offset+k))) v))

def fallNum (d : Int) (offset : Nat) : Nat → Int
  | 0 => 1
  | k+1 => fallNum d offset k * (d-Int.ofNat (offset+k))

theorem fall_value (u v : HP 1) (offset k : Nat) (s t d C : Int)
    (hu : value u s t=C*d) (hv : value v s t=C) :
    value (fall u v offset k) s t=C^k*fallNum d offset k := by
  induction k with
  | zero => simp [fall,fallNum]
  | succ k ih => simp only [fall,fallNum,value_mul,value_add,value_scale,hu,hv,ih,Int.pow_succ]; grind

def ok (k e r s : Nat) : Prop := e≤1 ∧ r≤3 ∧ r≤s ∧ s≤k ∧ k+e≤s-r+3
instance (k e r s : Nat) : Decidable (ok k e r s) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

def term (u v : HP 1) (k e r s : Nat) : HP (2*k+1) :=
  if h : ok k e r s then
    let l := s-r
    let m := 2*k-s+e
    let p := hmul (hmul (fall u v 3 l) (fall u v 0 m)) (hpow v (2*k+1-(l+m)))
    hscale (weight k e r s) (hcast (by unfold ok at h; dsimp [l,m]; omega) p)
  else zero _

def termNum (d : Int) (k e r s : Nat) : Int :=
  if ok k e r s then weight k e r s * fallNum d 3 (s-r) * fallNum d 0 (2*k-s+e) else 0

theorem term_value (u v : HP 1) (k e r i : Nat) (s t d C : Int)
    (hu : value u s t=C*d) (hv : value v s t=C) :
    value (term u v k e r i) s t=C^(2*k+1)*termNum d k e r i := by
  unfold term termNum
  split
  · rename_i h
    simp only [value_scale,value_cast,value_mul,value_pow,hv,fall_value _ _ _ _ _ _ _ _ hu hv]
    have he : (i-r)+(2*k-i+e)+(2*k+1-((i-r)+(2*k-i+e)))=2*k+1 := by unfold ok at h; omega
    have hh := congrArg (fun n => C^n) he
    simp only [Int.pow_add] at hh
    grind
  · simp

def U (u v : HP 1) (k : Nat) : HP (2*k+1) :=
  hsum 2 fun e => hsum 4 fun r => hsum (k+1) fun s => term u v k e.val r.val s.val

def UNum (d : Int) (k : Nat) : Int :=
  isum 2 fun e => isum 4 fun r => isum (k+1) fun s => termNum d k e.val r.val s.val

theorem U_value (u v : HP 1) (k : Nat) (s t d C : Int)
    (hu : value u s t=C*d) (hv : value v s t=C) :
    value (U u v k) s t=C^(2*k+1)*UNum d k := by
  simp only [U,UNum,value_sum,term_value _ _ _ _ _ _ _ _ _ _ hu hv,isum_scale]

def lin (u v : HP 1) : HP 1 := hscale L (hadd u (hscale 37 v))
def A (u v : HP 1) (k : Nat) : HP (3*(k+1)) :=
  hscale ((-1:Int)^(k+1)) (hcast (by omega) (hmul (U u v (k+1)) (hpow (lin u v) k)))

def Q (u v : HP 1) : HP 3 := hmul (lin u v) (hpow u 2)

theorem A_value (u v : HP 1) (k : Nat) (s t d C : Int)
    (hu : value u s t=C*d) (hv : value v s t=C) :
    value (A u v k) s t=C^(3*(k+1))*((-1:Int)^(k+1)*UNum d (k+1)*(L*(d+37))^k) := by
  simp only [A,value_scale,value_cast,value_mul,value_pow,U_value _ _ _ _ _ _ _ hu hv,lin,value_add,hu,hv]
  have he : L*(C*d+37*C)=C*(L*(d+37)) := by grind
  rw [he,Int.mul_pow]
  have hh : C^(3*(k+1))=C^(2*(k+1)+1)*C^k := by rw [← Int.pow_add]; congr 1; omega
  rw [hh]; grind

-- A bottom-up table with precisely indexed degrees, for moments 1,...,n.
inductive Table : Nat → Type where
  | nil : Table 0
  | push {n : Nat} : Table n → HP (3*(n+1)) → Table (n+1)

def Table.get {n : Nat} (tab : Table n) (i : Fin n) : HP (3*(i.val+1)) :=
  match n,tab,i with
  | 0,.nil,i => Fin.elim0 i
  | m+1,.push prev p,i =>
    if h : i.val < m then prev.get ⟨i.val,h⟩
    else hcast (by have hi := i.isLt; omega) p

@[simp] theorem Table.get_before {n : Nat} (tab : Table n) (p : HP (3*(n+1))) (i : Fin n) :
    (Table.push tab p).get i.castSucc = tab.get i := by
  simp [Table.get,i.isLt]

@[simp] theorem Table.get_last {n : Nat} (tab : Table n) (p : HP (3*(n+1))) :
    (Table.push tab p).get ⟨n,by omega⟩=p := by simp [Table.get,hcast]

def next (u v : HP 1) {n : Nat} (tab : Table n) : HP (3*(n+1)) :=
  hadd (hscale (-(Int.ofNat (n+1))) (A u v n))
    (hscale (-1) (hsum n fun i =>
      hcast (by have hi := i.isLt; dsimp; omega)
        (hmul (A u v i.val) (tab.get ⟨n-i.val-1,by omega⟩))))

def table (u v : HP 1) : (n : Nat) → Table n
  | 0 => .nil
  | n+1 => let t := table u v n; .push t (next u v t)

-- Certificate z indexes degrees 1 through N. B_i = z_i 342^i Q^(N-i).
def cert (u v : HP 1) (N : Nat) (z : Fin N → Int) : HP (6*N) :=
  let mt := table u v (2*N)
  let q := Q u v
  hsum N fun i => hsum N fun j =>
    let k := i.val+j.val+2
    let m := mt.get ⟨k-1,by have hi := i.isLt; have hj := j.isLt; dsimp [k]; omega⟩
    hscale (z i*z j*342^k)
      (hcast (by have hi := i.isLt; have hj := j.isLt; dsimp [k]; omega)
        (hmul m (hpow q (2*N-k))))

def z1 : Fin 9 → Int := fun i => [-25,1579,-27650,203055,-698357,1014887,-5569,-1422102,1000000][i.val]?.getD 0
def z2 : Fin 7 → Int := fun i => [-3129,106995,-981985,3484581,-4912985,1642096,1000000][i.val]?.getD 0
def z3 : Fin 6 → Int := fun i => [-241,15357,-196141,885726,-1607429,1000000][i.val]?.getD 0
def z4 : Fin 6 → Int := fun i => [4715,-106454,570608,-827055,-377717,1000000][i.val]?.getD 0
def z5 : Fin 5 → Int := fun i => [2883,-80542,554306,-1323217,1000000][i.val]?.getD 0

def p1 := cert (linear 564 656) (linear 1 1) 9 z1
def p2 := cert (linear 657 845) (linear 1 1) 7 z2
def p3 := cert (linear 846 1536) (linear 1 1) 6 z3
def p4 := cert (linear 1537 3986) (linear 1 1) 6 z4
def p5 := cert (linear 3986 1) (linear 1 0) 5 z5

-- The endpoint at s>0,t=0 also needs the final coefficient strictly negative.
def negative (n : Nat) (p : HP n) : Prop :=
  (p.cs[0]?.getD 0 < 0) ∧ (p.cs[n]?.getD 0 < 0) ∧ p.cs.all (· ≤ 0) = true
instance {n : Nat} (p : HP n) : Decidable (negative n p) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

-- Ordinary kernel reduction, not native_decide.
end Family29
