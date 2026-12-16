import Std

namespace StarSplit77
open Lean.Grind

-- A small additive presentation framework; no Mathlib dependency.
structure Subgroup (G : Type) [IntModule G] where
  mem : G → Prop
  zero_mem : mem 0
  add_mem : ∀ {x y : G}, mem x → mem y → mem (x+y)
  neg_mem : ∀ {x : G}, mem x → mem (-x)

structure AddMap (G H : Type) [IntModule G] [IntModule H] where
  fn : G → H
  zero : fn 0 = 0
  add : ∀ x y, fn (x+y) = fn x + fn y

instance {G H : Type} [IntModule G] [IntModule H] :
    CoeFun (AddMap G H) (fun _ => G → H) := ⟨AddMap.fn⟩

variable {G H : Type} [IntModule G] [IntModule H]

theorem AddMap.neg (f : AddMap G H) (x : G) : f (-x) = -f x := by
  have h := f.add (-x) x
  have hx : -x+x=0 := by grind
  rw [hx, f.zero] at h
  grind

theorem AddMap.sub (f : AddMap G H) (x y : G) : f (x-y) = f x - f y := by
  rw [AddCommGroup.sub_eq_add_neg, f.add, f.neg, AddCommGroup.sub_eq_add_neg]

def presentation (N : Subgroup G) : Setoid G where
  r x y := N.mem (x-y)
  iseqv := ⟨by
    intro x
    have h : x-x=0 := by grind
    rw [h]; exact N.zero_mem,
    by
      intro x y h
      have hh := N.neg_mem h
      change N.mem (x-y) at h
      have he : y-x= -(x-y) := by grind
      change N.mem (y-x)
      rw [he]
      exact hh,
    by
      intro x y z h k
      change N.mem (x-y) at h
      change N.mem (y-z) at k
      change N.mem (x-z)
      have he : x-z=(x-y)+(y-z) := by grind
      rw [he]; exact N.add_mem h k⟩

abbrev Q (N : Subgroup G) := Quotient (presentation N)

def qmk (N : Subgroup G) (x : G) : Q N := Quotient.mk _ x

theorem qeq (N : Subgroup G) (x y : G) : qmk N x = qmk N y ↔ N.mem (x-y) := by
  constructor
  · intro h; exact Quotient.exact h
  · intro h; exact Quotient.sound h

def qadd (N : Subgroup G) (x y : Q N) : Q N :=
  Quotient.liftOn₂ x y (fun a b => qmk N (a+b)) (by
    intro a b c d h k
    change N.mem (a-c) at h
    change N.mem (b-d) at k
    apply (qeq N _ _).mpr
    have he : (a+b)-(c+d)=(a-c)+(b-d) := by grind
    rw [he]; exact N.add_mem h k)

-- Enlarge a relation subgroup by the image of a section.
def enlarge (N : Subgroup G) (s : AddMap H G) : Subgroup G where
  mem x := ∃ n a, N.mem n ∧ x=n+s a
  zero_mem := ⟨0,0,N.zero_mem,by rw [s.zero]; grind⟩
  add_mem := by
    rintro x y ⟨n,a,hn,hx⟩ ⟨m,b,hm,hy⟩
    refine ⟨n+m,a+b,N.add_mem hn hm,?_⟩
    rw [hx,hy,s.add]; grind
  neg_mem := by
    rintro x ⟨n,a,hn,hx⟩
    refine ⟨-n,-a,N.neg_mem hn,?_⟩
    rw [hx,s.neg]; grind

variable (N : Subgroup G) (s : AddMap H G) (l : AddMap G H)
variable (kill : ∀ x, N.mem x → l x = 0)
variable (left : ∀ a, l (s a) = a)

-- The actual maps of the split quotient.
def splitTo : Q N → H × Q (enlarge N s) :=
  Quotient.lift (fun x => (l x, qmk (enlarge N s) x)) (by
    intro x y h
    change N.mem (x-y) at h
    have h0 := kill _ h
    rw [l.sub] at h0
    apply Prod.ext
    · grind
    · apply (qeq (enlarge N s) _ _).mpr
      exact ⟨x-y,0,h,by rw [s.zero]; grind⟩)

def splitFrom : H × Q (enlarge N s) → Q N := fun p =>
  Quotient.liftOn p.2 (fun x => qmk N (s p.1 + x - s (l x))) (by
    intro x y h
    change (enlarge N s).mem (x-y) at h
    obtain ⟨n,a,hn,hxy⟩ := h
    have hl := congrArg l.fn hxy
    change l (x-y) = l (n+s a) at hl
    rw [l.sub,l.add,kill n hn,left] at hl
    have he : (s p.1+x-s (l x))-(s p.1+y-s (l y))=n := by
      have hh : s (l x-l y) = s a := by rw [show l x-l y=a by grind]
      rw [s.sub] at hh
      grind
    exact (qeq N _ _).mpr (he ▸ hn))

theorem from_to (q : Q N) :
    splitFrom N s l kill left (splitTo N s l kill q) = q := by
  induction q using Quotient.inductionOn with
  | h x =>
    change qmk N (s (l x)+x-s (l x))=qmk N x
    congr 1
    grind

theorem to_from (a : H) (q : Q (enlarge N s)) :
    splitTo N s l kill (splitFrom N s l kill left (a,q)) = (a,q) := by
  induction q using Quotient.inductionOn with
  | h x =>
    change (l (s a+x-s (l x)),qmk (enlarge N s) (s a+x-s (l x))) =
      (a,qmk (enlarge N s) x)
    apply Prod.ext
    · change l (s a+x-s (l x))=a
      rw [l.sub,l.add,left,left]; grind
    · change qmk (enlarge N s) (s a+x-s (l x)) = qmk (enlarge N s) x
      apply (qeq (enlarge N s) _ _).mpr
      refine ⟨0,a-l x,N.zero_mem,?_⟩
      rw [s.sub]; grind

theorem split_add (q r : Q N) :
    splitTo N s l kill (qadd N q r) =
      ((splitTo N s l kill q).1+(splitTo N s l kill r).1,
       qadd (enlarge N s) (splitTo N s l kill q).2 (splitTo N s l kill r).2) := by
  induction q,r using Quotient.inductionOn₂ with
  | h x y =>
    change (l (x+y),qmk (enlarge N s) (x+y)) = (l x+l y,qmk (enlarge N s) (x+y))
    rw [l.add]

theorem split_zero : splitTo N s l kill (qmk N 0) = (0,qmk (enlarge N s) 0) := by
  change (l 0,qmk (enlarge N s) 0) = (0,qmk (enlarge N s) 0)
  rw [l.zero]

#print axioms from_to
#print axioms to_from
#print axioms split_add
#print axioms split_zero

-- Derive the section from a family of integral functionals on pure cubes.
structure Coords (n : Nat) where
  atIndex : Fin n → Int

@[ext] theorem Coords.ext {n : Nat} {a b : Coords n}
    (h : ∀ i, a.atIndex i = b.atIndex i) : a = b := by
  cases a; cases b; congr; funext i; exact h i

instance (n : Nat) : IntModule (Coords n) where
  zero := ⟨fun _ => 0⟩
  add a b := ⟨fun i => a.atIndex i + b.atIndex i⟩
  neg a := ⟨fun i => -a.atIndex i⟩
  sub a b := ⟨fun i => a.atIndex i - b.atIndex i⟩
  add_zero a := by ext i; change a.atIndex i + 0 = a.atIndex i; omega
  add_comm a b := by ext i; change a.atIndex i + b.atIndex i = b.atIndex i + a.atIndex i; omega
  add_assoc a b c := by ext i; change a.atIndex i+b.atIndex i+c.atIndex i = a.atIndex i+(b.atIndex i+c.atIndex i); omega
  neg_add_cancel a := by ext i; change -a.atIndex i+a.atIndex i=0; omega
  sub_eq_add_neg a b := by ext i; change a.atIndex i-b.atIndex i=a.atIndex i+(-b.atIndex i); omega
  nsmul := ⟨fun k a => ⟨fun i => (k : Int)*a.atIndex i⟩⟩
  zsmul := ⟨fun k a => ⟨fun i => k*a.atIndex i⟩⟩
  zero_zsmul a := by ext i; change 0*a.atIndex i=0; omega
  one_zsmul a := by ext i; change 1*a.atIndex i=a.atIndex i; omega
  add_zsmul k m a := by ext i; change (k+m)*a.atIndex i=k*a.atIndex i+m*a.atIndex i; grind
  zsmul_natCast_eq_nsmul k a := rfl

def sumFin {A : Type} [IntModule A] : (n : Nat) → (Fin n → A) → A
  | 0, _ => 0
  | n+1, f => f 0 + sumFin n (fun i => f i.succ)

theorem sumFin_zero {A : Type} [IntModule A] (n : Nat) :
    sumFin n (fun _ => (0:A))=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumFin,ih]; grind

theorem sumFin_add {A : Type} [IntModule A] (n : Nat) (f g : Fin n → A) :
    sumFin n (fun i => f i+g i)=sumFin n f+sumFin n g := by
  induction n with
  | zero => simp only [sumFin]; grind
  | succ n ih => simp only [sumFin,ih]; grind

theorem sumFin_map {A B : Type} [IntModule A] [IntModule B] (f : AddMap A B)
    (n : Nat) (v : Fin n → A) : f (sumFin n v) = sumFin n (fun i => f (v i)) := by
  induction n with
  | zero => exact f.zero
  | succ n ih => simp only [sumFin,f.add,ih]

theorem AddMap.zsmul {A B : Type} [IntModule A] [IntModule B] (f : AddMap A B)
    (k : Int) (a : A) : f (k • a) = k • f a := by
  have h : ∀ n : Nat, f ((n : Int) • a) = (n : Int) • f a := by
    intro n
    induction n with
    | zero => simp [IntModule.zero_zsmul,f.zero]
    | succ n ih => rw [Int.natCast_succ,IntModule.add_zsmul,IntModule.add_zsmul,f.add,ih,IntModule.one_zsmul,IntModule.one_zsmul]
  cases k with
  | ofNat n => exact h n
  | negSucc n => rw [Int.negSucc_eq,← Int.natCast_succ,IntModule.neg_zsmul,IntModule.neg_zsmul,f.neg,h]

theorem sumFin_delta (n : Nat) (j : Fin n) (v : Fin n → Int) :
    sumFin n (fun i => if i=j then v i else 0) = v j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) j
    · simp only [sumFin]
      have hz : (fun i : Fin n => if i.succ=(0:Fin (n+1)) then v i.succ else 0) = fun _ => 0 := by
        funext i; simp [Fin.succ_ne_zero]
      rw [hz,sumFin_zero]; simp
    · simp only [sumFin,Fin.succ_inj]
      have hz : (0:Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      rw [ite_eq_right hz,ih j (fun i => v i.succ)]; omega

def cubeEval {A : Type} [IntModule A] {n : Nat} (ell : Fin n → AddMap A Int) : AddMap A (Coords n) where
  fn x := ⟨fun i => ell i x⟩
  zero := by ext i; exact (ell i).zero
  add x y := by ext i; exact (ell i).add x y

def cubeSection {A : Type} [IntModule A] {n : Nat} (c : Fin n → A) : AddMap (Coords n) A where
  fn v := sumFin n (fun i => v.atIndex i • c i)
  zero := by
    change sumFin n (fun i => (0:Int) • c i)=0
    simp only [IntModule.zero_zsmul,sumFin_zero]
  add x y := by
    change sumFin n (fun i => (x.atIndex i+y.atIndex i) • c i)=_
    simp only [IntModule.add_zsmul,sumFin_add]

theorem cube_left {A : Type} [IntModule A] {n : Nat}
    (c : Fin n → A) (ell : Fin n → AddMap A Int)
    (basis : ∀ i j, ell j (c i) = if i=j then 1 else 0) (v : Coords n) :
    cubeEval ell (cubeSection c v)=v := by
  ext j
  change ell j (sumFin n (fun i => v.atIndex i • c i))=v.atIndex j
  rw [sumFin_map]
  have he : (fun i => ell j (v.atIndex i • c i)) = fun i => if i=j then v.atIndex i else 0 := by
    funext i
    rw [AddMap.zsmul,basis]
    by_cases h : i=j
    · rw [ite_eq_left h, ite_eq_left h]
      change (v.atIndex i) * 1 = v.atIndex i
      omega
    · rw [ite_eq_right h, ite_eq_right h]
      change (v.atIndex i) * 0 = 0
      omega
  rw [he,sumFin_delta]

theorem cube_kill {A : Type} [IntModule A] {n : Nat} (N : Subgroup A)
    (ell : Fin n → AddMap A Int) (h : ∀ i x, N.mem x → ell i x=0) :
    ∀ x, N.mem x → cubeEval ell x=0 := by
  intro x hx
  ext i
  exact h i x hx

#print axioms cube_left
#print axioms cube_kill

end StarSplit77
