import Lean

/- Arithmetic kernel for the rooted metric proof.
   Distances are integral. No graph-theoretic axioms are encoded here. -/
namespace RootedGirth

-- The three coordinates correspond to the same three terminal pairs.
theorem odd_glue (q a b c d e f u v w : Int)
    (h1 : a+d >= 2*q-1) (h2 : b+e >= 2*q-1) (h3 : c+f >= 2*q-1)
    (hu1 : u <= a) (hu2 : u <= d)
    (hv1 : v <= b) (hv2 : v <= e)
    (hw1 : w <= c) (hw2 : w <= f) :
    a+b+c+d+e+f >= u+v+w+3*q := by omega

-- ceil(s/2) is (s+1)/2 for integer s.
theorem even_glue (q a b c d e f u v w : Int)
    (h1 : a+d >= 2*q) (h2 : b+e >= 2*q) (h3 : c+f >= 2*q)
    (hu1 : u <= a) (hu2 : u <= d)
    (hv1 : v <= b) (hv2 : v <= e)
    (hw1 : w <= c) (hw2 : w <= f) :
    (a+b+c+1)/2 + (d+e+f+1)/2 >= (u+v+w+1)/2 + (3*q+1)/2 := by
  by_cases hall : a=q ∧ b=q ∧ c=q ∧ d=q ∧ e=q ∧ f=q
  · rcases hall with ⟨ha,hb,hc,hd,he,hf⟩
    rw [ha,hb,hc,hd,he,hf]
    have heq : q+q+q=3*q := by omega
    rw [heq]
    have hsum : u+v+w <= 3*q := by omega
    omega
  · have hgap : a+b+c+d+e+f >= u+v+w+3*q+1 := by omega
    omega

-- Rooted parity premiums: if the total rank is odd, at least one
-- summand rank is odd. Gluing along a triple adds two to rank.
theorem parity_glue (r s : Int) : (r+s+2)%2 <= r%2+s%2 := by omega

-- For integer terminal distance triangle with odd perimeter, rounding
-- two half-integer arms up and one down preserves all lower bounds.
-- Work with twice the arm lengths, each odd and positive.
theorem round_tripod (a b c : Int)
    (ha : a%2=1) (hb : b%2=1) (hc : c%2=1)
    (_hpa : a>=1) (_hpb : b>=1) (_hpc : c>=1) :
    (a+1)/2 + (b+1)/2 + (c-1)/2 = (a+b+c+1)/2 ∧
    (a+1)/2 + (b+1)/2 >= (a+b)/2 ∧
    (a+1)/2 + (c-1)/2 = (a+c)/2 ∧
    (b+1)/2 + (c-1)/2 = (b+c)/2 := by omega

def wOdd (q : Int) : Int := (8*(2*q-1)+2)/3 +
  (if (2*q-1)%6=1 ∨ (2*q-1)%6=3 then 1 else 0)
def fOdd5 (q : Int) : Int := (11*q-3)/2

theorem odd_exception (q : Int) (hq : q>=4) :
    0 <= fOdd5 q - wOdd q ∧ fOdd5 q - wOdd q <= q/2-1 := by
  unfold fOdd5 wOdd
  split <;> omega

def wEven (q : Int) : Int := (16*q+2)/3
def aEven (q : Int) : Int := (3*q+1)/2
def fEven5 (q : Int) : Int := 3*aEven q+q-(q%2)

theorem even_exception (q : Int) (hq : q>=3) :
    0 <= fEven5 q - wEven q ∧ fEven5 q - wEven q <= 2*q-aEven q := by
  unfold fEven5 wEven aEven
  by_cases h : q%2=0
  · omega
  · have hodd : q%2=1 := by omega
    omega

-- Parity-adjusted odd-girth rank formulas expressed using x=3*q*t.
def eOdd (x : Int) : Int := (x-2)/2
-- ceil((x+2q-4)/2)
def oOdd (q x : Int) : Int := (x+2*q-3)/2

theorem odd_increments (q x : Int) (hq : q>=4) :
    oOdd q x - eOdd x <= q ∧
    eOdd (x+3*q) - oOdd q x <= q ∧
    eOdd (x+3*q)-eOdd x <= (3*q+1)/2 ∧
    oOdd q (x+3*q)-oOdd q x <= (3*q+1)/2 := by
  unfold eOdd oOdd
  omega

theorem odd_increment_56 (q : Int) (_hq : q>=4) :
    q-(eOdd (12*q)-oOdd q (9*q)) >= q/2-1 := by
  unfold eOdd oOdd
  omega

-- Two-separator surpluses in units of four, with p in {0,1}.
-- c=3q/4, delta=(q-2)/4.
theorem odd_two_separator (q p1 p2 : Int) (hq : q>=4)
    (h1 : p1=0 ∨ p1=1) (h2 : p2=0 ∨ p2=1) :
    3*q-6+(q-2)*(p1+p2-(p1+p2+1)%2) >=
      (if p1=0 ∧ p2=0 then 0 else 4*(q/2-1)*(p1+p2)) := by
  rcases h1 with h|h <;> rcases h2 with h'|h' <;> subst p1 <;> subst p2 <;> simp <;> omega

#print axioms odd_glue
#print axioms even_glue
#print axioms parity_glue
#print axioms round_tripod
#print axioms odd_exception
#print axioms even_exception
#print axioms odd_increments
#print axioms odd_increment_56
#print axioms odd_two_separator
end RootedGirth
