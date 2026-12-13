import Std

namespace RegularQRacah79
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def q : Rat := 1/2
def a : Rat := 16
def b : Rat := 1/1024
def c : Rat := 1/2
def d : Rat := 3/4
def h : Rat := a*b*c/d/q

def poch (u : Rat) (k : Nat) : Rat :=
  ((List.range k).map (fun i => 1-u*q^i)).foldl (·*·) 1

def sumR (f : Nat → Rat) (n : Nat) : Rat :=
  ((List.range n).map f).foldl (·+·) 0

def p (n x : Nat) : Rat := sumR (fun k =>
  poch (1/q^n) k * poch (h*q^n) k * poch (1/q^x) k *
  poch (d*q^x) k * q^k /
    (poch a k * poch b k * poch c k * poch q k)) (min n x + 1)

def coord (rho : Rat) (x : Int) : Rat := (1/q^x-1)*(1-rho*q^x)
def X (x : Int) : Rat := coord d x ^ 2 + (73/28)*coord d x
def E (n : Int) : Rat := coord h n

def r : Array (Array Rat) := #[
  #[10857769065/104050688, -1365274649365/19925706752, 19275484665/2209805824, 0, 0],
  #[-30040277355/208646144, 868361363365/6155061248, -61995981405/1553950496, 2340759435/887971712, 0],
  #[5936719635/149817344, -123971775255/1437310144, 13351795960127655/247182849324544, -243298652585/23109840064, 7681065/30169504],
  #[0, 48625389855/3551886848, -137950336015695/5454810226816, 1240505186785/99696270464, -120133695/105610456],
  #[0, 0, 107019441408915/43738178084992, -2952045287235/648659420752, 3731038545/4225794272]]

def inverse : Array (Array Rat) := #[
  #[752/46787, 3461832/34460425, 294098364/1402708775, 21094352207082/63653953103425, 21795959834523/63653953103425],
  #[14068296/416544661, 59417448156/306801163775, 19532511558/65383854575, 335041147289079/2967074054868025, -65387879503569/102312898443725],
  #[1583125236/21681502609, 1094731100694/3193852115095, 87064070908059/650027442768925, -1428641707776890607/1552515543887104025, 3966864689883186/10707003750945545],
  #[448816004406/2558833852523, 172569753694107/376935909813965, -448277602598343/401653018654225, 539058989595910014/959301890476540925, -523103036028552/6615875106734765],
  #[5514377838134319/7858178761098133, -16543133514402957/15111882232881025, 305143437683322/644113013204765, -132345068115223656/1538389611307288345, 1394941429409472/265239588156429025]]

def coeff (j n : Nat) : Rat := (r[j]!).getD n 0

def G (u : Rat) (n : Int) : Rat :=
  (([-2,-1,1,2] : List Int).map (fun k => u+E n-E (n+k))).foldl (·*·) 1

def I (z : Rat) : Rat := -1526119763025/15032385536 - (123271858655/176160768)*z - (210761836595/117440512)*z^2 + (23761875/229376)*z^3

theorem physical : 0 < q ∧ q < 1 ∧ a = 1/q^4 ∧ 0 < a*b ∧ a*b < d ∧ d < 1 ∧ q*d < c ∧ c < 1 ∧ h < q^3 := by decide +kernel

theorem nonzero_denominator : ∀ k : Fin 5, poch a k.val * poch b k.val * poch c k.val * poch q k.val ≠ 0 := by decide +kernel

theorem direct_recurrence : ∀ n x : Fin 5,
    X (Int.ofNat x.val) * p n.val x.val =
      sumR (fun j => coeff j n.val * p j x.val) 5 := by decide +kernel

theorem closure_entries : ∀ j n : Fin 5,
    G (E (Int.ofNat j.val)-E (Int.ofNat n.val)) (Int.ofNat n.val) * coeff j.val n.val =
      (if j=n then -I (E (Int.ofNat n.val)) else 0) := by decide +kernel

theorem energy_distinct : ∀ i j : Fin 5, i ≠ j → E (Int.ofNat i.val) ≠ E (Int.ofNat j.val) := by decide +kernel

-- All source denominators in the physical potential and recurrence are nonzero.
theorem no_boundary_poles : ∀ i j : Fin 5, j.val < 3 →
    1-d*q^(2*(Int.ofNat i.val)+Int.ofNat j.val-1) ≠ 0 ∧
    1-h*q^(2*(Int.ofNat i.val)+Int.ofNat j.val-1) ≠ 0 := by decide +kernel

theorem no_formal_gap : ∀ n : Fin 5, G 0 (Int.ofNat n.val) ≠ 0 := by decide +kernel

theorem basis_inverse : ∀ i j : Fin 5,
    sumR (fun k => (inverse[i.val]!).getD k 0 * p j.val k) 5 =
      (if i=j then 1 else 0) := by decide +kernel

def eta (rho w : Rat) : Rat := 1/w+rho*w-1-rho
def mult (z : Rat) : Rat := z^2+(73/28)*z

theorem permitted (w : Rat) (hw : w≠0) :
  mult (eta d w)-mult (eta d (w/q)) =
    (eta d w-eta d (w/q))*((3/2)*eta (d/q) w+20/7) := by
  unfold mult eta d q; grind

theorem zero_laurent_constant : (1+d)^2+2*d-(73/28)*(1+d)=0 := by decide +kernel

theorem cubic_leading : (23761875/229376 : Rat) ≠ 0 := by decide +kernel

def poly4 (c0 c1 c2 c3 c4 z : Rat) : Rat := c0+c1*z+c2*z^2+c3*z^3+c4*z^4

theorem nodes : E 0=0 ∧ E 1=95/96 ∧ E 2=191/64 ∧ E 3=2681/384 ∧ E 4=3835/256 := by decide +kernel

theorem noQuartic (c0 c1 c2 c3 c4 : Rat)
    (hh : ∀ n : Fin 5, poly4 c0 c1 c2 c3 c4 (E (Int.ofNat n.val)) = -G 0 (Int.ofNat n.val)*coeff n.val n.val) : c4=0 := by
  have h0 := hh (0 : Fin 5)
  have h1 := hh (1 : Fin 5)
  have h2 := hh (2 : Fin 5)
  have h3 := hh (3 : Fin 5)
  have h4 := hh (4 : Fin 5)
  have v0 : E 0 = 0 := nodes.1
  have v1 : E 1 = 95/96 := nodes.2.1
  have v2 : E 2 = 191/64 := nodes.2.2.1
  have v3 : E 3 = 2681/384 := nodes.2.2.2.1
  have v4 : E 4 = 3835/256 := nodes.2.2.2.2
  change poly4 c0 c1 c2 c3 c4 (E 0) = -G 0 0 * coeff 0 0 at h0
  change poly4 c0 c1 c2 c3 c4 (E 1) = -G 0 1 * coeff 1 1 at h1
  change poly4 c0 c1 c2 c3 c4 (E 2) = -G 0 2 * coeff 2 2 at h2
  change poly4 c0 c1 c2 c3 c4 (E 3) = -G 0 3 * coeff 3 3 at h3
  change poly4 c0 c1 c2 c3 c4 (E 4) = -G 0 4 * coeff 4 4 at h4
  have r0 : -G 0 0 * coeff 0 0 = -1526119763025/15032385536 := by decide +kernel
  have r1 : -G 0 1 * coeff 1 1 = -2652843965080075/1082331758592 := by decide +kernel
  have r2 : -G 0 2 * coeff 2 2 = -22252993266879425/1443109011456 := by decide +kernel
  have r3 : -G 0 3 * coeff 3 3 = -990735669951774175/17317308137472 := by decide +kernel
  have r4 : -G 0 4 * coeff 4 4 = -1502222857011374875/23089744183296 := by decide +kernel
  rw [v0,r0] at h0
  rw [v1,r1] at h1
  rw [v2,r2] at h2
  rw [v3,r3] at h3
  rw [v4,r4] at h4
  unfold poly4 at h0 h1 h2 h3 h4
  grind

#print axioms physical
#print axioms nonzero_denominator
#print axioms direct_recurrence
#print axioms closure_entries
#print axioms energy_distinct
#print axioms no_boundary_poles
#print axioms no_formal_gap
#print axioms basis_inverse
#print axioms permitted
#print axioms zero_laurent_constant
#print axioms cubic_leading
#print axioms noQuartic
end RegularQRacah79
