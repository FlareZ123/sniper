import TubeLocal31

set_option warningAsError true

namespace TubeLocal31

def height (u : Vertex) : Int := 2*u.1 + (u.2%2 : Nat)

def cappedHeight (k : Int) (u : Vertex) : Int :=
  if u.1 = -1 then -1 else if u.1 = k+1 then 2*k+2 else height u

def LipschitzEdge (R : Relation) (H : Vertex → Int) : Prop :=
  ∀ u v, R u v → H u-1 ≤ H v ∧ H v ≤ H u+1

theorem tube_height : LipschitzEdge tube height := by
  intro u v h
  simp only [tube, ring, stitch] at h
  unfold height
  rcases h with h | h | h
  · obtain ⟨hl, hc⟩ := h; unfold cyc at hc; omega
  · omega
  · omega

theorem tube_edge_valid (u v : Vertex) (h : tube u v) : u.2<10 ∧ v.2<10 := by
  simp only [tube, ring, stitch, cyc] at h
  rcases h with h|h|h <;> omega

theorem finite_edge_valid (k : Int) (hk : 0≤k) (u v : Vertex)
    (h : finite k u v) : Valid k u ∧ Valid k v := by
  unfold finite at h
  unfold Valid
  rcases h with ⟨hu,hv,h⟩|h|h|h
  · unfold left at h
    rcases h with ⟨hu0,hv0,h⟩|h|h|h
    · have h' := tube_edge_valid u v h; omega
    · simp [center,cyc] at h; omega
    · simp [spoke] at h; omega
    · simp [spoke] at h; omega
  · simp [center,cyc] at h; omega
  · simp [spoke] at h; omega
  · simp [spoke] at h; omega

theorem finite_height (k : Int) (hk : 0≤k) : LipschitzEdge (finite k) (cappedHeight k) := by
  intro u v he
  have ⟨hu,hv⟩ := finite_edge_valid k hk u v he
  unfold Valid at hu hv
  rcases hu with ⟨hu,_⟩|⟨hu0,huk,_⟩ <;> rcases hv with ⟨hv,_⟩|⟨hv0,hvk,_⟩
  · have h := (finite_centers k hk u v hu hv).mp he
    unfold cappedHeight
    rcases hu with hu|hu <;> rcases hv with hv|hv <;> simp [hu,hv] at * <;> omega
  · have h := (finite_center_ring k hk u v hu ⟨hv0,hvk⟩).mp he
    have hv' : v.1 ≠ -1 ∧ v.1 ≠ k+1 := by omega
    unfold cappedHeight height
    rcases h with h|h <;> simp [h.1,hv'.1,hv'.2] <;> omega
  · have h := (finite_center_ring k hk v u hv ⟨hu0,huk⟩).mp ((finite_symm k u v).mp he)
    have hu' : u.1 ≠ -1 ∧ u.1 ≠ k+1 := by omega
    unfold cappedHeight height
    rcases h with h|h <;> simp [h.1,hu'.1,hu'.2] <;> omega
  · have ht := tube_height u v ((finite_ring_ring k u v ⟨hu0,huk⟩ ⟨hv0,hvk⟩).mp he)
    have h1 : u.1 ≠ -1 ∧ u.1 ≠ k+1 := by omega
    have h2 : v.1 ≠ -1 ∧ v.1 ≠ k+1 := by omega
    simpa [cappedHeight,h1.1,h1.2,h2.1,h2.2] using ht

theorem walk_height {R : Relation} {H : Vertex → Int} (hR : LipschitzEdge R H)
    {u v : Vertex} {n : Nat} (h : Walk R u n v) :
    H u-(n:Int) ≤ H v ∧ H v ≤ H u+(n:Int) := by
  induction h with
  | zero => simp
  | @snoc n v w hw he ih => have h1 := hR v w he; omega

theorem walk_valid {R : Relation} {P : Vertex → Prop}
    (hR : ∀ u v, R u v → P v) {u v : Vertex} {n : Nat}
    (hu : P u) (h : Walk R u n v) : P v := by
  induction h with
  | zero => exact hu
  | snoc _ he _ => exact hR _ _ he

theorem region_transfer {R S : Relation} {P : Vertex → Prop} {u : Vertex} {r : Nat}
    (hR : ∀ n v, n≤r → Walk R u n v → P v)
    (hA : ∀ v w, P v → P w → R v w → S v w)
    {n : Nat} {v : Vertex} (h : Walk R u n v) (hn : n≤r) : Walk S u n v := by
  induction h with
  | zero => exact Walk.zero
  | @snoc n v w hw he ih =>
    exact Walk.snoc (ih (by omega)) (hA v w (hR n v (by omega) hw)
      (hR (n+1) w hn (Walk.snoc hw he)) he)

theorem region_ball {R S : Relation} {P : Vertex → Prop} {u : Vertex} {r : Nat}
    (hR : ∀ n v, n≤r → Walk R u n v → P v)
    (hS : ∀ n v, n≤r → Walk S u n v → P v)
    (hA : ∀ v w, P v → P w → (R v w ↔ S v w)) :
    (∀ v, Ball R u r v ↔ Ball S u r v) ∧
    (∀ v w, Ball R u r v → Ball R u r w → (R v w ↔ S v w)) := by
  constructor
  · intro v; constructor
    · rintro ⟨n,hn,hw⟩
      exact ⟨n,hn,region_transfer hR (fun a b ha hb => (hA a b ha hb).mp) hw hn⟩
    · rintro ⟨n,hn,hw⟩
      exact ⟨n,hn,region_transfer hS (fun a b ha hb => (hA a b ha hb).mpr) hw hn⟩
  · rintro v w ⟨n,hn,hv⟩ ⟨m,hm,hw⟩
    exact hA v w (hR n v hn hv) (hR m w hm hw)

/-- Sharp lower bound: an induced ball is identical to the tube ball
    until either cap height is reached. -/
theorem height_middle_ball (k : Int) (hk : 0≤k) (u : Vertex) (r : Nat)
    (hu0 : 0≤u.1) (huk : u.1≤k) (hul : u.2<10)
    (hlo : 0≤height u-(r:Int)) (hhi : height u+(r:Int)≤2*k+1) :
    (∀ v, Ball (finite k) u r v ↔ Ball tube u r v) ∧
    (∀ v w, Ball (finite k) u r v → Ball (finite k) u r w →
      (finite k v w ↔ tube v w)) := by
  have hroot : Valid k u := Or.inr ⟨hu0,huk,hul⟩
  have heq : cappedHeight k u = height u := by
    have h : u.1 ≠ -1 ∧ u.1 ≠ k+1 := by omega
    simp [cappedHeight,h.1,h.2]
  apply region_ball (P := fun v => 0≤v.1 ∧ v.1≤k)
  · intro n v hn hw
    have hv := walk_valid (fun a b h => (finite_edge_valid k hk a b h).2) hroot hw
    have hb := walk_height (finite_height k hk) hw
    rw [heq] at hb
    unfold Valid at hv
    rcases hv with ⟨h,_⟩|h
    · unfold cappedHeight at hb
      rcases h with h|h <;> simp [h] at hb <;> omega
    · omega
  · intro n v hn hw
    have hb := walk_height tube_height hw
    unfold height at hb hlo hhi
    omega
  · intro v w hv hw
    exact finite_ring_ring k v w hv hw

theorem walk_concat {R : Relation} {u v w : Vertex} {m n : Nat}
    (h : Walk R u m v) (g : Walk R v n w) : Walk R u (m+n) w := by
  induction g with
  | zero => simpa using h
  | @snoc n v w hw he ih =>
    simpa [Nat.add_assoc] using Walk.snoc ih he

theorem ball_step {R : Relation} {u v w : Vertex} {r : Nat}
    (h : Ball R u r v) (he : R v w) : Ball R u (r+1) w := by
  obtain ⟨n,hn,hw⟩ := h
  exact ⟨n+1,by omega,Walk.snoc hw he⟩

theorem ball_mono {R : Relation} {u v : Vertex} {r s : Nat}
    (h : Ball R u r v) (hrs : r≤s) : Ball R u s v := by
  obtain ⟨n,hn,hw⟩ := h
  exact ⟨n,by omega,hw⟩

theorem ring_down (k j : Int) (t : Nat) (hj : 1≤j) (hjk : j≤k)
    (ht : t<10) (he : t%2=0) : finite k (j,t) (j-1,t+1) := by
  apply (finite_ring_ring k _ _ (by dsimp; omega) (by dsimp; omega)).mpr
  exact Or.inr (Or.inr (by unfold stitch; dsimp; omega))

theorem ring_step (k j : Int) (t s : Nat) (hj : 0≤j) (hjk : j≤k)
    (hc : cyc 10 t s) : finite k (j,t) (j,s) := by
  exact (finite_ring_ring k _ _ ⟨hj,hjk⟩ ⟨hj,hjk⟩).mpr (Or.inl ⟨rfl,hc⟩)

theorem center_step (k : Int) (t : Nat) (hk : 0≤k) (ht : t<5) :
    finite k (0,2*t) (-1,t) := by
  apply (finite_symm k _ _).mpr
  apply (finite_center_ring k hk _ _ (by simp) (by simp [hk])).mpr
  exact Or.inl (by simp [ht])

/-- The alternating two-step descent attains the height lower bound. -/
theorem even_descend (k j : Int) (t d : Nat) (hj : (d:Int)≤j) (hjk : j≤k)
    (ht : t<10) (he : t%2=0) : Walk (finite k) (j,t) (2*d) (j-(d:Int),t) := by
  induction d with
  | zero => simpa using (Walk.zero : Walk (finite k) (j,t) 0 (j,t))
  | succ d ih =>
    have hw := ih (by omega)
    have hs := ring_down k (j-(d:Int)) t (by omega) (by omega) ht he
    have hc : cyc 10 (t+1) t := by unfold cyc; omega
    have hg := ring_step k (j-(d:Int)-1) (t+1) t (by omega) (by omega) hc
    have h := Walk.snoc (Walk.snoc hw hs) hg
    rw [show 2*(d+1)=2*d+1+1 by omega,
      show j-((d+1:Nat):Int)=j-(d:Int)-1 by omega]
    exact h

/-- A rooted ball contains an odd closed walk of length five. -/
def HasPentagon (R : Relation) (u : Vertex) (r : Nat) : Prop :=
  ∃ a b c d e : Vertex, Ball R u r a ∧ Ball R u r b ∧ Ball R u r c ∧
    Ball R u r d ∧ Ball R u r e ∧ R a b ∧ R b c ∧ R c d ∧ R d e ∧ R e a

theorem tube_bipartite (u v : Vertex) (he : tube u v) : u.2%2 ≠ v.2%2 := by
  simp only [tube,ring,stitch,cyc] at he
  rcases he with h|h|h <;> omega

theorem tube_no_pentagon (u : Vertex) (r : Nat) : ¬ HasPentagon tube u r := by
  rintro ⟨a,b,c,d,e,_,_,_,_,_,hab,hbc,hcd,hde,hea⟩
  have h1 := tube_bipartite a b hab
  have h2 := tube_bipartite b c hbc
  have h3 := tube_bipartite c d hcd
  have h4 := tube_bipartite d e hde
  have h5 := tube_bipartite e a hea
  omega

/-- Exact cap visibility for any even-labelled root in a positive ring. -/
theorem even_cap_visible (k : Int) (j t : Nat) (hj : 1≤j) (hjk : (j:Int)≤k)
    (ht : t<10) (he : t%2=0) : HasPentagon (finite k) (j,t) (2*j+1) := by
  let s := (t+2)%10
  have hs : s<10 := by unfold s; omega
  have hse : s%2=0 := by unfold s; omega
  have hdesc := even_descend k (j:Int) t (j-1) (by omega) hjk ht he
  have hw : Walk (finite k) (j,t) (2*(j-1)) (1,t) := by
    rw [show (j:Int)-((j-1:Nat):Int)=1 by omega] at hdesc
    exact hdesc
  have hdown : finite k (1,t) (0,t+1) := by
    simpa using ring_down k 1 t (by omega) (by omega) ht he
  have hA : Ball (finite k) (j,t) (2*j-1) (0,t+1) :=
    ⟨2*(j-1)+1,by omega,Walk.snoc hw hdown⟩
  have hAB : finite k (0,t+1) (0,t) :=
    ring_step k 0 (t+1) t (by omega) (by omega) (by unfold cyc; omega)
  have hAE : finite k (0,t+1) (0,s) :=
    ring_step k 0 (t+1) s (by omega) (by omega) (by unfold cyc s; omega)
  have hB : Ball (finite k) (j,t) (2*j) (0,t) :=
    ball_mono (ball_step hA hAB) (by omega)
  have hE : Ball (finite k) (j,t) (2*j) (0,s) :=
    ball_mono (ball_step hA hAE) (by omega)
  have hBC : finite k (0,t) (-1,t/2) := by
    have h := center_step k (t/2) (by omega) (by omega)
    simpa [show 2*(t/2)=t by omega] using h
  have hED : finite k (0,s) (-1,s/2) := by
    have h := center_step k (s/2) (by omega) (by omega)
    simpa [show 2*(s/2)=s by omega] using h
  have hCD : finite k (-1,t/2) (-1,s/2) := by
    apply (finite_centers k (by omega) _ _ (by simp) (by simp)).mpr
    constructor
    · rfl
    · unfold cyc s; omega
  refine ⟨(0,t+1),(0,t),(-1,t/2),(-1,s/2),(0,s),?_,?_,?_,?_,?_,hAB,hBC,hCD,?_,?_⟩
  · exact ball_mono hA (by omega)
  · exact ball_mono hB (by omega)
  · exact ball_step hB hBC
  · exact ball_step hE hED
  · exact ball_mono hE (by omega)
  · exact (finite_symm k _ _).mp hED
  · exact (finite_symm k _ _).mp hAE

theorem ball_change_root {R : Relation} {u v w : Vertex} {r : Nat}
    (he : R u v) (h : Ball R v r w) : Ball R u (r+1) w := by
  obtain ⟨n,hn,hw⟩ := h
  have h1 : Walk R u 1 v := Walk.snoc Walk.zero he
  exact ⟨1+n,by omega,walk_concat h1 hw⟩

theorem odd_cap_visible (k : Int) (j t : Nat) (hj : 1≤j) (hjk : (j:Int)≤k)
    (ht : t<10) (he : t%2=1) : HasPentagon (finite k) (j,t) (2*j+2) := by
  have h : finite k (j,t) (j,t-1) :=
    ring_step k j t (t-1) (by omega) hjk (by unfold cyc; omega)
  obtain ⟨a,b,c,d,e,ha,hb,hc,hd,he',hab,hbc,hcd,hde,hea⟩ :=
    even_cap_visible k j (t-1) hj hjk (by omega) (by omega)
  exact ⟨a,b,c,d,e,ball_change_root h ha,ball_change_root h hb,ball_change_root h hc,
    ball_change_root h hd,ball_change_root h he',hab,hbc,hcd,hde,hea⟩

#print axioms tube_height
#print axioms finite_edge_valid
#print axioms finite_height
#print axioms walk_height
#print axioms region_ball
#print axioms height_middle_ball
#print axioms even_descend
#print axioms tube_no_pentagon
#print axioms even_cap_visible
#print axioms odd_cap_visible

end TubeLocal31
