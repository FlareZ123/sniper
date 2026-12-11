import Std

namespace K4Chase31

structure Params where
  lo : Nat → Nat
  hi : Nat → Nat
  parity : Nat → Nat
  lowerSum : Nat → Nat
  cap : Nat → Nat
  d : Nat → Nat → Nat → Nat
  capParity : ∀ i, cap i % 2 = (parity i + parity (i+1)) % 2
  sumParity : ∀ i, 0 < lowerSum i → lowerSum i % 2 = (parity i + parity (i+1)) % 2

def Range (P : Params) (i x : Nat) : Prop :=
  P.lo i ≤ x ∧ x ≤ P.hi i ∧ x % 2 = P.parity i % 2

def Pair (P : Params) (i x y : Nat) : Prop :=
  Range P i x ∧ Range P (i+1) y ∧ P.lowerSum i ≤ x+y ∧
  x ≤ y+P.cap i ∧ y ≤ x+P.cap i

structure Laws (P : Params) : Prop where
  extend : ∀ i x, Range P i x → ∃ y, Pair P i x y
  dLe : ∀ i x y, Pair P i x y → P.d i x y ≤ x
  conserve : ∀ i x y, Pair P i x y → x ≤ y+P.d i x y
  upper : ∀ i x y, Pair P i x y → 2*P.d i x y+y ≤ x+P.cap i
  reset : ∀ i x y, Pair P i x y → 0 < P.lowerSum i → x+y=P.lowerSum i → P.d i x y=x
  lip : ∀ i x q y, Pair P i x y → Pair P i q y → x ≤ q → P.d i q y ≤ P.d i x y+(q-x)

structure Run (P : Params) where
  state : Nat → Nat
  step : ∀ i, Pair P i (state i) (state (i+1))

def deaths {P : Params} (q : Run P) (i : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => P.d i (q.state i) (q.state (i+1)) + deaths q (i+1) n

def caps (P : Params) (i : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => P.cap i + caps P (i+1) n

-- A finite feasible extension with its total number of deaths.
inductive Path (P : Params) : Nat → Nat → Nat → Nat → Nat → Prop where
  | nil (i x : Nat) : Range P i x → Path P i x 0 x 0
  | cons {i x y n z D : Nat} : Pair P i x y → Path P (i+1) y n z D →
      Path P i x (n+1) z (P.d i x y+D)

def Clear (P : Params) (i x need : Nat) : Prop :=
  ∃ n z D, Path P i x n z D ∧ need ≤ D

theorem path_run {P : Params} (q : Run P) (i n : Nat) :
    Path P i (q.state i) n (q.state (i+n)) (deaths q i n) := by
  induction n generalizing i with
  | zero => simpa [deaths] using Path.nil (P:=P) i (q.state i) (q.step i).1
  | succ n ih =>
    have h := Path.cons (q.step i) (ih (i+1))
    have he : i+1+n=i+(n+1) := by omega
    simpa only [deaths,he] using h

theorem clear_zero {P : Params} (i x : Nat) (hx : Range P i x) : Clear P i x 0 :=
  ⟨0,x,0,Path.nil i x hx,Nat.le_refl _⟩

theorem clear_one {P : Params} (i x y need : Nat) (h : Pair P i x y)
    (hn : need ≤ P.d i x y) : Clear P i x need := by
  exact ⟨1,y,P.d i x y,by simpa using Path.cons h (Path.nil (i+1) y h.2.1),hn⟩

theorem clear_cons {P : Params} (i x y need : Nat) (h : Pair P i x y)
    (hc : Clear P (i+1) y (need-P.d i x y)) : Clear P i x need := by
  obtain ⟨n,z,D,hp,hD⟩ := hc
  exact ⟨n+1,z,P.d i x y+D,Path.cons h hp,by omega⟩

theorem range_between {P : Params} (i a b y : Nat) (ha : Range P i a) (hb : Range P i b)
    (hay : a≤y) (hyb : y≤b) (hp : y%2=P.parity i%2) : Range P i y := by
  rcases ha with ⟨ha,_,_⟩
  rcases hb with ⟨_,hb,_⟩
  exact ⟨by omega,by omega,hp⟩

-- If the current state is at or below the target, either join it, reset
-- completely on the tight sum, or take the tight no-death upper step.
theorem below_step {P : Params} (L : Laws P) (i x q y : Nat)
    (hx : Range P i x) (hq : Pair P i q y) (hle : x≤q) :
    Pair P i x y ∨
    (∃ z, Pair P i x z ∧ 0<P.lowerSum i ∧ x+z=P.lowerSum i) ∨
    (Pair P i x (x+P.cap i) ∧ x+P.cap i<y) := by
  obtain ⟨z,hz⟩ := L.extend i x hx
  have hy := hq.2.1
  have hqx := hq.2.2.2.1
  have hqy := hq.2.2.2.2
  have hzsum := hz.2.2.1
  have hzx := hz.2.2.2.1
  have hzy := hz.2.2.2.2
  have hcap := P.capParity i
  have hp := hx.2.2
  by_cases h : x+P.cap i < y
  · have hr : Range P (i+1) (x+P.cap i) := range_between (i+1) z y _ hz.2.1 hy hzy (by omega) (by omega)
    exact Or.inr (Or.inr ⟨⟨hx,hr,by omega,by omega,by omega⟩,h⟩)
  · by_cases hs : P.lowerSum i ≤ x+y
    · exact Or.inl ⟨hx,hy,hs,by omega,by omega⟩
    · have hpos : 0<P.lowerSum i := by omega
      have hpar := P.sumParity i hpos
      let a := P.lowerSum i-x
      have hra : Range P (i+1) a := range_between (i+1) y z a hy hz.2.1 (by dsimp [a]; omega) (by dsimp [a]; omega) (by dsimp [a]; omega)
      exact Or.inr (Or.inl ⟨a,⟨hx,hra,by dsimp [a]; omega,by dsimp [a]; omega,by dsimp [a]; omega⟩,hpos,by dsimp [a]; omega⟩)

-- Above the target only a tight no-birth lower step can prevent joining.
theorem above_step {P : Params} (L : Laws P) (i x q y : Nat)
    (hx : Range P i x) (hq : Pair P i q y) (hle : q≤x) :
    Pair P i x y ∨ (Pair P i x (x-P.cap i) ∧ y<x-P.cap i) := by
  obtain ⟨z,hz⟩ := L.extend i x hx
  have hy := hq.2.1
  have hqs := hq.2.2.1
  have hqy := hq.2.2.2.2
  have hzx := hz.2.2.2.1
  have hzy := hz.2.2.2.2
  have hcap := P.capParity i
  have hp := hx.2.2
  by_cases h : x≤y+P.cap i
  · exact Or.inl ⟨hx,hy,by omega,h,by omega⟩
  · have ha : y<x-P.cap i := by omega
    have hr : Range P (i+1) (x-P.cap i) := range_between (i+1) y z _ hy hz.2.1 (by omega) (by omega) (by omega)
    exact Or.inr ⟨⟨hx,hr,by have hs := hz.2.2.1; omega,by omega,by omega⟩,ha⟩

-- Tight difference identities are consequences of conservation and the cap.
theorem no_death {P : Params} (L : Laws P) (i x : Nat) (h : Pair P i x (x+P.cap i)) :
    P.d i x (x+P.cap i)=0 := by
  have hu := L.upper i x _ h
  omega

theorem no_birth {P : Params} (L : Laws P) (i x : Nat) (h : Pair P i x (x-P.cap i))
    (hc : P.cap i≤x) : P.d i x (x-P.cap i)=P.cap i := by
  have hu := L.upper i x _ h
  have hl := L.conserve i x _ h
  omega

-- Below-target chase: target needs to offer only the old-strand demand plus
-- the initial gap. The gap cannot increase on forced no-death steps, and
-- target deaths on these steps consume at most the decrease in the gap.
theorem below_clear {P : Params} (L : Laws P) (q : Run P) (n i x need : Nat)
    (hx : Range P i x) (hle : x≤q.state i) (hn : need≤x)
    (hs : need+(q.state i-x) ≤ deaths q i n) : Clear P i x need := by
  induction n generalizing i x need with
  | zero =>
    have he : need=0 := by simp only [deaths] at hs; omega
    subst need
    exact clear_zero i x hx
  | succ n ih =>
    by_cases hn0 : need=0
    · subst need; exact clear_zero i x hx
    rcases below_step L i x (q.state i) (q.state (i+1)) hx (q.step i) hle with hj | hr | hf
    · let d := P.d i x (q.state (i+1))
      by_cases hk : need≤d
      · exact clear_one i x _ need hj hk
      · have hl := L.lip i x (q.state i) (q.state (i+1)) hj (q.step i) hle
        have hc := L.conserve i x _ hj
        have hs' : need-d+(q.state (i+1)-q.state (i+1)) ≤ deaths q (i+1) n := by
          simp only [deaths] at hs
          dsimp [d] at *
          omega
        have hc' := ih (i+1) (q.state (i+1)) (need-d) hj.2.1 (Nat.le_refl _) (by dsimp [d]; omega) hs'
        exact clear_cons i x _ need hj hc'
    · obtain ⟨z,hz,hpos,he⟩ := hr
      exact clear_one i x z need hz (by rw [L.reset i x z hz hpos he]; exact hn)
    · obtain ⟨hf,hlt⟩ := hf
      let y := x+P.cap i
      have hdz : P.d i x y=0 := no_death L i x hf
      have hqu := L.upper i _ _ (q.step i)
      have hs' : need+(q.state (i+1)-y) ≤ deaths q (i+1) n := by
        simp only [deaths] at hs
        dsimp [y] at *
        omega
      have hc' := ih (i+1) y need hf.2.1 (by dsimp [y]; omega) (by dsimp [y]; omega) hs'
      apply clear_cons i x y need hf
      simpa only [hdz,Nat.sub_zero] using hc'

-- Above-target chase: each forced step kills exactly its cap, so a finite
-- horizon whose cap sum covers the old demand bounds the chase. Upon joining
-- at a boundary within that horizon, a safe target clears all active labels.
theorem above_clear {P : Params} (L : Laws P) (q : Run P) (n i x need : Nat)
    (hx : Range P i x) (hle : q.state i≤x) (hn : need≤x)
    (hc : need≤caps P i n)
    (safe : ∀ j, i<j → j≤i+n → ∃ m, q.state j≤deaths q j m) : Clear P i x need := by
  induction n generalizing i x need with
  | zero =>
    have he : need=0 := by simp only [caps] at hc; omega
    subst need; exact clear_zero i x hx
  | succ n ih =>
    by_cases hn0 : need=0
    · subst need; exact clear_zero i x hx
    rcases above_step L i x (q.state i) (q.state (i+1)) hx (q.step i) hle with hj | hf
    · obtain ⟨m,hm⟩ := safe (i+1) (by omega) (by omega)
      have hd := L.conserve i x _ hj
      apply clear_cons i x (q.state (i+1)) need hj
      exact ⟨m,q.state (i+1+m),deaths q (i+1) m,path_run q (i+1) m,by omega⟩
    · obtain ⟨hf,hlt⟩ := hf
      let y := x-P.cap i
      have hdc : P.d i x y=P.cap i := no_birth L i x hf (by omega)
      have hneed : need-P.cap i ≤ y := by dsimp [y]; omega
      have hc' : need-P.cap i ≤ caps P (i+1) n := by simp only [caps] at hc; omega
      have hs' : ∀ j, i+1<j → j≤i+1+n → ∃ m, q.state j≤deaths q j m := by
        intro j h1 h2
        exact safe j (by omega) (by omega)
      have hi' := ih (i+1) y (need-P.cap i) hf.2.1 (by dsimp [y]; omega) hneed hc' hs'
      apply clear_cons i x y need hf
      simpa only [hdc] using hi'

-- Safe finite patches translate to a target profile clearing each boundary
-- of any given finite prefix. In the divergent-cap case every globally viable
-- state has a finite extension clearing all its active strands.
theorem clear_from_safe {P : Params} (L : Laws P)
    (unboundedCap : ∀ i B, ∃ n, B≤caps P i n)
    (safe : ∀ N, ∃ q : Run P, ∀ j, j≤N → ∃ m, q.state j≤deaths q j m)
    (i x : Nat) (hx : Range P i x) : Clear P i x x := by
  obtain ⟨n,hn⟩ := unboundedCap i x
  obtain ⟨q,hq⟩ := safe (i+n)
  by_cases h : x≤q.state i
  · obtain ⟨m,hm⟩ := hq i (by omega)
    exact below_clear L q m i x x hx h (Nat.le_refl _) (by omega)
  · exact above_clear L q n i x x hx (by omega) (Nat.le_refl _) hn (fun j _ hj => hq j hj)

#print axioms below_step
#print axioms above_step
#print axioms no_death
#print axioms no_birth
#print axioms below_clear
#print axioms above_clear
#print axioms clear_from_safe

end K4Chase31
