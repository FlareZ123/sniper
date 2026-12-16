import Std

/-! A generic hub-cover connectivity principle, independent of graph size.
The manuscript applies it to pairs of six centers; the finite incidence
lemmas below check the two small arithmetic steps of the analytic proof. -/
namespace HubConnectivity104

inductive Walk {V : Type} (R : V → V → Prop) : V → V → Prop where
  | refl (a : V) : Walk R a a
  | cons {a b c : V} : R a b → Walk R b c → Walk R a c

namespace Walk
variable {V W : Type} {R : V → V → Prop} {S : W → W → Prop}

theorem append {a b c : V} (p : Walk R a b) (q : Walk R b c) : Walk R a c := by
  induction p with
  | refl _ => exact q
  | cons e _ ih => exact .cons e (ih q)

theorem single {a b : V} (h : R a b) : Walk R a b := .cons h (.refl b)

theorem reverse (symm : ∀ a b, R a b → R b a) {a b : V} (p : Walk R a b) : Walk R b a := by
  induction p with
  | refl a => exact .refl a
  | cons e _ ih => exact ih.append (.single (symm _ _ e))

theorem map (f : V → W) (hf : ∀ a b, R a b → S (f a) (f b)) {a b : V}
    (p : Walk R a b) : Walk S (f a) (f b) := by
  induction p with
  | refl a => exact .refl (f a)
  | cons e _ ih => exact .cons (hf _ _ e) ih
end Walk

variable {V : Type} (N Good : V → Prop) (Hub : V → V → V → Prop)

inductive Move : V × V → V × V → Prop where
  | swap (k i : V) : Move (k, i) (i, k)
  | hold {k i j : V} : N k → Hub k i j → Move (k, i) (k, j)

theorem move_symm (hs : ∀ k i j, Hub k i j → Hub k j i) (p q : V × V)
    (h : Move N Hub p q) : Move N Hub q p := by
  cases h with
  | swap k i => exact .swap i k
  | hold nk e => exact .hold nk (hs _ _ _ e)

theorem lift_hub {k i j : V} (nk : N k) (p : Walk (Hub k) i j) :
    Walk (Move N Hub) (k, i) (k, j) :=
  p.map (fun x => (k,x)) (fun _ _ h => .hold nk h)

/-- If every relevant hub component meets a good hub and each good hub is
connected, all pairs meeting N lie in one unordered-pair relation component.
Swap edges implement equality of unordered pairs. -/
theorem good_hub_cover_connects
    (hs : ∀ k i j, Hub k i j → Hub k j i)
    (hc : ∀ k, N k → Good k → ∀ i j, i ≠ k → j ≠ k → Walk (Hub k) i j)
    (cover : ∀ k i, N k → i ≠ k → ∃ l, N l ∧ Good l ∧ l ≠ k ∧ Walk (Hub k) i l)
    {k i k' i' : V} (nk : N k) (ni : i ≠ k) (nk' : N k') (ni' : i' ≠ k') :
    Walk (Move N Hub) (k,i) (k',i') := by
  obtain ⟨l, nl, gl, hl, pl⟩ := cover k i nk ni
  obtain ⟨l', nl', gl', hl', pl'⟩ := cover k' i' nk' ni'
  have P : Walk (Move N Hub) (k,i) (l,k) :=
    (lift_hub N Hub nk pl).append (.single (.swap k l))
  have Q : Walk (Move N Hub) (k',i') (l',k') :=
    (lift_hub N Hub nk' pl').append (.single (.swap k' l'))
  have M : Walk (Move N Hub) (l,k) (l',k') := by
    classical
    by_cases h : l = l'
    · subst l'
      exact lift_hub N Hub nl (hc l nl gl k k' (Ne.symm hl) (Ne.symm hl'))
    · exact (lift_hub N Hub nl (hc l nl gl k l' (Ne.symm hl) (Ne.symm h))).append
        ((Walk.single (.swap l l')).append
          (lift_hub N Hub nl' (hc l' nl' gl' l k' h (Ne.symm hl'))))
  exact P.append (M.append (Q.reverse (move_symm N Hub hs)))

-- If a three-element attachment set has size >=2, and the two pairs
-- complementary to two distinct bad hubs are forbidden, its mask is 011.
def count3 (b : BitVec 3) : Nat :=
  (if b.getLsbD 0 then 1 else 0) + (if b.getLsbD 1 then 1 else 0) +
  (if b.getLsbD 2 then 1 else 0)

theorem two_bad_attachment : ∀ b : BitVec 3,
    2 ≤ count3 b → (b &&& 6) ≠ 6 → (b &&& 5) ≠ 5 → b = 3 := by decide

-- The two-bad/no-cross-free case, normalized so bad hubs are row 0 and
-- column 0.  Components on each side are {0} and {1,2}.
-- The singleton column has neighbors rows {0,1}; the other column pair
-- has neighbors {0,2}.  The nonbad row pair meets columns {0,1}; the
-- singleton row meets {0,2}.  Nonzero row/column conditions then force C6.
def entry (m : BitVec 9) (i j : Nat) : Bool := m.getLsbD (3*i+j)
def row (m : BitVec 9) (i : Nat) : BitVec 3 :=
  (if entry m i 0 then 1 else 0) ||| (if entry m i 1 then 2 else 0) |||
  (if entry m i 2 then 4 else 0)
def col (m : BitVec 9) (j : Nat) : BitVec 3 :=
  (if entry m 0 j then 1 else 0) ||| (if entry m 1 j then 2 else 0) |||
  (if entry m 2 j then 4 else 0)

def c6Hyp (m : BitVec 9) : Bool :=
  col m 0 == 3 && (col m 1 ||| col m 2) == 5 &&
  row m 0 == 5 && (row m 1 ||| row m 2) == 3 &&
  row m 1 != 0 && row m 2 != 0 && col m 1 != 0 && col m 2 != 0

-- Cross edges (0,0), (0,2), (1,0), (2,1); internal edges (1,2)
-- on each side give exactly the 6-cycle.
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem normalized_c6_cross : ∀ m : BitVec 9, c6Hyp m = true → m = 141 := by decide

#print axioms good_hub_cover_connects
#print axioms two_bad_attachment
#print axioms normalized_c6_cross
end HubConnectivity104
