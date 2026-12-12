import Std
namespace Rank2Mixed26
set_option maxRecDepth 10000
set_option maxHeartbeats 0

structure Atom where
  x : Nat
  y : Nat
  z : Int
  h : Nat
  f : Int
  deriving BEq
structure Moduli where
  x : Nat
  y : Nat
  z : Int
structure Region where
  mods : Moduli
  atoms : List Atom

def zero : Atom := ⟨0,0,0,0,0⟩
def zred (m z : Int) : Int := if m=0 then z else z%m

def add (m : Moduli) (a b : Atom) : Atom :=
  ⟨(a.x+b.x)%m.x,(a.y+b.y)%m.y,zred m.z (a.z+b.z),(a.h+b.h)%3,a.f+b.f⟩
def neg (m : Moduli) (a : Atom) : Atom :=
  ⟨(m.x-a.x)%m.x,(m.y-a.y)%m.y,zred m.z (-a.z),(3-a.h)%3,-a.f⟩

def coset (m : Moduli) (v : Int) : List Atom :=
  (List.range 3).flatMap fun h => let a : Atom := ⟨0,0,0,h,v⟩; [a,neg m a]
def basis (i : Nat) : Int := Int.ofNat (9^i)

def generic (g b : Nat) : Region :=
  let m : Moduli := ⟨2,2,1⟩
  let E := (List.range 2).flatMap fun x => (List.range 2).flatMap fun y =>
    (List.range 3).map fun h => (⟨x,y,0,h,0⟩ : Atom)
  let G := (List.range g).flatMap fun i =>
    coset m (basis (2*i)) ++ coset m (basis (2*i+1)) ++
    coset m (basis (2*i)+basis (2*i+1))
  let B := (List.range b).flatMap fun i => coset m (basis (2*g+i))
  ⟨m,E++G++B⟩

def linked (m : Moduli) (B : List Atom) (b : Nat) : Region :=
  ⟨m,(B.flatMap fun a => (List.range 3).map fun h => {a with h:=h}) ++
    ((List.range b).flatMap fun i => coset m (basis i))⟩

abbrev Profile := Nat × Nat × Nat

def chunks (n len : Nat) (xs : List Nat) : List (List Nat) :=
  (List.range n).map fun j => (xs.drop (j*len)).take len

def checkPacket (r : Region) (ids : List Nat) : Bool :=
  if !(ids.all fun i => i < r.atoms.length) then false else
  let q := ids.map fun i => r.atoms[i]?.getD zero
  match q with
  | [c,x,y,z] => x != zero && y != zero && z != zero && add r.mods (add r.mods x y) z == c
  | [c,x,y] => x != zero && y != zero && add r.mods x y == c
  | [x,y] => x != zero && neg r.mods x == y
  | _ => false

def checkCover (r : Region) (p : Profile) (s : String) : Bool :=
  let (e,a,b) := p
  let ids := s.toList.map fun c => c.toNat-33
  let ps := chunks e 4 ids ++ chunks a 3 (ids.drop (4*e)) ++
      chunks b 2 (ids.drop (4*e+3*a))
  ids.length == r.atoms.length && ids.length == 4*e+3*a+2*b &&
  (ids.foldl (fun m i => m ||| (1 <<< i)) 0) == (1 <<< r.atoms.length)-1 &&
  ps.all (checkPacket r)

def profiles (N : Nat) : List Profile :=
  (List.range (N/4+1)).flatMap fun e =>
    (List.range ((N-4*e)/3+1)).filterMap fun a =>
      if e>=1 && a%2==0 && e+a>=2 then some (e,a,(N-4*e-3*a)/2) else none

def terminal (g b : Nat) : List Profile :=
  (profiles (12+18*g+6*b)).filter fun (e,a,p) =>
      !(g>=1 && (p>=9 || (a>=6 && e+a>=8) || (e>=4 && a>=2 && e+a>=7) ||
                         (e>=5 && p>=1 && e+a>=6))) &&
      !(3*g+b>=4 && e>=7 && e+a>=8)

def checkList (r : Region) (ps : List Profile) (ss : List String) : Bool :=
  ps.length == ss.length && (List.zipWith (checkCover r) ps ss).all id

def baseCover (m : Moduli) (q : Nat) (B : List Atom) (ts : List (List Atom)) : Bool :=
  let whole := (List.range m.x).flatMap fun x => (List.range m.y).flatMap fun y =>
    (List.range q).map fun z => (⟨x,y,if m.z=0 then Int.ofNat z-Int.ofNat (q/2) else Int.ofNat z,0,0⟩ : Atom)
  let cov := B ++ (ts.flatMap fun t => t ++ t.map (neg m))
  B.length == 16 && B.contains zero && B.all (fun a => B.contains (neg m a)) &&
  ts.all (fun t => t.length==3 && t.foldl (add m) zero == zero) &&
  cov.length == whole.length && whole.all (fun a => cov.count a == 1) &&
  whole.all (fun a => !(neg m a == a) || B.contains a)

theorem generic_terminal (g b e a p : Nat) (hb : b<=2) (he : 1<=e)
    (ha : a%2=0) (hk : 2<=e+a)
    (hm : 12+18*g+6*b=4*e+3*a+2*p)
    (hp : g=0 \/ p<9)
    (hA : g=0 \/ a<6 \/ e+a<8)
    (hE : 3*g+b<4 \/ e<7 \/ e+a<8)
    (hM : g=0 \/ e<4 \/ a<2 \/ e+a<7) : g<=1 := by omega

theorem linked_mixed (g e a p : Nat) (hg : 1<=g) (he : 1<=e)
    (ha : a%2=0) (hk : 2<=e+a) (hm : 48+18*g=4*e+3*a+2*p) :
    (9<=p) \/ (6<=a /\ 8<=e+a) \/ (4<=e /\ 2<=a /\ 7<=e+a) \/
    (5<=e /\ 1<=p /\ 6<=e+a) \/ (a=0 /\ p=0 /\ g%2=0) := by omega

theorem linked_pure (g e : Nat) (h : 48+18*g=4*e) (hg : 4<=g) :
    g%2=0 /\ 48+18*(g-4)=4*(e-18) /\ 2<=e-18 := by omega

#print axioms generic_terminal
#print axioms linked_mixed
#print axioms linked_pure
def r0_0 : List String := ["!\"*,($+)#'%&", "!#*+'\"$,%&()", "!%',\"&(+#$)*"]
theorem r0_0_length : r0_0.length = (terminal 0 0).length := by decide
#print axioms r0_0_length
theorem r0_0_0 : checkList (generic 0 0) (((terminal 0 0).drop 0).take 4) ((r0_0.drop 0).take 4) = true := by decide
#print axioms r0_0_0
def r0_1 : List String := [")#$*!%&\"'(+,-./012", "!$(,\"01#/2&)*+%'-.", "!\"*,$#'+%&()-./012", "!%)*'(/2\"01&#$+,-.", "!%',#$)*(\"&+-./012", "!#'(-./12*,0$)+&\"%", "!%(+&$-0.')2/*,1\"#"]
theorem r0_1_length : r0_1.length = (terminal 0 1).length := by decide
#print axioms r0_1_length
theorem r0_1_0 : checkList (generic 0 1) (((terminal 0 1).drop 0).take 4) ((r0_1.drop 0).take 4) = true := by decide
#print axioms r0_1_0
theorem r0_1_4 : checkList (generic 0 1) (((terminal 0 1).drop 4).take 4) ((r0_1.drop 4).take 4) = true := by decide
#print axioms r0_1_4
def r0_2 : List String := ["!\"*,$)+'#(%&-./012345678", "-145!()#36$'*2\".%&+,/078", "8-06!12\"./'%,($+)&*5#734", "!\"')$#(*%&+,-./012345678", "!#38*+47\"'()$,%&-./01256", "!\"-07./5%),&(+*$'8#61234", "!\"36$&45'#%*()+,-./01278", "\"%)+5$&76'(8!-.,#*/01234", "!\"36.247/158#-0%(*'&+,$)", "!#./\"%(,&$-0*')+12345678", "%\"'*.258/$&17-03!()6#4+,", "!#67)\"%*+,58/$&10'(2-.34", "!\"*,$&-2%#(+)'5830174./6"]
theorem r0_2_length : r0_2.length = (terminal 0 2).length := by decide
#print axioms r0_2_length
theorem r0_2_0 : checkList (generic 0 2) (((terminal 0 2).drop 0).take 4) ((r0_2.drop 0).take 4) = true := by decide
#print axioms r0_2_0
theorem r0_2_4 : checkList (generic 0 2) (((terminal 0 2).drop 4).take 4) ((r0_2.drop 4).take 4) = true := by decide
#print axioms r0_2_4
theorem r0_2_8 : checkList (generic 0 2) (((terminal 0 2).drop 8).take 4) ((r0_2.drop 8).take 4) = true := by decide
#print axioms r0_2_8
theorem r0_2_12 : checkList (generic 0 2) (((terminal 0 2).drop 12).take 4) ((r0_2.drop 12).take 4) = true := by decide
#print axioms r0_2_12
def r1_0 : List String := ["$#'+!%&*\",/8907:()-.123456;<=>", "!\"9<%#&'$*50=61:;/3>24()+,-.78", "!06=\"/7>#58'$*%&()+,-.12349:;<", "!269#13:\"45$(,%'+&)*-./078;<=>", "!28;\"17:*'(,#9<$)+%&-./03456=>", "!15:43687#2=\"9>%(*'&+,$)-./0;<", "!\".1#&(,%$-2')*+/03456789:;<=>", "!24=6*+89\"13:$&>'%,5#7()-./0;<", "!15:#26=$%*,&\"'+)(9>-./03478;<"]
theorem r1_0_length : r1_0.length = (terminal 1 0).length := by decide
#print axioms r1_0_length
theorem r1_0_0 : checkList (generic 1 0) (((terminal 1 0).drop 0).take 4) ((r1_0.drop 0).take 4) = true := by decide
#print axioms r1_0_0
theorem r1_0_4 : checkList (generic 1 0) (((terminal 1 0).drop 4).take 4) ((r1_0.drop 4).take 4) = true := by decide
#print axioms r1_0_4
theorem r1_0_8 : checkList (generic 1 0) (((terminal 1 0).drop 8).take 4) ((r1_0.drop 8).take 4) = true := by decide
#print axioms r1_0_8
def r1_1 : List String := ["C58?!;<\"67'%,)&*+$(@#D-./012349:=>AB", "!17<#289\":;'$*+&),%(-./03456=>?@ABCD", "!#$%('*+,\"&)18;27<=/5>06-.349:?@ABCD", "!$'*967=:\"04>/2<18;3#5%&()+,-.?@ABCD", "!\"AD&%*+(#$,-')/.0BC123456789:;<=>?@"]
theorem r1_1_length : r1_1.length = (terminal 1 1).length := by decide
#print axioms r1_1_length
theorem r1_1_0 : checkList (generic 1 1) (((terminal 1 1).drop 0).take 4) ((r1_1.drop 0).take 4) = true := by decide
#print axioms r1_1_0
theorem r1_1_4 : checkList (generic 1 1) (((terminal 1 1).drop 4).take 4) ((r1_1.drop 4).take 4) = true := by decide
#print axioms r1_1_4
theorem r1_2_empty : terminal 1 2 = [] := by decide
#print axioms r1_2_empty
def r_c8_m : Moduli := ⟨8,2,1⟩
def r_c8_B : List Atom := [⟨0,0,0,0,0⟩, ⟨0,1,0,0,0⟩, ⟨1,0,0,0,0⟩, ⟨1,1,0,0,0⟩, ⟨2,0,0,0,0⟩, ⟨2,1,0,0,0⟩, ⟨3,0,0,0,0⟩, ⟨3,1,0,0,0⟩, ⟨4,0,0,0,0⟩, ⟨4,1,0,0,0⟩, ⟨5,0,0,0,0⟩, ⟨5,1,0,0,0⟩, ⟨6,0,0,0,0⟩, ⟨6,1,0,0,0⟩, ⟨7,0,0,0,0⟩, ⟨7,1,0,0,0⟩]
def r_c8_T : List (List Atom) := []
theorem r_c8_base : baseCover r_c8_m 1 r_c8_B r_c8_T = true := by decide
#print axioms r_c8_base
def r_c8 : List String := ["!#$%\"<=>&9'K(M)L*N+P,O-E.G/F0H1J2I3?4A5@6B7D8C:;", "!3FM$6?(1NB*9J/<\"#%&'K)L+P,O-E.G0H2I4A5@7D8C:;=>", "!'5:(3F/?A8<M@$CE-9K4;\"#%&)L*N+P,O.G0H1J2I6B7D=>", "!#7B\"6C$9<*8F,/N5=O>DK@':I2;%&(M)L+P-E.G0H1J3?4A", "!9BN%,M)8H/;E3CJ6*-7(0<&:F$IL2DO1?\"#'K+P.G4A5@=>", "!)49$8@&5B,>?.'(06K:CN<*3AIOF/;H%GL2DM7=\"#+P-E1J", "!$2F%;>&,K):@.'(13O4CH8DE9AL<+5?06B/7I-=JMNP*G\"#", "!&:<$%9;\"#'K(M)L*N+P,O-E.G/F0H1J2I3?4A5@6B7D8C=>", "!<AO\",894#5C$@%&'K(M)L*N+P-E.G/F0H1J2I3?6B7D:;=>", "!'6<?0BE$-H19I23PK+J\"#%&(M)L*N,O.G/F4A5@7D8C:;=>", "!1KPE$57'9?3DI8CF=/2@+<J->\"#%&(M)L*N,O.G0H4A6B:;", "!'0B6EFP$9<*5I/?A14N2;H3@G:-.K+J\"#%&(M)L,O7D8C=>", "!&9=J5>L\"+N#3A*<?-;F4:K6)18'2@$CI%EP/B(M,O.G0H7D", "!%2E?3;F\"9:(1N*$'/&04BI5=O6,.8AH@+<CGPJ->M#K)L7D", "!&2G$./<9%FI\"#'K(M)L*N+P,O-E0H1J3?4A5@6B7D8C:;=>", "!)6=%9BL&<EG0$-H.>\"#'K(M*N+P,O/F1J2I3?4A5@7D8C:;", "!<EH,$%+D.9O&0GA-5J47P1@\"#'K(M)L*N/F2I3?6B8C:;=>", "!(3;'$0K9#AM-5L4CH@\"?D)<E78J1:%&*N+P,O.G/F2I6B=>", "!#9:O\"4>P+/;$6?*7G3'-<BK=,5AFLE)@N.D%&(M0H1J2I8C", "!147%&9;5/>C\")M#+O$6?0@D3AF<(8BJLH2:I-=P,E'K*N.G", "!:DN@+EHO(-<$*K,6G1&/2#08\"79IJ?.5B%AC)>L'FM3;P4=", "!%:=$01>.&<GJ9;H\"#'K(M)L*N+P,O-E/F2I3?4A5@6B7D8C", "!:HJ'<GO.0;>A1=K7$4D,9\"#%&(M)L*N+P-E/F2I3?5@6B8C", "!=BM6.4I@%(>A$&?29J5+1N3<P*G\"#'K)L,O-E/F0H7D8C:;", "!:EG94<DA$%@I-.0#'M(2P+\"*/5KH&FN7;)L,O1J3?6B8C=>", "!.1=6$*08+BCF\"&I#-G,>?3(/<EHM59N2@O)JP%L'K4A7D:;", "!3IP-28A0(5H;,<K*$'1=E4?F7>M9./D%@G+CJ)BN&LO6:\"#", "!5FK(CGI*'8@29MN<$./\"#%&)L+P,O-E0H1J3?4A6B7D:;=>", "!),J(DFI-#$12/7A<EMO&\"%49L'K*N+P.G0H3?5@6B8C:;=>", "!7IL)<JK4\",18/9B=$EF'#(-CDM6>O2A%&*N+P.G0H3?5@:;", "!9AL$,-@7)=F</4NO;>K#1I(\"'2?D3:ME*BJ56%&+P.G0H8C", "!0MO435AE+-8G6>KI.DL(<C*9B1),=$:?27@JPF/;N'H\"#%&", "!4HP#$;<'\"9A:07KB+,6E-DO%&(M)L*N.G/F1J2I3?5@8C=>", "!\"'M$#:<(BFH65;>=-7K?39E0@DC/8%&)L*N+P,O.G1J2I4A", "!$7A#-2<,+4?9\"@LB()6P0EM%3C&/HDFOI58'K*N.G1J:;=>", "!+89/.7B135>2$*,D#&@N\"6;(<C-:G=EI?FMO%KP'J)L0H4A", "!#,P\"(1D%)6;4+8L=$&>E'HN-3K/<J05O2AB7?I@GMC*:F.9", "!CDE')+N*07>,9HM/$8K=FLPO(-<\"#%&.G1J2I3?4A5@6B:;", "!=?P+%7J.2;<839>:(DIC)BMG$&E'-K16L\"#*N,O/F0H4A5@", "!4IO\":CP$5FN3-=D;#AL?<>@J+2809H1(*7,/M)E%&'K.G6B", "!%;<'./?-*:D0$>I72=CA38NH,16#)K&5B49L@JPG\"FO+E(M", "!(1C#5JO,ABK9.6P<$)4G\"'@I+27M8DL%&*N-E/F0H3?:;=>", "!(1C+<HO0)5J2\"=E4-9@7'>GI.BKP,LM8#6D$A%&*N/F3?:;", "!(/?%#)N+$.K403I526E7\":P9*=MF',><DL@HOA&BG-;1J8C", "!5EL-'>C/37=0,:?8\")29#HID$GKO+.;P<@F%&(M*N1J4A6B", "!%;<#=AP$'69&?@I)BDK,-3>1*7H2\"4NJ+EL05OG.:(M/F8C", "!=GH&\")P,BDN-#'(.16?859<;34FI*07O$/A>%:ELMJ+@K2C", "!.35*:EP+9IK/,1M2'>?6(=F;)BH@8<GL$-CN0JO\"#%&4A7D", "!,2A\"$7?/-4@1#6M5)>I:(=P;%FHJ89KL'*CO+0<&3DBEN.G", "!#*O)\"3F,+7B/-5?;2<E@.CJA1=KG4>PI8DHL$6:N'09%&(M", "!>DM'$/O()1I*,7B-06?.2:=534@8\"CE<%AKF+JLH#&GP9;N"]
theorem r_c8_length : r_c8.length = (profiles 48).length := by decide
#print axioms r_c8_length
theorem r_c8_0 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 0).take 4) ((r_c8.drop 0).take 4) = true := by decide
#print axioms r_c8_0
theorem r_c8_4 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 4).take 4) ((r_c8.drop 4).take 4) = true := by decide
#print axioms r_c8_4
theorem r_c8_8 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 8).take 4) ((r_c8.drop 8).take 4) = true := by decide
#print axioms r_c8_8
theorem r_c8_12 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 12).take 4) ((r_c8.drop 12).take 4) = true := by decide
#print axioms r_c8_12
theorem r_c8_16 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 16).take 4) ((r_c8.drop 16).take 4) = true := by decide
#print axioms r_c8_16
theorem r_c8_20 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 20).take 4) ((r_c8.drop 20).take 4) = true := by decide
#print axioms r_c8_20
theorem r_c8_24 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 24).take 4) ((r_c8.drop 24).take 4) = true := by decide
#print axioms r_c8_24
theorem r_c8_28 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 28).take 4) ((r_c8.drop 28).take 4) = true := by decide
#print axioms r_c8_28
theorem r_c8_32 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 32).take 4) ((r_c8.drop 32).take 4) = true := by decide
#print axioms r_c8_32
theorem r_c8_36 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 36).take 4) ((r_c8.drop 36).take 4) = true := by decide
#print axioms r_c8_36
theorem r_c8_40 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 40).take 4) ((r_c8.drop 40).take 4) = true := by decide
#print axioms r_c8_40
theorem r_c8_44 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 44).take 4) ((r_c8.drop 44).take 4) = true := by decide
#print axioms r_c8_44
theorem r_c8_48 : checkList (linked r_c8_m r_c8_B 0) (((profiles 48).drop 48).take 4) ((r_c8.drop 48).take 4) = true := by decide
#print axioms r_c8_48
theorem r_c8_pure : checkCover (linked r_c8_m r_c8_B 2) (15,0,0) "!%*M&$(L'23=,-5<0)/P4#;K:9RS>+@EB\".7C8?AGFQVJITUNOWZY6D[\\1HX" = true := by decide
#print axioms r_c8_pure
def r_c5_m : Moduli := ⟨4,2,5⟩
def r_c5_B : List Atom := [⟨0,0,0,0,0⟩, ⟨0,1,0,0,0⟩, ⟨2,0,0,0,0⟩, ⟨2,1,0,0,0⟩, ⟨2,0,1,0,0⟩, ⟨2,0,4,0,0⟩, ⟨2,0,2,0,0⟩, ⟨2,0,3,0,0⟩, ⟨2,1,1,0,0⟩, ⟨2,1,4,0,0⟩, ⟨0,0,4,0,0⟩, ⟨0,0,1,0,0⟩, ⟨1,0,0,0,0⟩, ⟨3,0,0,0,0⟩, ⟨3,0,1,0,0⟩, ⟨1,0,4,0,0⟩]
def r_c5_T : List (List Atom) := [[⟨0,1,4,0,0⟩, ⟨1,0,3,0,0⟩, ⟨3,1,3,0,0⟩], [⟨0,0,3,0,0⟩, ⟨1,1,0,0,0⟩, ⟨3,1,2,0,0⟩], [⟨0,1,3,0,0⟩, ⟨1,0,1,0,0⟩, ⟨3,1,1,0,0⟩], [⟨2,1,3,0,0⟩, ⟨3,0,3,0,0⟩, ⟨3,1,4,0,0⟩]]
theorem r_c5_base : baseCover r_c5_m 5 r_c5_B r_c5_T = true := by decide
#print axioms r_c5_base
def r_c5 : List String := ["F$*I!.2J'G\"#%&()+,-0/13648579<:>;=?B@DACEHKNLPMO", "!%/<$'*&->0#1:\"9()+,.2364857;=?B@DACEHFJGIKNLPMO", "(&:@!MO\";>$'*%),A+=C#D-0.2/13648579<?BEHFJGIKNLP", "!04A\"?C'$*@/8DGKE1MH-NLBIO#P%&()+,.236579<:>;=FJ", "*$IJ!;='#()0D63B8\"7?45FCNH@MK-EOAG%&+,.2/19<:>LP", "!$-<(\"')HJ*#+.IK07D5/B82?9,CE1ML4NOAGP@F%&36:>;=", "!$/='FG(HI)2B+#,3.D6\"870@;&->%1C*:JAKL5PM4ON?E9<", "!$(,*')+\"#%&-0.2/13648579<:>;=?B@DACEHFJGIKNLPMO", "!#EI)'GH*\",+$(%&-0.2/13648579<:>;=?B@DACFJKNLPMO", "!%1:>*HP$\"&'/@E#FLDJ()+,-0.23648579<;=?BACGIKNMO", "!%->5*.:\"FH&#$17B?'0M/EO2J()+,36489<;=@DACGIKNLP", "!%29H&*F-3?17B<$0@.6D'/E\"GI#JL5P()+,48:>;=ACKNMO", "!\"?D2$*A#/0(-@.JM6OP73C85BE'HF1KI)GL4N%&+,9<:>;=", "!)2D$>IK#:=*\",+;A-3?6OP@/8B15C04F(HG'JL.EN7M%&9<", "!%(+\"#*,)$&'-0.2/13648579<:>;=?B@DACEHFJGIKNLPMO", "!-6B\"0IKD3GN$'*?#@%&()+,.2/148579<:>;=ACEHFJLPMO", ")$=C;\"+B@'(?!EH%#&:,D>*A-0.2/13648579<FJGIKNLPMO", "!$(,+*37B5EO#')62@?HND\"CIAMK.G%&-0/1489<:>;=FJLP", "!1JK:*25=$FN#')+>D.\"-48A63B?/7@(0C,;%&9<EHGILPMO", "!\"MN@8JKE(.O#FI$-<&0;'1D*>C,9A/%:=+?B24G)H3657LP", ")0EM47JOK\"CI!LP#:=$1;%.<'FG(&,56A?+>@/8B*9D23H-N", "!#'(*\"$)GFKOIJMN%&+,-0.2/13648579<:>;=?B@DACEHLP", "!*;@\"'1B)#FGH?DI$/=E(J%&+,-0.23648579<:>ACKNLPMO", "!&19'(AB:+24D-.@%/>,$)08C?*<\"#3657;=EHFJGIKNLPMO", "!BIP4.GL8&=A9-1;\"/2%),'#(0$<?+>C*:3657@DEHFJKNMO", "!\"9>#$)*:28<D0KM'IJ-5@36?A.7ECPFBOH(GL4N%&+,/1;=", "!'2C)*1:=/59>$EP\"LN+;A,<D46@7#8B03F(HI-OJ?MK.G%&", "!.7C$+2B&5<?/',9A%*1\"#()-03648:>;=@DEHFJGIKNLPMO", ")\"$+*'(,53KPM7@NO4DL!/18#6%&-0.29<:>;=?BACEHFJGI", "#?FL*\"$)CBKOG/@JP.1N!36(HIA'2DEM%&+,-048579<:>;=", "!#:<'*.>1)HP9,ELG$+I\"?C(/A28B75D@34N6K%&-0;=FJMO", "!0JL</49C-EFH56IP(2G\"$%#')&1:*=D38@;,B?+>A.7KNMO", "!$-<'6:;>.0=C#23E*9NH\"AK%&()+,/14857?B@DFJGILPMO", "!\"$&(-HO+,/0G)@MJ#'EL*9I1%<FDP.2364857:>;=?BACKN", "!#?C\"BJP+*AD,$EG.-460')1(HI@/8F2ML3O%&579<:>;=KN", "!$09#23?<,-7I*+HO58NP.6F\"'(1)A4/DBEKCGMJ@L%&:>;=", "!AGM)(EI3+6>8?FO9$JLD\"'.*<B0#12%=57@:&/C,;H-NK4P", "!,=B'-JO)\"HI@$+0D#GLE(?MF*;P%&.2/13648579<:>ACKN", "!)/A\"(1D#8LM,$HJ?-3BF.0EP*+O'2C46@%&579<:>;=GIKN", "!)HI#$1:-7<>.DEG05BC439=8*,6%2;&(+'/@?\"AFJKNLPMO", "%5=@*\"$)+,KP0(JN8-26H1DEL47M!?B#;</3A9&.GCOI'F:>", "!\"*,(+.>5)CD7#2?@AKPB'IML%:GN$&O-0/136489<;=EHFJ", "!%1:&$KP)2FM.-GJ?AEI@#*>C'(BO\"0H4/DN8L+,36579<;=", "!\"GH*+-2.,3>:9AD;$JK@&(=N?CPO6BI)#'1%<F0LM/E4857", "!#58%+2C'.IO,\">D0AEF:$4?<&7BH-@GM*9J()/136;=KNLP", "!%.=&*0D)2FM/-GH4'165?NP8\"3C;$ILK7@O#ABE(J+,9<:>", "!BJO)(LN139:4$&5<>MP=+/7?%,0C#68G2DI'.A*;@-HKF\"E", "!&19('AD*$/@.\"HK02LN67FIB%5<C#)-M3?GOEJP+,48:>;=", "!,:?%#->(/JN2\"7B4.15<$FPA&69H'DOK*+ML3@E08CI)G;=", "!@GK\",>B/+4<0*8:2$%13#-C='79?)FND&(;H.AEI56JLPMO", "!0HK\"-EO)2GL1&,?3#8A74FM9(5<;'+.>$6DB%*/I@CJP:=N"]
theorem r_c5_length : r_c5.length = (profiles 48).length := by decide
#print axioms r_c5_length
theorem r_c5_0 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 0).take 4) ((r_c5.drop 0).take 4) = true := by decide
#print axioms r_c5_0
theorem r_c5_4 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 4).take 4) ((r_c5.drop 4).take 4) = true := by decide
#print axioms r_c5_4
theorem r_c5_8 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 8).take 4) ((r_c5.drop 8).take 4) = true := by decide
#print axioms r_c5_8
theorem r_c5_12 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 12).take 4) ((r_c5.drop 12).take 4) = true := by decide
#print axioms r_c5_12
theorem r_c5_16 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 16).take 4) ((r_c5.drop 16).take 4) = true := by decide
#print axioms r_c5_16
theorem r_c5_20 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 20).take 4) ((r_c5.drop 20).take 4) = true := by decide
#print axioms r_c5_20
theorem r_c5_24 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 24).take 4) ((r_c5.drop 24).take 4) = true := by decide
#print axioms r_c5_24
theorem r_c5_28 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 28).take 4) ((r_c5.drop 28).take 4) = true := by decide
#print axioms r_c5_28
theorem r_c5_32 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 32).take 4) ((r_c5.drop 32).take 4) = true := by decide
#print axioms r_c5_32
theorem r_c5_36 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 36).take 4) ((r_c5.drop 36).take 4) = true := by decide
#print axioms r_c5_36
theorem r_c5_40 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 40).take 4) ((r_c5.drop 40).take 4) = true := by decide
#print axioms r_c5_40
theorem r_c5_44 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 44).take 4) ((r_c5.drop 44).take 4) = true := by decide
#print axioms r_c5_44
theorem r_c5_48 : checkList (linked r_c5_m r_c5_B 0) (((profiles 48).drop 48).take 4) ((r_c5.drop 48).take 4) = true := by decide
#print axioms r_c5_48
theorem r_c5_pure : checkCover (linked r_c5_m r_c5_B 2) (15,0,0) "!#TU%$EI'\"2B)(RS/.AD35Z[6&=?789>;+04GFQVH-1JM@CKP*,NWLOY\\:<X" = true := by decide
#print axioms r_c5_pure
def r_c23_m : Moduli := ⟨4,2,23⟩
def r_c23_B : List Atom := [⟨0,0,0,0,0⟩, ⟨0,1,0,0,0⟩, ⟨2,0,0,0,0⟩, ⟨2,1,0,0,0⟩, ⟨1,0,14,0,0⟩, ⟨3,0,9,0,0⟩, ⟨1,1,22,0,0⟩, ⟨3,1,1,0,0⟩, ⟨2,0,2,0,0⟩, ⟨2,0,21,0,0⟩, ⟨0,0,11,0,0⟩, ⟨0,0,12,0,0⟩, ⟨0,0,13,0,0⟩, ⟨0,0,10,0,0⟩, ⟨0,0,22,0,0⟩, ⟨0,0,1,0,0⟩]
def r_c23_T : List (List Atom) := [[⟨0,1,14,0,0⟩, ⟨1,0,22,0,0⟩, ⟨3,1,10,0,0⟩], [⟨2,1,15,0,0⟩, ⟨3,0,3,0,0⟩, ⟨3,1,5,0,0⟩], [⟨0,0,16,0,0⟩, ⟨1,0,12,0,0⟩, ⟨3,0,18,0,0⟩], [⟨0,0,15,0,0⟩, ⟨1,1,16,0,0⟩, ⟨3,1,15,0,0⟩], [⟨0,1,21,0,0⟩, ⟨1,1,4,0,0⟩, ⟨3,0,21,0,0⟩], [⟨0,1,12,0,0⟩, ⟨2,0,12,0,0⟩, ⟨2,1,22,0,0⟩], [⟨2,1,21,0,0⟩, ⟨3,0,7,0,0⟩, ⟨3,1,18,0,0⟩], [⟨2,1,13,0,0⟩, ⟨3,0,2,0,0⟩, ⟨3,1,8,0,0⟩], [⟨2,0,17,0,0⟩, ⟨3,0,0,0,0⟩, ⟨3,0,6,0,0⟩], [⟨0,1,20,0,0⟩, ⟨1,1,10,0,0⟩, ⟨3,0,16,0,0⟩], [⟨0,1,15,0,0⟩, ⟨1,0,10,0,0⟩, ⟨3,1,21,0,0⟩], [⟨0,1,22,0,0⟩, ⟨1,0,4,0,0⟩, ⟨3,1,20,0,0⟩], [⟨0,1,18,0,0⟩, ⟨1,1,0,0,0⟩, ⟨3,0,5,0,0⟩], [⟨0,1,13,0,0⟩, ⟨2,0,7,0,0⟩, ⟨2,1,3,0,0⟩], [⟨2,0,14,0,0⟩, ⟨3,0,10,0,0⟩, ⟨3,0,22,0,0⟩], [⟨2,1,9,0,0⟩, ⟨3,0,15,0,0⟩, ⟨3,1,22,0,0⟩], [⟨0,1,19,0,0⟩, ⟨2,0,8,0,0⟩, ⟨2,1,19,0,0⟩], [⟨0,0,21,0,0⟩, ⟨2,0,3,0,0⟩, ⟨2,0,22,0,0⟩], [⟨2,1,18,0,0⟩, ⟨3,0,14,0,0⟩, ⟨3,1,14,0,0⟩], [⟨0,0,17,0,0⟩, ⟨2,0,10,0,0⟩, ⟨2,0,19,0,0⟩], [⟨2,1,17,0,0⟩, ⟨3,0,20,0,0⟩, ⟨3,1,9,0,0⟩], [⟨2,0,18,0,0⟩, ⟨3,1,12,0,0⟩, ⟨3,1,16,0,0⟩], [⟨0,1,17,0,0⟩, ⟨1,1,21,0,0⟩, ⟨3,0,8,0,0⟩], [⟨2,1,7,0,0⟩, ⟨3,0,12,0,0⟩, ⟨3,1,4,0,0⟩], [⟨2,1,12,0,0⟩, ⟨3,0,17,0,0⟩, ⟨3,1,17,0,0⟩], [⟨0,1,16,0,0⟩, ⟨1,0,19,0,0⟩, ⟨3,1,11,0,0⟩], [⟨0,0,9,0,0⟩, ⟨0,0,18,0,0⟩, ⟨0,0,19,0,0⟩], [⟨0,0,20,0,0⟩, ⟨1,1,20,0,0⟩, ⟨3,1,6,0,0⟩]]
theorem r_c23_base : baseCover r_c23_m 23 r_c23_B r_c23_T = true := by decide
#print axioms r_c23_base
def r_c23 : List String := ["*#$(!.2'\")%&+,-0/13648579<:>;=?B@DACEHFJGIKNLPMO", "!459'$*+#,36<8\"7%&()-0.2/1:>;=?B@DACEHFJGIKNLPMO", "\"$(*!9<)#'AIOCGML?@PBD%&+,-0.2/1364857:>;=EHFJKN", "45KP!@D*$'7#8AIOG\"FLCHMBJN?E%&()+,-0.2/1369<:>;=", "!CDK\"46(&,)%+*$'57=83;@BLJ?MNAFO#P-0.2/19<:>EHGI", "!@EM#:=$(,%'+&)*37>5\"4;68?HNFDPGCOJAKLBI-0.2/19<", "./47!-0'$*(&,)%+2\"138=56>:#;AJNCGMEDOH?KLBIP@F9<", "!#*+$\"',%&()-0.2/13648579<:>;=?B@DACEHFJGIKNLPMO", "!\"@CK#DJ'$*NAF%&()+,-0.2/13648579<:>;=?BEHGILPMO", "!\".1=/2<$'*48>75;9#:%&()+,-036?B@DACEHFJGIKNLPMO", "!\"')*+@C$(,AJNGBPKDIL#MO?F%&-0.2/13648579<:>;=EH", "!68=#34:\";>$'*?IPDEMGCOJ@LKBHNAF%&()+,-0.2/1579<", "'\"&*9$%;!+,#5638=47<?JOBGLFCNH@MKDIPAE()-0.2/1:>", "!\"9>/.46$(,%'+&)*1#258<73:AIOCGMEBNFDPH?KJ@L-0;=", "!\"47$&58*#%'()+,-0.2/1369<:>;=?B@DACEHFJGIKNLPMO", "!\"KP*+AB,#$'?DLC@N%&()-0.2/13648579<:>;=EHFJGIMO", "!BDL*')+,\"$(#FIC@NJAKP?G%&-0.2/13648579<:>;=EHMO", "!\"$&%#)*('MP47<859BGLC?ODANI@K+,-0.2/136:>;=EHFJ", "!#58%&47():=\";>'$*@HODEMFCNJAKLBIP?G+,-0.2/1369<", "!AFK*+.14/23(\"',$)65:978>#<?IP@HOCGMEBNLDJ%&-0;=", "!#46:.09<-1>\"/2*$'+&),%(38=75;AIOCFKEBNH@MLDJP?G", "!\".1%#)*('/2+$&,-03648579<:>;=?B@DACEHFJGIKNLPMO", "!#GJ\"$(*@)=FN';LCAPKDI%&+,-0.2/13648579<:>?BEHMO", "!\"38;:AD>46=K')L#*,($+@JPFCN%&-0.2/1579<?BEHGIMO", "!#9=D*+CE'(GLAHP$\"&%),36<75;B?NI@K-0.2/148:>FJMO", "!#-1\"$),'(/0:*+936<48>@JPAIOCGMDFLKBHN?E%&.257;=", "!#GJ/-.120KP53:=%),&(+*$'64;978<\">?CM@INBAODFLEH", "!#*+\"$),'(@CFEGJIADH%&-0.2/13648579<:>;=?BKNLPMO", "!\"EJ#?FLA;>@HCKMN:=O'$*PBD%&()+,-0.2/13648579<GI", ",#$':9KO<*+>B\"FLDCEI!57AHPJ?MN@G%&()-0.2/13648;=", "'#$+*/5J.,7F21LN34@C!%&6\"8AIODEMKBHP?G()-09<:>;=", "!\"56$%.1-*+/20EJM;<K(&,)#'38=749@HOB?NCAPDFL:>GI", "!DIN#$(+)'KPA@FHG*,EL\"CJ%&-0.2/13648579<:>;=?BMO", "*+AB9;KO=<EI>)LMC':HG?NP!%&$(,\"#-0.2/1364857@DFJ", "!#*+$&/2)=DGF';AJ.1HO@CP,%(EBNI?LK\"M-03648579<:>", "!#EI+*58/-4710FH9;KO>'(=\":<)$,C@NGBPLDJM?A%&.236", "-*6E0'(28+/J=.1>C;<DM$&K!57%),4\"39#:@INAHPBGLO?F", "!#/2('37)\"&,*16G+.5I:$%9=;<>-048?B@DACEHFJKNLPMO", "!\":=)'-2+*?CG;>FL@BKM#DIP.0O$(,AJN%&/13648579<EH", "!#-1&%@B4*2G8,.J9/0:K'>OL(<N\"FH$)+?IPDEM3657;=AC", ")(/2439=7.18:*,;D$%CGELOK?HN!-0#56'&+<\">B@PIAMFJ", "!#/2*\"%(+,.1:'BF?$&@I9>JK)<ONDGM-0364857;=ACEHLP", "!\"$&'(@C*16G,#%)./AB2+4H;389=<MPEDOI?L-057:>FJKN", "!#;>'\"$,()38/-KP2.0154EI67:=A*+@?JOBGLFCNMDH%&9<", "!#$%)\"&,43587/26>'AHD*+CE@NPK.1LO(:M-09<;=?BFJGI", "!DJP'(MN*\"$);389>.1<?@GHC/2BE56FK:=L#47AIO%&+,-0", "!&'+$%MN)(37/.KO02?C;46:<58>E9=GHABI\"-1,#*@JPDFL", "!#/2$\")*'(:=3.1468FH;9?D><KPB@AEIJMNOCGL%&+,-057", "$%;<&\"'+):@H35LN6*/I9(DE=47>A#BKGFMPJ,18!.2C?O-0", "!&'+#45;%$37()-2*,:</.?C10EI9\"68>=FHKAJPNBGL@DMO", "!AFK%$/2)(58*\"&'10LN6,-I:47;<9=>?BCJE#DPG+.3M@HO"]
theorem r_c23_length : r_c23.length = (profiles 48).length := by decide
#print axioms r_c23_length
theorem r_c23_0 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 0).take 4) ((r_c23.drop 0).take 4) = true := by decide
#print axioms r_c23_0
theorem r_c23_4 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 4).take 4) ((r_c23.drop 4).take 4) = true := by decide
#print axioms r_c23_4
theorem r_c23_8 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 8).take 4) ((r_c23.drop 8).take 4) = true := by decide
#print axioms r_c23_8
theorem r_c23_12 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 12).take 4) ((r_c23.drop 12).take 4) = true := by decide
#print axioms r_c23_12
theorem r_c23_16 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 16).take 4) ((r_c23.drop 16).take 4) = true := by decide
#print axioms r_c23_16
theorem r_c23_20 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 20).take 4) ((r_c23.drop 20).take 4) = true := by decide
#print axioms r_c23_20
theorem r_c23_24 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 24).take 4) ((r_c23.drop 24).take 4) = true := by decide
#print axioms r_c23_24
theorem r_c23_28 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 28).take 4) ((r_c23.drop 28).take 4) = true := by decide
#print axioms r_c23_28
theorem r_c23_32 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 32).take 4) ((r_c23.drop 32).take 4) = true := by decide
#print axioms r_c23_32
theorem r_c23_36 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 36).take 4) ((r_c23.drop 36).take 4) = true := by decide
#print axioms r_c23_36
theorem r_c23_40 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 40).take 4) ((r_c23.drop 40).take 4) = true := by decide
#print axioms r_c23_40
theorem r_c23_44 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 44).take 4) ((r_c23.drop 44).take 4) = true := by decide
#print axioms r_c23_44
theorem r_c23_48 : checkList (linked r_c23_m r_c23_B 0) (((profiles 48).drop 48).take 4) ((r_c23.drop 48).take 4) = true := by decide
#print axioms r_c23_48
theorem r_c23_pure : checkCover (linked r_c23_m r_c23_B 2) (15,0,0) "!&'+#\"-1%$46)(.0*,:<3/2578FI?AQVDCTUE9=GHJRSL;>KNOX[YMPWZ@B\\" = true := by decide
#print axioms r_c23_pure
def r_c29_m : Moduli := ⟨4,2,29⟩
def r_c29_B : List Atom := [⟨0,0,0,0,0⟩, ⟨0,1,0,0,0⟩, ⟨2,0,0,0,0⟩, ⟨2,1,0,0,0⟩, ⟨0,0,10,0,0⟩, ⟨0,0,19,0,0⟩, ⟨1,0,4,0,0⟩, ⟨3,0,25,0,0⟩, ⟨1,1,26,0,0⟩, ⟨3,1,3,0,0⟩, ⟨0,1,24,0,0⟩, ⟨0,1,5,0,0⟩, ⟨1,0,14,0,0⟩, ⟨3,0,15,0,0⟩, ⟨3,1,20,0,0⟩, ⟨1,1,9,0,0⟩]
def r_c29_T : List (List Atom) := [[⟨2,1,20,0,0⟩, ⟨3,0,0,0,0⟩, ⟨3,1,9,0,0⟩], [⟨0,1,16,0,0⟩, ⟨2,0,10,0,0⟩, ⟨2,1,3,0,0⟩], [⟨0,1,23,0,0⟩, ⟨1,1,17,0,0⟩, ⟨3,0,18,0,0⟩], [⟨0,0,26,0,0⟩, ⟨1,0,21,0,0⟩, ⟨3,0,11,0,0⟩], [⟨2,0,8,0,0⟩, ⟨3,1,7,0,0⟩, ⟨3,1,14,0,0⟩], [⟨2,1,13,0,0⟩, ⟨3,0,14,0,0⟩, ⟨3,1,2,0,0⟩], [⟨0,1,22,0,0⟩, ⟨2,0,17,0,0⟩, ⟨2,1,19,0,0⟩], [⟨0,1,20,0,0⟩, ⟨1,0,25,0,0⟩, ⟨3,1,13,0,0⟩], [⟨2,1,18,0,0⟩, ⟨3,0,19,0,0⟩, ⟨3,1,21,0,0⟩], [⟨0,1,28,0,0⟩, ⟨1,0,26,0,0⟩, ⟨3,1,4,0,0⟩], [⟨2,1,8,0,0⟩, ⟨3,0,23,0,0⟩, ⟨3,1,27,0,0⟩], [⟨0,0,20,0,0⟩, ⟨1,0,2,0,0⟩, ⟨3,0,7,0,0⟩], [⟨2,0,14,0,0⟩, ⟨3,1,5,0,0⟩, ⟨3,1,10,0,0⟩], [⟨0,1,17,0,0⟩, ⟨2,0,27,0,0⟩, ⟨2,1,14,0,0⟩], [⟨2,1,24,0,0⟩, ⟨3,0,26,0,0⟩, ⟨3,1,8,0,0⟩], [⟨2,1,1,0,0⟩, ⟨3,0,13,0,0⟩, ⟨3,1,15,0,0⟩], [⟨0,1,15,0,0⟩, ⟨1,0,27,0,0⟩, ⟨3,1,16,0,0⟩], [⟨0,1,18,0,0⟩, ⟨2,0,4,0,0⟩, ⟨2,1,7,0,0⟩], [⟨2,0,7,0,0⟩, ⟨3,1,23,0,0⟩, ⟨3,1,28,0,0⟩], [⟨0,0,28,0,0⟩, ⟨0,1,3,0,0⟩, ⟨0,1,27,0,0⟩], [⟨0,1,19,0,0⟩, ⟨1,0,20,0,0⟩, ⟨3,1,19,0,0⟩], [⟨0,0,15,0,0⟩, ⟨1,0,19,0,0⟩, ⟨3,0,24,0,0⟩], [⟨0,1,21,0,0⟩, ⟨2,0,20,0,0⟩, ⟨2,1,17,0,0⟩], [⟨0,0,24,0,0⟩, ⟨1,1,28,0,0⟩, ⟨3,1,6,0,0⟩], [⟨2,1,25,0,0⟩, ⟨3,0,22,0,0⟩, ⟨3,1,11,0,0⟩], [⟨2,1,6,0,0⟩, ⟨3,0,6,0,0⟩, ⟨3,1,17,0,0⟩], [⟨2,0,13,0,0⟩, ⟨3,0,17,0,0⟩, ⟨3,0,28,0,0⟩], [⟨2,0,5,0,0⟩, ⟨3,1,0,0,0⟩, ⟨3,1,24,0,0⟩], [⟨0,0,17,0,0⟩, ⟨2,0,18,0,0⟩, ⟨2,0,23,0,0⟩], [⟨0,0,18,0,0⟩, ⟨1,0,28,0,0⟩, ⟨3,0,12,0,0⟩], [⟨0,0,13,0,0⟩, ⟨0,0,22,0,0⟩, ⟨0,0,23,0,0⟩], [⟨0,1,25,0,0⟩, ⟨1,0,8,0,0⟩, ⟨3,1,25,0,0⟩], [⟨0,0,27,0,0⟩, ⟨2,0,3,0,0⟩, ⟨2,0,28,0,0⟩], [⟨0,0,25,0,0⟩, ⟨1,0,13,0,0⟩, ⟨3,0,20,0,0⟩], [⟨2,1,2,0,0⟩, ⟨3,0,5,0,0⟩, ⟨3,1,22,0,0⟩], [⟨0,0,21,0,0⟩, ⟨1,1,11,0,0⟩, ⟨3,1,26,0,0⟩]]
theorem r_c29_base : baseCover r_c29_m 29 r_c29_B r_c29_T = true := by decide
#print axioms r_c29_base
def r_c29 : List String := ["!%',$\"&*#+()-0.2/13648579<:>;=?B@DACEHFJGIKNLPMO", "!1BD$'*/8E?HN@4K\"#%&()+,-0.236579<:>;=ACFJGILPMO", "!\"$&+%',#*KCJMDHNAFO@E()-0.2/13648579<:>;=?BGILP", "(\"$*!MO)#'42G7.HA5KC8PLBIN?E%&+,-0/1369<:>;=@DFJ", "!0CD#')*\",+$(4?O51F8/HB6NE-3JAKM7@%&.29<:>;=GILP", "!$(,\"LN)&*+%'31G4#56/I8BMC.?FDPH27JAKO@E-09<:>;=", "9.1:!;=\"GJ$)+'%,*&(3?N6/I>#<A4LBFMECPH27K8@O5D-0", "!$(,*')+\"#%&-0.2/13648579<:>;=?B@DACEHFJGIKNLPMO", "!-4JO0BF*$'M8?\"#%&()+,.2/136579<:>;=@DACEHGIKNLP", "')LN*#$(!MO\"?CA5KB7P%&+,-0.2/136489<:>;=@DEHFJGI", "!#@B8EKM$'*3\"54?O6DLAHPC7N%&()+,-0.2/19<:>;=FJGI", "!#AD4IOP\"GJ*$'BFME-3H06K8@L7?N5C%&()+,.2/19<:>;=", "!#ADN')O($+*\",30E5?P6BK7.HCGMF-4I28J@L%&/19<:>;=", "!\"38:;LO'$*+&),%(.BC/6G24I=#>A5KJ17MDHN?EP@F-09<", "!#58$\"',*+47%&()-0.2/1369<:>;=?B@DACEHFJGIKNLPMO", "!5BL?@EJD#7P\"FH*$'%&()+,-0.2/136489<:>;=ACGIKNMO", "3*,468LND')B!;=+$(I@KP?G\"#%&-0.2/1579<:>ACEHFJMO", "!6?N$\")*P'(O/BD13ICELF#GH@MJAK%&+,-0.248579<:>;=", "!16G'#$+-*,.05I32FAJNBEKD/?LCHM7@P\"O%&()489<:>;=", "!4CL-.:=J*+I\";>'#(,$)03H52E8BMD6PK7AN@GO?F%&/19<", "*,LN20:=C'(B!9<\";>&#$)%+.8G14H6/I7DM@JPA5KE-3O?F", "!BHN$\"',L*+KP#?E%&()-0.2/13648579<:>;=@DACFJGIMO", "!2BC*\"$);'(:=.1>@#AD/?%&+,-03648579<EHFJGIKNLPMO", "!3BK#$',@*+?F/ANCGMI16LDJP\"O%&()-0.248579<:>;=EH", "!#'(\"$),01FIL*+K-CD/8E?4M@HOAJNGBP%&.236579<:>;=", "$#'+-./0:;MN=*,>!4832FA1CEDOGBPI\"HJ@LK6?%&()579<", "$#(*)'-2,+KO9:;<!?B/7F4@N50G6.J>\"=CELH18IAMP3D%&", "!4CL#7AP+\"$'.-582*,0%&()/1369<:>;=?B@DEHFJGIKNMO", "!4CL('/2B#.?E*+GI\"18)$,AHP%&-036579<:>;=@DFJKNMO", "!@FL\"$'+*,58D/4MK7JN1#2?IPB.AGCO%&()-0369<:>;=EH", "!8?O45:=D7AGI;>HL/0M*$'.\"-1#2@JPBEKFCN%&()+,369<", "!\"38'#$+*,:<M;>LN9=P51F7-I?JO@2DBEKC/AG.4H06%&()", "!3DL$\"(+:');>=MP?*,@B#6O%&-0.2/148579<ACEHFJGIKN", "!$)+,*:=1'(08/ALG;>FP-4@C#DJ\"I%&.236579<?BEHKNMO", "!\"')$&AD(#%+,*;<689=O3FKJ?MLBIN@GP4C-0.2/157:>EH", ":/29<.1=?;>AC-JPG38EH0DL!57\"46$'*@INFBOM#K%&()+,", "!CIO$\")*%&:='(KP958;>/0<+#,41E7.HA3MB-?DFLJ26N@G", "!\"$&#%(*')@B-/FH10GJM.?IO2DE+,3648579<:>;=ACKNLP", "$%;<*\"&'/CFK439=?16PD#8OM@BL!()AJN+,-0.257:>EHGI", "!%(+&$/04\"@P5')3F-?OI*,JK16D8BMC7NG#EHAL.29<:>;=", "!\"FI)(58+,.1439=:;MN><?DG/0E#LO$'*6-H7CK@JPA2B%&", "!\";<(#$,)'?D7568@4BHF*+EJ9=IO3GM%&-0.2/1:>ACKNLP", "!3CM$#),'(9>*+-24JNPG:<FI6?@L08D\"KOB.A%&/157;=EH", "!\"/03HOP4')56FKM;*+:>=AD@28NE?CG$(,-#.J17LBI%&9<", "!DHO')37,\"$(./5621?CEABFIJMNL*+KP#@G%&-0489<:>;=", "!6@P*,;>+\"$'-.382AHN?5BIE47FJ1DMK:=L#/0GCO%&()9<", "!.5H&\"),*+-201LO34KP789>;$%:=<@B?'(A/6GDEMFCNI#J", "!3CM$#'+,*?D/.5802GJ7\"BK:;FI>=LNA46@P-1O%&()9<EH", "!0CD#-?A34:=76@B;9MN</2>G'(FH*,IKEJLO.1P\"58$)+%&", "!.?A\"$(*/')-01FI34KP958;><GH@27OB#ELC:=DM6JN%&+,", "!6@P\"&(+#4BL$%38')GJ,*9>-/KO51CNA;<?F.0EH:=IM27D"]
theorem r_c29_length : r_c29.length = (profiles 48).length := by decide
#print axioms r_c29_length
theorem r_c29_0 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 0).take 4) ((r_c29.drop 0).take 4) = true := by decide
#print axioms r_c29_0
theorem r_c29_4 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 4).take 4) ((r_c29.drop 4).take 4) = true := by decide
#print axioms r_c29_4
theorem r_c29_8 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 8).take 4) ((r_c29.drop 8).take 4) = true := by decide
#print axioms r_c29_8
theorem r_c29_12 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 12).take 4) ((r_c29.drop 12).take 4) = true := by decide
#print axioms r_c29_12
theorem r_c29_16 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 16).take 4) ((r_c29.drop 16).take 4) = true := by decide
#print axioms r_c29_16
theorem r_c29_20 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 20).take 4) ((r_c29.drop 20).take 4) = true := by decide
#print axioms r_c29_20
theorem r_c29_24 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 24).take 4) ((r_c29.drop 24).take 4) = true := by decide
#print axioms r_c29_24
theorem r_c29_28 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 28).take 4) ((r_c29.drop 28).take 4) = true := by decide
#print axioms r_c29_28
theorem r_c29_32 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 32).take 4) ((r_c29.drop 32).take 4) = true := by decide
#print axioms r_c29_32
theorem r_c29_36 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 36).take 4) ((r_c29.drop 36).take 4) = true := by decide
#print axioms r_c29_36
theorem r_c29_40 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 40).take 4) ((r_c29.drop 40).take 4) = true := by decide
#print axioms r_c29_40
theorem r_c29_44 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 44).take 4) ((r_c29.drop 44).take 4) = true := by decide
#print axioms r_c29_44
theorem r_c29_48 : checkList (linked r_c29_m r_c29_B 0) (((profiles 48).drop 48).take 4) ((r_c29.drop 48).take 4) = true := by decide
#print axioms r_c29_48
theorem r_c29_pure : checkCover (linked r_c29_m r_c29_B 2) (15,0,0) "!\"AB&%KO')XY(#$,/.GJ20564*+38-@L:;QT><SVD7?FI9=HP1CE[RUW\\MNZ" = true := by decide
#print axioms r_c29_pure
def r_i5new_m : Moduli := ⟨4,2,0⟩
def r_i5new_B : List Atom := [⟨0,0,0,0,0⟩, ⟨0,1,0,0,0⟩, ⟨2,0,0,0,0⟩, ⟨2,1,0,0,0⟩, ⟨1,0,0,0,0⟩, ⟨3,0,0,0,0⟩, ⟨1,1,0,0,0⟩, ⟨3,1,0,0,0⟩, ⟨0,0,-2,0,0⟩, ⟨0,0,2,0,0⟩, ⟨0,1,-2,0,0⟩, ⟨0,1,2,0,0⟩, ⟨1,0,2,0,0⟩, ⟨3,0,-2,0,0⟩, ⟨1,1,2,0,0⟩, ⟨3,1,-2,0,0⟩]
def r_i5new_T : List (List Atom) := [[⟨0,0,5,0,0⟩, ⟨2,1,-4,0,0⟩, ⟨2,1,-1,0,0⟩], [⟨0,1,5,0,0⟩, ⟨2,0,-3,0,0⟩, ⟨2,1,-2,0,0⟩], [⟨0,1,1,0,0⟩, ⟨3,0,-5,0,0⟩, ⟨1,1,4,0,0⟩], [⟨3,1,4,0,0⟩, ⟨3,1,-5,0,0⟩, ⟨2,0,1,0,0⟩], [⟨3,0,4,0,0⟩, ⟨3,1,-1,0,0⟩, ⟨2,1,-3,0,0⟩], [⟨3,0,3,0,0⟩, ⟨3,1,2,0,0⟩, ⟨2,1,-5,0,0⟩], [⟨0,1,3,0,0⟩, ⟨3,0,2,0,0⟩, ⟨1,1,-5,0,0⟩], [⟨3,1,3,0,0⟩, ⟨3,1,1,0,0⟩, ⟨2,0,-4,0,0⟩], [⟨0,1,4,0,0⟩, ⟨1,0,-1,0,0⟩, ⟨3,1,-3,0,0⟩], [⟨0,0,4,0,0⟩, ⟨0,0,-3,0,0⟩, ⟨0,0,-1,0,0⟩], [⟨3,0,5,0,0⟩, ⟨3,0,-3,0,0⟩, ⟨2,0,-2,0,0⟩], [⟨3,0,-1,0,0⟩, ⟨3,0,-4,0,0⟩, ⟨2,0,5,0,0⟩]]
theorem r_i5new_base : baseCover r_i5new_m 11 r_i5new_B r_i5new_T = true := by decide
#print axioms r_i5new_base
def r_i5new : List String := ["6'*0!%&-$3\"#()+,.2/148579<:>;=?B@DACEHFJGIKNLPMO", "!\"@C)#'*&(A$;D%=+,-0.2/13648579<:>?BEHFJGIKNLPMO", "!\";<$#%&',-9E0*31=H6+/().24857:>?B@DACFJGIKNLPMO", "!&25#.1%/8'$*6DI@4HA3JC7EG\"F()+,-09<:>;=?BKNLPMO", "!4<P$IM%EO&GN*-32#05'89.JC6FH7AL\"K()+,/1:>;=?B@D", "!%=@'\")*27/(15&-6<N8DH9#:?.PE3BJ0;K4>L$F+,ACGIMO", "!7:L#*,%GP-@M2'/6BH8+.;$A<\">E4DF3CI19K5=N0?O&J()", "!*/4$'18\"#%&()+,-0.236579<:>;=?B@DACEHFJGIKNLPMO", "!3CJH\"6A'$*E#F%&()+,-0.2/148579<:>;=?B@DGIKNLPMO", "!&25.'*4$-6%/8(013)7\"#+,9<:>;=?B@DACEHFJGIKNLPMO", "!-BN.$?F,\"+0%82*54'7M#KO&J()/1369<:>;=@DACEHGILP", "&\"GPM37L!;=%.6(01)#',-52+48*/I$O9<:>?B@DACEHFJKN", "!4DHKFGN\"EI%JM(-.)&*+07/@L1,52$86'3O#P9<:>;=?BAC", "4.>@I:=J!+,#GH$'*)68/(10CP3;L5AE7&2F%KM-DO\"N9<?B", "!7?G4'BI5$*8\"#%&()+,-0.2/1369<:>;=@DACEHFJKNLPMO", "!#'(3),/5017\"*+$-6%&.2489<:>;=?B@DACEHFJGIKNLPMO", "!/>J:)1IF$&G(%*-,70+53'6\"#.2489<;=?B@DACEHKNLPMO", "!0?K%-BI3.GN$24'&+,#*1)/6(58\"79<:>;=@DACEHFJLPMO", "!$FP>'4LJ(.9\"@B/)01,53+26*-7#8<%D?&:;=ACEHGIKNMO", "!8;M<=EJG)*K#FI(\"'.+61$74,25&-93NH%PL/DO0@:>?BAC", "!\"')/*=O789>#@C$(,+163AF;5N<0E?4JH2:I&PK%GL.BM-D", "!-<H'*03+49E,$68\"#%&().2/157:>;=?B@DACFJGIKNLPMO", "!)67*'.8,\"/51$(3#-24+0%&9<:>;=?B@DACEHFJGIKNLPMO", "!&GP\"0?LB/8>I,4:$#%1'.2*57+-()369<;=@DACEHFJKNMO", "!0:G$(/3F%4>O.7J+16,#*2)-8'5I\"HM&E9<;=?B@DACKNLP", "'(FI2+;MA%4NH.6P!57#38$GO&JK*\",-)1C0LE/=9<:>?B@D", "!5>P#%9C*+EJ;24A\"FH$(,'./-)10DO<7M=6L@3IG&KN8:?B", "!$HK\"%EN*(236&'.8#)4+,-0/1579<:>;=?B@DACFJGILPMO", "!\"EJ'#&,-.:=;$5H>+3F*062%7()/1489<?B@DACGIKNLPMO", "!#EI/*,-1'(0<+3GA\"4H$.8%9C5)67&2:>;=?B@DFJKNLPMO", "'*EN.3GP76FH80ILK$%M!:>\"/2(#)+-41,5O&J9<;=?B@DAC", "!\"EJ,7CN.3:B8)9K@-2A%HL'45*06+$(1DP;&?<#=F/>GIMO", "!.BP'*24-1683&?L5%(07$)/\"#+,9<:>;=@DACEHFJGIKNMO", "!%)*,(GP-5IK2$&076LN8\"'4.#/1+39<:>;=?B@DACEHFJMO", "(+GO-.KP70HL81FNE\"$MJ/2I!36*%),&'4#59<:>;=?B@DAC", "!$)+%6AM*0=P,2CJ;@FNH47I\"KO-#./(18'5E&LG3D9<:>?B", "!1;E\"3BI'7DH*)FNJGOPL+0<&/6,.4-(259M:%?=$C>8K@#A", "!7AE,\"/50)+61$'48%(-C*3LH#&P.29<:>;=?B@DFJGIKNMO", "!\"?D)*-8+&027%(/E,1BF.6KJ'4@5#3N$H9<:>;=ACGILPMO", "!8:K&%EI5.JM71GO>'4LN)/AP#$H,\"+-(20*3C6F9<;=?B@D", "!+-5\"8:L$1AE%4DO.,BJ/*>NF=?K&HM(67)#'0CP3@GI2;9<", "!&HL#$/6)%.3,0<P1\"+58'(7?249B*-E:>;=@DACFJGIKNMO", "!0@M)2DO4.156*,7G'(FI#$PKEJLN\"&H-+83%/9<:>;=?BAC", "!*.5#2:G)-AK/$+14(CJH\"7@M;>LO03I%FN&',6=PD8E9<?B", "!&(*\")68#%EO',04+$-.5/JL71IMK23FPGHN9<:>;=?B@DAC", "$\":C,/@G.'BO2-354(DI769=8#&1;<?AM*0>!EH)%+FJKNLP", "!&IK'5;M3*CP809D:(+A>=@BFEGJL,2<O.6H#47%\"$1)/?-N", "!&'+\"$FN%#:C)*/6.-3721EI4,>H8(AGLKMPO05J9<;=?B@D", "!6;L.+>O/\":E07=@1$(35)<N8*AKDCGJH-2IM#&F'%,94P?B", "!2:E#\"'()%-410LN3*<H5+>J8$CO9&/P@AFIK.6GM,7D;=?B", "!$(,%#23./?D18JK5&'0769=;\"4N><@CI*+HLEGPM:BFO)-A"]
theorem r_i5new_length : r_i5new.length = (profiles 48).length := by decide
#print axioms r_i5new_length
theorem r_i5new_0 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 0).take 4) ((r_i5new.drop 0).take 4) = true := by decide
#print axioms r_i5new_0
theorem r_i5new_4 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 4).take 4) ((r_i5new.drop 4).take 4) = true := by decide
#print axioms r_i5new_4
theorem r_i5new_8 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 8).take 4) ((r_i5new.drop 8).take 4) = true := by decide
#print axioms r_i5new_8
theorem r_i5new_12 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 12).take 4) ((r_i5new.drop 12).take 4) = true := by decide
#print axioms r_i5new_12
theorem r_i5new_16 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 16).take 4) ((r_i5new.drop 16).take 4) = true := by decide
#print axioms r_i5new_16
theorem r_i5new_20 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 20).take 4) ((r_i5new.drop 20).take 4) = true := by decide
#print axioms r_i5new_20
theorem r_i5new_24 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 24).take 4) ((r_i5new.drop 24).take 4) = true := by decide
#print axioms r_i5new_24
theorem r_i5new_28 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 28).take 4) ((r_i5new.drop 28).take 4) = true := by decide
#print axioms r_i5new_28
theorem r_i5new_32 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 32).take 4) ((r_i5new.drop 32).take 4) = true := by decide
#print axioms r_i5new_32
theorem r_i5new_36 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 36).take 4) ((r_i5new.drop 36).take 4) = true := by decide
#print axioms r_i5new_36
theorem r_i5new_40 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 40).take 4) ((r_i5new.drop 40).take 4) = true := by decide
#print axioms r_i5new_40
theorem r_i5new_44 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 44).take 4) ((r_i5new.drop 44).take 4) = true := by decide
#print axioms r_i5new_44
theorem r_i5new_48 : checkList (linked r_i5new_m r_i5new_B 0) (((profiles 48).drop 48).take 4) ((r_i5new.drop 48).take 4) = true := by decide
#print axioms r_i5new_48
theorem r_i5new_pure : checkCover (linked r_i5new_m r_i5new_B 2) (15,0,0) "!0AL\"$=?%-DJ&#EN+*XY12RU8(;M<'.G>)/FH,3:O9BIQKPSV56T[@CW\\47Z" = true := by decide
#print axioms r_i5new_pure
def r_i8_m : Moduli := ⟨4,2,0⟩
def r_i8_B : List Atom := [⟨0,0,0,0,0⟩, ⟨0,1,0,0,0⟩, ⟨2,0,0,0,0⟩, ⟨2,1,0,0,0⟩, ⟨0,1,-8,0,0⟩, ⟨0,1,8,0,0⟩, ⟨1,1,-6,0,0⟩, ⟨3,1,6,0,0⟩, ⟨1,1,0,0,0⟩, ⟨3,1,0,0,0⟩, ⟨2,0,-8,0,0⟩, ⟨2,0,8,0,0⟩, ⟨3,0,2,0,0⟩, ⟨1,0,-2,0,0⟩, ⟨3,0,6,0,0⟩, ⟨1,0,-6,0,0⟩]
def r_i8_T : List (List Atom) := [[⟨2,0,-3,0,0⟩, ⟨3,1,-4,0,0⟩, ⟨3,1,7,0,0⟩], [⟨2,0,-5,0,0⟩, ⟨3,0,-2,0,0⟩, ⟨3,0,7,0,0⟩], [⟨0,0,4,0,0⟩, ⟨1,0,-4,0,0⟩, ⟨3,0,0,0,0⟩], [⟨2,0,6,0,0⟩, ⟨3,1,-8,0,0⟩, ⟨3,1,2,0,0⟩], [⟨2,1,-7,0,0⟩, ⟨3,0,8,0,0⟩, ⟨3,1,-1,0,0⟩], [⟨2,1,3,0,0⟩, ⟨3,0,-7,0,0⟩, ⟨3,1,4,0,0⟩], [⟨2,0,4,0,0⟩, ⟨3,1,-5,0,0⟩, ⟨3,1,1,0,0⟩], [⟨2,0,-2,0,0⟩, ⟨3,1,-6,0,0⟩, ⟨3,1,8,0,0⟩], [⟨0,1,3,0,0⟩, ⟨2,0,-1,0,0⟩, ⟨2,1,-2,0,0⟩], [⟨0,1,4,0,0⟩, ⟨1,1,-5,0,0⟩, ⟨3,0,1,0,0⟩], [⟨2,1,4,0,0⟩, ⟨3,0,3,0,0⟩, ⟨3,1,-7,0,0⟩], [⟨0,0,1,0,0⟩, ⟨1,0,4,0,0⟩, ⟨3,0,-5,0,0⟩], [⟨0,0,7,0,0⟩, ⟨2,1,-8,0,0⟩, ⟨2,1,1,0,0⟩], [⟨0,0,-3,0,0⟩, ⟨0,0,-2,0,0⟩, ⟨0,0,5,0,0⟩], [⟨0,1,7,0,0⟩, ⟨1,0,-5,0,0⟩, ⟨3,1,-2,0,0⟩], [⟨2,1,6,0,0⟩, ⟨3,0,-3,0,0⟩, ⟨3,1,-3,0,0⟩], [⟨0,0,6,0,0⟩, ⟨0,1,-5,0,0⟩, ⟨0,1,-1,0,0⟩], [⟨0,0,8,0,0⟩, ⟨0,1,-6,0,0⟩, ⟨0,1,-2,0,0⟩], [⟨2,1,5,0,0⟩, ⟨3,0,-8,0,0⟩, ⟨3,1,3,0,0⟩], [⟨2,0,7,0,0⟩, ⟨3,0,-6,0,0⟩, ⟨3,0,-1,0,0⟩]]
theorem r_i8_base : baseCover r_i8_m 17 r_i8_B r_i8_T = true := by decide
#print axioms r_i8_base
def r_i8 : List String := ["*\"&'!+,$#%()-0.2/13648579<:>;=?B@DACEHFJGIKNLPMO", "!\";<'=>(9:)$,*#+%&-0.2/1364857?B@DACEHFJGIKNLPMO", "!?FM$)+'#(2,B@*.LDJP\"O%&-0/13648579<:>;=ACEHGIKN", "!CJN(9:*$'2,B;)<=#>A+.K\"MO?F%&-0/1364857@DEHGILP", "!&7N%),'#(*.D/+@2\"15$PCFKJ?MLBIOAG-036489<:>;=EH", "!#9=%(*7&M;'><):?+/@HOAJNB,1CELG\"FKDIP$5-0.23648", "E37G!.2\":<#/0*&(+1?-,@6%M9)=>';AIOFCNKBHLDJP$548", "!#'(*\"$)%&+,-0.2/13648579<:>;=?B@DACEHFJGIKNLPMO", "!$'*7\"&L%5MO#P()+,-0.2/136489<:>;=?B@DACEHFJGIKN", "!BIP0*GL#?D$\"&'%,@+-().2/13648579<:>;=ACEHFJKNMO", "!,-C$)0@#MN*&(+%'AHPEDOL\"K.2/13648579<:>;=?BFJGI", "#'9;>=FH!GI$(,*2@+.B<):?\"AECPLDJ%&-0/1364857KNMO", "!&3L1(6E$)+'%,*/C.\"-2#0?HN@JPDGKFBOIAM48579<:>;=", ")':=<37>!/1$(,&6P.+?9\";D*2E#FJ@LKBHMCIN%5OAG-048", "!+0A-$'?B*,C\"#%&().2/13648579<:>;=@DEHFJGIKNLPMO", "!BHN($1?K')LA*/ECP\"#%&+,-0.23648579<:>;=@DFJGIMO", "\"$8PM'(LN45K!/1&7O)%+,#*-0.2369<:>;=?B@DACEHFJGI", "!+/B*,37G'14\"LN%6O8&KA#?MCIP$5()-0.29<:>;=@DEHFJ", ",2IP./MNF;<G!EH#LO$\"&'=>(9:)%+*1AKCJ-0364857?B@D", "!%7O./384-25$6N&(+'\"),1@B*0F#GJ?MKDILCHPAE9<:>;=", "76FH8(2J9.1:!MO#@C&5K'=>+/D;)<A,-B*0E\"GI?LN$3P%4", "!#:<*\"&'349>6$%8()+,-0.2/157;=?B@DACEHFJGIKNLPMO", "!#'(%$*+7),K@?AD5&NC\"B-0.2/136489<:>;=EHFJGILPMO", "'(FI)\"$+*,GJO46N!-0K%8L#MP&3.2/1579<:>;=?B@DACEH", "(*7N3$AFI58HKGJM!-0#')%6O&4L,\"+ECP.2/19<:>;=?B@D", "\"*.B%'2A>=EI@37?!48)9;+#,5&N:(<GCOK$6MDH-0/1FJLP", ")(.0-/AD958;<=EJ!LP'%,3#47&MB+2C*1I\"HK$6N@GO?F:>", "!%)*&#4M('AD8$CIO\"@G+,-0.2/136579<:>;=?BEHFJKNLP", "!$)+\"%'*#&(,75KMOEJPLCHNAF-0.2/136489<:>;=?B@DGI", "!?EK#BHP$%/0),6N-.38\"'(&4L*2@D+1579<:>;=ACFJGIMO", "!#9=)'LOG;<EI(-6K,1H\"583$N7&M?+/B*0P%4.2:>@DACFJ", "-(5H0'7G>$*;D/2CF9=E!KN%3L.+?<):@JPAIOB,1M&6\"#48", "!%',$&MP54LN8*+7EFGHJIKO\"#()-0.2/1369<:>;=?B@DAC", "!)<=,$9;45EJ8*+7G'(FHIMNK#LP\"O%&-0.2/136:>?B@DAC", "!AFK-/462*,0C58BJ\"?LO.1P%7N&3M($+)#'9<:>;=@DEHGI", "!CIO&%;>()569:AB=<GJF'13#KP*\",/+@L$7MDHN?E-0.248", "!*/C-0@A.,JN=<EIG$5BK38L#47&6P)9;+%'2\"1>(:MDHO?F", "!&6O'%1@3$AFD/2CH,.KM*+LPEJN\"#()-048579<:>;=?BGI", "!+.C2$)B5347?\"JNGFMPI#AKL',8%6O*&(-0/19<:>;=@DEH", "!#/2'*8O($&)+.EK1\",C5347G@BF?IPAJNL%6MDH-09<:>;=", "!$)+-/MP35:<8.07@46?B%(1H9>I#EJ&',D*2GCOL\"KNAF;=", "!$7P%5BJ+.FM,*?D2&)CA'(@EGLNIHKO\"#-0/136489<:>;=", "!,/D$\"3M1*FK7)+L?'(AE&4BI@CJNGHO#56%8P-0.29<:>;=", "!\"@C/(4H20FI3*+56$%89:EJ=#';B-1D)<>7&M?,.OAGKNLP", "!$3K)'-2+\"1A/*IOD@BCFEMPG,0NH#?LJ(.6%&48579<:>;=", "!\"EJ%&/05*+476LN@?MPA$(.C38DF-2GIHKO)#'B,19<:>;=", "\"BHO&$38')?C(%1A/-FI45:=7.069;LN<>GJ!+,#KP*2@DEM", "!%',(&1@+/FL35ADB$7GJ).8K\"CIM*2HO46NP#?E-09<:>;=", "')9=+#.C,/FM02EI@58?D$(1H37JK;<LNABOP*-G!%&\"46:>", "!(9;$5CH%,<>&\"3L/-478.16A')?B#+0EFKPG*2NI:=J@DMO", "!\"EJ$#6O'&/D02@B1(7G35:<8%CH?9=AI*-LK;>MN+.FP),4"]
theorem r_i8_length : r_i8.length = (profiles 48).length := by decide
#print axioms r_i8_length
theorem r_i8_0 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 0).take 4) ((r_i8.drop 0).take 4) = true := by decide
#print axioms r_i8_0
theorem r_i8_4 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 4).take 4) ((r_i8.drop 4).take 4) = true := by decide
#print axioms r_i8_4
theorem r_i8_8 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 8).take 4) ((r_i8.drop 8).take 4) = true := by decide
#print axioms r_i8_8
theorem r_i8_12 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 12).take 4) ((r_i8.drop 12).take 4) = true := by decide
#print axioms r_i8_12
theorem r_i8_16 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 16).take 4) ((r_i8.drop 16).take 4) = true := by decide
#print axioms r_i8_16
theorem r_i8_20 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 20).take 4) ((r_i8.drop 20).take 4) = true := by decide
#print axioms r_i8_20
theorem r_i8_24 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 24).take 4) ((r_i8.drop 24).take 4) = true := by decide
#print axioms r_i8_24
theorem r_i8_28 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 28).take 4) ((r_i8.drop 28).take 4) = true := by decide
#print axioms r_i8_28
theorem r_i8_32 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 32).take 4) ((r_i8.drop 32).take 4) = true := by decide
#print axioms r_i8_32
theorem r_i8_36 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 36).take 4) ((r_i8.drop 36).take 4) = true := by decide
#print axioms r_i8_36
theorem r_i8_40 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 40).take 4) ((r_i8.drop 40).take 4) = true := by decide
#print axioms r_i8_40
theorem r_i8_44 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 44).take 4) ((r_i8.drop 44).take 4) = true := by decide
#print axioms r_i8_44
theorem r_i8_48 : checkList (linked r_i8_m r_i8_B 0) (((profiles 48).drop 48).take 4) ((r_i8.drop 48).take 4) = true := by decide
#print axioms r_i8_48
theorem r_i8_pure : checkCover (linked r_i8_m r_i8_B 2) (15,0,0) "!\"AB#@FK$&?C%5DH)04I/*,-12:=68TU9'(;<>LNO+.GRVWZSMPQXEJ\\[37Y" = true := by decide
#print axioms r_i8_pure
end Rank2Mixed26
