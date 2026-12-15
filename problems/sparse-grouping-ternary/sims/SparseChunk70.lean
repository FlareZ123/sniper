import SparseProjection70

namespace SparseChunk70
open SparseInterval70 SparseGeometry70 SparsePrefix70 SparseProjection70
open SparseOscillation70 (Tree expect mean dev var Good Near dist)

/-- The actual literal target partition inherits the 28α L1 bound, provided its
    cells are at least as wide as the m source cells and share a coarse m-grid. -/
theorem literal_target_dev (f : Nat → Rat) (n m h L W r : Nat) (alpha : Rat)
    (hm : 2≤m) (hL : 0<L) (hW : L≤W) (hr : 0<r) (he : r*W=m*L)
    (ha : 0≤alpha) (ha1 : alpha≤1/512) (hf : ∀ i, 0≤f i)
    (hv : Avoids f n m (1-alpha)) (hb : h+m*(m*L)≤n) :
    mass (fun j => dist (mass f (h+j*(W*m)) (W*m)) (mass f h (m*(m*L))/(r:Rat))) 0 r
    ≤28*alpha*mass f h (m*(m*L)) := by
  let x := fun j => mass f (h+j*m) m
  let T := mass f h (m*(m*L))
  let c := T/((m*L:Nat):Rat)
  have hadj := coarse_adjacent f n m h (m*L) alpha hm ha ha1 hf hv hb
  have hx : ∀ i, 0≤x i := fun i => mass_nonneg f (h+i*m) m hf
  have hT : mass x 0 (m*L)=T := by
    change mass (fun j => mass f (h+j*m) m) 0 (m*L)=_
    rw [←mass_grid f h m (m*L)]
    dsimp [T]; rw [Nat.mul_comm (m*L) m]
  have hproj := project_dev x L m W r (12*alpha) c hL hW (by grind) hx hadj he
  have hsource : (fun q => mass x (q*L) L) = (fun q => mass f (h+q*(L*m)) (L*m)) := by
    funext q; change mass (fun j => mass f (h+j*m) m) (q*L) L=_
    rw [mass_grid_offset f h m (q*L) L,Nat.mul_assoc]
  have htarget : (fun j => mass x (j*W) W) = (fun j => mass f (h+j*(W*m)) (W*m)) := by
    funext j; change mass (fun q => mass f (h+q*m) m) (j*W) W=_
    rw [mass_grid_offset f h m (j*W) W,Nat.mul_assoc]
  let b := fun q => mass f (h+q*(L*m)) (L*m)
  let a := fun j => mass f (h+j*(W*m)) (W*m)
  have hmpos : 0<m := by omega
  have hk : 0<L*m := Nat.mul_pos hL hmpos
  have hmw : m*(L*m)=m*(m*L) := by rw [Nat.mul_comm L m]
  have hbd : h+m*(L*m)≤n := by rwa [hmw]
  have havoid : ¬Sparse b m (1-alpha) := hv h (L*m) hk hbd
  have hdev := window_dev b m alpha hmpos ha (fun _ => mass_nonneg f _ _ hf) havoid
  have hBT : mass b 0 m=T := by
    change mass (fun q => mass f (h+q*(L*m)) (L*m)) 0 m=T
    rw [←mass_grid f h (L*m) m,hmw]
  rw [hBT] at hdev
  have hc : ((m*L:Nat):Rat)*c=T := mean_mul T (m*L) (Nat.mul_pos hmpos hL)
  have hc' : (m:Rat)*((L:Rat)*c)=T := by rw [Rat.natCast_mul] at hc; grind
  have hmR := Rat.natCast_pos.mpr hmpos
  have hrc : (r:Rat)*((W:Rat)*c)=T := by
    have hh := congrArg (fun z : Nat => (z:Rat)) he
    rw [Rat.natCast_mul,Rat.natCast_mul] at hh
    grind
  have hrR := Rat.natCast_pos.mpr hr
  have hscenter : (L:Rat)*c=T/(m:Rat) := by
    have hmu := mean_mul T m hmpos
    have h1 : (m:Rat)*((L:Rat)*c)≤(m:Rat)*(T/(m:Rat)) := by grind
    have h2 : (m:Rat)*(T/(m:Rat))≤(m:Rat)*((L:Rat)*c) := by grind
    exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left h1 hmR) (Rat.le_of_mul_le_mul_left h2 hmR)
  have htcenter : (W:Rat)*c=T/(r:Rat) := by
    have hmu := mean_mul T r hr
    have h1 : (r:Rat)*((W:Rat)*c)≤(r:Rat)*(T/(r:Rat)) := by grind
    have h2 : (r:Rat)*(T/(r:Rat))≤(r:Rat)*((W:Rat)*c) := by grind
    exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left h1 hrR) (Rat.le_of_mul_le_mul_left h2 hrR)
  have hsrc : (fun q => dist (mass x (q*L) L) ((L:Rat)*c))=(fun q => dist (b q) (T/(m:Rat))) := by
    funext q; rw [show mass x (q*L) L=b q by exact congrFun hsource q,hscenter]
  have htgt : (fun j => dist (mass x (j*W) W) ((W:Rat)*c))=(fun j => dist (a j) (T/(r:Rat))) := by
    funext j; rw [show mass x (j*W) W=a j by exact congrFun htarget j,htcenter]
  rw [hsrc,htgt,hT] at hproj
  change mass (fun j => dist (a j) (T/(r:Rat))) 0 r≤28*alpha*T
  grind

/-- Equal-weight binary tree of literal width-w blocks. -/
def blockTree (f : Nat → Rat) (h w : Nat) : Nat → Tree
  | 0 => .leaf (mass f h w)
  | d+1 => .fork (blockTree f h w d) (blockTree f (h+2^d*w) w d)

theorem pow_two_pos (d : Nat) : 0<2^d := Nat.pow_pos (by decide)

theorem tree_expect_mul (f : Nat → Rat) (h w d : Nat) (F : Rat → Rat) :
    ((2^d:Nat):Rat)*expect (blockTree f h w d) F=mass (fun j => F (mass f (h+j*w) w)) 0 (2^d) := by
  induction d generalizing h with
  | zero => simp [blockTree,expect,mass]; grind
  | succ d ih =>
    rw [Nat.pow_succ,Rat.natCast_mul]
    change ((2^d:Nat):Rat)*2*((expect (blockTree f h w d) F+expect (blockTree f (h+2^d*w) w d) F)/2)=_
    have h1 := ih h
    have h2 := ih (h+2^d*w)
    have he : mass (fun j => F (mass f (h+j*w) w)) 0 (2^d*2)=
      mass (fun j => F (mass f (h+j*w) w)) 0 (2^d)+mass (fun j => F (mass f (h+2^d*w+j*w) w)) 0 (2^d) := by
      rw [show 2^d*2=2^d+2^d by omega,mass_add,Nat.zero_add]
      have hh := mass_shift (fun j => F (mass f (h+j*w) w)) (2^d) 0 (2^d)
      simp only [Nat.add_zero] at hh
      rw [←hh]
      have hc : (fun i => F (mass f (h+(2^d+i)*w) w)) = (fun j => F (mass f (h+2^d*w+j*w) w)) := by
        funext j; rw [Nat.add_mul,Nat.add_assoc]
      rw [hc]
    rw [he]
    grind

theorem tree_mean_mul (f : Nat → Rat) (h w d : Nat) :
    ((2^d:Nat):Rat)*mean (blockTree f h w d)=mass f h (2^d*w) := by
  have hh := tree_expect_mul f h w d id
  change ((2^d:Nat):Rat)*mean (blockTree f h w d)=mass (fun j => mass f (h+j*w) w) 0 (2^d) at hh
  rwa [←mass_grid f h w (2^d)] at hh

theorem tree_mean_nonneg (f : Nat → Rat) (h w d : Nat) (hf : ∀ i, 0≤f i) :
    0≤mean (blockTree f h w d) := by
  have h1 := tree_mean_mul f h w d
  have h2 := mass_nonneg f h (2^d*w) hf
  have hpos := Rat.natCast_pos.mpr (pow_two_pos d)
  have h3 : ((2^d:Nat):Rat)*0≤((2^d:Nat):Rat)*mean (blockTree f h w d) := by grind
  exact Rat.le_of_mul_le_mul_left h3 hpos

/-- A whole dyadic chunk is in the domain of the kernel-checked oscillation
    estimate. Leaves have width m²v and the number of leaves is at most m. -/
theorem literal_good (f : Nat → Rat) (n m h v d : Nat) (alpha : Rat)
    (hm : 2≤m) (hvpos : 0<v) (hd : 2^d≤m)
    (ha : 0≤alpha) (ha1 : alpha≤1/512) (hf : ∀ i, 0≤f i)
    (hav : Avoids f n m (1-alpha)) (hb : h+2^d*(m*(m*v))≤n) :
    Good (28*alpha) (12*alpha) (blockTree f h (m*(m*v)) d) := by
  let w := m*(m*v)
  have root_bound (h d : Nat) (hd : 2^d≤m) (hb : h+2^d*w≤n) :
      dev (blockTree f h w d) (mean (blockTree f h w d))≤28*alpha*mean (blockTree f h w d) := by
    let r := 2^d
    let W := m*v
    let L := r*v
    let T := mass f h (r*w)
    let c := mean (blockTree f h w d)
    have hW : L≤W := Nat.mul_le_mul_right v hd
    have hL : 0<L := Nat.mul_pos (pow_two_pos d) hvpos
    have hr : 0<r := pow_two_pos d
    have he : r*W=m*L := by dsimp [W,L]; rw [←Nat.mul_assoc,Nat.mul_comm r m,Nat.mul_assoc]
    have hw : W*m=w := by dsimp [W,w]; rw [Nat.mul_comm (m*v) m]
    have hwidth : m*(m*L)=r*w := by
      rw [←he,←Nat.mul_assoc,Nat.mul_comm m r,Nat.mul_assoc,Nat.mul_comm m W,hw]
    have hh := literal_target_dev f n m h L W r alpha hm hL hW hr he ha ha1 hf hav (by rwa [hwidth])
    rw [hwidth,hw] at hh
    change mass (fun j => dist (mass f (h+j*w) w) (T/(r:Rat))) 0 r≤28*alpha*T at hh
    have hmean := tree_mean_mul f h w d
    change (r:Rat)*c=T at hmean
    have hmul := mean_mul T r hr
    have hrR := Rat.natCast_pos.mpr hr
    have hc1 : (r:Rat)*c≤(r:Rat)*(T/(r:Rat)) := by grind
    have hc2 : (r:Rat)*(T/(r:Rat))≤(r:Rat)*c := by grind
    have hc : T/(r:Rat)=c := Rat.le_antisymm (Rat.le_of_mul_le_mul_left hc2 hrR) (Rat.le_of_mul_le_mul_left hc1 hrR)
    rw [hc] at hh
    have hE := tree_expect_mul f h w d (fun x => dist x c)
    change (r:Rat)*dev (blockTree f h w d) c=mass (fun j => dist (mass f (h+j*w) w) c) 0 r at hE
    have hresult : (r:Rat)*dev (blockTree f h w d) c≤(r:Rat)*(28*alpha*c) := by grind
    exact Rat.le_of_mul_le_mul_left hresult hrR
  induction d generalizing h with
  | zero =>
    change Good (28*alpha) (12*alpha) (blockTree f h w 0)
    have hnon := tree_mean_nonneg f h w 0 hf
    have hdev := root_bound h 0 hd hb
    change 0≤mean (blockTree f h w 0) ∧ dev (blockTree f h w 0) (mean (blockTree f h w 0))≤28*alpha*mean (blockTree f h w 0) ∧ True
    exact ⟨hnon,hdev,trivial⟩
  | succ d ih =>
    let R := 2^d
    let l := blockTree f h w d
    let r := blockTree f (h+R*w) w d
    let t := Tree.fork l r
    have hpow : 2^(d+1)=R+R := by dsimp [R]; rw [Nat.pow_succ]; omega
    have hd' : R≤m := by rw [hpow] at hd; omega
    have hB : h+2*(R*w)≤n := by
      change h+2^(d+1)*w≤n at hb
      rw [hpow,Nat.add_mul] at hb; omega
    have hleft := ih h hd' (by change h+R*w≤n; omega)
    have hright := ih (h+R*w) hd' (by change h+R*w+R*w≤n; omega)
    have hl := tree_mean_mul f h w d
    have hr := tree_mean_mul f (h+R*w) w d
    change (R:Rat)*mean l=mass f h (R*w) at hl
    change (R:Rat)*mean r=mass f (h+R*w) (R*w) at hr
    have hR : 0<R := pow_two_pos d
    have hRp := Rat.natCast_pos.mpr hR
    have he : m*(R*(m*v))=R*w := by dsimp [w]; rw [←Nat.mul_assoc,Nat.mul_comm m R,Nat.mul_assoc]
    have hk : 0<R*(m*v) := Nat.mul_pos hR (Nat.mul_pos (by omega) hvpos)
    have hdist := adjacent f n m h (R*(m*v)) alpha hm ha ha1 hf hav hk (by rwa [he])
    rw [he,show 2*(R*w)=R*w+R*w by omega,mass_add,←hl,←hr] at hdist
    have hRnon : 0≤(R:Rat) := by grind
    rw [dist_mul _ _ _ hRnon] at hdist
    have hnear : dist (mean l) (mean r)≤12*alpha*(mean l+mean r) := by
      apply Rat.le_of_mul_le_mul_left _ hRp; grind
    have hdiff := SparseOscillation70.dist_ge (mean l) (mean r)
    have hnearL : Near (mean l) (mean t) (12*alpha) := by
      change Near (mean l) ((mean l+mean r)/2) (12*alpha)
      unfold Near; grind
    have hnearR : Near (mean r) (mean t) (12*alpha) := by
      change Near (mean r) ((mean l+mean r)/2) (12*alpha)
      unfold Near; grind
    have hnon := tree_mean_nonneg f h w (d+1) hf
    have hdev := root_bound h (d+1) hd hb
    change 0≤mean t ∧ dev t (mean t)≤28*alpha*mean t ∧ Good (28*alpha) (12*alpha) l ∧ Good (28*alpha) (12*alpha) r ∧ Near (mean l) (mean t) (12*alpha) ∧ Near (mean r) (mean t) (12*alpha)
    exact ⟨hnon,hdev,hleft,hright,hnearL,hnearR⟩

#print axioms literal_target_dev
#print axioms literal_good

end SparseChunk70
