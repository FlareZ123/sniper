import Std

/-! Abstract exact-cover calculus for the mixed-factor hole switch.
No Mathlib or external axioms are required. The cover relation is an
owner relation: on covered points each row is an allowed tile and the
row is constant throughout that tile. -/
namespace PerfectPeriodic33

universe u v

def Covered (A : Type u) := A → Prop

def TileKind (A : Type u) := Covered A → Prop

def Tiled {A : Type u} (allowed : TileKind A) (s : Covered A) : Prop :=
  ∃ owner : A → Covered A,
    (∀ x, s x → owner x x) ∧
    (∀ x, s x → allowed (owner x)) ∧
    (∀ x y, s x → owner x y → s y ∧ owner y = owner x)

def Hor {A : Type u} {B : Type v} (t : Covered A) (b : B) : Covered (A × B) :=
  fun p => t p.1 ∧ p.2 = b

def Ver {A : Type u} {B : Type v} (a : A) (t : Covered B) : Covered (A × B) :=
  fun p => p.1 = a ∧ t p.2

def ProdKind {A : Type u} {B : Type v} (ka : TileKind A) (kb : TileKind B) : TileKind (A × B) :=
  fun t => (∃ h b, ka h ∧ t = Hor h b) ∨ (∃ a h, kb h ∧ t = Ver a h)

/-- A disjoint-slice exact cover plus a vertical fiber. The slice regions
    S_b and the vertical fiber over a are disjoint whenever b belongs to V.
    This single general theorem proves both the singleton and transfer rules. -/
theorem slice_fiber {A : Type u} {B : Type v} [DecidableEq A]
    (ka : TileKind A) (kb : TileKind B)
    (S : B → Covered A) (V : Covered B) [DecidablePred V] (a : A)
    (hs : ∀ b, Tiled ka (S b)) (hv : Tiled kb V)
    (hd : ∀ b, V b → ¬ S b a) :
    Tiled (ProdKind ka kb) (fun p => S p.2 p.1 ∨ (p.1 = a ∧ V p.2)) := by
  classical
  let ho : B → A → Covered A := fun b => Classical.choose (hs b)
  have hh : ∀ b, (∀ x, S b x → ho b x x) ∧
      (∀ x, S b x → ka (ho b x)) ∧
      (∀ x y, S b x → ho b x y → S b y ∧ ho b y = ho b x) :=
    fun b => Classical.choose_spec (hs b)
  have hself := fun b => (hh b).1
  have hkind := fun b => (hh b).2.1
  have hrow := fun b => (hh b).2.2
  obtain ⟨vo, vself, vkind, vrow⟩ := hv
  let own : A × B → Covered (A × B) := fun p =>
    if p.1 = a ∧ V p.2 then Ver a (vo p.2) else Hor (ho p.2 p.1) p.2
  refine ⟨own, ?_, ?_, ?_⟩
  · intro p hp
    by_cases h : p.1 = a ∧ V p.2
    · simp [own, h, Ver, vself _ h.2]
    · have hsp : S p.2 p.1 := hp.resolve_right h
      simp [own, h, Hor, hself _ _ hsp]
  · intro p hp
    by_cases h : p.1 = a ∧ V p.2
    · exact Or.inr ⟨a, vo p.2, vkind _ h.2, by simp [own, h]⟩
    · exact Or.inl ⟨ho p.2 p.1, p.2, hkind _ _ (hp.resolve_right h), by simp [own, h]⟩
  · intro p q hp hpq
    by_cases h : p.1 = a ∧ V p.2
    · have hq : q.1 = a ∧ vo p.2 q.2 := by simpa [own, h, Ver] using hpq
      obtain ⟨hvq, heq⟩ := vrow _ _ h.2 hq.2
      have hvq' : q.1 = a ∧ V q.2 := ⟨hq.1, hvq⟩
      exact ⟨Or.inr hvq', by simp [own, h, hvq', heq]⟩
    · have hsp : S p.2 p.1 := hp.resolve_right h
      have hq : ho p.2 p.1 q.1 ∧ q.2 = p.2 := by simpa [own, h, Hor] using hpq
      obtain ⟨hsq, heq⟩ := hrow _ _ _ hsp hq.1
      have hsqq : S q.2 q.1 := hq.2.symm ▸ hsq
      have nh : ¬ (q.1 = a ∧ V q.2) := by
        intro hh
        exact hd _ hh.2 (hh.1 ▸ hsqq)
      refine ⟨Or.inl hsqq, ?_⟩
      simp only [own, ite_eq_right h, ite_eq_right nh]
      rw [hq.2, heq]

/-- The product of two one-hole systems admits a cover except any one point. -/
theorem product_singleton {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (ka : TileKind A) (kb : TileKind B)
    (ha : ∀ a, Tiled ka (fun x => x ≠ a))
    (hb : ∀ b, Tiled kb (fun y => y ≠ b)) (a : A) (b : B) :
    Tiled (ProdKind ka kb) (fun p => p ≠ (a,b)) := by
  have t := slice_fiber ka kb (fun _ x => x ≠ a) (fun y => y ≠ b) a
    (fun _ => ha a) (hb b) (by intro _ _; simp)
  have he : (fun p : A × B => p.1 ≠ a ∨ (p.1 = a ∧ p.2 ≠ b)) = (fun p => p ≠ (a,b)) := by
    funext p
    apply propext
    constructor
    · intro h eq
      rcases eq with ⟨⟩
      simp at h
    · intro h
      by_cases hh : p.1 = a
      · right
        refine ⟨hh, ?_⟩
        intro eq
        apply h
        exact Prod.ext hh eq
      · exact Or.inl hh
  exact he ▸ t

/-- Transfer a hole u from the old region into the new distinguished corner.
    X is an arbitrary hole predicate, not a finite enumeration. -/
theorem transfer_hole {A : Type u} {B : Type v} [DecidableEq A] [DecidableEq B]
    (ka : TileKind A) (kb : TileKind B)
    (ha : ∀ a, Tiled ka (fun x => x ≠ a))
    (hb : ∀ b, Tiled kb (fun y => y ≠ b))
    (X : Covered A) (u a0 : A) (b0 b1 : B) (hne : b0 ≠ b1)
    (hu : X u) (hx : Tiled ka (fun x => ¬ X x)) :
    Tiled (ProdKind ka kb)
      (fun p => ¬ ((X p.1 ∧ p.1 ≠ u ∧ p.2 = b0) ∨ p = (a0,b1))) := by
  classical
  let S : B → Covered A := fun b x => if b = b0 then ¬ X x else if b = b1 then x ≠ a0 else x ≠ u
  have hs : ∀ b, Tiled ka (S b) := by
    intro b
    by_cases h0 : b = b0
    · simp [S, h0, hx]
    · by_cases h1 : b = b1
      · simp only [S, ite_eq_right h0, ite_eq_left h1]
        exact ha a0
      · simp only [S, ite_eq_right h0, ite_eq_right h1]
        exact ha u
  have hd : ∀ b, b ≠ b1 → ¬ S b u := by
    intro b hb'
    by_cases h0 : b = b0
    · simp [S, h0, hu]
    · simp [S, h0, hb']
  have t := slice_fiber ka kb S (fun b => b ≠ b1) u hs (hb b1) hd
  have he : (fun p : A × B => S p.2 p.1 ∨ (p.1 = u ∧ p.2 ≠ b1)) =
      (fun p => ¬ ((X p.1 ∧ p.1 ≠ u ∧ p.2 = b0) ∨ p = (a0,b1))) := by
    funext p
    apply propext
    by_cases h0 : p.2 = b0
    · have h1 : p.2 ≠ b1 := fun e => hne (h0.symm.trans e)
      have hn : p ≠ (a0,b1) := fun e => h1 (congrArg Prod.snd e)
      by_cases h : X p.1 <;> simp [S, h0, hn, h, hne]
    · by_cases h1 : p.2 = b1
      · have hh : p = (a0,b1) ↔ p.1 = a0 := ⟨fun e => congrArg Prod.fst e, fun e => Prod.ext e h1⟩
        simp [S, h1, hh, Ne.symm hne]
      · have hn : p ≠ (a0,b1) := fun e => h1 (congrArg Prod.snd e)
        by_cases h : p.1 = u <;> simp [S, h0, h1, hn, h]
  exact he ▸ t

end PerfectPeriodic33

#print axioms PerfectPeriodic33.slice_fiber
#print axioms PerfectPeriodic33.product_singleton
#print axioms PerfectPeriodic33.transfer_hole

namespace PerfectPeriodic33

def H : List Nat := [0,2,3,4,7,11,12,14]

def primeShifts : List (Nat × Nat) :=
  [(73,32), (89,37), (113,92), (137,103), (193,3),
   (241,33), (257,115), (281,102), (337,23), (401,161),
   (409,126), (433,393), (449,179), (457,261), (569,198),
   (577,373), (601,270), (641,249), (673,74), (769,277),
   (809,120), (857,732), (881,802), (929,333), (937,68),
   (953,512), (977,151), (1009,428), (1033,320), (1049,209),
   (1097,94), (1129,356), (1153,273), (1193,327), (1201,69),
   (1217,49), (1249,43), (1289,594), (1297,758), (1321,10),
   (1361,400), (1409,133), (1433,440), (1481,28), (1489,225),
   (1601,1340), (1609,775), (1657,352), (1697,465), (1721,15),
   (1753,7), (1777,304), (1801,15), (1873,169), (1889,76),
   (1913,164), (1993,566)]

def powMod (a e p : Nat) : Nat :=
  (List.range e).foldl (fun r _ => r * a % p) 1

def shiftOK (pb : Nat × Nat) : Bool :=
  let (p,b) := pb
  p % 8 == 1 && p >= 73 &&
    ((List.range (p-2)).all fun d => p % (d+2) != 0) &&
    (H.all fun h => (b+h) % p != 0) &&
    ((H.map fun h => powMod (b+h) ((p-1)/8) p).eraseDups.length == 8)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_prime_shifts : primeShifts.all shiftOK = true := by decide

theorem pairwise_distinct_primes :
    (primeShifts.map Prod.fst).eraseDups.length = 57 := by decide

def sliceCount (x : Nat) : Nat :=
  (H.map fun h => 3*((x+16-h)%16)%8).sum

theorem slice_counts : (List.range 16).map sliceCount =
    [33,33,25,25,25,33,25,25,33,33,25,25,25,33,25,25] := by decide

theorem slot_count : ((List.range 16).map fun x => 3*x%8).sum = 56 := by decide

theorem absorber_inequality : 2*31^32 < 32^32 := by decide

end PerfectPeriodic33

#print axioms PerfectPeriodic33.all_prime_shifts
#print axioms PerfectPeriodic33.pairwise_distinct_primes
#print axioms PerfectPeriodic33.slice_counts
#print axioms PerfectPeriodic33.slot_count
#print axioms PerfectPeriodic33.absorber_inequality
