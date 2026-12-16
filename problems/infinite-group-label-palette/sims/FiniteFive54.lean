import Std
namespace FiniteFive54
abbrev V := Int × Int × Int

def Divides (p : Int) (v : V) : Prop := p ∣ v.1 ∧ p ∣ v.2.1 ∧ p ∣ v.2.2
def Primitive (v : V) : Prop := ∀ p : Nat, 2≤p → ¬ Divides (p:Int) v

def add (u v : V) : V := (u.1+v.1,u.2.1+v.2.1,u.2.2+v.2.2)
def sub (u v : V) : V := (u.1-v.1,u.2.1-v.2.1,u.2.2-v.2.2)
def mul (t : Int) (u : V) : V := (t*u.1,t*u.2.1,t*u.2.2)
def dot (u v : V) : Int := u.1*v.1+u.2.1*v.2.1+u.2.2*v.2.2
def cross (u v : V) : V := (u.2.1*v.2.2-u.2.2*v.2.1,u.2.2*v.1-u.1*v.2.2,u.1*v.2.1-u.2.1*v.1)

theorem dvd_dot (p : Int) {v : V} (h : Divides p v) (u : V) : p ∣ dot u v :=
  Int.dvd_add (Int.dvd_add (Int.dvd_mul_of_dvd_right h.1) (Int.dvd_mul_of_dvd_right h.2.1)) (Int.dvd_mul_of_dvd_right h.2.2)

theorem dvd_cross (p : Int) {v : V} (h : Divides p v) (u : V) : Divides p (cross v u) :=
  ⟨Int.dvd_sub (Int.dvd_mul_of_dvd_left h.2.1) (Int.dvd_mul_of_dvd_left h.2.2),
   Int.dvd_sub (Int.dvd_mul_of_dvd_left h.2.2) (Int.dvd_mul_of_dvd_left h.1),
   Int.dvd_sub (Int.dvd_mul_of_dvd_left h.1) (Int.dvd_mul_of_dvd_left h.2.1)⟩

theorem dot_affine (n c u v : V) (x y : Int) :
  dot n (add c (sub (mul x u) (mul y v))) = dot n c + x*dot n u - y*dot n v := by
  simp [dot,add,sub,mul]
  grind

theorem affine_invariant (p : Int) (n c u v : V) (x y : Int)
    (hu : dot n u=0) (hv : dot n v=0)
    (hd : Divides p (add c (sub (mul x u) (mul y v)))) : p ∣ dot n c := by
  have h := dvd_dot p hd n
  rw [dot_affine,hu,hv,Int.mul_zero,Int.mul_zero,Int.add_zero,Int.sub_zero] at h
  exact h

theorem cross_affine (c q : V) (x : Int) : cross (add c (mul x q)) q = cross c q := by
  simp [cross,add,mul]
  grind

theorem parallel_invariant (p : Int) (c q : V) (x : Int) (hd : Divides p (add c (mul x q))) : Divides p (cross c q) := by
  have h := dvd_cross p hd q
  rw [cross_affine] at h
  exact h

theorem dvd_scale (p m : Int) (h : p∣m) (t : Int) (q : V) : Divides p (mul (m*t) q) := by
  have h' := Int.dvd_mul_of_dvd_left (c:=t) h
  exact ⟨Int.dvd_mul_of_dvd_left h',Int.dvd_mul_of_dvd_left h',Int.dvd_mul_of_dvd_left h'⟩

theorem dvd_sub_vec (p : Int) {u v : V} (hu : Divides p u) (hv : Divides p v) : Divides p (sub u v) :=
  ⟨Int.dvd_sub hu.1 hv.1,Int.dvd_sub hu.2.1 hv.2.1,Int.dvd_sub hu.2.2 hv.2.2⟩

theorem dvd_cancel_affine (p m : Int) (h : p∣m) (c q : V) (t : Int)
    (hd : Divides p (add c (mul (m*t) q))) : Divides p c := by
  have h' := dvd_sub_vec p hd (dvd_scale p m h t q)
  simpa [sub,add] using h'

theorem dvd_cancel_two (p m n : Int) (hm : p∣m) (hn : p∣n) (c u v : V) (x y : Int)
    (hd : Divides p (add c (sub (mul (m*x) u) (mul (n*y) v)))) : Divides p c := by
  have h' := dvd_sub_vec p hd (dvd_sub_vec p (dvd_scale p m hm x u) (dvd_scale p n hn y v))
  simpa [sub,add] using h'

theorem cross_orthogonal_left (u v : V) : dot (cross u v) u=0 := by
  simp [cross,dot]
  grind

theorem cross_orthogonal_right (u v : V) : dot (cross u v) v=0 := by
  simp [cross,dot]
  grind

theorem cross_invariant (p : Int) (c u v : V) (x y : Int)
    (hd : Divides p (add c (sub (mul x u) (mul y v)))) : p ∣ dot (cross u v) c :=
  affine_invariant p (cross u v) c u v x y (cross_orthogonal_left u v) (cross_orthogonal_right u v) hd

-- The arithmetic checker can discard cases for which no finite divisor bound is known.
-- For every possible nontrivial common divisor it suffices to rule out the residual vector.
theorem bounded_affine_lift (c u v : V) (m n : Int) (L : V)
    (hu : dot L u=0) (hv : dot L v=0)
    (hcert : ∀ p : Nat, 2≤p → (p:Int) ∣ dot L c →
      (p:Int) ∣ m ∧ (p:Int) ∣ n ∧ ¬ Divides (p:Int) c) :
    ∀ x y : Int, Primitive (add c (sub (mul (m*x) u) (mul (n*y) v))) := by
  intro x y p hp hd
  have hi := affine_invariant (p:Int) L c u v (m*x) (n*y) hu hv hd
  obtain ⟨hm,hn,hc⟩ := hcert p hp hi
  exact hc (dvd_cancel_two (p:Int) m n hm hn c u v x y hd)

#print axioms dvd_dot
#print axioms dvd_cross
#print axioms affine_invariant
#print axioms parallel_invariant
#print axioms dvd_cancel_two
#print axioms cross_invariant
#print axioms bounded_affine_lift
end FiniteFive54
