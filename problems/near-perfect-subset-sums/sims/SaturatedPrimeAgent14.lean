import SaturatedGroupAgent14
namespace Sniper.Agent14
namespace Poly14

-- Integer coefficient functions with an explicit finite support bound.
-- Congruence is coefficientwise divisibility, so no field or polynomial
-- library is assumed. The only cancellation hypothesis used below is prime.
abbrev Poly := Nat -> Int

def Supp (n : Nat) (f : Poly) : Prop := forall k, n<=k -> f k=0
def Monic (n : Nat) (f : Poly) : Prop := Supp (n+1) f ∧ f n=1
def Zero : Poly := fun _ => 0
def C (a : Int) : Poly := fun k => if k=0 then a else 0
def Add (f g : Poly) : Poly := fun k => f k+g k
def Scale (a : Int) (f : Poly) : Poly := fun k => a*f k
def Tail (f : Poly) : Poly := fun k => f (k+1)
def Lin (a : Int) (f : Poly) : Poly
  | 0 => a*f 0
  | k+1 => f k+a*f (k+1)
def Deriv (f : Poly) : Poly := fun k => ((k+1:Nat):Int)*f (k+1)

def Sh : Nat -> Int -> Poly -> Poly
  | 0,_,_ => Zero
  | n+1,a,f => Add (C (f 0)) (Lin a (Sh n a (Tail f)))

theorem add_assoc (f g h : Poly) : Add (Add f g) h=Add f (Add g h) := by funext k; simp [Add,Int.add_assoc]
theorem add_comm (f g : Poly) : Add f g=Add g f := by funext k; simp [Add,Int.add_comm]
@[simp] theorem add_zero (f : Poly) : Add f Zero=f := by funext k; simp [Add,Zero]
@[simp] theorem zero_add (f : Poly) : Add Zero f=f := by funext k; simp [Add,Zero]
@[simp] theorem c_zero : C 0=Zero := by funext k; simp [C,Zero]
@[simp] theorem scale_zero (a : Int) : Scale a Zero=Zero := by funext k; simp [Scale,Zero]
@[simp] theorem lin_zero (a : Int) : Lin a Zero=Zero := by funext k; cases k <;> simp [Lin,Zero]
@[simp] theorem tail_zero : Tail Zero=Zero := rfl
@[simp] theorem deriv_zero : Deriv Zero=Zero := by funext k; simp [Deriv,Zero]
@[simp] theorem tail_c (a : Int) : Tail (C a)=Zero := by funext k; simp [Tail,C,Zero]
@[simp] theorem deriv_c (a : Int) : Deriv (C a)=Zero := by funext k; simp [Deriv,C,Zero]

theorem c_add (a b : Int) : C (a+b)=Add (C a) (C b) := by funext k; cases k <;> simp [C,Add]
theorem c_scale (a b : Int) : C (a*b)=Scale a (C b) := by funext k; cases k <;> simp [C,Scale]
theorem lin_add (a : Int) (f g : Poly) : Lin a (Add f g)=Add (Lin a f) (Lin a g) := by
  funext k; cases k <;> simp [Lin,Add,Int.mul_add] <;> omega
theorem lin_scale (a b : Int) (f : Poly) : Lin a (Scale b f)=Scale b (Lin a f) := by
  funext k; cases k <;> simp [Lin,Scale,Int.mul_add] <;> grind
theorem lin_param (a b : Int) (f : Poly) : Lin (a+b) f=Add (Lin a f) (Scale b f) := by
  funext k; cases k <;> simp [Lin,Add,Scale,Int.add_mul,Int.add_assoc]
theorem lin_comm (a b : Int) (f : Poly) : Lin a (Lin b f)=Lin b (Lin a f) := by
  funext k; cases k with
  | zero => simp [Lin]; grind
  | succ k => cases k <;> simp [Lin] <;> grind

theorem scale_add (a : Int) (f g : Poly) : Scale a (Add f g)=Add (Scale a f) (Scale a g) := by funext k; simp [Scale,Add,Int.mul_add]
theorem tail_lin (a : Int) (f : Poly) : Tail (Lin a f)=Add f (Scale a (Tail f)) := rfl

theorem supp_tail {n : Nat} {f : Poly} (h : Supp (n+1) f) : Supp n (Tail f) := by
  intro k hk; exact h (k+1) (by omega)
theorem supp_lin {n : Nat} {f : Poly} (h : Supp n f) (a : Int) : Supp (n+1) (Lin a f) := by
  intro k hk; cases k with
  | zero => omega
  | succ k => simp [Lin,h k (by omega),h (k+1) (by omega)]
theorem supp_add {n : Nat} {f g : Poly} (hf : Supp n f) (hg : Supp n g) : Supp n (Add f g) := by
  intro k hk; simp [Add,hf k hk,hg k hk]
theorem supp_c (a : Int) (n : Nat) : Supp (n+1) (C a) := by
  intro k hk
  have hk' : k≠0 := by omega
  simp [C,hk']
theorem supp_scale {n : Nat} {f : Poly} (h : Supp n f) (a : Int) : Supp n (Scale a f) := by intro k hk; simp [Scale,h k hk]
theorem supp_deriv {n : Nat} {f : Poly} (h : Supp (n+1) f) : Supp n (Deriv f) := by intro k hk; simp [Deriv,h (k+1) (by omega)]
theorem sh_supp (n : Nat) (a : Int) (f : Poly) : Supp n (Sh n a f) := by
  induction n generalizing f with
  | zero => intro k hk; rfl
  | succ n ih => exact supp_add (supp_c _ n) (supp_lin (ih _) a)
theorem sh_top (n : Nat) (a : Int) (f : Poly) : Sh (n+1) a f n=f n := by
  induction n generalizing f with
  | zero => simp [Sh,Add,C,Lin,Zero]
  | succ n ih =>
    change C (f 0) (n+1) + Lin a (Sh (n+1) a (Tail f)) (n+1)=f (n+1)
    simp only [C,Nat.succ_ne_zero,if_false,Lin,Int.zero_add]
    rw [ih (Tail f),sh_supp (n+1) a (Tail f) (n+1) (by omega)]
    simp [Tail]

theorem sh_add (n : Nat) (a : Int) (f g : Poly) : Sh n a (Add f g)=Add (Sh n a f) (Sh n a g) := by
  induction n generalizing f g with
  | zero => simp [Sh]
  | succ n ih =>
    have ht : Tail (Add f g)=Add (Tail f) (Tail g) := rfl
    simp only [Sh,ht,ih,lin_add]
    funext k; simp [Add,c_add]; omega

theorem sh_scale (n : Nat) (a b : Int) (f : Poly) : Sh n a (Scale b f)=Scale b (Sh n a f) := by
  induction n generalizing f with
  | zero => simp [Sh]
  | succ n ih =>
    have ht : Tail (Scale b f)=Scale b (Tail f) := rfl
    simp only [Sh,ht,ih,lin_scale,scale_add]
    rw [show Scale b f 0=b*f 0 from rfl,c_scale]

@[simp] theorem sh_zero (n : Nat) (a : Int) : Sh n a Zero=Zero := by
  induction n with
  | zero => rfl
  | succ n ih => simp [Sh,ih,Zero]

theorem sh_c (n : Nat) (a b : Int) : Sh (n+1) a (C b)=C b := by simp [Sh,C]

theorem sh_pad (n : Nat) (a : Int) (f : Poly) (h : Supp n f) : Sh (n+1) a f=Sh n a f := by
  induction n generalizing f with
  | zero => have hf : f=Zero := by funext k; exact h k (by omega)
            simp [hf]
  | succ n ih =>
    change Add (C (f 0)) (Lin a (Sh (n+1) a (Tail f))) = Add (C (f 0)) (Lin a (Sh n a (Tail f)))
    rw [ih (Tail f) (supp_tail h)]

theorem sh_lmul (n : Nat) (a b : Int) (f : Poly) (h : Supp n f) :
    Sh (n+1) a (Lin b f)=Lin (a+b) (Sh n a f) := by
  induction n generalizing f with
  | zero => have hf : f=Zero := by funext k; exact h k (by omega)
            simp [hf]
  | succ n ih =>
    rw [Sh,tail_lin,sh_add,sh_scale,sh_pad n a (Tail f) (supp_tail h),lin_add,lin_scale,lin_param]
    have he : C (Lin b f 0)=Scale b (C (f 0)) := c_scale b (f 0)
    rw [he]
    have hsh : Sh (n+1) a f=Add (C (f 0)) (Lin a (Sh n a (Tail f))) := rfl
    conv => rhs; arg 2; rw [hsh,scale_add]
    funext k; simp only [Add]; omega

theorem sh_comp (n : Nat) (a b : Int) (f : Poly) : Sh n b (Sh n a f)=Sh n (a+b) f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    conv => lhs; arg 3; rw [Sh]
    rw [sh_add,sh_c,sh_lmul n b a _ (sh_supp n a (Tail f)),ih,Int.add_comm b a]
    rfl

theorem sh_at_zero (n : Nat) (f : Poly) (h : Supp n f) : Sh n 0 f=f := by
  induction n generalizing f with
  | zero => funext k; exact (h k (by omega)).symm
  | succ n ih => rw [Sh,ih (Tail f) (supp_tail h)]; funext k; cases k <;> simp [Add,C,Lin,Tail]

theorem deriv_lin (a : Int) (f : Poly) : Deriv (Lin a f)=Add f (Lin a (Deriv f)) := by
  funext k; cases k with
  | zero => simp [Deriv,Lin,Add]
  | succ k => simp [Deriv,Lin,Add,Int.natCast_succ]; grind

theorem deriv_add (f g : Poly) : Deriv (Add f g)=Add (Deriv f) (Deriv g) := by funext k; simp [Deriv,Add,Int.mul_add]
theorem deriv_tail_formula (f : Poly) : Deriv f=Add (Tail f) (Lin 0 (Deriv (Tail f))) := by
  funext k; cases k with
  | zero => simp [Deriv,Tail,Add,Lin]
  | succ k => simp [Deriv,Tail,Add,Lin,Int.natCast_succ]; grind

theorem deriv_sh (n : Nat) (a : Int) (f : Poly) (h : Supp (n+1) f) : Deriv (Sh (n+1) a f)=Sh n a (Deriv f) := by
  induction n generalizing f with
  | zero => simp [Sh,deriv_add,deriv_lin]
  | succ n ih =>
    rw [Sh,deriv_add,deriv_c,zero_add,deriv_lin,ih (Tail f) (supp_tail h)]
    conv => rhs; arg 3; rw [deriv_tail_formula]
    rw [sh_add,sh_lmul n a 0 _ (supp_deriv (supp_tail h)),Int.add_zero]


def EqMod (p : Int) (f g : Poly) : Prop := forall k, p ∣ f k-g k

theorem eqmod_refl (p : Int) (f : Poly) : EqMod p f f := by intro k; simp
theorem eqmod_symm {p : Int} {f g : Poly} (h : EqMod p f g) : EqMod p g f := by
  intro k; have he : g k-f k= -(f k-g k) := by omega
  rw [he,Int.dvd_neg]; exact h k
theorem eqmod_trans {p : Int} {f g h : Poly} (h1 : EqMod p f g) (h2 : EqMod p g h) : EqMod p f h := by
  intro k; have he : f k-h k=(f k-g k)+(g k-h k) := by omega
  rw [he]; exact Int.dvd_add (h1 k) (h2 k)
theorem eqmod_add {p : Int} {f g u v : Poly} (h1 : EqMod p f u) (h2 : EqMod p g v) : EqMod p (Add f g) (Add u v) := by
  intro k; change p ∣ f k+g k-(u k+v k)
  have he : f k+g k-(u k+v k)=(f k-u k)+(g k-v k) := by omega
  rw [he]; exact Int.dvd_add (h1 k) (h2 k)
theorem eqmod_scale {p : Int} {f g : Poly} (a : Int) (h : EqMod p f g) : EqMod p (Scale a f) (Scale a g) := by
  intro k; change p ∣ a*f k-a*g k
  rw [← Int.mul_sub]; exact Int.dvd_mul_of_dvd_right (h k)
theorem eqmod_c {p a b : Int} (h : p ∣ a-b) : EqMod p (C a) (C b) := by
  intro k; cases k <;> simp [C,h]
theorem eqmod_lin {p : Int} {f g : Poly} (a : Int) (h : EqMod p f g) : EqMod p (Lin a f) (Lin a g) := by
  intro k; cases k with
  | zero => simp only [Lin,← Int.mul_sub]; exact Int.dvd_mul_of_dvd_right (h 0)
  | succ k => simp only [Lin]; have he : f k+a*f (k+1)-(g k+a*g (k+1))=(f k-g k)+a*(f (k+1)-g (k+1)) := by grind
              rw [he]; exact Int.dvd_add (h k) (Int.dvd_mul_of_dvd_right (h (k+1)))
theorem eqmod_sh {p : Int} {f g : Poly} (n : Nat) (a : Int) (h : EqMod p f g) : EqMod p (Sh n a f) (Sh n a g) := by
  induction n generalizing f g with
  | zero => exact eqmod_refl _ _
  | succ n ih => exact eqmod_add (eqmod_c (h 0)) (eqmod_lin a (ih (fun k => h (k+1))))
theorem eqmod_deriv {p : Int} {f g : Poly} (h : EqMod p f g) : EqMod p (Deriv f) (Deriv g) := by
  intro k; change p ∣ ((k+1:Nat):Int)*f (k+1)-((k+1:Nat):Int)*g (k+1)
  rw [← Int.mul_sub]; exact Int.dvd_mul_of_dvd_right (h (k+1))
theorem dvd_transport {p a b : Int} (h : p ∣ a-b) : (p ∣ a) ↔ (p ∣ b) := by
  constructor
  · intro ha
    have hh := Int.dvd_sub ha h
    have he : a-(a-b)=b := by omega
    rwa [he] at hh
  · intro hb
    have hh := Int.dvd_add h hb
    have he : a-b+b=a := by omega
    rwa [he] at hh

def Order (p : Int) (f : Poly) (t : Nat) : Prop := (forall k, k<t -> p ∣ f k) ∧ ¬p ∣ f t

theorem order_congr {p : Int} {f g : Poly} {t : Nat} (h : EqMod p f g) (ht : Order p f t) : Order p g t := by
  refine ⟨fun k hk => (dvd_transport (h k)).mp (ht.1 k hk),?_⟩
  intro hh; exact ht.2 ((dvd_transport (h t)).mpr hh)

theorem order_unique {p : Int} {f : Poly} {s t : Nat} (hs : Order p f s) (ht : Order p f t) : s=t := by
  by_cases hlt : s<t
  · exact False.elim (hs.2 (ht.1 s hlt))
  · by_cases hgt : t<s
    · exact False.elim (ht.2 (hs.1 t hgt))
    · omega

theorem order_exists (p : Int) (f : Poly) (n : Nat) (hn : ¬p ∣ f n) : Exists fun t => t<=n ∧ Order p f t := by
  induction n generalizing f with
  | zero => exact ⟨0,by omega,fun k hk => False.elim (by omega),hn⟩
  | succ n ih =>
    by_cases h : p ∣ f 0
    · obtain ⟨t,ht,ho⟩ := ih (Tail f) hn
      refine ⟨t+1,by omega,?_,ho.2⟩
      intro k hk
      cases k with
      | zero => exact h
      | succ k => exact ho.1 k (by omega)
    · exact ⟨0,by omega,fun k hk => False.elim (by omega),h⟩

-- Work modulo a prime. This is precisely the integral-domain cancellation
-- property, not an assumption about the polynomial or its roots.
def PrimeMod (p : Int) : Prop := 1<p ∧ forall a b : Int, p ∣ a*b -> (p ∣ a) ∨ (p ∣ b)

theorem prime_not_one {p : Int} (hp : PrimeMod p) : ¬p ∣ (1:Int) := by
  intro h; have := Int.emod_eq_zero_of_dvd h
  rw [Int.emod_eq_of_lt (by omega) hp.1] at this
  omega

theorem order_lin_zero {p a : Int} {f : Poly} {t : Nat} (ha : p ∣ a) (ht : Order p f t) : Order p (Lin a f) (t+1) := by
  constructor
  · intro k hk; cases k with
    | zero => exact Int.dvd_mul_of_dvd_left ha
    | succ k => exact Int.dvd_add (ht.1 k (by omega)) (Int.dvd_mul_of_dvd_left ha)
  · intro h
    have hh := Int.dvd_sub h (Int.dvd_mul_of_dvd_left (c:=f (t+1)) ha)
    have he : Lin a f (t+1)-a*f (t+1)=f t := by simp [Lin]
    rw [he] at hh
    exact ht.2 hh

theorem order_lin_unit {p a : Int} (hp : PrimeMod p) {f : Poly} {t : Nat} (ha : ¬p ∣ a) (ht : Order p f t) : Order p (Lin a f) t := by
  constructor
  · intro k hk; cases k with
    | zero => exact Int.dvd_mul_of_dvd_right (ht.1 0 hk)
    | succ k => exact Int.dvd_add (ht.1 k (by omega)) (Int.dvd_mul_of_dvd_right (ht.1 (k+1) hk))
  · intro h
    cases t with
    | zero => exact ht.2 ((hp.2 a (f 0) h).resolve_left ha)
    | succ t =>
      have h' := Int.dvd_sub h (ht.1 t (by omega))
      have he : Lin a f (t+1)-f t=a*f (t+1) := by simp [Lin]; omega
      rw [he] at h'
      exact ht.2 ((hp.2 _ _ h').resolve_left ha)

theorem monic_shift {n : Nat} {f : Poly} (h : Monic n f) (a : Int) : Monic n (Sh (n+1) a f) := ⟨sh_supp _ _ _,(sh_top n a f).trans h.2⟩

theorem root_factor {p : Int} {n : Nat} {f : Poly} (h : Monic (n+1) f) (x : Int)
    (hz : p ∣ Sh (n+2) x f 0) : Exists fun g => Monic n g ∧ EqMod p f (Lin (-x) g) := by
  let H := Sh (n+2) x f
  let g := Sh (n+1) (-x) (Tail H)
  have hH : Monic (n+1) H := monic_shift h x
  have ht : Monic n (Tail H) := ⟨supp_tail hH.1,hH.2⟩
  have hg := monic_shift ht (-x)
  refine ⟨g,hg,?_⟩
  have he : EqMod p H (Lin 0 (Tail H)) := by
    intro k; cases k with
    | zero => simpa [Lin] using hz
    | succ k => simp [Lin,Tail]
  have hh := eqmod_sh (n+2) (-x) he
  rw [show Sh (n+2) (-x) H=f by dsimp [H]; rw [sh_comp,Int.add_right_neg,sh_at_zero _ _ h.1]] at hh
  rw [sh_lmul (n+1) (-x) 0 _ ht.1,Int.add_zero] at hh
  exact hh

theorem order_after_factor {p : Int} (hp : PrimeMod p) {n : Nat} {f g : Poly} (hg : Monic n g)
    (x y : Int) (he : EqMod p f (Lin (-x) g)) (t : Nat) (ht : Order p (Sh (n+2) y f) t) :
    Exists fun u => Order p (Sh (n+1) y g) u ∧ (if p ∣ y-x then t=u+1 else t=u) := by
  have hmono := monic_shift hg y
  obtain ⟨u,hu,ho⟩ := order_exists p (Sh (n+1) y g) n (by rw [hmono.2]; exact prime_not_one hp)
  refine ⟨u,ho,?_⟩
  have hh := eqmod_sh (n+2) y he
  rw [sh_lmul (n+1) y (-x) g hg.1] at hh
  have hL := order_congr hh ht
  by_cases h : p ∣ y-x
  · rw [if_pos h]
    exact order_unique hL (order_lin_zero (by simpa [Int.sub_eq_add_neg] using h) ho)
  · rw [if_neg h]
    exact order_unique hL (order_lin_unit hp (by simpa [Int.sub_eq_add_neg] using h) ho)


-- Root orders at pairwise distinct residues sum to at most the degree.
-- Factor removal is explicit: shift to the root, drop the constant
-- coefficient, shift back. There is no unproved factorization oracle.
theorem total_root_orders {p : Int} (hp : PrimeMod p) (n : Nat) (f : Poly) (hf : Monic n f)
    (rs : List Int) (hn : rs.Nodup)
    (hd : forall x y, x∈rs -> y∈rs -> x≠y -> ¬p ∣ y-x)
    (t : Int -> Nat) (ht : forall x, x∈rs -> Order p (Sh (n+1) x f) (t x)) :
    ls rs (fun x => (t x:Int)) <= (n:Int) := by
  induction n generalizing f t with
  | zero =>
    have he : ls rs (fun x => (t x:Int))=ls rs (fun _ => 0) := by
      apply ls_congr; intro x hx
      have hm := monic_shift hf x
      have h0 : Order p (Sh 1 x f) 0 := ⟨fun k hk => False.elim (by omega),by rw [hm.2]; exact prime_not_one hp⟩
      have hh := order_unique (ht x hx) h0
      simp [hh]
    rw [he,ls_const]; simp
  | succ n ih =>
    by_cases hpos : Exists fun x : Int => x∈rs ∧ 0<t x
    · obtain ⟨x,hx,hxpos⟩ := hpos
      have hroot := (ht x hx).1 0 hxpos
      obtain ⟨g,hg,hfac⟩ := root_factor hf x hroot
      let u := fun y : Int => if y=x then t y-1 else t y
      have hu : forall y, y∈rs -> Order p (Sh (n+1) y g) (u y) := by
        intro y hy
        obtain ⟨v,hv,he⟩ := order_after_factor hp hg x y hfac (t y) (ht y hy)
        by_cases hyx : y=x
        · subst y
          simp only [Int.sub_self,Int.dvd_zero,if_pos] at he
          have hv' : t x-1=v := by omega
          simpa [u,hv'] using hv
        · have hh := hd x y hx hy (Ne.symm hyx)
          rw [if_neg hh] at he
          simpa [u,hyx,he] using hv
      have hi := ih g hg u hu
      have he : ls rs (fun y => (t y:Int))=ls rs (fun y => (u y:Int)+(if x=y then 1 else 0)) := by
        apply ls_congr; intro y hy
        by_cases h : y=x
        · subst y; simp [u]; omega
        · simp [u,h,Ne.symm h]
      rw [he,ls_add,ls_indicator_one rs x hn,if_pos hx]
      omega
    · have he : ls rs (fun x => (t x:Int))=ls rs (fun _ => 0) := by
        apply ls_congr; intro x hx
        have hh : ¬0<t x := fun h => hpos ⟨x,hx,h⟩
        omega
      rw [he,ls_const]; simp; omega

-- The monic degree-j truncated characteristic polynomial of an indexed list.
def P (L : List Int) (j : Nat) : Poly := fun k => if k<=j then (-1:Int)^(j-k)*elem L (j-k) else 0

theorem P_monic (L : List Int) (j : Nat) : Monic j (P L j) := by
  constructor
  · intro k hk
    have hh : ¬k<=j := by omega
    simp [P,hh]
  · simp [P]

theorem P_perm {L M : List Int} (h : L.Perm M) (j : Nat) : P L j=P M j := by
  funext k; simp [P,elem_perm h]

theorem P_eval (L : List Int) (j : Nat) (x : Int) : Sh (j+1) x (P L j) 0=evalTrunc L x j := by
  induction j with
  | zero => simp [Sh,Add,C,Lin,Zero,P,evalTrunc]
  | succ j ih =>
    have ht : Tail (P L (j+1))=P L j := by
      funext k; simp only [Tail,P]; have h : (k+1<=j+1) ↔ k<=j := by omega
      have he : j+1-(k+1)=j-k := by omega
      simp [h,he]
    change Add (C (P L (j+1) 0)) (Lin x (Sh (j+1) x (Tail (P L (j+1))))) 0 = _
    rw [ht]; simp only [Add,C,if_pos,Lin,ih,evalTrunc,P,Nat.zero_le,Nat.sub_zero]; omega

theorem P_cons (a : Int) (L : List Int) (j : Nat) :
    P (a::L) (j+1)=Add (Lin (-a) (P L j)) (C ((-1:Int)^(j+1)*elem L (j+1))) := by
  funext k
  cases k with
  | zero =>
    simp only [P,Nat.zero_le,if_pos,Nat.sub_zero,Add,C,Lin,elem_rec,Int.pow_succ]
    grind
  | succ k =>
    by_cases hk : k<=j
    · have hk' : k+1<=j+1 := by omega
      simp only [P,hk,hk',if_pos,Add,C,Nat.succ_ne_zero,if_false,Int.add_zero,Lin]
      have he : j+1-(k+1)=j-k := by omega
      rw [he]
      by_cases heq : k=j
      · subst k; have hh : ¬j+1<=j := by omega
        simp [hh]
      · have hk1 : k+1<=j := by omega
        have hd : j-k=j-(k+1)+1 := by omega
        rw [if_pos hk1,hd,elem_rec,Int.pow_succ]
        grind
    · have hk' : ¬k+1<=j+1 := by omega
      have hk1 : ¬k+1<=j := by omega
      simp [P,Add,Lin,C,hk,hk',hk1]

theorem deletion_perm (L : List Int) (a : Int × List Int) (h : a∈deletions L) : L.Perm (a.1::a.2) := by
  induction L generalizing a with
  | nil => simp [deletions] at h
  | cons x L ih =>
    simp only [deletions,List.mem_cons,List.mem_map] at h
    rcases h with rfl | ⟨b,hb,rfl⟩
    · rfl
    · exact (List.Perm.cons x (ih b hb)).trans (List.Perm.swap b.1 x b.2)

theorem deletion_labels (L : List Int) : (deletions L).map Prod.fst=L := by
  induction L with
  | nil => rfl
  | cons x L ih => simp [deletions,List.map_map,Function.comp_def,ih]

theorem P_deletion_factor (p : Int) (L : List Int) (j : Nat) (a : Int × List Int) (ha : a∈deletions L)
    (h : p ∣ elem a.2 (j+1)) : EqMod p (P L (j+1)) (Lin (-a.1) (P a.2 j)) := by
  rw [P_perm (deletion_perm L a ha),P_cons]
  intro k; change p ∣ Lin (-a.1) (P a.2 j) k+C ((-1:Int)^(j+1)*elem a.2 (j+1)) k-Lin (-a.1) (P a.2 j) k
  have he : Lin (-a.1) (P a.2 j) k+C ((-1:Int)^(j+1)*elem a.2 (j+1)) k-Lin (-a.1) (P a.2 j) k = C ((-1:Int)^(j+1)*elem a.2 (j+1)) k := by omega
  rw [he]
  cases k <;> simp [C,Int.dvd_mul_of_dvd_right h]

-- Deletion incidence: every i-subset survives precisely m-i deletions.
theorem deletion_elem_sum (L : List Int) (i : Nat) :
    ls (deletions L) (fun a => elem a.2 i) = ((L.length:Int)-(i:Int))*elem L i := by
  induction L generalizing i with
  | nil => cases i <;> simp [deletions,elem_empty]
  | cons x L ih =>
    cases i with
    | zero =>
      have he : ls (deletions (x::L)) (fun a => elem a.2 0)=ls (deletions (x::L)) (fun _ => 1) := by apply ls_congr; intro a ha; simp
      rw [he,ls_const,deletions_length]; simp
    | succ i =>
      simp only [deletions,ls_cons,ls_map,elem_rec,List.length_cons,Int.natCast_succ]
      rw [ls_add,ls_mul,ih (i+1),ih i]
      grind

-- Shift distributes over an arbitrary finite sum of coefficient functions.
theorem sh_sum {B : Type} (L : List B) (F : B -> Poly) (n : Nat) (x : Int) :
    Sh n x (fun k => ls L (fun a => F a k)) = fun k => ls L (fun a => Sh n x (F a) k) := by
  induction L with
  | nil => exact sh_zero n x
  | cons a L ih =>
    change Sh n x (Add (F a) (fun k => ls L (fun b => F b k)))=Add (Sh n x (F a)) (fun k => ls L (fun b => Sh n x (F b) k))
    rw [sh_add,ih]

-- P'=sum of its deleted-label quotients in characteristic p, provided
-- the total indexed size is congruent to j (the degree).
theorem derivative_deletion (p : Int) (L : List Int) (j : Nat) (hm : p ∣ (L.length:Int)-((j+1:Nat):Int)) :
    EqMod p (Deriv (P L (j+1))) (fun k => ls (deletions L) (fun a => P a.2 j k)) := by
  intro k
  by_cases hk : k<=j
  · have hk' : k+1<=j+1 := by omega
    have he : j+1-(k+1)=j-k := by omega
    simp only [Deriv,P,hk,hk',if_pos,he]
    rw [ls_mul,deletion_elem_sum]
    have hs : ((j-k:Nat):Int)=(j:Int)-(k:Int) := by omega
    have hform : ((k+1:Nat):Int)*((-1:Int)^(j-k)*elem L (j-k))-(-1:Int)^(j-k)*(((L.length:Int)-((j-k:Nat):Int))*elem L (j-k)) =
        -((L.length:Int)-((j+1:Nat):Int))*((-1:Int)^(j-k)*elem L (j-k)) := by rw [hs]; simp only [Int.natCast_succ]; grind
    rw [hform]
    exact Int.dvd_mul_of_dvd_left (Int.dvd_neg.mpr hm)
  · have hk' : ¬k+1<=j+1 := by omega
    simp only [Deriv,P,hk,hk',if_false,Int.mul_zero]
    rw [ls_const]; simp


theorem ls_count (L : List Int) (x : Int) : ls L (fun y => if y=x then 1 else 0)=(L.count x:Int) := by
  induction L with
  | nil => simp
  | cons y L ih =>
    rw [ls_cons,ih,List.count_cons]
    by_cases h : y=x <;> simp [h,Int.add_comm]

theorem deletion_count (L : List Int) (x : Int) : ls (deletions L) (fun a => if a.1=x then 1 else 0)=(L.count x:Int) := by
  have h := ls_map (deletions L) Prod.fst (fun y => if y=x then 1 else 0)
  rw [deletion_labels,ls_count] at h
  exact h.symm

theorem derivative_multiplicity {p : Int} (hp : PrimeMod p) (L : List Int) (j : Nat)
    (hm : p ∣ (L.length:Int)-((j+1:Nat):Int))
    (hd : forall a, a∈deletions L -> p ∣ elem a.2 (j+1))
    (x : Int) (hx : forall y, y∈L -> y≠x -> ¬p ∣ x-y)
    (t : Nat) (ht : Order p (Sh (j+2) x (P L (j+1))) t) :
    p ∣ (t:Int)-(L.count x:Int) := by
  let H := Sh (j+2) x (P L (j+1))
  by_cases ht0 : t=0
  · subst t
    have hnot : x∉L := by
      intro hmem
      have hm' : x∈(deletions L).map Prod.fst := by rwa [deletion_labels]
      obtain ⟨a,ha,haeq⟩ := List.mem_map.mp hm'
      have hfac := eqmod_sh (j+2) x (P_deletion_factor p L j a ha (hd a ha))
      rw [sh_lmul (j+1) x (-a.1) _ (P_monic a.2 j).1,haeq,Int.add_right_neg] at hfac
      have hh := hfac 0
      simp only [Lin,Int.zero_mul,Int.sub_zero] at hh
      exact ht.2 hh
    simp [List.count_eq_zero.mpr hnot]
  · have hpos : 0<t := by omega
    let k := t-1
    have hk : k+1=t := by omega
    have hdiff := eqmod_sh (j+1) x (derivative_deletion p L j hm)
    rw [← deriv_sh (j+1) x _ (P_monic L (j+1)).1,sh_sum] at hdiff
    have hsum : p ∣ (t:Int)*H t-ls (deletions L) (fun a => Sh (j+1) x (P a.2 j) k) := by
      have hh := hdiff k
      change p ∣ ((k+1:Nat):Int)*H (k+1)-ls (deletions L) (fun a => Sh (j+1) x (P a.2 j) k) at hh
      rwa [hk] at hh
    have hEach : forall a, a∈deletions L -> p ∣ Sh (j+1) x (P a.2 j) k-(if a.1=x then H t else 0) := by
      intro a ha
      have hfac := P_deletion_factor p L j a ha (hd a ha)
      have hmono := P_monic a.2 j
      obtain ⟨u,hu,he⟩ := order_after_factor hp hmono a.1 x hfac t ht
      by_cases hax : a.1=x
      · have hh := eqmod_sh (j+2) x hfac
        rw [sh_lmul (j+1) x (-a.1) _ hmono.1,hax,Int.add_right_neg] at hh
        have hv := hh t
        rw [← hk] at hv
        simp only [Lin,Int.zero_mul,Int.add_zero] at hv
        change p ∣ H (k+1)-Sh (j+1) x (P a.2 j) k at hv
        rw [hk] at hv
        simp only [hax,if_pos]
        exact (Int.dvd_neg.mp (by simpa [Int.neg_sub] using hv))
      · have hmem : a.1∈L := by rw [← deletion_labels L]; exact List.mem_map.mpr ⟨a,ha,rfl⟩
        have hne := hx a.1 hmem hax
        rw [if_neg hne] at he
        have hlt : k<u := by omega
        simpa [hax] using hu.1 k hlt
    have h2 := ls_dvd (deletions L) _ p hEach
    rw [ls_sub] at h2
    have hcount : ls (deletions L) (fun a => if a.1=x then H t else 0)=(L.count x:Int)*H t := by
      have he : ls (deletions L) (fun a => if a.1=x then H t else 0)=ls (deletions L) (fun a => H t*(if a.1=x then 1 else 0)) := by
        apply ls_congr; intro a ha; by_cases h : a.1=x <;> simp [h]
      rw [he,ls_mul,deletion_count,Int.mul_comm]
    rw [hcount] at h2
    have hh := Int.dvd_add hsum h2
    have hf : (t:Int)*H t-ls (deletions L) (fun a => Sh (j+1) x (P a.2 j) k)+
      (ls (deletions L) (fun a => Sh (j+1) x (P a.2 j) k)-(L.count x:Int)*H t)=((t:Int)-(L.count x:Int))*H t := by grind
    rw [hf] at hh
    exact (hp.2 _ _ hh).resolve_right ht.2

-- No splitting field or Newton/Vandermonde assumption: each actual residue
-- has multiplicity exactly its count modulo p, by the logarithmic derivative.
theorem residue_weight_bound (p : Nat) (hp : PrimeMod (p:Int)) (L : List Int) (j : Nat)
    (hj : j+1<p) (hm : (p:Int) ∣ (L.length:Int)-((j+1:Nat):Int))
    (hd : forall a, a∈deletions L -> (p:Int) ∣ elem a.2 (j+1))
    (rs : List Int) (hn : rs.Nodup) (hL : forall y, y∈L -> y∈rs)
    (hr : forall x y, x∈rs -> y∈rs -> x≠y -> ¬(p:Int) ∣ y-x) :
    ls rs (fun x => ((L.count x%p:Nat):Int)) <= ((j+1:Nat):Int) := by
  have he : forall x : Int, Exists fun t => t<=j+1 ∧ Order (p:Int) (Sh (j+2) x (P L (j+1))) t := by
    intro x; exact order_exists (p:Int) _ (j+1) (by rw [(monic_shift (P_monic L (j+1)) x).2]; exact prime_not_one hp)
  let t := fun x => Classical.choose (he x)
  have ht : forall x, t x<=j+1 ∧ Order (p:Int) (Sh (j+2) x (P L (j+1))) (t x) := fun x => Classical.choose_spec (he x)
  have htot := total_root_orders hp (j+1) (P L (j+1)) (P_monic L (j+1)) rs hn hr t (fun x hx => (ht x).2)
  have hf : ls rs (fun x => ((L.count x%p:Nat):Int)) = ls rs (fun x => (t x:Int)) := by
    apply ls_congr; intro x hx
    have hdiv := derivative_multiplicity hp L j hm hd x (fun y hy hyx => hr y x (hL y hy) hx hyx) (t x) (ht x).2
    have hmod := mod_eq_of_dvd hdiv
    have hlt : (t x:Int)<(p:Int) := by have := (ht x).1; omega
    rw [Int.emod_eq_of_lt (by omega) hlt] at hmod
    rw [Int.natCast_emod]
    exact hmod.symm
  rw [hf]; exact htot


-- A standard elementary primality predicate and Euclid's lemma.
def PrimeNat (p : Nat) : Prop := 1<p ∧ forall d : Nat, d∣p -> d=1 ∨ d=p

theorem prime_nat_mod (p : Nat) (hp : PrimeNat p) : PrimeMod (p:Int) := by
  refine ⟨by have := hp.1; omega,?_⟩
  intro a b hab
  have hdiv : p∣a.natAbs*b.natAbs := by
    have hh := Int.natAbs_dvd_natAbs.mpr hab
    simpa [Int.natAbs_mul] using hh
  by_cases ha : p∣a.natAbs
  · left; exact Int.natAbs_dvd_natAbs.mp (by simpa using ha)
  · have hc : Nat.Coprime p a.natAbs := by
      apply Nat.gcd_eq_one_iff.mpr
      intro d hd hda
      rcases hp.2 d hd with h | h
      · exact h
      · subst d; exact False.elim (ha hda)
    right
    exact Int.natAbs_dvd_natAbs.mp (by simpa using hc.dvd_of_dvd_mul_left hdiv)

theorem prime_small_not_dvd {p k : Nat} (hp : PrimeNat p) (h0 : 0<k) (hk : k<p) : ¬(p:Int) ∣ (k:Int) := by
  intro h; have hd : p∣k := Int.ofNat_dvd.mp h
  have hl := Nat.le_of_dvd h0 hd; omega

-- All intermediate binomial coefficients of a prime block are divisible by p.
theorem prime_choose (p : Nat) (hp : PrimeNat p) (k : Nat) (h0 : 0<k) (hk : k<p) : (p:Int) ∣ choose p k := by
  induction k with
  | zero => omega
  | succ k ih =>
    have he := choose_step p k (by omega)
    have hp' := prime_nat_mod p hp
    have hd : (p:Int) ∣ ((k+1:Nat):Int)*choose p (k+1) := by
      rw [he]
      by_cases h : k=0
      · subst k; simp
      · exact Int.dvd_mul_of_dvd_right (ih (by omega) (by omega))
    exact (hp'.2 _ _ hd).resolve_left (prime_small_not_dvd hp (by omega) hk)

-- An arbitrary test of the sum of an indexed r-subset, not just a power.
theorem test_cons (a : Int) (L : List Int) (k : Nat) (f : Int -> Int) :
    testMoment (a::L) (k+1) f=testMoment L (k+1) f+testMoment L k (fun t => f (a+t)) := by
  simp [testMoment,choices,ls_append,ls_map]
@[simp] theorem test_zero (L : List Int) (f : Int -> Int) : testMoment L 0 f=f 0 := by simp [testMoment,choices]

theorem test_perm {L M : List Int} (h : L.Perm M) (k : Nat) (f : Int -> Int) : testMoment L k f=testMoment M k f := by
  induction h generalizing k f with
  | nil => rfl
  | cons a h ih => cases k <;> simp [test_cons,ih]
  | swap a b L =>
    cases k with
    | zero => simp
    | succ k =>
      cases k with
      | zero => simp [test_cons]; omega
      | succ k =>
        simp only [test_cons,Int.add_assoc]
        have he : (fun t : Int => f (b+(a+t)))=(fun t : Int => f (a+(b+t))) := by funext t; congr 1; omega
        rw [he]; omega
  | trans h1 h2 ih1 ih2 => exact (ih1 k f).trans (ih2 k f)

theorem ls_swap {B C : Type} (xs : List B) (ys : List C) (f : B -> C -> Int) :
    ls xs (fun x => ls ys (f x))=ls ys (fun y => ls xs (fun x => f x y)) := by
  induction xs with
  | nil => simp only [ls_nil]; rw [ls_const]; simp
  | cons x xs ih => simp only [ls_cons,ih,← ls_add]

theorem subs_by_size {B : Type} (xs : List B) (f : List B -> Int) :
    ls (subs xs) f = ls (List.range (xs.length+1)) (fun k => ls (choices xs k) f) := by
  have he : ls (List.range (xs.length+1)) (fun k => ls (choices xs k) f)=
      ls (List.range (xs.length+1)) (fun k => ls (subs xs) (fun s => if s.length=k then f s else 0)) := by
    apply ls_congr; intro k hk; exact (ls_subs_slice xs k f).symm
  rw [he,ls_swap]
  apply ls_congr; intro s hs
  have hr : s.length∈List.range (xs.length+1) := List.mem_range.mpr (by have := subs_len xs s hs; omega)
  have hf : ls (List.range (xs.length+1)) (fun k => if s.length=k then f s else 0) =
      ls (List.range (xs.length+1)) (fun k => f s*(if s.length=k then 1 else 0)) := by
    apply ls_congr; intro k hk; by_cases h : s.length=k <;> simp [h]
  rw [hf,ls_mul,ls_indicator_one _ _ List.nodup_range,if_pos hr,Int.mul_one]

theorem test_append (xs ys : List Int) (k : Nat) (f : Int -> Int) :
    testMoment (xs++ys) k f=ls (subs xs) (fun s => if s.length<=k then testMoment ys (k-s.length) (fun t => f (s.sum+t)) else 0) := by
  induction xs generalizing k f with
  | nil => simp [subs]
  | cons x xs ih =>
    cases k with
    | zero =>
      have he : ls (subs (x::xs)) (fun s => if s.length<=0 then testMoment ys (0-s.length) (fun t => f (s.sum+t)) else 0)=
          ls (subs (x::xs)) (fun s => if s.length=0 then f 0 else 0) := by
        apply ls_congr; intro s hs; cases s <;> simp
      rw [test_zero,he,ls_subs_slice]; simp [choices]
    | succ k =>
      rw [List.cons_append,test_cons,ih (k+1) f,ih k (fun t => f (x+t)),subs,ls_append,ls_map]
      congr 1
      apply ls_congr; intro s hs
      by_cases h : s.length<=k
      · have h' : (x::s).length<=k+1 := by simp; omega
        rw [if_pos h,if_pos h']
        have he : k+1-(x::s).length=k-s.length := by simp
        rw [he]; simp [List.sum_cons,Int.add_assoc]
      · have h' : ¬(x::s).length<=k+1 := by simp; omega
        rw [if_neg h,if_neg h']

theorem replicate_sum {x : Int} {n : Nat} {s : List Int} (hs : s.Sublist (List.replicate n x)) : s.sum=(s.length:Int)*x := by
  induction s with
  | nil => simp
  | cons a s ih =>
    have ha : a∈List.replicate n x := hs.subset (by simp)
    have he : a=x := (List.mem_replicate.mp ha).2
    have ht : s.Sublist (List.replicate n x) := (List.Sublist.cons a (List.Sublist.refl s)).trans hs
    simp only [List.sum_cons,List.length_cons,Int.natCast_succ,ih ht,he]; grind

-- Removing a full p-block of equal projected labels preserves every r-sum
-- count modulo p for r<p. This is the indexed Frobenius argument, proven
-- directly on subsets rather than an assumed group-ring identity.
theorem test_prime_block (p : Nat) (hp : PrimeNat p) (x : Int) (L : List Int) (r : Nat) (hr : r<p) (f : Int -> Int) :
    (p:Int) ∣ testMoment (List.replicate p x++L) r f-testMoment L r f := by
  rw [test_append,subs_by_size,List.length_replicate]
  have hsum : ls (List.range (p+1)) (fun k => ls (choices (List.replicate p x) k) (fun s => if s.length<=r then testMoment L (r-s.length) (fun t => f (s.sum+t)) else 0)) =
      ls (List.range (p+1)) (fun k => if k<=r then choose p k*testMoment L (r-k) (fun t => f ((k:Int)*x+t)) else 0) := by
    apply ls_congr; intro k hk
    have he : ls (choices (List.replicate p x) k) (fun s => if s.length<=r then testMoment L (r-s.length) (fun t => f (s.sum+t)) else 0)=
        ls (choices (List.replicate p x) k) (fun _ => if k<=r then testMoment L (r-k) (fun t => f ((k:Int)*x+t)) else 0) := by
      apply ls_congr; intro s hs
      rw [replicate_sum (choice_sub _ _ _ hs),choice_len _ _ _ hs]
    rw [he,ls_const,choice_count,List.length_replicate]
    by_cases h : k<=r <;> simp [h]
  rw [hsum]
  have hzero : ls (List.range (p+1)) (fun k => if k=0 then testMoment L r f else 0)=testMoment L r f := by
    have he : ls (List.range (p+1)) (fun k => if k=0 then testMoment L r f else 0)=
        ls (List.range (p+1)) (fun k => testMoment L r f*(if (0:Nat)=k then 1 else 0)) := by
      apply ls_congr; intro k hk; by_cases h : k=0
      · subst k; simp
      · simp [h,Ne.symm h]
    rw [he,ls_mul,ls_indicator_one _ _ List.nodup_range,if_pos (List.mem_range.mpr (by omega)),Int.mul_one]
  rw [← hzero,← ls_sub]
  apply ls_dvd; intro k hk
  by_cases h : k=0
  · subst k; simp
  · by_cases hk' : k<=r
    · simp only [h,if_pos hk',if_false,Int.sub_zero]
      exact Int.dvd_mul_of_dvd_left (prime_choose p hp k (by omega) (by omega))
    · simp [h,hk']


theorem extract_block (L : List Int) (x : Int) (n : Nat) (h : n<=L.count x) :
    Exists fun M => L.Perm (List.replicate n x++M) := by
  induction n generalizing L with
  | zero => exact ⟨L,by simp⟩
  | succ n ih =>
    have hx : x∈L := List.count_pos_iff.mp (by omega)
    have hh : n<=(L.erase x).count x := by rw [List.count_erase_self]; omega
    obtain ⟨M,hM⟩ := ih (L.erase x) hh
    exact ⟨M,(List.perm_cons_erase hx).trans (List.Perm.cons x hM)⟩

theorem count_sum (L rs : List Int) (hn : rs.Nodup) (hL : forall y, y∈L -> y∈rs) :
    ls rs (fun x => (L.count x:Int))=(L.length:Int) := by
  have he : ls rs (fun x => (L.count x:Int))=ls rs (fun x => ls L (fun y => if y=x then 1 else 0)) := by
    apply ls_congr; intro x hx; exact (ls_count L x).symm
  rw [he,ls_swap]
  have he' : ls L (fun y => ls rs (fun x => if y=x then 1 else 0))=ls L (fun _ => 1) := by
    apply ls_congr; intro y hy; rw [ls_indicator_one rs y hn,if_pos (hL y hy)]
  rw [he',ls_const]; simp

theorem test_vanish (p : Nat) (hp : PrimeNat p) (L rs : List Int) (hn : rs.Nodup)
    (hL : forall y, y∈L -> y∈rs) (r : Nat) (hr : r<p)
    (hW : ls rs (fun x => ((L.count x%p:Nat):Int)) < (r:Int)) (f : Int -> Int) : (p:Int) ∣ testMoment L r f := by
  by_cases h : Exists fun x : Int => x∈L ∧ p<=L.count x
  · obtain ⟨x,hx,hcount⟩ := h
    obtain ⟨M,hM⟩ := extract_block L x p hcount
    have hl := hM.length_eq
    simp only [List.length_append,List.length_replicate] at hl
    have hlen : M.length<L.length := by have := hp.1; omega
    have hMsub : forall y, y∈M -> y∈rs := fun y hy => hL y (hM.symm.subset (List.mem_append.mpr (Or.inr hy)))
    have hW' : ls rs (fun y => ((M.count y%p:Nat):Int)) < (r:Int) := by
      have he : ls rs (fun y => ((L.count y%p:Nat):Int))=ls rs (fun y => ((M.count y%p:Nat):Int)) := by
        apply ls_congr; intro y hy
        rw [hM.count_eq y,List.count_append,List.count_replicate]
        by_cases he : x=y <;> simp [he,Nat.add_mod]
      rwa [← he]
    have hi := test_vanish p hp M rs hn hMsub r hr hW' f
    have hd := test_prime_block p hp x M r hr f
    rw [test_perm hM]
    have hh := Int.dvd_add hd hi
    have he : testMoment (List.replicate p x++M) r f-testMoment M r f+testMoment M r f=testMoment (List.replicate p x++M) r f := by omega
    rwa [he] at hh
  · have he : ls rs (fun x => ((L.count x%p:Nat):Int)) = (L.length:Int) := by
      rw [← count_sum L rs hn hL]
      apply ls_congr; intro x hx
      by_cases hmem : x∈L
      · have hc : L.count x<p := by apply Nat.lt_of_not_ge; intro hh; exact h ⟨x,hmem,hh⟩
        simp [Nat.mod_eq_of_lt hc]
      · simp [List.count_eq_zero.mpr hmem]
    rw [he] at hW
    have hlen : L.length<r := by omega
    have hzero := choice_count L r
    rw [choose_outside _ _ hlen] at hzero
    have hnil : choices L r=[] := List.length_eq_zero_iff.mp (by omega)
    simp [testMoment,hnil]
termination_by L.length

-- The exact prime-order obstruction, purely on the actual indexed list.
-- If all degree-j deletions vanish, every r-subset sum count vanishes mod p.
theorem conditional_uniform_impossible (p : Nat) (hp : PrimeNat p) (L : List Int) (j r : Nat)
    (hj : j+1<r) (hr : r<p) (hm : (p:Int) ∣ (L.length:Int)-((j+1:Nat):Int))
    (hd : forall a, a∈deletions L -> (p:Int) ∣ elem a.2 (j+1))
    (rs : List Int) (hn : rs.Nodup) (hL : forall y, y∈L -> y∈rs)
    (hR : forall x y, x∈rs -> y∈rs -> x≠y -> ¬(p:Int) ∣ y-x) (f : Int -> Int) :
    (p:Int) ∣ testMoment L r f := by
  have hW := residue_weight_bound p (prime_nat_mod p hp) L j (by omega) hm hd rs hn hL hR
  exact test_vanish p hp L rs hn hL r hr (by omega) f


-- Exact valuation-one arithmetic for the saturated sieve.
def Once (p a : Int) : Prop := p∣a ∧ ¬p*p∣a

theorem sq_cancel_unit {p a b : Int} (hp : PrimeMod p) (ha : ¬p∣a) (h : p*p∣a*b) : p*p∣b := by
  have h1 : p∣a*b := Int.dvd_trans (Int.dvd_mul_right p p) h
  obtain ⟨c,hc⟩ := (hp.2 a b h1).resolve_left ha
  obtain ⟨d,hd⟩ := h
  have he : p*(a*c-p*d)=0 := by grind
  have hpn : p≠0 := by have := hp.1; omega
  have he' := (Int.mul_eq_zero.mp he).resolve_left hpn
  have h2 : p∣a*c := ⟨d,by omega⟩
  obtain ⟨e,he⟩ := (hp.2 a c h2).resolve_left ha
  exact ⟨e,by grind⟩

theorem once_mul_unit {p a b : Int} (hp : PrimeMod p) (ha : Once p a) (hb : ¬p∣b) : Once p (a*b) := by
  refine ⟨Int.dvd_mul_of_dvd_left ha.1,?_⟩
  intro h
  rw [Int.mul_comm a b] at h
  exact ha.2 (sq_cancel_unit hp hb h)

theorem once_cancel_unit {p a b : Int} (hp : PrimeMod p) (ha : ¬p∣a) (h : Once p (a*b)) : Once p b := by
  refine ⟨(hp.2 a b h.1).resolve_left ha,?_⟩
  intro hh; exact h.2 (Int.dvd_mul_of_dvd_right hh)

theorem choose_drop (n k : Nat) (hk : k<=n) :
    ((n+1:Nat):Int)*choose n k = ((k+1:Nat):Int)*choose (n+1) (k+1) := by
  have he := choose_step n k hk
  rw [choose]
  have hs : ((n-k:Nat):Int)=(n:Int)-(k:Int) := by omega
  rw [hs] at he
  simp only [Int.natCast_succ] at *
  grind

def B (m r d : Nat) : Int := choose (m-d) (r-d)

theorem B_step (m r d : Nat) (hm : r<=m) (hd : d<r) :
    ((m-d:Nat):Int)*B m r (d+1)=((r-d:Nat):Int)*B m r d := by
  have he := choose_drop (m-(d+1)) (r-(d+1)) (by omega)
  have hm' : m-(d+1)+1=m-d := by omega
  have hr' : r-(d+1)+1=r-d := by omega
  rw [hm',hr'] at he
  exact he

theorem m_factor_unit (p m j d : Nat) (hp : PrimeNat p) (hm : m%p=j) (hd : d<=m) (hdp : d<p) (hne : d≠j) : ¬(p:Int)∣((m-d:Nat):Int) := by
  intro h
  have he : ((m-d:Nat):Int)=(m:Int)-(d:Int) := by omega
  rw [he] at h
  have hh := mod_eq_of_dvd h
  rw [← Int.natCast_emod,hm,Int.emod_eq_of_lt (by omega) (by omega : (d:Int)<(p:Int))] at hh
  omega

theorem B_unit_above (p m r j d : Nat) (hp : PrimeNat p) (hm : r<=m) (hr : r<p) (hmod : m%p=j)
    (hjd : j<d) (hd : d<=r) : ¬(p:Int)∣B m r d := by
  by_cases he : d=r
  · subst d; simp only [B,Nat.sub_self,choose_zero]; exact prime_not_one (prime_nat_mod p hp)
  · have hlt : d<r := by omega
    have hi := B_unit_above p m r j (d+1) hp hm hr hmod (by omega) (by omega)
    have hmu := m_factor_unit p m j d hp hmod (by omega) (by omega) (by omega)
    intro h
    have hh : (p:Int)∣((m-d:Nat):Int)*B m r (d+1) := by rw [B_step m r d hm hlt]; exact Int.dvd_mul_of_dvd_right h
    exact hi ((prime_nat_mod p hp).2 _ _ hh |>.resolve_left hmu)
termination_by r-d

theorem B_once_below (p m r j d : Nat) (hp : PrimeNat p) (hm : r<=m) (hr : r<p) (hmod : m%p=j)
    (hj : j<r) (hd : d<=j) (honce : Once (p:Int) ((m-j:Nat):Int)) : Once (p:Int) (B m r d) := by
  have hpu := prime_nat_mod p hp
  have hlt : d<r := by omega
  have hru := prime_small_not_dvd hp (k:=r-d) (by omega) (by omega)
  have hstep := B_step m r d hm hlt
  by_cases he : d=j
  · subst d
    have hu := B_unit_above p m r j (j+1) hp hm hr hmod (by omega) (by omega)
    have hh := once_mul_unit hpu honce hu
    rw [hstep] at hh
    exact once_cancel_unit hpu hru hh
  · have hi := B_once_below p m r j (d+1) hp hm hr hmod hj (by omega) honce
    have hmu := m_factor_unit p m j d hp hmod (by omega) (by omega) he
    have hh := once_mul_unit hpu hi hmu
    rw [Int.mul_comm,hstep] at hh
    exact once_cancel_unit hpu hru hh
termination_by j-d

theorem fact_unit (p k : Nat) (hp : PrimeNat p) (hk : k<p) : ¬(p:Int)∣fact k := by
  induction k with
  | zero => exact prime_not_one (prime_nat_mod p hp)
  | succ k ih =>
    intro h
    change (p:Int)∣((k+1:Nat):Int)*fact k at h
    exact ih (by omega) ((prime_nat_mod p hp).2 _ _ h |>.resolve_left (prime_small_not_dvd hp (by omega) hk))


def residues (p : Nat) : List Int := (List.range p).map (fun n : Nat => (n:Int))
theorem residues_nodup (p : Nat) : (residues p).Nodup := by
  unfold residues
  apply nodup_map_on _ List.nodup_range
  intro a b ha hb he; omega
@[simp] theorem residues_len (p : Nat) : (residues p).length=p := by simp [residues]
theorem residues_mem (p : Nat) (x : Int) : x∈residues p ↔ 0<=x ∧ x<(p:Int) := by
  constructor
  · intro hx
    obtain ⟨n,hn,rfl⟩ := List.mem_map.mp hx
    have := List.mem_range.mp hn
    omega
  · intro hx
    have hn : x.toNat<p := by omega
    exact List.mem_map.mpr ⟨x.toNat,List.mem_range.mpr hn,Int.toNat_of_nonneg hx.1⟩
theorem residues_distinct (p : Nat) (x y : Int) (hx : x∈residues p) (hy : y∈residues p) (hne : x≠y) : ¬(p:Int)∣y-x := by
  intro h
  have hh := mod_eq_of_dvd h
  obtain ⟨hx0,hxp⟩ := (residues_mem p x).mp hx
  obtain ⟨hy0,hyp⟩ := (residues_mem p y).mp hy
  rw [Int.emod_eq_of_lt hy0 hyp,Int.emod_eq_of_lt hx0 hxp] at hh
  exact hne hh.symm

section ActualGroup
variable {G : Type} [AddAb G] [DecidableEq G]

-- A surjective cyclic quotient, in canonical integer representatives.
structure CanonicalProjection (pi : G -> Int) (p : Nat) : Prop where
  modular : ModProjection pi (p:Int)
  bounded : forall g : G, 0<=pi g ∧ pi g<(p:Int)
  onto : forall b : Int, 0<=b -> b<(p:Int) -> Exists fun g : G => pi g=b

def fibreMass {A : List G} {r : Nat} (h : PerfectExact A r) (pi : G -> Int) (b : Int) : Int := ls h.carrier (fun g => if pi g=b then 1 else 0)

theorem translate_perm {A : List G} {r : Nat} (h : PerfectExact A r) (g : G) :
    (h.carrier.map (fun x => g+x)).Perm h.carrier := by
  apply subset_perm_len h.carrier_nodup
  · apply nodup_map_on _ h.carrier_nodup
    intro x y hx hy he; exact g_cancel_left g x y he
  · intro x hx; exact h.carrier_all x
  · simp

theorem fibre_equal {A : List G} {r : Nat} (h : PerfectExact A r) (pi : G -> Int) (p : Nat) (hp : CanonicalProjection pi p) (b : Int) (hb : b∈residues p) :
    fibreMass h pi b=fibreMass h pi 0 := by
  obtain ⟨hb0,hbp⟩ := (residues_mem p b).mp hb
  obtain ⟨g,hg⟩ := hp.onto b hb0 hbp
  have he := ls_perm (translate_perm h g) (fun x => if pi x=b then 1 else 0)
  rw [ls_map] at he
  unfold fibreMass
  rw [← he]
  apply ls_congr; intro x hx
  have hdiv := hp.modular.add g x
  rw [hg] at hdiv
  have heq : pi (g+x)=b ↔ pi x=0 := by
    constructor
    · intro heq
      rw [heq,Int.sub_self,Int.zero_sub,Int.dvd_neg] at hdiv
      have hm := Int.emod_eq_zero_of_dvd hdiv
      rw [Int.emod_eq_of_lt (hp.bounded x).1 (hp.bounded x).2] at hm
      exact hm
    · intro h0
      rw [h0,Int.sub_zero] at hdiv
      have hm := mod_eq_of_dvd hdiv
      rw [Int.emod_eq_of_lt (hp.bounded (g+x)).1 (hp.bounded (g+x)).2,Int.emod_eq_of_lt hb0 hbp] at hm
      exact hm
  simp [heq]

theorem fibre_mass_total {A : List G} {r : Nat} (h : PerfectExact A r) (pi : G -> Int) (p : Nat) (hp : CanonicalProjection pi p) :
    (h.carrier.length:Int)=(p:Int)*fibreMass h pi 0 := by
  have he : ls (residues p) (fun b => fibreMass h pi b)=ls (residues p) (fun _ => fibreMass h pi 0) := by
    apply ls_congr; intro b hb; exact fibre_equal h pi p hp b hb
  rw [ls_const,residues_len] at he
  unfold fibreMass at he
  rw [ls_swap] at he
  have he' : ls h.carrier (fun x => ls (residues p) (fun b => if pi x=b then 1 else 0))=ls h.carrier (fun _ => 1) := by
    apply ls_congr; intro x hx
    rw [ls_indicator_one _ _ (residues_nodup p),if_pos ((residues_mem p (pi x)).mpr (hp.bounded x))]
  rw [he',ls_const,Int.mul_one] at he
  exact he

theorem actual_projection_count {A : List G} {r : Nat} (h : PerfectExact A r) (pi : G -> Int) (p : Nat) (hp : CanonicalProjection pi p) (b : Int) :
    testMoment (A.map pi) r (fun x => if x%(p:Int)=b then 1 else 0)=fibreMass h pi b := by
  rw [testMoment,choice_map,ls_map]
  have he : ls (choices A r) (fun s => if (s.map pi).sum%(p:Int)=b then 1 else 0)=
      ls (choices A r) (fun s => if pi (gs s)=b then 1 else 0) := by
    apply ls_congr; intro s hs
    have hh := mod_eq_of_dvd (hp.modular.sum s)
    rw [Int.emod_eq_of_lt (hp.bounded (gs s)).1 (hp.bounded (gs s)).2] at hh
    rw [← hh]
  rw [he]
  exact (ls_map (choices A r) gs (fun g => if pi g=b then 1 else 0)).symm.trans (ls_perm h.perfect _)

-- Prime cancellation applied to the already formalized affine obstruction.
theorem perfect_delete_elem {A : List G} {r q j : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r)
    (pi : G -> Int) (p : Nat) (hp : PrimeNat p) (hpi : ModProjection pi (p:Int))
    (hc : forall i : Nat, i<j -> i<=r-1 -> (p:Int)∣choose (A.length-1-i) (r-1-i))
    (hu : ¬(p:Int)∣(1-(-(q:Int))^j)) (hf : ¬(p:Int)∣fact j) (hw : ¬(p:Int)∣weight (A.length-1) (r-1) j)
    (a : G) (ha : a∈A) : (p:Int)∣elem ((A.erase a).map pi) j := by
  let L := (A.erase a).map pi
  have hL : L.length=A.length-1 := by simp [L,List.length_erase_of_mem ha]
  have hco : forall i, i<j -> i<=r-1 -> (p:Int)∣choose (L.length-i) (r-1-i) := by rw [hL]; exact hc
  have hh := conditional_obstruction L (r-1) j ((A.map pi).sum-((2*q+1:Nat):Int)*pi a) (-(q:Int)) (p:Int) hco (projected_affine_perm h hm a ha pi (p:Int) hpi)
  rw [hL] at hh
  have hprime := prime_nat_mod p hp
  have hunit : ¬(p:Int)∣fact j*weight (A.length-1) (r-1) j := fun h => ((hprime.2 _ _ h).resolve_left hf) |> hw
  exact (hprime.2 _ _ ((hprime.2 _ _ hh).resolve_left hu)).resolve_left hunit

theorem perfect_all_deletions {A : List G} {r q j : Nat} (h : PerfectExact A r) (hm : A.length=q*(r+1)+r)
    (pi : G -> Int) (p : Nat) (hp : PrimeNat p) (hpi : ModProjection pi (p:Int))
    (hc : forall i : Nat, i<j -> i<=r-1 -> (p:Int)∣choose (A.length-1-i) (r-1-i))
    (hu : ¬(p:Int)∣(1-(-(q:Int))^j)) (hf : ¬(p:Int)∣fact j) (hw : ¬(p:Int)∣weight (A.length-1) (r-1) j) :
    forall a, a∈deletions (A.map pi) -> (p:Int)∣elem a.2 j := by
  intro a ha
  have hmem : a.1∈A.map pi := by rw [← deletion_labels (A.map pi)]; exact List.mem_map.mpr ⟨a,ha,rfl⟩
  obtain ⟨x,hx,hxa⟩ := List.mem_map.mp hmem
  have he := perfect_delete_elem h hm pi p hp hpi hc hu hf hw x hx
  have hperm := (List.perm_cons_erase hx).map pi
  simp only [List.map_cons,hxa] at hperm
  have hdel := ((deletion_perm _ _ ha).symm.trans hperm).cons_inv
  rwa [elem_perm hdel]

-- Complete valuation-one saturated obstruction conditional only on the
-- existence of the cyclic prime quotient (standard finite abelian groups
-- provide it when p divides their order). The arithmetic and actual indexed
-- group-to-polynomial-to-uniformity contradiction are all kernel checked.
theorem saturated_v1_impossible {A : List G} {r q j p : Nat} (h : PerfectExact A r)
    (hs : A.length=q*(r+1)+r) (hp : PrimeNat p) (hj0 : 0<j) (hj : j<r) (hr : r<p)
    (hmod : A.length%p=j) (honce : Once (p:Int) ((A.length-j:Nat):Int))
    (hnonres : ¬(p:Int)∣(1-(-(q:Int))^j)) (pi : G -> Int) (hpi : CanonicalProjection pi p) : False := by
  have hc : forall i : Nat, i<j -> i<=r-1 -> (p:Int)∣choose (A.length-1-i) (r-1-i) := by
    intro i hi hir
    have hh := (B_once_below p A.length r j (i+1) hp h.r_le hr hmod hj (by omega) honce).1
    have he : A.length-1-i=A.length-(i+1) := by omega
    have he' : r-1-i=r-(i+1) := by omega
    simpa [B,he,he'] using hh
  have hw : ¬(p:Int)∣weight (A.length-1) (r-1) j := by
    have hh := B_unit_above p A.length r j (j+1) hp h.r_le hr hmod (by omega) (by omega)
    have he : A.length-1-j=A.length-(j+1) := by omega
    have he' : r-1-j=r-(j+1) := by omega
    simpa [weight,show j<=r-1 by omega,B,he,he'] using hh
  have hd := perfect_all_deletions h hs pi p hp hpi.modular hc hnonres (fact_unit p j hp (by omega)) hw
  have hm : (p:Int)∣((A.map pi).length:Int)-(j:Int) := by
    rw [List.length_map]
    have he : ((A.length-j:Nat):Int)=(A.length:Int)-(j:Int) := by have := h.r_le; omega
    simpa [he] using honce.1
  have hvan : (p:Int)∣testMoment (A.map pi) r (fun x => if x%(p:Int)=0 then 1 else 0) := by
    have hJ : j-1+1=j := by omega
    apply conditional_uniform_impossible p hp _ (j-1) r (by omega) hr (by simpa [hJ] using hm) (by simpa [hJ] using hd) (residues p) (residues_nodup p) _ (residues_distinct p)
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    exact (residues_mem p _).mpr (hpi.bounded x)
  rw [actual_projection_count h pi p hpi] at hvan
  have hmass := fibre_mass_total h pi p hpi
  have hsq : (p:Int)*(p:Int)∣(h.carrier.length:Int) := by
    rw [hmass]
    exact Int.mul_dvd_mul (by simp) hvan
  have hN : (h.carrier.length:Int)=B A.length r 0 := by
    have hl := h.perfect.length_eq
    have he := choice_count A r
    simp only [List.length_map] at hl
    simpa [B,hl] using he
  rw [hN] at hsq
  exact (B_once_below p A.length r j 0 hp h.r_le hr hmod hj (by omega) honce).2 hsq

#print axioms sh_lmul
#print axioms sh_comp
#print axioms deriv_sh
#print axioms root_factor
#print axioms total_root_orders
#print axioms derivative_deletion
#print axioms derivative_multiplicity
#print axioms residue_weight_bound
#print axioms prime_nat_mod
#print axioms prime_choose
#print axioms test_prime_block
#print axioms test_vanish
#print axioms conditional_uniform_impossible
#print axioms B_once_below
#print axioms actual_projection_count
#print axioms saturated_v1_impossible
end ActualGroup
end Poly14
end Sniper.Agent14
