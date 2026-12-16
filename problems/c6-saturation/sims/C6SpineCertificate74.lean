import Std

namespace C6SpineCertificate74

def neighbors (G : List (List Nat)) (u : Nat) : List Nat := (G[u]?).getD []

def addFeature (label : List Nat) (v : Nat) (seen : List Nat) : List Nat :=
  match (label[v]?).getD 0 with
  | 0 => seen
  | f+1 => f::seen

def conflicting (C : List (List Nat)) (features : List Nat) : Bool :=
  features.any fun f => (neighbors C f).any fun g => features.contains g

def hasOption (options : List (List Nat)) (features : List Nat) : Bool :=
  options.any fun o => o.all fun f => features.contains f

-- All simple paths of exactly k edges from u to target are covered:
-- either their ray features are contradictory or contain an allowed option.
def covers (G : List (List Nat)) (label : List Nat) (C options : List (List Nat))
    (target : Nat) : Nat → Nat → List Nat → List Nat → Bool
  | 0, u, _, fs => u != target || conflicting C fs || hasOption options fs
  | k+1, u, seen, fs => (neighbors G u).all fun v =>
    seen.contains v || covers G label C options target k v (v::seen) (addFeature label v fs)

-- Semantic path predicate, including the precise list of encountered features.
def PathFeatures (G : List (List Nat)) (label : List Nat) (target : Nat) :
    Nat → Nat → List Nat → List Nat → List Nat → Prop
  | 0, u, _, fs, final => u = target ∧ final = fs
  | k+1, u, seen, fs, final => ∃ v, v ∈ neighbors G u ∧ v ∉ seen ∧
      PathFeatures G label target k v (v::seen) (addFeature label v fs) final

theorem covers_sound (G : List (List Nat)) (label : List Nat) (C options : List (List Nat))
    (target k u : Nat) (seen fs final : List Nat)
    (h : covers G label C options target k u seen fs = true)
    (hp : PathFeatures G label target k u seen fs final)
    (hc : conflicting C final = false) : hasOption options final = true := by
  induction k generalizing u seen fs with
  | zero =>
    simp only [PathFeatures] at hp
    obtain ⟨rfl,rfl⟩ := hp
    simpa [covers, hc] using h
  | succ k ih =>
    obtain ⟨v,hv,hn,hp⟩ := hp
    simp only [covers, List.all_eq_true] at h
    have hh := h v hv
    simp [hn] at hh
    exact ih v (v::seen) (addFeature label v fs) hh hp

-- Meet-in-the-middle exact five-path checker: two steps from each endpoint,
-- then one middle edge. This avoids traversing huge irrelevant hub branches.
def Simple (G : List (List Nat)) : Prop :=
  ∀ u, u < G.length → ∀ v, v ∈ neighbors G u →
    v < G.length ∧ v ≠ u ∧ u ∈ neighbors G v

def simpleCheck (G : List (List Nat)) : Bool :=
  (List.range G.length).all fun u => (neighbors G u).all fun v =>
    decide (v < G.length ∧ v ≠ u) && (neighbors G v).contains u

theorem simpleCheck_iff (G : List (List Nat)) : simpleCheck G = true ↔ Simple G := by
  simp [simpleCheck, Simple, List.all_eq_true, Bool.and_eq_true, and_assoc]

def coverFive (G : List (List Nat)) (label : List Nat) (C options : List (List Nat))
    (u v : Nat) : Bool :=
  (neighbors G u).all fun a => (neighbors G a).all fun b =>
  (neighbors G v).all fun d => (neighbors G d).all fun c =>
    if c ∈ neighbors G b ∧ [u,a,b,c,d,v].Nodup then
      let fs := [u,a,b,c,d,v].foldl (fun fs w => addFeature label w fs) []
      conflicting C fs || hasOption options fs
    else true

structure PathCase where
  G : List (List Nat)
  label : List Nat
  conflict : List (List Nat)
  u : Nat
  v : Nat
  options : List (List Nat)

def checkCase (c : PathCase) : Bool :=
  simpleCheck c.G && decide (c.u < c.G.length ∧ c.v < c.G.length ∧ c.u ≠ c.v) &&
  !(neighbors c.G c.u).contains c.v &&
  coverFive c.G c.label c.conflict c.options c.u c.v

theorem checkCase_sound (g : PathCase) (h : checkCase g = true) (fs : List Nat)
    (hp : PathFeatures g.G g.label g.v 5 g.u [g.u] (addFeature g.label g.u []) fs)
    (hc : conflicting g.conflict fs = false) :
    ∃ o ∈ g.options, ∀ f ∈ o, f ∈ fs := by
  have hh : Simple g.G ∧ g.u < g.G.length ∧ g.v < g.G.length ∧ g.u ≠ g.v ∧
      g.v ∉ neighbors g.G g.u ∧ coverFive g.G g.label g.conflict g.options g.u g.v = true := by
    simpa [checkCase, simpleCheck_iff, Bool.and_eq_true, and_assoc] using h
  obtain ⟨hs,hu,hv,_,_,hh⟩ := hh
  obtain ⟨a,ha,han,hp⟩ := hp
  obtain ⟨b,hb,hbn,hp⟩ := hp
  obtain ⟨c,hc',hcn,hp⟩ := hp
  obtain ⟨d,hd,hdn,hp⟩ := hp
  obtain ⟨v,hv',hvn,hp⟩ := hp
  obtain ⟨rfl,rfl⟩ := hp
  have hla := (hs g.u hu a ha).1
  have hlb := (hs a hla b hb).1
  have hlc := (hs b hlb c hc').1
  have hld := (hs c hlc d hd).1
  have hrev1 := (hs d hld g.v hv').2.2
  have hrev2 := (hs c hlc d hd).2.2
  have hn : [g.u,a,b,c,d,g.v].Nodup := by
    simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at han hbn hcn hdn hvn
    simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or,
      List.nodup_nil, and_true]
    grind
  simp only [coverFive, List.all_eq_true] at hh
  have hopt := hh a ha b hb d hrev1 c hrev2
  have hcond : c ∈ neighbors g.G b ∧ [g.u,a,b,c,d,g.v].Nodup := ⟨hc',hn⟩
  simp only [hcond] at hopt
  simp only [List.foldl_cons,List.foldl_nil,hc,Bool.false_or] at hopt
  simpa [hasOption, List.any_eq_true, List.all_eq_true] using hopt

theorem missing_of_checked_empty (c : PathCase) (h : checkCase c = true)
    (ho : c.options = []) : ¬ ∃ fs,
      PathFeatures c.G c.label c.v 5 c.u [c.u] (addFeature c.label c.u []) fs ∧
      conflicting c.conflict fs = false := by
  rintro ⟨fs,hp,hc⟩
  obtain ⟨o,hm,_⟩ := checkCase_sound c h fs hp hc
  simp [ho] at hm

-- Role encoding: far=0, B=1, mark X=2, mark Y=3.
structure BoundCase where
  G : List (List Nat)
  role : List Nat

def roleAt (c : BoundCase) (v : Nat) : Nat := (c.role[v]?).getD 0

def lower (c : BoundCase) : Int :=
  let V := List.range c.G.length
  let A := V.filter fun v => 2 ≤ roleAt c v
  let B := V.filter fun v => roleAt c v == 1
  let F := V.filter fun v => roleAt c v == 0
  let low := B.filter fun v => (neighbors c.G v).length == 2
  let free := A.filter fun v => !(neighbors c.G v).any fun w => low.contains w
  let double := low.filter fun v => (neighbors c.G v).all fun w => 2 ≤ roleAt c w
  2*(A.length : Int)-B.length-F.length-free.length-double.length

def checkBound (c : BoundCase) : Bool := decide (0 ≤ lower c)

theorem checkBound_sound (c : BoundCase) (h : checkBound c = true) : 0 ≤ lower c := by
  simpa [checkBound] using h

-- Graph proof supplies these two inequalities: each necessary old-B upgrade
-- costs >=1 in a disjoint outside branch; blocked old mark leaves can be
-- charged to upgrades, with at most double-count on an old two-mark B.
theorem upgrade_arithmetic (rank a b f leaves free double upgrades inc d : Int)
    (hRank : 1 ≤ rank) (hLeaves : leaves ≤ free + double + upgrades)
    (hInc : upgrades ≤ inc)
    (hDefect : d = 3*rank-3+2*a-b-f-leaves+inc)
    (hBound : 0 ≤ 2*a-b-f-free-double) : 0 ≤ d := by omega

#print axioms covers_sound
#print axioms simpleCheck_iff
#print axioms checkCase_sound
#print axioms missing_of_checked_empty
#print axioms checkBound_sound
#print axioms upgrade_arithmetic

end C6SpineCertificate74
