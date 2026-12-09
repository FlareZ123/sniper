import Std
open Lean.Grind
namespace FK98
set_option linter.unusedSectionVars false
variable {F : Type} [Field F] [IsCharP F 2]

def Q : Nat → F → F
  | 0, x => x
  | m+1, x => (Q m x)^4

def S : Nat → F → F
  | 0, _ => 0
  | m+1, x => S m x + Q m x

theorem Q_add (m : Nat) (x y : F) : Q m (x+y)=Q m x+Q m y := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [Q, ih]; grind

theorem Q_mul (m : Nat) (x y : F) : Q m (x*y)=Q m x*Q m y := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [Q, ih]; grind

theorem Q_sq (m : Nat) (x : F) : Q m (x^2)=(Q m x)^2 := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [Q, ih]; grind

theorem Q_four (m : Nat) (x : F) : Q m (x^4)=(Q m x)^4 := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [Q, ih]

theorem Q_fix (m : Nat) (c : F) (hc : c^4=c) : Q m c=c := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [Q,ih,hc]

theorem S_add (m : Nat) (x y : F) : S m (x+y)=S m x+S m y := by
  induction m with
  | zero => simp only [S]; grind
  | succ m ih => simp only [S, ih, Q_add]; grind

theorem S_sq (m : Nat) (x : F) : S m (x^2)=(S m x)^2 := by
  induction m with
  | zero => simp only [S]; grind
  | succ m ih => simp only [S, ih, Q_sq]; grind

theorem S_four (m : Nat) (x : F) : S m (x^4)=(S m x)^4 := by
  induction m with
  | zero => simp only [S]; grind
  | succ m ih => simp only [S, ih, Q_four]; grind

theorem S_scale (m : Nat) (c x : F) (hc : c^4=c) : S m (c*x)=c*S m x := by
  induction m with
  | zero => simp only [S]; grind
  | succ m ih => simp only [S, ih, Q_mul, Q_fix m c hc]; grind

theorem S_tel (m : Nat) (x : F) : (S m x)^4+S m x=Q m x+x := by
  induction m with
  | zero => simp only [S,Q]; grind
  | succ m ih => simp only [S,Q]; grind

theorem S_one_even (n : Nat) : S (2*n) (1:F)=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : 2*(n+1)=2*n+1+1 := by omega
    rw [he]
    simp only [S, ih, Q_fix _ (1:F) (by grind)]
    grind

theorem Q_one (m : Nat) : Q m (1:F)=1 := Q_fix m 1 (by grind)

-- The two normalized half-trace formulas for c≠0; the c=0 branch is identical.
def L (m : Nat) (rev : Bool) (Y : F) : F :=
  let Z := Y^2+Y
  if rev then Y+S m (Z*Y) else Y+S m (Z*(Y+1))

theorem L_diff (m : Nat) (rev : Bool) (Y : F) (hy : Q m Y+Y=1) :
    (L m rev Y)^4+L m rev Y=(Y^2+Y)^2 := by
  have hz : Q m (Y^2+Y)=Y^2+Y := by
    rw [Q_add,Q_sq]; grind
  cases rev <;> simp only [L, Bool.false_eq_true, ite_false, ite_true]
  · have h := S_tel m ((Y^2+Y)*(Y+1))
    rw [Q_mul,hz,Q_add,Q_one] at h
    grind
  · have h := S_tel m ((Y^2+Y)*Y)
    rw [Q_mul,hz] at h
    grind

theorem Z_trace (m : Nat) (Y : F) (hy : Q m Y+Y=1) :
    (S m (Y^2+Y))^2+S m (Y^2+Y)=1 := by
  rw [← S_sq, ← S_add]
  have he : (Y^2+Y)^2+(Y^2+Y)=Y^4+Y := by grind
  rw [he,S_add,S_four,S_tel]
  exact hy

theorem L_trace (m : Nat) (rev : Bool) (Y : F) (hy : Q m Y+Y=1) :
    Q m (L m rev Y)+L m rev Y=(S m (Y^2+Y))^2 := by
  rw [← S_tel, ← S_four, ← S_add, L_diff _ _ _ hy, S_sq]
  -- S_tel rewrites the left side to the four-power telescoping form.

theorem L_reverse (m : Nat) (Y : F) : L m false Y = L m true Y + S m (Y^2+Y) := by
  simp only [L, Bool.false_eq_true, ite_false, ite_true]
  have he : (Y^2+Y)*(Y+1)=(Y^2+Y)*Y+(Y^2+Y) := by grind
  rw [he,S_add]; grind

theorem L_pair (m : Nat) (rev : Bool) (Y : F) (hy : Q m Y+Y=1) :
    L m rev (Y+1)+L m rev Y = (S m (Y^2+Y))^2 := by
  have hz : (Y+1)^2+(Y+1)=Y^2+Y := by grind
  have he : (Y^2+Y)*(Y+1)=(Y^2+Y)*Y+(Y^2+Y) := by grind
  have ht := Z_trace m Y hy
  cases rev <;> simp only [L,Bool.false_eq_true,ite_false,ite_true,hz]
  · have h : Y+1+1=Y := by grind
    rw [h,he,S_add]; grind
  · rw [he,S_add]; grind

theorem cross_true (m : Nat) (a Y₁ Y₂ : F)
    (ha : a^2+a=1) (h₁ : Q m Y₁+Y₁=1) (h₂ : Q m Y₂+Y₂=1)
    (hz : Y₂^2+Y₂=a*(Y₁^2+Y₁)) :
    let V := a*L m true Y₁+(a+1)*L m true Y₂
    V^2+V=1 := by
  let E := a*Y₁+(a+1)*Y₂
  let D := Y₁+Y₂
  let H := a*(Y₁^2+Y₁)*Y₁+(a+1)*(Y₂^2+Y₂)*Y₂
  have ha4 : a^4=a := by grind
  have hb4 : (a+1)^4=a+1 := by grind
  have he : E^2+E=D := by dsimp [E,D]; grind
  have hq : Q m E+E=1 := by
    dsimp [E]; rw [Q_add,Q_mul,Q_mul,Q_fix m a ha4,Q_fix m (a+1) hb4]; grind
  have hh : H=(E^4+E)*E^2 := by
    dsimp [H,E]; grind
  have hh2 : H^2+H=(E^3)^4+E^3 := by rw [hh]; grind
  have ht : S m (H^2+H)=(Q m (E^3))+E^3 := by
    rw [hh2,S_add,S_four,S_tel]
  have hc : Q m (E^3)=(Q m E)^3 := by
    have hh : E^3=E^2*E := by grind
    rw [hh,Q_mul,Q_sq]; grind
  rw [hc] at ht
  have ht2 : (S m H)^2+S m H=D+1 := by
    rw [← S_sq, ← S_add]; grind
  have hv : a*L m true Y₁+(a+1)*L m true Y₂=E+S m H := by
    have hh1 : a*(Y₁^2+Y₁)*Y₁=a*((Y₁^2+Y₁)*Y₁) := by grind
    have hh2 : (a+1)*(Y₂^2+Y₂)*Y₂=(a+1)*((Y₂^2+Y₂)*Y₂) := by grind
    simp only [L,ite_true,H,E,hh1,hh2,S_add,S_scale _ a _ ha4,S_scale _ (a+1) _ hb4]
    grind
  dsimp; rw [hv]; grind

theorem cross_both (m : Nat) (rev : Bool) (a Y₁ Y₂ : F)
    (ha : a^2+a=1) (h₁ : Q m Y₁+Y₁=1) (h₂ : Q m Y₂+Y₂=1)
    (hz : Y₂^2+Y₂=a*(Y₁^2+Y₁))
    (ht : a*(S m (Y₁^2+Y₁))^2=1) :
    let V := a*L m rev Y₁+(a+1)*L m rev Y₂
    V^2+V=1 := by
  have htrue := cross_true m a Y₁ Y₂ ha h₁ h₂ hz
  cases rev
  · have ha4 : a^4=a := by grind
    have htrace := Z_trace m Y₁ h₁
    have hs : S m (Y₁^2+Y₁)=a := by grind
    have ht2 : S m (Y₂^2+Y₂)=a*S m (Y₁^2+Y₁) := by rw [hz,S_scale m a _ ha4]
    have he : a*S m (Y₁^2+Y₁)+(a+1)*S m (Y₂^2+Y₂)=1 := by grind
    dsimp at htrue ⊢
    rw [L_reverse,L_reverse]; grind
  · exact htrue

-- Algebraic injectivity on the trace-nonzero normalized fibres.
theorem nonzero_inj (m : Nat) (rev : Bool) (c₁ c₂ Y₁ Y₂ : F)
    (hc₁ : c₁^4=c₁) (hc₂ : c₂^4=c₂) (hn₁ : c₁≠0) (hn₂ : c₂≠0)
    (hy₁ : Q m Y₁+Y₁=1) (hy₂ : Q m Y₂+Y₂=1)
    (h : c₁*L m rev Y₁=c₂*L m rev Y₂) : c₁*Y₁=c₂*Y₂ := by
  let s₁ := S m (Y₁^2+Y₁)
  let s₂ := S m (Y₂^2+Y₂)
  have hs₁ : s₁^2+s₁=1 := Z_trace m Y₁ hy₁
  have hs₂ : s₂^2+s₂=1 := Z_trace m Y₂ hy₂
  have hlt : c₁*s₁^2=c₂*s₂^2 := by
    have hq := congrArg (fun x => Q m x+x) h
    simp only [Q_mul,Q_fix m c₁ hc₁,Q_fix m c₂ hc₂] at hq
    have hl₁ := L_trace m rev Y₁ hy₁
    have hl₂ := L_trace m rev Y₂ hy₂
    change Q m (L m rev Y₁)+L m rev Y₁=s₁^2 at hl₁
    change Q m (L m rev Y₂)+L m rev Y₂=s₂^2 at hl₂
    grind
  have hzd : c₁*(Y₁^2+Y₁)^2=c₂*(Y₂^2+Y₂)^2 := by
    have hq := congrArg (fun x => x^4+x) h
    have hd₁ := L_diff m rev Y₁ hy₁
    have hd₂ := L_diff m rev Y₂ hy₂
    grind
  by_cases heq : c₁=c₂
  · have hz : Y₁^2+Y₁=Y₂^2+Y₂ := by
      have hh : ((Y₁^2+Y₁)+(Y₂^2+Y₂))^2=0 := by grind
      grind
    have hp : (Y₁+Y₂)*(Y₁+Y₂+1)=0 := by grind
    by_cases hY : Y₁=Y₂
    · grind
    · have hY' : Y₂=Y₁+1 := by grind
      have hpair := L_pair m rev Y₁ hy₁
      rw [← hY'] at hpair
      have hzero : (S m (Y₁^2+Y₁))^2=0 := by grind
      change s₁^2=0 at hzero
      grind
  · -- Divide both fibre labels by their common, nonzero output trace.
    let c := c₁*s₁^2
    have hcn : c≠0 := by dsimp [c]; grind
    have hc : c^4=c := by dsimp [c]; grind
    let a := c₁/c
    let b := c₂/c
    have ha_c : c*a=c₁ := by dsimp [a]; grind
    have hb_c : c*b=c₂ := by dsimp [b]; grind
    have han : a≠0 := by grind
    have hbn : b≠0 := by grind
    have hab : a≠b := by grind
    have ha4 : a^4=a := by grind
    have hb4 : b^4=b := by grind
    have ha_t : a*s₁^2=1 := by dsimp [c] at ha_c; grind
    have hb_t : b*s₂^2=1 := by dsimp [c] at hb_c; grind
    have ha : a^2+a=1 := by grind
    have hb : b^2+b=1 := by grind
    have hab1 : b=a+1 := by
      have hmul : (a+b)*(a+b+1)=0 := by grind
      grind
    have he : a*L m rev Y₁+(a+1)*L m rev Y₂=0 := by grind
    have hz0 : a*(Y₁^2+Y₁)^2=b*(Y₂^2+Y₂)^2 := by grind
    have hz : Y₂^2+Y₂=a*(Y₁^2+Y₁) := by
      have hsq : ((Y₂^2+Y₂)+a*(Y₁^2+Y₁))^2=0 := by grind
      grind
    have hbad := cross_both m rev a Y₁ Y₂ ha hy₁ hy₂ hz ha_t
    dsimp at hbad; rw [he] at hbad; grind

theorem Q_comm (n m : Nat) (x : F) : Q n (Q m x)=Q m (Q n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Q, Q_four, ih]

theorem Q_S (n m : Nat) (x : F) : Q n (S m x)=S m (Q n x) := by
  induction m with
  | zero =>
    simp only [S]
    induction n with
    | zero => rfl
    | succ n ih => simp only [Q,ih]; grind
  | succ m ih => rw [S,Q_add,ih,Q_comm n m,S]

def C (m : Nat) (y : F) : F := Q m y+y

def H (m : Nat) (rev : Bool) (y : F) : F :=
  let c := C m y
  if rev then y+c*(y+c)^3 else y+c+c*y^3

def M (m : Nat) (rev : Bool) (y : F) : F := y+S m (H m rev y)

def G (m : Nat) (rev : Bool) (x : F) : F := x+H m rev (S m x)

theorem C_fixed (m : Nat) (x : F) (hclose : Q m (Q m x)=x) :
    (C m (S m x))^4=C m (S m x) := by
  have ht := S_tel m x
  have hq := congrArg (Q m) ht
  rw [Q_add,Q_four,Q_add,hclose] at hq
  unfold C
  grind

theorem S_G (m : Nat) (rev : Bool) (x : F) : S m (G m rev x)=M m rev (S m x) := by
  unfold G M; rw [S_add]

theorem M_zero (m : Nat) (rev : Bool) (y : F) (hc : C m y=0) :
    M m rev y=y+S m y := by
  unfold M H; rw [hc]
  cases rev <;> simp only [Bool.false_eq_true,ite_true,ite_false,Semiring.zero_mul,Semiring.add_zero]

theorem M_zero_trace (m : Nat) (rev : Bool) (y : F) (hc : C m y=0) : C m (M m rev y)=0 := by
  rw [M_zero _ _ _ hc]
  have he : Q m y=y := by unfold C at hc; grind
  unfold C
  rw [Q_add,Q_S,he]; grind

theorem M_zero_inj (n : Nat) (rev : Bool) (y₁ y₂ : F)
    (h₁ : C (2*n) y₁=0) (h₂ : C (2*n) y₂=0)
    (he : M (2*n) rev y₁=M (2*n) rev y₂) : y₁=y₂ := by
  rw [M_zero _ _ _ h₁,M_zero _ _ _ h₂] at he
  let z := y₁+y₂
  have hz : Q (2*n) z=z := by dsimp [z]; rw [Q_add]; unfold C at h₁ h₂; grind
  have hs : S (2*n) z=z := by dsimp [z]; rw [S_add]; grind
  have hfix : z^4=z := by have ht := S_tel (2*n) z; grind
  have hz0 : S (2*n) z=0 := by
    have he : z*1=z := by grind
    have hh := S_scale (2*n) z 1 hfix
    rw [he,S_one_even] at hh
    grind
  grind

theorem M_normal (n : Nat) (rev : Bool) (c Y : F)
    (hc : c^4=c) (hn : c≠0) (hy : Q (2*n) Y+Y=1) :
    M (2*n) rev (c*Y)=c*L (2*n) rev Y := by
  have hC : C (2*n) (c*Y)=c := by unfold C; rw [Q_mul,Q_fix _ _ hc]; grind
  have h3 : c^3=1 := by grind
  have hH₁ : H (2*n) false (c*Y)=c*(1+(Y^2+Y)*(Y+1)) := by
    unfold H; simp only [hC,Bool.false_eq_true,ite_false]; grind
  have hH₂ : H (2*n) true (c*Y)=c*(1+(Y^2+Y)*Y) := by
    unfold H; simp only [hC,ite_true]; grind
  unfold M
  cases rev
  · rw [hH₁,S_scale _ _ _ hc,S_add,S_one_even]
    simp only [L,Bool.false_eq_true,ite_false]; grind
  · rw [hH₂,S_scale _ _ _ hc,S_add,S_one_even]
    simp only [L,ite_true]; grind

theorem norm_exists (m : Nat) (y : F) (hc : (C m y)^4=C m y) (hn : C m y≠0) :
    ∃ Y : F, C m y*Y=y ∧ Q m Y+Y=1 := by
  let c := C m y
  let Y := y/c
  have he : c*Y=y := by dsimp [Y]; grind
  have hf := congrArg (Q m) he
  rw [Q_mul,Q_fix _ _ hc] at hf
  have ht : Q m y+y=c := rfl
  exact ⟨Y,he,by grind⟩

theorem M_nonzero_trace (n : Nat) (rev : Bool) (y : F)
    (hc : (C (2*n) y)^4=C (2*n) y) (hn : C (2*n) y≠0) : C (2*n) (M (2*n) rev y)≠0 := by
  obtain ⟨Y,he,hy⟩ := norm_exists (2*n) y hc hn
  have hm := M_normal n rev (C (2*n) y) Y hc hn hy
  rw [he] at hm
  have ht := L_trace (2*n) rev Y hy
  have hZ := Z_trace (2*n) Y hy
  unfold C at ⊢
  rw [hm,Q_mul,Q_fix _ _ hc]; grind

theorem M_inj (n : Nat) (rev : Bool) (y₁ y₂ : F)
    (hc₁ : (C (2*n) y₁)^4=C (2*n) y₁) (hc₂ : (C (2*n) y₂)^4=C (2*n) y₂)
    (h : M (2*n) rev y₁=M (2*n) rev y₂) : y₁=y₂ := by
  by_cases hn₁ : C (2*n) y₁=0 <;> by_cases hn₂ : C (2*n) y₂=0
  · exact M_zero_inj n rev y₁ y₂ hn₁ hn₂ h
  · have h₁ := M_zero_trace (2*n) rev y₁ hn₁
    have h₂ := M_nonzero_trace n rev y₂ hc₂ hn₂
    rw [h] at h₁; exact False.elim (h₂ h₁)
  · have h₁ := M_nonzero_trace n rev y₁ hc₁ hn₁
    have h₂ := M_zero_trace (2*n) rev y₂ hn₂
    rw [h] at h₁; exact False.elim (h₁ h₂)
  · obtain ⟨Y₁,he₁,hy₁⟩ := norm_exists (2*n) y₁ hc₁ hn₁
    obtain ⟨Y₂,he₂,hy₂⟩ := norm_exists (2*n) y₂ hc₂ hn₂
    have hm₁ := M_normal n rev (C (2*n) y₁) Y₁ hc₁ hn₁ hy₁
    have hm₂ := M_normal n rev (C (2*n) y₂) Y₂ hc₂ hn₂ hy₂
    rw [he₁] at hm₁; rw [he₂] at hm₂
    rw [hm₁,hm₂] at h
    have he := nonzero_inj (2*n) rev (C (2*n) y₁) (C (2*n) y₂) Y₁ Y₂ hc₁ hc₂ hn₁ hn₂ hy₁ hy₂ h
    rwa [he₁,he₂] at he

theorem G_even_injective (n : Nat) (rev : Bool)
    (hclose : ∀ x : F, Q (2*n) (Q (2*n) x)=x) : Function.Injective (G (2*n) rev : F → F) := by
  intro x₁ x₂ h
  have hS := congrArg (S (2*n)) h
  rw [S_G,S_G] at hS
  have he := M_inj n rev (S (2*n) x₁) (S (2*n) x₂)
    (C_fixed (2*n) x₁ (hclose x₁)) (C_fixed (2*n) x₂ (hclose x₂)) hS
  unfold G at h; rw [he] at h; grind

theorem S_zero (m : Nat) : S m (0:F)=0 := by
  induction m with
  | zero => rfl
  | succ m ih => rw [S, ih, Q_fix m 0 (by grind)]; grind

theorem G_odd_collision (n : Nat) (rev : Bool) :
    G (2*n+1) rev (0:F)=G (2*n+1) rev 1 := by
  have hS : S (2*n+1) (1:F)=1 := by rw [S,S_one_even,Q_one]; grind
  have hC₀ : C (2*n+1) (0:F)=0 := by unfold C; rw [Q_fix _ 0 (by grind)]; grind
  have hC₁ : C (2*n+1) (1:F)=0 := by unfold C; rw [Q_one]; grind
  unfold G; rw [S_zero,hS]; unfold H
  rw [hC₀,hC₁]
  cases rev <;> simp only [Bool.false_eq_true,ite_false,ite_true] <;> grind

-- Literal source expressions, using the recursively defined S and Q.
theorem source_q61 (m : Nat) (x : F) :
    G m false x = x+Q m (S m x)+C m (S m x)*(S m x)^3 := by
  simp only [G,H,C,Bool.false_eq_true,ite_false]; grind

theorem source_q63 (m : Nat) (x : F) (hc : Q m (Q m x)=x) :
    G m true x = Q m (S (m+1) x)+C m (S m x)+C m (S m x)*(Q m (S m x))^3 := by
  simp only [G,H,C,ite_true,S,Q_add,hc]; grind

#print axioms G_even_injective
#print axioms G_odd_collision
#print axioms source_q61
#print axioms source_q63
end FK98
