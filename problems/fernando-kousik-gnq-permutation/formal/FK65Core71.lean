import Std
open Lean.Grind
namespace FK65Core71
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The literal reduced polynomial and its odd-degree Hermite transform.
variable {F : Type} [Field F] [IsCharP F 2]

def source (x xq y t : F) (q : Nat) : F :=
  y + x * (x+xq)^(q-2) * (t+y) + (x+xq)^(q-2) * (t+y) * t

theorem source_factor (x xq y t : F) (q : Nat) :
    source x xq y t q = y + (t+x)*(t+y)*(x+xq)^(q-2) := by
  unfold source
  grind

-- Algebraic identities for the actual polynomial on the odd trace kernel.
-- The supplied Frobenius values are x, x^q=x+z, x^(q^2)=x+z+zq.
def oddH (x z zq a b : F) := x + x*(x+z)*a + (x+z) + (x+z)*(x+z+zq)*b

theorem oddH_expanded (x z zq a b : F) :
    oddH x z zq a b = z + (x^2+z*x)*a + (x^2+z^2+x*zq+z*zq)*b := by
  unfold oddH
  grind

-- Abstract trace splitting for any additive characteristic-two map T
-- fixing the scalars on odd degree, vanishing on them on even degree.
def shift (T : F → F) (x : F) : F := x + T x

theorem even_shift_involutive (T : F → F) (addT : ∀ a b, T (a+b)=T a+T b)
    (squareT : ∀ a, T (T a)=0) (x : F) : shift T (shift T x)=x := by
  simp only [shift, addT, squareT]
  grind

theorem odd_shift_kernel (T : F → F) (addT : ∀ a b, T (a+b)=T a+T b)
    (squareT : ∀ a, T (T a)=T a) (x : F) : T (shift T x)=0 := by
  simp only [shift, addT, squareT]
  grind

theorem odd_shift_recover (T : F → F) (x : F) : shift T x + T x = x := by
  unfold shift
  grind

-- Independent indecomposability arithmetic (ordinary positive integer degrees).
theorem indecomp (q a b : Nat) (hq : q ≥ 4) (ha : a ≥ 1) (hb : b ≥ 1) :
    a+b+q*a*b ≠ (q-1)^2 := by
  intro h
  have ha' : a = a-1+1 := by omega
  have hb' : b = b-1+1 := by omega
  have hab : a*b ≥ a+b-1 := by
    have he : a*b = (a-1)*(b-1)+(a-1)+(b-1)+1 := by
      calc
        a*b = (a-1+1)*(b-1+1) := by rw [← ha', ← hb']
        _ = _ := by grind
    omega
  have hlt : a*b ≤ q-2 := by
    by_cases hle : q-1 ≤ a*b
    · have hm := Nat.mul_le_mul_left q hle
      have hq' : q = q-1+1 := by omega
      have hq2 : q*(q-1) = (q-1)^2+(q-1) := by
        calc
          q*(q-1) = (q-1+1)*(q-1) := congrArg (fun x => x*(q-1)) hq'
          _ = (q-1)^2+(q-1) := by grind
      have hh : q*a*b=q*(a*b) := by grind
      omega
    · omega
  have hsum : a+b ≤ q-1 := by omega
  have hmod : (a+b+q*a*b)%q=(a+b)%q := by
    rw [Nat.add_mod]
    simp [Nat.mul_assoc, Nat.mod_mod]
  have hmod2 : (q-1)^2 % q = 1 := by
    have hq2 : (q-1)^2 = q*(q-2)+1 := by
      have h1 : q-1=q-2+1 := by omega
      have h2 : q=q-2+2 := by omega
      calc
        (q-1)^2 = (q-2+1)^2 := by rw [← h1]
        _ = (q-2+2)*(q-2)+1 := by grind
        _ = q*(q-2)+1 := by rw [← h2]
    rw [hq2,Nat.add_mod]
    simp [Nat.mod_eq_of_lt (by omega : 1<q)]
  have hh : (a+b)%q=a+b := Nat.mod_eq_of_lt (by omega)
  rw [h,hmod2,hh] at hmod
  omega

-- Shorter full parameter exhaustion: no separate q=4 or q=8 theorem.
-- P is the exact permutation assertion in the accompanying field interpretation.
-- Residue exclusions hold for ALL k >= 2, not just k >= 4.
theorem assemble (P : Nat → Nat → Prop)
  (pos : P 2 5)
  (large : ∀ k ≥ 2, ∀ e ≥ 14, ¬ P k e)
  (even : ∀ k ≥ 2, ∀ e, (e=4 ∨ e=6 ∨ e=8 ∨ e=10 ∨ e=12) → ¬ P k e)
  (res5 : ∀ k ≥ 2, P k 5 → k%25=0 ∨ (k%5=2 ∧ k%3≠0 ∧ k%4≠0))
  (res7 : ∀ k ≥ 2, P k 7 → k%7=0)
  (res9 : ∀ k ≥ 2, P k 9 → k%9=0)
  (res11 : ∀ k ≥ 2, P k 11 → k%11=0)
  (res13 : ∀ k ≥ 2, P k 13 → k%13=0)
  (tail5 : ∀ k ≥ 7, ¬ P k 5)
  (tail7 : ∀ k ≥ 7, ¬ P k 7)
  (base9 : ¬ P 9 9)
  (tail9 : ∀ k ≥ 18, k%9=0 → ¬ P k 9)
  (base11 : ¬ P 11 11)
  (tail11 : ∀ k ≥ 22, k%11=0 → ¬ P k 11)
  (base13 : ¬ P 13 13)
  (tail13 : ∀ k ≥ 26, ¬ P k 13)
  (k e : Nat) (hk : k≥2) (he : e>3) : P k e ↔ k=2 ∧ e=5 := by
  constructor
  · intro hp
    by_cases hlarge : e≥14
    · exact False.elim (large k hk e hlarge hp)
    by_cases heven : e=4 ∨ e=6 ∨ e=8 ∨ e=10 ∨ e=12
    · exact False.elim (even k hk e heven hp)
    have heodd : e=5 ∨ e=7 ∨ e=9 ∨ e=11 ∨ e=13 := by omega
    rcases heodd with rfl | rfl | rfl | rfl | rfl
    · have hres := res5 k hk hp
      by_cases htail : k≥7
      · exact False.elim (tail5 k htail hp)
      · omega
    · have hres := res7 k hk hp
      exact False.elim (tail7 k (by omega) hp)
    · have hres := res9 k hk hp
      by_cases hbase : k=9
      · subst k; exact False.elim (base9 hp)
      · exact False.elim (tail9 k (by omega) hres hp)
    · have hres := res11 k hk hp
      by_cases hbase : k=11
      · subst k; exact False.elim (base11 hp)
      · exact False.elim (tail11 k (by omega) hres hp)
    · have hres := res13 k hk hp
      by_cases hbase : k=13
      · subst k; exact False.elim (base13 hp)
      · exact False.elim (tail13 k (by omega) hp)
  · rintro ⟨rfl,rfl⟩
    exact pos

#print axioms source_factor
#print axioms oddH_expanded
#print axioms even_shift_involutive
#print axioms odd_shift_kernel
#print axioms odd_shift_recover
#print axioms indecomp
#print axioms assemble
end FK65Core71
