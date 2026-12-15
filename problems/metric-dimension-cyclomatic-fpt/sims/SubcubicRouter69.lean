import MetricGate69

namespace SubcubicRouter69

-- All local heights and offsets below may be doubled geometric coordinates.
-- Thus an edge query at a midpoint has odd height, and branch vertices have even height.

def signA (a w h : Int) : Int := max h (a-w)
def signB (a w h : Int) : Int := max a (h-w)

theorem sign_same_height (a w h : Int) (hw : 0<w) (hh : a<h) :
    signB a w h < signA a w h := by
  simp [signA,signB,Int.max_def]
  split <;> split <;> omega

theorem sign_zero (a h : Int) (hh : a<h) :
    signA a 0 h = signB a 0 h := by
  simp [signA,signB,Int.max_def]
  split <;> split <;> omega

theorem sign_negative (a u H : Int) (hu : 0<u) (hH : a<H) :
    signB a (-u) H = signA a (-u) (H+u) := by
  simp [signA,signB,Int.max_def]
  split <;> split <;> omega

-- The long B-hair, for a valid positive offset, has no higher ordinary root.
theorem sign_long_valid (a w H h : Int) (hw : 0<w) (hH : a<H-w) (hh : H<h) :
    signB a w H ≠ signA a w h ∧ signB a w H ≠ signB a w h := by
  simp [signA,signB,Int.max_def]
  split <;> split <;> split <;> omega

-- The added A-hairs have length one, i.e. at most two doubled units.
-- Valid original integer codes are at least 2, i.e. w>=4 in doubled units.
theorem sign_short_valid (a w h e : Int) (hw : 4≤w) (hh : a<h)
    (he : 0<e) (he2 : e≤2) :
    signA a w h ≠ signA a w (h+e) ∧ signA a w h ≠ signB a w (h+e) := by
  simp [signA,signB,Int.max_def]
  split <;> split <;> split <;> omega

theorem sign_short_injective (a w h h' : Int) (hw : 0<w)
    (hh : a<h) (_hh' : a<h') (eq : signA a w h = signA a w h') : h=h' := by
  simp [signA,Int.max_def] at eq
  split at eq <;> split at eq <;> omega

theorem sign_long_short_disjoint (a w H h : Int) (hw : 0<w) (hH : a<H-w)
    (hh : H<h) : signB a w H ≠ signA a w h := by
  exact (sign_long_valid a w H h hw hH hh).1

inductive Site where
  | ps | pi | pj | qs | qi | qj
  deriving DecidableEq, Repr

def siteValid (a T U h : Int) : Site → Prop
  | .ps => a<h ∧ h≤T
  | .pi | .pj => T<h
  | .qs => a<h ∧ h≤U
  | .qi | .qj => U<h

def pairProfile (a T U wi wj h : Int) : Site → Int × Int
  | .ps => (h,h)
  | .pi => (h,T)
  | .pj => (T,h)
  | .qs => (max a (h-wi),max a (h-wj))
  | .qi => (max a (h-wi),max a (U-wj))
  | .qj => (max a (U-wi),max a (h-wj))

theorem pair_same_height (a T U wi wj h : Int)
    (hT : a<T) (hi : 0<wi) (hj : 0<wj)
    (hUi : T<U-wi) (hUj : T<U-wj) (s t : Site)
    (hs : siteValid a T U h s) (ht : siteValid a T U h t)
    (eq : pairProfile a T U wi wj h s = pairProfile a T U wi wj h t) : s=t := by
  cases s <;> cases t <;> simp [siteValid,pairProfile,Prod.mk.injEq,Int.max_def] at hs ht eq ⊢ <;>
    (try split at eq) <;> (try split at eq) <;> (try split at eq) <;> (try split at eq) <;> omega

-- This is the exhaustive normalized-profile classification for a long P_i hair.
-- It considers every core site, including both Q arms and unequal heights.
theorem pair_long_profile (a T U wi wj d h : Int)
    (hT : a<T) (_hi : 0<wi) (_hj : 0<wj) (hd : 0<d)
    (_hUi : T<U-wi) (hUj : T<U-wj) (s : Site)
    (hs : siteValid a T U h s) :
    (pairProfile a T U wi wj (T+d) .pi = pairProfile a T U wi wj h s) ↔
    (s=.pi ∧ h=T+d) ∨ (s=.qs ∧ h=T+wj ∧ d=wj-wi) := by
  cases s <;> simp [siteValid,pairProfile,Prod.mk.injEq,Int.max_def] at hs ⊢ <;>
    (try split) <;> (try split) <;> omega

-- Q-short hairs are placed only strictly beyond both plateaux and strictly before U.
-- Hence neither a vertex one step up nor an edge midpoint half a step up can be
-- a spurious shadow. This quantifies over all six possible core sites.
theorem q_short_no_shadow (a T U wi wj h e : Int)
    (hi : 0<wi) (hj : 0<wj) (hhi : a<h-wi) (hhj : a<h-wj)
    (he : 0<e) (hU : h+e<U) (s : Site)
    (hs : siteValid a T U (h+e) s) :
    pairProfile a T U wi wj h .qs ≠ pairProfile a T U wi wj (h+e) s := by
  cases s <;> simp [siteValid,pairProfile,Prod.mk.injEq,Int.max_def] at hs ⊢ <;>
    split <;> split <;> omega

theorem q_short_injective (a T U wi wj h h' : Int)
    (hhi : a<h-wi) (hhi' : a<h'-wi)
    (eq : pairProfile a T U wi wj h .qs = pairProfile a T U wi wj h' .qs) : h=h' := by
  have h1 := congrArg Prod.fst eq
  simp [pairProfile,Int.max_def] at h1
  split at h1 <;> split at h1 <;> omega

-- The same integer profile match gives both a literal vertex collision and a
-- literal edge-midpoint collision by adding a short Q (or A) hair.
def vertexDepth (L e : Int) : Prop := 0≤e ∧ e≤2*L ∧ e%2=0
def edgeDepth (L e : Int) : Prop := 1≤e ∧ e≤2*L-1 ∧ e%2=1

theorem simultaneous_exposure (W h w : Int) (hw : 2≤w) (hW : w≤2*W-2)
    (even : w%2=0) :
    vertexDepth W w ∧ vertexDepth 1 0 ∧ h+w=(h+w)+0 ∧
      edgeDepth W (w+1) ∧ edgeDepth 1 1 ∧ h+(w+1)=(h+w)+1 := by
  simp [vertexDepth,edgeDepth]
  omega

-- Constants for the subcubic router. h and z here are ordinary (possibly
-- doubled) heights; scaling all inequalities by two preserves the bounds.
def cut (W R J : Int) := 3*W+8+R+J+2

theorem router_constants (W R J : Int) (hW : 2≤W) (hR : 0≤R) (hJ : 1≤J) :
    let H:=3*W+8; let K:=cut W R J; let M:=10*K; let A:=M-K
    2*W+2≤H ∧ 2*W+4<H ∧ H+R≤K ∧ 0<A ∧ K<M ∧ 2*R<2*M ∧
    2*W+2 < 2*(M-K)+2*J := by
  simp [cut]
  omega

theorem low_router_exact_bound (W R J h delta : Int)
    (hW : 2≤W) (hR : 0≤R) (hJ : 1≤J) (hh : h≤3*W+8) (hd : delta≤2*R) :
    h+delta < 2*(10*cut W R J)-h := by
  simp [cut]
  omega

theorem low_base_guard (W R J h delta : Int)
    (_hW : 2≤W) (_hR : 0≤R) (hJ : 1≤J) (hh : h≤3*W+8) (hd : delta≤2*R) :
    let K:=cut W R J; let M:=10*K; let A:=M-K
    h+delta+A ≤ M-h+K := by
  simp [cut]
  omega

theorem nonrelevant_exit (W R J h delta L : Int)
    (hW : 2≤W) (hR : 0≤R) (hJ : 1≤J) (hh : h≤cut W R J)
    (hd : delta≤2*R) (hL : L≤2*W+2) :
    let K:=cut W R J; let M:=10*K
    h+delta+M+J+L < 3*M-h-2*K+J := by
  simp [cut] at hh ⊢
  omega

theorem high_private_guard (K h : Int) (hh : K<h) :
    let M:=10*K; let A:=M-K
    M-h+K < h+A ∧ M+K-2*h < A := by
  omega

theorem terminal_guard (W R J z u : Int)
    (hW : 2≤W) (hR : 0≤R) (hJ : 1≤J) (hz : z≤2*W+2) (hu : 0≤u) :
    let K:=cut W R J; let M:=10*K; let A:=M-K
    z+J+K < M+J+u+A ∧ z+J+K < 2*(M-K)+J+u+K := by
  simp [cut]
  omega

theorem cycle_rank_account (k m : Int) :
    let q:=6*k+4*m; let t:=2*(k+1)
    (q-t)+t+q=12*k+8*m := by omega

#print axioms sign_same_height
#print axioms sign_zero
#print axioms sign_negative
#print axioms sign_long_valid
#print axioms sign_short_valid
#print axioms sign_short_injective
#print axioms sign_long_short_disjoint
#print axioms pair_same_height
#print axioms pair_long_profile
#print axioms q_short_no_shadow
#print axioms q_short_injective
#print axioms simultaneous_exposure
#print axioms router_constants
#print axioms low_router_exact_bound
#print axioms low_base_guard
#print axioms nonrelevant_exit
#print axioms high_private_guard
#print axioms terminal_guard
#print axioms cycle_rank_account

end SubcubicRouter69
