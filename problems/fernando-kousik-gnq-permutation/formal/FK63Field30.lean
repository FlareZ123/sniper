import Std
open Lean.Grind
namespace FK63Field30
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
set_option maxRecDepth 10000
variable {F : Type} [Field F] [IsCharP F 2]

def fr : Nat → F → F
  | 0, x => x
  | n+1, x => (fr n x)^4

def sm : Nat → F → F
  | 0, _ => 0
  | n+1, x => sm n x + fr n x

theorem sqAdd (x y : F) : (x+y)^2=x^2+y^2 := by grind

theorem fourthAdd (x y : F) : (x+y)^4=x^4+y^4 := by grind

theorem frAdd (n : Nat) (x y : F) : fr n (x+y)=fr n x+fr n y := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [fr,ih]; exact fourthAdd _ _

theorem frMul (n : Nat) (x y : F) : fr n (x*y)=fr n x*fr n y := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [fr,ih]; grind

theorem frSq (n : Nat) (x : F) : fr n (x^2)=(fr n x)^2 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [fr,ih]; grind

theorem frFourth (n : Nat) (x : F) : fr n (x^4)=(fr n x)^4 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [fr,ih]

theorem frFixed (n : Nat) (x : F) (h : x^4=x) : fr n x=x := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [fr,ih] using h

theorem frOne (n : Nat) : fr n (1:F)=1 := frFixed n 1 (by grind)

theorem frZero (n : Nat) : fr n (0:F)=0 := frFixed n 0 (by grind)

theorem smAdd (n : Nat) (x y : F) : sm n (x+y)=sm n x+sm n y := by
  induction n with
  | zero => simp [sm]; grind
  | succ n ih => simp only [sm,ih,frAdd]; grind

theorem smScalar (n : Nat) (a x : F) (ha : a^4=a) : sm n (a*x)=a*sm n x := by
  induction n with
  | zero => simp [sm]; grind
  | succ n ih => simp only [sm,ih,frMul,frFixed n a ha]; grind

theorem smSq (n : Nat) (x : F) : sm n (x^2)=(sm n x)^2 := by
  induction n with
  | zero => simp [sm]; grind
  | succ n ih => simp only [sm,ih,frSq,sqAdd]

theorem smFourth (n : Nat) (x : F) : sm n (x^4)=(sm n x)^4 := by
  induction n with
  | zero => simp [sm]; grind
  | succ n ih => simp only [sm,ih,frFourth,fourthAdd]

theorem telescope (n : Nat) (x : F) : (sm n x)^4+sm n x=fr n x+x := by
  induction n with
  | zero => simp [sm,fr]; grind
  | succ n ih => simp only [sm,fr,fourthAdd]; grind

theorem commuteFrSm (m n : Nat) (x : F) : fr m (sm n x)=sm n (fr m x) := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [fr,ih,smFourth]

theorem smEvenOne (m : Nat) : sm (2*m) (1:F)=0 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have he : 2*(m+1)=2*m+1+1 := by omega
    rw [he]
    simp only [sm,frOne,ih]
    grind

def z (p : F) : F := p^2+p

def s (m : Nat) (p : F) : F := sm m (z p)

def J (m : Nat) (p : F) : F := p+sm m (z p*p)

theorem zFixed (m : Nat) (p : F) (hp : fr m p=p+1) : fr m (z p)=z p := by
  simp only [z,frAdd,frSq,hp]; grind

theorem zShift (p : F) : z (p+1)=z p := by unfold z; grind

theorem sRoot (m : Nat) (p : F) (hp : fr m p=p+1) : (s m p)^2+s m p=1 := by
  have hz : (z p)^2+z p=p^4+p := by unfold z; grind
  have h := congrArg (sm m) hz
  rw [smAdd,smSq,smAdd,smFourth,telescope,hp] at h
  unfold s
  grind

theorem JFourth (m : Nat) (p : F) (hp : fr m p=p+1) : (J m p)^4+J m p=(z p)^2 := by
  have h := telescope m (z p*p)
  rw [frMul,zFixed m p hp,hp] at h
  unfold J z at *
  grind

theorem JTrace (m : Nat) (p : F) (hp : fr m p=p+1) : fr m (J m p)+J m p=(s m p)^2 := by
  have h := sRoot m p hp
  unfold J
  rw [frAdd,hp,commuteFrSm,frMul,zFixed m p hp,hp]
  have he : z p*(p+1)=z p*p+z p := by grind
  rw [he,smAdd]
  unfold s at *
  grind

theorem JShift (m : Nat) (p : F) (hp : fr m p=p+1) : J m (p+1)+J m p=(s m p)^2 := by
  have h := sRoot m p hp
  unfold J
  rw [zShift]
  have he : z p*(p+1)=z p*p+z p := by grind
  rw [he,smAdd]
  unfold s at *
  grind


theorem JInject (m : Nat) (p r : F) (hp : fr m p=p+1) (hr : fr m r=r+1)
    (h : J m p=J m r) : p=r := by
  have h1 := JFourth m p hp
  have h2 := JFourth m r hr
  rw [h] at h1
  have hz : z p=z r := by grind
  have hpr : p=r ∨ r=p+1 := by unfold z at hz; grind
  rcases hpr with hpr|hpr
  · exact hpr
  · subst r
    have hs := JShift m p hp
    have hroot := sRoot m p hp
    grind

theorem absurdSum (e t : F) (ht : t^2+t=(e+1)^3+e^3) (hz : e+t=0) : False := by grind

theorem crossLabel (m : Nat) (a p r : F) (ha : a^2+a=1)
    (hp : fr m p=p+1) (hr : fr m r=r+1)
    (heq : a*J m p=a^2*J m r) : False := by
  have ha4 : a^4=a := by grind
  have ha24 : (a^2)^4=a^2 := by grind
  have hjp := JFourth m p hp
  have hjr := JFourth m r hr
  have hsq : a*(z p)^2=a^2*(z r)^2 := by grind
  have hz : z r=a*z p := by grind
  let E := a*p+a^2*r
  let D := p+r
  let H := a*z p*p+a^2*z r*r
  have he : E^2+E=D := by dsimp [E,D]; unfold z at hz; grind
  have hef : fr m E=E+1 := by
    dsimp [E]
    rw [frAdd,frMul,frMul,frFixed m a ha4,frFixed m (a^2) ha24,hp,hr]
    grind
  have he4 : E^4+E=a^2*z p := by dsimp [E]; unfold z at hz ⊢; grind
  have hH : H=(E^4+E)*E^2 := by
    rw [he4]; dsimp [H,E]; unfold z at hz ⊢; grind
  have hH2 : H^2+H=(E^3)^4+E^3 := by rw [hH]; grind
  have hS : (sm m H)^2+sm m H=fr m (E^3)+E^3 := by
    calc
      _ = sm m (H^2+H) := by rw [smAdd m (H^2) H,smSq m H]
      _ = sm m ((E^3)^4+E^3) := congrArg (sm m) hH2
      _ = (sm m (E^3))^4+sm m (E^3) := by rw [smAdd,smFourth]
      _ = _ := telescope m (E^3)
  have hecube : E^3=E^2*E := by grind
  have hfrcube : fr m (E^3)=(E+1)^3 := by
    rw [hecube,frMul,frSq,hef]; grind
  have hsum : sm m H=a*sm m (z p*p)+a^2*sm m (z r*r) := by
    have h1 : H=a*(z p*p)+a^2*(z r*r) := by simp only [H,Semiring.mul_assoc]
    rw [h1,smAdd m (a*(z p*p)) (a^2*(z r*r)),smScalar m a _ ha4,smScalar m (a^2) _ ha24]
  have hV : E+sm m H=0 := by
    rw [hsum]; dsimp [E]; unfold J at heq; clear hS hfrcube hH hH2 hsq hz he4 hjp hjr; grind
  rw [hfrcube] at hS
  exact absurdSum E (sm m H) hS hV


theorem normalizeLabels (c d x y a b : F) (hc : c≠0) (hd : d≠0)
    (ha : a^2+a=1) (hb : b^2+b=1) (h1 : c*x=d*y) (h2 : c*a^2=d*b^2) :
    a*x=b*y ∧ c*b=d*a := by grind

theorem scaledJInject (m : Nat) (c d p r : F) (hc : c≠0) (hd : d≠0)
    (hc4 : c^4=c) (hd4 : d^4=d) (hp : fr m p=p+1) (hr : fr m r=r+1)
    (heq : c*J m p=d*J m r) : c=d ∧ p=r := by
  have ht := congrArg (fun w => fr m w+w) heq
  change fr m (c*J m p)+c*J m p=fr m (d*J m r)+d*J m r at ht
  rw [frMul,frMul,frFixed m c hc4,frFixed m d hd4] at ht
  have h1 := JTrace m p hp
  have h2 := JTrace m r hr
  have ht2 : c*(s m p)^2=d*(s m r)^2 := by grind
  have hsp := sRoot m p hp
  have hsr := sRoot m r hr
  obtain ⟨hn,hs⟩ := normalizeLabels c d (J m p) (J m r) (s m p) (s m r) hc hd hsp hsr heq ht2
  have hcases : s m r=s m p ∨ s m r=(s m p)^2 := by grind
  rcases hcases with hsame|hother
  · have hcd : c=d := by grind
    have hj : J m p=J m r := by grind
    exact ⟨hcd,JInject m p r hp hr hj⟩
  · rw [hother] at hn
    exact False.elim (crossLabel m (s m p) p r hsp hp hr hn)

def label (m : Nat) (y : F) : F := fr m y+y

def induced (m : Nat) (y : F) : F := y+sm m (y+label m y*(y+label m y)^3)

def Kmap (m : Nat) (y : F) : F := y+sm m y

theorem KmapFixed (m : Nat) (y : F) (hy : fr m y=y) : fr m (Kmap m y)=Kmap m y := by
  unfold Kmap; rw [frAdd,commuteFrSm,hy]

theorem KmapInvol (m : Nat) (y : F) (hy : fr (2*m) y=y) :
    Kmap (2*m) (Kmap (2*m) y)=y := by
  have ht := telescope (2*m) y
  have hs : (sm (2*m) y)^4=sm (2*m) y := by grind
  have h := smScalar (2*m) (sm (2*m) y) 1 hs
  rw [smEvenOne] at h
  have hz : sm (2*m) (sm (2*m) y)=0 := by
    rw [Semiring.mul_one,Semiring.mul_zero] at h; exact h
  unfold Kmap
  rw [smAdd (2*m) y (sm (2*m) y),hz]
  grind

theorem zeroLabel (m : Nat) (y : F) (hy : label m y=0) : induced m y=Kmap m y := by
  unfold induced; rw [hy]; simp [Kmap]; grind

theorem scaleH (c p : F) (hc : c^4=c) : c*p+c*(c*p+c)^3=c*(1+z p*p) := by
  unfold z; grind

theorem scaledInduced (m : Nat) (c p : F) (hc4 : c^4=c) (hp : fr (2*m) p=p+1) :
    induced (2*m) (c*p)=c*J (2*m) p := by
  have hlabel : label (2*m) (c*p)=c := by
    unfold label; rw [frMul,frFixed (2*m) c hc4,hp]; grind
  unfold induced
  rw [hlabel,scaleH c p hc4,smScalar (2*m) c _ hc4,smAdd (2*m) 1 (z p*p),smEvenOne]
  unfold J
  grind

theorem normalizedInput (m : Nat) (y : F) (hc : label (2*m) y≠0)
    (hc4 : (label (2*m) y)^4=label (2*m) y) :
    ∃ p : F, fr (2*m) p=p+1 ∧ y=label (2*m) y*p ∧ induced (2*m) y=label (2*m) y*J (2*m) p := by
  let c := label (2*m) y
  let p := y/c
  have hcp : c*p=y := by dsimp [p]; grind
  have hf : fr (2*m) y=y+c := by dsimp [c,label]; grind
  have h := congrArg (fr (2*m)) hcp
  rw [frMul,frFixed (2*m) c hc4,hf] at h
  have hp : fr (2*m) p=p+1 := by grind
  have hm := scaledInduced m c p hc4 hp
  rw [hcp] at hm
  exact ⟨p,hp,hcp.symm,hm⟩

theorem nonzeroOutputLabel (m : Nat) (c p : F) (hc : c≠0) (hc4 : c^4=c)
    (hp : fr (2*m) p=p+1) : label (2*m) (c*J (2*m) p)≠0 := by
  unfold label
  rw [frMul,frFixed (2*m) c hc4]
  have ht := JTrace (2*m) p hp
  have hs := sRoot (2*m) p hp
  grind

theorem positiveCore (m : Nat) (x y : F)
    (hx4 : (label (2*m) x)^4=label (2*m) x)
    (hy4 : (label (2*m) y)^4=label (2*m) y)
    (h : induced (2*m) x=induced (2*m) y) : x=y := by
  by_cases hx : label (2*m) x=0
  · have hxf : fr (2*m) x=x := by unfold label at hx; grind
    rw [zeroLabel (2*m) x hx] at h
    by_cases hy : label (2*m) y=0
    · have hyf : fr (2*m) y=y := by unfold label at hy; grind
      rw [zeroLabel (2*m) y hy] at h
      have hh := congrArg (Kmap (2*m)) h
      rw [KmapInvol m x hxf,KmapInvol m y hyf] at hh
      exact hh
    · obtain ⟨p,hp,_,hmy⟩ := normalizedInput m y hy hy4
      rw [hmy] at h
      have hzero : label (2*m) (Kmap (2*m) x)=0 := by unfold label; rw [KmapFixed (2*m) x hxf]; grind
      rw [h] at hzero
      exact False.elim (nonzeroOutputLabel m (label (2*m) y) p hy hy4 hp hzero)
  · obtain ⟨p,hp,hxp,hmx⟩ := normalizedInput m x hx hx4
    rw [hmx] at h
    by_cases hy : label (2*m) y=0
    · have hyf : fr (2*m) y=y := by unfold label at hy; grind
      rw [zeroLabel (2*m) y hy] at h
      have hzero : label (2*m) (Kmap (2*m) y)=0 := by unfold label; rw [KmapFixed (2*m) y hyf]; grind
      rw [←h] at hzero
      exact False.elim (nonzeroOutputLabel m (label (2*m) x) p hx hx4 hp hzero)
    · obtain ⟨r,hr,hyr,hmy⟩ := normalizedInput m y hy hy4
      rw [hmy] at h
      obtain ⟨hc,he⟩ := scaledJInject (2*m) (label (2*m) x) (label (2*m) y) p r hx hy hx4 hy4 hp hr h
      calc
        x = label (2*m) x*p := hxp
        _ = label (2*m) y*r := by rw [hc,he]
        _ = y := hyr.symm

end FK63Field30
#print axioms FK63Field30.telescope
#print axioms FK63Field30.smEvenOne
#print axioms FK63Field30.sRoot
#print axioms FK63Field30.JFourth
#print axioms FK63Field30.JTrace
#print axioms FK63Field30.JShift
#print axioms FK63Field30.JInject
#print axioms FK63Field30.crossLabel

#print axioms FK63Field30.scaledJInject
#print axioms FK63Field30.KmapInvol
#print axioms FK63Field30.normalizedInput
#print axioms FK63Field30.positiveCore
