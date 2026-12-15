import Std

namespace CrownSupport30

/-- Cycle matching gain after cutting a single edge into a path. -/
theorem deletion_gain_iff (L : Nat) : (L+1)/3 = L/3+1 ↔ L%3=2 := by omega

/-- A maximum cycle matching plus one isolated selected vertex needs 3k+2 positions. -/
theorem one_singleton_iff (L : Nat) : 3*(L/3)+2 ≤ L ↔ L%3=2 := by omega

/-- Two isolated selected vertices in the same maximum-matching cycle cannot fit.
    The hypothesis is the actual block-and-separator count. -/
theorem two_singletons_impossible (L k : Nat) (hk : k=L/3)
    (hpack : 2*k+2+(k+2) ≤ L) : False := by omega

/-- A nonzero support period is the lcm of its local periods. -/
def period (hs : List Nat) : Nat := hs.foldr Nat.lcm 1

theorem period_dvd_iff_all (hs : List Nat) (k : Nat) :
    period hs ∣ k ↔ ∀ h ∈ hs, h ∣ k := by
  induction hs with
  | nil => simp [period]
  | cons h hs ih =>
    simp only [period, List.foldr_cons, List.mem_cons]
    change Nat.lcm h (period hs) ∣ k ↔ ∀ t, t=h ∨ t∈hs → t∣k
    constructor
    · intro hd t ht
      rcases ht with rfl | ht
      · exact Nat.dvd_trans (Nat.dvd_lcm_left t (period hs)) hd
      · exact (ih.mp (Nat.dvd_trans (Nat.dvd_lcm_right h (period hs)) hd)) t ht
    · intro hd
      exact Nat.lcm_dvd (hd h (Or.inl rfl)) (ih.mpr fun t ht => hd t (Or.inr ht))

/-- Exact supportwise capacity comparison, avoiding division of rational numbers. -/
theorem support_capacity_compare (B H : Nat) (hb : B%3≠0) (hh : H%3=1)
    (hdom : 2*B≤H) : (2*B/3)*H ≤ (2*H/3)*B := by
  have hB : 3*(2*B/3)+1 ≤ 2*B := by omega
  have hH : 3*(2*H/3)+2 = 2*H := by omega
  have hm : (3*(2*B/3)+1)*H ≤ (3*(2*H/3)+2)*B := by
    rw [hH]
    calc
      _ ≤ (2*B)*H := Nat.mul_le_mul_right H hB
      _ = (2*H)*B := by ac_rfl
  have hm' : 3*((2*B/3)*H)+H ≤ 3*((2*H/3)*B)+2*B := by
    simpa [Nat.add_mul, Nat.mul_assoc] using hm
  omega

/-- Strict parallel capacity exclusion from the uniform 16/25 lower bound. -/
theorem strict_parallel (N K : Nat) (hn : 101≤N) (hk : 16*(N-1)≤25*K) :
    3*N < 5*K := by omega

/-- Projection of a common global power gives a local common power. -/
theorem orbit_projection {I X : Type} (act : Nat → I → X → X) (x y : I → X)
    (h : ∃ k, ∀ i, y i=act k i (x i)) (i : I) : ∃ k, y i=act k i (x i) := by
  obtain ⟨k,hk⟩ := h
  exact ⟨k,hk i⟩

/-- Unit multiplier orbits preserve the coordinate support exactly. -/
theorem orbit_support {I X : Type} (z : X) (act : Nat → I → X → X) (x y : I → X)
    (hz : ∀ k i v, act k i v=z ↔ v=z)
    (h : ∃ k, ∀ i, y i=act k i (x i)) (i : I) : y i=z ↔ x i=z := by
  obtain ⟨k,hk⟩ := h
  rw [hk i]
  exact hz k i (x i)

/-- A failed local orbit test prevents global same-cycle membership. -/
theorem local_obstruction {I X : Type} (act : Nat → I → X → X) (x y : I → X)
    (i : I) (h : ∀ k, y i≠act k i (x i)) : ¬∃ k, ∀ j, y j=act k j (x j) := by
  intro hglob
  obtain ⟨k,hk⟩ := orbit_projection act x y hglob i
  exact h k hk

/-- All subsets, including the empty support. -/
def supports {A : Type} : List A → List (List A)
  | [] => [[]]
  | a::as => let ss := supports as; ss ++ ss.map (a::·)

def profileList : List (Nat × Nat) := [(10,25),(14,49),(7,28),(13,52),(32,64)]

def checkSupport (S : List (Nat × Nat)) : Bool :=
  if S.isEmpty then true else
    let B := period (S.map Prod.fst)
    let H := period (S.map Prod.snd)
    H%3==1 && B%3 != 0 && 2*B≤H && 25≤H && (2*B/3)*H≤(2*H/3)*B

theorem exact_profile_supports : (supports profileList).length=32 ∧
    (supports profileList).all checkSupport = true := by decide

/-- Small exact modular arithmetic for the displayed seed conditions. -/
def powMod (p a : Nat) : Nat → Nat
  | 0 => 1%p
  | k+1 => (powMod p a k * a)%p

def orderCheck (p a h : Nat) : Bool :=
  powMod p a h==1 && ((List.range h).drop 1).all (fun k => powMod p a k  !=  1)

def trialCheck (p bound : Nat) : Bool :=
  bound*bound≤p && p<(bound+1)*(bound+1) &&
  ((List.range (bound+1)).drop 2).all (fun d => p%d != 0)

def ratioOutside (p n d h : Nat) : Bool := powMod p n h  !=  powMod p d h

def outside0 (p a s h : Nat) : Bool :=
  powMod p s h != 1 || ratioOutside p ((s+p-1)%p) ((s+p-a)%p) h

def outside1 (p a s h : Nat) : Bool :=
  powMod p ((1+p-s)%p) h != 1 || ratioOutside p s ((s+p-a)%p) h

def outside2 (p a s h : Nat) : Bool :=
  ratioOutside p ((a+p-s)%p) a h || ratioOutside p s ((s+p-1)%p) h

def checkSeed (p a g2 h0 h1 h2 bound : Nat) : Bool :=
  let g1 := (1+p-a)%p
  let k0 := (p-1)/h0*(2*h0/3)
  let k1 := (p-1)/h1*(2*h1/3)
  let k2 := (p-1)/h2*(2*h2/3)
  let K := max k0 (max k1 k2)
  let good0 := k0==K && h0%3==1
  let good1 := k1==K && h1%3==1
  let good2 := k2==K && h2%3==1
  let candidates := if good0 then (List.range h0).map (fun k => powMod p a k)
    else if good1 then (List.range h1).map (fun k => (1+p-powMod p g1 k)%p)
    else (List.range h2).map (fun k => a*(1+p-powMod p g2 k)%p)
  trialCheck p bound && 1<a && a<p && g2*(a-1)%p==a &&
    orderCheck p a h0 && orderCheck p g1 h1 && orderCheck p g2 h2 &&
    (p-1)%h0==0 && (p-1)%h1==0 && (p-1)%h2==0 &&
    10≤K && 3*p<5*K && K%2==0 && (good0 || good1 || good2) &&
    candidates.all (fun s => s==0 || s==1 || s==a ||
      (good0 && outside0 p a s h0) || (good1 && outside1 p a s h1) ||
      (good2 && outside2 p a s h2))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem seeds_profile25 :
  checkSeed 101 14 71 10 25 25 10 = true ∧
  checkSeed 151 143 68 10 25 25 12 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem seeds_profile49 :
  checkSeed 197 161 182 14 49 49 14 = true ∧
  checkSeed 491 105 289 14 49 49 22 = true ∧
  checkSeed 63211 36113 38981 14 49 49 251 = true ∧
  checkSeed 119267 19110 110736 14 49 49 345 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem seeds_profile52 :
  checkSeed 157 46 8 13 52 52 12 = true ∧
  checkSeed 6709 2553 4110 13 52 52 81 = true ∧
  checkSeed 13417 3955 2624 13 52 52 115 = true ∧
  checkSeed 20593 15034 18731 13 52 52 143 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem seeds_profile64 :
  checkSeed 257 223 23 32 64 64 16 = true ∧
  checkSeed 641 160 513 32 64 64 25 = true ∧
  checkSeed 14657 1434 13134 32 64 64 121 = true ∧
  checkSeed 27457 18530 23623 32 64 64 165 = true ∧
  checkSeed 65921 5216 51183 32 64 64 256 = true ∧
  checkSeed 204353 58590 20768 32 64 64 452 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem seeds_profile34_and28 :
  checkSeed 307 9 193 17 17 34 17 = true ∧
  checkSeed 613 227 416 17 17 34 24 = true ∧
  checkSeed 197 178 129 7 28 28 14 = true := by decide

#print axioms exact_profile_supports
#print axioms seeds_profile25
#print axioms seeds_profile49
#print axioms seeds_profile52
#print axioms seeds_profile64
#print axioms seeds_profile34_and28

#print axioms deletion_gain_iff
#print axioms one_singleton_iff
#print axioms two_singletons_impossible
#print axioms period_dvd_iff_all
#print axioms support_capacity_compare
#print axioms strict_parallel
#print axioms orbit_projection
#print axioms orbit_support
#print axioms local_obstruction

end CrownSupport30
