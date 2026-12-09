import Std
namespace FK65Finite7
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Carry-free multiplication followed by polynomial long division.
def rawLoop (a : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | f+1, b => if b = 0 then 0 else
      (if b.testBit 0 then a else 0) ^^^ (rawLoop a f (b >>> 1) <<< 1)
def raw (a b : Nat) := rawLoop a (b.log2+1) b

def remLoop (p : Nat) : Nat → Nat → Nat
  | 0, a => a
  | f+1, a => if a = 0 || a.log2 < p.log2 then a else
      remLoop p f (a ^^^ (p <<< (a.log2-p.log2)))
def rem (a p : Nat) := remLoop p (a.log2+1) a

def mul (p a b : Nat) := rem (raw a b) p

def powerLoop (p a : Nat) : Nat → Nat → Nat
  | 0, _ => 1
  | f+1, n => if n = 0 then 1 else
      let b := powerLoop p a f (n >>> 1)
      let c := mul p b b
      if n.testBit 0 then mul p c a else c
def power (p a n : Nat) := powerLoop p a (n.log2+1) n

def gcdLoop : Nat → Nat → Nat → Nat
  | 0,a,_ => a
  | f+1,a,b => if b=0 then a else gcdLoop f b (rem a b)
def gcd (a b : Nat) := gcdLoop (a.log2+2) a b

def rabin (p : Nat) (primeFactors : List Nat) : Bool :=
  power p 2 (2^p.log2) == 2 &&
  primeFactors.all (fun l => gcd p (power p 2 (2^(p.log2/l)) ^^^ 2) == 1)

-- Evaluates the displayed source polynomial, before the final q-Frobenius.
def trace (p q : Nat) : Nat → Nat → Nat
  | 0,_ => 0
  | e+1,x => x ^^^ trace p q e (power p x q)
def source (e d r p x : Nat) : Nat :=
  let q := 2^r
  let t := trace p q e x
  let y := (List.range (e-1)).foldl (fun x _ => power p x q) x
  let w := x ^^^ power p x q
  let c := if w=0 then 0 else power p w ((q-2)%(2^d-1))
  y ^^^ mul p (mul p (t ^^^ x) (t ^^^ y)) c

def collision (e d r p a b z : Nat) : Bool :=
  p.log2 == d && (e*r)%d == 0 && a < b && b < 2^d &&
  source e d r p a == source e d r p b &&
  power p (source e d r p a) (2^r) == z

-- Literal defining identity for n=4387, q=4.  The bitset of
-- sum_a (T+a)^n has exponents n-i for nonzero i subset n, 3|i.
def gExps : List Nat := [1,4,16,34,40,130,136,256,259,262,265,268,274,280,322,328,1024,1027,1030,1033,1036,1042,1048,1090,1096]
def polyOf (es : List Nat) : Nat := es.foldl (fun a e => a ^^^ (1 <<< e)) 0

def substMonomial (n : Nat) : Nat :=
  (List.range (n.log2+1)).foldl (fun a j =>
    if n.testBit j then (a <<< (4*2^j)) ^^^ (a <<< (2^j)) else a) 1

def submasks (n : Nat) : List Nat :=
  (List.range (n.log2+1)).foldl (fun l j => if n.testBit j then l ++ l.map (fun x => x+2^j) else l) [0]

def sourceSum (n : Nat) : Nat :=
  (submasks n).foldl (fun a i =>
    if i != 0 && i % 3 == 0 && i &&& n == i then a ^^^ (1 <<< (n-i)) else a) 0

theorem literal_source : gExps.foldl (fun a i => a ^^^ substMonomial i) 0 = sourceSum 4387 := by decide

-- Modulo X^1024+X, the source polynomial is y+(T+x)(T+y)(x+x^4)^2.
def t45 : Nat := polyOf [1,4,16,64,256]
def y45 : Nat := 1 <<< 256
def x45 : Nat := 1 <<< 1
def w45 : Nat := polyOf [1,4]
theorem literal_trace_formula : rem (polyOf gExps) (polyOf [1024,1]) = rem (y45 ^^^ raw (raw (t45 ^^^ x45) (t45 ^^^ y45)) (raw w45 w45)) (polyOf [1024,1]) := by decide

theorem irred_11 : rabin 11 [3] = true := by decide
theorem irred_19 : rabin 19 [2] = true := by decide
theorem irred_37 : rabin 37 [5] = true := by decide
theorem irred_131 : rabin 131 [7] = true := by decide
theorem irred_283 : rabin 283 [2] = true := by decide
theorem irred_515 : rabin 515 [3] = true := by decide
theorem irred_1153 : rabin 1153 [2, 5] = true := by decide
theorem irred_2053 : rabin 2053 [11] = true := by decide
theorem irred_8219 : rabin 8219 [13] = true := by decide
theorem irred_32771 : rabin 32771 [3, 5] = true := by decide
theorem irred_65579 : rabin 65579 [2] = true := by decide
theorem irred_1048585 : rabin 1048585 [2, 5] = true := by decide
theorem irred_33554441 : rabin 33554441 [5] = true := by decide
theorem irred_134217767 : rabin 134217767 [3] = true := by decide
theorem irred_4294967437 : rabin 4294967437 [2] = true := by decide
theorem c_4_4_1 : collision 4 4 1 19 6 8 7 = true := by decide
theorem c_5_5_3 : collision 5 5 3 37 11 12 24 = true := by decide
theorem c_7_7_2 : collision 7 7 2 131 17 28 119 = true := by decide
theorem c_9_9_4 : collision 9 9 4 515 24 38 307 = true := by decide
theorem c_10_5_4 : collision 10 5 4 37 6 18 31 = true := by decide
theorem c_11_11_1 : collision 11 11 1 2053 19 164 593 = true := by decide
theorem c_13_13_12 : collision 13 13 12 8219 35 94 5377 = true := by decide
theorem cover_4 (k : Nat) (h : k % 4 ≠ 1 ∧ k % 4 ≠ 3 ∧ k % 8 ≠ 2 ∧ k % 8 ≠ 6 ∧ k % 16 ≠ 4 ∧ k % 16 ≠ 12 ∧ k % 32 ≠ 8 ∧ k % 32 ≠ 24) : k % 16 = 0 := by omega
theorem cover_5 (k : Nat) (h : k % 5 ≠ 1 ∧ k % 5 ≠ 3 ∧ k % 5 ≠ 4 ∧ k % 15 ≠ 12 ∧ k % 20 ≠ 12 ∧ k % 25 ≠ 5 ∧ k % 25 ≠ 10 ∧ k % 25 ≠ 15 ∧ k % 25 ≠ 20) : k % 25 = 0 ∨ (k % 5 = 2 ∧ k % 3 ≠ 0 ∧ k % 4 ≠ 0) := by omega
theorem cover_7 (k : Nat) (h : k % 7 ≠ 1 ∧ k % 7 ≠ 2 ∧ k % 7 ≠ 3 ∧ k % 7 ≠ 4 ∧ k % 7 ≠ 5 ∧ k % 7 ≠ 6) : k % 7 = 0 := by omega
theorem cover_8 (k : Nat) (h : k % 8 ≠ 1 ∧ k % 8 ≠ 2 ∧ k % 8 ≠ 3 ∧ k % 8 ≠ 5 ∧ k % 8 ≠ 6 ∧ k % 8 ≠ 7 ∧ k % 16 ≠ 4 ∧ k % 16 ≠ 12 ∧ k % 32 ≠ 8 ∧ k % 32 ≠ 24) : k % 16 = 0 := by omega
theorem cover_9 (k : Nat) (h : k % 9 ≠ 1 ∧ k % 9 ≠ 2 ∧ k % 9 ≠ 4 ∧ k % 9 ≠ 5 ∧ k % 9 ≠ 7 ∧ k % 9 ≠ 8 ∧ k % 27 ≠ 3 ∧ k % 27 ≠ 6 ∧ k % 27 ≠ 12 ∧ k % 27 ≠ 15 ∧ k % 27 ≠ 21 ∧ k % 27 ≠ 24) : k % 9 = 0 := by omega
theorem cover_10 (k : Nat) (h : k % 5 ≠ 1 ∧ k % 5 ≠ 2 ∧ k % 5 ≠ 3 ∧ k % 5 ≠ 4 ∧ k % 25 ≠ 5 ∧ k % 25 ≠ 10 ∧ k % 25 ≠ 15 ∧ k % 25 ≠ 20) : k % 25 = 0 := by omega
theorem cover_11 (k : Nat) (h : k % 11 ≠ 1 ∧ k % 11 ≠ 2 ∧ k % 11 ≠ 3 ∧ k % 11 ≠ 4 ∧ k % 11 ≠ 5 ∧ k % 11 ≠ 6 ∧ k % 11 ≠ 7 ∧ k % 11 ≠ 8 ∧ k % 11 ≠ 9 ∧ k % 11 ≠ 10) : k % 11 = 0 := by omega
theorem cover_13 (k : Nat) (h : k % 13 ≠ 1 ∧ k % 13 ≠ 2 ∧ k % 13 ≠ 3 ∧ k % 13 ≠ 4 ∧ k % 13 ≠ 5 ∧ k % 13 ≠ 6 ∧ k % 13 ≠ 7 ∧ k % 13 ≠ 8 ∧ k % 13 ≠ 9 ∧ k % 13 ≠ 10 ∧ k % 13 ≠ 11 ∧ k % 13 ≠ 12) : k % 13 = 0 := by omega

-- Assembly is conditional on the explicitly stated analytic and transfer results.
theorem classify (perm : Nat → Nat → Prop)
    (pos : perm 2 5)
    (large : ∀ k e, k ≥ 2 → (e ≥ 14 ∨ e=12) → ¬ perm k e)
    (evenSmall : ∀ k e, k ≥ 2 → (e=4 ∨ e=6 ∨ e=8 ∨ e=10) → ¬ perm k e)
    (r5 : ∀ k, perm k 5 → k % 25=0 ∨ (k%5=2 ∧ k%3≠0 ∧ k%4≠0))
    (t5 : ∀ k ≥ 7, ¬ perm k 5)
    (r7 : ∀ k, perm k 7 → k%7=0) (t7 : ∀ k ≥ 7, ¬ perm k 7)
    (r9 : ∀ k, perm k 9 → k%9=0) (b9 : ¬ perm 9 9)
    (t9 : ∀ k ≥ 13, k%3≠1 → ¬ perm k 9)
    (r11 : ∀ k, perm k 11 → k%11=0) (b11 : ¬ perm 11 11)
    (t11 : ∀ k ≥ 15, ¬ perm k 11)
    (r13 : ∀ k, perm k 13 → k%13=0) (b13 : ¬ perm 13 13)
    (t13 : ∀ k ≥ 15, ¬ perm k 13)
    (k e : Nat) (hk : k ≥ 2) (he : e > 3) : perm k e ↔ k=2 ∧ e=5 := by
  constructor
  · intro hp
    have hL : ¬ (e≥14 ∨ e=12) := fun h => large k e hk h hp
    have hE : ¬ (e=4 ∨ e=6 ∨ e=8 ∨ e=10) := fun h => evenSmall k e hk h hp
    have casesE : e=5 ∨ e=7 ∨ e=9 ∨ e=11 ∨ e=13 := by omega
    rcases casesE with h | h | h | h | h
    · subst e
      have hr := r5 k hp
      have ht : k < 7 := by
        by_cases hn : k ≥ 7
        · exact False.elim (t5 k hn hp)
        · omega
      omega
    · subst e
      have hr := r7 k hp
      exact False.elim (t7 k (by omega) hp)
    · subst e
      have hr := r9 k hp
      by_cases h : k=9
      · subst k; exact False.elim (b9 hp)
      · exact False.elim (t9 k (by omega) (by omega) hp)
    · subst e
      have hr := r11 k hp
      by_cases h : k=11
      · subst k; exact False.elim (b11 hp)
      · exact False.elim (t11 k (by omega) hp)
    · subst e
      have hr := r13 k hp
      by_cases h : k=13
      · subst k; exact False.elim (b13 hp)
      · exact False.elim (t13 k (by omega) hp)
  · rintro ⟨rfl,rfl⟩; exact pos

#print axioms literal_source
#print axioms literal_trace_formula
#print axioms irred_11
#print axioms irred_19
#print axioms irred_37
#print axioms irred_131
#print axioms irred_283
#print axioms irred_515
#print axioms irred_1153
#print axioms irred_2053
#print axioms irred_8219
#print axioms irred_32771
#print axioms irred_65579
#print axioms irred_1048585
#print axioms irred_33554441
#print axioms irred_134217767
#print axioms irred_4294967437
#print axioms c_4_4_1
#print axioms c_5_5_3
#print axioms c_7_7_2
#print axioms c_9_9_4
#print axioms c_10_5_4
#print axioms c_11_11_1
#print axioms c_13_13_12
#print axioms cover_4
#print axioms cover_5
#print axioms cover_7
#print axioms cover_8
#print axioms cover_9
#print axioms cover_10
#print axioms cover_11
#print axioms cover_13
#print axioms classify
end FK65Finite7
