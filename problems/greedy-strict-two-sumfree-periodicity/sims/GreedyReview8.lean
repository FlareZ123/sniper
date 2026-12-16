import Std

namespace GreedyReview8

def StrictSum (S : Nat → Prop) (n : Nat) : Prop :=
  ∃ a b : Nat, a < b ∧ S a ∧ S b ∧ a + b = n

def TailPeriodic (S : Nat → Prop) (t p : Nat) : Prop :=
  ∀ n : Nat, t ≤ n → (S n ↔ S (n + p))

def Greedy (f g : Nat) (S : Nat → Prop) : Prop :=
  (∀ n, n ≤ g → (S n ↔ n = f ∨ n = g)) ∧
  (∀ n, g < n → (S n ↔ ¬ StrictSum S n))

theorem greedy_positive {f g : Nat} {S : Nat → Prop}
    (hf : 0 < f) (hfg : f < g) (hs : Greedy f g S) : ¬ S 0 := by
  intro h
  have hz := (hs.1 0 (by omega)).1 h
  omega

theorem strictSum_congr_below {S T : Nat → Prop} {n : Nat}
    (hs : ¬ S 0) (ht : ¬ T 0)
    (he : ∀ k, k < n → (S k ↔ T k)) : StrictSum S n ↔ StrictSum T n := by
  constructor
  · rintro ⟨a,b,hab,ha,hb,hsum⟩
    have hp : 0 < a := by
      by_cases hz : a = 0
      · subst a
        exact False.elim (hs ha)
      · omega
    exact ⟨a,b,hab,(he a (by omega)).1 ha,(he b (by omega)).1 hb,hsum⟩
  · rintro ⟨a,b,hab,ha,hb,hsum⟩
    have hp : 0 < a := by
      by_cases hz : a = 0
      · subst a
        exact False.elim (ht ha)
      · omega
    exact ⟨a,b,hab,(he a (by omega)).2 ha,(he b (by omega)).2 hb,hsum⟩

theorem greedy_unique {f g : Nat} {S T : Nat → Prop}
    (hf : 0 < f) (hfg : f < g) (hs : Greedy f g S) (ht : Greedy f g T) :
    ∀ n, S n ↔ T n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n ≤ g
    · exact (hs.1 n h).trans (ht.1 n h).symm
    · have hsum := strictSum_congr_below (greedy_positive hf hfg hs)
          (greedy_positive hf hfg ht) ih
      exact (hs.2 n (by omega)).trans ((not_congr hsum).trans (ht.2 n (by omega)).symm)

theorem greedy_unbounded {f g : Nat} {S : Nat → Prop} (hs : Greedy f g S) :
    ∀ M, ∃ n, M ≤ n ∧ S n := by
  intro M
  apply Classical.byContradiction
  intro hn
  let n := 2*M+g+1
  have hno : ¬ StrictSum S n := by
    rintro ⟨a,b,hab,ha,hb,hsum⟩
    have hna : a < M := by
      by_cases hh : M ≤ a
      · exact False.elim (hn ⟨a,hh,ha⟩)
      · omega
    have hnb : b < M := by
      by_cases hh : M ≤ b
      · exact False.elim (hn ⟨b,hh,hb⟩)
      · omega
    omega
  exact hn ⟨n,by dsimp [n]; omega,((hs.2 n (by dsimp [n]; omega)).2 hno)⟩

-- Improved threshold: the restricted sumset of a p-periodic tail is itself
-- p-periodic starting at 2t+2p. This deals explicitly with the collision
-- when subtracting p from the larger summand would make the two equal.
theorem sum_tail_periodic {S : Nat → Prop} {t p : Nat}
    (hp : 0 < p) (hS : TailPeriodic S t p) : TailPeriodic (StrictSum S) (2*t+2*p) p := by
  intro n hn
  constructor
  · rintro ⟨a,b,hab,ha,hb,hsum⟩
    have hbt : t ≤ b := by omega
    exact ⟨a,b+p,by omega,ha,(hS b hbt).1 hb,by omega⟩
  · rintro ⟨a,b,hab,ha,hb,hsum⟩
    have hbt : t ≤ b-p := by omega
    have hb' : S (b-p) := (hS (b-p) hbt).2 (by simpa [Nat.sub_add_cancel (by omega : p ≤ b)] using hb)
    by_cases he : a = b-p
    · have hat : t ≤ a-p := by omega
      have ha' : S (a-p) := (hS (a-p) hat).2 (by simpa [Nat.sub_add_cancel (by omega : p ≤ a)] using ha)
      exact ⟨a-p,b,by omega,ha',hb,by omega⟩
    · by_cases hlt : a < b-p
      · exact ⟨a,b-p,hlt,ha,hb',by omega⟩
      · exact ⟨b-p,a,by omega,hb',ha,by omega⟩

theorem tail_transfer {P : Nat → Prop} {t p : Nat} (hp : 0 < p)
    (hP : TailPeriodic P t p) (hwindow : ∀ n, t ≤ n → n < t+p → P n) :
    ∀ n, t ≤ n → P n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases h : n < t+p
    · exact hwindow n hn h
    · have hnp : t ≤ n-p := by omega
      have hlt : n-p < n := by omega
      have hprev := ih (n-p) hlt hnp
      have hstep := (hP (n-p) hnp).1 hprev
      simpa [Nat.sub_add_cancel (by omega : p ≤ n)] using hstep

-- A finite verification of the full recurrence, below max(g+1, 2t+2p)+p,
-- suffices. No bounded experiment or guessed period is assumed here.
theorem finite_recurrence {S : Nat → Prop} {f g t p : Nat}
    (hp : 0 < p) (hS : TailPeriodic S t p)
    (hseed : ∀ n, n ≤ g → (S n ↔ n=f ∨ n=g))
    (hcheck : ∀ n, g<n → n < max (g+1) (2*t+2*p) + p → (S n ↔ ¬ StrictSum S n)) :
    Greedy f g S := by
  refine ⟨hseed, ?_⟩
  let U := max (g+1) (2*t+2*p)
  have hU1 : g < U := by dsimp [U]; omega
  have hU2 : 2*t+2*p ≤ U := by dsimp [U]; omega
  have hUt : t ≤ U := by omega
  have hsum := sum_tail_periodic hp hS
  have hper : TailPeriodic (fun n => S n ↔ ¬ StrictSum S n) U p := by
    intro n hn
    have h1 := hS n (by omega : t ≤ n)
    have h2 := hsum n (by omega : 2*t+2*p ≤ n)
    exact ⟨fun h => h1.symm.trans (h.trans (not_congr h2)), fun h => h1.trans (h.trans (not_congr h2).symm)⟩
  have htail := tail_transfer hp hper (fun n hn hb => hcheck n (by omega) hb)
  intro n hn
  by_cases h : n < U
  · exact hcheck n hn (by omega)
  · exact htail n (by omega)

-- Exact large-seed parameter partition, matching the six scripts' domains.
-- We formulate y = g mod 2f, separate from the quotient equation.
def LargeSector (f h y : Nat) : Prop :=
  (y = 0 ∧ 5 ≤ f) ∨
  (y = 1 ∧ (2 ≤ h ∨ 5 ≤ f)) ∨
  (2 ≤ y ∧ 2*y ≤ f) ∨
  (3 ≤ y ∧ 2*y = f+1) ∨
  (∃ x, 2 ≤ x ∧ f ≥ 2*x+2 ∧ y+x=f) ∨
  (y+1=f ∧ 2 ≤ h) ∨
  (y+1=f ∧ h=1) ∨
  y=f ∨
  (∃ x, 1 ≤ x ∧ x < f ∧ y=f+x) ∨
  (f=4 ∧ (y=0 ∨ (h=1 ∧ y=1)))

theorem large_sector_complete (f h y : Nat) (hf : 4 ≤ f) (hh : 1 ≤ h)
    (hy : y < 2*f) : LargeSector f h y := by
  unfold LargeSector
  by_cases h0 : y=0
  · by_cases hf5 : 5 ≤ f
    · exact Or.inl ⟨h0,hf5⟩
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega,Or.inl h0⟩))))))))
  by_cases h1 : y=1
  · by_cases he : 2 ≤ h ∨ 5 ≤ f
    · exact Or.inr (Or.inl ⟨h1,he⟩)
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega,Or.inr ⟨by omega,h1⟩⟩))))))))
  by_cases hfar : 2*y ≤ f
  · exact Or.inr (Or.inr (Or.inl ⟨by omega,hfar⟩))
  by_cases hmid : 2*y=f+1
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega,hmid⟩)))
  by_cases hnear : y+2 ≤ f
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨f-y,by omega,by omega,by omega⟩))))
  by_cases hcent : y+1=f
  · by_cases h2 : 2 ≤ h
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hcent,h2⟩)))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hcent,by omega⟩))))))
  by_cases heq : y=f
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl heq)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨y-f,by omega,by omega,by omega⟩))))))))

-- The block/radix representation has no hidden coverage restrictions.
theorem radix_decomposition (n m f : Nat) (hm : 0<m) (hf : 0<f) :
    ∃ j u r p : Nat, p<2 ∧ r<f ∧ (2*u+p)*f+r<m ∧
      n=j*m+(2*u+p)*f+r := by
  let b := n % m
  let q := b / f
  let r := b % f
  have hq : 2*(q/2)+q%2=q := Nat.div_add_mod q 2
  have hb : q*f+r=b := by
    rw [Nat.mul_comm q f]
    exact Nat.div_add_mod b f
  have hn : n/m*m+b=n := by
    rw [Nat.mul_comm (n/m) m]
    exact Nat.div_add_mod n m
  refine ⟨n/m,q/2,r,q%2,Nat.mod_lt _ (by decide),Nat.mod_lt _ hf,?_,?_⟩
  · rw [hq,hb]
    exact Nat.mod_lt _ hm
  · rw [hq]
    omega

#print axioms greedy_unique
#print axioms greedy_unbounded
#print axioms sum_tail_periodic
#print axioms tail_transfer
#print axioms finite_recurrence
#print axioms large_sector_complete
#print axioms radix_decomposition

end GreedyReview8
