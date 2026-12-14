import Std

/-!
Literal-norm finite certificate for Agent130's all-threshold theorem with
three equal active categories and rank two.

Scope: exactly the 190 early comparisons with 5 <= r <= 23 and
2*r+2 <= s <= 3*r-3.  This file does not formalize the analytic reduction,
the binomial-median theorem, or arbitrary silent-probability thinning.

The integer numerator sums multinomial word counts over every count triple
and evaluates the literal top-two norm for each of the three extra labels.
All closed computation is requested through the ordinary Lean kernel.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace UniformAllThresholdsFinite130

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

/-- Sum of the two largest of four nonnegative coordinates: maximum pair sum. -/
def topTwo (r x y z : Nat) : Nat :=
  max (r + x) (max (r + y) (max (r + z)
    (max (x + y) (max (x + z) (y + z)))))

def positiveLabels (r x y z : Nat) : Nat :=
  let baseline := topTwo (r + 1) x y z
  (if topTwo r (x + 1) y z = baseline + 1 then 1 else 0) +
  (if topTwo r x (y + 1) z = baseline + 1 then 1 else 0) +
  (if topTwo r x y (z + 1) = baseline + 1 then 1 else 0)

def negativeLabels (r x y z : Nat) : Nat :=
  let baseline := topTwo (r + 1) x y z
  (if baseline = topTwo r (x + 1) y z + 1 then 1 else 0) +
  (if baseline = topTwo r x (y + 1) z + 1 then 1 else 0) +
  (if baseline = topTwo r x y (z + 1) + 1 then 1 else 0)

def wordCount (s x y z : Nat) : Nat :=
  factorial s / (factorial x * factorial y * factorial z)

def sumThrough (n : Nat) (f : Nat → Nat) : Nat :=
  ((List.range (n + 1)).map f).foldl (· + ·) 0

/-- Numerator of A_r(s), with probability denominator 3^(s+1). -/
def positiveMass (r s : Nat) : Nat :=
  sumThrough s fun x =>
    sumThrough (s - x) fun y =>
      let z := s - x - y
      wordCount s x y z * positiveLabels r x y z

/-- Numerator of B_r(s), with probability denominator 3^(s+1). -/
def negativeMass (r s : Nat) : Nat :=
  sumThrough s fun x =>
    sumThrough (s - x) fun y =>
      let z := s - x - y
      wordCount s x y z * negativeLabels r x y z

abbrev PositiveDeterminant (r s : Nat) : Prop :=
  positiveMass r s * negativeMass r (s + 1) <
    positiveMass r (s + 1) * negativeMass r s

/-- Closed factorial cache; the generic definition remains the semantic target. -/
def factorialTable : Array Nat := #[
    1,
    1,
    2,
    6,
    24,
    120,
    720,
    5040,
    40320,
    362880,
    3628800,
    39916800,
    479001600,
    6227020800,
    87178291200,
    1307674368000,
    20922789888000,
    355687428096000,
    6402373705728000,
    121645100408832000,
    2432902008176640000,
    51090942171709440000,
    1124000727777607680000,
    25852016738884976640000,
    620448401733239439360000,
    15511210043330985984000000,
    403291461126605635584000000,
    10888869450418352160768000000,
    304888344611713860501504000000,
    8841761993739701954543616000000,
    265252859812191058636308480000000,
    8222838654177922817725562880000000,
    263130836933693530167218012160000000,
    8683317618811886495518194401280000000,
    295232799039604140847618609643520000000,
    10333147966386144929666651337523200000000,
    371993326789901217467999448150835200000000,
    13763753091226345046315979581580902400000000,
    523022617466601111760007224100074291200000000,
    20397882081197443358640281739902897356800000000,
    815915283247897734345611269596115894272000000000,
    33452526613163807108170062053440751665152000000000,
    1405006117752879898543142606244511569936384000000000,
    60415263063373835637355132068513997507264512000000000,
    2658271574788448768043625811014615890319638528000000000,
    119622220865480194561963161495657715064383733760000000000,
    5502622159812088949850305428800254892961651752960000000000,
    258623241511168180642964355153611979969197632389120000000000,
    12413915592536072670862289047373375038521486354677760000000000,
    608281864034267560872252163321295376887552831379210240000000000,
    30414093201713378043612608166064768844377641568960512000000000000,
    1551118753287382280224243016469303211063259720016986112000000000000,
    80658175170943878571660636856403766975289505440883277824000000000000,
    4274883284060025564298013753389399649690343788366813724672000000000000,
    230843697339241380472092742683027581083278564571807941132288000000000000,
    12696403353658275925965100847566516959580321051449436762275840000000000000,
    710998587804863451854045647463724949736497978881168458687447040000000000000,
    40526919504877216755680601905432322134980384796226602145184481280000000000000,
    2350561331282878571829474910515074683828862318181142924420699914240000000000000,
    138683118545689835737939019720389406345902876772687432540821294940160000000000000,
    8320987112741390144276341183223364380754172606361245952449277696409600000000000000,
    507580213877224798800856812176625227226004528988036003099405939480985600000000000000,
    31469973260387937525653122354950764088012280797258232192163168247821107200000000000000,
    1982608315404440064116146708361898137544773690227268628106279599612729753600000000000000,
    126886932185884164103433389335161480802865516174545192198801894375214704230400000000000000,
    8247650592082470666723170306785496252186258551345437492922123134388955774976000000000000000,
    544344939077443064003729240247842752644293064388798874532860126869671081148416000000000000000,
    36471110918188685288249859096605464427167635314049524593701628500267962436943872000000000000000]

def factorialCached (n : Nat) : Nat :=
  if n < 68 then factorialTable[n]! else factorial n

/-- Every cached entry is independently checked against the recursive factorial. -/
theorem factorialCached_small :
    ∀ n : Fin 68, factorialCached n.val = factorial n.val := by
  decide +kernel

theorem factorialCached_eq (n : Nat) : factorialCached n = factorial n := by
  by_cases hn : n < 68
  · exact factorialCached_small ⟨n, hn⟩
  · simp [factorialCached, hn]

/-- Skip the multinomial division when its label multiplicity is zero. -/
def scaledCachedWordCount (s x y z k : Nat) : Nat :=
  if k = 0 then 0 else
    factorialCached s /
      (factorialCached x * factorialCached y * factorialCached z) * k

theorem scaledCachedWordCount_eq (s x y z k : Nat) :
    scaledCachedWordCount s x y z k = wordCount s x y z * k := by
  by_cases hk : k = 0 <;>
    simp [scaledCachedWordCount, hk, factorialCached_eq, wordCount]

def fastPositiveMass (r s : Nat) : Nat :=
  sumThrough s fun x =>
    sumThrough (s - x) fun y =>
      let z := s - x - y
      scaledCachedWordCount s x y z (positiveLabels r x y z)

def fastNegativeMass (r s : Nat) : Nat :=
  sumThrough s fun x =>
    sumThrough (s - x) fun y =>
      let z := s - x - y
      scaledCachedWordCount s x y z (negativeLabels r x y z)

theorem fastPositiveMass_eq (r s : Nat) :
    fastPositiveMass r s = positiveMass r s := by
  simp only [fastPositiveMass, positiveMass, scaledCachedWordCount_eq]

theorem fastNegativeMass_eq (r s : Nat) :
    fastNegativeMass r s = negativeMass r s := by
  simp only [fastNegativeMass, negativeMass, scaledCachedWordCount_eq]

abbrev FastPositiveDeterminant (r s : Nat) : Prop :=
  fastPositiveMass r s * fastNegativeMass r (s + 1) <
    fastPositiveMass r (s + 1) * fastNegativeMass r s

/-- The complete finite gap, with the original literal-norm multinomial semantics. -/
theorem finite_early_determinants :
    ∀ r : Fin 24, ∀ s : Fin 67,
      5 ≤ r.val → 2 * r.val + 2 ≤ s.val →
      s.val ≤ 3 * r.val - 3 → PositiveDeterminant r.val s.val := by
  have cached : ∀ r : Fin 24, ∀ s : Fin 67,
      5 ≤ r.val → 2 * r.val + 2 ≤ s.val →
      s.val ≤ 3 * r.val - 3 → FastPositiveDeterminant r.val s.val := by
    decide +kernel
  intro r s hr hs hsr
  simpa only [FastPositiveDeterminant, fastPositiveMass_eq,
    fastNegativeMass_eq] using cached r s hr hs hsr

#print axioms UniformAllThresholdsFinite130.factorialCached_small
#print axioms UniformAllThresholdsFinite130.factorialCached_eq
#print axioms UniformAllThresholdsFinite130.scaledCachedWordCount_eq
#print axioms UniformAllThresholdsFinite130.fastPositiveMass_eq
#print axioms UniformAllThresholdsFinite130.fastNegativeMass_eq
#print axioms UniformAllThresholdsFinite130.finite_early_determinants

end UniformAllThresholdsFinite130
