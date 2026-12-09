import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace CCZAllFields98

structure Ops (n : Nat) where
  zero : Fin n
  one : Fin n
  add : Fin n → Fin n → Fin n
  sub : Fin n → Fin n → Fin n
  mul : Fin n → Fin n → Fin n

def primeOps (p : Nat) [NeZero p] : Ops p := ⟨0, 1, (· + ·), (· - ·), (· * ·)⟩
def digit (p a i : Nat) : Nat := a / p^i % p

def coeffOp (p : Nat) (minus : Bool) (a b : Nat) : Nat :=
  if minus then (a + p - b) % p else (a+b) % p

def addSub2 (p : Nat) [NeZero (p*p)] (minus : Bool) (a b : Fin (p*p)) : Fin (p*p) :=
  Fin.ofNat (p*p) (coeffOp p minus (digit p a.val 0) (digit p b.val 0) +
                    p * coeffOp p minus (digit p a.val 1) (digit p b.val 1))
def mul2 (p c0 c1 : Nat) [NeZero (p*p)] (a b : Fin (p*p)) : Fin (p*p) :=
  let a0 := digit p a.val 0; let a1 := digit p a.val 1
  let b0 := digit p b.val 0; let b1 := digit p b.val 1
  let d0 := a0*b0; let d1 := a0*b1+a1*b0; let d2 := a1*b1
  Fin.ofNat (p*p) ((d0+(p-c0)*d2)%p + p*((d1+(p-c1)*d2)%p))
def ff2 (p c0 c1 : Nat) [NeZero (p*p)] : Ops (p*p) :=
  ⟨0,1,addSub2 p false,addSub2 p true,mul2 p c0 c1⟩

def addSub3 (p : Nat) [NeZero (p*p*p)] (minus : Bool) (a b : Fin (p*p*p)) : Fin (p*p*p) :=
  Fin.ofNat (p*p*p) (coeffOp p minus (digit p a.val 0) (digit p b.val 0) +
                    p * coeffOp p minus (digit p a.val 1) (digit p b.val 1) +
                    p*p * coeffOp p minus (digit p a.val 2) (digit p b.val 2))
def mul3 (p c0 c1 : Nat) [NeZero (p*p*p)] (a b : Fin (p*p*p)) : Fin (p*p*p) :=
  let a0 := digit p a.val 0; let a1 := digit p a.val 1; let a2 := digit p a.val 2
  let b0 := digit p b.val 0; let b1 := digit p b.val 1; let b2 := digit p b.val 2
  let d0 := a0*b0; let d1 := a0*b1+a1*b0; let d2 := a0*b2+a1*b1+a2*b0
  let d3 := a1*b2+a2*b1; let d4 := a2*b2
  Fin.ofNat (p*p*p) ((d0+(p-c0)*d3)%p +
        p*((d1+(p-c1)*d3+(p-c0)*d4)%p) + p*p*((d2+(p-c1)*d4)%p))
def ff3 (p c0 c1 : Nat) [NeZero (p*p*p)] : Ops (p*p*p) :=
  ⟨0,1,addSub3 p false,addSub3 p true,mul3 p c0 c1⟩

def K2 : Ops 2 := primeOps 2
def K3 : Ops 3 := primeOps 3
def K4 : Ops 4 := ff2 2 1 1
def K5 : Ops 5 := primeOps 5
def K7 : Ops 7 := primeOps 7
def K8 : Ops 8 := ff3 2 1 1
def K9 : Ops 9 := ff2 3 1 0
def K11 : Ops 11 := primeOps 11
def K25 : Ops 25 := ff2 5 2 0
def K27 : Ops 27 := ff3 3 1 2

def tab {n : Nat} (K : Ops n) (l : List (Fin n)) (x : Fin n) : Fin n := l.getD x.val K.zero

def swapEquiv {n : Nat} (K : Ops n) (f h : Fin n → Fin n) : Prop :=
  f K.zero = K.zero ∧ h K.zero = K.zero ∧
  (∀ x, x ≠ K.zero → ∃ u, u ≠ K.zero ∧ K.mul u (f x) = x ∧ K.mul (h u) (f x) = K.one) ∧
  (∀ u, u ≠ K.zero → ∃ x, x ≠ K.zero ∧ K.mul u (f x) = x ∧ K.mul (h u) (f x) = K.one)

def delta {n : Nat} (K : Ops n) (f : Fin n → Fin n) (x y : Fin n) : Fin n × Fin n :=
  (K.sub x y, K.sub (f x) (f y))

def reps {n : Nat} (K : Ops n) (f : Fin n → Fin n) (v : Fin n × Fin n) : List (Fin n) :=
  (List.finRange n).filter (fun x => decide (x ≠ K.sub x v.1 ∧ K.sub (f x) (f (K.sub x v.1)) = v.2))

-- Necessary for ANY prime-field-affine graph equivalence: the graph induces
-- an injective permutation of x-labels, and differences transform by one map.
def affineNecessary {n : Nat} (K : Ops n) (f h : Fin n → Fin n) : Prop :=
  ∃ (phi : Fin n → Fin n) (L : (Fin n × Fin n) → (Fin n × Fin n)),
    Function.Injective phi ∧ ∀ x y, delta K h (phi x) (phi y) = L (delta K f x y)

theorem transferAlong {n : Nat} (K : Ops n) (f h : Fin n → Fin n)
    (inv : ∀ x d, K.sub x (K.sub x d) = d)
    (phi : Fin n → Fin n) (L : (Fin n × Fin n) → (Fin n × Fin n))
    (hinj : Function.Injective phi)
    (hl : ∀ x y, delta K h (phi x) (phi y) = L (delta K f x y))
    (v : Fin n × Fin n) : (reps K f v).length ≤ (reps K h (L v)).length := by
  have nd : (reps K f v).Nodup := List.Pairwise.filter _ (List.nodup_finRange n)
  have ndm : ((reps K f v).map phi).Nodup := List.Pairwise.map phi (fun _ _ hne e => hne (hinj e)) nd
  have sub : (reps K f v).map phi ⊆ reps K h (L v) := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    have hx' := of_decide_eq_true (List.mem_filter.mp hx).2
    let y := K.sub x v.1
    have hxy : x ≠ y := hx'.1
    have hd : delta K f x y = v := Prod.ext (inv x v.1) hx'.2
    have he := hl x y
    rw [hd] at he
    have he1 : K.sub (phi x) (phi y) = (L v).1 := congrArg Prod.fst he
    have he2 : K.sub (h (phi x)) (h (phi y)) = (L v).2 := congrArg Prod.snd he
    have hy : K.sub (phi x) (L v).1 = phi y := by rw [← he1, inv]
    apply List.mem_filter.mpr
    refine ⟨List.mem_finRange _, decide_eq_true ?_⟩
    rw [hy]
    exact ⟨fun e => hxy (hinj e),he2⟩
  simpa only [List.length_map] using List.Nodup.length_le_of_subset ndm sub

theorem transfer {n : Nat} (K : Ops n) (f h : Fin n → Fin n)
    (inv : ∀ x d, K.sub x (K.sub x d) = d)
    (v : Fin n × Fin n) (eqv : affineNecessary K f h) :
    ∃ w, (reps K f v).length ≤ (reps K h w).length := by
  rcases eqv with ⟨phi,L,hinj,hl⟩
  exact ⟨L v, transferAlong K f h inv phi L hinj hl v⟩

def strongAffineNecessary {n : Nat} (K : Ops n) (f h : Fin n → Fin n) : Prop :=
  ∃ (phi : Fin n → Fin n) (L : (Fin n × Fin n) → (Fin n × Fin n)),
    Function.Injective phi ∧ Function.Injective L ∧
    ∀ x y, delta K h (phi x) (phi y) = L (delta K f x y)

theorem highCountObstruction {n : Nat} (K : Ops n) (f h : Fin n → Fin n)
    (inv : ∀ x d, K.sub x (K.sub x d) = d) (k : Nat)
    (vs ws : List (Fin n × Fin n)) (nd : vs.Nodup) (hs : ws.length < vs.length)
    (large : ∀ a b, (a,b) ∈ vs → k ≤ (reps K f (a,b)).length)
    (cover : ∀ a b, k ≤ (reps K h (a,b)).length → (a,b) ∈ ws) :
    ¬ strongAffineNecessary K f h := by
  rintro ⟨phi,L,hinj,linj,hl⟩
  have ndm : (vs.map L).Nodup := List.Pairwise.map L (fun _ _ hne e => hne (linj e)) nd
  have sub : vs.map L ⊆ ws := by
    intro z hz
    obtain ⟨⟨a,b⟩,hab,rfl⟩ := List.mem_map.mp hz
    have H := Nat.le_trans (large a b hab) (transferAlong K f h inv phi L hinj hl (a,b))
    exact cover (L (a,b)).1 (L (a,b)).2 H
  have H := List.Nodup.length_le_of_subset ndm sub
  rw [List.length_map] at H
  exact Nat.not_lt_of_ge H hs

theorem obstruction {n : Nat} (K : Ops n) (f h : Fin n → Fin n)
    (inv : ∀ x d, K.sub x (K.sub x d) = d) (v : Fin n × Fin n) (k : Nat)
    (high : k < (reps K f v).length) (low : ∀ a b, (reps K h (a,b)).length ≤ k) :
    ¬ affineNecessary K f h := by
  intro eqv
  obtain ⟨⟨a,b⟩,hle⟩ := transfer K f h inv v eqv
  exact Nat.not_lt_of_ge (Nat.le_trans hle (low a b)) high

def f7 := tab K7 [0,4,4,3,5,4,1]
def h7 := tab K7 [0,5,2,2,2,3,1]
theorem small7 : swapEquiv K7 f7 h7 ∧ ¬ strongAffineNecessary K7 f7 h7 := by
  refine ⟨by unfold swapEquiv; decide, ?_⟩
  exact highCountObstruction _ _ _ (by decide) 3 [(2,3),(1,6),(6,1),(5,4)] [(2,4),(5,3)]
    (by decide) (by decide) (by decide) (by decide)

-- The first graph below is always the one with the larger maximum difference multiplicity.
def f8 := tab K8 [0,5,4,5,6,3,6,3]
def h8 := tab K8 [0,3,2,6,6,7,2,3]
def f9 := tab K9 [0,3,1,5,4,3,2,3,6]
def h9 := tab K9 [0,5,1,2,6,4,6,3,6]
def f11 := tab K11 [0,3,4,2,5,3,3,5,8,4,1]
def h11 := tab K11 [0,7,4,9,4,3,3,6,9,4,1]
def f25 := tab K25 [0,2,12,4,1,3,6,22,7,19,2,23,16,11,8,2,8,11,16,23,3,19,7,22,14]
def h25 := tab K25 [0,17,4,3,1,3,14,22,7,19,2,23,16,11,8,2,8,21,16,23,3,19,7,22,14]
def f27 := tab K27 [0,15,1,9,16,13,9,13,16,15,7,25,22,11,8,5,12,6,15,19,7,20,6,12,22,8,11]
def h27 := tab K27 [0,3,1,24,16,13,9,13,8,15,7,25,22,11,8,20,12,6,15,25,7,20,6,12,22,8,11]
theorem small8 : swapEquiv K8 f8 h8 ∧ ¬ affineNecessary K8 f8 h8 := by
  refine ⟨by unfold swapEquiv; decide, obstruction _ _ _ (by decide) (1,5) 4 (by decide) (by decide)⟩
theorem small9 : swapEquiv K9 f9 h9 ∧ ¬ affineNecessary K9 f9 h9 := by
  refine ⟨by unfold swapEquiv; decide, obstruction _ _ _ (by decide) (1,2) 3 (by decide) (by decide)⟩
theorem small11 : swapEquiv K11 f11 h11 ∧ ¬ affineNecessary K11 f11 h11 := by
  refine ⟨by unfold swapEquiv; decide, obstruction _ _ _ (by decide) (10,8) 2 (by decide) (by decide)⟩
theorem small25 : swapEquiv K25 f25 h25 ∧ ¬ affineNecessary K25 f25 h25 := by
  refine ⟨by unfold swapEquiv; decide, obstruction _ _ _ (by decide) (23,20) 3 (by decide) (by decide)⟩
theorem small27 : swapEquiv K27 f27 h27 ∧ ¬ affineNecessary K27 f27 h27 := by
  refine ⟨by unfold swapEquiv; decide, obstruction _ _ _ (by decide) (4,6) 3 (by decide) (by decide)⟩
#print axioms transferAlong
#print axioms highCountObstruction
#print axioms small7
#print axioms transfer
#print axioms obstruction
#print axioms small8
#print axioms small9
#print axioms small11
#print axioms small25
#print axioms small27
-- Exhaust all normalized swaps over the four fields of order < 7.
def inv {n : Nat} (K : Ops n) (x : Fin n) : Fin n :=
  ((List.finRange n).find? fun y => K.mul x y == K.one).getD K.zero
def sf {n : Nat} (K : Ops n) (l : List (Fin n)) (x : Fin n) : Fin n := K.mul x (tab K l x)
def sh {n : Nat} (K : Ops n) (l : List (Fin n)) (u : Fin n) : Fin n :=
  if u = K.zero then K.zero else
    let x := ((List.finRange n).find? fun x => K.mul u (tab K l x) == K.one).getD K.zero
    inv K (sf K l x)
structure EA (n : Nat) where
  a : Fin n
  c : Fin n
  d : Fin n
  e : Fin n
  k : Fin n

def idEA {n : Nat} (K : Ops n) : EA n := ⟨K.one,K.zero,K.one,K.zero,K.zero⟩
def eaGraph {n : Nat} (K : Ops n) (f h : Fin n → Fin n) (w : EA n) : Prop :=
  w.a ≠ K.zero ∧ w.d ≠ K.zero ∧
  ∀ x, h (K.add (K.mul w.a x) w.e) = K.add (K.add (K.mul w.c x) (K.mul w.d (f x))) w.k

def w4 (a b c : Fin 4) : EA 4 :=
  match a.val,b.val,c.val with
  | 2,1,3 => ⟨1,0,2,0,0⟩
  | 3,2,1 => ⟨1,0,3,0,0⟩
  | _,_,_ => idEA K4

def w5 (a b c d : Fin 5) : EA 5 :=
  match a.val,b.val,c.val,d.val with
  | 1,2,4,3 => ⟨2,1,4,2,3⟩
  | 1,4,3,2 => ⟨2,0,4,0,0⟩
  | 2,1,3,4 => ⟨2,4,4,3,3⟩
  | 2,1,4,3 => ⟨1,0,4,0,0⟩
  | 2,3,4,1 => ⟨2,3,4,4,3⟩
  | 2,4,3,1 => ⟨1,3,1,1,4⟩
  | 3,2,1,4 => ⟨2,0,4,0,0⟩
  | 3,2,4,1 => ⟨1,1,1,3,4⟩
  | 3,4,1,2 => ⟨1,0,4,0,0⟩
  | 3,4,2,1 => ⟨2,0,4,0,0⟩
  | 4,1,2,3 => ⟨2,2,4,1,3⟩
  | 4,1,3,2 => ⟨1,4,1,2,4⟩
  | 4,2,1,3 => ⟨1,2,1,4,4⟩
  | 4,3,1,2 => ⟨2,0,4,0,0⟩
  | _,_,_,_ => idEA K5

theorem all2 : ∀ a : Fin 2, ([0,a] : List (Fin 2)).Nodup →
    swapEquiv K2 (sf K2 [0,a]) (sh K2 [0,a]) ∧ eaGraph K2 (sf K2 [0,a]) (sh K2 [0,a]) (idEA K2) := by
  unfold swapEquiv eaGraph; decide
theorem all3 : ∀ a b : Fin 3, ([0,a,b] : List (Fin 3)).Nodup →
    swapEquiv K3 (sf K3 [0,a,b]) (sh K3 [0,a,b]) ∧ eaGraph K3 (sf K3 [0,a,b]) (sh K3 [0,a,b]) (idEA K3) := by
  unfold swapEquiv eaGraph; decide
theorem all4 : ∀ a b c : Fin 4, ([0,a,b,c] : List (Fin 4)).Nodup →
    swapEquiv K4 (sf K4 [0,a,b,c]) (sh K4 [0,a,b,c]) ∧ eaGraph K4 (sf K4 [0,a,b,c]) (sh K4 [0,a,b,c]) (w4 a b c) := by
  unfold swapEquiv eaGraph; decide
theorem all5 : ∀ a b c d : Fin 5, ([0,a,b,c,d] : List (Fin 5)).Nodup →
    swapEquiv K5 (sf K5 [0,a,b,c,d]) (sh K5 [0,a,b,c,d]) ∧ eaGraph K5 (sf K5 [0,a,b,c,d]) (sh K5 [0,a,b,c,d]) (w5 a b c d) := by
  unfold swapEquiv eaGraph; decide
#print axioms all2
#print axioms all3
#print axioms all4
#print axioms all5
end CCZAllFields98
