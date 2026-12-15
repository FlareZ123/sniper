import Std

namespace TripleSector133

def pat55 (n : Nat) : Nat :=
  match n % 4 with
  | 0 => 3
  | 1 => 1
  | 2 => 7
  | _ => 5

def comb55 (a : Nat → Nat) (n : Nat) : Nat :=
  a (n-1) + 3*a (n-2) + a (n-3) + 6*a (n-4) +
  4*a (n-6) + 4*a (n-7)

def pat165 (n : Nat) : Nat := if n%8=3 ∨ n%8=5 then 9 else 1

def comb165 (a : Nat → Nat) (n : Nat) : Nat :=
  5*a (n-1) + 10*a (n-2) + 8*a (n-3) + 4*a (n-4) +
  4*a (n-5) + 8*a (n-6) + 8*a (n-7) + 6*a (n-8) +
  14*a (n-9) + 12*a (n-10) + 8*a (n-11) + 12*a (n-12) +
  12*a (n-13) + 8*a (n-14) + 8*a (n-15) + a (n-16) +
  5*a (n-17) + 10*a (n-18) + 8*a (n-20) + 8*a (n-21)

theorem pat55_sub (n i : Nat) (hn : 7 ≤ n) (hi : i ≤ 7) :
    pat55 (n-i) = pat55 (8+n%4-i) := by
  have h : (n-i)%4 = (8+n%4-i)%4 := by omega
  simp [pat55, h]

theorem pat165_sub (n i : Nat) (hn : 21 ≤ n) (hi : i ≤ 21) :
    pat165 (n-i) = pat165 (24+n%8-i) := by
  have h : (n-i)%8 = (24+n%8-i)%8 := by omega
  simp [pat165, h]

theorem pat55_rec (n : Nat) (hn : 7 ≤ n) :
    (comb55 pat55 n + pat55 n)%8 = 0 := by
  have h (i : Nat) (hi : i ≤ 7) := pat55_sub n i hn hi
  have hs : comb55 pat55 n = comb55 pat55 (8+n%4) := by
    simp only [comb55, h 1 (by decide), h 2 (by decide), h 3 (by decide),
      h 4 (by decide), h 6 (by decide), h 7 (by decide)]
  have hp : pat55 n = pat55 (8+n%4) := by simpa using h 0 (by decide)
  rw [hs, hp]
  exact (show ∀ r : Fin 4, (comb55 pat55 (8+r.val)+pat55 (8+r.val))%8=0 from by decide) ⟨n%4, by omega⟩

theorem pat165_rec (n : Nat) (hn : 21 ≤ n) :
    (comb165 pat165 n + pat165 n)%16 = 0 := by
  have h (i : Nat) (hi : i ≤ 21) := pat165_sub n i hn hi
  have hs : comb165 pat165 n = comb165 pat165 (24+n%8) := by
    simp only [comb165, h 1 (by decide), h 2 (by decide), h 3 (by decide),
      h 4 (by decide), h 5 (by decide), h 6 (by decide), h 7 (by decide),
      h 8 (by decide), h 9 (by decide), h 10 (by decide), h 11 (by decide),
      h 12 (by decide), h 13 (by decide), h 14 (by decide), h 15 (by decide),
      h 16 (by decide), h 17 (by decide), h 18 (by decide), h 20 (by decide), h 21 (by decide)]
  have hp : pat165 n = pat165 (24+n%8) := by simpa using h 0 (by decide)
  rw [hs, hp]
  exact (show ∀ r : Fin 8, (comb165 pat165 (24+r.val)+pat165 (24+r.val))%16=0 from by decide) ⟨n%8, by omega⟩

theorem trace55_pattern (a : Nat → Nat)
    (hinit : ∀ n, 3 ≤ n → n < 11 → a n = pat55 n)
    (hrec : ∀ n, 11 ≤ n → a n < 8 ∧ (comb55 a n + a n)%8=0) :
    ∀ n, 3 ≤ n → a n = pat55 n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hlt : n < 11
    · exact hinit n hn hlt
    · have h (i : Nat) (hi : 1 ≤ i ∧ i ≤ 7) : a (n-i) = pat55 (n-i) :=
        ih (n-i) (by omega) (by omega)
      have hc : comb55 a n = comb55 pat55 n := by
        simp only [comb55, h 1 (by decide), h 2 (by decide), h 3 (by decide),
          h 4 (by decide), h 6 (by decide), h 7 (by decide)]
      have hr := hrec n (by omega)
      have hp := pat55_rec n (by omega)
      have hb : pat55 n < 8 := by
        unfold pat55
        split <;> omega
      omega

theorem trace165_pattern (a : Nat → Nat)
    (hinit : ∀ n, 4 ≤ n → n < 43 → a n = pat165 n)
    (hrec : ∀ n, 43 ≤ n → a n < 16 ∧ (comb165 a n + a n)%16=0) :
    ∀ n, 4 ≤ n → a n = pat165 n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hlt : n < 43
    · exact hinit n hn hlt
    · have h (i : Nat) (hi : 1 ≤ i ∧ i ≤ 21) : a (n-i) = pat165 (n-i) :=
        ih (n-i) (by omega) (by omega)
      have hc : comb165 a n = comb165 pat165 n := by
        simp only [comb165, h 1 (by decide), h 2 (by decide), h 3 (by decide),
          h 4 (by decide), h 5 (by decide), h 6 (by decide), h 7 (by decide),
          h 8 (by decide), h 9 (by decide), h 10 (by decide), h 11 (by decide),
          h 12 (by decide), h 13 (by decide), h 14 (by decide), h 15 (by decide),
          h 16 (by decide), h 17 (by decide), h 18 (by decide), h 20 (by decide), h 21 (by decide)]
      have hr := hrec n (by omega)
      have hp := pat165_rec n (by omega)
      have hb : pat165 n < 16 := by unfold pat165; split <;> omega
      omega

-- The first three pairwise marginals and the +++ cell uniquely determine all cells.
theorem xor_zero : ∀ (u v : Fin 2), u+v=0 → v=u := by decide
theorem xor_solve : ∀ (u v w : Fin 2), u+v=w → v=u+w := by decide
theorem xor_assoc : ∀ (u v w : Fin 2), u+(v+w)=u+v+w := by decide
theorem xor_twice : ∀ (u v : Fin 2), u+v+v=u := by decide

theorem tensor (s a c x001 x010 x011 x100 x101 x110 x111 : Fin 2)
    (h001 : c+x001=0) (h010 : c+x010=0) (h100 : c+x100=a+s)
    (h011 : x010+x011=s) (h101 : x100+x101=s)
    (h110 : x100+x110=0) (h111 : x110+x111=0) :
    x001=c ∧ x010=c ∧ x011=c+s ∧ x100=c+a+s ∧
    x101=c+a ∧ x110=c+a+s ∧ x111=c+a+s := by
  have e1 := xor_zero c x001 h001
  have e2 := xor_zero c x010 h010
  have e3 := xor_solve x010 x011 s h011
  have e4 := xor_solve c x100 (a+s) h100
  have e5 := xor_solve x100 x101 s h101
  have e6 := xor_zero x100 x110 h110
  have e7 := xor_zero x110 x111 h111
  rw [e2] at e3
  rw [xor_assoc] at e4
  rw [e4, xor_twice] at e5
  rw [e4] at e6
  rw [e6] at e7
  exact ⟨e1,e2,e3,e4,e5,e6,e7⟩

#print axioms pat55_rec
#print axioms pat165_rec
#print axioms trace55_pattern
#print axioms trace165_pattern
#print axioms tensor
end TripleSector133
