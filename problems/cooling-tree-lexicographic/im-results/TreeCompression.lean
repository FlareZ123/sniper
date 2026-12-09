import Std

namespace CoolingCompression

theorem crossing (f : Nat → Nat) (n k : Nat)
    (h0 : f 0 ≤ k) (hn : k+1 ≤ f n)
    (step : ∀ i, i < n → f (i+1) ≤ f i+1) :
    ∃ i, i < n ∧ f i = k ∧ f (i+1) = k+1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : f n ≤ k
    · have hstep := step n (by omega)
      exact ⟨n, by omega, by omega, by omega⟩
    · exact ih (by omega) (fun i hi => step i (by omega)) |>.imp fun i hi =>
        ⟨by omega, hi.2⟩

theorem dsd_trichotomy {V : Type} (d : V → V → Nat) (F : V → Nat)
    (p : Nat → V) (ell s : Nat) (B C : V)
    (eqzero : ∀ u v, d u v = 0 → u = v)
    (noTriangle : ∀ u v w, d u v = 1 → d v w = 1 → d u w ≠ 1)
    (endC : p ell = C)
    (geod : ∀ i j, i ≤ j → j ≤ ell → d (p i) (p j) = j-i)
    (hstart : F (p 0) = s) (hB : s+3 ≤ F B)
    (hC : s+5 ≤ F C) (hBC : 3 ≤ d B C)
    (step : ∀ i, i < ell → F (p (i+1)) ≤ F (p i)+1 ∧ F (p i) ≤ F (p (i+1))+1) :
    (∃ x, F x = s+2 ∧ 2 ≤ d B x) ∨
    (∃ y, F y = s+3 ∧ 2 ≤ d B y) ∨
    (∃ x z, F x = s+2 ∧ s+3 ≤ F z ∧ d B x = 1 ∧ d B z = 1 ∧
      d x z = 2 ∧ 2 ≤ d z C) := by
  classical
  obtain ⟨j, hj, hx, hy⟩ := crossing (fun i => F (p i)) ell (s+2)
    (by omega) (by rw [endC]; omega) (fun i hi => (step i hi).1)
  change F (p j) = s+2 at hx
  change F (p (j+1)) = s+3 at hy
  by_cases hfar : 2 ≤ d B (p j)
  · exact Or.inl ⟨p j,hx,hfar⟩
  have hnonzero : d B (p j) ≠ 0 := by
    intro h
    have he := eqzero B (p j) h
    rw [← he] at hx
    omega
  have hBx : d B (p j) = 1 := by omega
  by_cases hmid : p (j+1) = B
  · have hlen : 3 ≤ ell-(j+1) := by
      have hd := geod (j+1) ell (by omega) (by omega)
      rw [hmid,endC] at hd
      omega
    by_cases hex : ∃ k, j+3 ≤ k ∧ k ≤ ell ∧ F (p k) = s+3
    · obtain ⟨k,hk,hkell,hFk⟩ := hex
      have hd := geod (j+1) k (by omega) hkell
      rw [hmid] at hd
      exact Or.inr (Or.inl ⟨p k,hFk,by omega⟩)
    · have hFz : s+3 ≤ F (p (j+2)) := by
        by_cases hlow : s+3 ≤ F (p (j+2))
        · exact hlow
        · exfalso
          let g := fun i => F (p (j+2+i))
          have hg0 : g 0 ≤ s+2 := by dsimp [g]; omega
          have hgN : s+3 ≤ g (ell-(j+2)) := by
            dsimp [g]
            have he : j+2+(ell-(j+2))=ell := by omega
            rw [he,endC]
            omega
          have hgstep : ∀ i, i < ell-(j+2) → g (i+1) ≤ g i+1 := by
            intro i hi
            dsimp [g]
            have he : j+2+(i+1)=j+2+i+1 := by omega
            rw [he]
            exact (step (j+2+i) (by omega)).1
          obtain ⟨k,hk,_,hFk⟩ := crossing g (ell-(j+2)) (s+2) hg0 hgN hgstep
          apply hex
          refine ⟨j+2+(k+1),by omega,by omega,?_⟩
          exact hFk
      have hBz := geod (j+1) (j+2) (by omega) (by omega)
      rw [hmid] at hBz
      have hxz := geod j (j+2) (by omega) (by omega)
      have hzC := geod (j+2) ell (by omega) (by omega)
      rw [endC] at hzC
      exact Or.inr (Or.inr ⟨p j,p (j+2),hx,hFz,hBx,by omega,by omega,by omega⟩)
  · have hxy := geod j (j+1) (by omega) (by omega)
    have hxy1 : d (p j) (p (j+1)) = 1 := by omega
    have hnot1 := noTriangle B (p j) (p (j+1)) hBx hxy1
    have hnot0 : d B (p (j+1)) ≠ 0 := by
      intro h
      exact hmid (eqzero B (p (j+1)) h).symm
    exact Or.inr (Or.inl ⟨p (j+1),hy,by omega⟩)

theorem original_to_inserted (s r a eps gap dist : Int)
    (href : s ≤ r) (_he : eps=0 ∨ eps=1)
    (hgap : gap ≤ (a-eps)-r-(1-eps)) (hd : a-s ≤ dist) :
    gap+1 ≤ dist := by omega
theorem inserted_to_original (a eps r f gap dist : Int)
    (href : r ≤ f) (_he : eps=0 ∨ eps=1)
    (hgap : gap ≤ r-(a-eps)-eps) (hd : f-a+1 ≤ dist) :
    gap+1 ≤ dist := by omega
theorem inserted_to_inserted (a b eps eta gap dist : Int)
    (_he : eps=0 ∨ eps=1) (_hh : eta=0 ∨ eta=1)
    (hgap : gap ≤ (b-eta)-(a-eps)-eps-(1-eta))
    (hd : b-a ≤ dist) : gap+1 ≤ dist := by omega
theorem tail_double_margin (a s eps gap dist : Int)
    (_he : eps=0 ∨ eps=1) (hgap : gap ≤ s-(a-eps)-eps)
    (hd : s-a+2 ≤ dist) : gap+2 ≤ dist := by omega
theorem tail_ds_margin (a s eps gap dist : Int)
    (_he : eps=0 ∨ eps=1) (hgap : gap ≤ s-(a-eps)-eps-1)
    (hd : s-a+1 ≤ dist) : gap+2 ≤ dist := by omega

inductive FullGroup where
  | single | dd | dss | dsd
  deriving DecidableEq
def FullGroup.events : FullGroup → Nat
  | .single => 1 | .dd => 4 | .dss => 4 | .dsd => 5
def FullGroup.kept : FullGroup → Nat
  | .single => 1 | .dd => 3 | .dss => 3 | .dsd => 4
theorem group_ratio (g : FullGroup) : 3*g.events ≤ 4*g.kept := by
  cases g <;> decide
def ev : List FullGroup → Nat
  | [] => 0 | g::gs => g.events+ev gs
def kp : List FullGroup → Nat
  | [] => 0 | g::gs => g.kept+kp gs
theorem prefix_ratio (gs : List FullGroup) : 3*ev gs ≤ 4*kp gs := by
  induction gs with
  | nil => simp [ev,kp]
  | cons g gs ih =>
    have h := group_ratio g
    simp only [ev,kp]
    omega
inductive Tail where
  | none | d | ds
  deriving DecidableEq
def Tail.events : Tail → Nat | .none => 0 | .d => 2 | .ds => 3
def Tail.kept : Tail → Nat | .none => 0 | .d => 1 | .ds => 2
def Tail.bonus : Tail → Nat | .none => 0 | .d => 1 | .ds => 1
theorem tail_ratio (t : Tail) : 3*t.events ≤ 4*(t.kept+t.bonus) := by
  cases t <;> decide
theorem final_bound (gs : List FullGroup) (t : Tail) (n C : Nat)
    (hbase : kp gs+t.kept+t.bonus ≤ n)
    (hprod : C ≤ ev gs+t.events+1) : C ≤ 4*n/3+1 := by
  have hp := prefix_ratio gs
  have ht := tail_ratio t
  omega
#print axioms dsd_trichotomy
#print axioms final_bound
end CoolingCompression
