import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-! Order certificates for the literal MO 311457 Dickson test, Agent 48.
Integer-congruence recurrence scaffolding follows Dickson40.lean (Agent 40).
The general arbitrary-index order-to-acceptance bridge and concrete n=3..6
certificates are new. No prime testing or primality hypothesis is used. -/
namespace DicksonOrder48

def Cong (n a b : Int) : Prop := a % n = b % n

theorem Cong.refl (n a : Int) : Cong n a a := rfl
theorem Cong.trans {n a b c : Int} (h : Cong n a b) (g : Cong n b c) : Cong n a c := Eq.trans h g

theorem Cong.symm {n a b : Int} (h : Cong n a b) : Cong n b a := Eq.symm h

theorem Cong.add {n a b c d : Int} (h : Cong n a b) (g : Cong n c d) : Cong n (a+c) (b+d) := by
  unfold Cong at *
  calc
    (a+c)%n = (a%n+c%n)%n := Int.add_emod ..
    _ = (b%n+d%n)%n := by rw [h,g]
    _ = (b+d)%n := (Int.add_emod ..).symm

theorem Cong.sub {n a b c d : Int} (h : Cong n a b) (g : Cong n c d) : Cong n (a-c) (b-d) := by
  unfold Cong at *
  calc
    (a-c)%n = (a%n-c%n)%n := Int.sub_emod ..
    _ = (b%n-d%n)%n := by rw [h,g]
    _ = (b-d)%n := (Int.sub_emod ..).symm

theorem Cong.mul {n a b c d : Int} (h : Cong n a b) (g : Cong n c d) : Cong n (a*c) (b*d) := by
  unfold Cong at *
  calc
    (a*c)%n = (a%n*(c%n))%n := Int.mul_emod ..
    _ = (b%n*(d%n))%n := by rw [h,g]
    _ = (b*d)%n := (Int.mul_emod ..).symm

theorem Cong.pow {n a b : Int} (h : Cong n a b) (k : Nat) : Cong n (a^k) (b^k) := by
  induction k with
  | zero => simp [Cong]
  | succ k ih => simpa only [Int.pow_succ] using Cong.mul ih h

theorem Cong.residue (n a : Int) : Cong n (a%n) a := by simp [Cong]

def dpair (a : Int) : Nat → Int × Int
  | 0 => (2,a)
  | k+1 => let (u,v) := dpair a k; (v,a*v-u)

def mpair (n a : Int) : Nat → Int × Int
  | 0 => (2%n,a%n)
  | k+1 => let (u,v) := mpair n a k; (v,(a*v-u)%n)

def mdick (n a : Int) (k : Nat) : Int := (mpair n a k).1

theorem mpair_correct (n a : Int) (k : Nat) :
    Cong n (mpair n a k).1 (dpair a k).1 ∧ Cong n (mpair n a k).2 (dpair a k).2 := by
  induction k with
  | zero => exact ⟨Cong.residue n 2,Cong.residue n a⟩
  | succ k ih =>
    change Cong n (mpair n a k).2 (dpair a k).2 ∧
      Cong n ((a*(mpair n a k).2-(mpair n a k).1)%n) (a*(dpair a k).2-(dpair a k).1)
    exact ⟨ih.2,Cong.trans (Cong.residue ..) (Cong.sub (Cong.mul (Cong.refl n a) ih.2) ih.1)⟩

theorem trace_recurrence {n a z w : Int} (ha : Cong n a (z+w)) (hzw : Cong n (z*w) 1) (k : Nat) :
    Cong n (dpair a k).1 (z^k+w^k) ∧ Cong n (dpair a k).2 (z^(k+1)+w^(k+1)) := by
  induction k with
  | zero => simpa [dpair,Int.pow_succ] using And.intro (Cong.refl n 2) ha
  | succ k ih =>
    change Cong n (dpair a k).2 (z^(k+1)+w^(k+1)) ∧
      Cong n (a*(dpair a k).2-(dpair a k).1) (z^(k+2)+w^(k+2))
    refine ⟨ih.2,Cong.trans (Cong.sub (Cong.mul ha ih.2) ih.1) ?_⟩
    have he : (z+w)*(z^(k+1)+w^(k+1))-(z^k+w^k) =
        (z^(k+2)+w^(k+2))+(z*w*(z^k+w^k)-(z^k+w^k)) := by
      rw [show k+2=k+1+1 by omega,Int.pow_succ z (k+1),Int.pow_succ w (k+1),Int.pow_succ z k,Int.pow_succ w k]
      grind
    rw [he]
    have hz : Cong n (z*w*(z^k+w^k)) (1*(z^k+w^k)) := Cong.mul hzw (Cong.refl ..)
    have hzero : Cong n (z*w*(z^k+w^k)-(z^k+w^k)) 0 := by
      simpa using Cong.sub hz (Cong.refl n (z^k+w^k))
    simpa using Cong.add (Cong.refl n (z^(k+2)+w^(k+2))) hzero

theorem trace_mod {n a z w : Int} (ha : Cong n a (z+w)) (hzw : Cong n (z*w) 1) (k : Nat) :
    Cong n (mdick n a k) (z^k+w^k) :=
  Cong.trans (mpair_correct n a k).1 (trace_recurrence ha hzw k).1

theorem mpair_reduced (n a : Int) (k : Nat) :
    (mpair n a k).1%n=(mpair n a k).1 ∧ (mpair n a k).2%n=(mpair n a k).2 := by
  induction k with
  | zero => simp [mpair]
  | succ k ih =>
    change (mpair n a k).2%n=(mpair n a k).2 ∧
      ((a*(mpair n a k).2-(mpair n a k).1)%n)%n=(a*(mpair n a k).2-(mpair n a k).1)%n
    exact ⟨ih.2,Int.emod_emod ..⟩

theorem extend_trace {n s z w : Int} {k : Nat} (hs : Cong n s (z^k+w^k))
    (hzw : Cong n (z*w) 1) (l : Nat) :
    Cong n (mdick n s l) (z^(k*l)+w^(k*l)) := by
  have hu : Cong n (z^k*w^k) 1 := by
    simpa only [Int.mul_pow,Int.one_pow] using Cong.pow hzw k
  simpa only [Int.pow_mul] using trace_mod hs hu l

def sourceN (b n : Nat) : Nat := b^(2^n)+1

def sourceS0 (b n : Nat) (a : Int) : Int :=
  mdick (sourceN b n) (mdick (sourceN b n) a (b/2)) (b/2)

def sourceIter (b n : Nat) (a : Int) : Nat → Int
  | 0 => sourceS0 b n a
  | t+1 => mdick (sourceN b n) (sourceIter b n a t) b

def sourceFinal (b n : Nat) (a : Int) : Int := sourceIter b n a (2^n-2)

def index (b n : Nat) : Nat := (b/2)*(b/2)*b^(2^n-2)

theorem sourceIter_trace {b n : Nat} {a z w : Int}
    (ha : Cong (sourceN b n) a (z+w)) (hzw : Cong (sourceN b n) (z*w) 1) (t : Nat) :
    Cong (sourceN b n) (sourceIter b n a t)
      (z^((b/2)*(b/2)*b^t)+w^((b/2)*(b/2)*b^t)) := by
  induction t with
  | zero =>
    simpa [sourceIter,sourceS0] using extend_trace (trace_mod ha hzw (b/2)) hzw (b/2)
  | succ t ih =>
    simpa [sourceIter,Nat.pow_succ,Nat.mul_assoc] using extend_trace ih hzw b

theorem sourceIter_reduced (b n : Nat) (a : Int) (t : Nat) :
    sourceIter b n a t % (sourceN b n : Int) = sourceIter b n a t := by
  cases t with
  | zero => exact (mpair_reduced ..).1
  | succ t => exact (mpair_reduced ..).1

/-- A trace of inverse units passes if the doubled total exponent is a half-order.
This is the actual nested recurrence, not a surrogate definition. -/
theorem source_accepts_of_order {b n r j : Nat} {a z w : Int}
    (ha : Cong (sourceN b n) a (z+w))
    (hzw : Cong (sourceN b n) (z*w) 1)
    (hk : index b n = 2^r*(2*j+1))
    (hhalf : Cong (sourceN b n) (z^(2^(r+1))) (-1)) :
    sourceFinal b n a = 0 := by
  let N : Int := sourceN b n
  let K := index b n
  have htrace : Cong N (sourceFinal b n a) (z^K+w^K) := sourceIter_trace ha hzw _
  have he : 2*K=2^(r+1)*(2*j+1) := by
    dsimp [K]
    rw [hk,Nat.pow_succ]
    grind
  have hodd : (-1:Int)^(2*j+1) = -1 := by
    rw [Int.pow_add,Int.pow_mul]
    simp [Int.one_pow]
  have hp := Cong.pow hhalf (2*j+1)
  rw [hodd,←Int.pow_mul,←he] at hp
  have hu : Cong N (z^K*w^K) 1 := by
    simpa only [Int.mul_pow,Int.one_pow] using Cong.pow hzw K
  have hmul := Cong.mul (Cong.refl N (z^K)) hu
  have hmul' : Cong N (z^(2*K)*w^K) (z^K) := by
    rw [show 2*K=K+K by omega,Int.pow_add]
    simpa only [Int.mul_assoc,Int.mul_one] using hmul
  have hz : Cong N (z^K) (-w^K) := by
    have h := Cong.mul hp (Cong.refl N (w^K))
    simpa using Cong.trans hmul'.symm h
  have hzero : Cong N (z^K+w^K) 0 := by
    have h := Cong.add hz (Cong.refl N (w^K))
    rw [show -(w^K)+w^K=0 by omega] at h
    exact h
  have hf := Cong.trans htrace hzero
  unfold Cong at hf
  change sourceIter b n a (2^n-2) % (sourceN b n : Int) = 0 % (sourceN b n : Int) at hf
  rw [Int.zero_emod,sourceIter_reduced] at hf
  exact hf

/-- Repeated squaring; t steps calculate z^(2^t) modulo N. -/
def squareMod (N z : Int) : Nat → Int
  | 0 => z%N
  | t+1 => let y := squareMod N z t; (y*y)%N

theorem squareMod_correct (N z : Int) (t : Nat) : Cong N (squareMod N z t) (z^(2^t)) := by
  induction t with
  | zero => simpa [squareMod,Int.pow_one] using Cong.residue N z
  | succ t ih =>
    change Cong N (((squareMod N z t)*(squareMod N z t))%N) (z^(2^(t+1)))
    have h := Cong.trans (Cong.residue N _) (Cong.mul ih ih)
    rw [Nat.pow_succ,Int.pow_mul,Int.pow_succ,Int.pow_one]
    exact h

/-- Concrete order-certificate form; all arithmetic assumptions can be reduced
without evaluating the exponentially large unmodded powers. -/
theorem source_accepts_certificate {b n r j : Nat} {a z w : Int}
    (ha : Cong (sourceN b n) a (z+w)) (hzw : Cong (sourceN b n) (z*w) 1)
    (hk : index b n = 2^r*(2*j+1))
    (hs : Cong (sourceN b n) (squareMod (sourceN b n) z (r+1)) (-1)) :
    sourceFinal b n a=0 :=
  source_accepts_of_order ha hzw hk (Cong.trans (squareMod_correct ..).symm hs)

#print axioms sourceIter_trace
#print axioms source_accepts_of_order
#print axioms squareMod_correct
#print axioms source_accepts_certificate

/-- Jacobi reciprocity, supplementary law and numerator reduction, stated as
explicit mathematical hypotheses on a function J. The usual Jacobi symbol
on positive odd denominators satisfies these classical laws. No axiom is
added to Lean. -/
def twoSign (n : Nat) : Int := if n%8=3 ∨ n%8=5 then -1 else 1
def swapSign (a n : Nat) : Int := if a%4=3 ∧ n%4=3 then -1 else 1

structure JacobiLaws (J : Nat → Nat → Int) : Prop where
  one : ∀ a, J a 1 = 1
  zero : ∀ n, 1<n → n%2=1 → J 0 n = 0
  reduce : ∀ a n, 0<n → n%2=1 → J (a%n) n = J a n
  even : ∀ a n, a%2=0 → 0<a → 0<n → n%2=1 → J a n = twoSign n * J (a/2) n
  swap : ∀ a n, 0<a → a%2=1 → 0<n → n%2=1 → J a n = swapSign a n * J (n%a) a

def jacobiLoop : Nat → Nat → Nat → Int → Option Int
  | 0, _, _, _ => none
  | f+1, a, n, s =>
    if n=1 then some s
    else if a=0 then some 0
    else if a%2=0 then jacobiLoop f (a/2) n (s*twoSign n)
    else jacobiLoop f (n%a) a (s*swapSign a n)

def jacobi (fuel a n : Nat) : Option Int :=
  if n=0 ∨ n%2=0 then none else jacobiLoop fuel (a%n) n 1

/-- Every successful binary-Jacobi computation follows from the actual
reciprocity rules, including the zero case and repeated prime factors. -/
theorem jacobiLoop_correct {J : Nat → Nat → Int} (L : JacobiLaws J)
    (f a n : Nat) (s v : Int) (hn : 0<n) (ho : n%2=1)
    (h : jacobiLoop f a n s = some v) : s * J a n = v := by
  induction f generalizing a n s with
  | zero => simp [jacobiLoop] at h
  | succ f ih =>
    unfold jacobiLoop at h
    split at h
    next he =>
      subst n
      simp [L.one] at h ⊢
      exact h
    next hne =>
      split at h
      next ha =>
        subst a
        rw [L.zero n (by omega) ho]
        simpa using h
      next hane =>
        split at h
        next he =>
          rw [L.even a n he (by omega) hn ho, ←Int.mul_assoc]
          exact ih (a/2) n (s*twoSign n) hn ho h
        next he =>
          have hao : a%2=1 := by omega
          rw [L.swap a n (by omega) hao hn ho, ←Int.mul_assoc]
          exact ih (n%a) a (s*swapSign a n) (by omega) hao h

theorem jacobi_correct {J : Nat → Nat → Int} (L : JacobiLaws J)
    {f a n : Nat} {v : Int} (h : jacobi f a n = some v) : J a n = v := by
  unfold jacobi at h
  split at h
  next hn => simp at h
  next hn =>
    have hp : 0<n := by omega
    have ho : n%2=1 := by omega
    have hh := jacobiLoop_correct L f (a%n) n 1 v hp ho h
    simpa [L.reduce a n hp ho] using hh

#print axioms jacobiLoop_correct
#print axioms jacobi_correct


instance (n a b : Int) : Decidable (Cong n a b) := inferInstanceAs (Decidable (a%n=b%n))

-- A bounded-divisor formulation of compositeness, without any need to
-- certify the primality of the displayed factors.
def Prime (N : Nat) : Prop := 1<N ∧ ∀ d : Nat, 1<d → d<N → N%d≠0

def counterexampleAt (J : Nat → Nat → Int) (n : Nat) : Prop :=
  ∃ b a : Nat, 0<b ∧ b%2=0 ∧ 2≤n ∧ 2<a ∧
    J (a-2) (sourceN b n)=(-1) ∧ J (a+2) (sourceN b n)=(-1) ∧
    ¬Prime (sourceN b n) ∧ sourceFinal b n a=0

structure Witness where
  n : Nat
  b : Nat
  p : Nat
  z : Nat
  w : Nat

def Witness.N (W : Witness) : Nat := sourceN W.b W.n
def Witness.a (W : Witness) : Nat := (W.z+W.w)%W.N
def Witness.r (W : Witness) : Nat := 2^W.n-2
def Witness.j (W : Witness) : Nat := (index W.b W.n / 2^W.r)/2

def Certificate (W : Witness) : Prop :=
  0<W.b ∧ W.b%2=0 ∧ 2≤W.n ∧ 2<W.a ∧
  1<W.p ∧ W.p<W.N ∧ W.N%W.p=0 ∧
  Cong W.N W.a ((W.z:Int)+(W.w:Int)) ∧
  Cong W.N ((W.z:Int)*(W.w:Int)) 1 ∧
  index W.b W.n=2^W.r*(2*W.j+1) ∧
  Cong W.N (squareMod W.N W.z (W.r+1)) (-1) ∧
  jacobi 10000 (W.a-2) W.N = some (-1) ∧
  jacobi 10000 (W.a+2) W.N = some (-1)

instance (W : Witness) : Decidable (Certificate W) := by unfold Certificate; infer_instance

theorem certificate_sound {J : Nat → Nat → Int} (L : JacobiLaws J)
    {W : Witness} (h : Certificate W) : counterexampleAt J W.n := by
  obtain ⟨hb,he,hn,ha,hp,hpn,hd,htrace,hunit,hindex,hsq,hminus,hplus⟩ := h
  refine ⟨W.b,W.a,hb,he,hn,ha,jacobi_correct L hminus,jacobi_correct L hplus,?_,?_⟩
  · intro hprime
    exact hprime.2 W.p hp hpn hd
  · exact source_accepts_certificate htrace hunit hindex hsq

#print axioms certificate_sound

def W3 : Witness := ⟨3, 546, 257,
  1135861194291266340411,
  6084531034499595227119⟩

theorem W3_checked : Certificate W3 := by decide

theorem n3_counterexample {J : Nat → Nat → Int} (L : JacobiLaws J) : counterexampleAt J 3 := certificate_sound L W3_checked

#print axioms W3_checked
#print axioms n3_counterexample

def W4 : Witness := ⟨4, 2655466, 1376257,
  3481680225198678956450455709722795312768153575465796676801869483442587687552773317593531786499668374785,
  761195442565238998721398030779510798537067469946371951867865899951516072030588814761707956503545444171⟩

theorem W4_checked : Certificate W4 := by decide

theorem n4_counterexample {J : Nat → Nat → Int} (L : JacobiLaws J) : counterexampleAt J 4 := certificate_sound L W4_checked

#print axioms W4_checked
#print axioms n4_counterexample

def W5 : Witness := ⟨5, 178481526078, 184683593729,
  1098245327496901238837845412132021541176627577774785032331445435366217962929711022292576944352487971369045508143122446413042578363953078331344468962011274078246706590817266116682847195091268502504579855676292242000363418840826015904921037118132255622112658969380279303107074468517211196295500798555439507666976472793279486554543047665192064985327143792421183486,
  918478014522358536034885570033369779188457650388733731355517900212647808301181627355705903140356958845577225195618762003978712770934676994201801926535804798918292821940291162456080774538621676937892362375819056342597695184267427115482332928567662752002389655265605226146841229302053316934665340098225943751122817328371835279392233215374424995263613057617685216⟩

theorem W5_checked : Certificate W5 := by decide

theorem n5_counterexample {J : Nat → Nat → Int} (L : JacobiLaws J) : counterexampleAt J 5 := certificate_sound L W5_checked

#print axioms W5_checked
#print axioms n5_counterexample

def W6 : Witness := ⟨6, 1256553494684964508934, 461168601842738790401,
  50775033596060892139961429346155117750056048941090309759530648586535301555087867827404584410630662213978099875766857923105369132059444610468659890925607048547144542031991042615201613013806501556280647053116697658229004405995325373511887134955331774063820430200785223092402254177328087391338970587937419386006923430505921016555725123241634012253891130684971767087686986829814653559495075353628320165878128188317647395386319158355317253630951904773346602683575536957204146375568722839235705579274158923955451436405837644453229131077761142551935383393608863472811176250889725527144528087312617078873978369600976844504896104987252903209728845210119396066413913713615730310886467211762103275137266564547210779350498407334384025084614348449639391137267735172995719962637196130733726964723165734380453182081830142739119949952492296548688040543955739024064057494290514950909358634360649241778494459244380762004118179490045961556040242563204293055217805190090587014560740607331868748750451474298535172809781130593751814805502222439423006222393754640087762235476365741711846025345894027926932388682036779030486553244745904884423927301072620887129175256294541450584446001821914293104746938775573734825717682473674150194377785358058629479407202288086427441374333164258593967807400845548843241906092465766315282063738956978233444186348725565790581042130388936812,
  1585063345410679711246824807408004790324765316725781962147259285145398835652189164791598326494665655293532573472481883009111604503481568646313935089411206599838842438489433674105144607156501338412332071869357114323867284929233166767069376922969726632853384692432941653631157610807039591846116607734911290353499170181552399935942826718277084772744768432265763871162795182949205282407370146900296715942189428705567627143169870844384992518864589483411663139925209016091681844999539483411038265154953862650834087330106043736935974806332222070356460689713767176867032827577588038190262603701318025643556212528674078235131113689083911709763049525403239053884449893717983270081541881674018664574175769447674297517234838201135476690547672044082322393421171226270935760284130599005268486661109786570781904752679531522781923192653140771963962266761581939456310809752181828307142119220473957794929053809670210617187624740362150845267646060232418164326446838949535097093922539628869236516774435536210285772062890890009147998227196840658834713595909510543872296191968305957259544463477945710734808785002062882412594677445683028153937398165743464577589069529563953936438930955596946410473441733920740332659764967380395028899256235376201916144358701226383481507270236199797859422433756748906451265995433290355213093782423116273742620433589437603934519784590815427080⟩

theorem W6_checked : Certificate W6 := by decide

theorem n6_counterexample {J : Nat → Nat → Int} (L : JacobiLaws J) : counterexampleAt J 6 := certificate_sound L W6_checked

#print axioms W6_checked
#print axioms n6_counterexample

end DicksonOrder48
