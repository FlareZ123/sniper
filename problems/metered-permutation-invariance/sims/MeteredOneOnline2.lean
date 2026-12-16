import Std

namespace MeteredOneOnline2

-- All queues are newest first; the empty target is represented by 0.
def swap (a b p : Nat) : Nat :=
  if p = a then b else if p = b then a else p

theorem swap_involutive (a b p : Nat) : swap a b (swap a b p) = p := by
  by_cases hab : a = b
  · subst b
    by_cases h : p = a <;> simp [swap, h]
  · by_cases ha : p = a
    · subst p
      simp [swap, Ne.symm hab]
    · by_cases hb : p = b
      · subst p
        simp [swap, ha]
      · simp [swap, ha, hb]

def perm (a : Nat) (q : List Nat) (p : Nat) : Nat :=
  match q with
  | [] => p
  | b :: bs => if a ∈ b :: bs then p else swap a b p

theorem perm_involutive (a p : Nat) (q : List Nat) : perm a q (perm a q p) = p := by
  cases q with
  | nil => rfl
  | cons b bs =>
    by_cases h : a ∈ b :: bs
    · simp [perm, h]
    · simp [perm, h, swap_involutive]

def onePark (a p : Nat) : Nat := if p = a then a+1 else p

def Good (n a : Nat) (q : List Nat) : Prop :=
  (∀ x ∈ q, 0 < x ∧ x ≤ n) ∧
  match q with
  | [] => a = 0
  | b :: bs => 0 < a ∧ a ≤ n ∧ (a ∈ b :: bs ∨ a ≤ b)

-- The one-step inequality uses only validity of the source parking site,
-- not any probabilistic assumption or any extra structure of greedy parking.
theorem local_step {n a b p y : Nat} {bs : List Nat}
    (ha : 0 < a ∧ a ≤ n) (hb : 0 < b ∧ b ≤ n)
    (hr : a ∈ b :: bs ∨ a ≤ b) (hp : 0 < p) (hpy : p ≤ y)
    (hyn : y ≤ n) (hy : y ∉ b :: bs) :
    let p' := perm a (b :: bs) p
    let u := onePark a p'
    0 < p' ∧ p' ≤ n ∧ 0 < u ∧ u ≤ n ∧ (u ≤ y ∨ u = b) := by
  dsimp only
  by_cases hmem : a ∈ b :: bs
  · have hm : perm a (b :: bs) p = p := by simp [perm, hmem]
    rw [hm]
    by_cases he : p = a
    · subst p
      have hyne : y ≠ a := fun e => hy (e ▸ hmem)
      rw [show onePark a a = a+1 by simp [onePark]]
      exact ⟨ha.1, ha.2, by omega, by omega, Or.inl (by omega)⟩
    · rw [show onePark a p = p by simp [onePark, he]]
      exact ⟨hp, by omega, hp, by omega, Or.inl hpy⟩
  · have hab : a < b := by
      have hle := hr.resolve_left hmem
      have hne : a ≠ b := fun e => hmem (by simp [e])
      omega
    have hm : perm a (b :: bs) p = swap a b p := by simp [perm, hmem]
    rw [hm]
    by_cases he : p = a
    · subst p
      have hba : b ≠ a := by omega
      rw [show swap a b a = b by simp [swap], show onePark a b = b by simp [onePark,hba]]
      exact ⟨hb.1, hb.2, hb.1, hb.2, Or.inr rfl⟩
    · by_cases hf : p = b
      · subst p
        have hyne : y ≠ b := fun e => hy (by simp [e])
        rw [show swap a b b = a by simp [swap,he], show onePark a a = a+1 by simp [onePark]]
        exact ⟨ha.1, ha.2, by omega, by omega, Or.inl (by omega)⟩
      · rw [show swap a b p = p by simp [swap,he,hf], show onePark a p = p by simp [onePark,he]]
        exact ⟨hp, by omega, hp, by omega, Or.inl hpy⟩

-- Literal greedy parking: scan all sites from the positive preference up to n.
def park (n : Nat) (q : List Nat) (p : Nat) : Option Nat :=
  if p = 0 then none else (List.range' p (n+1-p)).find? (fun x => !q.contains x)

theorem park_spec {n p y : Nat} {q : List Nat} (h : park n q p = some y) :
    0 < p ∧ p ≤ y ∧ y ≤ n ∧ y ∉ q := by
  unfold park at h
  split at h
  · contradiction
  · rename_i hp
    obtain ⟨hfree, as, bs, he, _⟩ := List.find?_eq_some_iff_append.mp h
    have hm : y ∈ List.range' p (n+1-p) := by rw [he]; simp
    obtain ⟨i, hi, heq⟩ := List.mem_range'.mp hm
    simp at heq
    have hfree' : y ∉ q := by simpa using hfree
    exact ⟨by omega, by omega, by omega, hfree'⟩

def nextQ (s : Nat) (q : List Nat) (y : Nat) : List Nat := (y :: q).take s

theorem coupled_step {n s a p y : Nat} {q : List Nat} (hs : 2 ≤ s)
    (hg : Good n a q) (h : park n q p = some y) :
    let p' := perm a q p
    let u := onePark a p'
    0 < p' ∧ p' ≤ n ∧ 0 < u ∧ u ≤ n ∧ Good n u (nextQ s q y) := by
  obtain ⟨hp, hpy, hyn, hy⟩ := park_spec h
  have hypos : 0 < y := by omega
  obtain ⟨k, rfl⟩ : ∃ k, s = k + 2 := ⟨s-2, by omega⟩
  cases q with
  | nil =>
    have ha : a = 0 := hg.2
    subst a
    dsimp only
    rw [show perm 0 [] p = p from rfl, show onePark 0 p = p by simp [onePark, Nat.ne_of_gt hp]]
    have hq : nextQ (k+2) [] y = [y] := by simp [nextQ, List.take]
    rw [hq]
    refine ⟨hp, by omega, hp, by omega, ?_⟩
    simp only [Good, List.mem_singleton]
    exact ⟨fun x hx => hx ▸ ⟨hypos,hyn⟩, hp, by omega, Or.inr hpy⟩
  | cons b bs =>
    obtain ⟨hvalid, ha, han, hr⟩ := hg
    have hb := hvalid b (by simp)
    obtain ⟨hp', hpn', hu, hun, hrel⟩ := local_step ⟨ha, han⟩ hb hr hp hpy hyn hy
    refine ⟨hp',hpn',hu,hun,?_⟩
    have hq : nextQ (k+2) (b::bs) y = y::b::bs.take k := by simp [nextQ, List.take]
    rw [hq]
    refine ⟨?_, hu,hun,?_⟩
    · intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | rfl | hx
      · exact ⟨hypos,hyn⟩
      · exact hb
      · exact hvalid x (List.mem_cons.mpr (Or.inr (List.mem_of_mem_take hx)))
    · rcases hrel with hle | heq
      · exact Or.inr hle
      · exact Or.inl (by rw [heq]; simp)

-- The two recursively defined operations are deterministic and inverse on
-- successful source words; the target's one-slot greedy semantics is explicit.
def srcSuccess (n s : Nat) (q : List Nat) : List Nat → Prop
  | [] => True
  | p :: ps => ∃ y, park n q p = some y ∧ srcSuccess n s (nextQ s q y) ps

def oneSuccess (n a : Nat) : List Nat → Prop
  | [] => True
  | p :: ps => 0 < p ∧ p ≤ n ∧ onePark a p ≤ n ∧ oneSuccess n (onePark a p) ps

def encode (n s : Nat) (q : List Nat) (a : Nat) : List Nat → Option (List Nat)
  | [] => some []
  | p :: ps =>
    match park n q p with
    | none => none
    | some y =>
      let p' := perm a q p
      (encode n s (nextQ s q y) (onePark a p') ps).map (p' :: ·)

def decode (n s : Nat) (q : List Nat) (a : Nat) : List Nat → Option (List Nat)
  | [] => some []
  | p' :: ps =>
    let p := perm a q p'
    match park n q p with
    | none => none
    | some y =>
      (decode n s (nextQ s q y) (onePark a p') ps).map (p :: ·)

theorem encode_correct (n s : Nat) (hs : 2 ≤ s) (w : List Nat)
    (q : List Nat) (a : Nat) (hg : Good n a q) (h : srcSuccess n s q w) :
    ∃ v, encode n s q a w = some v ∧ oneSuccess n a v ∧
      v.length = w.length ∧ decode n s q a v = some w := by
  induction w generalizing q a with
  | nil => exact ⟨[], rfl, trivial, rfl, rfl⟩
  | cons p ps ih =>
    obtain ⟨y, hy, hps⟩ := h
    obtain ⟨hp', hpn', _, hun, hg'⟩ := coupled_step hs hg hy
    obtain ⟨v, hv, hvs, hlen, hd⟩ := ih (nextQ s q y) (onePark a (perm a q p)) hg' hps
    refine ⟨perm a q p :: v, ?_, ?_, by simp [hlen], ?_⟩
    · simp [encode, hy, hv]
    · exact ⟨hp',hpn',hun,hvs⟩
    · simp [decode, perm_involutive, hy, hd]

theorem empty_good (n : Nat) : Good n 0 [] := by simp [Good]

theorem empty_encode_correct (n s : Nat) (hs : 2 ≤ s) (w : List Nat)
    (h : srcSuccess n s [] w) :
    ∃ v, encode n s [] 0 w = some v ∧ oneSuccess n 0 v ∧
      v.length = w.length ∧ decode n s [] 0 v = some w :=
  encode_correct n s hs w [] 0 (empty_good n) h

theorem encode_injective (n s : Nat) (hs : 2 ≤ s) {w z v : List Nat}
    (hw : srcSuccess n s [] w) (hz : srcSuccess n s [] z)
    (he : encode n s [] 0 w = some v) (he' : encode n s [] 0 z = some v) : w = z := by
  obtain ⟨u, hu, _, _, hdu⟩ := empty_encode_correct n s hs w hw
  obtain ⟨u', hu', _, _, hdu'⟩ := empty_encode_correct n s hs z hz
  have e : u = v := Option.some.inj (hu.symm.trans he)
  have e' : u' = v := Option.some.inj (hu'.symm.trans he')
  subst u
  subst u'
  exact Option.some.inj (hdu.symm.trans hdu')

#print axioms swap_involutive
#print axioms perm_involutive
#print axioms local_step
#print axioms park_spec
#print axioms coupled_step
#print axioms encode_correct
#print axioms empty_encode_correct
#print axioms encode_injective

end MeteredOneOnline2
