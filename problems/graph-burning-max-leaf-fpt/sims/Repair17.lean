import Std

namespace Repair17

def isum : {n : Nat} → (Fin n → Int) → Int
  | 0, _ => 0
  | n+1, f => isum (fun i => f i.castSucc) + f (Fin.last n)

def budget : {n : Nat} → (Fin n → Int) → Nat
  | 0, _ => 0
  | n+1, f => budget (fun i => f i.castSucc) + (f (Fin.last n)).natAbs

@[simp] theorem isum_zero (n : Nat) : isum (fun _ : Fin n => (0:Int)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [isum, ih]

theorem isum_add {n} (f g : Fin n → Int) :
    isum (fun i => f i + g i) = isum f + isum g := by
  induction n with
  | zero => simp [isum]
  | succ n ih => simp only [isum]; rw [ih]; omega

theorem isum_single {n} (p : Fin n) (x : Int) :
    isum (fun i => if i=p then x else 0) = x := by
  induction n with
  | zero => exact Fin.elim0 p
  | succ n ih =>
    refine Fin.lastCases ?_ (fun j => ?_) p
    · simp only [isum]
      have hn : ∀ i : Fin n, i.castSucc ≠ Fin.last n := by
        intro i hi; have := congrArg Fin.val hi; simp at this; omega
      simp [hn]
    · have h : ∀ i : Fin n, (if i.castSucc=j.castSucc then x else 0) = (if i=j then x else 0) := by
        intro i; simp [Fin.ext_iff]
      simp only [isum]
      rw [show (fun i : Fin n => if i.castSucc=j.castSucc then x else 0) = (fun i => if i=j then x else 0) from funext h, ih]
      have hn : Fin.last n ≠ j.castSucc := by intro hh; have := congrArg Fin.val hh; simp at this; omega
      simp [hn]

theorem budget_le {n} (f : Fin n → Int) (E : Nat)
    (h : ∀ i, (f i).natAbs ≤ E) : budget f ≤ n*E := by
  induction n with
  | zero => simp [budget]
  | succ n ih =>
    simp only [budget, Nat.succ_mul]
    have hb := ih (fun i => f i.castSucc) (fun i => h i.castSucc)
    have hl := h (Fin.last n)
    omega

theorem budget_update {n} (f : Fin n → Int) (p : Fin n) (x : Int) :
    budget (fun i => f i + if i=p then x else 0) ≤ budget f + x.natAbs := by
  induction n with
  | zero => exact Fin.elim0 p
  | succ n ih =>
    refine Fin.lastCases ?_ (fun j => ?_) p
    · simp only [budget]
      have h : ∀ i : Fin n, i.castSucc ≠ Fin.last n := by
        intro i hi; have := congrArg Fin.val hi; simp at this; omega
      simp only [h, ite_false, Int.add_zero, ite_true]
      have := Int.natAbs_add_le (f (Fin.last n)) x
      omega
    · simp only [budget]
      have he : ∀ i : Fin n, (i.castSucc = j.castSucc) ↔ i=j := by intro i; simp [Fin.ext_iff]
      simp only [he]
      have hn : Fin.last n ≠ j.castSucc := by intro hh; have := congrArg Fin.val hh; simp at this; omega
      simp only [hn, ite_false, Int.add_zero]
      have hb := ih (fun i => f i.castSucc) j
      omega

def net {n} (p : Fin n → Fin (n+1)) (f : Fin n → Int) (v : Fin (n+1)) : Int :=
  isum (fun i => (if p i=v then f i else 0) - (if i.succ=v then f i else 0))

-- Root first, every other vertex's parent has smaller index.
-- Signed edge flow is a transfer from child to parent, with a bound on every edge.
theorem tree_repair (n : Nat) (e : Fin (n+1) → Int)
    (p : Fin n → Fin (n+1)) (hp : ∀ i, (p i).val ≤ i.val)
    (hs : isum e = 0) :
    ∃ f : Fin n → Int, (∀ i, (f i).natAbs ≤ budget e) ∧
      ∀ v, e v + net p f v = 0 := by
  induction n with
  | zero =>
    refine ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, ?_⟩
    intro v
    have hv : v=Fin.last 0 := Fin.ext (by omega)
    subst v
    simpa [isum, net] using hs
  | succ n ih =>
    let last := Fin.last (n+1)
    let leaf := Fin.last n
    have hpLeaf : (p leaf).val < n+1 := by have h := hp leaf; have hl : leaf.val=n := rfl; omega
    let parent : Fin (n+1) := (p leaf).castLT hpLeaf
    let p' : Fin n → Fin (n+1) := fun i => (p i.castSucc).castLT (by have := hp i.castSucc; simp at this; omega)
    have hp' : ∀ i, (p' i).val ≤ i.val := by intro i; exact hp i.castSucc
    let el := e last
    let e' : Fin (n+1) → Int := fun v => e v.castSucc + if v=parent then el else 0
    have hs' : isum e' = 0 := by
      dsimp [e']; rw [isum_add, isum_single]
      exact hs
    obtain ⟨f', hf', hn'⟩ := ih e' p' hp' hs'
    let f : Fin (n+1) → Int := Fin.lastCases el f'
    have hb : budget e' ≤ budget e := by
      exact budget_update (fun v => e v.castSucc) parent el
    refine ⟨f, ?_, ?_⟩
    · intro i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · simp [f]; change el.natAbs ≤ budget (fun v => e v.castSucc) + el.natAbs; omega
      · simp only [f, Fin.lastCases_castSucc]; exact Nat.le_trans (hf' j) hb
    · intro v
      refine Fin.lastCases ?_ (fun u => ?_) v
      · have hz : ∀ i : Fin n,
            ((if p i.castSucc=last then f i.castSucc else 0) -
              (if i.castSucc.succ=last then f i.castSucc else 0)) = 0 := by
          intro i
          have ha : p i.castSucc ≠ last := by intro h; have h' := congrArg Fin.val h; have h'' := hp i.castSucc; simp [last] at h' h''; omega
          have hc : i.castSucc.succ ≠ last := by intro h; have h' := congrArg Fin.val h; simp [last] at h'; omega
          simp [ha,hc]
        have hpar : p leaf ≠ last := by intro h; have h' := congrArg Fin.val h; simp [last] at h'; omega
        have hl : leaf.succ=last := Fin.ext rfl
        change el + (isum (fun i : Fin n => (if p i.castSucc=last then f i.castSucc else 0) - (if i.castSucc.succ=last then f i.castSucc else 0)) + ((if p leaf=last then f leaf else 0) - (if leaf.succ=last then f leaf else 0))) = 0
        rw [show (fun i : Fin n => (if p i.castSucc=last then f i.castSucc else 0) - (if i.castSucc.succ=last then f i.castSucc else 0)) = (fun _ => 0) from funext hz, isum_zero]
        simp [hpar, hl, f, leaf]; omega
      · have hpp : ∀ i : Fin n, p i.castSucc = u.castSucc ↔ p' i = u := by intro i; simp [Fin.ext_iff,p']
        have hch : ∀ i : Fin n, i.castSucc.succ = u.castSucc ↔ i.succ=u := by intro i; simp [Fin.ext_iff]
        have hpc : p leaf = u.castSucc ↔ parent=u := by simp [Fin.ext_iff,parent]
        have hnc : leaf.succ ≠ u.castSucc := by intro h; have h' := congrArg Fin.val h; simp [leaf] at h'; omega
        have hsame : (fun i : Fin n => (if p i.castSucc=u.castSucc then f i.castSucc else 0) - (if i.castSucc.succ=u.castSucc then f i.castSucc else 0)) = (fun i => (if p' i=u then f' i else 0) - (if i.succ=u then f' i else 0)) := by
          funext i; simp [hpp,hch,f]
        change e u.castSucc + (isum (fun i : Fin n => (if p i.castSucc=u.castSucc then f i.castSucc else 0) - (if i.castSucc.succ=u.castSucc then f i.castSucc else 0)) + ((if p leaf=u.castSucc then f leaf else 0) - (if leaf.succ=u.castSucc then f leaf else 0))) = 0
        rw [hsame]
        simp only [hpc,hnc,ite_false,Int.sub_zero,f,leaf,Fin.lastCases_last]
        have h := hn' u
        dsimp [e', net] at h
        by_cases he : u=parent
        · subst u; simp at h ⊢; omega
        · have he' : parent≠u := Ne.symm he
          simp [he,he'] at h ⊢; omega

theorem bounded_tree_repair (n E : Nat) (e : Fin (n+1) → Int)
    (p : Fin n → Fin (n+1)) (hp : ∀ i, (p i).val ≤ i.val)
    (hs : isum e=0) (he : ∀ i, (e i).natAbs ≤ E) :
    ∃ f : Fin n → Int, (∀ i, (f i).natAbs ≤ (n+1)*E) ∧ ∀ v, e v+net p f v=0 := by
  obtain ⟨f, hf, hn⟩ := tree_repair n e p hp hs
  exact ⟨f, fun i => Nat.le_trans (hf i) (budget_le e E he), hn⟩

#print axioms bounded_tree_repair
end Repair17

namespace Repair17

theorem isum_sub {n} (f g : Fin n → Int) :
    isum (fun i => f i - g i) = isum f - isum g := by
  induction n with
  | zero => simp [isum]
  | succ n ih => simp only [isum]; rw [ih]; omega

theorem isum_prefix (n k : Nat) (a : Int) (hk : k≤n) :
    isum (fun i : Fin n => if i.val<k then a else 0) = (k:Int)*a := by
  induction n generalizing k with
  | zero =>
    have he : k=0 := by omega
    subst k
    simp [isum]
  | succ n ih =>
    simp only [isum, Fin.val_castSucc, Fin.val_last]
    by_cases h : k≤n
    · rw [ih k h]; simp [show ¬ n<k from by omega]
    · have he : k=n+1 := by omega
      subst k
      have hf : (fun i : Fin n => if i.val<n+1 then a else 0) = (fun i : Fin n => if i.val<n then a else 0) := by
        funext i; simp [show i.val<n+1 from by omega, i.isLt]
      rw [hf, ih n (Nat.le_refl n)]
      simp [Int.add_mul]

-- A gadget is a literal adjacent pair, with low and high colors.
def pairMoment {m} (x : Int) (a b v : Fin m) : Int :=
  (if a=v then x else 0) + (if b=v then x+1 else 0)
def pairCount {m} (a b v : Fin m) : Int :=
  (if a=v then 1 else 0) + (if b=v then 1 else 0)

theorem pair_swap_moment {m} (x : Int) (a b v : Fin m) :
    pairMoment x b a v - pairMoment x a b v =
      (if a=v then 1 else 0) - (if b=v then 1 else 0) := by
  by_cases ha : a=v <;> by_cases hb : b=v <;> simp [pairMoment,ha,hb] <;> omega

theorem pair_swap_count {m} (a b v : Fin m) :
    pairCount b a v = pairCount a b v := by
  simp [pairCount, Int.add_comm]

-- Two sets of K pairs, one per orientation, with arbitrary low positions.
-- Disjointness of positions is a combinatorial condition of the application;
-- the indexed gadget model retains the contribution of every reserved slot.
def initialMoment {m K} (x y : Fin K → Int) (a b v : Fin m) : Int :=
  isum (fun i => pairMoment (x i) a b v) + isum (fun i => pairMoment (y i) b a v)

def finalMoment {m K} (x y : Fin K → Int) (a b v : Fin m) (f : Int) : Int :=
  isum (fun i => if 0≤f ∧ i.val<f.natAbs then pairMoment (x i) b a v else pairMoment (x i) a b v) +
  isum (fun i => if f<0 ∧ i.val<f.natAbs then pairMoment (y i) a b v else pairMoment (y i) b a v)

theorem oriented_pair_repair {m K} (x y : Fin K → Int) (a b v : Fin m)
    (f : Int) (hf : f.natAbs≤K) :
    finalMoment x y a b v f - initialMoment x y a b v =
      (if a=v then f else 0) - (if b=v then f else 0) := by
  unfold finalMoment initialMoment
  have hrearr (A B C D : Int) : A+B-(C+D)=(A-C)+(B-D) := by omega
  rw [hrearr, ← isum_sub, ← isum_sub]
  by_cases h : 0≤f
  · have hn : ¬ f<0 := by omega
    have hx : (fun i : Fin K => (if 0≤f ∧ i.val<f.natAbs then pairMoment (x i) b a v else pairMoment (x i) a b v) - pairMoment (x i) a b v) =
        (fun i : Fin K => if i.val<f.natAbs then (if a=v then 1 else 0)-(if b=v then 1 else 0) else 0) := by
      funext i; by_cases hi : i.val<f.natAbs <;> simp [h,hi,pair_swap_moment]
    rw [hx, isum_prefix K f.natAbs _ hf]
    simp only [hn, false_and, ite_false, Int.sub_self, isum_zero, Int.add_zero]
    have he : (f.natAbs:Int)=f := by omega
    rw [he]
    by_cases ha : a=v <;> by_cases hb : b=v <;> simp [ha,hb]
  · have hn : f<0 := by omega
    have hy : (fun i : Fin K => (if f<0 ∧ i.val<f.natAbs then pairMoment (y i) a b v else pairMoment (y i) b a v) - pairMoment (y i) b a v) =
        (fun i : Fin K => if i.val<f.natAbs then (if b=v then 1 else 0)-(if a=v then 1 else 0) else 0) := by
      funext i; by_cases hi : i.val<f.natAbs <;> simp [hn,hi,pair_swap_moment]
    rw [hy, isum_prefix K f.natAbs _ hf]
    simp only [h, false_and, ite_false, Int.sub_self, isum_zero, Int.zero_add]
    have he : (f.natAbs:Int) = -f := by omega
    rw [he]
    by_cases ha : a=v <;> by_cases hb : b=v <;> simp [ha,hb]

-- The total gadget contribution after the prescribed independent swaps.
theorem literal_tree_gadget_repair (n E K : Nat) (e : Fin (n+1) → Int)
    (p : Fin n → Fin (n+1)) (hp : ∀ i, (p i).val≤i.val)
    (hs : isum e=0) (he : ∀ i, (e i).natAbs≤E) (hK : (n+1)*E≤K)
    (x y : Fin n → Fin K → Int) :
    ∃ f : Fin n → Int, (∀ i, (f i).natAbs≤K) ∧
      ∀ v, e v + isum (fun i => finalMoment (x i) (y i) (p i) i.succ v (f i))
        - isum (fun i => initialMoment (x i) (y i) (p i) i.succ v) = 0 := by
  obtain ⟨f,hf,hn⟩ := bounded_tree_repair n E e p hp hs he
  have hb : ∀ i, (f i).natAbs≤K := fun i => Nat.le_trans (hf i) hK
  refine ⟨f,hb,?_⟩
  intro v
  have h := hn v
  unfold net at h
  have hg : (fun i : Fin n => finalMoment (x i) (y i) (p i) i.succ v (f i) - initialMoment (x i) (y i) (p i) i.succ v) = (fun i => (if p i=v then f i else 0) - (if i.succ=v then f i else 0)) := by
    funext i; exact oriented_pair_repair (x i) (y i) (p i) i.succ v (f i) (hb i)
  rw [← hg, isum_sub] at h
  omega

#print axioms oriented_pair_repair
#print axioms literal_tree_gadget_repair
end Repair17
