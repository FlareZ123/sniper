import Std

/-! A literal additive presentation of the shifted-variable A3 cone ring.
The vertex type is arbitrary; the wheel specialization uses Fin r.
The upper-bound and torsion witnesses are all-parameter. -/
namespace ConeWidthAgent24

abbrev Graph (V : Type) := V → V → Prop

variable {V : Type}

def Good (g : Graph V) (i j : V) : Prop := i ≠ j ∧ ¬ g i j ∧ ¬ g j i

def Independent (g : Graph V) (s : List V) : Prop := s.Pairwise (Good g)

theorem good_symm {g : Graph V} {i j : V} : Good g i j → Good g j i := by
  intro h; exact ⟨Ne.symm h.1, h.2.2, h.2.1⟩

theorem independent_perm {g : Graph V} {s t : List V} (h : s.Perm t) :
    Independent g s ↔ Independent g t := h.pairwise_iff good_symm

theorem bad_pair [DecidableEq V] {g : Graph V} {s : List V} (h : ¬ Independent g s) :
    ∃ i j t, s.Perm (i :: j :: t) ∧ ¬ Good g i j := by
  classical
  induction s with
  | nil => simp [Independent] at h
  | cons i s ih =>
    by_cases hs : Independent g s
    · have hnot : ¬ ∀ j ∈ s, Good g i j := by
        intro hh; exact h (List.pairwise_cons.mpr ⟨hh, hs⟩)
      obtain ⟨j, hj'⟩ := Classical.not_forall.mp hnot
      have hj : j ∈ s := by
        by_cases hmem : j ∈ s
        · exact hmem
        · exact False.elim (hj' (fun hm => False.elim (hmem hm)))
      have hj'' : ¬ Good g i j := fun hh => hj' (fun _ => hh)
      exact ⟨i, j, s.erase j, List.Perm.cons i (List.perm_cons_erase hj), hj''⟩
    · obtain ⟨j, k, t, hp, hk⟩ := ih hs
      refine ⟨j, k, i :: t, ?_, hk⟩
      exact (List.Perm.cons i hp).trans ((List.Perm.swap j i (k :: t)).trans (List.Perm.cons j (List.Perm.swap k i t)))

-- Free additive expressions: a monomial is x^a times the list of z factors.
inductive Expr (V : Type) where
  | zero
  | mon (a : Nat) (s : List V)
  | add (p q : Expr V)
  | neg (p : Expr V)


open Expr

def three (p : Expr V) : Expr V := add (add p p) p

-- The defining relations are included with arbitrary monomial multipliers.
inductive Rel (g : Graph V) : Expr V → Expr V → Prop where
  | refl (p) : Rel g p p
  | symm {p q} : Rel g p q → Rel g q p
  | trans {p q r} : Rel g p q → Rel g q r → Rel g p r
  | add_congr {p q r s} : Rel g p q → Rel g r s → Rel g (add p r) (add q s)
  | neg_congr {p q} : Rel g p q → Rel g (neg p) (neg q)
  | add_assoc (p q r) : Rel g (add (add p q) r) (add p (add q r))
  | add_comm (p q) : Rel g (add p q) (add q p)
  | add_zero (p) : Rel g (add p zero) p
  | add_neg (p) : Rel g (add p (neg p)) zero
  | perm (a) {s t} : s.Perm t → Rel g (mon a s) (mon a t)
  | hub (a s) (h : 3 ≤ a) : Rel g (mon a s) zero
  | square (a i s) : Rel g (mon a (i :: i :: s))
       (neg (three (add (mon (a+1) (i :: s)) (mon (a+2) s))))
  | edge (a i j s) (h : g i j ∨ g j i) : Rel g (mon a (i :: j :: s))
       (three (mon (a+2) s))

notation:45 p:46 " ≈[" g "] " q:46 => Rel g p q

theorem rel_three {g : Graph V} {p q : Expr V} (h : p ≈[g] q) : three p ≈[g] three q :=
  Rel.add_congr (Rel.add_congr h h) h

theorem three_zero (g : Graph V) : three zero ≈[g] zero :=
  Rel.trans (Rel.add_congr (Rel.add_zero zero) (Rel.refl zero)) (Rel.add_zero zero)

theorem zero_add (g : Graph V) (p : Expr V) : add zero p ≈[g] p :=
  Rel.trans (Rel.add_comm zero p) (Rel.add_zero p)

theorem neg_zero (g : Graph V) : neg zero ≈[g] zero :=
  Rel.trans (Rel.symm (zero_add g (neg zero))) (Rel.add_neg zero)

theorem neg_cancel {g : Graph V} {p q : Expr V} (h : p ≈[g] neg q) : add p q ≈[g] zero := by
  exact Rel.trans (Rel.add_congr h (Rel.refl q))
    (Rel.trans (Rel.add_comm (neg q) q) (Rel.add_neg q))

theorem three_add (g : Graph V) (p q : Expr V) :
    three (add p q) ≈[g] add (three p) (three q) := by
  -- A reusable medial identity in the free additive presentation.
  have med (a b c d : Expr V) : add (add a b) (add c d) ≈[g] add (add a c) (add b d) := by
    apply Rel.trans (Rel.add_assoc a b (add c d))
    apply Rel.trans (Rel.add_congr (Rel.refl a) (Rel.symm (Rel.add_assoc b c d)))
    apply Rel.trans (Rel.add_congr (Rel.refl a) (Rel.add_congr (Rel.add_comm b c) (Rel.refl d)))
    apply Rel.trans (Rel.add_congr (Rel.refl a) (Rel.add_assoc c b d))
    exact Rel.symm (Rel.add_assoc a c (add b d))
  unfold three
  exact Rel.trans (Rel.add_congr (med p q p q) (Rel.refl (add p q))) (med (add p p) (add q q) p q)

-- Any independent list of length <= alpha bounds all surviving monomials.
theorem mon_zero_above [DecidableEq V] {g : Graph V} {alpha : Nat}
    (bound : ∀ s, Independent g s → s.length ≤ alpha)
    (a : Nat) (s : List V)
    (hd : a + s.length > alpha + 2) : mon a s ≈[g] zero := by
  induction hn : s.length using Nat.strongRecOn generalizing s a with
  | ind k ih =>
    by_cases ha : 3 ≤ a
    · exact Rel.hub a s ha
    by_cases hi : Independent g s
    · have hb := bound s hi; omega
    obtain ⟨i,j,t,hp,hbad⟩ := bad_pair hi
    have hl := hp.length_eq
    simp only [List.length_cons] at hl
    apply Rel.trans (Rel.perm a hp)
    by_cases hij : i = j
    · subst j
      apply Rel.trans (Rel.square a i t)
      have h1 : mon (a+1) (i :: t) ≈[g] zero := ih (t.length+1) (by omega) (a+1) (i::t) (by simp; omega) (by simp)
      have h2 : mon (a+2) t ≈[g] zero := ih t.length (by omega) (a+2) t (by omega) rfl
      exact Rel.trans (Rel.neg_congr (rel_three (Rel.add_congr h1 h2)))
        (Rel.trans (Rel.neg_congr (Rel.trans (rel_three (Rel.add_zero zero)) (three_zero g))) (neg_zero g))
    · have he : g i j ∨ g j i := by
        classical
        by_cases h1 : g i j
        · exact Or.inl h1
        · by_cases h2 : g j i
          · exact Or.inr h2
          · exact False.elim (hbad ⟨hij,h1,h2⟩)
      apply Rel.trans (Rel.edge a i j t he)
      exact Rel.trans (rel_three (ih t.length (by omega) (a+2) t (by omega) rfl)) (three_zero g)

-- Homogeneous additive expressions (the zero expression belongs to all degrees).
inductive Homogeneous {V : Type} (d : Nat) : Expr V → Prop where
  | zero : Homogeneous d zero
  | mon (a s) : a + s.length = d → Homogeneous d (mon a s)
  | add {p q} : Homogeneous d p → Homogeneous d q → Homogeneous d (add p q)
  | neg {p} : Homogeneous d p → Homogeneous d (neg p)

theorem homogeneous_zero_above [DecidableEq V] {g : Graph V} {alpha d : Nat}
    (bound : ∀ s, Independent g s → s.length ≤ alpha)
    (hd : d > alpha+2) {p : Expr V} (hp : Homogeneous d p) : p ≈[g] zero := by
  induction hp with
  | zero => exact Rel.refl zero
  | mon a s h => exact mon_zero_above bound a s (by omega)
  | add hp hq ip iq => exact Rel.trans (Rel.add_congr ip iq) (Rel.add_zero zero)
  | neg hp ip => exact Rel.trans (Rel.neg_congr ip) (neg_zero g)

-- The explicit coefficient functional modulo 3. It respects the entire
-- additive presentation, not merely a selected family of reductions.
noncomputable def coeff (k : Nat) (target : List V) (p : Expr V) : Int := by
  classical
  exact match p with
  | zero => 0
  | mon a s => if a = k ∧ s.Perm target then 1 else 0
  | add p q => coeff k target p + coeff k target q
  | neg p => - coeff k target p

@[simp] theorem coeff_zero (k : Nat) (s : List V) : coeff k s zero = 0 := by simp [coeff]
@[simp] theorem coeff_add (k : Nat) (s : List V) (p q : Expr V) :
    coeff k s (add p q) = coeff k s p + coeff k s q := by simp [coeff]
@[simp] theorem coeff_neg (k : Nat) (s : List V) (p : Expr V) :
    coeff k s (neg p) = - coeff k s p := by simp [coeff]
@[simp] theorem coeff_three (k : Nat) (s : List V) (p : Expr V) :
    coeff k s (three p) = 3 * coeff k s p := by simp [three]; omega

theorem coeff_mon_true {a k : Nat} {s t : List V} (ha : a=k) (h : s.Perm t) :
    coeff k t (mon a s) = 1 := by simp [coeff,ha,h]

theorem coeff_mon_false {a k : Nat} {s t : List V} (h : ¬(a=k ∧ s.Perm t)) :
    coeff k t (mon a s) = 0 := by simp [coeff,h]

theorem coeff_mon_nonneg (k : Nat) (t : List V) (a : Nat) (s : List V) :
    0 ≤ coeff k t (mon a s) ∧ coeff k t (mon a s) ≤ 1 := by
  classical
  by_cases h : a=k ∧ s.Perm t
  · rw [coeff_mon_true h.1 h.2]; decide
  · rw [coeff_mon_false h]; decide

theorem coeff_respects {g : Graph V} {k : Nat} {t : List V}
    (hk : k≤2) (ht : Independent g t) {p q : Expr V} (h : p ≈[g] q) :
    coeff k t p % 3 = coeff k t q % 3 := by
  induction h with
  | refl p => rfl
  | symm h ih => exact ih.symm
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂
  | add_congr h₁ h₂ ih₁ ih₂ => simp; omega
  | neg_congr h ih => simp; omega
  | add_assoc p q r => simp; omega
  | add_comm p q => simp; omega
  | add_zero p => simp
  | add_neg p => simp; omega
  | @perm a s u hp =>
    classical
    by_cases hq : a=k ∧ s.Perm t
    · have hq' := hp.symm.trans hq.2
      rw [coeff_mon_true hq.1 hq.2, coeff_mon_true hq.1 hq']
    · have hn : ¬(a=k ∧ u.Perm t) := by
        intro hc; exact hq ⟨hc.1, hp.trans hc.2⟩
      rw [coeff_mon_false hq, coeff_mon_false hn]
  | hub a s ha =>
    rw [coeff_mon_false (by intro h; omega)]; simp
  | square a i s =>
    have hn : ¬ (a=k ∧ (i::i::s).Perm t) := by
      intro h; have hbad := (independent_perm h.2).mpr ht
      have hh := (List.pairwise_cons.mp hbad).1 i (by simp)
      exact hh.1 rfl
    rw [coeff_mon_false hn]; simp
  | edge a i j s he =>
    have hn : ¬ (a=k ∧ (i::j::s).Perm t) := by
      intro h; have hbad := (independent_perm h.2).mpr ht
      have hh := (List.pairwise_cons.mp hbad).1 j (by simp)
      rcases he with he | he
      · exact hh.2.1 he
      · exact hh.2.2 he
    rw [coeff_mon_false hn]; simp

-- The shifted relations give 3*x^2*(z_i+z_j)*z_U=0 on every edge.
theorem edge_order_three_relation {g : Graph V} {i j : V} (he : g i j ∨ g j i)
    (s : List V) : three (add (mon 2 (i::s)) (mon 2 (j::s))) ≈[g] zero := by
  have hEdge : mon 0 (i::i::j::s) ≈[g] three (mon 2 (i::s)) :=
    Rel.trans (Rel.perm 0 (List.Perm.cons i (List.Perm.swap j i s))) (Rel.edge 0 i j (i::s) he)
  have hSq : mon 0 (i::i::j::s) ≈[g] neg (three (add (mon 1 (i::j::s)) (mon 2 (j::s)))) :=
    Rel.square 0 i (j::s)
  have hz : mon 1 (i::j::s) ≈[g] zero :=
    Rel.trans (Rel.edge 1 i j s he) (Rel.trans (rel_three (Rel.hub 3 s (by omega))) (three_zero g))
  have hs : mon 0 (i::i::j::s) ≈[g] neg (three (mon 2 (j::s))) :=
    Rel.trans hSq (Rel.neg_congr (rel_three (Rel.trans (Rel.add_congr hz (Rel.refl _)) (zero_add g _))))
  have hh := neg_cancel (Rel.trans (Rel.symm hEdge) hs)
  exact Rel.trans (three_add g _ _) hh

-- For any independent nonempty set containing i with neighbor j, an explicit
-- order-three element exists in the exact homogeneous presentation.
theorem independent_witness {g : Graph V} {i j : V} {s : List V}
    (hi : Independent g (i::s)) (he : g i j ∨ g j i)
    :
    ∃ p, Homogeneous (s.length+3) p ∧ (three p ≈[g] zero) ∧ ¬ (p ≈[g] zero) := by
  let p := add (mon 2 (i::s)) (mon 2 (j::s))
  refine ⟨p, Homogeneous.add (Homogeneous.mon _ _ (by simp; omega)) (Homogeneous.mon _ _ (by simp; omega)), edge_order_three_relation he s, ?_⟩
  intro hp
  have hm := coeff_respects (k:=2) (t:=i::s) (by omega) hi hp
  have h1 : coeff 2 (i::s) (mon 2 (i::s)) = 1 := coeff_mon_true rfl (List.Perm.refl _)
  have h2 := coeff_mon_nonneg 2 (i::s) 2 (j::s)
  simp [p,h1] at hm
  omega

-- The actual finite rim cycle, with vertex type Fin r.
def cycle (r : Nat) : Graph (Fin r) := fun i j => j.val = (i.val+1) % r

def next (r : Nat) (hr : 0<r) (i : Fin r) : Fin r := ⟨(i.val+1)%r, Nat.mod_lt _ hr⟩

theorem next_injective {r : Nat} (hr : 0<r) {i j : Fin r} (h : next r hr i = next r hr j) : i=j := by
  have h' := congrArg Fin.val h
  change (i.val+1)%r = (j.val+1)%r at h'
  have hi := i.isLt; have hj := j.isLt
  by_cases a : i.val+1=r <;> by_cases b : j.val+1=r
  · apply Fin.ext; omega
  · rw [a, Nat.mod_self, Nat.mod_eq_of_lt (by omega : j.val+1<r)] at h'; omega
  · rw [b, Nat.mod_self, Nat.mod_eq_of_lt (by omega : i.val+1<r)] at h'; omega
  · rw [Nat.mod_eq_of_lt (by omega : i.val+1<r), Nat.mod_eq_of_lt (by omega : j.val+1<r)] at h'
    exact Fin.ext (by omega)

theorem next_ne_self {r : Nat} (hr : 3≤r) (i : Fin r) : next r (by omega) i ≠ i := by
  intro h; have h' := congrArg Fin.val h
  change (i.val+1)%r=i.val at h'
  have hi := i.isLt
  by_cases a : i.val+1=r
  · rw [a,Nat.mod_self] at h'; omega
  · rw [Nat.mod_eq_of_lt (by omega : i.val+1<r)] at h'; omega

theorem good_members {g : Graph V} {s : List V} (hs : Independent g s)
    {i j : V} (hi : i ∈ s) (hj : j ∈ s) (hij : i≠j) : Good g i j := by
  induction s with
  | nil => simp at hi
  | cons a t ih =>
    have hp := List.pairwise_cons.mp hs
    rcases List.mem_cons.mp hi with h|hi
    · subst i
      rcases List.mem_cons.mp hj with h|hj
      · subst j; contradiction
      · exact hp.1 _ hj
    · rcases List.mem_cons.mp hj with h|hj
      · subst j; exact good_symm (hp.1 _ hi)
      · exact ih hp.2 hi hj

theorem cycle_bound {r : Nat} (hr : 3≤r) (s : List (Fin r)) (hs : Independent (cycle r) s) :
    s.length ≤ r/2 := by
  let f := next r (by omega)
  have h1 : s.Nodup := hs.imp (fun h => h.1)
  have h2 : (s.map f).Nodup := by
    apply List.pairwise_map.mpr
    exact h1.imp (fun hn he => hn (next_injective (by omega) he))
  have hd : (s ++ s.map f).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨h1,h2,?_⟩
    intro i hi j hj h
    obtain ⟨k,hk,hkj⟩ := List.mem_map.mp hj
    have hf : i=f k := h.trans hkj.symm
    by_cases hki : k=i
    · rw [hki] at hf; exact next_ne_self hr i hf.symm
    · have hgood := good_members hs hk hi hki
      exact hgood.2.1 (by unfold cycle; exact congrArg Fin.val hf)
  have hd' : ((s ++ s.map f).map Fin.val).Nodup := by
    apply List.pairwise_map.mpr
    exact hd.imp (fun hn he => hn (Fin.ext he))
  have hsub : ((s ++ s.map f).map Fin.val) ⊆ List.range r := by
    intro a ha
    obtain ⟨i,hi,he⟩ := List.mem_map.mp ha
    rw [← he]; exact List.mem_range.mpr i.isLt
  have hb := hd'.length_le_of_subset hsub
  simp at hb; omega

def evenList (r k : Nat) (hk : k≤r/2) : List (Fin r) :=
  List.ofFn fun i : Fin k => ⟨2*i.val, by have := i.isLt; omega⟩

theorem evenList_independent {r k : Nat} (_hr : 3≤r) (hk : k≤r/2) :
    Independent (cycle r) (evenList r k hk) := by
  unfold Independent evenList
  apply List.pairwise_iff_getElem.mpr
  intro i j hi hj hij
  simp only [List.getElem_ofFn]
  simp only [List.length_ofFn] at hi hj
  change Good (cycle r) ⟨2*i, _⟩ ⟨2*j, _⟩
  have hi' : 2*i+1<r := by omega
  have hj' : 2*j+1<r := by omega
  refine ⟨?_,?_,?_⟩
  · intro h; have hv := congrArg Fin.val h; change 2*i=2*j at hv; omega
  · unfold cycle; change ¬ (2*j=(2*i+1)%r)
    rw [Nat.mod_eq_of_lt hi']; omega
  · unfold cycle; change ¬ (2*i=(2*j+1)%r)
    rw [Nat.mod_eq_of_lt hj']; omega

-- Exact wheel degrees: upper vanishing and every degree 3..floor(r/2)+2.
theorem wheel_zero_above {r d : Nat} (hr : 3≤r) (hd : d>r/2+2)
    {p : Expr (Fin r)} (hp : Homogeneous d p) : p ≈[cycle r] zero :=
  homogeneous_zero_above (cycle_bound hr) hd hp

theorem wheel_order_three {r k : Nat} (hr : 3≤r) (hk : k≤r/2) (hk0 : 1≤k) :
    ∃ p : Expr (Fin r), Homogeneous (k+2) p ∧ (three p ≈[cycle r] zero) ∧ ¬(p ≈[cycle r] zero) := by
  let i : Fin r := ⟨0,by omega⟩
  let j : Fin r := ⟨1,by omega⟩
  have hEdge : cycle r i j := by unfold cycle i j; simp [Nat.mod_eq_of_lt (by omega : 1<r)]
  have hs := evenList_independent hr hk
  have hlen : (evenList r k hk).length=k := by simp [evenList]
  have hmem : i ∈ evenList r k hk := by
    unfold evenList
    apply List.mem_ofFn.mpr
    exact ⟨⟨0,by omega⟩,rfl⟩
  have hp := List.perm_cons_erase hmem
  have hi := (independent_perm hp).mp hs
  obtain ⟨p,hp',h3,hn⟩ := independent_witness hi (Or.inl hEdge)
  have hl := hp.length_eq
  simp only [List.length_cons,hlen] at hl
  refine ⟨p,?_,h3,hn⟩
  have heq : ((evenList r k hk).erase i).length+3=k+2 := by omega
  rwa [←heq]

#print axioms wheel_zero_above
#print axioms wheel_order_three

end ConeWidthAgent24
