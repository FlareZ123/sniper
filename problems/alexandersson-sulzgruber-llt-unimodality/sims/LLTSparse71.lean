import Std

namespace LLTSparse71
abbrev Arc := Nat × Nat

def g7 : List Arc := [(1,0),(2,0),(4,0),(5,0),(3,2),(3,6),(6,5)]
def g8 : List Arc := [(0,1),(2,0),(1,4),(2,3),(5,4),(6,4),(7,4)]

def has (b v : Nat) : Bool := b.testBit v

def vertices (n b : Nat) : List Nat := (List.range n).filter (has b)

def inside (b : Nat) (e : Arc) : Bool := has b e.1 && has b e.2

def roots (n : Nat) (E : List Arc) (b : Nat) : Nat :=
  ((vertices n b).filter (fun v => !(E.any (fun e => e.2 == v && has b e.1)))).length

def localOK (n : Nat) (E : List Arc) (b k : Nat) : Bool :=
  (vertices n b).length == k && roots n E b == 1

def validPairs (n : Nat) (E : List Arc) : List (Nat × Nat) :=
  (List.range (2^n)).flatMap fun a =>
    if localOK n E a 2 then
      ((List.range (2^n)).filter (fun b => a &&& b == 0 && localOK n E b 3)).map (fun b => (a,b))
    else []

def block (a b v : Nat) : Nat := if has a v then 0 else if has b v then 2 else 1

def forward (E : List Arc) (a b : Nat) : Nat :=
  (E.filter (fun e => block a b e.1 < block a b e.2)).length

def mid (a b : Nat) (e : Arc) : Bool := block a b e.1 == 1 && block a b e.2 == 1

def forced (E : List Arc) (a b : Nat) : Nat :=
  (E.filter (fun e => inside a e || inside b e)).length

def profile (n : Nat) (E : List Arc) : List (Nat × Nat × Nat) :=
  (validPairs n E).map (fun (a,b) => (a,b,forward E a b))

def wellformed (n : Nat) (E : List Arc) (ord : List Nat) : Bool :=
  E.Nodup && (E.all (fun e => e.1 < n && e.2 < n && e.1 != e.2 && !(E.contains (e.2,e.1)) && ord.idxOf e.1 < ord.idxOf e.2))

def coreOK (n : Nat) (E : List Arc) : Bool :=
  (validPairs n E).all (fun (a,b) => forced E a b == 3 && !(E.any (mid a b)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem graph7 : wellformed 7 g7 [1,3,4,2,6,5,0] = true := by decide

theorem graph8 : wellformed 8 g8 [2,0,1,3,5,6,7,4] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem profile7 : profile 7 g7 = [(3,76,0),(3,104,0),(5,104,0),(12,97,4),(17,76,0),(17,104,0),(33,76,0),(96,13,3)] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem profile8 : profile 8 g8 = [(12,19,4),(18,13,0),(48,7,0),(48,13,0),(80,7,0),(80,13,0),(144,7,0),(144,13,0)] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem force7 : coreOK 7 g7 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem force8 : coreOK 8 g8 = true := by decide

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

def coeff (n : Nat) (E : List Arc) (mult j : Nat) : Nat :=
  mult * ((validPairs n E).map (fun (a,b) => choose (forward E a b) j)).sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coeff7 : (List.range 5).map (coeff 7 g7 2) = [16,14,18,10,2] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coeff8 : (List.range 5).map (coeff 8 g8 6) = [48,24,36,24,6] := by decide

def unimodal (a : List Nat) : Prop := ∃ k : Fin a.length,
  (∀ i j : Fin a.length, i ≤ j → j ≤ k → a[i.val]! ≤ a[j.val]!) ∧
  (∀ i j : Fin a.length, k ≤ i → i ≤ j → a[j.val]! ≤ a[i.val]!)

theorem valley7 : ¬ unimodal [16,14,18,10,2] := by
  rintro ⟨k,h1,h2⟩
  by_cases hk : k ≤ (1 : Fin 5)
  · have h := h2 (1 : Fin 5) (2 : Fin 5) hk (by decide)
    have : 18 ≤ 14 := h
    omega
  · have hk' : (1 : Fin 5) ≤ k := by omega
    have h := h1 (0 : Fin 5) (1 : Fin 5) (by decide) hk'
    have : 16 ≤ 14 := h
    omega

theorem valley8 : ¬ unimodal [48,24,36,24,6] := by
  rintro ⟨k,h1,h2⟩
  by_cases hk : k ≤ (1 : Fin 5)
  · have h := h2 (1 : Fin 5) (2 : Fin 5) hk (by decide)
    have : 36 ≤ 24 := h
    omega
  · have hk' : (1 : Fin 5) ≤ k := by omega
    have h := h1 (0 : Fin 5) (1 : Fin 5) (by decide) hk'
    have : 48 ≤ 24 := h
    omega

#print axioms graph7
#print axioms graph8
#print axioms profile7
#print axioms profile8
#print axioms force7
#print axioms force8
#print axioms coeff7
#print axioms coeff8
#print axioms valley7
#print axioms valley8
end LLTSparse71
