import Std

namespace BetaDigit56

/- The exact digit automaton. All arithmetic is integer/natural arithmetic, not
floating point. Coefficient units are represented by residues in Z/8Z. -/
structure DigitState where
  ck : Int
  ca : Int
  cb : Int
  h : Nat
  z : Nat
  older : Nat
  last : Nat
  deriving DecidableEq, BEq, Repr, Inhabited
abbrev Vec := List (DigitState × Nat)

def key (s : DigitState) : List Int :=
  [s.ck,s.ca,s.cb,Int.ofNat s.h,Int.ofNat s.z,Int.ofNat s.older,Int.ofNat s.last]

def lex : List Int → List Int → Bool
  | a::as, b::bs => if a == b then lex as bs else a < b
  | [], _::_ => true
  | _, _ => false

def ltState (a b : DigitState) : Bool := lex (key a) (key b)

def modFor (z : Nat) : Nat := min 8 (2^(4-z))

def put (s : DigitState) (x : Nat) : Vec → Vec
  | [] => let v := x % modFor s.z; if v == 0 then [] else [(s,v)]
  | (t,y)::ys =>
    if s = t then
      let v := (x+y) % modFor s.z
      if v == 0 then ys else (t,v)::ys
    else if ltState s t then
      let v := x % modFor s.z
      if v == 0 then (t,y)::ys else (s,v)::(t,y)::ys
    else (t,y)::put s x ys

def init : Vec := [
  (⟨-2,17,17,0,0,0,0⟩,7), (⟨-1,15,15,0,0,0,0⟩,1),
  (⟨0,13,13,0,0,0,0⟩,2), (⟨14,-15,-15,0,0,0,0⟩,1),
  (⟨17,-21,-21,0,0,0,0⟩,1)]

def oddPrefix (x : Nat) : Nat :=
  match x % 8 with
  | 0 | 1 | 2 | 7 => 1
  | 3 | 4 => 3
  | _ => 7

def bit (x i : Nat) : Nat := (x / 2^i) % 2

def oddWindow (u v w : Nat) : Nat :=
  (oddPrefix (bit u 0+2*bit v 0+4*bit w 0) *
   oddPrefix (bit u 1+2*bit v 1+4*bit w 1) *
   oddPrefix (bit u 2+2*bit v 2+4*bit w 2) *
   oddPrefix (bit u 3+2*bit v 3+4*bit w 3)) % 8

def denominator (e kmod : Nat) : Nat :=
  ((List.range (kmod+1)).foldl (fun x i => (x*(e+2+2*i))%8) 1)

def extend (s : DigitState) (j pbit stage e m : Nat) : Option (DigitState × Nat) :=
  let K := s.ck + Int.ofNat (j+m+pbit)
  let A := s.ca - Int.ofNat m + Int.ofNat pbit
  let B := s.cb - Int.ofNat (bit s.last 3) + Int.ofNat pbit
  let k := (K % 2).toNat
  let a := (A % 2).toNat
  let b := (B % 2).toNat
  let t := m+b+s.h
  let hh := t/2
  let zz := s.z+(1-k)+hh
  if t%2 != a || zz > 3 then none else
    let bits := k+2*a+4*b+8*m
    let w := if stage == 0 then (if m == 0 then 1 else 7)
      else if stage == 1 then denominator e (bit s.last 0+2*k)
      else oddWindow s.older s.last bits
    some (⟨K/2,A/2,B/2,hh,zz,s.last,bits⟩, w)

def step (vec : Vec) (j pbit stage e : Nat) (top : Bool := false) : Vec :=
  vec.foldl (fun acc (s,v) =>
    (if top then [0] else [0,1]).foldl (fun acc m =>
      match extend s j pbit stage e m with
      | none => acc
      | some (t,w) => put t (v*w) acc) acc) []

def finish (vec : Vec) (e : Nat) : Nat :=
  let v := step (step vec 0 0 2 e) 0 1 2 e true
  v.foldl (fun x (s,w) =>
    if s.ck == 0 && s.ca == 0 && s.cb == 0 && s.h == 0 && s.z > 0 then
      (x+w*oddWindow s.older s.last 0*oddWindow s.last 0 0*2^(s.z-1))%8
    else x) 0

structure Target where
  dc : Nat
  nz : Bool
  small : Nat
  tr : List (Int × Nat)
  deriving DecidableEq, BEq, Repr, Inhabited

def targetInit : Target := ⟨9,false,0,[(-6,0),(-2,0),(0,0),(1,0),(2,0)]⟩

def targetStep (t : Target) (b pos : Nat) : Target :=
  let d := t.dc+b
  let tr := (t.tr.zip [4,4,4,4,5]).map (fun ((c,n),low) =>
    let x := c-Int.ofNat b
    (x/2, if x%2 == 0 then n else if n == 0 && pos >= low then 1 else 2))
  ⟨d/2,t.nz || d%2 != 0, min 3 (t.small+b*2^(min pos 2)),tr⟩

def targetFinish (t : Target) (e : Nat) : Option Nat :=
  if t.dc != 0 && (t.dc != 1 || t.nz) then none else
  some (if t.small == 0 then 4 else if t.small == 1 then (16-2*e)%8
    else if t.small == 2 then 1
    else if t.tr.any (fun (c,n) => c == -1 && n == 1) then 4 else 0)

structure Node where
  v : Vec
  t : Target
  pos : Nat
  deriving DecidableEq, BEq, Repr, Inhabited

def root : Node := ⟨init,targetInit,0⟩

def next (e : Nat) (s : Node) (b : Nat) : Node :=
  ⟨step s.v b 0 (min s.pos 2) e, targetStep s.t b s.pos, min (s.pos+1) 6⟩

def good (e : Nat) (s : Node) : Bool :=
  if s.pos == 6 then
    match targetFinish s.t e with
    | none => true
    | some expected => finish s.v e == expected
  else true

structure Entry where
  node : Node
  left : Nat
  right : Nat
  deriving Inhabited

def test (e : Nat) (cert : Array Entry) (i : Nat) : Bool :=
  let n := cert[i]!
  good e n.node && n.left < cert.size && n.right < cert.size &&
    decide (next e n.node 0 = cert[n.left]!.node) && decide (next e n.node 1 = cert[n.right]!.node)

def check (e : Nat) (cert : Array Entry) : Bool :=
  cert.size > 0 && decide (cert[0]!.node = root) &&
  (List.range cert.size).all (test e cert)

def run (e : Nat) (s : Node) : List Bool → Node
  | [] => s
  | b::bs => run e (next e s (if b then 1 else 0)) bs

theorem checkSound (e : Nat) (cert : Array Entry)
    (hc : check e cert = true) (bs : List Bool) :
    good e (run e root bs) = true := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.mem_range] at hc
  obtain ⟨⟨hn, hr⟩, hall⟩ := hc
  have ht (i : Nat) (hi : i < cert.size) := hall i hi
  have aux (ds : List Bool) (i : Nat) (hi : i < cert.size) :
      good e (run e cert[i]!.node ds) = true := by
    induction ds generalizing i with
    | nil =>
      have h := ht i hi
      simp only [test, Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.1.1.1.1
    | cons b ds ih =>
      have h := ht i hi
      simp only [test, Bool.and_eq_true, decide_eq_true_eq] at h
      obtain ⟨⟨⟨⟨hg, hl⟩, hrr⟩, el⟩, er⟩ := h
      cases b with
      | false => simpa only [run, Bool.false_eq_true, if_false, el] using ih cert[i]!.left hl
      | true => simpa only [run, if_true, er] using ih cert[i]!.right hrr
  rw [← hr]
  exact aux bs 0 hn

#print axioms checkSound

end BetaDigit56
