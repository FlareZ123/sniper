import Std
open Lean.Grind
namespace LPP57Prime
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {K : Type} [Field K]

-- Coordinates for odd virtual polynomial x Q(x^2), and d_2/2,d_3/3.
-- n is the number of Q coefficients; adding one models two ordinary steps.
structure V (K : Type) (n : Nat) where
  c : Fin n → K
  u : K
  v : K

def sm : (n : Nat) → (Fin n → K) → K
  | 0, _ => 0
  | n+1, f => f 0 + sm n (fun i => f i.succ)

def add {n : Nat} (a b : V K n) : V K n := ⟨fun i => a.c i+b.c i,a.u+b.u,a.v+b.v⟩
def sub {n : Nat} (a b : V K n) : V K n := ⟨fun i => a.c i-b.c i,a.u-b.u,a.v-b.v⟩
def scale {n : Nat} (z : K) (a : V K n) : V K n := ⟨fun i => z*a.c i,z*a.u,z*a.v⟩

theorem sm_sub (n : Nat) (f g : Fin n → K) : sm n (fun i => f i-g i)=sm n f-sm n g := by
  induction n with
  | zero => simp [sm]; grind
  | succ n ih => simp only [sm,ih]; grind

theorem sm_scale (n : Nat) (z : K) (f : Fin n → K) : sm n (fun i => z*f i)=z*sm n f := by
  induction n with
  | zero => simp [sm]; grind
  | succ n ih => simp only [sm,ih]; grind

def L {n : Nat} (a : V K n) : V K (n+1) :=
  ⟨Fin.cases (2*(sm n a.c-4*a.u-9*a.v)) (fun i => -a.c i), -4*a.u, -9*a.v⟩
def M {n : Nat} (a : V K (n+1)) : V K n := ⟨fun i => -a.c i.succ,-a.u*(4:K)⁻¹,-a.v*(9:K)⁻¹⟩
def ell {n : Nat} (a : V K (n+1)) : K := a.c 0-2*sm (n+1) a.c+2*(a.u+a.v)

theorem extV {n : Nat} {a b : V K n} (hc : ∀ i, a.c i=b.c i) (hu : a.u=b.u) (hv : a.v=b.v) : a=b := by
  cases a; cases b; simp only at *; congr; exact funext hc

theorem ell_sub {n : Nat} (a b : V K (n+1)) : ell (sub a b)=ell a-ell b := by
  simp only [ell,sub,sm_sub]; grind

theorem ell_scale {n : Nat} (z : K) (a : V K (n+1)) : ell (scale z a)=z*ell a := by
  simp only [ell,scale,sm_scale]; grind

theorem M_sub {n : Nat} (a b : V K (n+1)) : M (sub a b)=sub (M a) (M b) := by
  apply extV <;> simp only [M,sub] <;> grind

theorem M_scale {n : Nat} (z : K) (a : V K (n+1)) : M (scale z a)=scale z (M a) := by
  apply extV <;> simp only [M,scale] <;> grind

theorem sub_add {n : Nat} (a b c : V K n) : sub (sub a b) c=a ↔ add b c=⟨fun _=>0,0,0⟩ := by
  constructor
  · intro h; apply extV
    · intro i; have hh:=congrArg (fun w : V K n=>w.c i) h; simp only [sub,add] at *; grind
    · have hh:=congrArg V.u h; simp only [sub,add] at *; grind
    · have hh:=congrArg V.v h; simp only [sub,add] at *; grind
  · intro h; apply extV
    · intro i; have hh:=congrArg (fun w : V K n=>w.c i) h; simp only [sub,add] at *; grind
    · have hh:=congrArg V.u h; simp only [sub,add] at *; grind
    · have hh:=congrArg V.v h; simp only [sub,add] at *; grind

theorem sub_recombine {n : Nat} (a b c : V K n) : add (add b c) (sub (sub a b) c)=a := by
  apply extV <;> simp only [add,sub] <;> grind

theorem sub_recombine1 {n : Nat} (a b : V K n) : add b (sub a b)=a := by
  apply extV <;> simp only [add,sub] <;> grind

theorem neg_sum (n : Nat) (f : Fin n → K) : sm n (fun i => -f i) = -sm n f := by
  induction n with
  | zero => simp [sm]; grind
  | succ n ih => simp only [sm,ih]; grind

theorem M_L {n : Nat} (a : V K n) (h4 : (4:K)≠0) (h9 : (9:K)≠0) : M (L a)=a := by
  have h4' := Field.mul_inv_cancel h4; have h9' := Field.mul_inv_cancel h9
  apply extV
  · intro i; simp [M,L]; grind
  · simp [M,L]; grind
  · simp [M,L]; grind

theorem ell_L {n : Nat} (a : V K n) : ell (L a)=0 := by
  simp only [ell,L,sm,Fin.cases_zero,Fin.cases_succ,neg_sum]; grind

theorem L_M_of_ell_zero {n : Nat} (a : V K (n+1)) (h4 : (4:K)≠0) (h9 : (9:K)≠0) (h : ell a=0) : L (M a)=a := by
  have h4' := Field.mul_inv_cancel h4; have h9' := Field.mul_inv_cancel h9
  apply extV
  · intro i; refine Fin.cases ?_ (fun j => ?_) i
    · simp only [ell,sm] at h
      simp only [L,M,Fin.cases_zero,neg_sum]; grind
    · simp [L,M]; grind
  · simp [L,M]; grind
  · simp [L,M]; grind

theorem image_characterization {n : Nat} (a : V K (n+1)) (h4 : (4:K)≠0) (h9 : (9:K)≠0) :
    (∃ b : V K n, L b=a) ↔ ell a=0 := by
  constructor
  · rintro ⟨b,rfl⟩; exact ell_L b
  · intro h; exact ⟨M a,L_M_of_ell_zero a h4 h9 h⟩

theorem span_fill {n : Nat} (A w : V K (n+1)) (h4 : (4:K)≠0) (h9 : (9:K)≠0) (ha : ell A≠0) :
    ∃ (z : K) (b : V K n), w=add (scale z A) (L b) := by
  let z := ell w*(ell A)⁻¹
  let q := sub w (scale z A)
  have he : ell q=0 := by
    change ell (sub w (scale z A))=0
    rw [ell_sub,ell_scale]
    have hh:=Field.mul_inv_cancel ha
    dsimp [z]; grind
  refine ⟨z,M q,?_⟩
  rw [L_M_of_ell_zero q h4 h9 he]
  exact (sub_recombine1 w (scale z A)).symm

theorem span_repair {n : Nat} (A B w : V K (n+2)) (h4 : (4:K)≠0) (h9 : (9:K)≠0)
    (hd : ell A*ell (M B)-ell B*ell (M A)≠0) :
    ∃ (a b : K) (c : V K n), w=add (add (scale a A) (scale b B)) (L (L c)) := by
  let d := ell A*ell (M B)-ell B*ell (M A)
  let a := (ell w*ell (M B)-ell B*ell (M w))*d⁻¹
  let b := (ell A*ell (M w)-ell w*ell (M A))*d⁻¹
  let q := sub (sub w (scale a A)) (scale b B)
  have hi := Field.mul_inv_cancel hd
  have hq : ell q=0 := by
    change ell (sub (sub w (scale a A)) (scale b B))=0
    simp only [ell_sub,ell_scale]
    dsimp [a,b,d]; grind
  have hqm : ell (M q)=0 := by
    change ell (M (sub (sub w (scale a A)) (scale b B)))=0
    simp only [M_sub,M_scale,ell_sub,ell_scale]
    dsimp [a,b,d]; grind
  refine ⟨a,b,M (M q),?_⟩
  rw [L_M_of_ell_zero (M q) h4 h9 hqm,L_M_of_ell_zero q h4 h9 hq]
  exact (sub_recombine w (scale a A) (scale b B)).symm

-- Numerators of the four quotient-functionals in the analytic proof.
-- Even i: denominators 5,25,90,100. Odd i: 25,3,50,540.
def ae (A E r : K) : K := 2*(A+4)
def be (A E r : K) : K := 120*A*r+14*A+50*E+11
def ae2 (A E r : K) : K := 71*A-120*E*r-10*E-81
def be2 (A E r : K) : K := -(480*A*r-934*A+400*E*r*r+800*E*r+900*E+59)
def ao (A E r : K) : K := -4*(30*A*r+11*A-11)
def bo (A E r : K) : K := -(4*A-2*E-3)
def ao2 (A E r : K) : K := 240*A*r-242*A+200*E*r+250*E-33
def bo2 (A E r : K) : K := 1052*A-720*E*r*r-1200*E*r-1000*E-297

def de (A E r : K) : K := 9*ae (-4*A) (-E) (r+1)*be2 (-4*A) (-E) (r+1)-2*be (-4*A) (-E) (r+1)*ae2 (-4*A) (-E) (r+1)
def doo (A E r : K) : K := ao (-4*A) (-E) (r+1)*bo2 (-4*A) (-E) (r+1)-90*bo (-4*A) (-E) (r+1)*ao2 (-4*A) (-E) (r+1)

-- The exact polynomial identities implementing the next-layer repair.
theorem even_plus_identity (r : K) : 8*de (-4) 1 r+13716375 = -75*(96*r-1)*(352*r+8053) := by
  unfold de ae be ae2 be2; grind

theorem even_minus_identity (r : K) : 8*de (-4) (-1) r+7756625 = 25*(96*r+19)*(1056*r-21421) := by
  unfold de ae be ae2 be2; grind

theorem odd_plus_identity (A r : K) (h : 4*A=5) : 25*doo A 1 r+40449674 = 4*(150*r+11)*(18000*r*r+90600*r+132721) := by
  unfold doo ao bo ao2 bo2; grind

theorem odd_minus_identity (A r : K) (h : 4*A=1) : doo A (-1) r+3038778 = -12*(10*r-11)*(720*r*r+4680*r+13723) := by
  unfold doo ao bo ao2 bo2; grind

-- Premises implied by the vanishing of the first quotient-functionals.
theorem even_zero (A E r : K) (h2 : (2:K)≠0) (h5 : (5:K)≠0)
    (ha : ae A E r=0) (hb : be A E r=0) : A= -4 ∧ 96*r=10*E-9 := by
  unfold ae at ha
  have hA := (Field.of_mul_eq_zero ha).resolve_left h2
  have hA' : A= -4 := by grind
  subst A
  unfold be at hb
  have ht : (5:K)*(96*r-10*E+9)=0 := by grind
  have := (Field.of_mul_eq_zero ht).resolve_left h5
  exact ⟨rfl,by grind⟩

theorem odd_zero_plus (A r : K) (h4 : (4:K)≠0) (ha : ao A 1 r=0) (hb : bo A 1 r=0) : 4*A=5 ∧ 150*r= -11 := by
  unfold ao at ha; unfold bo at hb
  have hn : (-4:K)≠0 := by grind
  have hh := (Field.of_mul_eq_zero ha).resolve_left hn
  constructor <;> grind

theorem odd_zero_minus (A r : K) (h4 : (4:K)≠0) (h3 : (3:K)≠0) (ha : ao A (-1) r=0) (hb : bo A (-1) r=0) : 4*A=1 ∧ 10*r=11 := by
  unfold ao at ha; unfold bo at hb
  have hn : (-4:K)≠0 := by grind
  have hh := (Field.of_mul_eq_zero ha).resolve_left hn
  have hA : 4*A=1 := by grind
  have hh4 := congrArg (fun x : K => 4*x) hh
  have ht : (3:K)*(10*r-11)=0 := by grind
  have := (Field.of_mul_eq_zero ht).resolve_left h3
  exact ⟨hA,by grind⟩

-- Exact finite exceptional-prime exclusions. Nat.powMod_def connects
-- these efficient kernel checks to literal exponentiation modulo p.
theorem ex79 : (96*14)%79=1 ∧ 14%2=0 ∧ Nat.powMod 75 14 79=13 := by decide
theorem ex463 : (96*82)%463=1 ∧ 82%2=0 ∧ Nat.powMod 459 82 463=206 := by decide
theorem ex62053 : (96*35551+19)%62053=0 ∧ 2*35551>62053-1 := by decide
theorem ex20224837 : (150*7146109+11)%20224837=0 ∧ 7146109%2=1 := by decide
theorem ex401 : (10*362)%401=11 ∧ 2*362>401-1 := by decide
theorem ex421 : (10*380)%421=11 ∧ 2*380>421-1 := by decide

theorem factors : 36577=79*463 ∧ 168821=401*421 ∧
    Nat.gcd 3141216 13625496=72 := by decide

-- Explicit finite base determinants and prime factor checks.
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, rows =>
      let hd := rows.headD []
      (List.range (n+1)).foldl (fun acc j =>
        acc + (if j%2=0 then 1 else -1)*hd[j]! *
          det n (rows.tail.map fun row => row.take j ++ row.drop (j+1))) 0

def baseEven : List (List Int) := [[126,18,0,0,243],[4,8,-2,16,0],
  [48,-2,2,-24,108],[44,-18,-2,4,0],[-6,4,2,-18,48],[-74,-40,-2,7,0]]
theorem base_det : det 3 [[-6,0,-9],[2,2,0],[0,3,-4]] = -6 ∧
  det 5 baseEven.tail = -3141216 ∧
  det 5 (baseEven.take 2 ++ baseEven.drop 3) = 13625496 := by decide

theorem prime62053 : ∀ d : Fin 250, 2≤d.val → 62053 % d.val ≠ 0 := by decide
theorem prime20224837 : ∀ a : Fin 45, ∀ b : Fin 100,
    2≤100*a.val+b.val → 100*a.val+b.val≤4497 → 20224837 % (100*a.val+b.val) ≠ 0 := by decide
#print axioms base_det
#print axioms prime62053
#print axioms prime20224837
#print axioms image_characterization
#print axioms span_fill
#print axioms span_repair
#print axioms even_plus_identity
#print axioms even_minus_identity
#print axioms odd_plus_identity
#print axioms odd_minus_identity
#print axioms even_zero
#print axioms odd_zero_plus
#print axioms odd_zero_minus
#print axioms ex79
#print axioms ex463
#print axioms ex62053
#print axioms ex20224837
#print axioms ex401
#print axioms ex421
#print axioms factors
end LPP57Prime
