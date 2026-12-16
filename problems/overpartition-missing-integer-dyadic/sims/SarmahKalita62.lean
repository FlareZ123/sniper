import Std

/-! Independent verification of the signed triple transformation and its
    residue conditions. No Mathlib or external axioms. -/
namespace SarmahKalita62
set_option maxHeartbeats 1000000

structure Trip where
  u : Int
  a : Int
  b : Int
  deriving DecidableEq, Repr

def valid (N : Int) (t : Trip) : Prop :=
  0 < t.a ∧ 0 < t.b ∧ t.u*t.u + t.a*t.b = N

def d1 (t : Trip) := 2*t.u+t.a-t.b
def d2 (t : Trip) := 2*t.u-t.a+t.b

def alpha (t : Trip) : Trip := ⟨t.b-t.u, d1 t, t.b⟩
def beta (t : Trip) : Trip := ⟨t.u+t.a, t.a, -d1 t⟩
def betaInv (t : Trip) : Trip := ⟨t.u-t.a, t.a, d2 t⟩
def flip (t : Trip) : Trip := ⟨-t.u, t.b, t.a⟩
def negateU (t : Trip) : Trip := ⟨-t.u, t.a, t.b⟩

-- Equivalent filter without the integer division in the paper.
def f (x y z : Int) : Int :=
  if x%2=0 ∧ y%2=1 ∧ y*z%8=2 then x.sign else 0

def fOriginal (x y z : Int) : Int :=
  if x%2=0 ∧ y%2=1 ∧ z%2=0 ∧ y*(z/2)%4=1 then x.sign else 0

def g (t : Trip) : Int := f (t.b-2*t.u) (t.u+t.a) (2*t.u+2*t.a-t.b)
def h (t : Trip) : Int := f (t.a+t.b) t.u (t.a-t.b)

theorem odd_square_mod4 (x : Int) (hx : x % 2 = 1) : x*x%4=1 := by
  rw [Int.mul_emod]
  have h4 : x%4 = 1 ∨ x%4 = 3 := by omega
  rcases h4 with h4 | h4 <;> simp [h4]

theorem even_square_mod4 (x : Int) (hx : x%2=0) : x*x%4=0 := by
  rw [Int.mul_emod]
  have h4 : x%4 = 0 ∨ x%4=2 := by omega
  rcases h4 with h4 | h4 <;> simp [h4]

theorem sq_even_of_even (x : Int) (hx : x*x%2=0) : x%2=0 := by
  rw [Int.mul_emod] at hx
  have t : x%2=0 ∨ x%2=1 := by omega
  rcases t with t | t <;> simp_all

theorem odd_filter (y b : Int) (hy : y%2=1) : y*(2*y-b)%8=2 ↔ b%8=0 := by
  have hs : y*y%4=1 := odd_square_mod4 y hy
  have h1 : (2*(y*y))%8=2 := by omega
  have hr : y*(2*y-b)=2*(y*y)-y*b := by grind
  rw [hr, Int.sub_emod, h1, Int.mul_emod y b 8]
  have hh : y%8=1 ∨ y%8=3 ∨ y%8=5 ∨ y%8=7 := by omega
  rcases hh with hh | hh | hh | hh <;> rw [hh] <;> omega

theorem filter_equivalence (x y z : Int) : f x y z = fOriginal x y z := by
  unfold f fOriginal
  congr 1
  apply propext
  constructor
  · rintro ⟨hx,hy,hz⟩
    have hp : (y*z)%2=0 := by omega
    rw [Int.mul_emod, hy] at hp
    have ze : z%2=0 := by omega
    have z2 : z=2*(z/2) := by omega
    have eq : y*z=2*(y*(z/2)) := by calc
      y*z = y*(2*(z/2)) := congrArg (fun q => y*q) z2
      _ = 2*(y*(z/2)) := by grind
    rw [eq] at hz
    exact ⟨hx,hy,ze,by omega⟩
  · rintro ⟨hx,hy,hz,h4⟩
    have z2 : z=2*(z/2) := by omega
    have eq : y*z=2*(y*(z/2)) := by calc
      y*z = y*(2*(z/2)) := congrArg (fun q => y*q) z2
      _ = 2*(y*(z/2)) := by grind
    exact ⟨hx,hy,by rw [eq]; omega⟩

theorem f_anti (x y z : Int) : f (-x) y z = -f x y z := by
  have hx : (-x)%2=0 ↔ x%2=0 := by omega
  simp [f,Int.sign_neg]
  split <;> simp_all

theorem f_pairNeg (x y z : Int) : f x (-y) (-z) = f x y z := by
  have hy : (-y)%2=1 ↔ y%2=1 := by omega
  simp [f,Int.neg_mul_neg]

theorem alpha_valid (N : Int) (t : Trip) (ht : valid N t) (hd : 0<d1 t) :
    valid N (alpha t) ∧ 0<d1 (alpha t) ∧ alpha (alpha t)=t := by
  rcases t with ⟨u,a,b⟩
  simp [valid,alpha,d1] at *
  constructor
  · grind
  · constructor
    · omega
    · congr <;> omega

theorem alpha_weight (t : Trip) : g (alpha t) = -g t := by
  rcases t with ⟨u,a,b⟩
  simp [g,alpha,d1]
  have x : b-2*(b-u)= -(b-2*u) := by omega
  have y : b-u+(2*u+a-b)=u+a := by omega
  have z : 2*(b-u)+2*(2*u+a-b)-b=2*u+2*a-b := by omega
  rw [x,y,z,f_anti]

theorem beta_valid (N : Int) (t : Trip) (ht : valid N t) (hd : d1 t<0) :
    valid N (beta t) ∧ 0<d2 (beta t) ∧ betaInv (beta t)=t := by
  rcases t with ⟨u,a,b⟩
  simp [valid,beta,betaInv,d1,d2] at *
  constructor
  · grind
  · constructor
    · omega
    · congr <;> omega

theorem betaInv_valid (N : Int) (t : Trip) (ht : valid N t) (hd : 0<d2 t) :
    valid N (betaInv t) ∧ d1 (betaInv t)<0 ∧ beta (betaInv t)=t := by
  rcases t with ⟨u,a,b⟩
  simp [valid,beta,betaInv,d1,d2] at *
  constructor
  · grind
  · constructor
    · omega
    · congr <;> omega

theorem beta_weight (t : Trip) : h (beta t) = g t := by
  rcases t with ⟨u,a,b⟩
  simp [h,g,beta,d1]
  congr 1 <;> omega

theorem flip_valid (N : Int) (t : Trip) (ht : valid N t) :
    valid N (flip t) ∧ d2 (flip t) = -d2 t ∧ flip (flip t)=t := by
  rcases t with ⟨u,a,b⟩
  simp [valid,flip,d2] at *
  constructor
  · grind
  · omega

theorem flip_weight (t : Trip) : h (flip t) = h t := by
  rcases t with ⟨u,a,b⟩
  simp [h,flip]
  rw [show b+a=a+b by omega, show b-a=-(a-b) by omega, f_pairNeg]

theorem negateU_valid (N : Int) (t : Trip) (ht : valid N t) :
    valid N (negateU t) ∧ negateU (negateU t)=t := by
  rcases t with ⟨u,a,b⟩
  simp [valid,negateU] at *
  grind

-- Exact support of the transformed summand.
theorem g_support (N : Int) (t : Trip) (ht : valid N t) (hN : N%8=0) :
    g t = if t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0 then (t.b-2*t.u).sign else 0 := by
  rcases t with ⟨u,a,b⟩
  simp [g,f,valid] at *
  congr 1
  apply propext
  constructor
  · rintro ⟨hx,hy,hz⟩
    have hb : b%2=0 := by omega
    have hr : (u*u+a*b)%2=0 := by rw [ht.2.2]; omega
    rw [Int.add_emod, Int.mul_emod a b 2, hb] at hr
    have hu : u%2=0 := sq_even_of_even u (by omega)
    have ha : a%2=1 := by omega
    have e : 2*u+2*a-b=2*(u+a)-b := by omega
    rw [e] at hz
    exact ⟨hu,ha,(odd_filter (u+a) b hy).mp hz⟩
  · rintro ⟨hu,ha,hb⟩
    have hy : (u+a)%2=1 := by omega
    have e : 2*u+2*a-b=2*(u+a)-b := by omega
    exact ⟨by omega,hy,by rw [e]; exact (odd_filter (u+a) b hy).mpr hb⟩

-- Arithmetic identity used at both square boundaries.
theorem square_boundary1 (N : Int) (t : Trip) (ht : valid N t) (hd : d1 t=0) :
    (t.a+t.b)*(t.a+t.b)=4*N := by
  unfold valid at ht
  unfold d1 at hd
  have eq : (t.a+t.b)*(t.a+t.b) = 4*(t.u*t.u+t.a*t.b)+(t.a-t.b-2*t.u)*(t.a-t.b+2*t.u) := by grind
  rw [eq,ht.2.2]
  have : t.a-t.b+2*t.u=0 := by omega
  rw [this]; omega

theorem square_boundary2 (N : Int) (t : Trip) (ht : valid N t) (hd : d2 t=0) :
    (t.a+t.b)*(t.a+t.b)=4*N := by
  unfold valid at ht
  unfold d2 at hd
  have eq : (t.a+t.b)*(t.a+t.b) = 4*(t.u*t.u+t.a*t.b)+(t.a-t.b-2*t.u)*(t.a-t.b+2*t.u) := by grind
  rw [eq,ht.2.2]
  have : t.a-t.b-2*t.u=0 := by omega
  rw [this]; omega

-- Residue rule for odd u and opposite signed orientations.
theorem odd_orientations (u a b : Int) (hu : u%2=1) (hab : (a-b)%2=0)
    (hquot : ((a-b)/2)%2=1) (hs : 0<a+b) :
    f (a+b) u (a-b) + f (a+b) (-u) (a-b)=1 := by
  have hsum : (a+b)%2=0 := by omega
  have hun : (-u)%2=1 := by omega
  have hy : (u*((a-b)/2))%2=1 := by rw [Int.mul_emod,hu,hquot]; decide
  have hneg : (-u)*((a-b)/2)= -(u*((a-b)/2)) := by grind
  rw [filter_equivalence,filter_equivalence]
  simp only [fOriginal,hsum,hu,hun,hab,true_and,hneg,Int.sign_eq_one_of_pos hs]
  have he : (u*((a-b)/2))%4=1 ∨ (u*((a-b)/2))%4=3 := by omega
  rcases he with he | he
  · have hn : (-(u*((a-b)/2)))%4 = 3 := by omega
    simp [he,hn]
  · have hn : (-(u*((a-b)/2)))%4 = 1 := by omega
    simp [he,hn]

-- Square-free residual modulo four, and power-of-two recurrence skeleton.
theorem odd_residual (N u a b : Int) (hN : N%4=0) (hu : u%2=1)
    (ht : u*u+a*b=N) : (a*b)%4=3 := by
  have sq := odd_square_mod4 u hu
  have h : (u*u+a*b)%4=0 := by rw [ht]; exact hN
  rw [Int.add_emod,sq] at h
  omega

theorem two_squares_even (x y : Int) (hh : (x*x+y*y)%4=0) : x%2=0 ∧ y%2=0 := by
  rw [Int.add_emod] at hh
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hy : y%2=0 ∨ y%2=1 := by omega
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact ⟨hx,hy⟩
  · rw [even_square_mod4 x hx,odd_square_mod4 y hy] at hh; omega
  · rw [odd_square_mod4 x hx,even_square_mod4 y hy] at hh; omega
  · rw [odd_square_mod4 x hx,odd_square_mod4 y hy] at hh; omega

def target (n : Nat) : Int := if n%4=0 then 0 else if n%4=2 then 2 else 1

theorem target_step (n : Nat) :
    target (n+2) = (target n - 2 + 2*(if (n+2)%2=1 then 1 else 0))%4 := by
  have hh : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
  rcases hh with h0 | h1 | h2 | h3 <;> unfold target <;> omega

theorem all_dyadic (C : Nat → Int) (base2 : C 2 %4=2) (base3 : C 3 %4=1)
    (step : ∀ n : Nat, n>=2 → C (n+2)%4=(C n-2+2*(if (n+2)%2=1 then 1 else 0))%4) :
    ∀ n : Nat, n>=2 → C n%4=target n := by
  intro n hn
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h2 : n=2
    · subst n; simpa [target] using base2
    by_cases h3 : n=3
    · subst n; simpa [target] using base3
    have hge : n-2>=2 := by omega
    have hlt : n-2<n := by omega
    have hh := ih (n-2) hlt hge
    have hs := step (n-2) hge
    have ht := target_step (n-2)
    have eq : n-2+2=n := by omega
    rw [eq] at hs ht
    rw [hs,ht]
    omega

#print axioms filter_equivalence
#print axioms alpha_valid
#print axioms alpha_weight
#print axioms beta_valid
#print axioms betaInv_valid
#print axioms beta_weight
#print axioms flip_valid
#print axioms flip_weight
#print axioms negateU_valid
#print axioms g_support
#print axioms square_boundary1
#print axioms square_boundary2
#print axioms odd_orientations
#print axioms odd_residual
#print axioms two_squares_even
#print axioms target_step
#print axioms all_dyadic

-- A finite-sum transfer lemma: not an assumed counting principle.
def wsum {A : Type} (l : List A) (w : A → Int) : Int := (l.map w).sum

theorem wsum_congr {A : Type} (l : List A) (f g : A → Int)
    (h : ∀ a, a ∈ l → f a = g a) : wsum l f = wsum l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have he := h a (by simp)
    have hh : ∀ b, b ∈ l → f b = g b := by intro b hb; exact h b (by simp [hb])
    have hi := ih hh
    simp [wsum] at hi
    simp [wsum,he,hi]

theorem wsum_perm {A : Type} {l r : List A} (h : l.Perm r) (w : A → Int) :
    wsum l w=wsum r w := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [wsum] at *; omega
  | swap a b l => simp [wsum]; omega
  | trans _ _ i j => omega

theorem wsum_map {A B : Type} (l : List A) (f : A → B) (w : B → Int) :
    wsum (l.map f) w=wsum l (fun a => w (f a)) := by simp [wsum,List.map_map,Function.comp_def]

theorem wsum_neg {A : Type} (l : List A) (w : A → Int) :
    wsum l (fun a => -w a) = -wsum l w := by
  induction l with
  | nil => simp [wsum]
  | cons a l ih => simp [wsum] at *; omega

theorem wsum_add {A : Type} (l : List A) (f g : A → Int) :
    wsum l (fun a => f a+g a) = wsum l f+wsum l g := by
  induction l with
  | nil => simp [wsum]
  | cons a l ih => simp [wsum] at *; omega

theorem nodup_map_on {A B : Type} (l : List A) (f : A → B) (hn : l.Nodup)
    (hi : ∀ x, x∈l → ∀ y, y∈l → f x=f y → x=y) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons,List.nodup_cons]
    constructor
    · intro hm
      rcases List.mem_map.mp hm with ⟨b,hb,he⟩
      have eq := hi b (by simp [hb]) a (by simp) he
      exact hn.1 (eq ▸ hb)
    · exact ih hn.2 (by intro x hx y hy he; exact hi x (by simp [hx]) y (by simp [hy]) he)

theorem wsum_bij {A B : Type} (l : List A) (r : List B)
    (ln : l.Nodup) (rn : r.Nodup) (f : A → B) (inv : B → A)
    (hf : ∀ a, a∈l → f a∈r ∧ inv (f a)=a)
    (hi : ∀ b, b∈r → inv b∈l ∧ f (inv b)=b)
    (v : A → Int) (w : B → Int) (hw : ∀ a, a∈l → w (f a)=v a) :
    wsum l v=wsum r w := by
  have hn := nodup_map_on l f ln (by intro a ha b hb eq; have h := congrArg inv eq; rw [(hf a ha).2,(hf b hb).2] at h; exact h)
  have perm : (l.map f).Perm r := by
    apply (List.perm_ext_iff_of_nodup hn rn).mpr
    intro b
    constructor
    · intro hb
      rcases List.mem_map.mp hb with ⟨a,ha,eq⟩
      exact eq ▸ (hf a ha).1
    · intro hb
      exact List.mem_map.mpr ⟨inv b,(hi b hb).1,(hi b hb).2⟩
  calc
    wsum l v = wsum l (fun a => w (f a)) := wsum_congr l _ _ (by intro a ha; exact (hw a ha).symm)
    _ = wsum (l.map f) w := (wsum_map l f w).symm
    _ = wsum r w := wsum_perm perm w

def posPart (l : List Trip) (d : Trip → Int) := l.filter (fun t => decide (0<d t))
def negPart (l : List Trip) (d : Trip → Int) := l.filter (fun t => decide (d t<0))
def zeroPart (l : List Trip) (d : Trip → Int) := l.filter (fun t => decide (d t=0))

theorem split_sum (l : List Trip) (d w : Trip → Int) :
    wsum l w=wsum (posPart l d) w+wsum (negPart l d) w+wsum (zeroPart l d) w := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have hh : 0<d a ∨ d a<0 ∨ d a=0 := by omega
    rcases hh with hp | hn | hz
    · have hnotn : ¬d a<0 := by omega
      have hnotz : ¬d a=0 := by omega
      simp [wsum,posPart,negPart,zeroPart,hp,hnotn,hnotz] at *
      omega
    · have hnotp : ¬0<d a := by omega
      have hnotz : ¬d a=0 := by omega
      simp [wsum,posPart,negPart,zeroPart,hn,hnotp,hnotz] at *
      omega
    · simp [wsum,posPart,negPart,zeroPart,hz] at *
      omega

theorem pos_mem (l : List Trip) (d : Trip → Int) (t : Trip) :
    t∈posPart l d ↔ t∈l ∧ 0<d t := by simp [posPart]
theorem neg_mem (l : List Trip) (d : Trip → Int) (t : Trip) :
    t∈negPart l d ↔ t∈l ∧ d t<0 := by simp [negPart]
theorem zero_mem (l : List Trip) (d : Trip → Int) (t : Trip) :
    t∈zeroPart l d ↔ t∈l ∧ d t=0 := by simp [zeroPart]

theorem pos_nodup (l : List Trip) (d : Trip → Int) (h : l.Nodup) : (posPart l d).Nodup := by
  exact List.Pairwise.filter _ h

theorem neg_nodup (l : List Trip) (d : Trip → Int) (h : l.Nodup) : (negPart l d).Nodup := by
  exact List.Pairwise.filter _ h

-- The exact Liouville-type identity over ANY exhaustive no-duplicate list.
-- No analytic or numerical assumption about N occurs here.
theorem weighted_identity (N : Int) (l : List Trip) (hn : l.Nodup)
    (hc : ∀ t, t∈l ↔ valid N t) :
    2*wsum l g = wsum l h + 2*wsum (zeroPart l d1) g - wsum (zeroPart l d2) h := by
  have hA : ∀ t, t∈posPart l d1 → alpha t∈posPart l d1 ∧ alpha (alpha t)=t := by
    intro t ht
    obtain ⟨hm,hd⟩ := (pos_mem l d1 t).mp ht
    obtain ⟨hv,hd',he⟩ := alpha_valid N t ((hc t).mp hm) hd
    exact ⟨(pos_mem l d1 (alpha t)).mpr ⟨(hc _).mpr hv,hd'⟩,he⟩
  have hAs := wsum_bij (posPart l d1) (posPart l d1) (pos_nodup l d1 hn) (pos_nodup l d1 hn)
    alpha alpha hA hA (fun t => -g t) g (by intro t _; exact alpha_weight t)
  rw [wsum_neg] at hAs
  have hzero : wsum (posPart l d1) g=0 := by omega
  have hB : ∀ t, t∈negPart l d1 → beta t∈posPart l d2 ∧ betaInv (beta t)=t := by
    intro t ht
    obtain ⟨hm,hd⟩ := (neg_mem l d1 t).mp ht
    obtain ⟨hv,hd',he⟩ := beta_valid N t ((hc t).mp hm) hd
    exact ⟨(pos_mem l d2 (beta t)).mpr ⟨(hc _).mpr hv,hd'⟩,he⟩
  have hBi : ∀ t, t∈posPart l d2 → betaInv t∈negPart l d1 ∧ beta (betaInv t)=t := by
    intro t ht
    obtain ⟨hm,hd⟩ := (pos_mem l d2 t).mp ht
    obtain ⟨hv,hd',he⟩ := betaInv_valid N t ((hc t).mp hm) hd
    exact ⟨(neg_mem l d1 (betaInv t)).mpr ⟨(hc _).mpr hv,hd'⟩,he⟩
  have hBs := wsum_bij (negPart l d1) (posPart l d2) (neg_nodup l d1 hn) (pos_nodup l d2 hn)
    beta betaInv hB hBi g h (by intro t _; exact beta_weight t)
  have hF : ∀ t, t∈posPart l d2 → flip t∈negPart l d2 ∧ flip (flip t)=t := by
    intro t ht
    obtain ⟨hm,hd⟩ := (pos_mem l d2 t).mp ht
    obtain ⟨hv,hd',he⟩ := flip_valid N t ((hc t).mp hm)
    exact ⟨(neg_mem l d2 (flip t)).mpr ⟨(hc _).mpr hv,by omega⟩,he⟩
  have hFi : ∀ t, t∈negPart l d2 → flip t∈posPart l d2 ∧ flip (flip t)=t := by
    intro t ht
    obtain ⟨hm,hd⟩ := (neg_mem l d2 t).mp ht
    obtain ⟨hv,hd',he⟩ := flip_valid N t ((hc t).mp hm)
    exact ⟨(pos_mem l d2 (flip t)).mpr ⟨(hc _).mpr hv,by omega⟩,he⟩
  have hFs := wsum_bij (posPart l d2) (negPart l d2) (pos_nodup l d2 hn) (neg_nodup l d2 hn)
    flip flip hF hFi h h (by intro t _; exact flip_weight t)
  have h1 := split_sum l d1 g
  have h2 := split_sum l d2 h
  omega

#print axioms weighted_identity


-- The actual finite triple enumeration. The intentionally simple cubic list
-- is for a semantic theorem, not intended for evaluating large powers of two.
def rawTriples (N : Nat) : List Trip :=
  (List.range (2*N+1)).flatMap (fun (i:Nat) => (List.range (N+1)).flatMap (fun (a:Nat) =>
    (List.range (N+1)).map (fun (b:Nat) => ⟨(i:Int)-(N:Int),(a:Int),(b:Int)⟩)))

def triples (N : Nat) : List Trip :=
  (rawTriples N).filter (fun t => decide (0<t.a ∧ 0<t.b ∧ t.u*t.u+t.a*t.b=(N:Int)))

theorem raw_mem (N : Nat) (t : Trip) : t∈rawTriples N ↔
    -(N:Int)≤t.u ∧ t.u≤(N:Int) ∧ 0≤t.a ∧ t.a≤(N:Int) ∧ 0≤t.b ∧ t.b≤(N:Int) := by
  rcases t with ⟨u,a,b⟩
  simp only [rawTriples,List.mem_flatMap,List.mem_map,List.mem_range,Trip.mk.injEq]
  constructor
  · rintro ⟨i,hi,j,hj,k,hk,e1,e2,e3⟩
    omega
  · rintro ⟨hu,hu',ha,ha',hb,hb'⟩
    refine ⟨(u+(N:Int)).toNat,?_,a.toNat,?_,b.toNat,?_,?_,?_,?_⟩ <;> omega

theorem raw_nodup (N : Nat) : (rawTriples N).Nodup := by
  unfold rawTriples
  change List.Pairwise (fun x y : Trip => x≠y) _
  rw [List.pairwise_flatMap]
  constructor
  · intro i _
    rw [List.pairwise_flatMap]
    constructor
    · intro a _
      rw [List.pairwise_map]
      apply List.Pairwise.imp (l := List.range (N+1)) (R := fun x y : Nat => x≠y) _ List.nodup_range
      intro b c hne he
      exact hne (by have hh:=congrArg Trip.b he; simp at hh; omega)
    · apply List.Pairwise.imp (l := List.range (N+1)) (R := fun x y : Nat => x≠y) _ List.nodup_range
      intro a b hne x hx y hy he
      rcases List.mem_map.mp hx with ⟨c,_,rfl⟩
      rcases List.mem_map.mp hy with ⟨d,_,rfl⟩
      exact hne (by have hh:=congrArg Trip.a he; simp at hh; omega)
  · apply List.Pairwise.imp (l := List.range (2*N+1)) (R := fun x y : Nat => x≠y) _ List.nodup_range
    intro i j hne x hx y hy he
    rcases List.mem_flatMap.mp hx with ⟨a,_,hx'⟩
    rcases List.mem_map.mp hx' with ⟨b,_,rfl⟩
    rcases List.mem_flatMap.mp hy with ⟨c,_,hy'⟩
    rcases List.mem_map.mp hy' with ⟨d,_,rfl⟩
    exact hne (by have hh:=congrArg Trip.u he; simp at hh; omega)

theorem valid_bounds (N : Nat) (t : Trip) (hv : valid (N:Int) t) :
    -(N:Int)≤t.u ∧ t.u≤(N:Int) ∧ 0≤t.a ∧ t.a≤(N:Int) ∧ 0≤t.b ∧ t.b≤(N:Int) := by
  rcases t with ⟨u,a,b⟩
  simp [valid] at *
  obtain ⟨ha,hb,he⟩:=hv
  have huu : 0≤u*u := by
    have hh := Int.sq_nonneg u
    simpa [Int.pow_succ] using hh
  have hab : 0<a*b := Int.mul_pos ha hb
  have haa : a≤a*b := by simpa using Int.mul_le_mul_of_nonneg_left (show 1≤b by omega) (show 0≤a by omega)
  have hbb : b≤a*b := by simpa using Int.mul_le_mul_of_nonneg_right (show 1≤a by omega) (show 0≤b by omega)
  have hp : u≤(N:Int) := by
    by_cases hn : u≤(N:Int)
    · exact hn
    have h1 : 1≤u := by omega
    have h2 : u≤u*u := by simpa using Int.mul_le_mul_of_nonneg_left h1 (show 0≤u by omega)
    omega
  have hm : -(N:Int)≤u := by
    by_cases hn : -(N:Int)≤u
    · exact hn
    have h1 : 1≤-u := by omega
    have h2 : -u≤(-u)*(-u) := by simpa using Int.mul_le_mul_of_nonneg_left h1 (show 0≤-u by omega)
    rw [Int.neg_mul_neg] at h2
    omega
  omega

theorem triples_mem (N : Nat) (t : Trip) : t∈triples N ↔ valid (N:Int) t := by
  unfold triples
  rw [List.mem_filter]
  simp only [decide_eq_true_eq]
  constructor
  · exact fun h => h.2
  · intro hv
    exact ⟨(raw_mem N t).mpr (valid_bounds N t hv),hv⟩

theorem triples_nodup (N : Nat) : (triples N).Nodup := List.Pairwise.filter _ (raw_nodup N)

def positive (N : Nat) : List Trip := posPart (triples N) Trip.u

def oddPositive (N : Nat) : List Trip := (positive N).filter (fun t => decide (t.u%2=1))
def evenPositive (N : Nat) : List Trip := (positive N).filter (fun t => decide (t.u%2=0))

theorem positive_mem (N : Nat) (t : Trip) : t∈positive N ↔ valid (N:Int) t ∧ 0<t.u := by
  simp [positive,pos_mem,triples_mem]
theorem oddPositive_mem (N : Nat) (t : Trip) : t∈oddPositive N ↔ valid (N:Int) t ∧ 0<t.u ∧ t.u%2=1 := by
  simp [oddPositive,positive_mem,and_assoc]
theorem evenPositive_mem (N : Nat) (t : Trip) : t∈evenPositive N ↔ valid (N:Int) t ∧ 0<t.u ∧ t.u%2=0 := by
  simp [evenPositive,positive_mem,and_assoc]

theorem positive_nodup (N : Nat) : (positive N).Nodup := pos_nodup _ _ (triples_nodup N)
theorem oddPositive_nodup (N : Nat) : (oddPositive N).Nodup := List.Pairwise.filter _ (positive_nodup N)
theorem evenPositive_nodup (N : Nat) : (evenPositive N).Nodup := List.Pairwise.filter _ (positive_nodup N)

theorem wsum_filter {A : Type} (l : List A) (p : A → Bool) (w : A → Int) :
    wsum (l.filter p) w = wsum l (fun t => if p t then w t else 0) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases hp : p a <;> simp [wsum,hp] at * <;> omega

theorem wsum_ones {A : Type} (l : List A) : wsum l (fun _ => 1)= (l.length:Int) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [wsum] at *; omega

theorem wsum_zero {A : Type} (l : List A) : wsum l (fun _ => 0)=0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [wsum] at *; omega

theorem wsum_mod2 {A : Type} (l : List A) (f g : A → Int)
    (hc : ∀ t, t∈l → f t%2=g t%2) : wsum l f%2=wsum l g%2 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have he := hc a (by simp)
    have hh := ih (by intro t ht; exact hc t (by simp [ht]))
    simp [wsum] at *
    omega

theorem wsum_even {A : Type} (l : List A) (f : A → Int)
    (hc : ∀ t, t∈l → f t%2=0) : wsum l f%2=0 := by
  have hh := wsum_mod2 l f (fun _ => 0) (by intro t ht; simpa using hc t ht)
  rw [wsum_zero] at hh
  exact hh

-- All signed u pairings are an actual bijection of exhaustive lists.
theorem sign_pair_sum (N : Nat) (w : Trip → Int) :
    wsum (triples N) w = wsum (positive N) (fun t => w t+w (negateU t)) +
      wsum (zeroPart (triples N) Trip.u) w := by
  have hF : ∀ t, t∈positive N → negateU t∈negPart (triples N) Trip.u ∧ negateU (negateU t)=t := by
    intro t ht
    obtain ⟨hv,hu⟩ := (positive_mem N t).mp ht
    obtain ⟨hv',he⟩ := negateU_valid _ t hv
    exact ⟨(neg_mem _ _ _).mpr ⟨(triples_mem _ _).mpr hv',by simp [negateU]; omega⟩,he⟩
  have hI : ∀ t, t∈negPart (triples N) Trip.u → negateU t∈positive N ∧ negateU (negateU t)=t := by
    intro t ht
    obtain ⟨hm,hu⟩ := (neg_mem _ _ _).mp ht
    obtain ⟨hv',he⟩ := negateU_valid _ t ((triples_mem _ _).mp hm)
    exact ⟨(positive_mem _ _).mpr ⟨hv',by simp [negateU]; omega⟩,he⟩
  have hh := wsum_bij (positive N) (negPart (triples N) Trip.u) (positive_nodup N) (neg_nodup _ _ (triples_nodup N))
    negateU negateU hF hI (fun t => w (negateU t)) w (by intro _ _; rfl)
  have hsplit := split_sum (triples N) Trip.u w
  rw [wsum_add]
  unfold positive at hh ⊢
  omega

theorem factors_3_mod4 (a b : Int) (hab : (a*b)%4=3) :
    a%2=1 ∧ b%2=1 ∧ (a-b)%2=0 ∧ ((a-b)/2)%2=1 := by
  rw [Int.mul_emod] at hab
  have ha : a%4=0 ∨ a%4=1 ∨ a%4=2 ∨ a%4=3 := by omega
  have hb : b%4=0 ∨ b%4=1 ∨ b%4=2 ∨ b%4=3 := by omega
  rcases ha with ha|ha|ha|ha <;> rcases hb with hb|hb|hb|hb <;> rw [ha,hb] at hab <;> omega

theorem h_pair (N : Nat) (t : Trip) (hv : valid (N:Int) t) (hN : (N:Int)%4=0) :
    h t + h (negateU t) = if t.u%2=1 then 1 else 0 := by
  rcases t with ⟨u,a,b⟩
  have hv' : 0<a ∧ 0<b ∧ u*u+a*b=(N:Int) := hv
  by_cases hu : u%2=1
  · have hm := odd_residual (N:Int) u a b hN hu hv'.2.2
    obtain ⟨_,_,hd,hq⟩ := factors_3_mod4 a b hm
    simpa [h,negateU,hu] using odd_orientations u a b hu hd hq (by omega)
  · have hun : (-u)%2≠1 := by omega
    simp [h,negateU,f,hu]

def S (N : Nat) : Int := wsum (oddPositive N) (fun _ => 1)

theorem R_eq_S (N : Nat) (hN : (N:Int)%4=0) : wsum (triples N) h=S N := by
  have he : wsum (zeroPart (triples N) Trip.u) h=0 := by
    rw [wsum_congr _ h (fun _ => 0) (by intro t ht; have hz := ((zero_mem _ _ _).mp ht).2; simp [h,f,hz]),wsum_zero]
  rw [sign_pair_sum,he,Int.add_zero]
  unfold S oddPositive
  rw [wsum_filter]
  apply wsum_congr
  intro t ht
  have hv := ((positive_mem _ _).mp ht).1
  simpa using h_pair N t hv hN

theorem odd_factor_pow2 (n : Nat) (a b : Int) (ha : 0<a) (hb : 0<b) (hao : a%2=1) (he : a*b=(2:Int)^n) : a=1 := by
  induction n generalizing b with
  | zero =>
    simp at he
    have hh : a≤a*b := by simpa using Int.mul_le_mul_of_nonneg_left (show 1≤b by omega) (show 0≤a by omega)
    omega
  | succ n ih =>
    rw [Int.pow_succ] at he
    have hp : (a*b)%2=0 := by rw [he]; omega
    rw [Int.mul_emod,hao] at hp
    have hbe : b%2=0 := by omega
    have h2 : b=2*(b/2) := by omega
    have he' : a*(b/2)=(2:Int)^n := by
      have hh : a*b=2*(a*(b/2)) := by calc
        a*b=a*(2*(b/2)) := congrArg (fun z=>a*z) h2
        _=2*(a*(b/2)) := by grind
      omega
    exact ih (b/2) (by omega) he'

theorem pow2_div8 (n : Nat) (hn : n≥3) : ((2:Int)^n)%8=0 := by
  have hh : n=n-3+3 := by omega
  conv => lhs; lhs; rw [hh,Int.pow_add]
  simp

theorem no_dyadic_exception (n : Nat) (u a b : Int) (hu : 0<u) (ha : 0<a) (hao : a%2=1)
    (hb : b%8=0) (he : u*u+a*b=(2:Int)^n) : b≠2*u := by
  intro heq
  have hu4 : u%4=0 := by omega
  have hu2 : u=2*(u/2) := by omega
  have hprod : (u/2+a)*(2*u)=(2:Int)^n := by
    have hh : (u/2+a)*(2*u)=u*u+a*b := by
      calc
        (u/2+a)*(2*u)=(2*(u/2))*u+a*(2*u) := by grind
        _=u*u+a*b := by rw [←hu2,←heq]
    rw [hh,he]
  have h1 := odd_factor_pow2 n (u/2+a) (2*u) (by omega) (by omega) (by omega) hprod
  omega

#print axioms triples_mem
#print axioms triples_nodup
#print axioms sign_pair_sum
#print axioms R_eq_S
#print axioms odd_factor_pow2
#print axioms no_dyadic_exception


theorem sq_div8 (x : Int) (hx : x*x%8=0) : x%4=0 := by
  rw [Int.mul_emod] at hx
  have hh : x%8=0 ∨ x%8=1 ∨ x%8=2 ∨ x%8=3 ∨ x%8=4 ∨ x%8=5 ∨ x%8=6 ∨ x%8=7 := by omega
  rcases hh with hh|hh|hh|hh|hh|hh|hh|hh <;> rw [hh] at hx <;> omega

theorem g_boundary_zero (N : Nat) (t : Trip) (hv : valid (N:Int) t)
    (hN : (N:Int)%8=0) (hd : d1 t=0) : g t=0 := by
  rw [g_support _ _ hv hN]
  unfold d1 at hd
  have hh : ¬(t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0) := by omega
  simp [hh]

theorem h_boundary_weight (N : Nat) (t : Trip) (hv : valid (N:Int) t) (hd : d2 t=0) :
    h t=if t.u%2=1 then 1 else 0 := by
  rcases t with ⟨u,a,b⟩
  simp [valid,d2] at hv hd
  have hab : a-b=2*u := by omega
  have hs : (a+b)%2=0 := by omega
  by_cases hu : u%2=1
  · have hh : (2*(u*u))%8=2 := by have sq:=odd_square_mod4 u hu; omega
    have he : u*(a-b)=2*(u*u) := by rw [hab]; grind
    simp [h,f,hs,hu,he,hh,Int.sign_eq_one_of_pos (show 0<a+b by omega)]
  · simp [h,f,hu]

theorem square_pos_inj (x y : Int) (hx : 0<x) (hy : 0<y) (he : x*x=y*y) : x=y := by
  have hf : (x-y)*(x+y)=0 := by grind
  rcases Int.mul_eq_zero.mp hf with h1|h2 <;> omega

theorem zero_nodup (l : List Trip) (d : Trip → Int) (hn : l.Nodup) : (zeroPart l d).Nodup := List.Pairwise.filter _ hn

theorem h_boundary_multiple4 (N : Nat) (hN : (N:Int)%8=0) :
    wsum (zeroPart (triples N) d2) h%4=0 := by
  let B := zeroPart (triples N) d2
  change wsum B h%4=0
  have bm : ∀ t, t∈B ↔ valid (N:Int) t ∧ d2 t=0 := by intro t; simp [B,zero_mem,triples_mem]
  have bn : B.Nodup := zero_nodup _ _ (triples_nodup N)
  have bw : ∀ t, t∈B → h t=if t.u%2=1 then 1 else 0 := by
    intro t ht; obtain ⟨hv,hd⟩ := (bm t).mp ht; exact h_boundary_weight N t hv hd
  by_cases he : ∃ t, t∈B
  · obtain ⟨t,ht⟩ := he
    obtain ⟨hv,hd⟩ := (bm t).mp ht
    have hp : 0<t.a+t.b := by unfold valid at hv; omega
    have hpar : (t.a+t.b)%2=0 := by unfold d2 at hd; omega
    let ell : Int := (t.a+t.b)/2
    have hel : 0<ell := by dsimp [ell]; omega
    have e2 : t.a+t.b=2*ell := by dsimp [ell]; omega
    have hsq := square_boundary2 _ t hv hd
    rw [e2] at hsq
    have hsq' : ell*ell=(N:Int) := by grind
    have h4 : ell%4=0 := sq_div8 ell (by rw [hsq']; exact hN)
    let L := B.filter (fun t => decide (t.u%2=1))
    let src := List.range ell.toNat
    let F : Nat → Trip := fun i => ⟨2*(i:Int)+1-ell,2*(i:Int)+1,2*ell-(2*(i:Int)+1)⟩
    let I : Trip → Nat := fun t => ((t.a-1)/2).toNat
    have lm : ∀ t, t∈L ↔ valid (N:Int) t ∧ d2 t=0 ∧ t.u%2=1 := by
      intro t; simp [L,bm,and_assoc]
    have bf : ∀ i, i∈src → F i∈L ∧ I (F i)=i := by
      intro i hi
      have hil : (i:Int)<ell := by
        have hh : i<ell.toNat := List.mem_range.mp hi
        omega
      have hia : 0≤(i:Int) := by omega
      constructor
      · apply (lm _).mpr
        simp [F,valid,d2]
        grind
      · simp [I,F] <;> omega
    have bi : ∀ s, s∈L → I s∈src ∧ F (I s)=s := by
      intro s hs
      obtain ⟨hv',hd',hu⟩ := (lm s).mp hs
      have e : (s.a+s.b)*(s.a+s.b)=(2*ell)*(2*ell) := by
        have h1:=square_boundary2 _ s hv' hd'
        grind
      have hsum : s.a+s.b=2*ell := square_pos_inj _ _ (by unfold valid at hv'; omega) (by omega) e
      have hdiff : 2*s.u=s.a-s.b := by unfold d2 at hd'; omega
      have ha : 0<s.a ∧ s.a<2*ell := by unfold valid at hv'; omega
      have hao : s.a%2=1 := by omega
      constructor
      · unfold I src
        rw [List.mem_range]
        omega
      · rcases s with ⟨u,a,b⟩
        simp [F,I] at *
        omega
    have eq := wsum_bij src L List.nodup_range (List.Pairwise.filter _ bn) F I bf bi
      (fun _=>1) (fun _=>1) (by intro _ _; rfl)
    rw [wsum_ones,wsum_ones] at eq
    have hlen : (src.length:Int)=ell := by simp [src]; omega
    have hsum : wsum B h=wsum L (fun _=>1) := by
      unfold L
      rw [wsum_filter]
      apply wsum_congr
      intro x hx
      simpa using bw x hx
    rw [hsum,wsum_ones,←eq,hlen]
    exact h4
  · have hnil : B=[] := by
      cases hB : B with
      | nil => rfl
      | cons a r => exact False.elim (he ⟨a,by simp [hB]⟩)
    simp [hnil,wsum]

theorem g_pair_even (n : Nat) (hn : n≥3) (t : Trip) (hv : valid ((2:Int)^n) t)
    (hu : 0<t.u) : (g t+g (negateU t))%2=0 := by
  have hN := pow2_div8 n hn
  have hv' := (negateU_valid _ t hv).1
  rw [g_support _ _ hv hN,g_support _ _ hv' hN]
  rcases t with ⟨u,a,b⟩
  simp [valid] at hv
  change 0<u at hu
  simp [negateU]
  by_cases hc : u%2=0 ∧ a%2=1 ∧ b%8=0
  · have hne := no_dyadic_exception n u a b hu hv.1 hc.2.1 hc.2.2 hv.2.2
    have hp : 0<b-2*(-u) := by omega
    simp [hc,Int.sign_eq_one_of_pos hp]
    by_cases hlt : b-2*u<0
    · rw [Int.sign_eq_neg_one_of_neg hlt]; decide
    · rw [Int.sign_eq_one_of_pos (show 0<b-2*u by omega)]; decide
  · simp [hc]

theorem wsum_indicator_one {A : Type} [DecidableEq A] (l : List A) (a : A) (hn : l.Nodup) (hm : a∈l) :
    wsum l (fun t => if t=a then 1 else 0)=1 := by
  induction l with
  | nil => simp at hm
  | cons x l ih =>
    rw [List.nodup_cons] at hn
    by_cases he : x=a
    · subst x
      have hh := wsum_congr l (fun t => if t=a then 1 else 0) (fun _=>0) (by
        intro t ht
        have hne : t≠a := by
          intro eq
          exact hn.1 (eq ▸ ht)
        simp [hne])
      rw [wsum_zero] at hh
      simp [wsum] at hh ⊢
      omega
    · have hmem : a∈l := by simpa [he,Ne.symm he] using hm
      have hh := ih hn.2 hmem
      simp [wsum,he] at hh ⊢
      exact hh

theorem g_zero_sum (n : Nat) (hn : n≥3) : wsum (zeroPart (triples (2^n)) Trip.u) g=1 := by
  let B := zeroPart (triples (2^n)) Trip.u
  let z : Trip := ⟨0,1,(2:Int)^n⟩
  have hN := pow2_div8 n hn
  have posN : 0<(2:Int)^n := Int.pow_pos (by decide)
  have castN : ((2^n:Nat):Int)=(2:Int)^n := by simp
  have zm : z∈B := by
    simp [B,zero_mem,triples_mem,valid,z,castN,posN]
  have hw : ∀ t, t∈B → g t=if t=z then 1 else 0 := by
    intro t ht
    have ht' : valid ((2:Int)^n) t ∧ t.u=0 := by simpa [B,zero_mem,triples_mem,castN] using ht
    rw [g_support _ _ ht'.1 hN]
    by_cases hc : t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0
    · have hv := ht'.1
      unfold valid at hv
      have he : t.a*t.b=(2:Int)^n := by simpa [ht'.2] using hv.2.2
      have ha := odd_factor_pow2 n t.a t.b hv.1 hv.2.1 hc.2.1 he
      have hb : t.b=(2:Int)^n := by simpa [ha] using he
      have heq : t=z := by rcases t; simp [z] at *; omega
      simp [heq,z,hN,Int.sign_eq_one_of_pos posN]
    · have hne : t≠z := by intro he; subst t; simp [z,hN] at hc
      simp [hc,hne]
  rw [wsum_congr B g _ hw]
  exact wsum_indicator_one B z (zero_nodup _ _ (triples_nodup _)) zm

theorem L_dyadic_odd (n : Nat) (hn : n≥3) : wsum (triples (2^n)) g%2=1 := by
  rw [sign_pair_sum,g_zero_sum n hn]
  have hh := wsum_even (positive (2^n)) (fun t=>g t+g (negateU t)) (by
    intro t ht
    obtain ⟨hv,hu⟩ := (positive_mem _ _).mp ht
    exact g_pair_even n hn t (by simpa using hv) hu)
  omega

theorem S_dyadic (n : Nat) (hn : n≥3) : S (2^n)%4=2 := by
  have castN : ((2^n:Nat):Int)=(2:Int)^n := by simp
  have hN : ((2^n:Nat):Int)%8=0 := by rw [castN]; exact pow2_div8 n hn
  have hN4 : ((2^n:Nat):Int)%4=0 := by omega
  have id := weighted_identity ((2^n:Nat):Int) (triples (2^n)) (triples_nodup _) (triples_mem _)
  have bg : wsum (zeroPart (triples (2^n)) d1) g=0 := by
    rw [wsum_congr _ g (fun _=>0) (by intro t ht; obtain ⟨hm,hd⟩ := (zero_mem _ _ _).mp ht; exact g_boundary_zero _ t ((triples_mem _ _).mp hm) hN hd),wsum_zero]
  have bh := h_boundary_multiple4 (2^n) hN
  have hl := L_dyadic_odd n hn
  rw [R_eq_S _ hN4,bg] at id
  omega

#print axioms h_boundary_multiple4
#print axioms g_pair_even
#print axioms g_zero_sum
#print axioms L_dyadic_odd
#print axioms S_dyadic


-- A second proof of the dyadic recurrence, by exact rescaling of triples.
def U (N : Nat) : Int := wsum (positive N) (fun _=>1)
def E (N : Nat) : Int := wsum (evenPositive N) (fun _=>1)
def C (N : Nat) : Int := wsum (positive N) (fun t=>if t.u%2=0 then 1 else -1)
def oddA (t : Trip) : Bool := decide (t.a%2=1)
def T (N : Nat) : Int := wsum ((positive N).filter oddA) (fun _=>1)

theorem E_plus_S (N : Nat) : E N+S N=U N := by
  unfold E S U evenPositive oddPositive
  rw [wsum_filter,wsum_filter,←wsum_add]
  apply wsum_congr
  intro t ht
  simp
  by_cases he : t.u%2=0 <;> simp [he] <;> omega

theorem C_eq_E_S (N : Nat) : C N=E N-S N := by
  unfold C E S evenPositive oddPositive
  rw [wsum_filter,wsum_filter,Int.sub_eq_add_neg,←wsum_neg,←wsum_add]
  apply wsum_congr
  intro t ht
  simp
  by_cases he : t.u%2=0 <;> simp [he] <;> omega

def up (k l : Int) (t : Trip) : Trip := ⟨2*t.u,k*t.a,l*t.b⟩
def down (k l : Int) (t : Trip) : Trip := ⟨t.u/2,t.a/k,t.b/l⟩
def scaleClass (N : Nat) (k l : Int) (p : Trip→Bool) : List Trip :=
  (evenPositive (4*N)).filter (fun t=>decide (t.a%k=0 ∧ t.b%l=0) && p (down k l t))

theorem exact_div_pos (x k : Int) (hx : 0<x) (hk : 0<k) (hd : x%k=0) : 0<x/k := by
  have h := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hd)
  have hn := Int.ediv_nonneg (show 0≤x by omega) (show 0≤k by omega)
  by_cases hh : x/k=0
  · rw [hh] at h; simp at h; omega
  · omega

theorem scale_count (N : Nat) (k l : Int) (hk : 0<k) (hl : 0<l) (hkl : k*l=4)
    (p : Trip→Bool) : wsum (scaleClass N k l p) (fun _=>1)=wsum ((positive N).filter p) (fun _=>1) := by
  have sm : ∀ t, t∈scaleClass N k l p ↔ valid (4*(N:Int)) t ∧ 0<t.u ∧ t.u%2=0 ∧ t.a%k=0 ∧ t.b%l=0 ∧ p (down k l t)=true := by
    intro t; simp [scaleClass,evenPositive_mem,and_assoc]
  have pm : ∀ t, t∈(positive N).filter p ↔ valid (N:Int) t ∧ 0<t.u ∧ p t=true := by
    intro t; simp [positive_mem,and_assoc]
  have inv₁ : ∀ t, t∈scaleClass N k l p → down k l t∈(positive N).filter p ∧ up k l (down k l t)=t := by
    intro t ht
    obtain ⟨hv,hu,hu2,ha,hb,hp⟩ := (sm t).mp ht
    rcases t with ⟨u,a,b⟩
    change 0<u at hu
    change u%2=0 at hu2
    change a%k=0 at ha
    change b%l=0 at hb
    have hv' : 0<a ∧ 0<b ∧ u*u+a*b=4*(N:Int) := hv
    have eu := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hu2)
    have ea := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero ha)
    have eb := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hb)
    have pu := exact_div_pos u 2 hu (by decide) hu2
    have pa := exact_div_pos a k hv'.1 hk ha
    have pb := exact_div_pos b l hv'.2.1 hl hb
    constructor
    · apply (pm _).mpr
      refine ⟨⟨pa,pb,?_⟩,pu,hp⟩
      change u/2*(u/2)+a/k*(b/l)=(N:Int)
      have e : 4*(u/2*(u/2)+a/k*(b/l))=u*u+a*b := by
        calc
          _ = (u/2*2)*(u/2*2)+(a/k*k)*(b/l*l) := by grind
          _ = _ := by rw [eu,ea,eb]
      omega
    · simp [up,down]; grind
  have inv₂ : ∀ t, t∈(positive N).filter p → up k l t∈scaleClass N k l p ∧ down k l (up k l t)=t := by
    intro t ht
    obtain ⟨hv,hu,hp⟩ := (pm t).mp ht
    rcases t with ⟨u,a,b⟩
    have hv' : 0<a ∧ 0<b ∧ u*u+a*b=(N:Int) := hv
    change 0<u at hu
    have ei : down k l (up k l ⟨u,a,b⟩)=⟨u,a,b⟩ := by
      simp [down,up,Int.mul_ediv_cancel_left _ (show k≠0 by omega),Int.mul_ediv_cancel_left _ (show l≠0 by omega)]
    constructor
    · apply (sm _).mpr
      refine ⟨?_,?_,?_,?_,?_,?_⟩
      · change 0<k*a ∧ 0<l*b ∧ (2*u)*(2*u)+(k*a)*(l*b)=4*(N:Int)
        refine ⟨Int.mul_pos hk hv'.1,Int.mul_pos hl hv'.2.1,?_⟩
        calc
          _ = 4*(u*u+a*b) := by grind
          _ = _ := by rw [hv'.2.2]
      · change 0<2*u; omega
      · exact Int.mul_emod_right 2 u
      · exact Int.mul_emod_right k a
      · exact Int.mul_emod_right l b
      · rw [ei]; exact hp
    · exact ei
  exact wsum_bij _ _ (List.Pairwise.filter _ (evenPositive_nodup _)) (List.Pairwise.filter _ (positive_nodup _))
    (down k l) (up k l) inv₁ inv₂ (fun _=>1) (fun _=>1) (by intro _ _; rfl)

-- Class membership simplification is a residue argument, not an assumed
-- disjointness of rescaling images.
theorem scale_filters (N : Nat) (t : Trip) (ht : t∈evenPositive (4*N)) :
    ((decide (t.a%4=0 ∧ t.b%1=0) && (fun (_:Trip)=>true) (down 4 1 t)) = true ↔ t.a%4=0) ∧
    ((decide (t.a%2=0 ∧ t.b%2=0) && oddA (down 2 2 t)) = true ↔ t.a%4=2) ∧
    ((decide (t.a%1=0 ∧ t.b%4=0) && oddA (down 1 4 t)) = true ↔ t.a%2=1) := by
  obtain ⟨hv,hu,hu2⟩ := (evenPositive_mem _ _).mp ht
  have hs := even_square_mod4 t.u hu2
  have hm : (t.a*t.b)%4=0 := by
    unfold valid at hv
    have he := hv.2.2
    simp at he
    omega
  have hb : (t.a%4)*(t.b%4)%4=0 := by simpa only [←Int.mul_emod] using hm
  have hab : t.a%4=0 ∨ t.a%4=1 ∨ t.a%4=2 ∨ t.a%4=3 := by omega
  have hbb : t.b%4=0 ∨ t.b%4=1 ∨ t.b%4=2 ∨ t.b%4=3 := by omega
  simp only [Bool.and_eq_true,decide_eq_true_eq,oddA]
  change (((t.a%4=0 ∧ t.b%1=0) ∧ True) ↔ t.a%4=0) ∧
    (((t.a%2=0 ∧ t.b%2=0) ∧ t.a/2%2=1) ↔ t.a%4=2) ∧
    (((t.a%1=0 ∧ t.b%4=0) ∧ t.a/1%2=1) ↔ t.a%2=1)
  rcases hab with ha|ha|ha|ha <;> rcases hbb with hd|hd|hd|hd <;>
    rw [ha,hd] at hb <;> simp [ha,hd] <;> omega

theorem E_scale (N : Nat) : E (4*N)=U N+2*T N := by
  have h₀ := scale_count N 4 1 (by decide) (by decide) (by decide) (fun _=>true)
  have h₂ := scale_count N 2 2 (by decide) (by decide) (by decide) oddA
  have h₁ := scale_count N 1 4 (by decide) (by decide) (by decide) oddA
  have htrue : (positive N).filter (fun _=>true)=positive N := by simp
  rw [htrue] at h₀
  have sum : E (4*N)=wsum (scaleClass N 4 1 (fun _=>true)) (fun _=>1)+
      wsum (scaleClass N 2 2 oddA) (fun _=>1)+wsum (scaleClass N 1 4 oddA) (fun _=>1) := by
    unfold E scaleClass
    rw [wsum_filter,wsum_filter,wsum_filter,←wsum_add,←wsum_add]
    apply wsum_congr
    intro t ht
    obtain ⟨h0,h2,h1⟩ := scale_filters N t ht
    simp only [h0,h2,h1]
    have ha : t.a%4=0 ∨ t.a%4=1 ∨ t.a%4=2 ∨ t.a%4=3 := by omega
    rcases ha with ha|ha|ha|ha <;> simp [ha] <;> omega
  change wsum (scaleClass N 4 1 (fun _=>true)) (fun _=>1)=U N at h₀
  change wsum (scaleClass N 2 2 oddA) (fun _=>1)=T N at h₂
  change wsum (scaleClass N 1 4 oddA) (fun _=>1)=T N at h₁
  omega

#print axioms E_scale


def oddAOddU (N : Nat) : List Trip := (oddPositive N).filter oddA
def oddAEvenU (N : Nat) : List Trip := (evenPositive N).filter oddA

theorem T_partition (N : Nat) : T N=wsum (oddAOddU N) (fun _=>1)+wsum (oddAEvenU N) (fun _=>1) := by
  unfold T oddAOddU oddAEvenU oddPositive evenPositive
  rw [wsum_filter,wsum_filter,wsum_filter,wsum_filter,wsum_filter,←wsum_add]
  apply wsum_congr
  intro t ht
  cases oddA t <;> simp
  by_cases hu : t.u%2=0 <;> simp [hu] <;> omega

theorem oddAEven_scale (N : Nat) : wsum (oddAEvenU (4*N)) (fun _=>1)=T N := by
  have h := scale_count N 1 4 (by decide) (by decide) (by decide) oddA
  change wsum (scaleClass N 1 4 oddA) (fun _=>1)=T N at h
  rw [←h]
  unfold oddAEvenU scaleClass
  rw [wsum_filter,wsum_filter]
  apply wsum_congr
  intro t ht
  obtain ⟨_,_,h1⟩ := scale_filters N t ht
  have h1' : (decide (t.a%1=0 ∧ t.b%4=0) && oddA (down 1 4 t)) = true ↔ oddA t=true := by
    simpa [oddA] using h1
  simp only [h1']

def swapAB (t : Trip) : Trip := ⟨t.u,t.b,t.a⟩
def abDiff (t : Trip) : Int := t.a-t.b

theorem oddAB_distinct (N : Nat) (t : Trip) (ht : t∈oddAOddU (4*N)) : t.a%2=1 ∧ t.b%2=1 ∧ t.a≠t.b := by
  have hm : t∈oddPositive (4*N) := (List.mem_filter.mp ht).1
  obtain ⟨hv,hu,hu2⟩ := (oddPositive_mem _ _).mp hm
  have hN : ((4*N:Nat):Int)%4=0 := by simp
  have h := odd_residual ((4*N:Nat):Int) t.u t.a t.b hN hu2 hv.2.2
  obtain ⟨ha,hb,_,hq⟩ := factors_3_mod4 t.a t.b h
  exact ⟨ha,hb,by intro he; simp [he] at hq⟩

theorem swap_oddAB (N : Nat) (t : Trip) (ht : t∈oddAOddU (4*N)) :
    swapAB t∈oddAOddU (4*N) ∧ swapAB (swapAB t)=t := by
  obtain ⟨ha,hb,_⟩ := oddAB_distinct N t ht
  have ht' := (List.mem_filter.mp ht).1
  obtain ⟨hv,hu,hu2⟩ := (oddPositive_mem _ _).mp ht'
  constructor
  · unfold oddAOddU
    apply List.mem_filter.mpr
    constructor
    · apply (oddPositive_mem _ _).mpr
      refine ⟨?_,hu,hu2⟩
      unfold valid at hv ⊢
      exact ⟨hv.2.1,hv.1,by simpa [swapAB,Int.mul_comm t.b t.a] using hv.2.2⟩
    · simp [oddA,swapAB,hb]
  · cases t; rfl

theorem oddAOdd_even (N : Nat) : wsum (oddAOddU (4*N)) (fun _=>1)%2=0 := by
  let l := oddAOddU (4*N)
  change wsum l (fun _=>1)%2=0
  have ln : l.Nodup := List.Pairwise.filter _ (oddPositive_nodup _)
  have he : wsum (zeroPart l abDiff) (fun _=>1)=0 := by
    have nil : zeroPart l abDiff=[] := by
      cases h : zeroPart l abDiff with
      | nil => rfl
      | cons a r =>
        have hm : a∈zeroPart l abDiff := by simp [h]
        obtain ⟨ha,hd⟩ := (zero_mem _ _ _).mp hm
        have hn := (oddAB_distinct N a ha).2.2
        unfold abDiff at hd
        exact False.elim (hn (by omega))
    simp [nil,wsum]
  have eq : wsum (posPart l abDiff) (fun _=>1)=wsum (negPart l abDiff) (fun _=>1) := by
    apply wsum_bij _ _ (pos_nodup _ _ ln) (neg_nodup _ _ ln) swapAB swapAB
    · intro t ht
      obtain ⟨hm,hd⟩ := (pos_mem _ _ _).mp ht
      obtain ⟨hs,hi⟩ := swap_oddAB N t hm
      refine ⟨(neg_mem _ _ _).mpr ⟨hs,?_⟩,hi⟩
      simp [abDiff,swapAB] at *; omega
    · intro t ht
      obtain ⟨hm,hd⟩ := (neg_mem _ _ _).mp ht
      obtain ⟨hs,hi⟩ := swap_oddAB N t hm
      refine ⟨(pos_mem _ _ _).mpr ⟨hs,?_⟩,hi⟩
      simp [abDiff,swapAB] at *; omega
    · intro t ht; rfl
  have hsplit := split_sum l abDiff (fun _=>1)
  omega

theorem T_scale (N : Nat) : T (4*N)%2=T N%2 := by
  rw [T_partition (4*N),oddAEven_scale N]
  have he := oddAOdd_even N
  omega

theorem T_base1 : T 1=0 := by decide
theorem T_base2 : T 2=1 := by decide

theorem pow2_step (n : Nat) : (2:Nat)^(n+2)=4*2^n := by
  rw [Nat.pow_add]; omega

theorem T_dyadic (n : Nat) : T (2^n)%2=(n%2:Int) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h0 : n=0
    · subst n; change T 1%2=0; rw [T_base1]; decide
    by_cases h1 : n=1
    · subst n; change T 2%2=1; rw [T_base2]; decide
    have he : n-2+2=n := by omega
    have hlt : n-2<n := by omega
    have h := ih (n-2) hlt
    have hs := T_scale (2^(n-2))
    rw [←pow2_step,he] at hs
    rw [hs,h]
    omega

theorem S_base2 : S 4%4=2 := by decide
theorem C_base2 : C 4%4=2 := by decide
set_option maxRecDepth 10000 in
theorem C_base3 : C 8%4=1 := by decide

theorem S_dyadic_all (n : Nat) (hn : n≥2) : S (2^n)%4=2 := by
  by_cases h : n=2
  · subst n; exact S_base2
  · exact S_dyadic n (by omega)

theorem C_recurrence (n : Nat) (hn : n≥2) : C (2^(n+2))%4=(C (2^n)-2+2*(if (n+2)%2=1 then 1 else 0))%4 := by
  have hS := S_dyadic_all n hn
  have hS' := S_dyadic_all (n+2) (by omega)
  have hT := T_dyadic n
  have hE := E_scale (2^n)
  have hU := E_plus_S (2^n)
  have hC := C_eq_E_S (2^n)
  have hC' := C_eq_E_S (2^(n+2))
  rw [←pow2_step] at hE
  by_cases hp : (n+2)%2=1 <;> simp [hp] <;> omega

theorem conjecture612 (n : Nat) (hn : n≥2) : C (2^n)%4=target n :=
  all_dyadic (fun k=>C (2^k)) C_base2 C_base3 C_recurrence n hn

#print axioms T_scale
#print axioms T_dyadic
#print axioms C_recurrence
#print axioms conjecture612


-- Literal divisor-count formulation. d counts positive divisors, not triples.
def divisors (m : Int) : List Nat :=
  (List.range (m.toNat+1)).filter (fun a=>decide (0<a ∧ m%(a:Int)=0))
def divisorCount (m : Int) : Int := wsum (divisors m) (fun _=>1)
def indices (N : Nat) : List Nat :=
  (List.range (N+1)).filter (fun u=>decide (0<u ∧ u*u<N))
def literalC (N : Nat) : Int := wsum (indices N) (fun u=>
  if u%2=0 then divisorCount ((N:Int)-(u:Int)*(u:Int)) else -divisorCount ((N:Int)-(u:Int)*(u:Int)))

theorem divisors_mem (m : Int) (a : Nat) (hm : 0<m) : a∈divisors m ↔ 0<a ∧ (a:Int)≤m ∧ m%(a:Int)=0 := by
  simp [divisors]
  omega

theorem indices_mem (N u : Nat) : u∈indices N ↔ 0<u ∧ u*u<N := by
  simp [indices]
  have he : 0<u → u≤u*u := by
    intro hu
    simpa using Nat.mul_le_mul_left u (show 1≤u by omega)
  omega

def divPairs (N : Nat) : List (Nat×Nat) := (indices N).flatMap (fun (u:Nat)=>
  (divisors ((N:Int)-(u:Int)*(u:Int))).map (fun (a:Nat)=>(u,a)))

theorem divPairs_mem (N : Nat) (u a : Nat) : (u,a)∈divPairs N ↔
    0<u ∧ u*u<N ∧ 0<a ∧ (a:Int)≤(N:Int)-(u:Int)*(u:Int) ∧ ((N:Int)-(u:Int)*(u:Int))%(a:Int)=0 := by
  have hcast : ((u*u:Nat):Int)=(u:Int)*(u:Int) := by simp
  simp only [divPairs,List.mem_flatMap,List.mem_map,Prod.mk.injEq,indices_mem]
  constructor
  · rintro ⟨v,hv,b,hb,he,hb'⟩
    subst v; subst b
    have hm : 0<(N:Int)-(u:Int)*(u:Int) := by omega
    obtain ⟨ha,hl,hd⟩ := (divisors_mem _ a hm).mp hb
    exact ⟨hv.1,hv.2,ha,hl,hd⟩
  · rintro ⟨hu,hu2,ha,hl,hd⟩
    have hm : 0<(N:Int)-(u:Int)*(u:Int) := by omega
    exact ⟨u,⟨hu,hu2⟩,a,(divisors_mem _ a hm).mpr ⟨ha,hl,hd⟩,rfl,rfl⟩

theorem divPairs_nodup (N : Nat) : (divPairs N).Nodup := by
  unfold divPairs
  change List.Pairwise (fun x y : Nat×Nat=>x≠y) _
  rw [List.pairwise_flatMap]
  constructor
  · intro u hu
    apply nodup_map_on
    · exact List.Pairwise.filter _ List.nodup_range
    · intro a ha b hb he
      exact congrArg Prod.snd he
  · have hn : (indices N).Nodup := List.Pairwise.filter _ List.nodup_range
    apply List.Pairwise.imp (R:=fun x y : Nat=>x≠y) _ hn
    intro u v hne x hx y hy he
    obtain ⟨a,ha,eq⟩ := List.mem_map.mp hx
    obtain ⟨b,hb,eq'⟩ := List.mem_map.mp hy
    exact hne (congrArg Prod.fst (eq.trans (he.trans eq'.symm)))

def toPair (t : Trip) : Nat×Nat := (t.u.toNat,t.a.toNat)
def fromPair (N : Nat) (p : Nat×Nat) : Trip := ⟨(p.1:Int),(p.2:Int),((N:Int)-(p.1:Int)*(p.1:Int))/(p.2:Int)⟩

theorem pair_to (N : Nat) (t : Trip) (ht : t∈positive N) : toPair t∈divPairs N ∧ fromPair N (toPair t)=t := by
  obtain ⟨hv,hu⟩ := (positive_mem _ _).mp ht
  rcases t with ⟨u,a,b⟩
  have hv' : 0<a ∧ 0<b ∧ u*u+a*b=(N:Int) := hv
  change 0<u at hu
  have eu : (u.toNat:Int)=u := by omega
  have ea : (a.toNat:Int)=a := by omega
  have hcast : ((u.toNat*u.toNat:Nat):Int)=(u.toNat:Int)*(u.toNat:Int) := by simp
  rw [eu] at hcast
  have hab : 0<a*b := Int.mul_pos hv'.1 hv'.2.1
  have hl : a≤a*b := by simpa using Int.mul_le_mul_of_nonneg_left (show 1≤b by omega) (show 0≤a by omega)
  have he : (N:Int)-u*u=a*b := by omega
  constructor
  · change (u.toNat,a.toNat)∈divPairs N
    apply (divPairs_mem _ _ _).mpr
    rw [eu,ea,he]
    exact ⟨by omega,by omega,by omega,hl,Int.mul_emod_right a b⟩
  · simp [toPair,fromPair,eu,ea,he,Int.mul_ediv_cancel_left _ (show a≠0 by omega)]

theorem pair_from (N : Nat) (p : Nat×Nat) (hp : p∈divPairs N) : fromPair N p∈positive N ∧ toPair (fromPair N p)=p := by
  rcases p with ⟨u,a⟩
  obtain ⟨hu,hu2,ha,hl,hd⟩ := (divPairs_mem _ _ _).mp hp
  have hcast : ((u*u:Nat):Int)=(u:Int)*(u:Int) := by simp
  let m := (N:Int)-(u:Int)*(u:Int)
  have hm : 0<m := by dsimp [m]; omega
  have hai : 0<(a:Int) := by omega
  have hb : 0<m/(a:Int) := exact_div_pos m a hm hai hd
  have he := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hd)
  constructor
  · apply (positive_mem _ _).mpr
    refine ⟨?_,?_⟩
    · change 0<(a:Int) ∧ 0<m/(a:Int) ∧ (u:Int)*(u:Int)+(a:Int)*(m/(a:Int))=(N:Int)
      refine ⟨hai,hb,?_⟩
      rw [Int.mul_comm (a:Int),show m/(a:Int)*(a:Int)=m from he]
      dsimp [m]; omega
    · change 0<(u:Int); omega
  · simp [fromPair,toPair]

theorem wsum_flatMap {A B : Type} (l : List A) (f : A → List B) (w : B → Int) :
    wsum (l.flatMap f) w=wsum l (fun a=>wsum (f a) w) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [wsum,List.map_append,List.sum_append] at *; omega

theorem literalC_eq (N : Nat) : literalC N=C N := by
  have eq := wsum_bij (positive N) (divPairs N) (positive_nodup _) (divPairs_nodup _) toPair (fromPair N)
    (pair_to N) (pair_from N) (fun t=>if t.u%2=0 then 1 else -1)
    (fun p=>if p.1%2=0 then 1 else -1) (by
      intro t ht
      have hu := ((positive_mem _ _).mp ht).2
      have he : (t.u.toNat:Int)=t.u := by omega
      change (if t.u.toNat%2=0 then (1:Int) else -1)=(if t.u%2=0 then 1 else -1)
      by_cases hp : t.u.toNat%2=0
      · have hi : t.u%2=0 := by omega
        simp [hp,hi]
      · have hi : t.u%2≠0 := by omega
        simp [hp,hi])
  change C N=wsum (divPairs N) (fun p=>if p.1%2=0 then 1 else -1) at eq
  rw [eq]
  unfold literalC divPairs
  rw [wsum_flatMap]
  apply wsum_congr
  intro u hu
  rw [wsum_map]
  by_cases hp : u%2=0
  · simp [hp,divisorCount]
  · simp [hp,divisorCount]
    exact (wsum_neg _ (fun _=>1)).symm

theorem sarmah_kalita_conjecture_6_12 (n : Nat) (hn : 2≤n) :
    literalC (2^n)%4=(if n%4=0 then 0 else if n%4=2 then 2 else 1) := by
  rw [literalC_eq]
  exact conjecture612 n hn

#print axioms literalC_eq
#print axioms sarmah_kalita_conjecture_6_12

end SarmahKalita62
