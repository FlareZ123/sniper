import Std

namespace ContinuantMore108

-- Final consecutive continuants, with the input word in reverse order.
def C : List Int → Int × Int
  | [] => (1,0)
  | a::w => let p := C w; (a*p.1-p.2,p.1)

def Good (w : List Int) : Prop := ∀ a ∈ w, 2 ≤ a

theorem pos (w : List Int) (hw : Good w) : 0 ≤ (C w).2 ∧ (C w).2 < (C w).1 := by
  induction w with
  | nil => decide
  | cons a w ih =>
    have ha : 2 ≤ a := hw a (by simp)
    have htail : Good w := fun b hb => hw b (by simp [hb])
    have ⟨hq,hp⟩ := ih htail
    have hmul := Int.mul_le_mul_of_nonneg_right ha (by omega : 0 ≤ (C w).1)
    simp only [C]
    constructor <;> omega

theorem gcdC (w : List Int) : Int.gcd (C w).1 (C w).2 = 1 := by
  induction w with
  | nil => decide
  | cons a w ih =>
    simp only [C]
    rw [Int.gcd_comm]
    rw [Int.gcd_mul_right_sub_right]
    exact ih

-- Recovering the last symbol: floor ((p-1)/q)+1 is ceil (p/q).
theorem recoverSymbol (a p q : Int) (hp : 0 < p) (hq : 0 ≤ q) (hqp : q < p) :
    (a*p-q-1)/p = a-1 := by
  have h : p-q-1 + p*(a-1) = a*p-q-1 ∧ 0 ≤ p-q-1 ∧ p-q-1 < p := by
    constructor
    · grind
    · omega
  exact ((Int.ediv_emod_unique hp).2 h).1

theorem injective (v w : List Int) (hv : Good v) (hw : Good w) (h : C v = C w) : v=w := by
  induction v generalizing w with
  | nil =>
    cases w with
    | nil => rfl
    | cons b w =>
      have hp := pos w (fun x hx => hw x (by simp [hx]))
      have h2 := congrArg Prod.snd h
      simp only [C] at h2
      omega
  | cons a v ih =>
    cases w with
    | nil =>
      have hp := pos v (fun x hx => hv x (by simp [hx]))
      have h2 := congrArg Prod.snd h
      simp only [C] at h2
      omega
    | cons b w =>
      have hv' : Good v := fun x hx => hv x (by simp [hx])
      have hw' : Good w := fun x hx => hw x (by simp [hx])
      have pv := pos v hv'
      have pw := pos w hw'
      have h1 := congrArg Prod.fst h
      have h2 := congrArg Prod.snd h
      simp only [C] at h1 h2
      have ra := recoverSymbol a (C v).1 (C v).2 (by omega) pv.1 pv.2
      have rb := recoverSymbol b (C w).1 (C w).2 (by omega) pw.1 pw.2
      have hab : a=b := by rw [h1,h2,rb] at ra; omega
      have hq : (C v).2 = (C w).2 := by rw [hab,h2] at h1; omega
      have hc : C v=C w := Prod.ext h2 hq
      simp [hab,ih w hv' hw' hc]

-- Elimination for any finite tridiagonal chain, not a sampled word.
theorem eliminate (m : Nat) (w p : Nat → Int) (x : Nat → Rat) (c : Rat)
    (hp0 : p 0=1) (hp1 : p 1=w 1)
    (hp : ∀ i, p (i+2)=w (i+2)*p (i+1)-p i)
    (hx1 : (w 1 : Rat)*x 1+x 2=c)
    (hx : ∀ i, i+2 ≤ m → x (i+1)+(w (i+2):Rat)*x (i+2)+x (i+3)=0)
    (n : Nat) (hn : n+1 ≤ m) :
    (p (n+1):Rat)*x (n+1)+(p n:Rat)*x (n+2)=(-1:Rat)^n*c := by
  induction n with
  | zero => simpa [hp0,hp1] using hx1
  | succ n ih =>
    have hprev := ih (by omega)
    have hr := hx n (by omega)
    have hrec : (p (n+2):Rat)=(w (n+2):Rat)*(p (n+1):Rat)-(p n:Rat) := by
      rw [hp, Rat.intCast_sub,Rat.intCast_mul]
    rw [Rat.pow_succ]
    simp only [Nat.add_assoc] at *
    grind

-- The actual denominator witness: endpoint boundary x_{m+1}=0 leaves
-- a nonzero fixed source instead of an arbitrary cancelling numerator.
theorem endpoint (m : Nat) (w p : Nat → Int) (x : Nat → Rat)
    (hp0 : p 0=1) (hp1 : p 1=w 1)
    (hp : ∀ i, p (i+2)=w (i+2)*p (i+1)-p i)
    (hx1 : (w 1 : Rat)*x 1+x 2=1/3)
    (hx : ∀ i, i+2 ≤ m+1 → x (i+1)+(w (i+2):Rat)*x (i+2)+x (i+3)=0)
    (hb : x (m+2)=0) :
    (3:Rat)*(p (m+1):Rat)*x (m+1)=(-1:Rat)^m := by
  have h := eliminate (m+1) w p x (1/3) hp0 hp1 hp hx1 hx m (by omega)
  rw [hb] at h
  grind

#print axioms pos
#print axioms gcdC
#print axioms recoverSymbol
#print axioms injective
#print axioms eliminate
#print axioms endpoint
end ContinuantMore108
