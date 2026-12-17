import Std

namespace SignedCancel71

variable {α : Type}

-- Finite-state cancellation using only the two local involutions.
def iterate (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (iterate f n x)

theorem iterate_add (f : α → α) (a b : Nat) (x : α) :
    iterate f (a+b) x = iterate f b (iterate f a x) := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change f (iterate f (a+b) x) = f (iterate f b (iterate f a x))
    rw [ih]

theorem iterate_apply (f : α → α) (n : Nat) (x : α) :
    iterate f n (f x) = iterate f (n+1) x := by
  calc
    iterate f n (f x) = iterate f n (iterate f 1 x) := rfl
    _ = iterate f (1+n) x := (iterate_add f 1 n x).symm
    _ = iterate f (n+1) x := by rw [Nat.add_comm]

theorem iterate_injective {f : α → α} (hf : Function.Injective f) (n : Nat) :
    Function.Injective (iterate f n) := by
  induction n with
  | zero => exact fun _ _ h => h
  | succ n ih => exact fun _ _ h => ih (hf h)

def step (j k : α → α) (x : α) : α := j (k x)

theorem involution_injective {j : α → α} (hj : ∀ x, j (j x) = x) :
    Function.Injective j := by
  intro x y h
  have hh := congrArg j h
  simpa only [hj] using hh

theorem step_injective {j k : α → α} (hj : ∀ x, j (j x)=x)
    (hk : ∀ x, k (k x)=x) : Function.Injective (step j k) := by
  intro x y h
  exact involution_injective hk (involution_injective hj h)

theorem reverse_step {j k : α → α} (hj : ∀ x, j (j x)=x)
    (hk : ∀ x, k (k x)=x) (x : α) : step k j (step j k x) = x := by
  simp [step, hj, hk]

theorem reverse_iterate {j k : α → α} (hj : ∀ x, j (j x)=x)
    (hk : ∀ x, k (k x)=x) (n : Nat) (x : α) :
    iterate (step k j) n (iterate (step j k) n x) = x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← iterate_apply (step k j) n]
    change iterate (step k j) n (step k j (step j k (iterate (step j k) n x))) = x
    rw [reverse_step hj hk, ih]

-- Sign is true for positive, false for negative. J has only positive fixed points;
-- K may have negative exceptional fixed points. One active double-step stays
-- positive and cannot land at another J-fixed point.
theorem positive_step {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true)
    {x : α} (hx : sign x=true) (hne : k x≠x) :
    sign (step j k x)=true ∧ j (step j k x)≠step j k x := by
  have neg : sign (k x)=false := by simpa [hx] using flipk x hne
  have jmove : j (k x)≠k x := by
    intro h
    have := fixj (k x) h
    simp_all
  constructor
  · simpa [step, neg] using flipj (k x) jmove
  · intro h
    have h' : k x=j (k x) := by simpa [step, hj] using h
    exact jmove h'.symm

theorem prefix_positive {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true)
    {x : α} (hx : sign x=true) {n : Nat}
    (hpre : ∀ i, i<n → k (iterate (step j k) i x) ≠ iterate (step j k) i x) :
    sign (iterate (step j k) n x)=true := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    exact (positive_step hj flipj flipk fixj (ih (fun i hi => hpre i (by omega))) (hpre n (by omega))).1

theorem prefix_no_J_return {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true)
    {x : α} (hx : sign x=true) {n : Nat}
    (hpre : ∀ i, i<n → k (iterate (step j k) i x) ≠ iterate (step j k) i x)
    (hn : 0<n) : j (iterate (step j k) n x) ≠ iterate (step j k) n x := by
  cases n with
  | zero => omega
  | succ n =>
    have hp := prefix_positive hj flipj flipk fixj hx (n:=n) (fun i hi => hpre i (by omega))
    exact (positive_step hj flipj flipk fixj hp (hpre n (by omega))).2

theorem distinct_prefix {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true)
    {x : α} (hx : j x=x) {N : Nat}
    (hpre : ∀ i, i<N → k (iterate (step j k) i x) ≠ iterate (step j k) i x)
    {a b : Nat} (hab : a<b) (hb : b≤N) :
    iterate (step j k) a x ≠ iterate (step j k) b x := by
  intro heq
  have hd : (b-a)+a=b := by omega
  have heq' : iterate (step j k) a x = iterate (step j k) a (iterate (step j k) (b-a) x) := by
    rw [← iterate_add, hd]; exact heq
  have hc := iterate_injective (step_injective hj hk) a heq'
  have hn := prefix_no_J_return hj flipj flipk fixj (fixj x hx) (n:=b-a)
      (fun i hi => hpre i (by omega)) (by omega)
  exact hn (by rw [← hc]; exact hx)

-- Any finite enumeration of the state space suffices for the bound; the
-- algorithm need not enumerate it. This is purely a proof of termination.
theorem exists_hit {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true)
    (xs : List α) (hcover : ∀ x, x ∈ xs) {x : α} (hx : j x=x) :
    ∃ n, n ≤ xs.length ∧ k (iterate (step j k) n x) = iterate (step j k) n x := by
  classical
  by_cases hh : ∃ n, n ≤ xs.length ∧ k (iterate (step j k) n x) = iterate (step j k) n x
  · exact hh
  exfalso
  have hn : ∀ i, i≤xs.length → k (iterate (step j k) i x) ≠ iterate (step j k) i x :=
    fun i hi h => hh ⟨i,hi,h⟩
  let ys := (List.range (xs.length+1)).map fun i => iterate (step j k) i x
  have hd : ys.Nodup := by
    unfold ys List.Nodup
    rw [List.pairwise_map, List.pairwise_iff_getElem]
    intro i b hi hb hib
    simp only [List.getElem_range]
    have hb' : b < xs.length+1 := by simpa using hb
    exact distinct_prefix hj hk flipj flipk fixj hx (N:=xs.length) (fun z hz => hn z (by omega)) hib (by omega)
  have hs : ys ⊆ xs := fun _ _ => hcover _
  have hlen := List.Nodup.length_le_of_subset hd hs
  simp [ys] at hlen
  omega

-- A bounded local algorithm. Any bound at least the finite state count works.
def walk [DecidableEq α] (j k : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => if k x=x then x else walk j k n (step j k x)

theorem walk_of_first_hit [DecidableEq α] (j k : α → α) {x : α} {n fuel : Nat}
    (hf : n≤fuel)
    (hpre : ∀ i, i<n → k (iterate (step j k) i x) ≠ iterate (step j k) i x)
    (hend : k (iterate (step j k) n x)=iterate (step j k) n x) :
    walk j k fuel x = iterate (step j k) n x := by
  induction n generalizing x fuel with
  | zero =>
    change k x=x at hend
    cases fuel <;> simp [walk, iterate, hend]
  | succ n ih =>
    cases fuel with
    | zero => omega
    | succ fuel =>
      have hn : k x≠x := hpre 0 (by omega)
      simp only [walk, ite_eq_right hn]
      have hp' : ∀ i, i<n → k (iterate (step j k) i (step j k x)) ≠ iterate (step j k) i (step j k x) := by
        intro i hi
        rw [iterate_apply]
        exact hpre (i+1) (by omega)
      have he' : k (iterate (step j k) n (step j k x))=iterate (step j k) n (step j k x) := by
        rw [iterate_apply]; exact hend
      rw [ih (by omega) hp' he', iterate_apply]

-- Choose the first hitting time from any known hitting-time bound.
theorem exists_first {p : Nat → Prop} {N : Nat} (h : ∃ n, n≤N ∧ p n) :
    ∃ n, n≤N ∧ p n ∧ ∀ i, i<n → ¬p i := by
  classical
  induction N with
  | zero =>
    obtain ⟨n, hn, hp⟩ := h
    have : n=0 := by omega
    subst n
    exact ⟨0, by omega, hp, fun i hi => False.elim (by omega)⟩
  | succ N ih =>
    by_cases hsmall : ∃ n, n≤N ∧ p n
    · obtain ⟨n,hn,hp,hmin⟩ := ih hsmall
      exact ⟨n,by omega,hp,hmin⟩
    · obtain ⟨n,hn,hp⟩ := h
      have he : n=N+1 := by
        by_cases he : n=N+1
        · exact he
        · exact False.elim (hsmall ⟨n,by omega,hp⟩)
      subst n
      exact ⟨N+1,by omega,hp,fun i hi hpi => hsmall ⟨i,by omega,hpi⟩⟩

-- The reverse path reaches x in exactly n local double-steps, with no
-- earlier J-fixed point, even when K has negative exceptional fixed points.
theorem reverse_prefix {j k : α → α} (hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (x : α) (n i : Nat) (hi : i≤n) :
    iterate (step k j) i (iterate (step j k) n x) = iterate (step j k) (n-i) x := by
  induction i generalizing n with
  | zero => simp [iterate]
  | succ i ih =>
    cases n with
    | zero => omega
    | succ n =>
      rw [← iterate_apply (step k j) i]
      change iterate (step k j) i (step k j (step j k (iterate (step j k) n x))) = iterate (step j k) (n+1-(i+1)) x
      rw [reverse_step hj hk, ih n (by omega)]
      congr 1 <;> omega

-- Main theorem: executable forward and reverse walks on finite signed space.
-- All fixed points of J are positive; K is allowed negative exceptions.
theorem signed_cancel [DecidableEq α] {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true)
    (xs : List α) (hcover : ∀ x, x ∈ xs) {x : α} (hx : j x=x) :
    let y := walk j k xs.length x
    k y=y ∧ sign y=true ∧ walk k j xs.length y=x := by
  obtain ⟨n, hn, he, hp⟩ := exists_first (exists_hit hj hk flipj flipk fixj xs hcover hx)
  have hw := walk_of_first_hit j k hn hp he
  dsimp
  rw [hw]
  refine ⟨he, prefix_positive hj flipj flipk fixj (fixj x hx) hp, ?_⟩
  have hrpre : ∀ i, i<n → j (iterate (step k j) i (iterate (step j k) n x)) ≠ iterate (step k j) i (iterate (step j k) n x) := by
    intro i hi
    rw [reverse_prefix hj hk x n i (by omega)]
    exact prefix_no_J_return hj flipj flipk fixj (fixj x hx) (fun z hz => hp z (by omega)) (by omega)
  have hrend : j (iterate (step k j) n (iterate (step j k) n x))=iterate (step k j) n (iterate (step j k) n x) := by
    rw [reverse_iterate hj hk]; exact hx
  rw [walk_of_first_hit k j hn hrpre hrend, reverse_iterate hj hk]

-- When both involutions have positive fixed points, both local walks are
-- mutually inverse on the fixed-point types.
theorem signed_cancel_bijective [DecidableEq α] {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true) (fixk : ∀ x, k x=x → sign x=true)
    (xs : List α) (hcover : ∀ x, x ∈ xs) :
    (∀ x, j x=x → k (walk j k xs.length x)=walk j k xs.length x ∧ walk k j xs.length (walk j k xs.length x)=x) ∧
    (∀ y, k y=y → j (walk k j xs.length y)=walk k j xs.length y ∧ walk j k xs.length (walk k j xs.length y)=y) := by
  constructor
  · intro x hx
    obtain ⟨h,_,hi⟩ := signed_cancel hj hk flipj flipk fixj xs hcover hx
    exact ⟨h,hi⟩
  · intro y hy
    obtain ⟨h,_,hi⟩ := signed_cancel hk hj flipk flipj fixk xs hcover hy
    exact ⟨h,hi⟩

-- A negative K-fixed state e and its positive J-neighbor s can be removed
-- by replacing K on that two-point component by J. All other paths agree.
def heal [DecidableEq α] (j k : α → α) (e s x : α) : α :=
  if x=e ∨ x=s then j x else k x

theorem away_j {j : α → α} {e s x : α} (hj : ∀ x, j (j x)=x)
    (hje : j e=s) (hjs : j s=e) (hx : x≠e ∧ x≠s) : j x≠e ∧ j x≠s := by
  constructor
  · intro h
    have hh := congrArg j h
    rw [hj,hje] at hh
    exact hx.2 hh
  · intro h
    have hh := congrArg j h
    rw [hj,hjs] at hh
    exact hx.1 hh

theorem away_k {k : α → α} {e s x : α} (hk : ∀ x, k (k x)=x)
    (hke : k e=e) (hks : k s=s) (hx : x≠e ∧ x≠s) : k x≠e ∧ k x≠s := by
  constructor
  · intro h
    have hh := congrArg k h
    rw [hk,hke] at hh
    exact hx.1 hh
  · intro h
    have hh := congrArg k h
    rw [hk,hks] at hh
    exact hx.2 hh

theorem heal_away [DecidableEq α] (j k : α → α) {e s x : α} (hx : x≠e ∧ x≠s) :
    heal j k e s x=k x := by simp [heal,hx.1,hx.2]

theorem heal_involution [DecidableEq α] {j k : α → α} {e s : α}
    (_hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (hje : j e=s) (hjs : j s=e) (hke : k e=e) (hks : k s=s) :
    ∀ x, heal j k e s (heal j k e s x)=x := by
  intro x
  by_cases he : x=e
  · subst x; simp [heal,hje,hjs]
  by_cases hs : x=s
  · subst x; simp [heal,hje,hjs]
  rw [heal_away j k ⟨he,hs⟩,heal_away j k (away_k hk hke hks ⟨he,hs⟩),hk]

theorem heal_flips [DecidableEq α] {j k : α → α} {sign : α → Bool} {e s : α}
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x)) :
    ∀ x, heal j k e s x≠x → sign (heal j k e s x)= !(sign x) := by
  intro x hx
  by_cases h : x=e ∨ x=s
  · simp [heal,h] at hx ⊢; exact flipj x hx
  · simp [heal,h] at hx ⊢; exact flipk x hx

theorem heal_fixed [DecidableEq α] {j k : α → α} {e s : α}
    (hje : j e=s) (hjs : j s=e) (hnes : e≠s) (x : α) :
    heal j k e s x=x ↔ k x=x ∧ x≠e ∧ x≠s := by
  by_cases he : x=e
  · subst x; simp [heal,hje,hnes.symm]
  by_cases hs : x=s
  · subst x; simp [heal,hjs,hnes]
  simp [heal,he,hs]

theorem walk_heal_agrees [DecidableEq α] {j k : α → α} {e s : α}
    (hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (hje : j e=s) (hjs : j s=e) (hke : k e=e) (hks : k s=s)
    (fuel : Nat) (x : α) (hx : x≠e ∧ x≠s) :
    walk j (heal j k e s) fuel x=walk j k fuel x ∧
    walk (heal j k e s) j fuel x=walk k j fuel x ∧
    (walk j k fuel x≠e ∧ walk j k fuel x≠s) ∧
    (walk k j fuel x≠e ∧ walk k j fuel x≠s) := by
  induction fuel generalizing x with
  | zero => exact ⟨rfl,rfl,hx,hx⟩
  | succ n ih =>
    have hkx := away_k hk hke hks hx
    have hjx := away_j hj hje hjs hx
    have h1 := ih (j (k x)) (away_j (j:=j) hj hje hjs hkx)
    have h2 := ih (k (j x)) (away_k (k:=k) hk hke hks hjx)
    have heq := heal_away j k hx
    have heq' := heal_away j k hjx
    have hf : walk j (heal j k e s) (n+1) x=walk j k (n+1) x ∧
        (walk j k (n+1) x≠e ∧ walk j k (n+1) x≠s) := by
      by_cases hfixk : k x=x
      · simp [walk,heq,hfixk,hx.1,hx.2]
      · simpa [walk,step,heq,hfixk] using And.intro h1.1 h1.2.2.1
    have hr : walk (heal j k e s) j (n+1) x=walk k j (n+1) x ∧
        (walk k j (n+1) x≠e ∧ walk k j (n+1) x≠s) := by
      by_cases hfixj : j x=x
      · simp [walk,hfixj,hx.1,hx.2]
      · simpa [walk,step,heq',hfixj] using And.intro h2.2.1 h2.2.2.2
    exact ⟨hf.1,hr.1,hf.2,hr.2⟩

-- Exactly one negative exceptional fixed point can be removed together with
-- its paired positive fixed point; the original local walks already implement
-- the bijection on the complement, without evaluating the modified map.
theorem signed_cancel_one_exception [DecidableEq α] {j k : α → α} {sign : α → Bool}
    (hj : ∀ x, j (j x)=x) (hk : ∀ x, k (k x)=x)
    (flipj : ∀ x, j x ≠ x → sign (j x) = !(sign x))
    (flipk : ∀ x, k x ≠ x → sign (k x) = !(sign x))
    (fixj : ∀ x, j x=x → sign x=true)
    {e s : α} (hje : j e=s) (hjs : j s=e) (hke : k e=e) (hks : k s=s)
    (hnes : e≠s) (hexc : ∀ x, k x=x → x≠e → sign x=true)
    (xs : List α) (hcover : ∀ x, x ∈ xs) :
    (∀ x, j x=x → let y := walk j k xs.length x; k y=y ∧ y≠e ∧ y≠s ∧ walk k j xs.length y=x) ∧
    (∀ y, k y=y → y≠e → y≠s → let x := walk k j xs.length y; j x=x ∧ walk j k xs.length x=y) := by
  have hki := heal_involution hj hk hje hjs hke hks
  have hfl := heal_flips (e:=e) (s:=s) flipj flipk
  have hfp : ∀ x, heal j k e s x=x → sign x=true := by
    intro x h
    have hh := (heal_fixed hje hjs hnes x).mp h
    exact hexc x hh.1 hh.2.1
  have hb := signed_cancel_bijective hj hki flipj hfl fixj hfp xs hcover
  constructor
  · intro x hx
    have hax : x≠e ∧ x≠s := by
      constructor
      · intro hh; subst x; exact hnes (hje.symm.trans hx).symm
      · intro hh; subst x; exact hnes (hjs.symm.trans hx)
    obtain ⟨hfix,hinv⟩ := hb.1 x hx
    have hag := walk_heal_agrees hj hk hje hjs hke hks xs.length x hax
    rw [hag.1] at hfix hinv
    have hh := (heal_fixed hje hjs hnes _).mp hfix
    have hagr := walk_heal_agrees hj hk hje hjs hke hks xs.length _ hh.2
    rw [hagr.2.1] at hinv
    exact ⟨hh.1,hh.2.1,hh.2.2,hinv⟩
  · intro y hy hye hys
    have hhy := (heal_fixed hje hjs hnes y).mpr ⟨hy,hye,hys⟩
    obtain ⟨hfix,hinv⟩ := hb.2 y hhy
    have hag := walk_heal_agrees hj hk hje hjs hke hks xs.length y ⟨hye,hys⟩
    rw [hag.2.1] at hfix hinv
    have hagr := walk_heal_agrees hj hk hje hjs hke hks xs.length _ hag.2.2.2
    rw [hagr.1] at hinv
    exact ⟨hfix,hinv⟩

#print axioms positive_step
#print axioms distinct_prefix
#print axioms exists_hit
#print axioms walk_of_first_hit
#print axioms reverse_prefix
#print axioms signed_cancel
#print axioms signed_cancel_bijective
#print axioms signed_cancel_one_exception
end SignedCancel71
