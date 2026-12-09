import Std

/-! Exact finite-field counterexample to Bahturin--Olshanskii P6.
The carrier of each algebra is a finite coordinate vector over Fin 5.
No external algebra library, axioms, sorry, or native_decide. -/
namespace CriticalAgent47

abbrev F := Fin 5
abbrev V (n : Nat) := Fin n → F

@[simp] theorem fa0 (a : F) : a + 0 = a := by revert a; decide
@[simp] theorem f0a (a : F) : 0 + a = a := by revert a; decide
theorem faC (a b : F) : a + b = b + a := by revert a b; decide
theorem faA (a b c : F) : (a+b)+c = a+(b+c) := by revert a b c; decide
@[simp] theorem faN (a : F) : a + -a = 0 := by revert a; decide
@[simp] theorem f0m (a : F) : 0 * a = 0 := by revert a; decide
@[simp] theorem fm0 (a : F) : a * 0 = 0 := by revert a; decide
@[simp] theorem f1m (a : F) : 1 * a = a := by revert a; decide
@[simp] theorem fm1 (a : F) : a * 1 = a := by revert a; decide
theorem fmC (a b : F) : a*b = b*a := by revert a b; decide
theorem fmA (a b c : F) : (a*b)*c = a*(b*c) := by revert a b c; decide
theorem fmD (a b c : F) : a*(b+c)=a*b+a*c := by revert a b c; decide
theorem fDm (a b c : F) : (a+b)*c=a*c+b*c := by revert a b c; decide
theorem faInter (a b c d : F) : (a+b)+(c+d)=(a+c)+(b+d) := by revert a b c d; decide
theorem fInv (a : F) (h : a ≠ 0) : ∃ b : F, b*a=1 := by revert a; decide

def sum {α : Type} (xs : List α) (f : α → F) : F :=
  match xs with | [] => 0 | x::ys => f x + sum ys f

def S (n : Nat) (f : Fin n → F) : F := sum (List.finRange n) f

theorem sum_congr {α : Type} (xs : List α) (f g : α → F) (h : ∀ i ∈ xs, f i = g i) :
    sum xs f = sum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sum]
    rw [h x (by simp), ih (fun i hi => h i (by simp [hi]))]

theorem S_congr (n : Nat) (f g : Fin n → F) (h : ∀ i, f i = g i) : S n f = S n g :=
  sum_congr _ _ _ (fun i _ => h i)

@[simp] theorem sum_zero {α : Type} (xs : List α) : sum xs (fun _ => 0) = 0 := by
  induction xs <;> simp [sum, *]

@[simp] theorem S_zero (n : Nat) : S n (fun _ => 0) = 0 := sum_zero _

theorem sum_add {α : Type} (xs : List α) (f g : α → F) :
    sum xs (fun i => f i + g i) = sum xs f + sum xs g := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih => simp only [sum, ih]; exact faInter _ _ _ _

theorem S_add (n : Nat) (f g : Fin n → F) : S n (fun i => f i + g i)=S n f+S n g := sum_add _ _ _

theorem sum_mulL {α : Type} (xs : List α) (a : F) (f : α → F) :
    sum xs (fun i => a * f i) = a * sum xs f := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih => simp only [sum, ih, fmD]

theorem sum_mulR {α : Type} (xs : List α) (a : F) (f : α → F) :
    sum xs (fun i => f i * a) = sum xs f * a := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih => simp only [sum, ih, fDm]

theorem S_mulL (n : Nat) (a : F) (f : Fin n → F) : S n (fun i => a*f i)=a*S n f := sum_mulL _ _ _
theorem S_mulR (n : Nat) (a : F) (f : Fin n → F) : S n (fun i => f i*a)=S n f*a := sum_mulR _ _ _

theorem sum_single {α : Type} [DecidableEq α] (xs : List α) (i : α) (f : α → F)
    (hn : xs.Nodup) : sum xs (fun j => if j=i then f j else 0) = if i ∈ xs then f i else 0 := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    have hx := List.nodup_cons.mp hn
    rw [sum, ih hx.2]
    by_cases h : x=i
    · subst x; simp [hx.1]
    · have h' : i≠x := Ne.symm h
      simp [h,h',List.mem_cons]

theorem S_single (n : Nat) (i : Fin n) (f : Fin n → F) :
    S n (fun j => if j=i then f j else 0) = f i := by
  unfold S
  rw [sum_single _ _ _ (List.nodup_finRange n)]
  simp [List.mem_finRange]

theorem sum_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → F) :
    sum xs (fun i => sum ys (fun j => f i j)) = sum ys (fun j => sum xs (fun i => f i j)) := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    simp only [sum, ih]
    rw [sum_add]

theorem S_swap (n m : Nat) (f : Fin n → Fin m → F) :
    S n (fun i => S m (fun j => f i j))=S m (fun j => S n (fun i => f i j)) := sum_swap _ _ _

def vz {n : Nat} : V n := fun _ => 0
def va {n : Nat} (u v : V n) : V n := fun i => u i + v i
def vs {n : Nat} (c : F) (u : V n) : V n := fun i => c*u i
def vn {n : Nat} (u : V n) : V n := vs (-1) u
def basis {n : Nat} (i : Fin n) : V n := fun j => if j=i then 1 else 0
def sumV {α : Type} {n : Nat} (xs : List α) (f : α → V n) : V n := fun k => sum xs (fun i => f i k)
def SV (n : Nat) {m : Nat} (f : Fin n → V m) : V m := sumV (List.finRange n) f

@[simp] theorem sumV_nil {α : Type} {n : Nat} (f : α → V n) : sumV [] f = vz := rfl
theorem sumV_cons {α : Type} {n : Nat} (i : α) (xs : List α) (f : α → V n) :
    sumV (i::xs) f = va (f i) (sumV xs f) := rfl

theorem basis_decomp {n : Nat} (u : V n) : SV n (fun i => vs (u i) (basis i))=u := by
  funext k
  change S n (fun i => u i * (if k=i then 1 else 0))=u k
  rw [← S_single n k u]
  apply S_congr
  intro i
  by_cases h : i=k
  · subst i; simp
  · simp [h, Ne.symm h]

structure Linear {n m : Nat} (f : V n → V m) : Prop where
  zero : f vz=vz
  add : ∀ u v, f (va u v)=va (f u) (f v)
  scale : ∀ c u, f (vs c u)=vs c (f u)

theorem Linear.sumV {n m : Nat} {f : V n → V m} (h : Linear f) {α : Type} (xs : List α) (g : α → V n) :
    f (sumV xs g)=sumV xs (fun i => f (g i)) := by
  induction xs with
  | nil => exact h.zero
  | cons i xs ih => rw [sumV_cons, h.add, ih, sumV_cons]

theorem Linear.expand {n m : Nat} {f : V n → V m} (h : Linear f) (u : V n) :
    f u = SV n (fun i => vs (u i) (f (basis i))) := by
  calc
    f u = f (SV n (fun i => vs (u i) (basis i))) := congrArg f (basis_decomp u).symm
    _ = SV n (fun i => vs (u i) (f (basis i))) := by
      unfold SV
      rw [h.sumV]
      funext k
      apply sum_congr; intro i hi
      exact congrFun (h.scale (u i) (basis i)) k

def lin {n m : Nat} (M : Fin n → Fin m → F) (u : V n) : V m := fun k => S n (fun i => u i*M i k)

theorem lin_linear {n m : Nat} (M : Fin n → Fin m → F) : Linear (lin M) where
  zero := by funext k; simp [lin,vz]
  add u v := by funext k; simp only [lin,va,fDm]; exact S_add _ _ _
  scale c u := by funext k; simp only [lin,vs,fmA]; exact S_mulL _ _ _

theorem lin_basis {n m : Nat} (M : Fin n → Fin m → F) (i : Fin n) : lin M (basis i)=M i := by
  funext k
  unfold lin basis
  rw [← S_single n i (fun j => M j k)]
  apply S_congr; intro j
  by_cases h : j=i <;> simp [h]

structure Bilinear {n m l : Nat} (f : V n → V m → V l) : Prop where
  left : ∀ v, Linear (fun u => f u v)
  right : ∀ u, Linear (f u)

def bil {n m l : Nat} (T : Fin n → Fin m → Fin l → F) (u : V n) (v : V m) : V l :=
  fun k => S n (fun i => S m (fun j => (u i*v j)*T i j k))

theorem bil_bilinear {n m l : Nat} (T : Fin n → Fin m → Fin l → F) : Bilinear (bil T) where
  left v := {
    zero := by funext k; simp [bil,vz]
    add := by intro u w; funext k; simp only [bil,va,fDm,S_add]
    scale := by intro c u; funext k; simp only [bil,vs,fmA,S_mulL] }
  right u := {
    zero := by funext k; simp [bil,vz]
    add := by intro v w; funext k; simp only [bil,va,fmD,fDm,S_add]
    scale := by
      intro c v; funext k; simp only [bil,vs]
      rw [← S_mulL]
      apply S_congr; intro i
      rw [← S_mulL]
      apply S_congr; intro j
      rw [← fmA (u i) c (v j), fmC (u i) c, fmA c (u i) (v j), fmA] }

theorem bil_basis {n m l : Nat} (T : Fin n → Fin m → Fin l → F) (i : Fin n) (j : Fin m) :
    bil T (basis i) (basis j)=T i j := by
  funext k
  change S n (fun a => S m (fun b => ((if a=i then 1 else 0)*(if b=j then 1 else 0))*T a b k))=T i j k
  rw [← S_single n i (fun a => T a j k)]
  apply S_congr; intro a
  by_cases h : a=i
  · subst a; simp only [if_pos rfl, f1m]
    rw [← S_single m j (fun b => T i b k)]
    apply S_congr; intro b
    by_cases hb : b=j <;> simp [hb]
  · simp [h]


theorem Linear.ext {n m : Nat} {f g : V n → V m} (hf : Linear f) (hg : Linear g)
    (h : ∀ i, f (basis i) = g (basis i)) (u : V n) : f u = g u := by
  rw [hf.expand u, hg.expand u]
  funext k
  apply S_congr; intro i
  exact congrArg (fun z : V m => u i * z k) (h i)

theorem Linear.comp {n m l : Nat} {f : V n → V m} {g : V m → V l}
    (hf : Linear f) (hg : Linear g) : Linear (fun u => g (f u)) where
  zero := by rw [hf.zero,hg.zero]
  add u v := by rw [hf.add,hg.add]
  scale c u := by rw [hf.scale,hg.scale]

theorem Bilinear.ext {n m l : Nat} {f g : V n → V m → V l} (hf : Bilinear f) (hg : Bilinear g)
    (h : ∀ i j, f (basis i) (basis j) = g (basis i) (basis j)) (u : V n) (v : V m) : f u v = g u v := by
  apply Linear.ext (hf.left v) (hg.left v) _ u
  intro i
  exact Linear.ext (hf.right (basis i)) (hg.right (basis i)) (h i) v

abbrev Tensor (n : Nat) := Fin n → Fin n → V n
abbrev mult {n : Nat} (T : Tensor n) : V n → V n → V n := bil T

theorem mul_left {n : Nat} (T : Tensor n) (v : V n) : Linear (fun u => mult T u v) := (bil_bilinear T).left v
theorem mul_right {n : Nat} (T : Tensor n) (u : V n) : Linear (mult T u) := (bil_bilinear T).right u

structure Hom {n m : Nat} (A : Tensor n) (B : Tensor m) where
  map : V n → V m
  linear : Linear map
  mul : ∀ u v, map (mult A u v) = mult B (map u) (map v)

def homOfBasis {n m : Nat} (A : Tensor n) (B : Tensor m) (M : Fin n → V m)
    (h : ∀ i j, lin M (A i j) = mult B (M i) (M j)) : Hom A B where
  map := lin M
  linear := lin_linear M
  mul u v := by
    apply Bilinear.ext (f:=fun a b => lin M (mult A a b)) (g:=fun a b => mult B (lin M a) (lin M b))
    · exact ⟨fun b => (mul_left A b).comp (lin_linear M), fun a => (mul_right A a).comp (lin_linear M)⟩
    · exact ⟨fun b => (lin_linear M).comp (mul_left B (lin M b)), fun a => (lin_linear M).comp (mul_right B (lin M a))⟩
    · intro i j
      change lin M (bil A (basis i) (basis j)) = bil B (lin M (basis i)) (lin M (basis j))
      rw [bil_basis,lin_basis,lin_basis]
      exact h i j

inductive Term (k : Nat) where
  | var : Fin k → Term k
  | zero : Term k
  | add : Term k → Term k → Term k
  | scale : F → Term k → Term k
  | mul : Term k → Term k → Term k
  deriving Repr

def eval {n k : Nat} (A : Tensor n) (v : Fin k → V n) : Term k → V n
  | .var i => v i
  | .zero => vz
  | .add t s => va (eval A v t) (eval A v s)
  | .scale c t => vs c (eval A v t)
  | .mul t s => mult A (eval A v t) (eval A v s)

def Satisfies {n k : Nat} (A : Tensor n) (t : Term k) : Prop := ∀ v, eval A v t=vz

def SameTheory {n m : Nat} (A : Tensor n) (B : Tensor m) : Prop :=
  ∀ k (t : Term k), Satisfies A t ↔ Satisfies B t

theorem Hom.map_eval {n m k : Nat} {A : Tensor n} {B : Tensor m} (h : Hom A B)
    (v : Fin k → V n) (t : Term k) : h.map (eval A v t)=eval B (fun i => h.map (v i)) t := by
  induction t with
  | var i => rfl
  | zero => exact h.linear.zero
  | add t s ht hs => simp only [eval,h.linear.add,ht,hs]
  | scale c t ht => simp only [eval,h.linear.scale,ht]
  | mul t s ht hs => simp only [eval,h.mul,ht,hs]

theorem identity_of_surjection {n m k : Nat} {A : Tensor n} {B : Tensor m}
    (h : Hom A B) (hs : Function.Surjective h.map) (t : Term k) (ht : Satisfies A t) : Satisfies B t := by
  classical
  intro v
  let w : Fin k → V n := fun i => Classical.choose (hs (v i))
  have hw : (fun i => h.map (w i))=v := funext (fun i => Classical.choose_spec (hs (v i)))
  rw [← hw, ← h.map_eval, ht w, h.linear.zero]

theorem identity_of_separation {n m k : Nat} {A : Tensor n} {B : Tensor m}
    {r : Nat} (h : Fin r → Hom A B)
    (sep : ∀ u : V n, (∀ i, (h i).map u=vz) → u=vz)
    (t : Term k) (ht : Satisfies B t) : Satisfies A t := by
  intro v
  apply sep
  intro i
  rw [(h i).map_eval]
  exact ht _

structure Space (n : Nat) where
  mem : V n → Prop
  zero : mem vz
  add : ∀ u v, mem u → mem v → mem (va u v)
  scale : ∀ c u, mem u → mem (vs c u)

theorem Space.sumV {n : Nat} (W : Space n) {α : Type} (xs : List α) (f : α → V n)
    (h : ∀ i ∈ xs, W.mem (f i)) : W.mem (sumV xs f) := by
  induction xs with
  | nil => exact W.zero
  | cons i xs ih => exact W.add _ _ (h i (by simp)) (ih (fun j hj => h j (by simp [hj])))

theorem Space.all_of_basis {n : Nat} (W : Space n) (h : ∀ i : Fin n, W.mem (basis i)) (u : V n) : W.mem u := by
  rw [← basis_decomp u]
  exact W.sumV _ _ (fun i _ => W.scale _ _ (h i))

structure Subalg {n : Nat} (A : Tensor n) extends Space n where
  mul : ∀ u v, mem u → mem v → mem (mult A u v)

structure SectIdeal {n : Nat} (A : Tensor n) (B : Subalg A) extends Space n where
  subset : ∀ u, mem u → B.mem u
  left : ∀ u v, B.mem u → mem v → mem (mult A u v)
  right : ∀ u v, mem u → B.mem v → mem (mult A u v)

def ProperSection {n : Nat} {A : Tensor n} (B : Subalg A) (I : SectIdeal A B) : Prop :=
  (∃ u, ¬B.mem u) ∨ (∃ u, I.mem u ∧ u≠vz)

def SectionSatisfies {n k : Nat} {A : Tensor n} (B : Subalg A) (I : SectIdeal A B) (t : Term k) : Prop :=
  ∀ v, (∀ i, B.mem (v i)) → I.mem (eval A v t)

/-- A separating identity vanishes on all proper sections and fails in A.
This is the equational characterization of criticality. -/
def Critical {n : Nat} (A : Tensor n) : Prop :=
  ∃ k, ∃ t : Term k, ¬Satisfies A t ∧ ∀ (B : Subalg A) (I : SectIdeal A B),
    ProperSection B I → SectionSatisfies B I t

/-- A finite monomial table. The pair of nonnegative exponents is the
actual basis monomial; the sum is retained exactly when in the box. -/
structure BoxTable (n : Nat) where
  exp : Fin n → Nat × Nat
  prod : Fin n → Fin n → Option (Fin n)

def BoxTable.tensor {n : Nat} (T : BoxTable n) : Tensor n := fun i j =>
  match T.prod i j with | none => vz | some k => basis k

def BoxTable.degree {n : Nat} (T : BoxTable n) (i : Fin n) : Nat := (T.exp i).1+(T.exp i).2

def tableFromExps {n : Nat} (e : Fin n → Nat × Nat) : BoxTable n where
  exp := e
  prod i j := (List.finRange n).find? (fun k => e k == ((e i).1+(e j).1,(e i).2+(e j).2))

def expsSmall (i : Fin 9) : Nat × Nat :=
  #[(1,0),(0,1),(2,0),(1,1),(3,0),(2,1),(4,0),(3,1),(4,1)][i.val]!
def expsLarge (i : Fin 11) : Nat × Nat :=
  #[(1,0),(0,1),(2,0),(1,1),(0,2),(3,0),(2,1),(1,2),(3,1),(2,2),(3,2)][i.val]!
def expsUniversal (i : Fin 18) : Nat × Nat :=
  #[(1,0),(0,1),(2,0),(1,1),(0,2),(3,0),(2,1),(1,2),(0,3),(4,0),(3,1),(2,2),(1,3),(0,4),(4,1),(3,2),(2,3),(1,4)][i.val]!
def smallTable := tableFromExps expsSmall
def largeTable := tableFromExps expsLarge
def universalTable := tableFromExps expsUniversal
def D := smallTable.tensor
def C := largeTable.tensor
def U := universalTable.tensor



def smallMatrices (r : Fin 4) (i : Fin 18) (j : Fin 9) : F :=
  Fin.ofNat 5 (#[#[1,5,25,125,0,625,3125,0,0,15625,78125,0,0,0,390625,0,0,0],#[1,6,25,150,275,625,3750,6875,10000,15625,93750,171875,250000,328125,390625,781250,1171875,1562500],#[1,7,25,175,600,625,4375,15000,8125,15625,109375,375000,203125,171875,390625,1562500,781250,781250],#[1,8,25,200,225,625,5000,5625,7500,15625,125000,140625,187500,250000,390625,390625,781250,1171875]][r.val]![i.val]! / 5^j.val)
def smallObs (k : Fin 18) : Fin 4 × Fin 9 :=
  #[(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(1,2),(1,4),(1,5),(1,6),(1,7),(1,8),(2,6),(2,8),(3,8)][k.val]!
def smallReconstruct (k i : Fin 18) : F := Fin.ofNat 5 (#[1,5,2525,2625,940625,640625,587890625,2939453125,1135253906250,625,1406250,703125,1660156250,5761718750,1647949218750,5566406250,2990722656250,3692626953125][k.val]! / 5^i.val)
def smallObservation (i k : Fin 18) : F := smallMatrices (smallObs k).1 i (smallObs k).2
def smallPairs (k : Fin 9) : List (Fin 9 × Fin 9) :=
  #[[],[],[(0,0)],[(0,1),(1,0)],[(0,2),(2,0)],[(0,3),(1,2),(2,1),(3,0)],[(0,4),(2,2),(4,0)],[(0,5),(1,4),(2,3),(3,2),(4,1),(5,0)],[(0,7),(1,6),(2,5),(3,4),(4,3),(5,2),(6,1),(7,0)]][k.val]!
def largeMatrices (r : Fin 4) (i : Fin 18) (j : Fin 11) : F :=
  Fin.ofNat 5 (#[#[1,5,25,125,625,3125,15625,78125,0,0,390625,1953125,0,0,0,9765625,0,0],#[1,6,25,150,900,3125,18750,112500,284375,0,390625,2734375,7031250,3515625,0,9765625,29296875,9765625],#[6,5,900,750,625,284375,171875,78125,0,3515625,6250000,1953125,0,0,39062500,9765625,0,0],#[1,7,25,175,1225,3125,21875,153125,118750,0,390625,3515625,2734375,8593750,0,9765625,9765625,39062500]][r.val]![i.val]! / 5^j.val)
def largeObs (k : Fin 18) : Fin 4 × Fin 11 :=
  #[(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(1,5),(1,8),(1,9),(1,10),(2,8),(2,10),(3,10)][k.val]!
def largeReconstruct (k i : Fin 18) : F := Fin.ofNat 5 (#[1,5,25,125,625,1565625,1578125,1640625,4650390625,4199218750,2630615234375,390625,2685546875,3906250000,3662109375000,7812500,24414062500,2899169921875][k.val]! / 5^i.val)
def largeObservation (i k : Fin 18) : F := largeMatrices (largeObs k).1 i (largeObs k).2
def largePairs (k : Fin 11) : List (Fin 11 × Fin 11) :=
  #[[],[],[(0,0)],[(0,1),(1,0)],[(1,1)],[(0,2),(2,0)],[(0,3),(1,2),(2,1),(3,0)],[(0,4),(1,3),(3,1),(4,0)],[(0,6),(1,5),(2,3),(3,2),(5,1),(6,0)],[(0,7),(1,6),(2,4),(3,3),(4,2),(6,1),(7,0)],[(0,9),(1,8),(2,7),(3,6),(4,5),(5,4),(6,3),(7,2),(8,1),(9,0)]][k.val]!

def fastMul {n : Nat} (P : Fin n → List (Fin n × Fin n)) (u v : V n) : V n :=
  fun k => sum (P k) (fun ij => u ij.1 * v ij.2)

theorem fast_bilinear {n : Nat} (P : Fin n → List (Fin n × Fin n)) : Bilinear (fastMul P) where
  left v := {
    zero := by funext k; simp [fastMul,vz]
    add := by intro u w; funext k; simp only [fastMul,va,fDm,sum_add]
    scale := by intro c u; funext k; simp only [fastMul,vs,fmA,sum_mulL] }
  right u := {
    zero := by funext k; simp [fastMul,vz]
    add := by intro v w; funext k; simp only [fastMul,va,fmD,sum_add]
    scale := by
      intro c v; funext k; simp only [fastMul,vs]
      rw [← sum_mulL]
      apply sum_congr; intro ij _
      rw [← fmA, fmC (u ij.1) c, fmA] }

theorem fast_eq {n : Nat} (T : Tensor n) (P : Fin n → List (Fin n × Fin n))
    (h : ∀ i j k, fastMul P (basis i) (basis j) k=T i j k) (u v : V n) :
    fastMul P u v = mult T u v := by
  apply Bilinear.ext (fast_bilinear P) (bil_bilinear T) _ u v
  intro i j
  change fastMul P (basis i) (basis j) = bil T (basis i) (basis j)
  rw [bil_basis]
  exact funext (h i j)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_fast_check : ∀ (i j k : Fin 9), fastMul smallPairs (basis i) (basis j) k = D i j k := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem large_fast_check : ∀ (i j k : Fin 11), fastMul largePairs (basis i) (basis j) k = C i j k := by decide

def basisImageProd {n m : Nat} (T : BoxTable n) (M : Fin n → V m) (i j : Fin n) : V m :=
  match T.prod i j with | none => vz | some k => M k

theorem lin_box_prod {n m : Nat} (T : BoxTable n) (M : Fin n → V m) (i j : Fin n) :
    lin M (T.tensor i j) = basisImageProd T M i j := by
  cases h : T.prod i j with
  | none => simp [BoxTable.tensor,basisImageProd,h,(lin_linear M).zero]
  | some k => simp [BoxTable.tensor,basisImageProd,h,lin_basis]

end CriticalAgent47

namespace CriticalAgent47

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_basis_mul_check : ∀ (r : Fin 4) (i j : Fin 18) (k : Fin 9),
    basisImageProd universalTable (smallMatrices r) i j k =
      fastMul smallPairs (smallMatrices r i) (smallMatrices r j) k := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem large_basis_mul_check : ∀ (r : Fin 4) (i j : Fin 18) (k : Fin 11),
    basisImageProd universalTable (largeMatrices r) i j k =
      fastMul largePairs (largeMatrices r i) (largeMatrices r j) k := by decide

def smallHom (r : Fin 4) : Hom U D := homOfBasis U D (smallMatrices r) (by
  intro i j
  change lin (smallMatrices r) (universalTable.tensor i j) = mult D (smallMatrices r i) (smallMatrices r j)
  rw [lin_box_prod, ← fast_eq D smallPairs small_fast_check]
  exact funext (small_basis_mul_check r i j))
def largeHom (r : Fin 4) : Hom U C := homOfBasis U C (largeMatrices r) (by
  intro i j
  change lin (largeMatrices r) (universalTable.tensor i j) = mult C (largeMatrices r i) (largeMatrices r j)
  rw [lin_box_prod, ← fast_eq C largePairs large_fast_check]
  exact funext (large_basis_mul_check r i j))

theorem lin_surj_of_basis {n m : Nat} (M : Fin n → V m) (pre : Fin m → Fin n)
    (h : ∀ i, M (pre i)=basis i) : Function.Surjective (lin M) := by
  intro v
  refine ⟨SV m (fun i => vs (v i) (basis (pre i))), ?_⟩
  unfold SV
  rw [(lin_linear M).sumV]
  calc
    sumV (List.finRange m) (fun i => lin M (vs (v i) (basis (pre i)))) =
        sumV (List.finRange m) (fun i => vs (v i) (basis i)) := by
      funext k
      apply sum_congr; intro i _
      change lin M (vs (v i) (basis (pre i))) k = vs (v i) (basis i) k
      rw [(lin_linear M).scale, lin_basis, h]
    _ = v := basis_decomp v

def smallLift (i : Fin 9) : Fin 18 := #[0,1,2,3,5,6,9,10,14][i.val]!
def largeLift (i : Fin 11) : Fin 18 := #[0,1,2,3,4,5,6,7,10,11,15][i.val]!
theorem small_lift_check : ∀ (i k : Fin 9), smallMatrices 0 (smallLift i) k=basis i k := by decide
theorem large_lift_check : ∀ (i k : Fin 11), largeMatrices 0 (largeLift i) k=basis i k := by decide
theorem small_surj : Function.Surjective (smallHom 0).map := lin_surj_of_basis _ smallLift (fun i => funext (small_lift_check i))
theorem large_surj : Function.Surjective (largeHom 0).map := lin_surj_of_basis _ largeLift (fun i => funext (large_lift_check i))

theorem lin_left_inverse {n m : Nat} (O : Fin n → V m) (R : Fin m → V n)
    (h : ∀ i, lin R (O i)=basis i) (u : V n) : lin R (lin O u)=u := by
  have hid : Linear (fun v : V n => v) := ⟨rfl,fun _ _=>rfl,fun _ _=>rfl⟩
  apply Linear.ext ((lin_linear O).comp (lin_linear R)) hid _ u
  intro i
  rw [lin_basis]
  exact h i

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_reconstruction_check : ∀ (i k : Fin 18), lin smallReconstruct (smallObservation i) k=basis i k := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem large_reconstruction_check : ∀ (i k : Fin 18), lin largeReconstruct (largeObservation i) k=basis i k := by decide

theorem small_separates (u : V 18) (h : ∀ r, (smallHom r).map u=vz) : u=vz := by
  have hz : lin smallObservation u=vz := by
    funext k
    change lin (smallMatrices (smallObs k).1) u (smallObs k).2 = 0
    exact congrFun (h (smallObs k).1) (smallObs k).2
  rw [← lin_left_inverse smallObservation smallReconstruct (fun i => funext (small_reconstruction_check i)) u,
    hz, (lin_linear smallReconstruct).zero]

theorem large_separates (u : V 18) (h : ∀ r, (largeHom r).map u=vz) : u=vz := by
  have hz : lin largeObservation u=vz := by
    funext k
    change lin (largeMatrices (largeObs k).1) u (largeObs k).2 = 0
    exact congrFun (h (largeObs k).1) (largeObs k).2
  rw [← lin_left_inverse largeObservation largeReconstruct (fun i => funext (large_reconstruction_check i)) u,
    hz, (lin_linear largeReconstruct).zero]

/-- Genuine equality of all term identities, not merely sampled terms. -/
theorem same_equational_theory : SameTheory D C := by
  intro k t
  constructor
  · intro h
    exact identity_of_surjection (largeHom 0) large_surj t (identity_of_separation smallHom small_separates t h)
  · intro h
    exact identity_of_surjection (smallHom 0) small_surj t (identity_of_separation largeHom large_separates t h)

#print axioms same_equational_theory
end CriticalAgent47

namespace CriticalAgent47

structure BoxCert {n : Nat} (T : BoxTable n) where
  x : Fin n
  y : Fin n
  top : Fin n
  xy : x ≠ y
  bounds : ∀ i, 1 ≤ T.degree i ∧ T.degree i ≤ 5
  one : ∀ i, T.degree i = 1 ↔ i=x ∨ i=y
  five : ∀ i, T.degree i = 5 ↔ i=top
  prodDeg : ∀ i j k, T.prod i j = some k → T.degree k=T.degree i+T.degree j
  decomp : ∀ k, 1<T.degree k → ∃ i j, T.prod i j=some k
  complement : ∀ i, i≠top → ∃ j, ∀ k, T.degree i≤T.degree k →
    T.prod k j = if k=i then some top else none

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
def smallCert : BoxCert smallTable where
  x := 0
  y := 1
  top := 8
  xy := by decide
  bounds := by decide
  one := by decide
  five := by decide
  prodDeg := by decide
  decomp := by decide
  complement := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
def largeCert : BoxCert largeTable where
  x := 0
  y := 1
  top := 10
  xy := by decide
  bounds := by decide
  one := by decide
  five := by decide
  prodDeg := by decide
  decomp := by decide
  complement := by decide

def Filter {n : Nat} (T : BoxTable n) (d : Nat) (u : V n) : Prop :=
  ∀ i, T.degree i < d → u i=0

def Agree {n : Nat} (T : BoxTable n) (d : Nat) (u v : V n) : Prop :=
  ∀ i, T.degree i < d → u i=v i

theorem filter_one {n : Nat} {T : BoxTable n} (c : BoxCert T) (u : V n) : Filter T 1 u := by
  intro i hi; have h := (c.bounds i).1; omega

theorem filter_basis {n : Nat} (T : BoxTable n) (i : Fin n) : Filter T (T.degree i) (basis i) := by
  intro j hj; have h : j≠i := by intro e; subst j; omega
  simp [basis,h]

theorem tensor_zero {n : Nat} {T : BoxTable n} (c : BoxCert T) (i j k : Fin n)
    (h : T.degree i+T.degree j≠T.degree k) : T.tensor i j k=0 := by
  cases hp : T.prod i j with
  | none => simp [BoxTable.tensor,hp,vz]
  | some l =>
    have he : k≠l := by intro eq; subst k; exact h (c.prodDeg i j l hp).symm
    simp [BoxTable.tensor,hp,basis,he]

theorem filter_mul {n : Nat} {T : BoxTable n} (c : BoxCert T) {p q : Nat} {u v : V n}
    (hu : Filter T p u) (hv : Filter T q v) : Filter T (p+q) (mult T.tensor u v) := by
  intro k hk
  change S n (fun i => S n (fun j => (u i*v j)*T.tensor i j k))=0
  rw [← S_zero n]
  apply S_congr; intro i
  rw [← S_zero n]
  apply S_congr; intro j
  by_cases hi : T.degree i<p
  · simp [hu i hi]
  · by_cases hj : T.degree j<q
    · simp [hv j hj]
    · have h : T.degree i+T.degree j≠T.degree k := by omega
      simp [tensor_zero c i j k h]

structure Approx {n : Nat} (T : BoxTable n) (d : Nat) (u v : V n) : Prop where
  left : Filter T d u
  right : Filter T d v
  agree : Agree T (d+1) u v

theorem Approx.mul {n : Nat} {T : BoxTable n} (c : BoxCert T) {p q : Nat} {u u' v v' : V n}
    (hu : Approx T p u u') (hv : Approx T q v v') :
    Approx T (p+q) (mult T.tensor u v) (mult T.tensor u' v') where
  left := filter_mul c hu.left hv.left
  right := filter_mul c hu.right hv.right
  agree := by
    intro k hk
    change S n (fun i => S n (fun j => (u i*v j)*T.tensor i j k)) =
      S n (fun i => S n (fun j => (u' i*v' j)*T.tensor i j k))
    apply S_congr; intro i; apply S_congr; intro j
    by_cases hi : T.degree i<p
    · simp [hu.left i hi,hu.right i hi]
    · by_cases hj : T.degree j<q
      · simp [hv.left j hj,hv.right j hj]
      · by_cases h : T.degree i+T.degree j=T.degree k
        · have hi' : T.degree i<p+1 := by omega
          have hj' : T.degree j<q+1 := by omega
          rw [hu.agree i hi',hv.agree j hj']
        · simp [tensor_zero c i j k h]

theorem approx_basis {n : Nat} {T : BoxTable n} (i : Fin n) (u : V n)
    (h : Agree T (T.degree i+1) u (basis i)) : Approx T (T.degree i) u (basis i) := by
  refine ⟨?_,filter_basis T i,h⟩
  intro j hj; rw [h j (by omega)]; exact filter_basis T i j hj

theorem basis_mul {n : Nat} {T : BoxTable n} {i j k : Fin n} (h : T.prod i j=some k) :
    mult T.tensor (basis i) (basis j)=basis k := by
  change bil T.tensor (basis i) (basis j)=basis k
  rw [bil_basis]; simp [BoxTable.tensor,h]

theorem lift_all {n : Nat} {T : BoxTable n} (c : BoxCert T) (B : Subalg T.tensor)
    (hx : ∃ u, B.mem u ∧ Agree T 2 u (basis c.x))
    (hy : ∃ u, B.mem u ∧ Agree T 2 u (basis c.y)) :
    ∀ i, ∃ u, B.mem u ∧ Approx T (T.degree i) u (basis i) := by
  have h : ∀ d : Nat, ∀ i, T.degree i=d → ∃ u, B.mem u ∧ Approx T d u (basis i) := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro i hd
      by_cases h1 : d=1
      · have ho := (c.one i).mp (hd.trans h1)
        rcases ho with hix|hiy
        · subst i; obtain ⟨u,hu,ha⟩ := hx
          exact ⟨u,hu,h1 ▸ ⟨filter_one c u,filter_one c _,ha⟩⟩
        · subst i; obtain ⟨u,hu,ha⟩ := hy
          exact ⟨u,hu,h1 ▸ ⟨filter_one c u,filter_one c _,ha⟩⟩
      · have hb := (c.bounds i).1
        have h2 : 1<T.degree i := by omega
        obtain ⟨j,k,hjk⟩ := c.decomp i h2
        have hjkd := c.prodDeg j k i hjk
        have hj := (c.bounds j).1
        have hk := (c.bounds k).1
        obtain ⟨u,hu,ha⟩ := ih (T.degree j) (by omega) j rfl
        obtain ⟨v,hv,hb'⟩ := ih (T.degree k) (by omega) k rfl
        refine ⟨mult T.tensor u v,B.mul _ _ hu hv,?_⟩
        have hmul := ha.mul c hb'
        rw [basis_mul hjk, ← hjkd, hd] at hmul
        exact hmul
  intro i; exact h _ i rfl

def diff {n : Nat} (u v : V n) : V n := va u (vs (-1) v)
theorem fsub_self (a : F) : a+(-1)*a=0 := by revert a; decide
theorem fsub_sub (a b : F) : a+(-1)*(a+(-1)*b)=b := by revert a b; decide

theorem diff_diff {n : Nat} (u v : V n) : diff u (diff u v)=v := by
  funext k; exact fsub_sub _ _

theorem Space.diff_mem {n : Nat} (B : Space n) (u v : V n) (hu : B.mem u) (hv : B.mem v) : B.mem (diff u v) :=
  B.add _ _ hu (B.scale _ _ hv)

theorem lift_implies_all {n : Nat} {T : BoxTable n} (c : BoxCert T) (B : Subalg T.tensor)
    (hl : ∀ i, ∃ u, B.mem u ∧ Approx T (T.degree i) u (basis i)) : ∀ u, B.mem u := by
  have hb : ∀ d : Nat, ∀ i, 5-T.degree i=d → B.mem (basis i) := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro i hd
      obtain ⟨u,hu,ha⟩ := hl i
      let e := diff u (basis i)
      have he : B.mem e := by
        rw [← basis_decomp e]
        apply B.toSpace.sumV; intro j _
        by_cases hj : T.degree j≤T.degree i
        · have hz : e j=0 := by
            change u j + (-1)*basis i j=0
            rw [ha.agree j (by omega)]; exact fsub_self _
          rw [hz]
          have hz' : vs 0 (basis j)=vz := by funext k; simp [vs,vz]
          rw [hz']; exact B.zero
        · have hbi := (c.bounds i).2
          have hbj := (c.bounds j).2
          exact B.scale _ _ (ih (5-T.degree j) (by omega) j rfl)
      have hm := B.toSpace.diff_mem u e hu he
      change B.mem (diff u (diff u (basis i))) at hm
      rw [diff_diff] at hm
      exact hm
  exact B.toSpace.all_of_basis (fun i => hb _ i rfl)

theorem solve2 : ∀ a b c d : F, a*d≠b*c →
    (∃ s t : F, s*a+t*c=1 ∧ s*b+t*d=0) ∧
    (∃ s t : F, s*a+t*c=0 ∧ s*b+t*d=1) := by decide

theorem det_nonzero_all {n : Nat} {T : BoxTable n} (c : BoxCert T) (B : Subalg T.tensor)
    (u v : V n) (hu : B.mem u) (hv : B.mem v)
    (h : u c.x*v c.y≠u c.y*v c.x) : ∀ w, B.mem w := by
  obtain ⟨⟨s,t,hs,ht⟩,⟨s',t',hs',ht'⟩⟩ := solve2 _ _ _ _ h
  apply lift_implies_all c B (lift_all c B ?_ ?_)
  · refine ⟨va (vs s u) (vs t v), B.add _ _ (B.scale _ _ hu) (B.scale _ _ hv),?_⟩
    intro i hi
    have hb := (c.bounds i).1
    rcases (c.one i).mp (by omega) with hx|hy
    · subst i; simpa [va,vs,basis] using hs
    · subst i; simpa [va,vs,basis,Ne.symm c.xy] using ht
  · refine ⟨va (vs s' u) (vs t' v), B.add _ _ (B.scale _ _ hu) (B.scale _ _ hv),?_⟩
    intro i hi
    have hb := (c.bounds i).1
    rcases (c.one i).mp (by omega) with hx|hy
    · subst i; simpa [va,vs,basis,c.xy] using hs'
    · subst i; simpa [va,vs,basis] using ht'

end CriticalAgent47

namespace CriticalAgent47

def linearVec {n : Nat} (x y : Fin n) (a b : F) : V n := va (vs a (basis x)) (vs b (basis y))
def linearPart {n : Nat} {T : BoxTable n} (c : BoxCert T) (u : V n) : V n := linearVec c.x c.y (u c.x) (u c.y)

theorem part_approx {n : Nat} {T : BoxTable n} (c : BoxCert T) (u : V n) : Approx T 1 u (linearPart c u) := by
  refine ⟨filter_one c _,filter_one c _,?_⟩
  intro i hi
  have hb := (c.bounds i).1
  rcases (c.one i).mp (by omega) with hx|hy
  · subst i; simp [linearPart,linearVec,va,vs,basis,c.xy]
  · subst i; simp [linearPart,linearVec,va,vs,basis,Ne.symm c.xy]

def product5 {n : Nat} (A : Tensor n) (v : Fin 5 → V n) : V n :=
  mult A (mult A (mult A (mult A (v 0) (v 1)) (v 2)) (v 3)) (v 4)

def fiveTerm : Term 5 := .mul (.mul (.mul (.mul (.var 0) (.var 1)) (.var 2)) (.var 3)) (.var 4)

theorem eval_five {n : Nat} (A : Tensor n) (v : Fin 5 → V n) : eval A v fiveTerm = product5 A v := rfl

theorem product5_filter {n : Nat} {T : BoxTable n} (c : BoxCert T) (v : Fin 5 → V n) :
    Filter T 5 (product5 T.tensor v) :=
  filter_mul c (filter_mul c (filter_mul c (filter_mul c (filter_one c _) (filter_one c _)) (filter_one c _)) (filter_one c _)) (filter_one c _)

theorem product5_linearPart {n : Nat} {T : BoxTable n} (c : BoxCert T) (v : Fin 5 → V n) :
    product5 T.tensor v = product5 T.tensor (fun i => linearPart c (v i)) := by
  have h := Approx.mul c (Approx.mul c (Approx.mul c (Approx.mul c (part_approx c (v 0))
    (part_approx c (v 1))) (part_approx c (v 2))) (part_approx c (v 3))) (part_approx c (v 4))
  funext k
  have hb := (c.bounds k).2
  exact h.agree k (by omega)

theorem scales_mul {n : Nat} (A : Tensor n) (a b : F) (u v : V n) :
    mult A (vs a u) (vs b v)=vs (a*b) (mult A u v) := by
  have ha := (mul_left A (vs b v)).scale a u
  change mult A (vs a u) (vs b v)=vs a (mult A u (vs b v)) at ha
  rw [ha,(mul_right A u).scale]
  funext k; exact (fmA _ _ _).symm

theorem product5_scaled {n : Nat} (A : Tensor n) (w : V n) (s : Fin 5 → F) :
    product5 A (fun i => vs (s i) w) = vs ((((s 0*s 1)*s 2)*s 3)*s 4) (product5 A (fun _ => w)) := by
  unfold product5
  repeat rw [scales_mul]

theorem proportional : ∀ a b c d : F, (a≠0 ∨ b≠0) → a*d=b*c → ∃ t : F,c=t*a ∧ d=t*b := by decide

theorem linearVec_scale {n : Nat} (x y : Fin n) (t a b : F) :
    linearVec x y (t*a) (t*b)=vs t (linearVec x y a b) := by
  funext k; simp only [linearVec,va,vs,fmA,fmD]

theorem proper_subalg_product_zero {n : Nat} {T : BoxTable n} (c : BoxCert T) (B : Subalg T.tensor)
    (hB : ∃ u, ¬B.mem u)
    (power : ∀ a b : F, product5 T.tensor (fun _ => linearVec c.x c.y a b)=vz)
    (v : Fin 5 → V n) (hv : ∀ i, B.mem (v i)) : product5 T.tensor v=vz := by
  classical
  rw [product5_linearPart c]
  by_cases h : ∃ w, B.mem w ∧ (w c.x≠0 ∨ w c.y≠0)
  · obtain ⟨w,hw,hn⟩ := h
    have hp : ∀ i, ∃ t : F, (v i) c.x=t*w c.x ∧ (v i) c.y=t*w c.y := by
      intro i
      apply proportional _ _ _ _ hn
      apply Classical.byContradiction; intro he
      obtain ⟨z,hz⟩ := hB
      exact hz (det_nonzero_all c B w (v i) hw (hv i) he z)
    let s : Fin 5 → F := fun i => Classical.choose (hp i)
    have he : (fun i => linearPart c (v i))=(fun i => vs (s i) (linearVec c.x c.y (w c.x) (w c.y))) := by
      funext i
      have hs := Classical.choose_spec (hp i)
      change (v i) c.x=s i*w c.x ∧ (v i) c.y=s i*w c.y at hs
      unfold linearPart; rw [hs.1,hs.2,linearVec_scale]
    rw [he,product5_scaled,power]
    funext k; simp [vs,vz]
  · have he : (fun i => linearPart c (v i))=(fun _ => (vz : V n)) := by
      funext i k
      have hx : (v i) c.x=0 := by apply Classical.byContradiction; intro hn; exact h ⟨v i,hv i,Or.inl hn⟩
      have hy : (v i) c.y=0 := by apply Classical.byContradiction; intro hn; exact h ⟨v i,hv i,Or.inr hn⟩
      simp [linearPart,linearVec,va,vs,vz,hx,hy]
    rw [he]
    unfold product5
    rw [(mul_left T.tensor (vz : V n)).zero,(mul_left T.tensor (vz : V n)).zero,
      (mul_left T.tensor (vz : V n)).zero,(mul_left T.tensor (vz : V n)).zero]

theorem filter_top {n : Nat} {T : BoxTable n} (c : BoxCert T) (u : V n) (h : Filter T 5 u) :
    u=vs (u c.top) (basis c.top) := by
  funext i
  by_cases hi : i=c.top
  · subst i; simp [vs,basis]
  · have hb := (c.bounds i).2
    have hne : T.degree i≠5 := fun he => hi ((c.five i).mp he)
    have hzero := h i (by omega)
    simp [vs,basis,hi,hzero]

theorem exists_min_nat (P : Nat → Prop) (h : ∃ d,P d) : ∃ d,P d ∧ ∀ e,e<d → ¬P e := by
  classical
  have aux : ∀ d, P d → ∃ m,P m ∧ ∀ e,e<m → ¬P e := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro hd
      by_cases h : ∃ e,e<d ∧ P e
      · obtain ⟨e,he,hp⟩ := h; exact ih e he hp
      · refine ⟨d,hd,?_⟩; intro e he hp; exact h ⟨e,he,hp⟩
  obtain ⟨d,hd⟩ := h; exact aux d hd

theorem min_nonzero {n : Nat} (T : BoxTable n) (u : V n) (h : u≠vz) :
    ∃ i,u i≠0 ∧ Filter T (T.degree i) u := by
  classical
  have hi : ∃ i,u i≠0 := by apply Classical.byContradiction; intro hn; apply h; funext i; apply Classical.byContradiction; intro hz; exact hn ⟨i,hz⟩
  obtain ⟨i,hi⟩ := hi
  obtain ⟨d,⟨j,hjd,hj⟩,hm⟩ := exists_min_nat (fun d => ∃ j,T.degree j=d ∧ u j≠0) ⟨T.degree i,i,rfl,hi⟩
  refine ⟨j,hj,?_⟩; intro k hk; apply Classical.byContradiction; intro hz
  exact hm (T.degree k) (by omega) ⟨k,rfl,hz⟩

theorem complement_mult {n : Nat} {T : BoxTable n} (c : BoxCert T) (u : V n) (i j : Fin n)
    (h : Filter T (T.degree i) u)
    (hj : ∀ k,T.degree i≤T.degree k → T.prod k j = if k=i then some c.top else none) :
    mult T.tensor u (basis j)=vs (u i) (basis c.top) := by
  rw [(mul_left T.tensor (basis j)).expand u]
  funext k
  change S n (fun l => u l * bil T.tensor (basis l) (basis j) k) = u i * basis c.top k
  rw [← S_single n i (fun l => u l * basis c.top k)]
  apply S_congr; intro l
  by_cases hl : T.degree l<T.degree i
  · have hne : l≠i := by intro e; subst l; omega
    simp [h l hl,hne]
  · have hp := hj l (by omega)
    rw [bil_basis]
    by_cases he : l=i
    · subst l; simp at hp; simp [BoxTable.tensor,hp]
    · simp [he] at hp; simp [BoxTable.tensor,hp,he,vz]

theorem scale_cancel {n : Nat} (a : F) (u : V n) (ha : a≠0) (W : Space n) (h : W.mem (vs a u)) : W.mem u := by
  obtain ⟨b,hb⟩ := fInv a ha
  have he : vs b (vs a u)=u := by funext k; change b*(a*u k)=u k; rw [← fmA,hb,f1m]
  have hm := W.scale b _ h; rw [he] at hm; exact hm

theorem nonzero_ideal_top {n : Nat} {T : BoxTable n} (c : BoxCert T) (B : Subalg T.tensor)
    (I : SectIdeal T.tensor B) (hB : ∀ u,B.mem u) (hI : ∃ u,I.mem u ∧ u≠vz) : I.mem (basis c.top) := by
  obtain ⟨u,hu,hn⟩ := hI
  obtain ⟨i,hi,hmin⟩ := min_nonzero T u hn
  by_cases he : i=c.top
  · subst i
    have hd := (c.five c.top).mpr rfl
    have hu' := filter_top c u (hd ▸ hmin)
    rw [hu'] at hu
    exact scale_cancel _ _ hi I.toSpace hu
  · obtain ⟨j,hj⟩ := c.complement i he
    have hm := I.right u (basis j) hu (hB _)
    rw [complement_mult c u i j hmin hj] at hm
    exact scale_cancel _ _ hi I.toSpace hm

theorem critical_of_box {n : Nat} {T : BoxTable n} (c : BoxCert T)
    (power : ∀ a b : F,product5 T.tensor (fun _ => linearVec c.x c.y a b)=vz)
    (witness : ∃ v,product5 T.tensor v≠vz) : Critical T.tensor := by
  classical
  refine ⟨5,fiveTerm,?_,?_⟩
  · obtain ⟨v,hv⟩ := witness; intro h; exact hv (h v)
  · intro B I hp v hv
    rw [eval_five]
    by_cases hB : ∃ u,¬B.mem u
    · rw [proper_subalg_product_zero c B hB power v hv]; exact I.zero
    · have hfull : ∀ u,B.mem u := by intro u; apply Classical.byContradiction; intro h; exact hB ⟨u,h⟩
      have hI : ∃ u,I.mem u ∧ u≠vz := hp.resolve_left hB
      have ht := nonzero_ideal_top c B I hfull hI
      rw [filter_top c (product5 T.tensor v) (product5_filter c v)]
      exact I.scale _ _ ht

def fastProduct5 {n : Nat} (P : Fin n → List (Fin n × Fin n)) (v : Fin 5 → V n) : V n :=
  fastMul P (fastMul P (fastMul P (fastMul P (v 0) (v 1)) (v 2)) (v 3)) (v 4)

theorem fastProduct5_eq {n : Nat} (T : Tensor n) (P : Fin n → List (Fin n × Fin n))
    (h : ∀ i j k, fastMul P (basis i) (basis j) k=T i j k) (v : Fin 5 → V n) :
    fastProduct5 P v=product5 T v := by
  unfold fastProduct5 product5; simp only [fast_eq T P h]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_power_check : ∀ (a b : F) (k : Fin 9),
    fastProduct5 smallPairs (fun _ => linearVec 0 1 a b) k=0 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem large_power_check : ∀ (a b : F) (k : Fin 11),
    fastProduct5 largePairs (fun _ => linearVec 0 1 a b) k=0 := by decide

def smallWitness (i : Fin 5) : V 9 := if i.val<4 then basis 0 else basis 1
def largeWitness (i : Fin 5) : V 11 := if i.val<3 then basis 0 else basis 1

theorem small_witness_check : fastProduct5 smallPairs smallWitness 8=1 := by decide
theorem large_witness_check : fastProduct5 largePairs largeWitness 10=1 := by decide

theorem small_critical : Critical D := by
  apply critical_of_box smallCert
  · intro a b; change product5 D (fun _ => linearVec 0 1 a b)=vz
    rw [← fastProduct5_eq D smallPairs small_fast_check]
    exact funext (small_power_check a b)
  · refine ⟨smallWitness,?_⟩; intro h
    have hh := congrFun h (8 : Fin 9)
    change product5 D smallWitness 8=0 at hh
    rw [← fastProduct5_eq D smallPairs small_fast_check] at hh
    rw [small_witness_check] at hh
    exact (by decide : (1:F)≠0) hh

theorem large_critical : Critical C := by
  apply critical_of_box largeCert
  · intro a b; change product5 C (fun _ => linearVec 0 1 a b)=vz
    rw [← fastProduct5_eq C largePairs large_fast_check]
    exact funext (large_power_check a b)
  · refine ⟨largeWitness,?_⟩; intro h
    have hh := congrFun h (10 : Fin 11)
    change product5 C largeWitness 10=0 at hh
    rw [← fastProduct5_eq C largePairs large_fast_check] at hh
    rw [large_witness_check] at hh
    exact (by decide : (1:F)≠0) hh

#print axioms small_critical
#print axioms large_critical
end CriticalAgent47

namespace CriticalAgent47

def encodeNat : (n : Nat) → V n → Nat
  | 0,_ => 0
  | n+1,v => (v 0).val+5*encodeNat n (fun i => v i.succ)

def decodeNat : (n : Nat) → Nat → V n
  | 0,_,i => Fin.elim0 i
  | n+1,m,i => Fin.cases (Fin.ofNat 5 m) (fun j => decodeNat n (m/5) j) i

theorem encode_lt (n : Nat) (v : V n) : encodeNat n v<5^n := by
  induction n with
  | zero => simp [encodeNat]
  | succ n ih =>
    have hb := (v 0).isLt
    have ht := ih (fun i => v i.succ)
    simp only [encodeNat,Nat.pow_succ]
    omega

theorem decode_encode (n : Nat) (v : V n) : decodeNat n (encodeNat n v)=v := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · change Fin.ofNat 5 ((v 0).val+5*encodeNat n (fun i => v i.succ))=v 0
      apply Fin.eq_of_val_eq
      rw [Fin.val_ofNat,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (v 0).isLt]
    · change decodeNat n (((v 0).val+5*encodeNat n (fun i => v i.succ))/5) j=v j.succ
      rw [Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt (v 0).isLt,Nat.zero_add]
      exact congrFun (ih (fun i => v i.succ)) j

theorem encode_decode (n m : Nat) (hm : m<5^n) : encodeNat n (decodeNat n m)=m := by
  induction n generalizing m with
  | zero => simp [encodeNat] at *; omega
  | succ n ih =>
    have ht : m/5<5^n := by apply Nat.div_lt_of_lt_mul; simpa [Nat.pow_succ,Nat.mul_comm] using hm
    change (Fin.ofNat 5 m).val+5*encodeNat n (decodeNat n (m/5))=m
    rw [Fin.val_ofNat,ih _ ht,Nat.mod_add_div]

def FiniteOrder (n q : Nat) : Prop := ∃ f : V n → Fin q, Function.Injective f ∧ Function.Surjective f

theorem vector_order (n : Nat) : FiniteOrder n (5^n) := by
  let f : V n → Fin (5^n) := fun v => ⟨encodeNat n v,encode_lt n v⟩
  refine ⟨f,?_,?_⟩
  · intro u v h
    have he : encodeNat n u=encodeNat n v := congrArg Fin.val h
    rw [← decode_encode n u,← decode_encode n v,he]
  · intro j
    refine ⟨decodeNat n j.val,?_⟩
    apply Fin.eq_of_val_eq
    exact encode_decode n j.val j.isLt

/-- The order-based definition of extremal for algebras with vector carrier:
no strictly smaller finite algebra has exactly the same equational theory.
A violation by ONE smaller generator refutes the stronger original extremality
condition that forbids a SET of smaller generators. -/
def SingleExtremal {n : Nat} (A : Tensor n) : Prop :=
  ∀ (m a b : Nat) (B : Tensor m), FiniteOrder n a → FiniteOrder m b → b<a → ¬SameTheory B A

/-- Fully quantified counterexample, including every identity, every proper
section, and exact order of each of the two vector-space carriers. -/
theorem P6_counterexample : Critical C ∧ Critical D ∧ SameTheory D C ∧
    FiniteOrder 11 (5^11) ∧ FiniteOrder 9 (5^9) ∧ (5^9 : Nat)<5^11 :=
  ⟨large_critical,small_critical,same_equational_theory,vector_order 11,vector_order 9,by decide⟩

theorem not_every_critical_extremal : ¬(∀ (n : Nat) (A : Tensor n), Critical A → SingleExtremal A) := by
  intro h
  exact h 11 C large_critical 9 (5^11) (5^9) D (vector_order 11) (vector_order 9) (by decide) same_equational_theory

/-- Equational membership in the variety generated by all proper sections.
SectionSatisfies expresses the quotient equation using the corresponding ideal. -/
def InVarOfProperSections {n : Nat} (A : Tensor n) : Prop :=
  ∀ k (t : Term k), (∀ (B : Subalg A) (I : SectIdeal A B),
    ProperSection B I → SectionSatisfies B I t) → Satisfies A t

theorem critical_not_in_proper_variety {n : Nat} {A : Tensor n} (h : Critical A) :
    ¬InVarOfProperSections A := by
  obtain ⟨k,t,hbad,hgood⟩ := h
  intro hv; exact hbad (hv k t hgood)

/-- A family may have arbitrary index type and varying finite dimensions.
Its generated variety has exactly its common identities. -/
structure AlgebraFamily where
  Index : Type
  dim : Index → Nat
  alg : (i : Index) → Tensor (dim i)

def FamilyTheory (G : AlgebraFamily) {k : Nat} (t : Term k) : Prop :=
  ∀ i : G.Index, Satisfies (G.alg i) t

def Extremal {n : Nat} (A : Tensor n) : Prop :=
  ∀ a : Nat, FiniteOrder n a → ∀ G : AlgebraFamily,
    (∀ i : G.Index, ∃ b : Nat, FiniteOrder (G.dim i) b ∧ b<a) →
    ¬(∀ k (t : Term k), FamilyTheory G t ↔ Satisfies A t)

def smallerFamily : AlgebraFamily where
  Index := Unit
  dim := fun _ => 9
  alg := fun _ => D

theorem literal_nonextremal : ¬Extremal C := by
  intro he
  apply he (5^11) (vector_order 11) smallerFamily
  · intro i; exact ⟨5^9,vector_order 9,by decide⟩
  · intro k t
    constructor
    · intro h; exact (same_equational_theory k t).mp (h ())
    · intro h i; exact (same_equational_theory k t).mpr h

/-- Literal negative answer using the original proper-section and arbitrary
smaller-generating-family definitions, not only the singleton version. -/
theorem P6_literal_negative : ∃ n : Nat, ∃ A : Tensor n,
    (∃ q : Nat, FiniteOrder n q) ∧ ¬InVarOfProperSections A ∧ ¬Extremal A :=
  ⟨11,C,⟨5^11,vector_order 11⟩,critical_not_in_proper_variety large_critical,literal_nonextremal⟩

#print axioms P6_literal_negative
#print axioms P6_counterexample
#print axioms not_every_critical_extremal
#print axioms vector_order
end CriticalAgent47
