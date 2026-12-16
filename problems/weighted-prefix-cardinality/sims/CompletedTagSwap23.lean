import Std

/- Core of the completed-run terminal transposition. The alphabets are
   arbitrary F and H, and no literal H token is replaced or discarded. -/
namespace CompletedTagSwap23

abbrev W (F H : Type) := List (Sum F H)

def step {F H : Type} (r : Nat) (s : Nat × Nat) (x : Sum F H) : Nat × Nat :=
  match x with
  | .inl _ => (s.1 + (if s.2 % r = 0 then 0 else 1), 0)
  | .inr _ => (s.1, s.2 + 1)

def scan {F H : Type} (r : Nat) (s : Nat × Nat) (w : W F H) : Nat × Nat :=
  w.foldl (step r) s

def holes {F H : Type} (q : List H) : W F H := q.map Sum.inr

def swap {F H : Type} (P : W F H) (f : F) (q : List H) : W F H :=
  P ++ holes q ++ [Sum.inl f]

def original {F H : Type} (P : W F H) (f : F) (q : List H) : W F H :=
  P ++ [Sum.inl f] ++ holes q

theorem scan_append {F H : Type} (r : Nat) (s : Nat × Nat) (P Q : W F H) :
    scan r s (P ++ Q) = scan r (scan r s P) Q := by
  simp [scan, List.foldl_append]

theorem scan_holes {F H : Type} (r : Nat) (s : Nat × Nat) (q : List H) :
    scan r s (holes (F := F) q) = (s.1, s.2 + q.length) := by
  induction q generalizing s with
  | nil => simp [holes, scan]
  | cons h q ih =>
    simp only [holes, List.map_cons, scan, List.foldl_cons, step, List.length_cons]
    change scan r (s.1, s.2 + 1) (holes (F := F) q) = _
    rw [ih]
    congr 1
    omega

theorem scan_monotone {F H : Type} (r : Nat) (s : Nat × Nat) (P : W F H) :
    s.1 ≤ (scan r s P).1 := by
  induction P generalizing s with
  | nil => simp [scan]
  | cons x P ih =>
    change s.1 ≤ (scan r (step r s x) P).1
    apply Nat.le_trans _ (ih (step r s x))
    cases x <;> simp [step]

theorem swap_perm {F H : Type} (P : W F H) (f : F) (q : List H) :
    (swap P f q).Perm (original P f q) := by
  unfold swap original
  rw [List.append_assoc, List.append_assoc]
  exact (List.perm_append_comm).append_left P

theorem swap_scan {F H : Type} (r : Nat) (s : Nat × Nat)
    (P : W F H) (f : F) (q : List H)
    (hreg : (scan r s P).2 % r = 0) (hpos : 0 < q.length) (hsmall : q.length < r) :
    scan r s (swap P f q) = ((scan r s P).1 + 1, 0) := by
  unfold swap
  rw [scan_append, scan_append, scan_holes]
  have hm : ((scan r s P).2 + q.length) % r = q.length := by
    rw [Nat.add_mod, hreg, Nat.mod_eq_of_lt hsmall]
    simp [Nat.mod_eq_of_lt hsmall]
  change ((scan r s P).1 + (if ((scan r s P).2 + q.length) % r = 0 then 0 else 1), 0) = _
  rw [hm, if_neg (Nat.ne_of_gt hpos)]

theorem original_scan {F H : Type} (r : Nat) (s : Nat × Nat)
    (P : W F H) (f : F) (q : List H) (hreg : (scan r s P).2 % r = 0) :
    scan r s (original P f q) = ((scan r s P).1, q.length) := by
  unfold original
  rw [scan_append, scan_append, scan_holes]
  change ((scan r s P).1 + (if (scan r s P).2 % r = 0 then 0 else 1), 0 + q.length) = _
  simp [hreg]

-- All proper prefixes of a swapped tag have at most its pre-final count.
theorem proper_prefix_bound {F H : Type} (r : Nat) (s : Nat × Nat)
    (P : W F H) (f : F) (q : List H) (v : W F H)
    (hp : v <+: swap P f q) (hl : v.length < (swap P f q).length) :
    (scan r s v).1 ≤ (scan r s P).1 := by
  have hlen : v.length ≤ (P ++ holes (F := F) q).length := by
    simp [swap] at hl
    simp
    omega
  have heq : v = (P ++ holes (F := F) q).take v.length := by
    rw [List.prefix_iff_eq_take] at hp
    rw [swap, List.take_append_of_le_length hlen] at hp
    exact hp
  have hpre : v <+: P ++ holes (F := F) q := by
    rw [List.prefix_iff_eq_take]
    exact heq
  rw [List.prefix_iff_eq_append] at hpre
  have hscan := congrArg (scan r s) hpre
  rw [scan_append] at hscan
  have hmono := scan_monotone r (scan r s v) ((P ++ holes (F := F) q).drop v.length)
  rw [hscan, scan_append, scan_holes] at hmono
  exact hmono

-- A proper prefix relation is impossible between tags with the same final
-- completed-run count, provided their terminal transpositions are safe.
theorem swap_antichain {F H : Type} (r : Nat) (s : Nat × Nat)
    (P Q : W F H) (f g : F) (u v : List H)
    (hP : (scan r s P).2 % r = 0) (hQ : (scan r s Q).2 % r = 0)
    (hu : 0 < u.length ∧ u.length < r) (hv : 0 < v.length ∧ v.length < r)
    (hcount : (scan r s P).1 = (scan r s Q).1)
    (hpre : swap P f u <+: swap Q g v) : swap P f u = swap Q g v := by
  by_cases hn : swap P f u = swap Q g v
  · exact hn
  · exfalso
    have hl : (swap P f u).length < (swap Q g v).length := by
      rw [List.prefix_iff_eq_append] at hpre
      have he := congrArg List.length hpre
      simp only [List.length_append] at he
      have hne : ((swap Q g v).drop (swap P f u).length).length ≠ 0 := by
        intro hzero
        have hh := List.length_eq_zero_iff.mp hzero
        rw [hh, List.append_nil] at hpre
        exact hn hpre
      omega
    have hb := proper_prefix_bound r s Q g v (swap P f u) hpre hl
    rw [swap_scan r s P f u hP hu.1 hu.2] at hb
    simp at hb
    omega

-- The literal residual length is recovered modulo r from the pre-final
-- unfinished run; equal transformed tags therefore have equal originals.
theorem swap_injective {F H : Type} (r : Nat) (s : Nat × Nat)
    (P Q : W F H) (f g : F) (u v : List H)
    (hP : (scan r s P).2 % r = 0) (hQ : (scan r s Q).2 % r = 0)
    (hu : u.length < r) (hv : v.length < r)
    (he : swap P f u = swap Q g v) : original P f u = original Q g v := by
  have hrev := congrArg List.reverse he
  simp only [swap, List.reverse_append, List.reverse_cons, List.reverse_nil, List.nil_append, List.singleton_append] at hrev
  have hfg := Sum.inl.inj (List.cons.inj hrev).1
  have htrev := (List.cons.inj hrev).2
  have ht : P ++ holes (F := F) u = Q ++ holes v := by
    apply List.reverse_inj.mp
    simpa only [List.reverse_append] using htrev
  have hs := congrArg (fun w : W F H => (scan r s w).2 % r) ht
  change (scan r s (P ++ holes (F := F) u)).2 % r = (scan r s (Q ++ holes v)).2 % r at hs
  rw [scan_append, scan_append, scan_holes, scan_holes] at hs
  have hmu : ((scan r s P).2 + u.length) % r = u.length := by
    rw [Nat.add_mod, hP, Nat.mod_eq_of_lt hu]
    simp [Nat.mod_eq_of_lt hu]
  have hmv : ((scan r s Q).2 + v.length) % r = v.length := by
    rw [Nat.add_mod, hQ, Nat.mod_eq_of_lt hv]
    simp [Nat.mod_eq_of_lt hv]
  change ((scan r s P).2 + u.length) % r = ((scan r s Q).2 + v.length) % r at hs
  rw [hmu, hmv] at hs
  have hsplit := List.append_inj htrev (by simp [holes, hs])
  have hP' : P = Q := List.reverse_inj.mp hsplit.2
  have huv : holes (F := F) u = holes v := List.reverse_inj.mp hsplit.1
  simp [original, hP', hfg, huv]

#print axioms swap_perm
#print axioms swap_scan
#print axioms original_scan
#print axioms proper_prefix_bound
#print axioms swap_antichain
#print axioms swap_injective

end CompletedTagSwap23
