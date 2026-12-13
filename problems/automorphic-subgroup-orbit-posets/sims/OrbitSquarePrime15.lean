import Std
import Std.Tactic

namespace OrbitSquarePrime15

-- Exact leading-coefficient extraction from congruences modulo p^n.
def evalTerms (p : Nat) (ts : List (Nat × Nat)) : Nat :=
  ts.foldr (fun t rest => p^t.1*t.2+rest) 0

theorem tail_dvd (p k : Nat) (ts : List (Nat × Nat))
    (h : ∀ t ∈ ts, k≤t.1) : p^k ∣ evalTerms p ts := by
  induction ts with
  | nil => simp [evalTerms]
  | cons t ts ih =>
    have ht : k≤t.1 := h t (List.mem_cons_self)
    have hr : ∀ t ∈ ts,k≤t.1 := fun t ht=>h t (List.mem_cons_of_mem _ ht)
    simp only [evalTerms,List.foldr_cons]
    exact Nat.dvd_add (Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p ht) t.2) (ih hr)

theorem leading_eq {p n k A B : Nat} (hp : 0<p) (hk : k<n)
    (ts us : List (Nat × Nat)) (ht : ∀ t ∈ ts,k+1≤t.1) (hu : ∀ t ∈ us,k+1≤t.1)
    (eq : (p^k*A+evalTerms p ts)%p^n = (p^k*B+evalTerms p us)%p^n) : A%p=B%p := by
  have hdiv : p^(k+1) ∣ p^n := Nat.pow_dvd_pow p (by omega)
  have he := congrArg (fun z : Nat => z % p^(k+1)) eq
  simp only [Nat.mod_mod_of_dvd _ hdiv] at he
  have htz : evalTerms p ts % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) ts ht)
  have huz : evalTerms p us % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) us hu)
  have left : (p^k*A+evalTerms p ts)%p^(k+1) = (p^k*A)%p^(k+1) := by
    rw [Nat.add_mod,htz]
    simp
  have right : (p^k*B+evalTerms p us)%p^(k+1) = (p^k*B)%p^(k+1) := by
    rw [Nat.add_mod,huz]
    simp
  rw [left,right] at he
  rw [Nat.pow_succ, Nat.mul_mod_mul_left, Nat.mul_mod_mul_left] at he
  exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) he

theorem cancel_mod_unit {p x y unit inv : Nat} (hx : x<p) (hy : y<p)
    (hinv : (unit*inv)%p=1) (h : (x*unit)%p=(y*unit)%p) : x=y := by
  have h1 : (x*(unit*inv))%p=x := by
    rw [Nat.mul_mod, hinv, Nat.mul_one,Nat.mod_mod,Nat.mod_eq_of_lt hx]
  have h2 : (y*(unit*inv))%p=y := by
    rw [Nat.mul_mod, hinv, Nat.mul_one,Nat.mod_mod,Nat.mod_eq_of_lt hy]
  have h3 := congrArg (fun t : Nat => (t*inv)%p) h
  simp only [Nat.mod_mul_mod] at h3
  rw [Nat.mul_assoc,Nat.mul_assoc,h1,h2] at h3
  exact h3

def SquareRange (a b : Nat) : Prop := 4≤b ∧ b+4≤a

-- Ambient low-block coefficients D and high-to-low coefficients B.
structure Coeffs where
  d11 : Nat
  d12 : Nat
  d21 : Nat
  d22 : Nat
  b11 : Nat
  b12 : Nat
  b21 : Nat
  b22 : Nat

-- The actual necessary low-coordinate equations for a map H_lam -> H_mu.
-- H_lam has generators z4,z6,h of orders p^4,p^6,p^2 respectively:
-- z4=(p^(a-4),0,p^(b-2),p^(b-3)),
-- z6=(0,p^(a-6),p^(b-3),lam*p^(b-4)), h=(0,0,0,p^(b-2)).
-- In the target, f(z4)=A*z4+p^2*B*z6+L*h,
-- f(z6)=C*z4+D*z6+M*h. The factor p^2 on B follows from
-- the source generator's order. In f(h) the coefficients on z4,z6
-- are divisible by p^2,p^4, so their first low coordinates vanish;
-- this yields the first equation. No leading residue identity is assumed.
def SquareCongruences (p a b lam mu A B C D L M : Nat) (m : Coeffs) : Prop :=
  (p^(b-2)*m.d12)%p^b=0 ∧
  (p^(b-2)*m.d11+evalTerms p [(b-3,m.d12),(a-4,m.b11)])%p^b =
    (p^(b-2)*A+evalTerms p [(b-1,B)])%p^b ∧
  (p^(b-3)*m.d22+evalTerms p [(b-2,m.d21),(a-4,m.b21)])%p^b =
    (p^(b-3)*A+evalTerms p [(b-2,mu*B),(b-2,L)])%p^b ∧
  (p^(b-3)*m.d11+evalTerms p [(b-4,lam*m.d12),(a-6,m.b12)])%p^b =
    (p^(b-3)*D+evalTerms p [(b-2,C)])%p^b ∧
  (p^(b-4)*(lam*m.d22)+evalTerms p [(b-3,m.d21),(a-6,m.b22)])%p^b =
    (p^(b-4)*(mu*D)+evalTerms p [(b-3,C),(b-2,M)])%p^b

theorem offdiag_divisible {p b c : Nat} (hp : 0<p) (hb : 2≤b)
    (h : (p^(b-2)*c)%p^b=0) : p^2 ∣ c := by
  have e : b=(b-2)+2 := by omega
  have power : p^b=p^(b-2)*p^2 := by rw [←Nat.pow_add,←e]
  rw [power,Nat.mul_mod_mul_left] at h
  have pos : 0<p^(b-2) := Nat.pow_pos hp
  have z : c%p^2=0 := by
    rcases Nat.mul_eq_zero.mp h with h|h
    · omega
    · exact h
  exact Nat.dvd_of_mod_eq_zero z

-- Expanding the vanishing offdiagonal residue shifts the two dangerous
-- terms by two powers of p. All lower-digit contributions are retained.
theorem square_residues {p a b lam mu A B C D L M : Nat} (hp : 0<p)
    (range : SquareRange a b) (m : Coeffs)
    (h : SquareCongruences p a b lam mu A B C D L M m) :
    p^2 ∣ m.d12 ∧ m.d11%p=A%p ∧ m.d22%p=A%p ∧
    m.d11%p=D%p ∧ (lam*m.d22)%p=(mu*D)%p := by
  unfold SquareRange at range
  unfold SquareCongruences at h
  rcases h with ⟨h0,h1,h2,h3,h4⟩
  have hd := offdiag_divisible hp (by omega) h0
  obtain ⟨E,hE⟩ := hd
  have e1 : b-1=(b-3)+2 := by omega
  have e2 : b-2=(b-4)+2 := by omega
  have h1' : (p^(b-2)*m.d11+evalTerms p [(b-1,E),(a-4,m.b11)])%p^b =
      (p^(b-2)*A+evalTerms p [(b-1,B)])%p^b := by
    simp only [evalTerms,List.foldr_cons,List.foldr_nil] at h1 ⊢
    rw [hE] at h1
    have H : p^(b-3)*(p^2*E) = p^(b-1)*E := by
      rw [e1,Nat.pow_add,Nat.mul_assoc]
    rw [H] at h1
    exact h1
  have h3' : (p^(b-3)*m.d11+evalTerms p [(b-2,lam*E),(a-6,m.b12)])%p^b =
      (p^(b-3)*D+evalTerms p [(b-2,C)])%p^b := by
    simp only [evalTerms,List.foldr_cons,List.foldr_nil] at h3 ⊢
    rw [hE] at h3
    have H : p^(b-4)*(lam*(p^2*E)) = p^(b-2)*(lam*E) := by
      rw [e2,Nat.pow_add]
      ac_rfl
    rw [H] at h3
    exact h3
  refine ⟨⟨E,hE⟩, ?_, ?_, ?_, ?_⟩
  · apply leading_eq hp (n:=b) (k:=b-2) (ts:=[(b-1,E),(a-4,m.b11)]) (us:=[(b-1,B)]) <;> try exact h1'
    · omega
    · simp; omega
    · simp; omega
  · apply leading_eq hp (n:=b) (k:=b-3) (ts:=[(b-2,m.d21),(a-4,m.b21)]) (us:=[(b-2,mu*B),(b-2,L)]) <;> try exact h2
    · omega
    · simp; omega
    · simp; omega
  · apply leading_eq hp (n:=b) (k:=b-3) (ts:=[(b-2,lam*E),(a-6,m.b12)]) (us:=[(b-2,C)]) <;> try exact h3'
    · omega
    · simp; omega
    · simp; omega
  · apply leading_eq hp (n:=b) (k:=b-4) (ts:=[(b-3,m.d21),(a-6,m.b22)]) (us:=[(b-3,C),(b-2,M)]) <;> try exact h4
    · omega
    · simp; omega
    · simp; omega

-- A low ambient matrix invertible modulo p, with d12 zero modulo p,
-- has d22 a unit. The explicit inverse is the only field hypothesis used.
theorem square_parameter_rigidity {p a b lam mu A B C D L M inv : Nat}
    (hp : 0<p) (range : SquareRange a b) (hl : lam<p) (hm : mu<p)
    (m : Coeffs) (unit : (m.d22*inv)%p=1)
    (h : SquareCongruences p a b lam mu A B C D L M m) : lam=mu := by
  obtain ⟨_,x,y,z,last⟩ := square_residues hp range m h
  have same : D%p=m.d22%p := z.symm.trans (x.trans y.symm)
  have eq : (lam*m.d22)%p=(mu*m.d22)%p := by
    calc
      (lam*m.d22)%p = (mu*D)%p := last
      _ = (mu*(D%p))%p := (Nat.mul_mod_mod _ _ _).symm
      _ = (mu*(m.d22%p))%p := by rw [same]
      _ = (mu*m.d22)%p := Nat.mul_mod_mod _ _ _
  exact cancel_mod_unit hl hm unit eq

-- Numerical part of the intrinsic fiber-completeness proof.
-- The high lengths 4,6 are separated by two. Given the column maxima
-- 3,4, the low-to-high shear cannot raise the order of the high generator,
-- and a pure low length-two generator maps into an order-two element.
-- In the first low row, its graph contributions have length at most
-- (w11-2)_+ or (w12-4)_+. Thus d12 is divisible by at least one p,
-- and by two if w11<=2.
theorem low_generator_bound {w11 w12 : Nat} (h1 : w11≤3) (h2 : w12≤4) :
    max (w11-2) (w12-4)≤1 ∧
    (w11≤2 → max (w11-2) (w12-4)=0) := by omega

-- An order sum is at most the maximum order of its terms and equals that
-- maximum if the orders are different. This models p-power order lengths
-- in a cyclic coordinate; equality can cancel only equal leading orders.
def OrderSum (x y r : Nat) : Prop :=
  r≤max x y ∧ (x>y → r=x) ∧ (y>x → r=y)

-- First compare the length-six test generator. The source first-row image
-- has order <=3, since d12 has valuation >=1 and high shear capacity <=2.
-- A unit coefficient on z6 and arbitrary contribution from z4 (<=3)
-- exclude w12=4.
theorem long_test_upper {w11 w12 R : Nat} (h1 : w11≤3) (h2 : w12≤4)
    (im : R≤3) (sum : ∃ t, t≤w11 ∧ OrderSum w12 t R) : w12≤3 := by
  obtain ⟨t,ht,hs⟩ := sum
  unfold OrderSum at hs
  omega

-- In the length-four test, the target length-six contribution is killed
-- by p^2, so in row 1 its order is <=1 after the long test. The row-2
-- order-three image forces a unit coefficient on z4, and therefore w21=3.
-- If w11=3 the first row order would be 3 (impossible); if w11<=1 the
-- offdiagonal coefficient is divisible by p^2, so the first row image has
-- order exactly 2, also impossible. Hence w11=2.
theorem short_test_exact {w11 w12 w21 w22 R : Nat}
    (h1 : w11≤3) (h2 : w12≤3) (h3 : w21≤3) (h4 : w22≤4)
    (im : R≤2) (exact_if_small : w11≤2 → R=2)
    (sum : ∃ t, t≤w12-2 ∧ OrderSum w11 t R)
    (row2 : 3≤max w21 (max (w22-2) 2)) : w11=2 ∧ w21=3 := by
  obtain ⟨t,ht,hs⟩ := sum
  unfold OrderSum at hs
  omega

-- With w11=2, the offdiagonal is divisible by p^2, so the long test now
-- has first-row image order exactly 3. This forces w12=3; the second
-- column maximum four must then occur in row 2.
theorem long_test_exact {w12 w22 R : Nat} (h : w12≤3) (im : R=3)
    (sum : ∃ t, t≤2 ∧ OrderSum w12 t R) (col : max w12 w22=4) :
    w12=3 ∧ w22=4 := by
  obtain ⟨t,ht,hs⟩ := sum
  unfold OrderSum at hs
  omega

-- The two-profile test label is unique: for pure lengths 0,2, low
-- orders x<m, the mixed-antichain slack inequality x>m-2 forces x=m-1.
theorem test_label_antichain {m x : Nat} (h : x<m) (slack : m-2<x) : x=m-1 := by omega

-- Multiplying the mixed high generator by p^(m-2) leaves order 2 in
-- the maximal low coordinate, absorbable by pure length 2. In the first
-- row, order m, m-1, or zero becomes 2,1,or zero respectively.
theorem test_truncation {m : Nat} (h : 2≤m) :
    m-(m-2)=2 ∧ (m-1)-(m-2)=1 ∧ 0-(m-2)=0 := by omega

#print axioms leading_eq
#print axioms offdiag_divisible
#print axioms square_residues
#print axioms square_parameter_rigidity
#print axioms low_generator_bound
#print axioms long_test_upper
#print axioms short_test_exact
#print axioms long_test_exact
#print axioms test_label_antichain
#print axioms test_truncation
end OrbitSquarePrime15
