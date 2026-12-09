import Std

/-! Weighted minimum-cover kernel for expansions of arbitrary triangle books.
The four costs are the exact conditional covering costs according as both,
only the first, only the second, or neither central vertex is chosen. -/
namespace BookPurityAgent11

structure Page where
  t : Nat
  x : Nat
  y : Nat

def S (f : Page → Nat) (ps : List Page) : Nat := (ps.map f).sum

def D (u v : Nat) := u+v
def B (u : Nat) (ps : List Page) := u+S (fun p => min p.t p.y) ps
def C (v : Nat) (ps : List Page) := v+S (fun p => min p.t p.x) ps
def A (z : Nat) (ps : List Page) := z+S (fun p => min p.t (p.x+p.y)) ps

def PageTight (p : Page) (a b c k : Nat) : Prop :=
  (0 < p.t → (b=k ∧ p.t ≤ p.y) ∨ (c=k ∧ p.t ≤ p.x) ∨ (a=k ∧ p.t ≤ p.x+p.y)) ∧
  (0 < p.x → (c=k ∧ p.x ≤ p.t) ∨ (a=k ∧ p.x+p.y ≤ p.t)) ∧
  (0 < p.y → (b=k ∧ p.y ≤ p.t) ∨ (a=k ∧ p.x+p.y ≤ p.t))

theorem local_bounds (p : Page) {a b c k : Nat} (h : PageTight p a b c k) :
    p.x ≤ p.t ∧ p.y ≤ p.t ∧ p.t ≤ p.x+p.y := by
  obtain ⟨ht,hx,hy⟩ := h
  constructor
  · by_cases hp : p.x=0
    · omega
    · rcases hx (by omega) with ⟨_,h⟩|⟨_,h⟩ <;> omega
  constructor
  · by_cases hp : p.y=0
    · omega
    · rcases hy (by omega) with ⟨_,h⟩|⟨_,h⟩ <;> omega
  · by_cases hp : p.t=0
    · omega
    · rcases ht (by omega) with ⟨_,h⟩|⟨_,h⟩|⟨_,h⟩ <;> omega

theorem sum_le (ps : List Page) (f g : Page → Nat)
    (h : ∀ p ∈ ps, f p ≤ g p) : S f ps ≤ S g ps := by
  induction ps with
  | nil => simp [S]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs := ih (fun q hq => h q (by simp [hq]))
    simp [S] at hs ⊢
    omega

theorem sum_eq (ps : List Page) (f g : Page → Nat)
    (h : ∀ p ∈ ps, f p = g p) : S f ps = S g ps := by
  exact Nat.le_antisymm (sum_le ps f g (fun p hp => Nat.le_of_eq (h p hp)))
    (sum_le ps g f (fun p hp => Nat.le_of_eq (h p hp).symm))

theorem sum_add (ps : List Page) (f g : Page → Nat) :
    S (fun p => f p + g p) ps = S f ps + S g ps := by
  induction ps with
  | nil => simp [S]
  | cons p ps ih =>
    simp [S] at ih ⊢
    omega

theorem positive_member (ps : List Page) (f : Page → Nat) (h : 0 < S f ps) :
    ∃ p ∈ ps, 0 < f p := by
  induction ps with
  | nil => simp [S] at h
  | cons p ps ih =>
    by_cases hp : 0 < f p
    · exact ⟨p,by simp,hp⟩
    · have htail : 0 < S f ps := by simp [S] at h ⊢; omega
      obtain ⟨q,hq,hf⟩ := ih htail
      exact ⟨q,by simp [hq],hf⟩

-- A cover of positive weight that is tight at every positive coordinate has
-- total weight exactly three times the optimum. No upper bound on page count.
theorem book_purity (u v z k : Nat) (ps : List Page)
    (hd : k ≤ D u v) (hb : k ≤ B u ps) (hc : k ≤ C v ps) (ha : k ≤ A z ps)
    (hu : 0<u → D u v=k ∨ B u ps=k)
    (hv : 0<v → D u v=k ∨ C v ps=k)
    (hz : 0<z → A z ps=k)
    (ht : ∀ p ∈ ps, PageTight p (A z ps) (B u ps) (C v ps) k) :
    u+v+z+S (fun p => p.t+p.x+p.y) ps = 3*k := by
  have bounds : ∀ p ∈ ps, p.x ≤ p.t ∧ p.y ≤ p.t ∧ p.t ≤ p.x+p.y :=
    fun p hp => local_bounds p (ht p hp)
  have bx : S (fun p => min p.t p.x) ps = S Page.x ps :=
    sum_eq ps _ _ (fun p hp => Nat.min_eq_right (bounds p hp).1)
  have byy : S (fun p => min p.t p.y) ps = S Page.y ps :=
    sum_eq ps _ _ (fun p hp => Nat.min_eq_right (bounds p hp).2.1)
  have htmin : S (fun p => min p.t (p.x+p.y)) ps = S Page.t ps :=
    sum_eq ps _ _ (fun p hp => Nat.min_eq_left (bounds p hp).2.2)
  have hB : B u ps = u+S Page.y ps := by simp [B,byy]
  have hC : C v ps = v+S Page.x ps := by simp [C,bx]
  have hA : A z ps = z+S Page.t ps := by simp [A,htmin]
  have hT : S Page.t ps ≤ S Page.x ps + S Page.y ps := by
    rw [← sum_add]
    exact sum_le ps _ _ (fun p hp => (bounds p hp).2.2)
  have hX : S Page.x ps ≤ S Page.t ps := sum_le ps _ _ (fun p hp => (bounds p hp).1)
  have hY : S Page.y ps ≤ S Page.t ps := sum_le ps _ _ (fun p hp => (bounds p hp).2.1)
  have eqA : A z ps=k := by
    apply Decidable.byContradiction
    intro hn
    have z0 : z=0 := by
      apply Decidable.byContradiction
      intro h
      exact hn (hz (by omega))
    have posX : 0<S Page.x ps → C v ps=k := by
      intro h
      obtain ⟨p,hp,hx⟩ := positive_member ps Page.x h
      rcases (ht p hp).2.1 hx with ⟨h,_⟩|⟨h,_⟩
      · exact h
      · contradiction
    have posY : 0<S Page.y ps → B u ps=k := by
      intro h
      obtain ⟨p,hp,hy⟩ := positive_member ps Page.y h
      rcases (ht p hp).2.2 hy with ⟨h,_⟩|⟨h,_⟩
      · exact h
      · contradiction
    unfold D at hd
    by_cases hx : 0<S Page.x ps <;> by_cases hy : 0<S Page.y ps
    · have h1 := posX hx; have h2 := posY hy; omega
    · have h1 := posX hx; omega
    · have h1 := posY hy; omega
    · omega
  have eqB : B u ps=k := by
    apply Decidable.byContradiction
    intro hn
    have pageEq : ∀ p ∈ ps, p.t=p.x+p.y := by
      intro p hp
      have b := bounds p hp
      by_cases hy : 0<p.y
      · rcases (ht p hp).2.2 hy with ⟨h,_⟩|⟨_,h⟩
        · contradiction
        · omega
      · omega
    have sumEq : S Page.t ps = S Page.x ps+S Page.y ps := by
      rw [← sum_add]; exact sum_eq ps _ _ pageEq
    have up : 0<u := by omega
    have deq : D u v=k := by
      rcases hu up with h|h
      · exact h
      · contradiction
    unfold D at deq
    omega
  have eqC : C v ps=k := by
    apply Decidable.byContradiction
    intro hn
    have pageEq : ∀ p ∈ ps, p.t=p.x+p.y := by
      intro p hp
      have b := bounds p hp
      by_cases hx : 0<p.x
      · rcases (ht p hp).2.1 hx with ⟨h,_⟩|⟨_,h⟩
        · contradiction
        · omega
      · omega
    have sumEq : S Page.t ps = S Page.x ps+S Page.y ps := by
      rw [← sum_add]; exact sum_eq ps _ _ pageEq
    have vp : 0<v := by omega
    have deq : D u v=k := by
      rcases hv vp with h|h
      · exact h
      · contradiction
    unfold D at deq
    omega
  rw [sum_add, sum_add]
  omega

#print axioms book_purity
end BookPurityAgent11
