import Std

/-! Exact finite arithmetic certificate for the rank-nine Sidon/Walsh argument.
The real-linear-algebra, Walsh orthogonality and external s(9)<=24 reduction
are in the accompanying manuscript, not asserted as Lean axioms. -/
namespace RankNineWalsh17

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

abbrev Size := Fin 5
abbrev Case := Fin 4
abbrev Spectral := Fin 33

def size (i : Size) : Int := 20 + i.val
def value (s : Spectral) : Int := (s.val : Int) - 16

def sameClass (n s : Int) : Int := if s % 4 = n % 4 then 1 else 0
def eps (n s : Int) : Int := 2 * sameClass n s - 1

def admissible (n s : Int) : Prop := n - 36 ≤ s ∧ s ≤ 36 - n ∧ s % 2 = n % 2
instance (n s : Int) : Decidable (admissible n s) := by unfold admissible; infer_instance

structure Cert where
  d : Int
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  c4 : Int
  h : Int
  k : Int
  l : Int
  lam : Int
  mu : Int
  deriving Repr

def certificate (i : Size) (case : Case) : Cert :=
  match i.val with
  | 0 => ⟨192, 384, 176, -28, -8, 1, 0, 0, 0, 1536, 672⟩
  | 1 => ⟨192, 189, 204, 2, -12, 1, 0, 0, 0, 2016, 288⟩
  | 2 => ⟨248, 0, 96, 20, -12, 1, 0, 0, 0, 4224, 112⟩
  | 3 => if case.val = 0 then ⟨224, 5425, 372, -26, -12, 1, -5040, 0, 0, 2720, 576⟩
         else if case.val = 2 then ⟨448, -951, 300, 190, -20, 1, 720, -400, -80, 4416, 128⟩
         else ⟨384, -831, 260, 170, -20, 1, 600, -360, -60, 3456, 0⟩
  | _ => if case.val = 0 then ⟨128, 2800, 128, -16, -8, 1, -2800, 0, 0, 2048, 0⟩
         else ⟨1792, 4400, 3120, 532, -120, 7, -4400, -1200, -260, 22528, 0⟩

def poly (c : Cert) (n s : Int) : Int :=
  c.c0 + c.c1 * s + c.c2 * s^2 + c.c3 * s^3 + c.c4 * s^4 +
  c.h * sameClass n s + c.k * (eps n s * s) + c.l * (eps n s * s^2)

def moments (n : Int) (case : Case) : Int × Int × Int × Int × Int × Int × Int × Int :=
  (511, 512-n, 512*n-n^2, 512*(3*n-2)-n^3, 512*(3*n^2-2*n)-n^4,
   if case.val=0 then 511 else 255,
   if case.val=0 then 512-n else (if case.val=1 then 512 else 0)-n,
   if case.val=0 then 512*n-n^2 else (if case.val ≤ 2 then 1024 else 0)-n^2)

def momentBound (c : Cert) (n : Int) (case : Case) : Int :=
  let (r0,r1,r2,r3,r4,r5,r6,r7) := moments n case
  c.c0*r0+c.c1*r1+c.c2*r2+c.c3*r3+c.c4*r4+c.h*r5+c.k*r6+c.l*r7

def pairCount (m : Int) : Int := m*(m-1)/2
def lowerFirst (n m : Int) : Int := (m*m+(n-1)*(m%2)-m*n)/2

def lowerSecond20 (n m : Int) : Int := m*m*n*n-10*m*n*n

def upper (c : Cert) (n m : Int) (case : Case) : Int :=
  momentBound c n case + c.lam*pairCount m-c.mu*lowerFirst n m

-- All certificates are small integer inequalities, checked by kernel reduction.
theorem cert_d : ∀ i : Size, ∀ k : Case, 0 < (certificate i k).d := by decide
theorem cert_mu : ∀ i : Size, ∀ k : Case, 0 ≤ (certificate i k).mu := by decide

theorem cert_poly : ∀ i : Size, ∀ k : Case, ∀ x : Spectral,
    admissible (size i) (value x) → 0 ≤ poly (certificate i k) (size i) (value x) := by decide

theorem cert_selected : ∀ i : Size, ∀ k : Case, ∀ x : Spectral,
    admissible (size i) (value x) → value x ≤ size i-18 →
    (certificate i k).d * (value x)^2 ≤ poly (certificate i k) (size i) (value x) +
      (certificate i k).lam - (certificate i k).mu * value x := by decide

theorem cert_margin : ∀ i j : Size, ∀ k : Case, i.val ≤ j.val →
    20 * upper (certificate i k) (size i) (size j) k <
      (certificate i k).d * lowerSecond20 (size i) (size j) := by decide

structure Row where
  s : Spectral
  a : Int
  p : Int

def good (n : Int) (r : Row) : Prop :=
  admissible n (value r.s) ∧ 0 ≤ r.p ∧ r.p ≤ r.a ∧
  (value r.s > n-18 → r.p=0)

def total (xs : List Row) (f : Row → Int) : Int := (xs.map f).sum
@[simp] theorem total_nil (f : Row → Int) : total [] f = 0 := rfl
@[simp] theorem total_cons (x : Row) (xs : List Row) (f : Row → Int) :
  total (x::xs) f = f x + total xs f := rfl

theorem total_add (xs : List Row) (f g : Row → Int) :
  total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [total_cons, ih]; omega

theorem total_sub (xs : List Row) (f g : Row → Int) :
  total xs (fun x => f x - g x) = total xs f - total xs g := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [total_cons, ih]; omega

theorem total_mul (xs : List Row) (c : Int) (f : Row → Int) :
  total xs (fun x => c * f x) = c * total xs f := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [total_cons, ih, Int.mul_add]

theorem total_le (xs : List Row) (f g : Row → Int) (h : ∀ x ∈ xs, f x ≤ g x) :
  total xs f ≤ total xs g := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun x hx => h x (by simp [hx]))
    simp only [total_cons]
    omega

theorem pointwise (i : Size) (k : Case) (r : Row) (hgood : good (size i) r) :
    (certificate i k).d * ((value r.s)^2 * r.p) ≤
      poly (certificate i k) (size i) (value r.s) * r.a +
      (certificate i k).lam * r.p - (certificate i k).mu * (value r.s * r.p) := by
  let c := certificate i k
  let s := value r.s
  obtain ⟨hs, hp, hpa, hzero⟩ := hgood
  have hf : 0 ≤ poly c (size i) s := cert_poly i k r.s hs
  have hm := Int.mul_nonneg hf (show 0 ≤ r.a-r.p by omega)
  rw [Int.mul_sub] at hm
  by_cases hh : s ≤ size i-18
  · have hsel := cert_selected i k r.s hs hh
    have hprod := Int.mul_le_mul_of_nonneg_right hsel hp
    change (c.d * s^2) * r.p ≤ (poly c (size i) s + c.lam-c.mu*s)*r.p at hprod
    simp only [Int.add_mul, Int.sub_mul, Int.mul_assoc] at hprod
    change c.d * (s^2*r.p) ≤ poly c (size i) s*r.a+c.lam*r.p-c.mu*(s*r.p)
    omega
  · have hz := hzero (by omega)
    rw [hz]
    simp only [Int.mul_zero, Int.add_zero, Int.sub_zero]
    exact Int.mul_nonneg hf (by omega)

-- Connect the polynomial bound to the eight prescribed spectral moments.
theorem total_poly (xs : List Row) (c : Cert) (n : Int) :
    total xs (fun r => poly c n (value r.s) * r.a) =
      c.c0 * total xs (fun r => r.a) +
      c.c1 * total xs (fun r => value r.s * r.a) +
      c.c2 * total xs (fun r => (value r.s)^2 * r.a) +
      c.c3 * total xs (fun r => (value r.s)^3 * r.a) +
      c.c4 * total xs (fun r => (value r.s)^4 * r.a) +
      c.h * total xs (fun r => sameClass n (value r.s) * r.a) +
      c.k * total xs (fun r => (eps n (value r.s)*value r.s) * r.a) +
      c.l * total xs (fun r => (eps n (value r.s)*(value r.s)^2) * r.a) := by
  simp only [poly, Int.add_mul, Int.mul_assoc, total_add, total_mul]

-- Conditional only on the explicit profile constraints, not on solver output.
theorem no_rank_nine_profile (i j : Size) (k : Case) (hij : i.val ≤ j.val)
    (xs : List Row) (hg : ∀ r ∈ xs, good (size i) r)
    (h0 : total xs (fun r => r.a) = 511)
    (h1 : total xs (fun r => value r.s * r.a) = 512-size i)
    (h2 : total xs (fun r => (value r.s)^2 * r.a) = 512*size i-(size i)^2)
    (h3 : total xs (fun r => (value r.s)^3 * r.a) = 512*(3*size i-2)-(size i)^3)
    (h4 : total xs (fun r => (value r.s)^4 * r.a) = 512*(3*(size i)^2-2*size i)-(size i)^4)
    (h5 : total xs (fun r => sameClass (size i) (value r.s) * r.a) = if k.val=0 then 511 else 255)
    (h6 : total xs (fun r => (eps (size i) (value r.s)*value r.s) * r.a) =
      if k.val=0 then 512-size i else (if k.val=1 then 512 else 0)-size i)
    (h7 : total xs (fun r => (eps (size i) (value r.s)*(value r.s)^2) * r.a) =
      if k.val=0 then 512*size i-(size i)^2 else (if k.val ≤ 2 then 1024 else 0)-(size i)^2)
    (hp : total xs (fun r => r.p) = pairCount (size j))
    (hl : lowerFirst (size i) (size j) ≤ total xs (fun r => value r.s * r.p))
    (hq : lowerSecond20 (size i) (size j) ≤ 20 * total xs (fun r => (value r.s)^2 * r.p)) : False := by
  let c := certificate i k
  let n := size i
  let m := size j
  have hsum := total_le xs _ _ (fun r hr => pointwise i k r (hg r hr))
  simp only [total_add, total_sub, total_mul, total_poly, h0,h1,h2,h3,h4,h5,h6,h7,hp] at hsum
  change c.d * total xs (fun r => (value r.s)^2*r.p) ≤
    momentBound c n k+c.lam*pairCount m-c.mu*total xs (fun r => value r.s*r.p) at hsum
  have hmul := Int.mul_le_mul_of_nonneg_left hl (cert_mu i k)
  change c.mu*lowerFirst n m ≤ c.mu*total xs (fun r => value r.s*r.p) at hmul
  have hupper : c.d*total xs (fun r => (value r.s)^2*r.p) ≤ upper c n m k := by
    unfold upper
    omega
  have hd := cert_d i k
  have hlow := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hd)
  change c.d*lowerSecond20 n m ≤ c.d*(20*total xs (fun r => (value r.s)^2*r.p)) at hlow
  rw [← Int.mul_assoc, Int.mul_comm c.d 20, Int.mul_assoc] at hlow
  have hmargin := cert_margin i j k hij
  change 20*upper c n m k < c.d*lowerSecond20 n m at hmargin
  omega

#print axioms no_rank_nine_profile

end RankNineWalsh17
