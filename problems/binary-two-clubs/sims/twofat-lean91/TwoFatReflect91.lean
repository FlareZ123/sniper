import Lean
open Lean.Grind
namespace TwoFat91
abbrev Mon := Nat × Nat × Nat
abbrev Poly := List Mon

def mplus (m n : Mon) : Mon := (m.1+n.1,m.2.1+n.2.1,m.2.2+n.2.2)
def mlt (m n : Mon) : Bool := m.1 < n.1 || (m.1 == n.1 && (m.2.1 < n.2.1 || (m.2.1 == n.2.1 && m.2.2 < n.2.2)))
def xorAux : Nat → Poly → Poly → Poly
| 0, p, q => p ++ q
| _+1, [], q => q
| _+1, p, [] => p
| f+1, m::ms, n::ns =>
  if m = n then xorAux f ms ns
  else if mlt m n then m :: xorAux f ms (n::ns)
  else n :: xorAux f (m::ms) ns

def padd (p q : Poly) : Poly := xorAux (p.length + q.length) p q
def pmulMon (m : Mon) (p : Poly) : Poly := p.map (mplus m)
def pmul : Poly → Poly → Poly
| [], _ => []
| m::ms, q => padd (pmulMon m q) (pmul ms q)

def ppow (p : Poly) : Nat → Poly
| 0 => [(0,0,0)]
| n+1 => pmul p (ppow p n)
def pzero : Poly := []
def pone : Poly := [(0,0,0)]
def pl : Poly := [(1,0,0)]
def ps : Poly := [(0,1,0)]
def pd : Poly := [(0,0,1)]

variable {F : Type} [Field F] [IsCharP F 2]
def meval (l s d : F) (m : Mon) : F := l^m.1 * s^m.2.1 * d^m.2.2
def peval (l s d : F) : Poly → F
| [] => 0
| m::ms => meval l s d m + peval l s d ms

theorem eval_append (l s d : F) (p q : Poly) : peval l s d (p++q) = peval l s d p + peval l s d q := by
  induction p with
  | nil => simp [peval]; grind
  | cons m ms ih => simp [peval,ih]; grind

theorem eval_xor (l s d : F) (f : Nat) (p q : Poly) : peval l s d (xorAux f p q) = peval l s d p + peval l s d q := by
  induction f generalizing p q with
  | zero => exact eval_append l s d p q
  | succ f ih =>
    cases p with
    | nil => simp [xorAux,peval]; grind
    | cons m ms =>
      cases q with
      | nil => simp [xorAux,peval]; grind
      | cons n ns =>
        simp only [xorAux]
        split
        · rename_i h; subst n
          rw [ih]; simp only [peval]; grind
        · split
          · simp only [peval]; rw [ih]; simp only [peval]; grind
          · simp only [peval]; rw [ih]; simp only [peval]; grind

theorem eval_add (l s d : F) (p q : Poly) : peval l s d (padd p q) = peval l s d p + peval l s d q := eval_xor l s d _ p q

theorem eval_mplus (l s d : F) (m n : Mon) : meval l s d (mplus m n) = meval l s d m * meval l s d n := by
  simp [meval,mplus,Semiring.pow_add]; grind

theorem eval_mulMon (l s d : F) (m : Mon) (p : Poly) : peval l s d (pmulMon m p) = meval l s d m * peval l s d p := by
  induction p with
  | nil => simp [pmulMon,peval]; grind
  | cons n ns ih =>
    simp only [pmulMon,List.map_cons,peval]
    rw [eval_mplus]
    change meval l s d m * meval l s d n + peval l s d (pmulMon m ns) = _
    rw [ih]; grind

theorem eval_mul (l s d : F) (p q : Poly) : peval l s d (pmul p q) = peval l s d p * peval l s d q := by
  induction p with
  | nil => simp [pmul,peval]; grind
  | cons m ms ih => simp only [pmul,eval_add,eval_mulMon,ih,peval]; grind

theorem eval_pow (l s d : F) (p : Poly) (n : Nat) : peval l s d (ppow p n) = (peval l s d p)^n := by
  induction n with
  | zero => simp [ppow,peval,meval]; grind
  | succ n ih => simp only [ppow,eval_mul,ih,Semiring.pow_succ]; grind

-- A certificate step: an explicit linear combination of prior zero polynomials.
def comb : List (Poly × Poly) → Poly
| [] => []
| (q,p)::xs => padd (pmul q p) (comb xs)

theorem comb_zero (l s d : F) (xs : List (Poly × Poly)) (hz : ∀ q p, (q,p) ∈ xs → peval l s d p = 0) : peval l s d (comb xs) = 0 := by
  induction xs with
  | nil => rfl
  | cons h t ih =>
    rcases h with ⟨q,p⟩
    have hp := hz q p (by simp)
    have ht : ∀ q p, (q,p) ∈ t → peval l s d p = 0 := by
      intro q p hm; exact hz q p (List.mem_cons_of_mem _ hm)
    simp only [comb,eval_add,eval_mul,hp,ih ht]; grind


local infixl:65 " +p " => padd
local infixl:70 " *p " => pmul
local infixr:80 " ^p " => ppow

def leads (l s d : F) : Nat → F
 | 0 => 1
 | 1 => 0
 | 2 => 0
 | 3 => 1
 | 4 => 0
 | k+5 => l * leads l s d (k+3) + leads l s d (k+2) + (d+s^2+l*s)*leads l s d (k+1)+(l+s)*leads l s d k
def r (s d : F) : F := d+s^2
def fn (l s d : F) : F := leads l s d 11 + r s d * leads l s d 13
def jn (l s d : F) : F := s * leads l s d 19 + fn l s d * leads l s d 25
def C (l s d : F) : F := (leads l s d 13)^2*s + r s d * fn l s d * leads l s d 13 + (fn l s d)^2 + (r s d)^2 * leads l s d 9 *s
def D (l s d : F) : F := (1+s^3+leads l s d 9+s*r s d+((r s d)^2+s)*leads l s d 13+leads l s d 15)*s+(1+r s d*s)*fn l s d
def L (l s d : F) : F := fn l s d * leads l s d 21*s*leads l s d 9 + ((r s d)^4+(r s d)^2*s+s^2)*(r s d*leads l s d 25*s^2*leads l s d 9+leads l s d 13*jn l s d*s)+(r s d)^3*fn l s d*jn l s d*s
def Q (l s d : F) : F := (leads l s d 25)^2*s^2*leads l s d 9+fn l s d*jn l s d*leads l s d 25+(jn l s d)^2+(fn l s d)^2*leads l s d 17*leads l s d 9

def pleads : Nat → Poly
 | 0 => pone
 | 1 => pzero
 | 2 => pzero
 | 3 => pone
 | 4 => pzero
 | k+5 => pl *p pleads (k+3) +p pleads (k+2) +p (pd +p ps^p 2 +p pl*p ps)*p pleads (k+1) +p (pl+p ps)*p pleads k

@[simp] theorem eval_zero (l s d : F) : peval l s d pzero = 0 := rfl
@[simp] theorem eval_one (l s d : F) : peval l s d pone = 1 := by simp [pone,peval,meval]; grind
@[simp] theorem eval_pl (l s d : F) : peval l s d pl = l := by simp [pl,peval,meval]; grind
@[simp] theorem eval_ps (l s d : F) : peval l s d ps = s := by simp [ps,peval,meval]; grind
@[simp] theorem eval_pd (l s d : F) : peval l s d pd = d := by simp [pd,peval,meval]; grind

theorem eval_pleads (l s d : F) : ∀ n : Nat, peval l s d (pleads n) = leads l s d n
 | 0 => by simp [pleads,leads]
 | 1 => by simp [pleads,leads]
 | 2 => by simp [pleads,leads]
 | 3 => by simp [pleads,leads]
 | 4 => by simp [pleads,leads]
 | k+5 => by
   simp only [pleads,leads,eval_add,eval_mul,eval_pow,eval_pl,eval_ps,eval_pd,
      eval_pleads l s d (k+3),eval_pleads l s d (k+2),eval_pleads l s d (k+1),eval_pleads l s d k]

def pr : Poly := pd +p ps^p 2
def pfn : Poly := pleads 11 +p pr*p pleads 13
def pjn : Poly := ps*p pleads 19 +p pfn*p pleads 25
def pC : Poly := pleads 13^p 2*p ps +p pr*p pfn*p pleads 13 +p pfn^p 2 +p pr^p 2*p pleads 9*p ps
def pD : Poly := (pone+p ps^p 3+p pleads 9+p ps*p pr+p (pr^p 2+p ps)*p pleads 13+p pleads 15)*p ps+p (pone+p pr*p ps)*p pfn
def pL : Poly := pfn*p pleads 21*p ps*p pleads 9 +p (pr^p 4+p pr^p 2*p ps+p ps^p 2)*p (pr*p pleads 25*p ps^p 2*p pleads 9+p pleads 13*p pjn*p ps)+p pr^p 3*p pfn*p pjn*p ps
def pQ : Poly := pleads 25^p 2*p ps^p 2*p pleads 9+p pfn*p pjn*p pleads 25+p pjn^p 2+p pfn^p 2*p pleads 17*p pleads 9

theorem eval_pC (l s d : F) : peval l s d pC = C l s d := by
  simp only [pC,pfn,pr,C,fn,r,eval_add,eval_mul,eval_pow,eval_pleads,eval_pl,eval_ps,eval_pd]
theorem eval_pD (l s d : F) : peval l s d pD = D l s d := by
  simp only [pD,pfn,pr,D,fn,r,eval_add,eval_mul,eval_pow,eval_pleads,eval_pl,eval_ps,eval_pd,eval_one]
theorem eval_pL (l s d : F) : peval l s d pL = L l s d := by
  simp only [pL,pjn,pfn,pr,L,jn,fn,r,eval_add,eval_mul,eval_pow,eval_pleads,eval_pl,eval_ps,eval_pd]
theorem eval_pQ (l s d : F) : peval l s d pQ = Q l s d := by
  simp only [pQ,pjn,pfn,pr,Q,jn,fn,r,eval_add,eval_mul,eval_pow,eval_pleads,eval_pl,eval_ps,eval_pd]
end TwoFat91
