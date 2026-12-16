import Std

namespace TwinModule43

structure Bits where
  a : Bool
  b : Bool
  c : Bool
  deriving DecidableEq, Repr

def zero : Bits := ⟨false,false,false⟩
def add (x y : Bits) : Bits := ⟨x.a ^^ y.a,x.b ^^ y.b,x.c ^^ y.c⟩
def even (x : Bits) : Bool := !(x.a ^^ x.b ^^ x.c)
def dot (x y : Bits) : Bool := (x.a && y.a) ^^ (x.b && y.b) ^^ (x.c && y.c)
def get (x : Bits) (i : Fin 3) : Bool := if i.val = 0 then x.a else if i.val = 1 then x.b else x.c

theorem evenOrthogonal (s t : Bits) (hs : even s = true) (ht : even t = true)
    (hn : s ≠ zero) (hd : dot s t = false) : t = zero ∨ t = s := by
  rcases s with ⟨a,b,c⟩; rcases t with ⟨d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp_all [even, dot, zero]

theorem evenAdd (s t : Bits) (hs : even s = true) (ht : even t = true) : even (add s t) = true := by
  rcases s with ⟨a,b,c⟩; rcases t with ⟨d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp_all [even, add]

theorem evenHasZero (s : Bits) (hs : even s = true) : ∃ i : Fin 3, get s i = false := by
  rcases s with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> simp_all [even]
  all_goals first | exact ⟨0, rfl⟩ | exact ⟨1, rfl⟩ | exact ⟨2, rfl⟩

def indicator (i : Fin 3) : Bits := ⟨i == 0,i == 1,i == 2⟩
def sig (xs : List (Fin 3)) : Bits := xs.foldr (fun i s => add (indicator i) s) zero
def ext (xs : List (Fin 3)) (t : Fin 3) : Bool := xs.foldr (fun i p => (i != t) ^^ p) false

theorem extEven (xs : List (Fin 3)) : even ⟨ext xs 0,ext xs 1,ext xs 2⟩ = true := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases hi with h|h|h <;> subst i <;>
      simp [ext, even] at ih ⊢ <;>
      cases h0 : ext xs 0 <;> cases h1 : ext xs 1 <;> cases h2 : ext xs 2 <;>
      simp_all

-- A kernel-checked local edge parity identity used in the handshaking sum.
theorem symmetricPair (a b : Fin 3) : ((a != b) ^^ (b != a)) = false := by
  have ha : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  have hb : b = 0 ∨ b = 1 ∨ b = 2 := by omega
  rcases ha with h|h|h <;> subst a <;> rcases hb with h|h|h <;> subst b <;> decide

def p4State (a b c d : Fin 3) : Bool :=
  let s := sig [a,b,c,d]
  let f (t : Fin 3) := get s t
  let ea := a != b
  let eb := (b != a) ^^ (b != c)
  let ec := (c != b) ^^ (c != d)
  let ed := d != c
  (s != zero) &&
    ((!ea && !eb && !ec && !ed) || (ea == f a && eb == f b && ec == f c && ed == f d))

def colors : List (Fin 3) := [0,1,2]

theorem pathFourBad : colors.all (fun a => colors.all (fun b => colors.all (fun c =>
    colors.all (fun d => !(p4State a b c d))))) = true := by decide

#print axioms evenOrthogonal
#print axioms evenAdd
#print axioms evenHasZero
#print axioms extEven
#print axioms symmetricPair
#print axioms pathFourBad
end TwinModule43
