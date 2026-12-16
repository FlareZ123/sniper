import Std

namespace FringeRoot71

-- The exact polynomial identity underlying the dominant-root telescoping.
-- No denominator hypotheses are hidden: the assertion is cross multiplied.
theorem dominant_root_telescope (u q l z a b : Rat)
    (ha : a*l*(1-l)=u*q)
    (hb : b*l*(1-l*l)=u*(l+q*q*u)) :
    l*((a*z+b*z*z)*(1-u*l*l*z*z) -
       (a*l*z+b*l*l*z*z)*(1-u*z*z)) =
       u*z*(q+l*z)*(1+q*u*z) := by
  calc
    _ = (a*l*(1-l))*z+(b*l*(1-l*l))*z*z+
        (a*l*(1-l))*u*l*z*z*z := by grind
    _ = u*z*(q+l*z)*(1+q*u*z) := by rw [ha,hb]; grind

-- Finite telescoping requires no convergence hypotheses.
def telescoping (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => telescoping f n + (f n - f (n+1))

theorem telescope_sum (f : Nat → Rat) (n : Nat) :
    telescoping f n = f 0 - f n := by
  induction n with
  | zero => simp [telescoping]; grind
  | succ n ih => rw [telescoping,ih]; grind

-- Exact Euclidean parametrization of all pairs 0 <= n < m.
theorem pair_coordinates (n m : Nat) (h : n<m) :
    let d := m-n
    let k := (m+1)/d
    let x := (m+1)%d
    let y := d-x
    0<k ∧ 0<y ∧ m+1=(k+1)*x+k*y ∧ n+1=k*x+(k-1)*y := by
  dsimp
  let d := m-n
  let k := (m+1)/d
  let x := (m+1)%d
  let y := d-x
  change 0<k ∧ 0<y ∧ m+1=(k+1)*x+k*y ∧ n+1=k*x+(k-1)*y
  have hd : 0<d := by dsimp [d]; omega
  have hk : 0<k := Nat.div_pos (by dsimp [d]; omega) hd
  have hx : x<d := Nat.mod_lt _ hd
  have hy : 0<y := by dsimp [y]; omega
  have hxy : x+y=d := by dsimp [y]; omega
  have hm : x+d*k=m+1 := Nat.mod_add_div _ _
  have he : (k+1)*x+k*y=x+d*k := by rw [← hxy]; grind
  have hn : k*x+(k-1)*y+d=(k+1)*x+k*y := by
    have hk' : k-1+1=k := by omega
    calc
      _ = k*x+(k-1)*y+x+y := by rw [← hxy]; grind
      _ = (k+1)*x+(k-1+1)*y := by grind
      _ = (k+1)*x+k*y := by rw [hk']
  have hnd : n+d=m := by dsimp [d]; omega
  exact ⟨hk,hy,by omega,by omega⟩

-- Conversely the parametrization recovers its own k and x; no duplicate pairs.
theorem coordinate_inverse (k x y : Nat) (hy : 0<y) :
    ((k+1)*x+k*y)/(x+y)=k ∧
    ((k+1)*x+k*y)%(x+y)=x := by
  have hd : 0<x+y := by omega
  have hx : x<x+y := by omega
  have he : (k+1)*x+k*y=x+(x+y)*k := by grind
  rw [he,Nat.add_mul_div_left _ _ hd,Nat.div_eq_of_lt hx,
    Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hx]
  simp

-- The parity decomposition covers all nonnegative x and positive y.
theorem parity_coordinates (x y : Nat) (hy : 0<y) :
    x=2*(x/2)+x%2 ∧ y=2*(y/2)+y%2 ∧
    x%2<2 ∧ y%2<2 ∧ (y%2=0 → 0<y/2) := by omega

-- The triangle is sliced by s=i+j, with a unique split on each layer.
theorem triangle_layer (k i j : Nat) :
    (k+1)*i+k*j=k*(i+j)+i := by grind

theorem triangle_membership (k M s i : Nat) (hi : i≤s) :
    (k+1)*i+k*(s-i)≤M ↔ k*s+i≤M := by
  have hs : i+(s-i)=s := by omega
  rw [triangle_layer,hs]

theorem complete_layer (k M s : Nat) (h : s≤M/(k+1)) :
    ∀ i≤s, (k+1)*i+k*(s-i)≤M := by
  intro i hi
  have hk : 0<k+1 := by omega
  have hs := (Nat.le_div_iff_mul_le hk).mp h
  have hs' : k*s+s≤M := by
    have e : s*(k+1)=k*s+s := by grind
    omega
  rw [triangle_membership k M s i hi]
  omega

theorem partial_layer (k M s : Nat) (hk : 0<k)
    (hlo : M/(k+1)<s) (hhi : s≤M/k) :
    M-k*s<s ∧ ∀ i≤s, ((k+1)*i+k*(s-i)≤M ↔ i≤M-k*s) := by
  have h : 0<k+1 := by omega
  have hlo' := (Nat.div_lt_iff_lt_mul h).mp hlo
  have hhi' := (Nat.le_div_iff_mul_le hk).mp hhi
  have e : s*(k+1)=k*s+s := by grind
  have hks : k*s≤M := by simpa [Nat.mul_comm] using hhi'
  constructor
  · omega
  · intro i hi
    rw [triangle_membership k M s i hi]
    omega

theorem empty_layer (k M s : Nat) (hk : 0<k) (hs : M/k<s) :
    ∀ i≤s, ¬ ((k+1)*i+k*(s-i)≤M) := by
  intro i hi
  have h := (Nat.div_lt_iff_lt_mul hk).mp hs
  have h' : M<k*s := by simpa [Nat.mul_comm] using h
  rw [triangle_membership k M s i hi]
  omega

-- Rational finite geometric series and weighted layer identities.
def geom (r : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => geom r n + r^n

theorem geom_identity (r : Rat) (n : Nat) :
    (1-r)*geom r n=1-r^n := by
  induction n with
  | zero => simp [geom,Rat.pow_zero]; grind
  | succ n ih =>
    rw [geom,Rat.pow_succ]
    calc
      _ = (1-r)*geom r n + (1-r)*r^n := by grind
      _ = 1-r^n*r := by rw [ih]; grind

theorem rat_pow_add (q : Rat) (a b : Nat) : q^(a+b) = q^a * q^b := by
  induction b with
  | zero => simp [Rat.pow_zero, Rat.mul_one]
  | succ b ih => rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih, Rat.mul_assoc]

theorem rat_mul_pow (v r : Rat) (n : Nat) : (v*r)^n = v^n*r^n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih => rw [Rat.pow_succ,Rat.pow_succ,Rat.pow_succ,ih]; grind

def layer (u v : Rat) (s : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => layer u v s n+u^n*v^(s-n)

theorem weighted_layer (v r : Rat) (s n : Nat) (hn : n≤s+1) :
    layer (v*r) v s n=v^s*geom r n := by
  induction n with
  | zero => simp [layer,geom]
  | succ n ih =>
    have he : n+(s-n)=s := by omega
    have hp : v^n*v^(s-n)=v^s := by rw [← rat_pow_add,he]
    rw [layer,geom,ih (by omega),rat_mul_pow]
    calc
      _ = v^s*geom r n + (v^n*v^(s-n))*r^n := by grind
      _ = _ := by rw [hp]; grind

theorem weighted_layer_closed (v r : Rat) (s n : Nat) (hn : n≤s+1) :
    (1-r)*layer (v*r) v s n=v^s*(1-r^n) := by
  rw [weighted_layer v r s n hn]
  calc
    _ = v^s*((1-r)*geom r n) := by grind
    _ = _ := by rw [geom_identity]

def completeLayers (v r : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => completeLayers v r n+layer (v*r) v n (n+1)

theorem complete_layers_sum (v r : Rat) (n : Nat) :
    (1-r)*completeLayers v r n=geom v n-r*geom (v*r) n := by
  induction n with
  | zero => simp [completeLayers,geom]; grind
  | succ n ih =>
    rw [completeLayers,geom,geom]
    calc
      _ = (1-r)*completeLayers v r n+(1-r)*layer (v*r) v n (n+1) := by grind
      _ = (geom v n-r*geom (v*r) n)+v^n*(1-r^(n+1)) := by
        rw [ih,weighted_layer_closed v r n (n+1) (by omega)]
      _ = _ := by rw [Rat.pow_succ,rat_mul_pow]; grind

-- Complete partial-layer summation. The parameter h is the number of
-- allowed i values at the first partial layer; h-k*n stays nonnegative.
-- Let w satisfy w*r^k=v. Then the two terms are geometric in the layer.
def partialLayers (v r : Rat) (k B h : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => partialLayers v r k B h n+layer (v*r) v (B+n) (h-k*n)

theorem rat_pow_mul (r : Rat) (a b : Nat) : r^(a*b)=(r^a)^b := by
  induction b with
  | zero => simp [Rat.pow_zero]
  | succ b ih => rw [Nat.mul_succ,rat_pow_add,ih,Rat.pow_succ]

theorem partial_layers_sum (v r w : Rat) (k B h n : Nat)
    (hw : w*r^k=v) (hh : h≤B+1) (hn : k*(n-1)≤h) :
    (1-r)*partialLayers v r k B h n=
      v^B*geom v n-v^B*r^h*geom w n := by
  induction n with
  | zero => simp [partialLayers,geom]; grind
  | succ n ih =>
    have hkn : k*n≤h := by simpa using hn
    have hprem : k*(n-1)≤h := Nat.le_trans (Nat.mul_le_mul_left k (by omega)) hkn
    have hl : h-k*n≤B+n+1 := by omega
    have hp : v^n=w^n*r^(k*n) := by
      rw [←hw,rat_mul_pow,rat_pow_mul]
    have he : k*n+(h-k*n)=h := by omega
    have hq : r^(k*n)*r^(h-k*n)=r^h := by rw [←rat_pow_add,he]
    have hterm : v^(B+n)*r^(h-k*n)=v^B*r^h*w^n := by
      rw [rat_pow_add,hp]
      calc
        _ = v^B*w^n*(r^(k*n)*r^(h-k*n)) := by grind
        _ = _ := by rw [hq]; grind
    rw [partialLayers,geom,geom]
    calc
      _ = (1-r)*partialLayers v r k B h n +
          (1-r)*layer (v*r) v (B+n) (h-k*n) := by grind
      _ = (v^B*geom v n-v^B*r^h*geom w n)+
          v^(B+n)*(1-r^(h-k*n)) := by
        rw [ih hprem,weighted_layer_closed v r (B+n) (h-k*n) hl]
      _ = _ := by
        have hv : v^(B+n)=v^B*v^n := rat_pow_add v B n
        grind

-- The path recurrence and its dominant/subdominant solution are universal.
def path (p q : Rat) : Nat → Rat
  | 0 => 1
  | 1 => 1
  | n+2 => q*path p q (n+1)+p*q*path p q n

theorem path_root_solution (p q l m u v : Rat)
    (hl : l*l=q*l+p*q) (hm : m*m=q*m+p*q)
    (h0 : u+v=1) (h1 : u*l+v*m=1) (n : Nat) :
    path p q n=u*l^n+v*m^n := by
  match n with
  | 0 => simp [path,Rat.pow_zero,h0]
  | 1 => simpa [path,Rat.pow_succ,Rat.pow_zero] using h1.symm
  | n+2 =>
    have H0 := path_root_solution p q l m u v hl hm h0 h1 n
    have H1 := path_root_solution p q l m u v hl hm h0 h1 (n+1)
    rw [path,H0,H1]
    simp only [Rat.pow_succ]
    calc
      _ = u*l^n*(q*l+p*q)+v*m^n*(q*m+p*q) := by grind
      _ = _ := by rw [←hl,←hm]; grind

-- Characteristic equation at one, used for the p^2-scaled poles.
theorem root_at_one (p q l m : Rat)
    (hq : q=1-p) (hs : l+m=q) (hp : l*m= -(p*q)) :
    (1-l)*(1-m)=p*p := by grind

#print axioms dominant_root_telescope
#print axioms telescope_sum
#print axioms pair_coordinates
#print axioms coordinate_inverse
#print axioms parity_coordinates
#print axioms triangle_layer
#print axioms triangle_membership
#print axioms complete_layer
#print axioms partial_layer
#print axioms empty_layer
#print axioms geom_identity
#print axioms rat_pow_add
#print axioms rat_mul_pow
#print axioms weighted_layer
#print axioms weighted_layer_closed
#print axioms complete_layers_sum
#print axioms rat_pow_mul
#print axioms partial_layers_sum
#print axioms path_root_solution
#print axioms root_at_one
end FringeRoot71
