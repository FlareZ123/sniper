import Lean

/-! Agent 23: exact binary carry and sign/shear action for the metabelian
    2-group counterexample to polynomial rank-upper growth. -/
namespace CarryRank23

-- All binary weights, by appending a new highest bit.
def weights : Nat → List Nat
  | 0 => [0]
  | d+1 => weights d ++ (weights d).map (fun k => k + 2^d)

def powSum (xs : List Nat) : Nat := (xs.map (fun k => 2^k)).sum

theorem powSum_append (xs ys : List Nat) : powSum (xs++ys) = powSum xs + powSum ys := by
  simp [powSum, List.sum_append]

theorem powSum_shift (xs : List Nat) (a : Nat) :
    powSum (xs.map (fun k => k+a)) = powSum xs * 2^a := by
  induction xs with
  | nil => simp [powSum]
  | cons k ks ih =>
    simp only [List.map_cons, powSum, List.sum_cons] at ih ⊢
    rw [ih, Nat.pow_add, Nat.add_mul]

-- The exact Fermat-product carry, without a logarithm or asymptotic estimate.
theorem binary_carry (d : Nat) : powSum (weights d)+1 = 2^(2^d) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [weights, powSum_append, powSum_shift]
    calc
      powSum (weights d) + powSum (weights d) * 2^(2^d) + 1 =
          (powSum (weights d)+1)*(powSum (weights d)+1) := by
            rw [← ih]
            simp [Nat.mul_add, Nat.add_mul]
            omega
      _ = 2^(2^(d+1)) := by
        rw [ih, ← Nat.pow_add, Nat.pow_succ]
        congr 1
        omega

theorem weights_length (d : Nat) : (weights d).length = 2^d := by
  induction d with
  | zero => rfl
  | succ d ih => simp [weights, ih, Nat.pow_succ]; omega

theorem weights_bound (d : Nat) (k : Nat) (hk : k ∈ weights d) : k < 2^d := by
  induction d generalizing k with
  | zero => simp [weights] at hk; omega
  | succ d ih =>
    simp only [weights, List.mem_append, List.mem_map] at hk
    rw [Nat.pow_succ]
    rcases hk with h|⟨j,hj,rfl⟩
    · have h := ih k h; omega
    · have h := ih j hj; omega

theorem nodup_shift (xs : List Nat) (a : Nat) (h : xs.Nodup) :
    (xs.map (fun k => k+a)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    have hxy : y=x := by omega
    exact h.1 (hxy ▸ hy)

theorem weights_nodup (d : Nat) : (weights d).Nodup := by
  induction d with
  | zero => simp [weights]
  | succ d ih =>
    rw [weights, List.nodup_append]
    refine ⟨ih, ?_, ?_⟩
    · exact nodup_shift (weights d) (2^d) ih
    · intro a ha b hb he
      rcases List.mem_map.mp hb with ⟨j,hj,rfl⟩
      have ha' := weights_bound d a ha
      omega

theorem weights_complete (d k : Nat) (hk : k < 2^d) : k ∈ weights d := by
  induction d generalizing k with
  | zero => have h : k=0 := by simp at hk; omega
            simp [weights,h]
  | succ d ih =>
    rw [weights, List.mem_append]
    by_cases h : k<2^d
    · exact Or.inl (ih k h)
    · right
      apply List.mem_map.mpr
      refine ⟨k-2^d, ih _ ?_, ?_⟩
      · rw [Nat.pow_succ] at hk; omega
      · omega

-- The zero quotient element has twice the usual count; every nonzero
-- quotient element has weight 2^k. The extra 1 gives the exact power.
theorem exact_hom_count (d base : Nat) :
    2^base * (powSum (weights d)+1) = 2^(base+2^d) := by
  rw [binary_carry, Nat.pow_add]

theorem sharp_rank_arithmetic (d k : Nat) (hk : k≤d) :
    (d+(d-k+1))+k=2*d+1 := by omega

theorem improved_rank_arithmetic (d k : Nat) (hk : 2*k≤d+d%2) :
    d+1+k ≤ d+1+(d+1)/2 := by omega

-- Integer sign/shear module; the finite group is obtained by reducing
-- the central coordinate modulo 2^e and coordinate i modulo 2^(e+2^i).
def Vec (d : Nat) := Int × (Fin d → Int)
def Bits (d : Nat) := Fin d → Bool

def vsum {d : Nat} (f : Fin d → Int) : Int := (List.ofFn f).sum

theorem vsum_add {d : Nat} (f g : Fin d → Int) :
    vsum (fun i => f i+g i) = vsum f + vsum g := by
  induction d with
  | zero => simp [vsum]
  | succ d ih =>
    simp only [vsum, List.ofFn_succ, List.sum_cons]
    have h := ih (fun i => f i.succ) (fun i => g i.succ)
    unfold vsum at h
    rw [h]
    omega

theorem vsum_zero (d : Nat) : vsum (fun _ : Fin d => 0) = 0 := by
  induction d with
  | zero => rfl
  | succ d ih => simpa [vsum,List.ofFn_succ] using ih

theorem vsum_congr {d : Nat} (f g : Fin d → Int) (h : ∀ i, f i=g i) :
    vsum f=vsum g := by rw [show f=g from funext h]

theorem vsum_dvd {d : Nat} (m : Int) (f : Fin d → Int) (h : ∀ i, m∣f i) :
    m∣vsum f := by
  induction d with
  | zero => simp [vsum]
  | succ d ih =>
    simp only [vsum,List.ofFn_succ,List.sum_cons]
    exact Int.dvd_add (h 0) (ih (fun i => f i.succ) (fun i => h i.succ))

def bit (b : Bool) : Int := if b then 1 else 0
def sign (b : Bool) : Int := if b then -1 else 1

theorem sign_xor (a b : Bool) : sign (a^^b)=sign a*sign b := by cases a <;> cases b <;> decide

theorem shear_xor (a b : Bool) : bit (a^^b)=bit b+bit a*sign b := by cases a <;> cases b <;> decide

def add {d : Nat} (a b : Vec d) : Vec d := (a.1+b.1,fun i => a.2 i+b.2 i)
def neg {d : Nat} (a : Vec d) : Vec d := (-a.1,fun i => -a.2 i)
def zero (d : Nat) : Vec d := (0,fun _ => 0)
def bxor {d : Nat} (x y : Bits d) : Bits d := fun i => x i ^^ y i
def bzero (d : Nat) : Bits d := fun _ => false

def act {d : Nat} (x : Bits d) (a : Vec d) : Vec d :=
  (a.1-vsum (fun i => bit (x i)*a.2 i), fun i => sign (x i)*a.2 i)

theorem add_assoc {d : Nat} (a b c : Vec d) : add (add a b) c=add a (add b c) := by
  apply Prod.ext
  · simp [add, Int.add_assoc]
  · funext i; simp [add, Int.add_assoc]

theorem add_comm {d : Nat} (a b : Vec d) : add a b=add b a := by
  apply Prod.ext
  · simp [add, Int.add_comm]
  · funext i; simp [add, Int.add_comm]

theorem add_zero {d : Nat} (a : Vec d) : add a (zero d)=a := by
  apply Prod.ext
  · simp [add,zero]
  · funext i; simp [add,zero]

theorem add_neg {d : Nat} (a : Vec d) : add a (neg a)=zero d := by
  apply Prod.ext
  · simp only [add,neg,zero]; omega
  · funext i; simp only [add,neg,zero]; omega

theorem act_add {d : Nat} (x : Bits d) (a b : Vec d) :
    act x (add a b)=add (act x a) (act x b) := by
  apply Prod.ext
  · simp only [act,add]
    have h := vsum_add (fun i => bit (x i)*a.2 i) (fun i => bit (x i)*b.2 i)
    rw [show (fun i => bit (x i)*(a.2 i+b.2 i)) = (fun i => bit (x i)*a.2 i+bit (x i)*b.2 i) from funext fun i => Int.mul_add _ _ _, h]
    omega
  · funext i; simp [act,add,Int.mul_add]

theorem act_comp {d : Nat} (x y : Bits d) (a : Vec d) :
    act x (act y a)=act (bxor x y) a := by
  apply Prod.ext
  · simp only [act,bxor]
    rw [show (fun i => bit (x i ^^ y i)*a.2 i) = (fun i => bit (y i)*a.2 i + bit (x i)*(sign (y i)*a.2 i)) from funext fun i => by rw [shear_xor,Int.add_mul,Int.mul_assoc], vsum_add]
    omega
  · funext i; simp [act,bxor,sign_xor,Int.mul_assoc]

theorem act_id {d : Nat} (a : Vec d) : act (bzero d) a=a := by
  apply Prod.ext
  · simp [act,bzero,bit,vsum_zero]
  · funext i; simp [act,bzero,sign]

theorem act_involutive {d : Nat} (x : Bits d) (a : Vec d) : act x (act x a)=a := by
  rw [act_comp,show bxor x x=bzero d from funext fun i => Bool.xor_self (x i),act_id]

-- Literal semidirect-product multiplication, BEFORE quotienting by the
-- invariant diagonal relation lattice. No imported group axiom is used.
def HInt (d : Nat) := Vec d × Bits d

def mul {d : Nat} (g h : HInt d) : HInt d :=
  (add g.1 (act g.2 h.1),bxor g.2 h.2)

theorem mul_assoc {d : Nat} (g h k : HInt d) : mul (mul g h) k=mul g (mul h k) := by
  apply Prod.ext
  · simp only [mul,act_add,← act_comp,add_assoc]
  · funext i; exact Bool.xor_assoc _ _ _

def rel {d : Nat} (e : Nat) (a b : Vec d) : Prop :=
  (2:Int)^e ∣ a.1-b.1 ∧ ∀ i, (2:Int)^(e+2^i.val) ∣ a.2 i-b.2 i

theorem central_dvd_coord (e i : Nat) : (2:Int)^e ∣ (2:Int)^(e+2^i) := by
  exact ⟨(2:Int)^(2^i), by rw [Int.pow_add]⟩

theorem rel_act {d : Nat} (e : Nat) (x : Bits d) (a b : Vec d) (h : rel e a b) :
    rel e (act x a) (act x b) := by
  rcases h with ⟨h0,h1⟩
  constructor
  · simp only [act]
    have hsum : (2:Int)^e ∣ vsum (fun i => bit (x i)*(a.2 i-b.2 i)) :=
      vsum_dvd _ _ (fun i => Int.dvd_mul_of_dvd_right (Int.dvd_trans (central_dvd_coord e i.val) (h1 i)))
    have heq : vsum (fun i => bit (x i)*a.2 i)-vsum (fun i => bit (x i)*b.2 i)=vsum (fun i => bit (x i)*(a.2 i-b.2 i)) := by
      have hh := vsum_add (fun i => bit (x i)*(a.2 i-b.2 i)) (fun i => bit (x i)*b.2 i)
      rw [show (fun i => bit (x i)*(a.2 i-b.2 i)+bit (x i)*b.2 i) = (fun i => bit (x i)*a.2 i) from funext fun i => by rw [Int.mul_sub]; omega] at hh
      omega
    have hh := Int.dvd_sub h0 hsum
    rw [← heq] at hh
    rw [show (a.1-vsum (fun i => bit (x i)*a.2 i))-(b.1-vsum (fun i => bit (x i)*b.2 i)) = (a.1-b.1)-(vsum (fun i => bit (x i)*a.2 i)-vsum (fun i => bit (x i)*b.2 i)) by omega]
    exact hh
  · intro i
    simp only [act]
    rw [← Int.mul_sub]
    exact Int.dvd_mul_of_dvd_right (h1 i)

-- Literal square central and cyclic coordinates.
theorem square_formula {d : Nat} (a : Vec d) (x : Bits d) :
    (mul (a,x) (a,x)).1 =
      (2*a.1-vsum (fun i => bit (x i)*a.2 i), fun i => if x i then 0 else 2*a.2 i) := by
  apply Prod.ext
  · simp only [mul,add,act]; omega
  · funext i
    simp only [mul,add,act]
    cases x i <;> simp [sign] <;> omega

theorem square_bits {d : Nat} (a : Vec d) (x : Bits d) : (mul (a,x) (a,x)).2=bzero d := by
  funext i; exact Bool.xor_self _

-- A central two-cocycle built from arbitrary pairs of binary coordinates.
def coc {d m : Nat} (l r : Fin m → Fin d) (x y : Bits d) : Int :=
  vsum (fun j => bit (x (l j))*bit (y (r j)))

theorem bit_cocycle (a b c d : Bool) :
    (2:Int) ∣ bit a*bit c+bit (a^^b)*bit d-bit b*bit d-bit a*bit (c^^d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem vsum_sub {d : Nat} (f g : Fin d → Int) :
    vsum (fun i => f i-g i)=vsum f-vsum g := by
  have h := vsum_add (fun i => f i-g i) g
  rw [show (fun i => f i-g i+g i)=f from funext fun i => by omega] at h
  omega

theorem cocycle_mod2 {d m : Nat} (l r : Fin m → Fin d) (x y z : Bits d) :
    (2:Int) ∣ coc l r x y+coc l r (bxor x y) z-coc l r y z-coc l r x (bxor y z) := by
  simp only [coc,bxor,← vsum_add,← vsum_sub]
  exact vsum_dvd _ _ (fun j => bit_cocycle (x (l j)) (y (l j)) (y (r j)) (z (r j)))

theorem cocycle_scaled {d m : Nat} (e : Nat) (l r : Fin m → Fin d) (x y z : Bits d) :
    (2:Int)^(e+1) ∣ (2:Int)^e*(coc l r x y+coc l r (bxor x y) z-coc l r y z-coc l r x (bxor y z)) := by
  obtain ⟨k,hk⟩ := cocycle_mod2 l r x y z
  refine ⟨k,?_⟩
  rw [hk,Int.pow_succ,Int.mul_assoc]

def twist {d m : Nat} (e : Nat) (l r : Fin m → Fin d) (g h : HInt d) : HInt d :=
  (add (mul g h).1 ((2:Int)^e*coc l r g.2 h.2,fun _ => 0),(mul g h).2)

theorem twist_square {d m : Nat} (e : Nat) (l r : Fin m → Fin d) (a : Vec d) (x : Bits d) :
    (twist e l r (a,x) (a,x)).1 =
      (2*a.1-vsum (fun i => bit (x i)*a.2 i)+(2:Int)^e*coc l r x x,
        fun i => if x i then 0 else 2*a.2 i) := by
  simp only [twist,square_formula,add,Int.add_zero]; rfl

theorem two_cancel_pow (e w : Nat) (hw : 1≤w) (a : Int)
    (h : (2:Int)^(e+w) ∣ 2*a) : (2:Int)^e ∣ a := by
  have h1 : (2:Int)^(e+1) ∣ (2:Int)^(e+w) := by
    refine ⟨(2:Int)^(w-1),?_⟩
    rw [← Int.pow_add]; congr 1; omega
  have h2 := Int.dvd_trans h1 h
  rw [Int.pow_succ,Int.mul_comm ((2:Int)^e) 2] at h2
  exact Int.dvd_of_mul_dvd_mul_left (by decide : (2:Int)≠0) h2

theorem comm_cyclic {d : Nat} (a b : Vec d) (x y : Bits d) (i : Fin d) :
    (mul (a,x) (b,y)).1.2 i-(mul (b,y) (a,x)).1.2 i =
      2*(bit (y i)*a.2 i-bit (x i)*b.2 i) := by
  simp only [mul,add,act]
  cases x i <;> cases y i <;> simp [bit,sign] <;> omega

theorem commuting_shear_divisible {d : Nat} (e : Nat) (a b : Vec d) (x y : Bits d)
    (h : ∀ i, (2:Int)^(e+2^i.val) ∣ (mul (a,x) (b,y)).1.2 i-(mul (b,y) (a,x)).1.2 i) :
    (2:Int)^e ∣ vsum (fun i => bit (y i)*a.2 i-bit (x i)*b.2 i) := by
  apply vsum_dvd
  intro i
  have hh := h i
  rw [comm_cyclic] at hh
  exact two_cancel_pow e _ (Nat.pow_pos (by decide)) _ hh

theorem comm_central {d m : Nat} (e : Nat) (l r : Fin m → Fin d) (a b : Vec d) (x y : Bits d) :
    (twist e l r (a,x) (b,y)).1.1-(twist e l r (b,y) (a,x)).1.1 =
      vsum (fun i => bit (y i)*a.2 i-bit (x i)*b.2 i)+(2:Int)^e*(coc l r x y-coc l r y x) := by
  simp only [twist,mul,add,act,vsum_sub,Int.mul_sub]
  omega

theorem commuting_twist_isotropic {d m : Nat} (e : Nat) (l r : Fin m → Fin d) (a b : Vec d) (x y : Bits d)
    (h : rel (e+1) (twist e l r (a,x) (b,y)).1 (twist e l r (b,y) (a,x)).1) :
    (2:Int) ∣ coc l r x y-coc l r y x := by
  have hc := h.1
  rw [comm_central] at hc
  have hs : (2:Int)^(e+1) ∣ vsum (fun i => bit (y i)*a.2 i-bit (x i)*b.2 i) := by
    apply commuting_shear_divisible (e+1)
    intro i
    simpa [twist,add] using h.2 i
  have hd := Int.dvd_sub hc hs
  rw [show vsum (fun i => bit (y i)*a.2 i-bit (x i)*b.2 i)+(2:Int)^e*(coc l r x y-coc l r y x)-vsum (fun i => bit (y i)*a.2 i-bit (x i)*b.2 i) = (2:Int)^e*(coc l r x y-coc l r y x) by omega] at hd
  rw [Int.pow_succ] at hd
  exact Int.dvd_of_mul_dvd_mul_left (by exact Int.pow_ne_zero (by decide : (2:Int) ≠ 0)) hd

#print axioms binary_carry
#print axioms weights_nodup
#print axioms weights_complete
#print axioms exact_hom_count
#print axioms sharp_rank_arithmetic
#print axioms improved_rank_arithmetic
#print axioms act_add
#print axioms act_comp
#print axioms act_involutive
#print axioms mul_assoc
#print axioms rel_act
#print axioms square_formula
#print axioms square_bits
#print axioms cocycle_mod2
#print axioms cocycle_scaled
#print axioms twist_square
#print axioms commuting_twist_isotropic
end CarryRank23
