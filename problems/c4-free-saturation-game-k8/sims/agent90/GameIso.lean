import GameCore
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace C4Game

structure Iso (g h : Graph) where
  p : V → V
  q : V → V
  pq : ∀ x, p (q x) = x
  qp : ∀ x, q (p x) = x
  adj : ∀ x y, g x y = h (p x) (p y)

def Iso.symm {g h : Graph} (i : Iso g h) : Iso h g where
  p := i.q
  q := i.p
  pq := i.qp
  qp := i.pq
  adj := by intro x y; rw [i.adj,i.pq,i.pq]

theorem Iso.inj {g h : Graph} (i : Iso g h) {x y : V} (he : i.p x = i.p y) : x=y := by
  have hq := congrArg i.q he
  rwa [i.qp,i.qp] at hq

theorem Iso.walk {g h : Graph} (i : Iso g h) (a b : V) : Walk3 g a b ↔ Walk3 h (i.p a) (i.p b) := by
  constructor
  · rintro ⟨x,y,h1,h2,h3⟩
    exact ⟨i.p x,i.p y,by rw [← i.adj]; exact h1,by rw [← i.adj]; exact h2,by rw [← i.adj]; exact h3⟩
  · rintro ⟨x,y,h1,h2,h3⟩
    refine ⟨i.q x,i.q y,?_,?_,?_⟩
    · rwa [i.adj,i.pq]
    · rwa [i.adj,i.pq,i.pq]
    · rwa [i.adj,i.pq]

theorem Iso.legal {g h : Graph} (i : Iso g h) (a b : V) : Legal g a b ↔ Legal h (i.p a) (i.p b) := by
  unfold Legal
  rw [i.adj,i.walk]
  constructor
  · rintro ⟨h1,h2,h3⟩; exact ⟨fun he => h1 (i.inj he),h2,h3⟩
  · rintro ⟨h1,h2,h3⟩; exact ⟨fun he => h1 (congrArg i.p he),h2,h3⟩

def Iso.add {g h : Graph} (i : Iso g h) (a b : V) : Iso (add g a b) (add h (i.p a) (i.p b)) where
  p := i.p
  q := i.q
  pq := i.pq
  qp := i.qp
  adj := by
    intro x y
    apply Bool.eq_iff_iff.mpr
    simp only [add_iff]
    rw [i.adj]
    constructor
    · rintro (⟨h1,h2⟩|⟨h1,h2⟩|he)
      · exact Or.inl ⟨congrArg i.p h1,congrArg i.p h2⟩
      · exact Or.inr (Or.inl ⟨congrArg i.p h1,congrArg i.p h2⟩)
      · exact Or.inr (Or.inr he)
    · rintro (⟨h1,h2⟩|⟨h1,h2⟩|he)
      · exact Or.inl ⟨i.inj h1,i.inj h2⟩
      · exact Or.inr (Or.inl ⟨i.inj h1,i.inj h2⟩)
      · exact Or.inr (Or.inr he)

theorem value_iso (f : Nat) (g h : Graph) (i : Iso g h) (n : Nat) (hv : HasValue f g n) : HasValue f h n := by
  induction f generalizing g h n with
  | zero =>
    refine ⟨hv.1,?_⟩
    intro a b hl
    have hl' : Legal g (i.q a) (i.q b) := (i.symm.legal a b).mp hl
    exact hv.2 _ _ hl'
  | succ f ih =>
    constructor
    · intro a b hl
      have hl' : Legal g (i.q a) (i.q b) := (i.symm.legal a b).mp hl
      obtain ⟨k,hk,hkn⟩ := hv.1 _ _ hl'
      have hh := ih _ _ (i.add (i.q a) (i.q b)) k hk
      change HasValue f (add h (i.p (i.q a)) (i.p (i.q b))) k at hh
      rw [i.pq,i.pq] at hh
      exact ⟨k,hh,hkn⟩
    · intro k hk
      obtain ⟨a,b,hl,hv'⟩ := hv.2 k hk
      exact ⟨i.p a,i.p b,(i.legal a b).mp hl,ih _ _ (i.add a b) k hv'⟩

end C4Game
