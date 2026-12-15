import Std

namespace BaselinePreserving52

/-- Remove at most budget mandatory coins of values 1 or 2. -/
theorem trim_fixed (budget f1 f2 goal : Nat)
    (h : 2*f1+f2 <= goal+budget) :
    ∃ a b : Nat, a <= f1 ∧ b <= f2 ∧ 2*a+b <= goal ∧
      (f1-a)+(f2-b) <= budget := by
  induction budget generalizing f1 f2 with
  | zero =>
    exact ⟨f1, f2, by omega, by omega, by omega, by omega⟩
  | succ budget ih =>
    by_cases hfit : 2*f1+f2 <= goal
    · exact ⟨f1, f2, by omega, by omega, hfit, by omega⟩
    · by_cases hf2 : 0 < f2
      · have ht : 2*f1+(f2-1) <= goal+budget := by omega
        obtain ⟨a,b,ha,hb,hg,hs⟩ := ih f1 (f2-1) ht
        exact ⟨a,b,ha,by omega,hg,by omega⟩
      · have hf1 : 0 < f1 := by omega
        have ht : 2*(f1-1)+f2 <= goal+budget := by omega
        obtain ⟨a,b,ha,hb,hg,hs⟩ := ih (f1-1) f2 ht
        exact ⟨a,b,by omega,hb,hg,by omega⟩

/-- Unit bundles plus double coins pay every affordable integer, unless
    only double coins are available and the target is odd. -/
theorem pay_units_doubles (n m w : Nat)
    (hmass : w <= 2*n+m)
    (hpar : 0 < m ∨ n = 0 ∨ w % 2 = 0) :
    ∃ x y : Nat, x <= n ∧ y <= m ∧ 2*x+y = w := by
  let x := min n (w/2)
  let y := w-2*x
  have hx : x <= n := Nat.min_le_left ..
  have hx' : x <= w/2 := Nat.min_le_right ..
  have heq : 2*x+y = w := by omega
  have hy : y <= m := by
    by_cases h : n <= w/2
    · have hxn : x = n := Nat.min_eq_left h
      omega
    · have hxn : x = w/2 := Nat.min_eq_right (by omega)
      rcases hpar with hp | hp | hp <;> omega
  exact ⟨x,y,hx,hy,heq⟩

/-- Exact payment outside the pure axis. q counts complete unit bundles
    of smaller dyadic coins; f1,f2 count mandatory rank-one/two leaves.
    At most one mandatory unit coin need be released. -/
theorem pay_with_fixed (n1 n2 q f1 f2 w : Nat)
    (hf1 : f1 <= n1) (hf2 : f2 <= n2)
    (hfixed : 2*f1+f2 <= w)
    (hmass : w <= 2*n1+n2+q)
    (hunit : n1 > 0 → n2 > 0) :
    ∃ x1 x2 y : Nat, x1 <= n1 ∧ x2 <= n2 ∧ y <= q ∧
       2*x1+x2+y = w ∧ f1 <= x1 ∧ f2-x2 <= 1 := by
  let r := w-(2*f1+f2)
  let a := n1-f1
  let b := n2-f2+q
  have hr : r <= 2*a+b := by omega
  by_cases hp : 0 < b ∨ a=0 ∨ r%2=0
  · obtain ⟨x,z,hx,hz,he⟩ := pay_units_doubles a b r hr hp
    let v := min (n2-f2) z
    let y := z-v
    have hv : v <= n2-f2 := Nat.min_le_left ..
    have hv' : v <= z := Nat.min_le_right ..
    have hy : y <= q := by
      by_cases hh : n2-f2 <= z
      · have hvv : v=n2-f2 := Nat.min_eq_left hh
        omega
      · have hvv : v=z := Nat.min_eq_right (by omega)
        omega
    exact ⟨f1+x,f2+v,y,by omega,by omega,hy,by omega,by omega,by omega⟩
  · have hb : b=0 := by omega
    have ha : a>0 := by omega
    have hn1 : n1>0 := by omega
    have hn2 : n2>0 := hunit hn1
    have hq : q=0 := by omega
    have heq : f2=n2 := by omega
    have hf2pos : f2>0 := by omega
    -- Release one fixed rank-two coin. The remaining unpaid target is r+1.
    have hr' : r+1 <= 2*a+1 := by omega
    obtain ⟨x,z,hx,hz,he⟩ := pay_units_doubles a 1 (r+1) hr' (Or.inl (by omega))
    exact ⟨f1+x,f2-1+z,0,by omega,by omega,by omega,by omega,by omega,by omega⟩

/-- Main arithmetic theorem for a nonexceptional expanded forest.
    axis is zero or one; if present, there are at least two rank-one nodes
    and a rank-two node. q is the number of smaller-coin unit bundles.
    Preserve all but five available mandatory rank-one/two leaves. -/
theorem baseline_payment (axis n1 n2 q f1 f2 w : Nat)
    (haxis : axis <= 1)
    (haxis_stock : axis=1 → 2 <= n1)
    (hunit : 0 < n1 → 0 < n2)
    (hf1 : f1 <= n1) (hf2 : f2 <= n2)
    (hfixed : 2*f1+f2 <= w)
    (hmass : w <= 4*axis+2*n1+n2+q) :
    ∃ z x1 x2 y : Nat,
      z <= axis ∧ x1 <= n1 ∧ x2 <= n2 ∧ y <= q ∧
      4*z+2*x1+x2+y = w ∧ (f1-x1)+(f2-x2) <= 5 ∧
      (z < axis → x1 < n1) := by
  by_cases hz : axis=1 ∧ 4 <= w
  · have hr : 2*f1+f2 <= (w-4)+4 := by omega
    obtain ⟨a,b,ha,hb,hf,hs⟩ := trim_fixed 4 f1 f2 (w-4) hr
    obtain ⟨x1,x2,y,hx1,hx2,hy,he,hkeep1,hkeep2⟩ :=
      pay_with_fixed n1 n2 q a b (w-4) (by omega) (by omega) hf (by omega) hunit
    exact ⟨1,x1,x2,y,by omega,hx1,hx2,hy,by omega,by omega,by omega⟩
  · have hmass' : w <= 2*n1+n2+q := by
      by_cases h : axis=1
      · have hh := haxis_stock h
        omega
      · omega
    obtain ⟨x1,x2,y,hx1,hx2,hy,he,hkeep1,hkeep2⟩ :=
      pay_with_fixed n1 n2 q f1 f2 w hf1 hf2 hfixed hmass' hunit
    refine ⟨0,x1,x2,y,by omega,hx1,hx2,hy,by omega,by omega,?_⟩
    intro h
    have ha : axis=1 := by omega
    have hh := haxis_stock ha
    omega

/-- Scaled dyadic mass: the head counts weight 1, then 2, 4, ... . -/
def mass : List Nat → Nat
  | [] => 0
  | c::cs => c+2*mass cs

inductive StockLE : List Nat → List Nat → Prop
  | nil : StockLE [] []
  | cons : x <= y → StockLE xs ys → StockLE (x::xs) (y::ys)

/-- Exact bundle extraction for a finite arbitrary multiset of dyadic coins.
    counts.length = D+1 means denominations 1 through 2^D. Any target
    which is an affordable multiple of 2^D can be extracted. -/
theorem dyadic_bundle (D : Nat) (counts : List Nat) (k : Nat)
    (hlen : counts.length = D+1)
    (hmass : k*2^D <= mass counts) :
    ∃ sel : List Nat, StockLE sel counts ∧ mass sel = k*2^D := by
  induction D generalizing counts with
  | zero =>
    cases counts with
    | nil => simp at hlen
    | cons c cs =>
      cases cs with
      | nil =>
        simp [mass] at hmass ⊢
        exact ⟨[k],StockLE.cons hmass StockLE.nil,by simp [mass]⟩
      | cons c' cs' => simp at hlen
  | succ D ih =>
    cases counts with
    | nil => simp at hlen
    | cons c0 tail =>
      cases tail with
      | nil => simp at hlen
      | cons c1 rest =>
        let grouped := (c1+c0/2)::rest
        have hl : grouped.length = D+1 := by
          simp [grouped] at hlen ⊢
          omega
        have hpow : k*2^(D+1)=2*(k*2^D) := by
          rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_comm (k*2^D) 2]
        have hm : k*2^D <= mass grouped := by
          simp only [mass] at hmass
          rw [hpow] at hmass
          simp [grouped,mass]
          omega
        obtain ⟨sel,hsel,hval⟩ := ih grouped hl hm
        dsimp [grouped] at hsel
        cases hsel with
        | @cons x y xs ys hxy hrest =>
          let v := min c1 x
          let u := x-v
          have hv1 : v<=c1 := Nat.min_le_left ..
          have hv2 : v<=x := Nat.min_le_right ..
          have hu : u<=c0/2 := by
            by_cases h : c1<=x
            · have he : v=c1 := Nat.min_eq_left h
              omega
            · have he : v=x := Nat.min_eq_right (by omega)
              omega
          have hmass' : mass (2*u::v::xs) = k*2^(D+1) := by
            rw [hpow]
            simp only [mass] at hval ⊢
            omega
          exact ⟨2*u::v::xs, StockLE.cons (by omega) (StockLE.cons hv1 hrest), hmass'⟩

/-- A direct signed form of the rank-two deletion bound. -/
theorem reflection_bound (H v oldc oldr : Int)
    (hv : 0 <= v) (hc : 0 <= oldc) (hr : 0 <= oldr) :
    let t := H+oldc
    let c := max 0 (-t)
    let r1 := t+c
    let d := max 0 (v-r1-oldr)
    0 <= r1 ∧ c+d <= max 0 (v-H) := by
  dsimp
  omega

#print axioms trim_fixed
#print axioms pay_units_doubles
#print axioms pay_with_fixed
#print axioms baseline_payment
#print axioms dyadic_bundle
#print axioms reflection_bound
end BaselinePreserving52
