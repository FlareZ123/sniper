import Std

namespace TightTorus46

/-- Sum of k successive (unwrapped) gaps, starting at index i. -/
def span (g : Nat → Nat) (i : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => span g i k + g (i+k)

theorem span_add (g : Nat → Nat) (i r s : Nat) :
    span g i (r+s) = span g i r + span g (i+r) s := by
  induction s with
  | zero => simp [span]
  | succ s ih =>
    change span g i (r+s) + g (i+(r+s)) = span g i r + (span g (i+r) s + g ((i+r)+s))
    rw [ih, Nat.add_assoc, Nat.add_assoc i r s]

theorem span_period (g : Nat → Nat) (K : Nat)
    (per : ∀ i, g (i+K) = g i) (i r : Nat) :
    span g (i+K) r = span g i r := by
  induction r with
  | zero => rfl
  | succ r ih =>
    simp only [span, ih]
    rw [show i+K+r = (i+r)+K by omega, per]

theorem span_mono (g : Nat → Nat) (i r s : Nat) (h : r ≤ s) :
    span g i r ≤ span g i s := by
  obtain ⟨t, rfl⟩ : ∃ t, s = r+t := ⟨s-r, by omega⟩
  rw [span_add]
  omega

theorem span_bound (g : Nat → Nat) (i k D : Nat)
    (h : ∀ t, t < k → g (i+t) ≤ D) : span g i k ≤ k*D := by
  induction k with
  | zero => simp [span]
  | succ k ih =>
    have hp := ih (fun t ht => h t (by omega))
    have hh := h k (by omega)
    simp only [span, Nat.succ_mul]
    omega

theorem span_blocks (g : Nat → Nat) (i a b L : Nat)
    (cap : ∀ i, span g i a ≤ L) : span g i (a*b) ≤ b*L := by
  induction b with
  | zero => simp [span]
  | succ b ih =>
    rw [Nat.mul_succ, span_add, Nat.succ_mul]
    have h := cap (i+a*b)
    omega

/-- If the circumference has K=ab-j gaps, every j-gap arc costs at most
s: b consecutive a-gap windows count this arc twice and all others once. -/
theorem repeated_arc_bound (g : Nat → Nat) (a b K j L n s : Nat)
    (hK : K+j = a*b) (hs : n+s = b*L)
    (per : ∀ i, g (i+K) = g i)
    (total : ∀ i, span g i K = n)
    (cap : ∀ i, span g i a ≤ L) : ∀ i, span g i j ≤ s := by
  intro i
  have h := span_blocks g i a b L cap
  rw [← hK, span_add, total, span_period g K per] at h
  omega

/-- A flexible adjacency at i is one contained in no short (a-1)-gap arc. -/
def Flexible (g : Nat → Nat) (a P i : Nat) : Prop :=
  ∀ k, k ≤ i → i < k+(a-1) → P ≤ span g k (a-1)

/-- At a flexible gap all of its next a-1 neighboring gaps are at most D.
The starting index is taken far enough from zero; periodic extension allows
this without changing any cyclic gap. -/
theorem flexible_next_small (g : Nat → Nat) (a P D i t : Nat)
    (ha : 2 ≤ a) (hi : a ≤ i) (ht : 1 ≤ t) (hta : t ≤ a-1)
    (cap : ∀ k, span g k a ≤ P+D)
    (flex : Flexible g a P i) : g (i+t) ≤ D := by
  let k := i+t-(a-1)
  have hk : k+(a-1) = i+t := by dsimp [k]; omega
  have hki : k ≤ i := by dsimp [k]; omega
  have hiK : i < k+(a-1) := by omega
  have hlow := flex k hki hiK
  have hu := cap k
  have ea : a = (a-1)+1 := by omega
  rw [ea, span, hk] at hu
  omega

/-- The sharp necessary bound for a saving of j centers: a flexible gap
forces s >= P-(a-1-j)D. Here R+(a-1)D=P, so this is R+jD. -/
theorem flexible_defect (g : Nat → Nat) (a b K j P D R n s i : Nat)
    (ha : 2 ≤ a) (hj : 1 ≤ j) (hja : j ≤ a-1) (hi : a ≤ i)
    (hR : R+(a-1)*D = P) (hK : K+j = a*b)
    (hs : n+s = b*(P+D)) (per : ∀ k, g (k+K) = g k)
    (total : ∀ k, span g k K = n)
    (cap : ∀ k, span g k a ≤ P+D)
    (flex : Flexible g a P i) : R+j*D ≤ s := by
  have hjcap := repeated_arc_bound g a b K j (P+D) n s hK hs per total cap i
  have hfull := flex i (Nat.le_refl _) (by omega)
  have hrest := span_bound g (i+j) (a-1-j) D (by
    intro t ht
    have ht1 : 1 ≤ j+t := by omega
    have ht2 : j+t ≤ a-1 := by omega
    rw [Nat.add_assoc]
    exact flexible_next_small g a P D i (j+t) ha hi ht1 ht2 cap flex)
  have ea : a-1 = j+(a-1-j) := by omega
  rw [ea, span_add] at hfull
  have ep : (a-1)*D = j*D+(a-1-j)*D := by
    calc (a-1)*D = (j+(a-1-j))*D := congrArg (fun z => z*D) ea
      _ = _ := Nat.add_mul ..
  omega

/-- Split sums for increments P+u, using actual indexed sequence spans. -/
theorem span_step (u : Nat → Nat) (P i h : Nat) :
    span (fun k => P+u k) i h = h*P+span u i h := by
  induction h with
  | zero => simp [span]
  | succ h ih =>
    simp only [span, ih, Nat.succ_mul]
    omega

/-- All short vertical arcs are horizontally P-separated. The condition
on (a-1)-arcs is the literal flexible-shift restriction of the construction. -/
theorem short_vertical_packing (g u : Nat → Nat) (a P D i h : Nat)
    (ha : 2 ≤ a) (hh : 1 ≤ h) (hD : (a-1)*D < P)
    (vmin : ∀ k, P ≤ span g k a) (shift : ∀ k, u k ≤ D)
    (short : ∀ k, span g k (a-1) < P → span u k (a-1) = 0)
    (near : span g i h < P) :
    P ≤ span (fun k => P+u k) i h ∧
    span (fun k => P+u k) i h + P ≤ a*P := by
  have hha : h ≤ a-1 := by
    apply Classical.byContradiction
    intro hn
    have h' := span_mono g i a h (by omega)
    have hm := vmin i
    omega
  have h0 := Nat.mul_le_mul_right P hh
  simp only [Nat.one_mul] at h0
  rw [span_step]
  constructor
  · omega
  · by_cases he : h = a-1
    · subst h
      rw [short i near]
      have ea : a = (a-1)+1 := by omega
      have e : a*P = (a-1)*P+P := by
        calc a*P = ((a-1)+1)*P := congrArg (fun z => z*P) ea
          _ = _ := by simp [Nat.add_mul]
      omega
    · have hsmall : h ≤ a-2 := by omega
      have hP := Nat.mul_le_mul_right P hsmall
      have hUD := span_bound u i h D (fun t _ => shift (i+t))
      have hhD := Nat.mul_le_mul_right D hha
      have ea : a = (a-2)+2 := by omega
      have e : a*P = (a-2)*P+2*P := by
        calc a*P = ((a-2)+2)*P := congrArg (fun z => z*P) ea
          _ = _ := Nat.add_mul ..
      omega

/-- For any a consecutive centers, successive horizontal gaps and the
closing gap are positive and <=L=P+D; hence they cover the full cycle. -/
theorem horizontal_cover (u : Nat → Nat) (a P D i : Nat)
    (ha : 2 ≤ a) (tight : (a-1)*D < P) (shift : ∀ k, u k ≤ D) :
    (∀ k, 0 < P+u k ∧ P+u k ≤ P+D) ∧
    ∃ closing : Nat, 0 < closing ∧ closing ≤ P+D ∧
      span (fun k => P+u k) i (a-1) + closing = a*P := by
  have hUD := span_bound u i (a-1) D (fun t _ => shift (i+t))
  refine ⟨fun k => ⟨by omega, by have := shift k; omega⟩,
    P-span u i (a-1), ?_, ?_, ?_⟩
  · omega
  · omega
  · rw [span_step]
    have ea : a = (a-1)+1 := by omega
    have e : a*P = (a-1)*P+P := by
      calc a*P = ((a-1)+1)*P := congrArg (fun z => z*P) ea
        _ = _ := by simp [Nat.add_mul]
    omega

/-- A forward integer arc between P and m-P has circular distance >=P. -/
def circleDist (m arc : Nat) : Nat := min (arc%m) (m-arc%m)

theorem circular_arc (m arc P : Nat) (hp : 0 < P)
    (hl : P ≤ arc) (hu : arc+P ≤ m) : P ≤ circleDist m arc := by
  unfold circleDist
  rw [Nat.mod_eq_of_lt (by omega : arc < m)]
  omega

/-- Algebra of the two-slot ramp, valid for arbitrary numbers of other
baseline positions. A full block has total L-(next-t). A straddling
window whose cut lies between the two special slots has exactly L.
Nat additions avoid truncation by recording complementary mass. -/
theorem ramp_window (a P D R t tnext tnextnext r rnext : Nat)
    (hL : a*D+R = P+D)
    (h1 : tnext+r=R) (h2 : tnextnext+rnext=R)
    (ht : t ≤ tnext) (htd : tnext ≤ t+D)
    (htt : tnext ≤ tnextnext) (httd : tnextnext ≤ tnext+D) :
    P ≤ a*D+t+r ∧ a*D+t+r ≤ P+D ∧
    a*D+r+tnext = P+D ∧
    P ≤ a*D+tnext+rnext ∧ a*D+tnext+rnext ≤ P+D := by
  omega

/-- Plateau reduction preserves the a-window bound: a reduced peak was
previously the only high mass in the a-window. -/
theorem plateau_reduce (a P D R h peak : Nat)
    (hL : a*D+R = P+D) (hh : h ≤ D)
    (hR : 0 < R) (hpeak : peak+h = D+R) :
    0 < peak ∧ P ≤ a*D+R-h ∧ a*D+R-h ≤ P+D := by
  omega

/-- A full plateau peak makes every containing a-1 window flexible, because
all its other a-2 gaps are exactly D. -/
theorem plateau_flexible (a P D R : Nat) (ha : 2 ≤ a)
    (hR : R+(a-1)*D = P) : (D+R)+(a-2)*D = P := by
  have e : a-1 = (a-2)+1 := by omega
  have h : (a-1)*D=(a-2)*D+D := by
    calc (a-1)*D = ((a-2)+1)*D := congrArg (fun z => z*D) e
      _ = _ := by simp [Nat.add_mul]
  omega

/-- Exact circumference accounting for the shortened ramp: a baseline
D on ab-j slots and high mass bR-R-h gives bL-(R+jD+h). -/
theorem circumference (a b j P D R h K n mass : Nat)
    (hL : a*D+R = P+D) (hK : K+j=a*b)
    (hm : mass+R+h=b*R) (hn : n=K*D+mass) :
    n+R+j*D+h=b*(P+D) := by
  have h1 : K*D+j*D=(a*b)*D := by rw [← Nat.add_mul, hK]
  have h2 : b*(P+D)=b*(a*D)+b*R := by rw [← hL, Nat.mul_add]
  have h3 : b*(a*D)=(a*b)*D := by rw [← Nat.mul_assoc, Nat.mul_comm b a]
  omega

/-- Closing the horizontal winding of ab-j gaps with total shift jP. -/
theorem horizontal_winding (a b j K P : Nat) (hK : K+j=a*b) :
    K*P+j*P=b*(a*P) := by
  rw [← Nat.add_mul, hK, ← Nat.mul_assoc, Nat.mul_comm a b]

end TightTorus46

#print axioms TightTorus46.span_add
#print axioms TightTorus46.span_period
#print axioms TightTorus46.span_bound
#print axioms TightTorus46.repeated_arc_bound
#print axioms TightTorus46.flexible_next_small
#print axioms TightTorus46.flexible_defect
#print axioms TightTorus46.short_vertical_packing
#print axioms TightTorus46.horizontal_cover
#print axioms TightTorus46.circular_arc
#print axioms TightTorus46.ramp_window
#print axioms TightTorus46.plateau_reduce
#print axioms TightTorus46.plateau_flexible
#print axioms TightTorus46.circumference
#print axioms TightTorus46.horizontal_winding
