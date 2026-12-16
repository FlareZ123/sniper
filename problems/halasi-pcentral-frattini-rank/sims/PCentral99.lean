import Std
namespace PCentral99

-- The actual finite fiber product, with the cyclic coordinates kept mod m
-- and the free rectangular central matrix kept mod p.
structure G (m p a b : Nat) where
  x : Fin a → Fin m
  y : Fin b → Fin m
  z : Fin a → Fin b → Fin p

variable {m p a b : Nat} [NeZero m] [NeZero p]

def red (t : Fin m) : Fin p := ⟨t.val % p, Nat.mod_lt _ (Nat.pos_of_ne_zero (NeZero.ne p))⟩

theorem red_add (h : p ∣ m) (x y : Fin m) :
    red (p:=p) (x+y) = red x + red y := by
  apply Fin.ext
  simp only [red, Fin.val_add]
  rw [Nat.mod_mod_of_dvd _ h, Nat.add_mod x.val y.val p]

theorem red_zero : red (m:=m) (p:=p) 0 = 0 := by
  apply Fin.ext; simp [red]

theorem red_neg (h : p ∣ m) (x : Fin m) : red (p:=p) (-x) = -red x := by
  have t := red_add (p:=p) h x (-x)
  have t0 : x + (-x) = 0 := by grind
  rw [t0, red_zero] at t
  grind

def mul (g h : G m p a b) : G m p a b :=
  ⟨fun i => g.x i+h.x i, fun j => g.y j+h.y j,
   fun i j => g.z i j+h.z i j+red (g.x i)*red (h.y j)⟩

def one : G m p a b := ⟨fun _ => 0, fun _ => 0, fun _ _ => 0⟩

def inv (g : G m p a b) : G m p a b :=
  ⟨fun i => -g.x i, fun j => -g.y j, fun i j => -g.z i j+red (g.x i)*red (g.y j)⟩

theorem ext {g h : G m p a b} (hx : ∀ i, g.x i=h.x i) (hy : ∀ j, g.y j=h.y j)
    (hz : ∀ i j, g.z i j=h.z i j) : g=h := by
  cases g; cases h; congr <;> (funext; first | apply hx | apply hy | apply hz)

theorem mul_assoc (hp : p ∣ m) (g h k : G m p a b) : mul (mul g h) k = mul g (mul h k) := by
  apply ext
  · intro i; simp [mul]; grind
  · intro j; simp [mul]; grind
  · intro i j; simp [mul, red_add hp]; grind

theorem one_mul (g : G m p a b) : mul one g=g := by
  apply ext <;> (intros; simp [mul, one, red_zero] <;> grind)

theorem mul_one (g : G m p a b) : mul g one=g := by
  apply ext <;> (intros; simp [mul, one, red_zero] <;> grind)

theorem mul_inv (hp : p ∣ m) (g : G m p a b) : mul g (inv g)=one := by
  apply ext <;> (intros; simp [mul, inv, one, red_neg hp] <;> grind)

theorem inv_mul (hp : p ∣ m) (g : G m p a b) : mul (inv g) g=one := by
  apply ext <;> (intros; simp [mul, inv, one, red_neg hp] <;> grind)

def center (z : Fin a → Fin b → Fin p) : G m p a b := ⟨fun _ => 0, fun _ => 0, z⟩

theorem commute_if_red_zero (g h : G m p a b) (hx : ∀ i, red (p:=p) (g.x i)=0)
    (hy : ∀ j, red (p:=p) (g.y j)=0) : mul g h=mul h g := by
  apply ext
  · intro i; simp [mul]; grind
  · intro j; simp [mul]; grind
  · intro i j; simp [mul,hx,hy]; grind

def comm (g h : G m p a b) := mul (mul (mul (inv g) (inv h)) g) h

theorem comm_formula (hp : p ∣ m) (g h : G m p a b) : comm g h =
    center (fun i j => red (g.x i)*red (h.y j)-red (h.x i)*red (g.y j)) := by
  apply ext
  · intro i; simp [comm,mul,inv,center]; grind
  · intro j; simp [comm,mul,inv,center]; grind
  · intro i j; simp [comm,mul,inv,center,red_add hp,red_neg hp]; grind

theorem comm_central (hp : p ∣ m) (g h k : G m p a b) : mul (comm g h) k=mul k (comm g h) := by
  rw [comm_formula hp]
  apply commute_if_red_zero <;> (intros; exact red_zero)

-- Every elementary rectangular central matrix is an actual commutator.
def xUnit (i : Fin a) : G m p a b := ⟨fun k => if k=i then 1 else 0, fun _ => 0, fun _ _ => 0⟩
def yUnit (j : Fin b) : G m p a b := ⟨fun _ => 0, fun k => if k=j then 1 else 0, fun _ _ => 0⟩

theorem red_one (hp : 1<p) (hm : 1<m) : red (m:=m) (p:=p) 1 = 1 := by
  apply Fin.ext
  change (1 % m) % p = 1 % p
  rw [Nat.mod_eq_of_lt hm]

theorem unit_comm (hd : p ∣ m) (hp : 1<p) (hm : 1<m) (i : Fin a) (j : Fin b) :
    comm (xUnit (m:=m) (p:=p) (b:=b) i) (yUnit j) = center (fun k l => if k=i ∧ l=j then 1 else 0) := by
  rw [comm_formula hd]
  apply ext
  · intros; rfl
  · intros; rfl
  · intro k l; simp only [center,xUnit,yUnit,red_zero]; split <;> split <;> simp_all [red_zero, red_one hp hm] <;> grind

-- The source's strict 2-central convention: fourth power identity forces
-- reduction zero, and similarly the cube for p=3.
def pow (g : G m p a b) : Nat → G m p a b
  | 0 => one
  | k+1 => mul (pow g k) g

theorem pow3_x (g : G 9 3 a b) (i : Fin a) : (pow g 3).x i = 3*g.x i := by
  simp [pow,mul,one]; grind

theorem pow3_y (g : G 9 3 a b) (j : Fin b) : (pow g 3).y j = 3*g.y j := by
  simp [pow,mul,one]; grind

theorem pow4_x (g : G 8 2 a b) (i : Fin a) : (pow g 4).x i = 4*g.x i := by
  simp [pow,mul,one]; grind

theorem pow4_y (g : G 8 2 a b) (j : Fin b) : (pow g 4).y j = 4*g.y j := by
  simp [pow,mul,one]; grind

theorem mod9_cube (x : Fin 9) : 3*x=0 → red (p:=3) x=0 := by
  have h : ∀ x : Fin 9, 3*x=0 → red (p:=3) x=0 := by decide
  exact h x

theorem mod8_fourth (x : Fin 8) : 4*x=0 → red (p:=2) x=0 := by
  have h : ∀ x : Fin 8, 4*x=0 → red (p:=2) x=0 := by decide
  exact h x

theorem pcentral3 (g h : G 9 3 a b) (hg : pow g 3=one) : mul g h=mul h g := by
  apply commute_if_red_zero
  · intro i; apply mod9_cube; rw [←pow3_x]; rw [hg]; rfl
  · intro j; apply mod9_cube; rw [←pow3_y]; rw [hg]; rfl

theorem strict2central (g h : G 8 2 a b) (hg : pow g 4=one) : mul g h=mul h g := by
  apply commute_if_red_zero
  · intro i; apply mod8_fourth; rw [←pow4_x]; rw [hg]; rfl
  · intro j; apply mod8_fourth; rw [←pow4_y]; rw [hg]; rfl

-- a=b=t, faithful representation dimension (p^(s-1)+2)*2t+1,
-- and the Frattini rank t*t+2t. This yields arbitrarily large ratios.
theorem rank_exceeds (d q t : Nat) (hq : 1≤q) (ht : 2*d*q+1≤t) (hd : 1≤d) :
    q*(d*2*t+1) < t*t+2*t := by
  have hmul := Nat.mul_le_mul_right t ht
  have h1 : 1 ≤ 2*d := by omega
  have h2 := Nat.mul_le_mul_right q h1
  rw [Nat.one_mul] at h2
  have hqt : q < t := by omega
  have he : (2*d*q+1)*t = (2*d*q)*t+t := by rw [Nat.add_mul, Nat.one_mul]
  rw [he] at hmul
  have hgoal : q*(d*2*t+1) = (2*d*q)*t+q := by grind
  rw [hgoal]
  omega

#print axioms red_add
#print axioms red_neg
#print axioms mul_assoc
#print axioms one_mul
#print axioms mul_one
#print axioms mul_inv
#print axioms inv_mul
#print axioms commute_if_red_zero
#print axioms comm_formula
#print axioms comm_central
#print axioms unit_comm
#print axioms pcentral3
#print axioms strict2central
#print axioms rank_exceeds
end PCentral99
