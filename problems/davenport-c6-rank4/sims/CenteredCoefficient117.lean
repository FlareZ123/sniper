import Coefficient117
open Lean.Grind

/-! Centered polynomial representatives and symmetric multilinear forms,
without interpolation uniqueness or an assumption of distinct labels. -/
namespace DavenportCentered117
open DavenportCoefficient117

def negV (x : V) : V := fun i => -x i

def halfV (x : V) : V := fun i => 3*x i

def shiftMon (c : V) (is : List (Fin 4)) : Poly :=
  match is with
  | [] => [(1,[])]
  | i::is => varMul i (shiftMon c is) ++ scale (c i) (shiftMon c is)

def shift (c : V) (p : Poly) : Poly := p.flatMap fun (a,is) => scale a (shiftMon c is)

theorem eval_shiftMon (c x : V) (is : List (Fin 4)) :
    eval (shiftMon c is) x = product is (addV c x) := by
  induction is with
  | nil => simp [shiftMon,eval,product]
  | cons i is ih => simp only [shiftMon,eval_append,eval_varMul,eval_scale,ih,product,addV]; grind

theorem degree_shiftMon (c : V) (is : List (Fin 4)) : degreeLE is.length (shiftMon c is) := by
  induction is with
  | nil => intro m hm; simp [shiftMon] at hm; subst m; decide
  | cons i is ih =>
    simp only [shiftMon,List.length_cons]
    exact degree_append (degree_varMul ih i) (degree_mono (by omega) (degree_scale ih (c i)))

theorem eval_shift (c x : V) (p : Poly) : eval (shift c p) x = eval p (addV c x) := by
  induction p with
  | nil => rfl
  | cons m p ih =>
    rcases m with ⟨a,is⟩
    simp only [shift,List.flatMap_cons,eval_append,eval_scale,eval_shiftMon,eval] at ih ⊢
    rw [ih]

theorem degree_shift (c : V) {p : Poly} {d : Nat} (hp : degreeLE d p) : degreeLE d (shift c p) := by
  intro m hm
  obtain ⟨⟨a,is⟩,hi,hm⟩ := List.mem_flatMap.mp hm
  exact (degree_mono (hp (a,is) hi) (degree_scale (degree_shiftMon c is) a)) m hm

theorem product_neg (is : List (Fin 4)) (x : V) : product is (negV x) = sign is.length * product is x := by
  induction is with
  | nil => simp [product,sign]
  | cons i is ih => simp only [product,negV,ih,List.length_cons,sign]; grind

theorem sign_parity (n : Nat) : sign n = if n % 2 = 0 then 1 else -1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [sign,ih]
    by_cases h : n%2=0
    · have h' : (n+1)%2≠0 := by omega
      simp [h,h']
    · have h' : (n+1)%2=0 := by omega
      simp [h,h']; decide

def parityPart (even : Bool) (p : Poly) : Poly := p.filter fun m => (m.2.length%2==0)==even

theorem eval_parityPart (p : Poly) (x : V) (even : Bool) :
    eval (parityPart even p) x = 3 * (eval p x + (if even then 1 else -1) * eval p (negV x)) := by
  induction p with
  | nil => cases even <;> simp [parityPart,eval,Fin.mul_zero]
  | cons m p ih =>
    rcases m with ⟨a,is⟩
    simp only [parityPart,List.filter_cons] at ih ⊢
    simp only [eval,product_neg,sign_parity]
    by_cases h : is.length%2=0 <;> cases even <;> simp [h,eval] at ih ⊢ <;> grind

theorem parity_degree (even : Bool) {p : Poly} {d : Nat} (hp : degreeLE d p) : degreeLE d (parityPart even p) := by
  intro m hm
  exact hp m (List.mem_filter.mp hm).1

theorem parity_lengths (even : Bool) (p : Poly) (m : Mon) (hm : m ∈ parityPart even p) : (m.2.length%2==0)==even :=
  (List.mem_filter.mp hm).2

theorem half_reflect (s x : V) : subV s (addV (halfV s) x) = addV (halfV s) (negV x) := by
  funext k; simp only [subV,addV,halfV,negV]; grind

theorem centered_odd_cubic (as : List V) (h : as.length=13) :
    ∃ p : Poly, (∀ m ∈ p, m.2.length=1 ∨ m.2.length=3) ∧
      ∀ x, eval p x=coeff as (addV (halfV (sumV as)) x) := by
  obtain ⟨q,hq,he⟩ := thirteen_cubic as h
  let c := halfV (sumV as)
  let r := shift c q
  refine ⟨parityPart false r,?_,?_⟩
  · intro m hm
    have hl := parity_degree false (degree_shift c hq) m hm
    have hp := parity_lengths false r m hm
    simp at hp
    omega
  · intro x
    rw [eval_parityPart]
    simp only [r,eval_shift,he]
    have he' := coeff13_odd as h (addV c x)
    rw [half_reflect] at he'
    change coeff as (addV c (negV x)) = -coeff as (addV c x) at he'
    rw [he']; grind

theorem centered_even_quartic (as : List V) (h : as.length=12) :
    ∃ p : Poly, (∀ m ∈ p, m.2.length=0 ∨ m.2.length=2 ∨ m.2.length=4) ∧
      ∀ x, eval p x=coeff as (addV (halfV (sumV as)) x) := by
  obtain ⟨q,hq,he⟩ := twelve_quartic as h
  let c := halfV (sumV as)
  let r := shift c q
  refine ⟨parityPart true r,?_,?_⟩
  · intro m hm
    have hl := parity_degree true (degree_shift c hq) m hm
    have hp := parity_lengths true r m hm
    simp at hp
    omega
  · intro x
    rw [eval_parityPart]
    simp only [r,eval_shift,he]
    have he' := coeff12_even as h (addV c x)
    rw [half_reflect] at he'
    change coeff as (addV c (negV x)) = coeff as (addV c x) at he'
    rw [he']; grind


-- Symmetric contraction in characteristic five.  Since 3! = 1 (mod 5),
-- the six permutations already have the correct normalization.
def triCore (i j k : Fin 4) (x y z : V) : F :=
  x i*y j*z k + x i*z j*y k + y i*x j*z k +
  y i*z j*x k + z i*x j*y k + z i*y j*x k

def triMon (m : Mon) (x y z : V) : F :=
  match m with
  | (a,[i,j,k]) => a * triCore i j k x y z
  | _ => 0

def tri (p : Poly) (x y z : V) : F :=
  match p with
  | [] => 0
  | m::p => triMon m x y z + tri p x y z

def linMon (m : Mon) (x : V) : F :=
  match m with
  | (a,[i]) => a*x i
  | _ => 0

def lin (p : Poly) (x : V) : F :=
  match p with
  | [] => 0
  | m::p => linMon m x + lin p x

def mulV (a : F) (x : V) : V := fun i => a*x i

theorem triCore_diag (i j k : Fin 4) (x : V) :
    triCore i j k x x x = x i*x j*x k := by
  simp only [triCore]; grind

theorem triMon_swap12 (m : Mon) (x y z : V) : triMon m x y z=triMon m y x z := by
  rcases m with ⟨a,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is with
      | nil => rfl
      | cons k is => cases is with
        | nil => simp only [triMon,triCore]; grind
        | cons l is => rfl

theorem triMon_swap23 (m : Mon) (x y z : V) : triMon m x y z=triMon m x z y := by
  rcases m with ⟨a,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is with
      | nil => rfl
      | cons k is => cases is with
        | nil => simp only [triMon,triCore]; grind
        | cons l is => rfl

theorem triMon_add (m : Mon) (x x' y z : V) :
    triMon m (addV x x') y z = triMon m x y z + triMon m x' y z := by
  rcases m with ⟨a,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is with
      | nil => rfl
      | cons k is => cases is with
        | nil => simp only [triMon,triCore,addV]; grind
        | cons l is => rfl

theorem triMon_mul (m : Mon) (a : F) (x y z : V) :
    triMon m (mulV a x) y z = a*triMon m x y z := by
  rcases m with ⟨b,is⟩
  cases is with
  | nil => simp [triMon,Fin.mul_zero]
  | cons i is => cases is with
    | nil => simp [triMon,Fin.mul_zero]
    | cons j is => cases is with
      | nil => simp [triMon,Fin.mul_zero]
      | cons k is => cases is with
        | nil => simp only [triMon,triCore,mulV]; grind
        | cons l is => simp [triMon,Fin.mul_zero]

theorem tri_swap12 (p : Poly) (x y z : V) : tri p x y z=tri p y x z := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [tri,triMon_swap12 m x y z,ih]

theorem tri_swap23 (p : Poly) (x y z : V) : tri p x y z=tri p x z y := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [tri,triMon_swap23 m x y z,ih]

theorem tri_add1 (p : Poly) (x x' y z : V) : tri p (addV x x') y z=tri p x y z+tri p x' y z := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [tri,triMon_add,ih]; grind

theorem tri_mul1 (p : Poly) (a : F) (x y z : V) : tri p (mulV a x) y z=a*tri p x y z := by
  induction p with
  | nil => simp [tri,Fin.mul_zero]
  | cons m p ih => simp only [tri,triMon_mul,ih]; grind

theorem tri_add2 (p : Poly) (x y y' z : V) : tri p x (addV y y') z=tri p x y z+tri p x y' z := by
  rw [tri_swap12 p x (addV y y') z,tri_add1,tri_swap12 p y x z,tri_swap12 p y' x z]

theorem tri_add3 (p : Poly) (x y z z' : V) : tri p x y (addV z z')=tri p x y z+tri p x y z' := by
  rw [tri_swap23 p x y (addV z z'),tri_add2,tri_swap23 p x z y,tri_swap23 p x z' y]

theorem tri_mul2 (p : Poly) (a : F) (x y z : V) : tri p x (mulV a y) z=a*tri p x y z := by
  rw [tri_swap12 p x (mulV a y) z,tri_mul1,tri_swap12 p y x z]

theorem tri_mul3 (p : Poly) (a : F) (x y z : V) : tri p x y (mulV a z)=a*tri p x y z := by
  rw [tri_swap23 p x y (mulV a z),tri_mul2,tri_swap23 p x z y]

theorem linMon_add (m : Mon) (x y : V) : linMon m (addV x y)=linMon m x+linMon m y := by
  rcases m with ⟨a,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => simp only [linMon,addV]; grind
    | cons j is => rfl

theorem linMon_mul (m : Mon) (a : F) (x : V) : linMon m (mulV a x)=a*linMon m x := by
  rcases m with ⟨b,is⟩
  cases is with
  | nil => simp [linMon,Fin.mul_zero]
  | cons i is => cases is with
    | nil => simp only [linMon,mulV]; grind
    | cons j is => simp [linMon,Fin.mul_zero]

theorem lin_add (p : Poly) (x y : V) : lin p (addV x y)=lin p x+lin p y := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [lin,linMon_add,ih]; grind

theorem lin_mul (p : Poly) (a : F) (x : V) : lin p (mulV a x)=a*lin p x := by
  induction p with
  | nil => simp [lin,Fin.mul_zero]
  | cons m p ih => simp only [lin,linMon_mul,ih]; grind

theorem cubic_mon_diag (m : Mon) (h : m.2.length=1 ∨ m.2.length=3) (x : V) :
    m.1*product m.2 x = triMon m x x x + linMon m x := by
  rcases m with ⟨a,is⟩
  rcases h with h|h
  · cases is with
    | nil => simp at h
    | cons i is =>
      have hn : is=[] := by simpa using h
      subst is
      simp [triMon,linMon,product,Fin.mul_one,Fin.zero_add]
  · cases is with
    | nil => simp at h
    | cons i is => cases is with
      | nil => simp at h
      | cons j is => cases is with
        | nil => simp at h
        | cons k is =>
          have hn : is=[] := by simp at h; exact h
          subst is
          simp only [triMon,linMon,triCore_diag,product,Fin.mul_one,Fin.add_zero]; grind

theorem cubic_diag (p : Poly) (hp : ∀ m ∈ p, m.2.length=1 ∨ m.2.length=3) (x : V) :
    eval p x=tri p x x x+lin p x := by
  induction p with
  | nil => rfl
  | cons m p ih =>
    have hm := cubic_mon_diag m (hp m (by simp)) x
    have ht := ih (fun a ha => hp a (by simp [ha]))
    rcases m with ⟨a,is⟩
    simp only [eval,tri,lin]
    simp only at hm
    rw [hm,ht]; grind

theorem coeff_centered_trilinear (as : List V) (h : as.length=13) :
    ∃ p : Poly, ∀ x, coeff as (addV (halfV (sumV as)) x)=tri p x x x+lin p x := by
  obtain ⟨p,hp,he⟩ := centered_odd_cubic as h
  exact ⟨p,fun x => (he x).symm.trans (cubic_diag p hp x)⟩

#print axioms centered_odd_cubic
#print axioms centered_even_quartic
#print axioms tri_swap12
#print axioms tri_swap23
#print axioms tri_add1
#print axioms tri_add2
#print axioms tri_add3
#print axioms tri_mul1
#print axioms tri_mul2
#print axioms tri_mul3
#print axioms lin_add
#print axioms lin_mul
#print axioms cubic_diag
#print axioms coeff_centered_trilinear
end DavenportCentered117
