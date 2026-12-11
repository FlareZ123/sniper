import K4Chase31

namespace K4Chase31

-- Extend any viable state to a global right-infinite run.
noncomputable def successor {P : Params} (L : Laws P) (i x : Nat) (hx : Range P i x) : {y : Nat // Pair P i x y} :=
  ⟨Classical.choose (L.extend i x hx), Classical.choose_spec (L.extend i x hx)⟩

noncomputable def tailState {P : Params} (L : Laws P) (i x : Nat) (hx : Range P i x) : (n : Nat) → {y : Nat // Range P (i+n) y}
  | 0 => ⟨x, by simpa using hx⟩
  | n+1 =>
    let prev := tailState L i x hx n
    let next := successor L (i+n) prev.val prev.property
    ⟨next.val, by have h := next.property.2.1; simpa [Nat.add_assoc] using h⟩

noncomputable def tailVal {P : Params} (L : Laws P) (i x : Nat) (hx : Range P i x) (n : Nat) : Nat :=
  (tailState L i x hx n).val

theorem tail_step {P : Params} (L : Laws P) (i x : Nat) (hx : Range P i x) (n : Nat) :
    Pair P (i+n) (tailVal L i x hx n) (tailVal L i x hx (n+1)) := by
  exact (successor L (i+n) (tailState L i x hx n).val (tailState L i x hx n).property).property

noncomputable def patchStep {P : Params} (L : Laws P) (q : Run P) (i y : Nat)
    (hy : Pair P i (q.state i) y) : Run P where
  state := fun j => if j≤i then q.state j else tailVal L (i+1) y hy.2.1 (j-(i+1))
  step := by
    intro j
    by_cases h : j < i
    · have h1 : j≤i := by omega
      have h2 : j+1≤i := by omega
      simp only [ite_eq_left h1, ite_eq_left h2]
      exact q.step j
    · by_cases he : j=i
      · subst j
        have hi : ¬ i+1≤i := by omega
        simp only [Nat.le_refl,ite_eq_left,ite_eq_right hi,Nat.sub_self]
        exact hy
      · have hj : ¬ j≤i := by omega
        have hj1 : ¬ j+1≤i := by omega
        simp only [ite_eq_right hj, ite_eq_right hj1]
        have e1 : i+1+(j-(i+1))=j := by omega
        have e2 : j+1-(i+1)=(j-(i+1))+1 := by omega
        rw [e2]
        have hs := tail_step L (i+1) y hy.2.1 (j-(i+1))
        rw [e1] at hs
        exact hs

theorem patchStep_prefix {P : Params} (L : Laws P) (q : Run P) (i y : Nat)
    (hy : Pair P i (q.state i) y) (j : Nat) (hj : j≤i) :
    (patchStep L q i y hy).state j=q.state j := by simp [patchStep,hj]

theorem patchStep_next {P : Params} (L : Laws P) (q : Run P) (i y : Nat)
    (hy : Pair P i (q.state i) y) : (patchStep L q i y hy).state (i+1)=y := by
  simp only [patchStep,ite_eq_right (show ¬ i+1≤i by omega),Nat.sub_self]
  rfl

-- Embed any finite clearing path after an existing prefix; the chosen
-- extension is again a globally feasible run and preserves all old states.
theorem install_path {P : Params} (L : Laws P) {i x n z D : Nat}
    (p : Path P i x n z D) (q : Run P) (hq : q.state i=x) :
    ∃ r : Run P, (∀ j, j≤i → r.state j=q.state j) ∧ r.state (i+n)=z ∧ deaths r i n=D := by
  induction p generalizing q with
  | nil i x hx =>
    exact ⟨q,fun _ _ => rfl,by simpa using hq,rfl⟩
  | @cons i x y n z D hstep p ih =>
    have hp : Pair P i (q.state i) y := by simpa only [hq] using hstep
    let q' := patchStep L q i y hp
    have hq' : q'.state (i+1)=y := patchStep_next L q i y hp
    obtain ⟨r,hr,hz,hd⟩ := ih q' hq'
    have hprefix : ∀ j, j≤i → r.state j=q.state j := by
      intro j hj
      exact (hr j (by omega)).trans (patchStep_prefix L q i y hp j hj)
    have hri := (hprefix i (by omega)).trans hq
    have hry := (hr (i+1) (by omega)).trans hq'
    refine ⟨r,hprefix,?_,?_⟩
    · have e : i+(n+1)=i+1+n := by omega
      rwa [e]
    · simp only [deaths,hri,hry,hd]

theorem clear_positive {P : Params} (L : Laws P) (i x : Nat) (h : Clear P i x x) :
    ∃ n z D, 0<n ∧ Path P i x n z D ∧ x≤D := by
  obtain ⟨n,z,D,hp,hD⟩ := h
  cases n with
  | succ n => exact ⟨n+1,z,D,by omega,hp,hD⟩
  | zero =>
    cases hp with
    | nil i x hx =>
      obtain ⟨y,hy⟩ := L.extend i x hx
      exact ⟨1,y,P.d i x y,by omega,by simpa using Path.cons hy (Path.nil (i+1) y hy.2.1),by omega⟩

structure Checkpoint (P : Params) (k : Nat) where
  run : Run P
  boundary : Nat
  large : k≤boundary

def Follow {P : Params} {k : Nat} (s : Checkpoint P k) (t : Checkpoint P (k+1)) : Prop :=
  s.boundary<t.boundary ∧
  (∀ j, j≤s.boundary → t.run.state j=s.run.state j) ∧
  s.run.state s.boundary≤deaths t.run s.boundary (t.boundary-s.boundary)

theorem extend_checkpoint {P : Params} (L : Laws P)
    (clear : ∀ i x, Range P i x → Clear P i x x) (k : Nat) (s : Checkpoint P k) :
    ∃ t : Checkpoint P (k+1), Follow s t := by
  obtain ⟨n,z,D,hn,hp,hD⟩ := clear_positive L s.boundary (s.run.state s.boundary)
    (clear _ _ (s.run.step s.boundary).1)
  obtain ⟨r,hr,hz,hd⟩ := install_path L hp s.run rfl
  let t : Checkpoint P (k+1) := ⟨r,s.boundary+n,by have h:=s.large; omega⟩
  refine ⟨t,⟨by dsimp [t]; omega,hr,?_⟩⟩
  dsimp [t]
  rw [show s.boundary+n-s.boundary=n by omega,hd]
  exact hD

noncomputable def checkpoints {P : Params} (L : Laws P)
    (clear : ∀ i x, Range P i x → Clear P i x x) (q : Run P) : (k : Nat) → Checkpoint P k
  | 0 => ⟨q,0,by omega⟩
  | k+1 => Classical.choose (extend_checkpoint L clear k (checkpoints L clear q k))

theorem checkpoints_follow {P : Params} (L : Laws P)
    (clear : ∀ i x, Range P i x → Clear P i x x) (q : Run P) (k : Nat) :
    Follow (checkpoints L clear q k) (checkpoints L clear q (k+1)) :=
  Classical.choose_spec (extend_checkpoint L clear k (checkpoints L clear q k))

theorem checkpoints_mono {P : Params} (L : Laws P)
    (clear : ∀ i x, Range P i x → Clear P i x x) (q : Run P) (k l : Nat) (h : k≤l) :
    (checkpoints L clear q k).boundary≤(checkpoints L clear q l).boundary := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    first | exact Nat.le_refl _ | rfl
  | succ l ih =>
    by_cases he : k=l+1
    · subst k
      first | exact Nat.le_refl _ | rfl
    · have h1 := ih (by omega)
      have h2 := (checkpoints_follow L clear q l).1
      omega

theorem checkpoints_agree {P : Params} (L : Laws P)
    (clear : ∀ i x, Range P i x → Clear P i x x) (q : Run P) (k l j : Nat) (h : k≤l)
    (hj : j≤(checkpoints L clear q k).boundary) :
    (checkpoints L clear q l).run.state j=(checkpoints L clear q k).run.state j := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    first | exact Nat.le_refl _ | rfl
  | succ l ih =>
    by_cases he : k=l+1
    · subst k
      first | exact Nat.le_refl _ | rfl
    · have hkl : k≤l := by omega
      have hm := checkpoints_mono L clear q k l hkl
      have hs := (checkpoints_follow L clear q l).2.1 j (by omega)
      exact hs.trans (ih hkl)

theorem deaths_agree {P : Params} (q r : Run P) (i n : Nat)
    (h : ∀ j, i≤j → j≤i+n → q.state j=r.state j) : deaths q i n=deaths r i n := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    simp only [deaths]
    rw [h i (by omega) (by omega),h (i+1) (by omega) (by omega),ih (i+1) (fun j hj hj' => h j (by omega) (by omega))]

theorem deaths_add {P : Params} (q : Run P) (i n m : Nat) :
    deaths q i (n+m)=deaths q i n+deaths q (i+n) m := by
  induction n generalizing i with
  | zero => simp [deaths]
  | succ n ih =>
    have e : n+1+m=(n+m)+1 := by omega
    rw [e]
    simp only [deaths, ih (i+1)]
    have e' : i+1+n=i+(n+1) := by omega
    rw [e']
    omega

theorem conservation_interval {P : Params} (L : Laws P) (q : Run P) (i n : Nat) :
    q.state i≤deaths q i n+q.state (i+n) := by
  induction n generalizing i with
  | zero => simp [deaths]
  | succ n ih =>
    have h1 := L.conserve i _ _ (q.step i)
    have h2 := ih (i+1)
    have e : i+1+n=i+(n+1) := by omega
    simp only [deaths]
    rw [e] at h2
    omega

-- Full infinite selection: a finite clearing path from every viable state
-- gives a single run clearing each boundary. No bounded-width assumption.
theorem infinite_clear_select {P : Params} (L : Laws P)
    (clear : ∀ i x, Range P i x → Clear P i x x) (q : Run P) :
    ∃ r : Run P, ∀ i, ∃ n, r.state i≤deaths r i n := by
  let r : Run P := {
    state := fun i => (checkpoints L clear q (i+1)).run.state i
    step := by
      intro i
      have h := (checkpoints L clear q (i+1)).large
      have he := (checkpoints_follow L clear q (i+1)).2.1 (i+1) h
      rw [he]
      exact (checkpoints L clear q (i+1)).run.step i
  }
  have hagree : ∀ k j, j≤(checkpoints L clear q k).boundary → r.state j=(checkpoints L clear q k).run.state j := by
    intro k j hj
    change (checkpoints L clear q (j+1)).run.state j=(checkpoints L clear q k).run.state j
    by_cases hk : k≤j+1
    · exact checkpoints_agree L clear q k (j+1) j hk hj
    · have h := (checkpoints L clear q (j+1)).large
      exact (checkpoints_agree L clear q (j+1) k j (by omega) (by omega)).symm
  refine ⟨r,?_⟩
  intro i
  let a := (checkpoints L clear q i).boundary
  let b := (checkpoints L clear q (i+1)).boundary
  have ha : i≤a := (checkpoints L clear q i).large
  have hb : a<b := (checkpoints_follow L clear q i).1
  have hc := (checkpoints_follow L clear q i).2.2
  change (checkpoints L clear q i).run.state a≤deaths (checkpoints L clear q (i+1)).run a (b-a) at hc
  have e1 : r.state a=(checkpoints L clear q i).run.state a := hagree i a (by omega)
  have e2 : deaths r a (b-a)=deaths (checkpoints L clear q (i+1)).run a (b-a) := by
    apply deaths_agree
    intro j _ hj
    exact hagree (i+1) j (by omega)
  have hcon := conservation_interval L r i (a-i)
  rw [show i+(a-i)=a by omega] at hcon
  have hadd := deaths_add r i (a-i) (b-a)
  rw [show i+(a-i)=a by omega] at hadd
  refine ⟨(a-i)+(b-a),?_⟩
  omega

-- Either caps diverge on every tail or some tail is identically zero.
theorem bounded_caps_zero {P : Params} (i B : Nat) (h : ∀ n, caps P i n≤B) :
    ∃ N, ∀ j, N≤j → P.cap j=0 := by
  induction B generalizing i with
  | zero =>
    refine ⟨i,?_⟩
    intro j hj
    have h0 := h (j-i+1)
    have aux : ∀ k n, P.cap (k+n)≤caps P k (n+1) := by
      intro k n
      induction n generalizing k with
      | zero => simp [caps]
      | succ n ih =>
        have hz := ih (k+1)
        have e : k+1+n=k+(n+1) := by omega
        rw [e] at hz
        change P.cap (k+(n+1)) ≤ P.cap k+caps P (k+1) (n+1)
        omega
    have h1 := aux i (j-i)
    rw [show i+(j-i)=j by omega] at h1
    omega
  | succ B ih =>
    by_cases hsmall : ∀ n, caps P i n≤B
    · exact ih i hsmall
    · have hfound : ∃ n, B+1≤caps P i n := by
        apply Classical.byContradiction
        intro hn
        apply hsmall
        intro n
        apply Classical.byContradiction
        intro hneg
        exact hn ⟨n,by omega⟩
      obtain ⟨n,hn⟩ := hfound
      have caps_add : ∀ k n m, caps P k (n+m)=caps P k n+caps P (k+n) m := by
        intro k n m
        induction n generalizing k with
        | zero => simp [caps]
        | succ n ih' =>
          rw [show n+1+m=n+m+1 by omega]
          simp only [caps,ih' (k+1)]
          rw [show k+1+n=k+(n+1) by omega]
          omega
      have hzero : ∀ m, caps P (i+n) m≤B := by
        intro m
        have h1 := h (n+m)
        rw [caps_add i n m] at h1
        omega
      exact ih (i+n) hzero

theorem caps_zero_deaths {P : Params} (L : Laws P) (q : Run P) (i n : Nat)
    (h : ∀ j, i≤j → P.cap j=0) : deaths q i n=0 := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    have hcap := h i (by omega)
    have hp := q.step i
    have h1 := hp.2.2.2.1
    have h2 := hp.2.2.2.2
    have hu := L.upper i _ _ hp
    have hd : P.d i (q.state i) (q.state (i+1))=0 := by omega
    simp only [deaths,hd,Nat.zero_add]
    exact ih (i+1) (fun j hj => h j (by omega))

theorem tail_zero_state {P : Params} (q : Run P) (N : Nat) (hc : ∀ j, N≤j → P.cap j=0)
    (hs : q.state N=0) : ∀ j, N≤j → q.state j=0 := by
  intro j hj
  have h : ∀ n, q.state (N+n)=0 := by
    intro n
    induction n with
    | zero => simpa using hs
    | succ n ih =>
      have hp := q.step (N+n)
      have h1 := hp.2.2.2.1
      have h2 := hp.2.2.2.2
      have h0 := hc (N+n) (by omega)
      rw [show N+(n+1)=N+n+1 by omega]
      omega
  simpa only [show N+(j-N)=j by omega] using h (j-N)

-- Complete abstract safe-saturation liveness, including the bounded-cap case.
theorem safe_chase_liveness {P : Params} (L : Laws P)
    (safe : ∀ N, ∃ q : Run P, ∀ j, j≤N → ∃ m, q.state j≤deaths q j m) :
    ∃ r : Run P, (∀ i, ∃ n, r.state i≤deaths r i n) ∨ (∃ N, ∀ j, N≤j → r.state j=0) := by
  classical
  by_cases hu : ∀ i B, ∃ n, B≤caps P i n
  · obtain ⟨q,_⟩ := safe 0
    obtain ⟨r,hr⟩ := infinite_clear_select L (clear_from_safe L hu safe) q
    exact ⟨r,Or.inl hr⟩
  · have hb : ∃ i B, ∀ n, caps P i n≤B := by
      apply Classical.byContradiction
      intro h
      apply hu
      intro i B
      apply Classical.byContradiction
      intro h'
      apply h
      exact ⟨i,B,fun n => by
        apply Classical.byContradiction
        intro hn
        exact h' ⟨n,by omega⟩⟩
    obtain ⟨i,B,hB⟩ := hb
    obtain ⟨N,hN⟩ := bounded_caps_zero i B hB
    obtain ⟨q,hq⟩ := safe N
    obtain ⟨m,hm⟩ := hq N (by omega)
    have hd := caps_zero_deaths L q N m hN
    exact ⟨q,Or.inr ⟨N,tail_zero_state q N hN (by omega)⟩⟩

#print axioms tail_step
#print axioms install_path
#print axioms clear_positive
#print axioms infinite_clear_select
#print axioms bounded_caps_zero
#print axioms safe_chase_liveness

end K4Chase31
