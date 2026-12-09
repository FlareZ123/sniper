import Std

/-! Independent finite-cycle certificate theorem for P2720.
The literal finite-field map is represented by least residues. The large
numerical enumeration is external C++; this file proves the abstract
certificate obligations, not the 4.3-billion-step computation itself. -/
namespace HenonCertificate105

set_option maxRecDepth 4096
set_option maxHeartbeats 3000000

def State (p : Nat) := Fin p × Fin p

def modSub {p : Nat} (c x : Fin p) : Fin p :=
  if h : x.val ≤ c.val then
    ⟨c.val - x.val, by omega⟩
  else
    ⟨p + c.val - x.val, by omega⟩

theorem modSub_literal {p : Nat} (c x : Fin p) :
    (modSub c x).val = (c.val + p - x.val) % p := by
  unfold modSub
  split
  next h =>
    simp only
    have he : c.val + p - x.val = (c.val - x.val) + p := by omega
    rw [he, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega : c.val - x.val < p)]
  next h =>
    simp only
    rw [Nat.mod_eq_of_lt (by omega : c.val + p - x.val < p)]
    omega

theorem modSub_val_le {p : Nat} (c x : Fin p) (h : x.val ≤ c.val) :
    (modSub c x).val = c.val-x.val := by simp [modSub, h]

theorem modSub_val_gt {p : Nat} (c x : Fin p) (h : ¬ x.val ≤ c.val) :
    (modSub c x).val = p+c.val-x.val := by simp [modSub, h]

theorem modSub_involution {p : Nat} (c x : Fin p) : modSub c (modSub c x) = x := by
  apply Fin.ext
  by_cases h : x.val ≤ c.val
  · have hv := modSub_val_le c x h
    have ho : (modSub c x).val ≤ c.val := by omega
    rw [modSub_val_le c (modSub c x) ho, hv]
    omega
  · have hv := modSub_val_gt c x h
    have ho : ¬ (modSub c x).val ≤ c.val := by omega
    rw [modSub_val_gt c (modSub c x) ho, hv]
    omega

def squarePlusOne {p : Nat} (x : Fin p) : Fin p :=
  ⟨(x.val * x.val + 1) % p, Nat.mod_lt _ x.pos⟩

def henon {p : Nat} (s : State p) : State p :=
  (s.2, modSub (squarePlusOne s.2) s.1)

def invHenon {p : Nat} (s : State p) : State p :=
  (modSub (squarePlusOne s.1) s.2, s.1)

theorem henon_leftInverse {p : Nat} :
    Function.LeftInverse (@invHenon p) (@henon p) := by
  intro s
  rcases s with ⟨x,y⟩
  simp [henon, invHenon, modSub_involution]
  rfl

theorem henon_rightInverse {p : Nat} :
    Function.RightInverse (@invHenon p) (@henon p) := by
  intro s
  rcases s with ⟨x,y⟩
  simp [henon, invHenon, modSub_involution]
  rfl

theorem henon_injective {p : Nat} : Function.Injective (@henon p) :=
  henon_leftInverse.injective

theorem henon_literal {p : Nat} (s : State p) :
    (henon s).1.val = s.2.val ∧
    (henon s).2.val = ((s.2.val * s.2.val + 1) % p + p - s.1.val) % p := by
  exact ⟨rfl, modSub_literal _ _⟩

-- Certificate-independent arithmetic: the multiplication and addition must
-- use at least 33 bits at the target, as the C++ checker does.
theorem literal_state_count : 65537 * 65537 = 4295098369 := by decide

theorem bounded_trial_divisors : ∀ d : Fin 257, 2 ≤ d.val → 65537 % d.val ≠ 0 := by decide

theorem prime65537_factorization (a b : Nat) (h : a*b = 65537) : a = 1 ∨ b = 1 := by
  by_cases ha : a = 1
  · exact Or.inl ha
  by_cases hb : b = 1
  · exact Or.inr hb
  have ha0 : a ≠ 0 := by intro e; simp [e] at h
  have hb0 : b ≠ 0 := by intro e; simp [e] at h
  have h2a : 2 ≤ a := by omega
  have h2b : 2 ≤ b := by omega
  have hsmall : a < 257 ∨ b < 257 := by
    by_cases hsa : a < 257
    · exact Or.inl hsa
    by_cases hsb : b < 257
    · exact Or.inr hsb
    have hbig := Nat.mul_le_mul (show 257 ≤ a by omega) (show 257 ≤ b by omega)
    rw [h] at hbig
    omega
  rcases hsmall with hsa | hsb
  · have hh := bounded_trial_divisors ⟨a,hsa⟩ h2a
    apply False.elim
    apply hh
    change 65537 % a = 0
    rw [←h, Nat.mul_mod_right]
  · have hh := bounded_trial_divisors ⟨b,hsb⟩ h2b
    apply False.elim
    apply hh
    change 65537 % b = 0
    rw [←h, Nat.mul_mod_left]

section Generic
variable {α : Type}

def iter (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_add (f : α → α) (a b : Nat) (x : α) :
    iter f (a+b) x = iter f a (iter f b x) := by
  induction a with
  | zero => simp [iter]
  | succ a ih => rw [Nat.succ_add]; simp [iter, ih]

theorem iter_injective (f : α → α) (hf : Function.Injective f) (n : Nat) :
    Function.Injective (iter f n) := by
  induction n with
  | zero => intro x y h; exact h
  | succ n ih => intro x y h; exact ih (hf h)

theorem iter_mod_period (f : α → α) {n : Nat} {x : α} (hn : 0 < n)
    (hp : iter f n x = x) (k : Nat) : iter f k x = iter f (k % n) x := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hlt : k < n
    · rw [Nat.mod_eq_of_lt hlt]
    · have hle : n ≤ k := by omega
      calc
        iter f k x = iter f ((k-n)+n) x := by rw [Nat.sub_add_cancel hle]
        _ = iter f (k-n) x := by rw [iter_add, hp]
        _ = iter f ((k-n)%n) x := ih (k-n) (by omega)
        _ = iter f (k%n) x := by rw [← Nat.mod_eq_sub_mod hle]

structure Cycle (α : Type) where
  seed : α
  period : Nat

def Valid (f : α → α) (c : Cycle α) : Prop :=
  0 < c.period ∧ iter f c.period c.seed = c.seed ∧
  ∀ k, 0 < k → k < c.period → iter f k c.seed ≠ c.seed

def states (f : α → α) (c : Cycle α) : List α :=
  (List.range c.period).map (fun i => iter f i c.seed)

theorem states_length (f : α → α) (c : Cycle α) :
    (states f c).length = c.period := by simp [states]

theorem states_nodup (f : α → α) (hf : Function.Injective f) (c : Cycle α)
    (hc : Valid f c) : (states f c).Nodup := by
  change List.Pairwise (fun a b => a ≠ b) (states f c)
  rw [List.pairwise_iff_getElem]
  intro i j hi hj hij heq
  simp [states] at hi hj heq
  have hji : j = i + (j-i) := by omega
  have he : iter f i c.seed = iter f i (iter f (j-i) c.seed) := by
    calc
      _ = iter f j c.seed := heq
      _ = iter f (i+(j-i)) c.seed := by rw [←hji]
      _ = _ := iter_add _ _ _ _
  have he' := iter_injective f hf i he
  exact (hc.2.2 (j-i) (by omega) (by omega)) he'.symm

theorem seed_mem (f : α → α) (c : Cycle α) (hc : Valid f c) :
    c.seed ∈ states f c := by
  apply List.mem_map.mpr
  exact ⟨0, List.mem_range.mpr hc.1, rfl⟩

theorem member_iter_mem (f : α → α) (c : Cycle α) (hc : Valid f c)
    {z : α} (hz : z ∈ states f c) (k : Nat) : iter f k z ∈ states f c := by
  obtain ⟨i, hi, he⟩ := List.mem_map.mp hz
  apply List.mem_map.mpr
  refine ⟨(k+i)%c.period, List.mem_range.mpr (Nat.mod_lt _ hc.1), ?_⟩
  rw [←iter_mod_period f hc.1 hc.2.1, iter_add, he]

theorem member_reaches_seed (f : α → α) (c : Cycle α) (hc : Valid f c)
    {z : α} (hz : z ∈ states f c) : ∃ k, iter f k z = c.seed := by
  obtain ⟨i, hi, he⟩ := List.mem_map.mp hz
  have hi' := List.mem_range.mp hi
  refine ⟨c.period-i, ?_⟩
  rw [←he, ←iter_add, Nat.sub_add_cancel (Nat.le_of_lt hi'), hc.2.1]

theorem intersection_implies_later_seed (f : α → α) (c d : Cycle α)
    (hc : Valid f c) (hd : Valid f d) {z : α}
    (hz : z ∈ states f c) (hz' : z ∈ states f d) : d.seed ∈ states f c := by
  obtain ⟨k,hk⟩ := member_reaches_seed f d hd hz'
  rw [←hk]
  exact member_iter_mem f c hc hz k

theorem period_at_member (f : α → α) (hf : Function.Injective f)
    (c : Cycle α) (hc : Valid f c) {z : α} (hz : z ∈ states f c) :
    Valid f ⟨z,c.period⟩ := by
  obtain ⟨i, _, he⟩ := List.mem_map.mp hz
  subst z
  refine ⟨hc.1, ?_, ?_⟩
  · change iter f c.period (iter f i c.seed) = iter f i c.seed
    rw [←iter_add, Nat.add_comm c.period i, iter_add, hc.2.1]
  · intro k hk hkn hreturn
    change iter f k (iter f i c.seed) = iter f i c.seed at hreturn
    apply hc.2.2 k hk hkn
    apply iter_injective f hf i
    rw [←iter_add, Nat.add_comm i k, iter_add, hreturn]

theorem valid_period_unique (f : α → α) (x : α) (n m : Nat)
    (hn : Valid f ⟨x,n⟩) (hm : Valid f ⟨x,m⟩) : n=m := by
  by_cases h : n < m
  · exact False.elim (hm.2.2 n hn.1 h hn.2.1)
  by_cases h' : m < n
  · exact False.elim (hn.2.2 m hm.1 h' hm.2.1)
  omega

def allStates (f : α → α) (cs : List (Cycle α)) : List α :=
  (cs.map (states f)).flatten

theorem allStates_nodup (f : α → α) (hf : Function.Injective f)
    (cs : List (Cycle α)) (hv : ∀ c ∈ cs, Valid f c)
    (hd : cs.Pairwise (fun c d => d.seed ∉ states f c)) :
    (allStates f cs).Nodup := by
  induction cs with
  | nil => simp [allStates]
  | cons c cs ih =>
    rw [List.pairwise_cons] at hd
    have hc := hv c (List.mem_cons_self)
    change (states f c ++ allStates f cs).Nodup
    rw [List.nodup_append]
    refine ⟨states_nodup f hf c hc, ih (fun d hm => hv d (List.mem_cons_of_mem _ hm)) hd.2, ?_⟩
    intro a ha b hb heq
    subst b
    obtain ⟨l,hl,hm⟩ := List.mem_flatten.mp hb
    obtain ⟨d,hds,he⟩ := List.mem_map.mp hl
    subst l
    exact hd.1 d hds (intersection_implies_later_seed f c d hc (hv d (List.mem_cons_of_mem _ hds)) ha hm)

theorem allStates_length (f : α → α) (cs : List (Cycle α)) :
    (allStates f cs).length = (cs.map Cycle.period).sum := by
  induction cs with
  | nil => simp [allStates]
  | cons c cs ih =>
    change (states f c ++ allStates f cs).length = (c.period :: cs.map Cycle.period).sum
    simp [states_length, ih]

theorem map_nodup_injective {β : Type} (g : α → β) (hg : Function.Injective g)
    {l : List α} (hl : l.Nodup) : (l.map g).Nodup := by
  exact List.Pairwise.map g (fun _ _ h e => h (hg e)) hl

-- A nodup list with the full finite cardinality contains every state.
theorem exact_cover {N : Nat} (g : α → Fin N) (hg : Function.Injective g)
    (l : List α) (hl : l.Nodup) (hn : l.length=N) (x : α) : x ∈ l := by
  classical
  by_cases hx : x ∈ l
  · exact hx
  · have hh : (x::l).Nodup := List.nodup_cons.mpr ⟨hx,hl⟩
    have hm := map_nodup_injective g hg hh
    have hle := hm.length_le_of_subset (l₂ := List.finRange N) (fun a _ => List.mem_finRange a)
    simp [hn] at hle
    omega

end Generic

def encode {p : Nat} (s : State p) : Fin (p*p) :=
  ⟨s.1.val*p+s.2.val, by
    have h₁ := s.1.isLt
    have h₂ := s.2.isLt
    calc
      s.1.val*p+s.2.val < s.1.val*p+p := Nat.add_lt_add_left h₂ _
      _ = (s.1.val+1)*p := by rw [Nat.add_mul, Nat.one_mul]
      _ ≤ p*p := Nat.mul_le_mul_right _ (by omega)⟩

theorem encode_injective {p : Nat} : Function.Injective (@encode p) := by
  intro a b he
  have h : a.1.val*p+a.2.val = b.1.val*p+b.2.val := congrArg Fin.val he
  have hp := a.1.pos
  have hmod := congrArg (fun t : Nat => t % p) h
  have hdiv := congrArg (fun t : Nat => t / p) h
  rw [Nat.mul_comm a.1.val p, Nat.mul_comm b.1.val p,
    Nat.mul_add_mod, Nat.mul_add_mod, Nat.mod_eq_of_lt a.2.isLt, Nat.mod_eq_of_lt b.2.isLt] at hmod
  rw [Nat.mul_comm a.1.val p, Nat.mul_comm b.1.val p,
    Nat.mul_add_div hp, Nat.mul_add_div hp, Nat.div_eq_of_lt a.2.isLt, Nat.div_eq_of_lt b.2.isLt,
    Nat.add_zero, Nat.add_zero] at hdiv
  exact Prod.ext (Fin.ext hdiv) (Fin.ext hmod)

-- Exact statement bridge: every point has least period <= M; the chosen
-- cycle has least period M; any point of least period M lies on that cycle.
-- Thus there is exactly one maximum cycle. No hidden analytic assumptions.
theorem complete_maximum_certificate {p M : Nat} (cs : List (Cycle (State p)))
    (hv : ∀ c ∈ cs, Valid henon c)
    (hd : cs.Pairwise (fun c d => d.seed ∉ states henon c))
    (hcount : (cs.map Cycle.period).sum = p*p)
    (chosen : Cycle (State p)) (hmem : chosen ∈ cs) (hmax : chosen.period = M)
    (hbound : ∀ c ∈ cs, c.period ≤ M)
    (hunique : ∀ c ∈ cs, c.period = M → c = chosen) :
    (∀ s : State p, ∃ n, Valid henon ⟨s,n⟩ ∧ n ≤ M) ∧
    Valid henon ⟨chosen.seed,M⟩ ∧
    (∀ s : State p, Valid henon ⟨s,M⟩ → ∃ k, iter henon k chosen.seed = s) := by
  have hnd := allStates_nodup henon henon_injective cs hv hd
  have hlen : (allStates henon cs).length = p*p := by rw [allStates_length, hcount]
  have cover : ∀ s : State p, ∃ c ∈ cs, s ∈ states henon c := by
    intro s
    have hs := exact_cover encode encode_injective (allStates henon cs) hnd hlen s
    obtain ⟨l,hl,hm⟩ := List.mem_flatten.mp hs
    obtain ⟨c,hc,he⟩ := List.mem_map.mp hl
    exact ⟨c,hc,he ▸ hm⟩
  refine ⟨?_, ?_, ?_⟩
  · intro s
    obtain ⟨c,hc,hs⟩ := cover s
    exact ⟨c.period, period_at_member henon henon_injective c (hv c hc) hs, hbound c hc⟩
  · have h := hv chosen hmem
    cases chosen
    simp_all
  · intro s hs
    obtain ⟨c,hc,hm⟩ := cover s
    have hp := valid_period_unique henon s c.period M
      (period_at_member henon henon_injective c (hv c hc) hm) hs
    have he := hunique c hc hp
    subst c
    obtain ⟨i,_,hi⟩ := List.mem_map.mp hm
    exact ⟨i,hi⟩

#print axioms modSub_literal
#print axioms modSub_involution
#print axioms henon_leftInverse
#print axioms henon_rightInverse
#print axioms henon_literal
#print axioms prime65537_factorization
#print axioms states_nodup
#print axioms intersection_implies_later_seed
#print axioms allStates_nodup
#print axioms complete_maximum_certificate

end HenonCertificate105
