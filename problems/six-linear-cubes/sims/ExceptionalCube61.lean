import Std
namespace ExceptionalCube61
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev R3 := Fin 3

def sig (r : R3) : Int := if r.val = 2 then -1 else Int.ofNat r.val

def sixsum (v : List Int) : Int := v.foldl (· + ·) 0

def cubeSumResid (v : List R3) : Int := sixsum (v.map sig)

def momentQ (a b : List R3) : Int := sixsum (List.zipWith (fun x y => sig x * sig x * sig y) a b)
def momentL (a b : List R3) : Int := sixsum (List.zipWith (fun x y => sig x * sig y * sig y) a b)

def pairOK (a b : List R3) (i j : Nat) : Bool :=
  decide (i < j) && decide ((a[i]?.getD 0).val ≠ 0) &&
  decide (sig (a[i]?.getD 0) + sig (a[j]?.getD 0) = 0) &&
  decide (sig (b[i]?.getD 0) + sig (b[j]?.getD 0) = 0) &&
  (List.range 6).all (fun k => decide (k = i ∨ k = j) || (decide ((a[k]?.getD 0).val = 0) && decide ((b[k]?.getD 0).val = 1)))

def pairExists (a b : List R3) : Bool := (List.range 6).any fun i => (List.range 6).any fun j => pairOK a b i j

theorem residueTable :
  ∀ (b0 b1 b2 b3 b4 b5 : R3),
    let b := [b0,b1,b2,b3,b4,b5]
    (cubeSumResid b = 4 ∨ cubeSumResid b = -5) →
    ∀ (a0 a1 a2 a3 a4 a5 : R3),
      let a := [a0,a1,a2,a3,a4,a5]
      cubeSumResid a = 0 → a.any (fun x => decide (x.val ≠ 0)) = true →
      momentQ a b % 3 = 0 → momentL a b % 3 = 0 → pairExists a b = true := by
  decide

#print axioms residueTable
end ExceptionalCube61

namespace ExceptionalCube61
abbrev Cong (m a b : Int) : Prop := a % m = b % m

theorem cadd {m a b c d : Int} (h : Cong m a b) (k : Cong m c d) : Cong m (a+c) (b+d) := by
  unfold Cong at *
  rw [Int.add_emod a c m, Int.add_emod b d m, h, k]

theorem cmul {m a b c d : Int} (h : Cong m a b) (k : Cong m c d) : Cong m (a*c) (b*d) := by
  unfold Cong at *
  rw [Int.mul_emod a c m, Int.mul_emod b d m, h, k]

theorem cself (m a : Int) : Cong m a (a%m) := by
  unfold Cong
  rw [Int.emod_emod]

theorem czero {m a : Int} (h : a%m=0) : Cong m a 0 := by
  unfold Cong; rw [h]; simp

theorem csum6 {m a b c d e f a' b' c' d' e' f' : Int}
    (ha : Cong m a a') (hb : Cong m b b') (hc : Cong m c c')
    (hd : Cong m d d') (he : Cong m e e') (hf : Cong m f f') :
    Cong m (a+b+c+d+e+f) (a'+b'+c'+d'+e'+f') :=
  cadd (cadd (cadd (cadd (cadd ha hb) hc) hd) he) hf

def modFin (m : Nat) (hm : 0 < m) (n : Int) : Fin m :=
  ⟨(n % ((m : Int))).toNat, by
    have hpos : (0:Int) < (m : Int) := by omega
    have hn := Int.emod_nonneg n (by omega : (m : Int) ≠ 0)
    have hl := Int.emod_lt_of_pos n hpos
    omega⟩

theorem modFin_val (m : Nat) (hm : 0 < m) (n : Int) : ((modFin m hm n).val : Int) = n % ((m : Int)) := by
  unfold modFin
  simp only
  apply Int.toNat_of_nonneg
  apply Int.emod_nonneg
  omega

def r3 (n : Int) : R3 := modFin 3 (by decide) n

def sigInt (n : Int) : Int := if n % 3 = 2 then -1 else n % 3

theorem sig_r3 (n : Int) : sig (r3 n) = sigInt n := by
  have h := modFin_val 3 (by decide) n
  unfold sig r3 sigInt
  change (if (modFin 3 _ n).val = 2 then -1 else ((modFin 3 _ n).val : Int)) = _
  have he : (modFin 3 (by decide) n).val = 2 ↔ n%3 = 2 := by
    change ((modFin 3 _ n).val = 2 ↔ n%3 = 2)
    omega
  by_cases hn : n%3 = 2
  · simp [hn, he.mpr hn]
  · have hh : ¬ (modFin 3 (by decide) n).val = 2 := fun q => hn (he.mp q)
    simp [hn, hh, h]

theorem sig_bounds (n : Int) : -1 ≤ sigInt n ∧ sigInt n ≤ 1 := by
  unfold sigInt
  split <;> omega

theorem sig_cong (n : Int) : Cong 3 n (sigInt n) := by
  unfold Cong sigInt
  split <;> omega

theorem cube_cong_sig (n : Int) : Cong 9 (n*n*n) (sigInt n) := by
  have h := cmul (cmul (cself 9 n) (cself 9 n)) (cself 9 n)
  unfold Cong at h ⊢
  rw [h]
  have hd : (3:Int) ∣ 9 := by decide
  have hm := Int.emod_emod_of_dvd n hd
  have hs : sigInt n = sigInt (n%9) := by unfold sigInt; rw [hm]
  rw [hs]
  have hlo := Int.emod_nonneg n (by decide : (9:Int) ≠ 0)
  have hhi := Int.emod_lt_of_pos n (by decide : (0:Int) < 9)
  have hr : n%9=0 ∨ n%9=1 ∨ n%9=2 ∨ n%9=3 ∨ n%9=4 ∨ n%9=5 ∨ n%9=6 ∨ n%9=7 ∨ n%9=8 := by omega
  rcases hr with h0|h0|h0|h0|h0|h0|h0|h0|h0 <;> simp [h0,sigInt]

def C6 (a b c d e f : Int) : Int := a*a*a+b*b*b+c*c*c+d*d*d+e*e*e+f*f*f

def Q6 (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : Int) : Int :=
  a0*a0*b0+a1*a1*b1+a2*a2*b2+a3*a3*b3+a4*a4*b4+a5*a5*b5

def L6 (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : Int) : Int :=
  a0*b0*b0+a1*b1*b1+a2*b2*b2+a3*b3*b3+a4*b4*b4+a5*b5*b5

theorem c6_sig (a b c d e f : Int) : Cong 9 (C6 a b c d e f) (cubeSumResid [r3 a,r3 b,r3 c,r3 d,r3 e,r3 f]) := by
  simpa [C6, cubeSumResid, sixsum, sig_r3] using csum6 (cube_cong_sig a) (cube_cong_sig b) (cube_cong_sig c) (cube_cong_sig d) (cube_cong_sig e) (cube_cong_sig f)

theorem c6_sig_bounds (a b c d e f : Int) : -6 ≤ cubeSumResid [r3 a,r3 b,r3 c,r3 d,r3 e,r3 f] ∧ cubeSumResid [r3 a,r3 b,r3 c,r3 d,r3 e,r3 f] ≤ 6 := by
  have ha := sig_bounds a; have hb := sig_bounds b; have hc := sig_bounds c; have hd := sig_bounds d; have he := sig_bounds e; have hf := sig_bounds f
  simp [cubeSumResid, sixsum, sig_r3]
  omega

theorem q6_sig (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : Int) : Cong 3 (Q6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5) (momentQ [r3 a0,r3 a1,r3 a2,r3 a3,r3 a4,r3 a5] [r3 b0,r3 b1,r3 b2,r3 b3,r3 b4,r3 b5]) := by
  have h (a b : Int) := cmul (cmul (sig_cong a) (sig_cong a)) (sig_cong b)
  simpa [Q6,momentQ,sixsum,sig_r3] using csum6 (h a0 b0) (h a1 b1) (h a2 b2) (h a3 b3) (h a4 b4) (h a5 b5)

theorem l6_sig (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : Int) : Cong 3 (L6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5) (momentL [r3 a0,r3 a1,r3 a2,r3 a3,r3 a4,r3 a5] [r3 b0,r3 b1,r3 b2,r3 b3,r3 b4,r3 b5]) := by
  have h (a b : Int) := cmul (cmul (sig_cong a) (sig_cong b)) (sig_cong b)
  simpa [L6,momentL,sixsum,sig_r3] using csum6 (h a0 b0) (h a1 b1) (h a2 b2) (h a3 b3) (h a4 b4) (h a5 b5)

theorem r3_nonzero (n : Int) : (r3 n).val ≠ 0 ↔ n%3 ≠ 0 := by
  have h := modFin_val 3 (by decide) n
  change ((modFin 3 _ n).val ≠ 0 ↔ n%3 ≠ 0)
  omega

theorem r3_ne_zero (n : Int) : r3 n ≠ 0 ↔ n%3 ≠ 0 := by
  rw [← r3_nonzero]
  constructor
  · intro h hval
    apply h
    exact Fin.ext hval
  · intro h hzero
    apply h
    rw [hzero]
    rfl

theorem exceptionalResidueActual (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : Int)
    (hc : C6 a0 a1 a2 a3 a4 a5 = 0)
    (hp : a0%3 ≠ 0 ∨ a1%3 ≠ 0 ∨ a2%3 ≠ 0 ∨ a3%3 ≠ 0 ∨ a4%3 ≠ 0 ∨ a5%3 ≠ 0)
    (hq : Q6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 = 0)
    (hl : L6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 = 0)
    (hn : C6 b0 b1 b2 b3 b4 b5 % 9 = 4) :
    pairExists [r3 a0,r3 a1,r3 a2,r3 a3,r3 a4,r3 a5] [r3 b0,r3 b1,r3 b2,r3 b3,r3 b4,r3 b5] = true := by
  have ha := c6_sig a0 a1 a2 a3 a4 a5
  have hb := c6_sig b0 b1 b2 b3 b4 b5
  have haBound := c6_sig_bounds a0 a1 a2 a3 a4 a5
  have hbBound := c6_sig_bounds b0 b1 b2 b3 b4 b5
  have hq' := q6_sig a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5
  have hl' := l6_sig a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5
  unfold Cong at ha hb hq' hl'
  rw [hc] at ha; rw [hn] at hb; rw [hq] at hq'; rw [hl] at hl'
  have ha0 : cubeSumResid [r3 a0,r3 a1,r3 a2,r3 a3,r3 a4,r3 a5] = 0 := by omega
  have hb0 : cubeSumResid [r3 b0,r3 b1,r3 b2,r3 b3,r3 b4,r3 b5] = 4 ∨ cubeSumResid [r3 b0,r3 b1,r3 b2,r3 b3,r3 b4,r3 b5] = -5 := by omega
  have hp0 : ([r3 a0,r3 a1,r3 a2,r3 a3,r3 a4,r3 a5]).any (fun x => decide (x.val ≠ 0)) = true := by
    simpa [List.any, Bool.or_eq_true, r3_ne_zero] using hp
  apply residueTable (r3 b0) (r3 b1) (r3 b2) (r3 b3) (r3 b4) (r3 b5) hb0 (r3 a0) (r3 a1) (r3 a2) (r3 a3) (r3 a4) (r3 a5) ha0 hp0
  · omega
  · omega

#print axioms exceptionalResidueActual

-- Lifting finite arithmetic certificates to all integers.
theorem cdown {m n a b : Int} (hd : m ∣ n) (h : Cong n a b) : Cong m a b := by
  unfold Cong at *
  rw [← Int.emod_emod_of_dvd a hd, ← Int.emod_emod_of_dvd b hd, h]

theorem pairCubeTable : ∀ a b : Fin 27,
  let x : Int := a.val
  let y : Int := b.val
  x%3 ≠ 0 → (x*x*x+y*y*y)%27=0 → (x+y)%9=0 := by decide

theorem twoUnitCube (a b : Int) (hu : a%3 ≠ 0) (hc : (a*a*a+b*b*b)%27=0) : (a+b)%9=0 := by
  have ha := modFin_val 27 (by decide) a
  have hb := modFin_val 27 (by decide) b
  have h := pairCubeTable (modFin 27 (by decide) a) (modFin 27 (by decide) b)
  simp only [ha,hb] at h
  change (a%27)%3 ≠ 0 → ((a%27)*(a%27)*(a%27)+(b%27)*(b%27)*(b%27))%27=0 → (a%27+b%27)%9=0 at h
  have h3 := Int.emod_emod_of_dvd a (by decide : (3:Int) ∣ 27)
  have he := cadd (cmul (cmul (cself 27 a) (cself 27 a)) (cself 27 a)) (cmul (cmul (cself 27 b) (cself 27 b)) (cself 27 b))
  unfold Cong at he
  have h9 := h (by omega) (by omega)
  have he9 := cdown (by decide : (9:Int) ∣ 27) (cadd (cself 27 a) (cself 27 b))
  unfold Cong at he9
  omega

theorem zeroCube27 (a : Int) (h : a%3=0) : (a*a*a)%27=0 := by
  have ht : ∀ x : Fin 27, ((x.val : Int)%3=0) → (((x.val : Int)*x.val*x.val)%27=0) := by decide
  have ha := modFin_val 27 (by decide) a
  have hm := Int.emod_emod_of_dvd a (by decide : (3:Int) ∣ 27)
  have he := cmul (cmul (cself 27 a) (cself 27 a)) (cself 27 a)
  unfold Cong at he
  have hh := ht (modFin 27 (by decide) a)
  rw [ha] at hh
  change (a%27)%3=0 → ((a%27)*(a%27)*(a%27))%27=0 at hh
  have hv := hh (hm.trans h)
  exact he.trans hv

theorem zeroSquare9 (a b : Int) (h : a%3=0) : (a*a*b)%9=0 := by
  have ht : ∀ x y : Fin 9, ((x.val : Int)%3=0) → (((x.val : Int)*x.val*y.val)%9=0) := by decide
  have ha := modFin_val 9 (by decide) a
  have hb := modFin_val 9 (by decide) b
  have hm := Int.emod_emod_of_dvd a (by decide : (3:Int) ∣ 9)
  have he := cmul (cmul (cself 9 a) (cself 9 a)) (cself 9 b)
  unfold Cong at he
  have hh := ht (modFin 9 (by decide) a) (modFin 9 (by decide) b)
  rw [ha,hb] at hh
  change (a%9)%3=0 → ((a%9)*(a%9)*(b%9))%9=0 at hh
  have hv := hh (hm.trans h)
  exact he.trans hv

theorem pairMomentTable : ∀ a b c d : Fin 9,
  let x : Int := a.val
  let y : Int := b.val
  let u : Int := c.val
  let v : Int := d.val
  x%3 ≠ 0 → (x+y)%9=0 → (x*x*u+y*y*v)%9=0 → (u+v)%9=0 := by decide

theorem twoUnitMoment (a b c d : Int) (hu : a%3 ≠ 0) (hs : (a+b)%9=0)
    (hq : (a*a*c+b*b*d)%9=0) : (c+d)%9=0 := by
  have ha := modFin_val 9 (by decide) a
  have hb := modFin_val 9 (by decide) b
  have hc := modFin_val 9 (by decide) c
  have hd := modFin_val 9 (by decide) d
  have h := pairMomentTable (modFin 9 (by decide) a) (modFin 9 (by decide) b) (modFin 9 (by decide) c) (modFin 9 (by decide) d)
  simp only [ha,hb,hc,hd] at h
  change (a%9)%3 ≠ 0 → (a%9+b%9)%9=0 → ((a%9)*(a%9)*(c%9)+(b%9)*(b%9)*(d%9))%9=0 → (c%9+d%9)%9=0 at h
  have h3 := Int.emod_emod_of_dvd a (by decide : (3:Int) ∣ 9)
  have hs' := cadd (cself 9 a) (cself 9 b)
  have hq' := cadd (cmul (cmul (cself 9 a) (cself 9 a)) (cself 9 c)) (cmul (cmul (cself 9 b) (cself 9 b)) (cself 9 d))
  have hd' := cadd (cself 9 c) (cself 9 d)
  unfold Cong at hs' hq' hd'
  have hh := h (by omega) (by omega) (by omega)
  omega

theorem normalizedPair9 (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : Int)
    (hu : a0%3 ≠ 0) (h2 : a2%3=0) (h3 : a3%3=0) (h4 : a4%3=0) (h5 : a5%3=0)
    (hc : C6 a0 a1 a2 a3 a4 a5=0)
    (hq : Q6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5=0) :
    (a0+a1)%9=0 ∧ (b0+b1)%9=0 := by
  have hc' := csum6 (rfl : Cong 27 (a0*a0*a0) (a0*a0*a0)) (rfl : Cong 27 (a1*a1*a1) (a1*a1*a1))
    (czero (zeroCube27 a2 h2)) (czero (zeroCube27 a3 h3)) (czero (zeroCube27 a4 h4)) (czero (zeroCube27 a5 h5))
  have hq' := csum6 (rfl : Cong 9 (a0*a0*b0) (a0*a0*b0)) (rfl : Cong 9 (a1*a1*b1) (a1*a1*b1))
    (czero (zeroSquare9 a2 b2 h2)) (czero (zeroSquare9 a3 b3 h3)) (czero (zeroSquare9 a4 b4 h4)) (czero (zeroSquare9 a5 b5 h5))
  unfold Cong at hc' hq'
  simp only [Int.add_zero] at hc' hq'
  change C6 a0 a1 a2 a3 a4 a5 % 27 = _ at hc'
  change Q6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 % 9 = _ at hq'
  rw [hc] at hc'
  rw [hq] at hq'
  have hs := twoUnitCube a0 a1 hu (by omega)
  exact ⟨hs, twoUnitMoment a0 a1 b0 b1 hu hs (by omega)⟩

#print axioms normalizedPair9
end ExceptionalCube61
