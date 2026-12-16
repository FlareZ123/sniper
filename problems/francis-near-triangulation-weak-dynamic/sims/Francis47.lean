import Std

namespace Francis47

abbrev C := Fin 4
abbrev Q := Fin 3
abbrev M := Fin 16
abbrev L := Fin 4

def mask (l : L) : Nat := #[3,5,6,7][l.val]!

def incl (s : Nat) (c : Nat) : Bool := s.testBit c

def size (s : Nat) : Nat := ((List.range 4).filter (fun c => incl s c)).length

def put (s c : Nat) : Nat := s ||| (1 <<< c)

def earMask (l : L) : Nat := if mask l == 7 then 15 else mask l

def runHyp (a b : Q) (l r : L) (s : M) : Bool :=
  incl s.val a.val && incl s.val b.val &&
  size (s.val ||| earMask l ||| earMask r) >= 3

def run2 (a b : Q) (l r : L) (s : M) (x y : Q) : Bool :=
  incl (mask l) x.val && incl (mask r) y.val && a != y && b != x &&
  size (put (put s.val x.val) y.val) >= 3

def run3 (a b : Q) (l r : L) (s : M) (x y z : Q) : Bool :=
  incl (mask l) x.val && incl (mask r) z.val && a != y && b != y && x != z &&
  size (put (put (put s.val x.val) y.val) z.val) >= 3

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem run_two : ∀ (a b : Q) (l r : L) (s : M)  ,
    runHyp a b l r s = true → ∃ x y : Q, run2 a b l r s x y = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem run_three : ∀ (a b : Q) (l r : L) (s : M)  ,
    runHyp a b l r s = true → ∃ x y z : Q, run3 a b l r s x y z = true := by decide +kernel

-- The distance-two constraint on arbitrary lists, not a length cutoff.
def distTwo : List Q → Prop
  | a :: b :: c :: rest => a ≠ c ∧ distTwo (b :: c :: rest)
  | _ => True

 theorem third : ∀ a b : Q, ∃ c : Q, c ≠ a ∧ c ≠ b := by decide +kernel

-- Insert two colors after the first internal vertex, leaving the old
-- endpoints and all old internal colors in the list. This covers all lengths.
 theorem lengthen (a x y z : Q) (rest : List Q)
    (h : distTwo (a::x::y::z::rest)) :
    ∃ p q : Q, distTwo (a::x::p::q::y::z::rest) := by
  obtain ⟨p,hpa,hpy⟩ := third a y
  obtain ⟨q,hqx,hqz⟩ := third x z
  refine ⟨p,q,?_⟩
  simp only [distTwo] at h ⊢
  exact ⟨Ne.symm hpa, Ne.symm hqx, hpy, hqz, h.2.2⟩

-- Arbitrary-length extension, including exact endpoint preservation and
-- containment of every old color. This is stronger than the finite base tests.
theorem lengthen_run (a b : Q) (xs : List Q) (h : xs.length >= 2)
    (hg : distTwo (a :: (xs ++ [b]))) :
    ∃ ys : List Q, ys.length = xs.length + 2 ∧ ys.head? = xs.head? ∧
      ys.getLast? = xs.getLast? ∧ (∀ c : Q, c ∈ xs → c ∈ ys) ∧
      distTwo (a :: (ys ++ [b])) := by
  cases xs with
  | nil => simp at h
  | cons x xs =>
    cases xs with
    | nil => simp at h
    | cons y rest =>
      cases rest with
      | nil =>
        obtain ⟨p,q,hpq⟩ := lengthen a x y b [] (by simpa using hg)
        refine ⟨[x,p,q,y], ?_, ?_, ?_, ?_, ?_⟩
        · rfl
        · rfl
        · rfl
        · intro c hc; simp at hc ⊢; grind
        · simpa using hpq
      | cons z rest =>
        obtain ⟨p,q,hpq⟩ := lengthen a x y z (rest ++ [b]) (by simpa using hg)
        refine ⟨x::p::q::y::z::rest, ?_, ?_, ?_, ?_, ?_⟩
        · simp
        · rfl
        · simp
        · intro c hc; simp at hc ⊢; grind
        · simpa using hpq

-- A color seen at the hub remains seen when a run is lengthened.
def seen (s : M) (xs : List Q) (c : C) : Bool :=
  incl s.val c.val || xs.any (fun q => q.val == c.val)

def hubGood (s : M) (xs : List Q) : Prop :=
  ∃ x y z : C, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ seen s xs x = true ∧
    seen s xs y = true ∧ seen s xs z = true

instance (s : M) (xs : List Q) : Decidable (hubGood s xs) := by unfold hubGood; infer_instance

theorem seen_mono (s : M) (xs ys : List Q) (h : ∀ c : Q, c ∈ xs → c ∈ ys)
    (c : C) (hc : seen s xs c = true) : seen s ys c = true := by
  simp [seen, List.any_eq_true] at hc ⊢
  rcases hc with h0 | ⟨q,hq,heq⟩
  · exact Or.inl h0
  · exact Or.inr ⟨q,h q hq,heq⟩

theorem hub_mono (s : M) (xs ys : List Q) (h : ∀ c : Q, c ∈ xs → c ∈ ys)
    (hg : hubGood s xs) : hubGood s ys := by
  obtain ⟨x,y,z,hxy,hxz,hyz,hx,hy,hz⟩ := hg
  exact ⟨x,y,z,hxy,hxz,hyz,seen_mono s xs ys h x hx,seen_mono s xs ys h y hy,seen_mono s xs ys h z hz⟩

-- Link the concrete base checks to the exact unbounded list statement.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem base2_hub : ∀ (s : M) (x y : Q), size (put (put s.val x.val) y.val) >= 3 → hubGood s [x,y] := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem base3_hub : ∀ (s : M) (x y z : Q), size (put (put (put s.val x.val) y.val) z.val) >= 3 → hubGood s [x,y,z] := by decide +kernel

def goodRun (a b : Q) (l r : L) (s : M) (xs : List Q) : Prop :=
  (∃ x : Q, xs.head? = some x ∧ incl (mask l) x.val = true) ∧
  (∃ y : Q, xs.getLast? = some y ∧ incl (mask r) y.val = true) ∧
  distTwo (a :: (xs ++ [b])) ∧ hubGood s xs

-- We use arithmetic strong induction, with lengths 2 and 3 as bases.
theorem all_lengths (a b : Q) (l r : L) (s : M) (hh : runHyp a b l r s = true) :
    ∀ n : Nat, n >= 2 → ∃ xs : List Q, xs.length = n ∧ goodRun a b l r s xs := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases h2 : n = 2
    · subst n
      obtain ⟨x,y,hxy⟩ := run_two a b l r s hh
      simp [run2] at hxy
      rcases hxy with ⟨⟨⟨⟨hl,hr⟩,ha⟩,hb⟩,hs⟩
      refine ⟨[x,y],rfl,⟨x,rfl,hl⟩,⟨y,rfl,hr⟩,?_,base2_hub s x y hs⟩
      simp [distTwo]
      exact ⟨ha, Ne.symm hb⟩
    by_cases h3 : n = 3
    · subst n
      obtain ⟨x,y,z,hxyz⟩ := run_three a b l r s hh
      simp [run3] at hxyz
      rcases hxyz with ⟨⟨⟨⟨⟨hl,hr⟩,ha⟩,hb⟩,hxz⟩,hs⟩
      refine ⟨[x,y,z],rfl,⟨x,rfl,hl⟩,⟨z,rfl,hr⟩,?_,base3_hub s x y z hs⟩
      simp [distTwo]
      exact ⟨ha,hxz,Ne.symm hb⟩
    obtain ⟨xs,hxs,hg⟩ := ih (n-2) (by omega) (by omega)
    obtain ⟨ys,hy,hhead,hlast,hsub,hd⟩ := lengthen_run a b xs (by omega) hg.2.2.1
    obtain ⟨⟨x,hx,hl⟩,⟨y,hy',hr⟩,_,hhub⟩ := hg
    exact ⟨ys,by omega,⟨x,hhead.trans hx,hl⟩,⟨y,hlast.trans hy',hr⟩,hd,hub_mono s xs ys hsub hhub⟩

-- Local repair after a degree-three boundary vertex has initially the
-- fourth color. A deficient endpoint with two retained colors can switch
-- it to the other endpoint's color; the hub has a third retained witness.
def switchHyp (x a w c y : C) (sx sa : M) : Bool :=
  size (put (put (put (put 0 x.val) a.val) w.val) c.val) == 4 &&
  incl sx.val w.val && size sx.val >= 2 &&
  size (put sx.val c.val) < 3 && incl sx.val y.val &&
  size sa.val >= 2 && (size sa.val >= 3 || !incl sa.val a.val)

def switchCon (x a y : C) (sx sa : M) : Bool :=
  size (put sx.val a.val) >= 3 && size (put sa.val a.val) >= 3 &&
  size (put (put (put 0 x.val) a.val) y.val) == 3

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem switch_safe : ∀ y : C, ∀ sx sa : M,
    switchHyp 0 1 2 3 y sx sa = true → switchCon 0 1 y sx sa = true := by decide +kernel

#print axioms run_two
#print axioms run_three
#print axioms lengthen
#print axioms all_lengths
#print axioms switch_safe
end Francis47
