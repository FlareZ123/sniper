import Std

namespace MSTDAsymptotic116

def H : List Int := [0,2,3,4,7,11,12,14]
def A : List Int := [2,4,5,6,9,13,14,16]
def B : List Int := [3,5,6,10,13,14,15,17]
def U : List Int := [1,5,15,16,19]
def sums (a : List Int) : List Int := (a.flatMap (fun x => a.map (x + ·))).eraseDups
def diffs (a : List Int) : List Int := (a.flatMap (fun x => a.map (x - ·))).eraseDups

theorem seed : (sums H).length = 26 ∧ (diffs H).length = 25 := by decide

theorem digitPacking : (H ++ H.map (· + 6) ++ U).eraseDups.length = 21 ∧ ∀ x : Fin 21, (x.val : Int) ∈ H ++ H.map (· + 6) ++ U := by decide

theorem fringeSeeds : (sums A).length = 26 ∧ (diffs A).length = 25 ∧ (sums B).length = 26 ∧ (diffs B).length = 25 := by decide

theorem leftSmall : ∀ s : Fin 36, s.val ≠ 5 → ∃ x y : Fin 40, (x.val : Int) ∉ A ∧ (y.val : Int) ∉ A ∧ x.val+y.val=s.val := by decide

theorem rightSmall : ∀ s : Fin 36, ∃ x y : Fin 40, (x.val : Int) ∉ B ∧ (y.val : Int) ∉ B ∧ x.val+y.val=s.val := by decide

theorem missingFive : ∀ x y : Fin 6, x.val+y.val=5 → (x.val : Int) ∈ A ∨ (y.val : Int) ∈ A := by decide

theorem missingSix : ∀ x y : Fin 7, x.val+y.val=6 → (x.val : Int) ∈ A ∨ (y.val : Int) ∈ B := by decide

def HasSum (C : Int → Prop) (s : Int) : Prop := ∃ x y, C x ∧ C y ∧ x+y=s

def HasDiff (C : Int → Prop) (s : Int) : Prop := ∃ x y, C x ∧ C y ∧ y-x=s

theorem interval_sum (C : Int → Prop) (l h l' h' s : Int)
    (hl : l ≤ h) (hl' : l' ≤ h')
    (H₁ : ∀ x, l ≤ x → x ≤ h → C x) (H₂ : ∀ x, l' ≤ x → x ≤ h' → C x)
    (hs : l+l' ≤ s) (hs' : s ≤ h+h') : HasSum C s := by
  let x := max l (s-h')
  refine ⟨x,s-x, H₁ x ?_ ?_, H₂ (s-x) ?_ ?_, by omega⟩ <;> dsimp [x] <;> omega

-- Adding a progression to an interval whose length is at least the step
-- yields the complete interval between the extreme sums.
theorem progression_sum (C : Int → Prop) (l h p d : Int) (q : Nat)
    (_hl : l ≤ h) (_hd : 1 ≤ d) (hlen : d ≤ h-l+1)
    (HI : ∀ x, l ≤ x → x ≤ h → C x)
    (HP : ∀ i : Nat, i ≤ q → C (p + (i : Int)*d))
    (s : Int) (hs : l+p ≤ s) (hs' : s ≤ h+p+(q : Int)*d) : HasSum C s := by
  induction q with
  | zero =>
    have hp : C p := by simpa using HP 0 (by omega)
    simp at hs'
    exact ⟨s-p,p,HI (s-p) (by omega) (by omega),hp,by omega⟩
  | succ q ih =>
    by_cases hsmall : s ≤ h+p+(q : Int)*d
    · exact ih (fun i hi => HP i (by omega)) hsmall
    · have hp : C (p + ((q+1 : Nat) : Int)*d) := HP (q+1) (by omega)
      have hsNew : l + p + ((q+1 : Nat) : Int)*d ≤ s := by
        simp [Int.natCast_succ, Int.add_mul] at *
        omega
      exact ⟨s-(p+((q+1 : Nat) : Int)*d),p+((q+1 : Nat) : Int)*d,
        HI _ (by omega) (by omega),hp,by omega⟩

-- Fully quantified sparse-basis lemma: arbitrary interior elements allowed.
-- N is the right endpoint, b=d+40, q is the number of progression steps,
-- and r is the terminal remainder in [0,d).
theorem sparse_complement (C : Int → Prop) (N b d r : Int) (q : Nat)
    (hd : 1 ≤ d) (hb : b = d+40) (hr : 0 ≤ r ∧ r < d)
    (hN : N = 2*b + (q : Int)*d + r)
    (_hNonneg : 0 ≤ (q : Int)*d)
    (hBound : ∀ x, C x → 0 ≤ x ∧ x ≤ N)
    (hL : ∀ x, 0 ≤ x → x < b → (C x ↔ x ∉ A))
    (hR : ∀ x, 0 ≤ x → x < b → (C (N-x) ↔ x ∉ B))
    (hP : ∀ i : Nat, i ≤ q → C (b+(i : Int)*d)) :
    (∀ s : Int, 0 ≤ s → s ≤ 2*N → (HasSum C s ↔ s ≠ 5)) ∧
    ¬ HasDiff C (N-6) := by
  have hLd : ∀ x, 17 ≤ x → x ≤ b-1 → C x := by
    intro x h1 h2
    apply (hL x (by omega) (by omega)).2
    simp [A]; omega
  have hRd : ∀ x, N-b+1 ≤ x → x ≤ N-18 → C x := by
    intro x h1 h2
    have hc := (hR (N-x) (by omega) (by omega)).2
    have hn : N-x ∉ B := by simp [B]; omega
    have := hc hn
    rwa [show N-(N-x)=x by omega] at this
  have hLs : ∀ s, 0 ≤ s → s ≤ 2*b-2 → s ≠ 5 → HasSum C s := by
    intro s h0 h1 h5
    by_cases hs : s < 36
    · let u : Fin 36 := ⟨s.toNat,by omega⟩
      have hu : u.val ≠ 5 := by dsimp [u]; omega
      obtain ⟨x,y,hx,hy,hxy⟩ := leftSmall u hu
      refine ⟨x.val,y.val,(hL _ (by omega) (by omega)).2 hx,
        (hL _ (by omega) (by omega)).2 hy,?_⟩
      dsimp [u] at hxy; omega
    · exact interval_sum C 17 (b-1) 17 (b-1) s (by omega) (by omega) hLd hLd (by omega) (by omega)
  have hRs : ∀ s, 2*N-2*b+2 ≤ s → s ≤ 2*N → HasSum C s := by
    intro s h0 h1
    by_cases hs : 2*N-s < 36
    · let u : Fin 36 := ⟨(2*N-s).toNat,by omega⟩
      obtain ⟨x,y,hx,hy,hxy⟩ := rightSmall u
      refine ⟨N-x.val,N-y.val,(hR _ (by omega) (by omega)).2 hx,
        (hR _ (by omega) (by omega)).2 hy,?_⟩
      dsimp [u] at hxy; omega
    · exact interval_sum C (N-b+1) (N-18) (N-b+1) (N-18) s (by omega) (by omega) hRd hRd (by omega) (by omega)
  have hLP : ∀ s, b+17 ≤ s → s ≤ N-r-1 → HasSum C s := by
    intro s h0 h1
    exact progression_sum C 17 (b-1) b d q (by omega) hd (by omega) hLd hP s (by omega) (by omega)
  have hLR : ∀ s, N-b+18 ≤ s → s ≤ N+b-19 → HasSum C s := by
    intro s h0 h1
    exact interval_sum C 17 (b-1) (N-b+1) (N-18) s (by omega) (by omega) hLd hRd (by omega) (by omega)
  have hRP : ∀ s, N+1 ≤ s → s ≤ 2*N-b-r-18 → HasSum C s := by
    intro s h0 h1
    exact progression_sum C (N-b+1) (N-18) b d q (by omega) hd (by omega) hRd hP s (by omega) (by omega)
  constructor
  · intro s hs hs'
    constructor
    · intro hsum hfive
      subst s
      obtain ⟨x,y,hx,hy,hxy⟩ := hsum
      have hx0 := hBound x hx
      have hy0 := hBound y hy
      let u : Fin 6 := ⟨x.toNat,by omega⟩
      let v : Fin 6 := ⟨y.toNat,by omega⟩
      have huv : u.val+v.val=5 := by dsimp [u,v]; omega
      have huu : (u.val : Int)=x := by dsimp [u]; omega
      have hvv : (v.val : Int)=y := by dsimp [v]; omega
      rcases missingFive u v huv with hm | hm
      · rw [huu] at hm
        exact (hL x (by omega) (by omega)).1 hx hm
      · rw [hvv] at hm
        exact (hL y (by omega) (by omega)).1 hy hm
    · intro hfive
      by_cases h1 : s ≤ 2*b-2
      · exact hLs s hs h1 hfive
      by_cases h2 : s ≤ N-r-1
      · exact hLP s (by omega) h2
      by_cases h3 : s ≤ N+b-19
      · exact hLR s (by omega) h3
      by_cases h4 : s ≤ 2*N-b-r-18
      · exact hRP s (by omega) h4
      exact hRs s (by omega) hs'
  · intro hdiff
    obtain ⟨x,y,hx,hy,hxy⟩ := hdiff
    have hx0 := hBound x hx
    have hy0 := hBound y hy
    let u : Fin 7 := ⟨x.toNat,by omega⟩
    let v : Fin 7 := ⟨(N-y).toNat,by omega⟩
    have huv : u.val+v.val=6 := by dsimp [u,v]; omega
    have huu : (u.val : Int)=x := by dsimp [u]; omega
    have hvv : (v.val : Int)=N-y := by dsimp [v]; omega
    rcases missingSix u v huv with hm | hm
    · rw [huu] at hm
      exact (hL x (by omega) (by omega)).1 hx hm
    · rw [hvv] at hm
      have hh := (hR (N-y) (by omega) (by omega)).1
      rw [show N-(N-y)=y by omega] at hh
      exact hh hy hm

#print axioms seed
#print axioms digitPacking
#print axioms fringeSeeds
#print axioms leftSmall
#print axioms rightSmall
#print axioms missingFive
#print axioms missingSix
#print axioms interval_sum
#print axioms progression_sum
#print axioms sparse_complement

end MSTDAsymptotic116
