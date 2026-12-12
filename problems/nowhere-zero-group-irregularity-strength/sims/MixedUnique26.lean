import Std

namespace MixedUnique26

-- Free integer coordinates are encoded in base 9; coefficients in the
-- difference of a packet equation have absolute value <= 4, so a zero
-- encoded difference implies every free-coordinate difference is zero.
structure Atom where
  c : Nat
  k1 : Nat
  k2 : Nat
  f : Int
  deriving BEq
abbrev Packet := Nat × List Nat
abbrev Profile := Nat × Nat × Nat

structure Region where
  m1 : Nat
  m2 : Nat
  atoms : List Atom
  zero : Atom

structure Witness where
  kind : Nat
  g : Nat
  b : Nat
  profile : Profile
  packets : List Packet

def add (r : Region) (v w : Atom) : Atom :=
  ⟨(v.c+w.c)%4,(v.k1+w.k1)%r.m1,(v.k2+w.k2)%r.m2,v.f+w.f⟩

def neg (m1 m2 : Nat) (v : Atom) : Atom :=
  ⟨(4-v.c)%4,(m1-v.k1)%m1,(m2-v.k2)%m2,-v.f⟩

def atom (c : Nat) (ks : Nat × Nat) (f : Int) : Atom := ⟨c,ks.1,ks.2,f⟩

def kernel (kind : Nat) : List (Nat × Nat) :=
  if kind=0 then (List.range 3).map fun i => (i,0)
  else if kind=2 then (List.range 9).map fun i => (i,0)
  else (List.range 3).flatMap fun i => (List.range 3).map fun j => (i,j)

def hkernel (kind : Nat) : List (Nat × Nat) :=
  (List.range 3).map fun i => if kind=2 then (3*i,0) else (i,0)

def coset (m1 m2 : Nat) (ks : List (Nat × Nat)) (f : Int) : List Atom :=
  ks.flatMap fun k => let x := atom 0 k f; [x, neg m1 m2 x]

def basis (i : Nat) : Int := Int.ofNat (9^i)

def region (kind g b : Nat) : Region :=
  let m1 := if kind=2 then 9 else 3
  let m2 := if kind=3 then 3 else 1
  let off := if kind=0 then 0 else 1
  let ks := kernel kind
  let hs := hkernel kind
  let central := (List.range 4).flatMap fun c => ks.map fun k => atom c k 0
  let extra := if kind=0 then [] else coset m1 m2 ks 1
  let goods := (List.range g).flatMap fun i =>
    let j := off+2*i
    coset m1 m2 hs (basis j) ++ coset m1 m2 hs (basis (j+1)) ++
      coset m1 m2 hs (basis j + basis (j+1))
  let spares := (List.range b).flatMap fun i => coset m1 m2 hs (basis (off+2*g+i))
  ⟨m1,m2,central++extra++goods++spares,⟨0,0,0,0⟩⟩

def checkPacket (r : Region) (p : Packet) : Bool :=
  let (tag,inds) := p
  if !(inds.all fun i => i < r.atoms.length) then false else
  let q := inds.map fun i => r.atoms[i]?.getD r.zero
  match tag,q with
  | 0,[c,x,y,z] => x != r.zero && y != r.zero && z != r.zero &&
      add r (add r x y) z == c
  | 1,[c,x,y] => x != r.zero && y != r.zero && add r x y == c
  | 2,[x,y] => x != r.zero && neg r.m1 r.m2 x == y
  | _,_ => false

def checkCover (r : Region) (prof : Profile) (ps : List Packet) : Bool :=
  (ps.all (checkPacket r)) &&
  (ps.filter (fun p => p.1 == 0)).length == prof.1 &&
  (ps.filter (fun p => p.1 == 1)).length == prof.2.1 &&
  (ps.filter (fun p => p.1 == 2)).length == prof.2.2 &&
  (ps.flatMap Prod.snd).length == r.atoms.length &&
  ((ps.flatMap Prod.snd).foldl (fun m i => m ||| (1 <<< i)) 0) == (1 <<< r.atoms.length)-1

def checkWitness (w : Witness) : Bool := checkCover (region w.kind w.g w.b) w.profile w.packets

-- A binary exact encoding: ASCII value minus 33, then tag and fixed-length indices.
def decode : Nat -> List Nat -> List Packet
  | 0,_ => []
  | _+1,[] => []
  | fuel+1,t::rest =>
      let len := if t=0 then 4 else if t=1 then 3 else 2
      (t,rest.take len)::decode fuel (rest.drop len)

def parse (s : String) : List Packet := decode s.length (s.toList.map fun c => c.toNat-33)

def mk (kind g b e a p : Nat) (s : String) : Witness := ⟨kind,g,b,(e,a,p),parse s⟩

-- Exact arithmetic behind the small terminal domain.
theorem r0_terminal (g b e a p : Nat) (hb : b<=2) (he : 1<=e)
    (ha : a%2=0) (hk : 2<=e+a)
    (hm : 12+18*g+6*b=4*e+3*a+2*p)
    (hp : g=0 \/ p<9)
    (hA : g=0 \/ a<6 \/ e+a<8)
    (hE : 3*g+b<4 \/ e<7 \/ e+a<8) : g<=2 := by
  omega

theorem r9_mixed_reduction (g e a p : Nat) (hg : 1<=g) (he : 1<=e)
    (ha : a%2=0) (hk : 2<=e+a)
    (hm : 54+18*g=4*e+3*a+2*p) :
    (9<=p) \/ (6<=a /\ 8<=e+a) \/ (4<=e /\ 2<=a /\ 7<=e+a) \/
    (5<=e /\ 1<=p /\ 6<=e+a) \/ (a=0 /\ p=0 /\ g%2=1) := by
  omega

theorem pure_reduction (g e : Nat) (h : 54+18*g=4*e) (hg : 5<=g) :
    g%2=1 /\ 54+18*(g-4)=4*(e-18) /\ 2<=e-18 := by omega

theorem r0_cyclic_improvement (m : Nat) (hm : 1<=m) (hc : m%3=1) :
    let a := (2*m-2)/3
    let h := m-a
    3*a+1=2*m-1 /\ 1<=h /\ h<=2*a+1 /\
      (a%4=0 /\ h%2=1 \/ a%4=2 /\ h%2=0) := by
  dsimp; omega

#print axioms r0_terminal
#print axioms r9_mixed_reduction
#print axioms pure_reduction
#print axioms r0_cyclic_improvement

set_option maxRecDepth 10000
set_option maxHeartbeats 0
def w_0_0_0 : List Witness := [
  mk 0 0 0 1 2 1 "!!\"&*\"%'+\"#$,#()",
  mk 0 0 0 2 0 2 "!!)*+#\"#!$&'(#%,",
  mk 0 0 0 3 0 0 "!!#&,!*\"%(!'$)+"
]


def w_0_0_1 : List Witness := [
  mk 0 0 1 1 2 4 "!!(*,\"+%'\")$&#\"##-.#/0#12",
  mk 0 0 1 1 4 1 "!!'+,\"($%\"&)*#-.\"1\"/\"2#0",
  mk 0 0 1 2 0 5 "!!\"$,!*#%'#&+#()#-.#/0#12",
  mk 0 0 1 2 2 2 "\"!/0\"1#-!2'(.#%,#&+!$\")*",
  mk 0 0 1 3 0 3 "!!$&(!%\")+!#'*,#-.#/0#12",
  mk 0 0 1 3 2 0 "\"!\"#!1%+-!$&./!0'(2\")*,",
  mk 0 0 1 4 0 1 "!!\"$,!&#)+!0%*2#-.!1'(/"
]


def w_0_0_2 : List Witness := [
  mk 0 0 2 1 2 7 "!!\"&*#-.#/0#12#34#56#78\"'+,\"$#%#()",
  mk 0 0 2 1 4 4 "!!$&(\"+%'\")*,\"-\"1\".#2#/0#34#56#78",
  mk 0 0 2 1 6 1 "\"!-.!1/45\"0\"2\"#36#78\"$)+\"%(*\",&'",
  mk 0 0 2 2 0 8 "!!%&'#\"##()!*$+,#-.#/0#12#34#56#78",
  mk 0 0 2 2 2 5 "!!\"$,\"/#1#-.!0'(2\"*%)#&+#34#56#78",
  mk 0 0 2 2 4 2 "!!#38#56!/147#-.\"0\"2\"+$(\"*%)\",&'",
  mk 0 0 2 3 0 6 "!!$%)!#\"&,!+'(*#-.#/0#12#34#56#78",
  mk 0 0 2 3 2 3 "\"!56\"3\"7!8$+4!*#%'!)&(,#-.#/0#12",
  mk 0 0 2 3 4 0 "!!$&(\")*,\"+%'\"4\"6\"7#3!1-58!0./2",
  mk 0 0 2 4 0 4 "!!\"')!$#(*!%&.1!,+-2#/0#34#56#78",
  mk 0 0 2 4 2 1 "\"!\"#\"*&(#%,!6$+8!5-23!/147!0').",
  mk 0 0 2 5 0 2 "!!#./!\")*,#&+!%$38#12!5-07!4'(6",
  mk 0 0 2 6 0 0 "!!'+,!#\"01!)(67!8%*4!$&-2!5./3"
]


def w_0_1_0 : List Witness := [
  mk 0 1 0 1 4 7 "!!#&,\")\"(\"+%'#$*\"-49#/0\".3:#12#56#78#;<#=>",
  mk 0 1 0 1 6 4 "!!(*,\"%'+\")$&\"-49\"/#1#56#78\".3:\"0\"2#;<#=>",
  mk 0 1 0 2 2 8 "!!$%)#&+!,*36\"'#(#-.#=>\"\"45#/0#12#78#9:#;<",
  mk 0 1 0 2 4 5 "!!\"%+\"$'*!4&,6#()\"8->#/0#12\"7.=\"3#5#9:#;<",
  mk 0 1 0 3 2 6 "\"!78\".3:!6')4!9#-5!+\"&(#$*#%,#/0#12#;<#=>",
  mk 0 1 0 3 4 3 "!!#9>!1\"4;!73:=#/0\"<28#-.#56\"+$(\"*%)\",&'",
  mk 0 1 0 4 0 7 "!!(*,!&%<=!>$+:!9');#\"##-.#/0#12#34#56#78",
  mk 0 1 0 4 2 4 "\"!=>\"915!<#08!46:;!7/23#-.!,\"%'#$*#&+#()",
  mk 0 1 0 4 4 1 "!!\"/2#-.!6018!73;>!:45<\"=#9\"$)+\"%(*\"&',",
  mk 0 1 0 5 0 5 "!!/5>!.-02!1#8=#34!')67!%\"(,#$*#&+#9:#;<",
  mk 0 1 0 5 2 2 "\"!/0\"8->#12!:\".6#34!579<!='(;!*$+,!#%&)",
  mk 0 1 0 6 0 3 "!!#%*#&+!,\"$(!7')3#56!489<#=>!-./1!02:;",
  mk 0 1 0 6 2 0 "\"!$*\"#%+!&\"),!('38!5.17!64:=!9/2;!>-0<",
  mk 0 1 0 7 0 1 "!!'+,#()!$&-2!8%*4!/19<!35;>!#\"67!0.:="
]


def w_0_1_1 : List Witness := [
  mk 0 1 1 1 6 7 "!!)*+\",&'\"($%\"?\"C\"@#D#AB\"9-3#;<\":.4#/0#12#56#78#=>",
  mk 0 1 1 2 4 8 "!!\"$,!-&*/\"%'+#()#?@#AB#CD\"<04#78\"5.;#9:\"#36#12#=>",
  mk 0 1 1 3 4 6 "!!\"AD!C&*?!B%+@\",$)\"'#(\"6-<#34\"5.;#/0#12#78#9:#=>",
  mk 0 1 1 4 2 7 "\"!%,\"+$(!B&*@!A')C!<>?D!9:;=#\"##-.#/0#12#34#56#78",
  mk 0 1 1 4 4 4 "!!04;!A38?!D67@!:<BC#=>\"529\"\"./\"1#-\"*$'#%,#&+#()",
  mk 0 1 1 5 0 8 "!!/3<!.258!1-47!#06;!&\"'+#$*#%,#()#9:#=>#?@#AB#CD",
  mk 0 1 1 5 2 5 "\"!CD\"A\"?!B/2@!1&*-!.0<=!+#$)#%,#9:!'(;>#34#56#78",
  mk 0 1 1 5 4 2 "\"!()\"+%'#$*\"\"&,#?@\"D#B!A58C!.236!=479!-/;>!:01<",
  mk 0 1 1 6 0 6 "!!'+,!(&)*!%$67!1/38!5\"2=!>#04#-.#9:#;<#?@#AB#CD",
  mk 0 1 1 6 2 3 "\"!\"#\"*&(#%,!@$+B#CD!?')A#-.!8/26!;019!53<=!:47>",
  mk 0 1 1 6 4 0 "\"!$*\"#%+\"&',\")\"(!<-0:!@.1D!7/23!469>!;=?B!A58C",
  mk 0 1 1 7 0 4 "!!$%)#&+!*,BC#?@!/1AD!2'(.!-#6=!:\"04#78!539>#;<"
]


def w_0_1_2 : List Witness := [
  mk 0 1 2 4 4 7 "\"!%,\"$)+\"#&*\"\"'(!F-2H!1/?D!.0EJ!G@CI#34#56#78#9:#;<#=>#AB",
  mk 0 1 2 5 2 8 "\"!;<\"-49!>#28!%&:=!\")*,!3$+7#56#/0!'(.1#?@#AB#CD#EF#GH#IJ",
  mk 0 1 2 5 4 5 "\"!78\"32=\".5<\"4-:!/#69!?01C!&$;>!'\"*,!@%+D#()#AB#EF#GH#IJ",
  mk 0 1 2 6 2 6 "\"!GH\"I#E!J9>F!;58=!:$+<!'\"*,!%&47!()36#-.#/0#12#?@#AB#CD",
  mk 0 1 2 6 4 3 "\"!=>\"9/7\"30;\":\"<!#)+,#56!48FI#GH!BDEJ#?@!A&*C!$%.1!('-2",
  mk 0 1 2 7 0 7 "!!-7>!5\".9!#)+,!1/:;!02<=!4'(6!&%38#$*#?@#AB#CD#EF#GH#IJ"
]


def w_0_2_0 : List Witness := [
  mk 0 2 0 5 4 8 "\"!?@\"OAG\"B\"D\"FCP!46HI!53EJ#78!,#$'#()!&%01!*+/2#-.#9:#;<#=>#KL#MN",
  mk 0 2 0 6 4 6 "\"!%,\"$\"&\"(*+\"#')!P-0N!5.17!K/2M!><LO!4368!9:;=#?@#AB#CD#EF#GH#IJ"
]


def w_2_0_0 : List Witness := [
  mk 2 0 0 1 2 22 "\"!.A#EF#GH#IJ#KL#MN#OP#QR#ST#UV#4;#0?##(#,C#69#2=#%&#*<#78\"D+:#$'#1>#-B!\")35#/@",
  mk 2 0 0 1 4 19 "!!'+>#EF#GH#IJ#KL#MN#OP#QR#ST#UV#\")\"7%3#5:#/@#-B\"$1A\".8D\"(#&#*<#,C#0?#2=#4;#69",
  mk 2 0 0 1 6 16 "!!-1;#EF#GH#IJ#KL#MN#OP#QR#ST#UV#\")#$'\">+4#69#,C#*<#/@#.A\"=%B\"#7:\"D&?\"3(5\"802",
  mk 2 0 0 1 8 13 "!!&EP#IJ#KL\"F)V#QR#GH#MN#ST\"O'U\"$36#+D#-B#4;\"\"0@#2=\",9A\"*%/\"(.?\"<#C#1>#5:#78",
  mk 2 0 0 1 10 10 "!!.29#EF#GH#IJ#KL#MN#OP#QR#ST#UV#\")\"'-?\"6#4\">$D\"A0;\"+&/\"=%B\"@*7\"C,8\"3(5\"1:<",
  mk 2 0 0 1 12 7 "!!\"2<#EF#IJ#MN#QR#ST#GH#KL\"'OV\"$PU\"9%5\"17?\"C,8\"6*-\">&B\"D+:\"(0=\"4#;\"@)A\"3./",
  mk 2 0 0 1 14 4 "!!\"MP#EF#IJ#ST\"N'H#QR\"L&V\"U$O\"K#G\"@,5\"-(/\"<06\">.:\"4?C\"9=A\"D*;\"7)8\"%1B\"3+2",
  mk 2 0 0 1 16 1 "!!\"IL#EF\")OR\"&JS\"G'M\"P#T\"H$N\"%KV\"Q(U\"=*4\"B-6\"912\",7C\"3./\":?@\"D05\"+;>\"8<A",
  mk 2 0 0 2 0 23 "!!3>C#EF#MN#OP#GH#QR#IJ#ST#KL#UV#%&#-B#78#0?!<*,1#\")##(#$'#+D#.A#/@#2=#4;#5:#69",
  mk 2 0 0 2 2 20 "!!'IV#OP#EF#GH#MN#QR#KL#ST!*-JU#\")#4;#69#1>#,C\"?$<#/@#.A#%&#78\"03B##(#+D#2=#5:",
  mk 2 0 0 2 4 17 "!!\"1=#EF#GH#IJ#KL#MN#OP#QR#ST#UV#78#0?#69#/@!&#+>\"($%#.A#-B\"':;#,C\"4)5\"D23#*<",
  mk 2 0 0 2 6 14 "\"!IJ#EF#MN#QR#ST#OP#KL#GH#UV#+D#5:#0?#%&#/@#69!B$,4\"2\"1\"7*.\"<)=\"A(C!#'38\">-;",
  mk 2 0 0 2 8 11 "!!#KP#EF#MN#UV#GH#QR#IJ#ST!A?LO#$'\"%37\":-.#,C\"B&=\"18>\")\"(\";*2\"+4<#69\"D05#/@",
  mk 2 0 0 2 10 8 "!!+-8#EF#GH#IJ#KL#MN#OP#QR!D<SV\"\"TU#%&\"6AC\"$,=\"#2?\"0'*\"5(7\"14B\"9>@\":);\"3./",
  mk 2 0 0 2 12 5 "!!&.<#EF#MN#OP#GH#QR\"L)J!U,?K\"I%S\"T\"V\"$36\"5@C\"7/2\"B*9\"8(:\"=#D\"A0;\"1'+\"-4>",
  mk 2 0 0 2 14 2 "!!\",B#EF#GH!V36J\"P)N\"#RU\"T&L\"K(O\"Q%I\"S$M\"/8<\"24C\"19=\"-;@\"+:?\"0'*\".5>\"7AD",
  mk 2 0 0 3 0 21 "!!\"QT#OP#MN#KL#IJ#GH#EF#UV!*2RS#4;#+D##(#1>#5:!3)<=#$'#%&#,C#-B#.A#/@#0?#69#78",
  mk 2 0 0 3 2 18 "!!\"/?#EF#GH#IJ#KL#MN#OP#QR#ST#UV#78#1>#2=#69!B#0:!-%)*\"3(5#,C#4;\"<&@#$'#+D#.A",
  mk 2 0 0 3 4 15 "!!$GN#ST#EF#IJ#OP#KL#QR#UV!1.HM#4;#+D#5:#78!)(2>#,C\"#0A#/@#%&\"\"*=\"?-3\"B'<#69",
  mk 2 0 0 3 6 12 "!!;@B#EF#IJ#MN#QR#ST#OP#KL#GH#UV##(#1>#69!*\"3D!7)+.\"&,?\"04A\"%-=\":<C\"8$5\"/'2",
  mk 2 0 0 3 8 9 "!!$KR#EF#GH#IJ#UV#ST#MN#OP!96LQ#*<#0?!5(+-\"#7:\";>B\"C)D\"2\"1\"A%=\"',@\"3./\"4&8",
  mk 2 0 0 3 10 6 "!!(RU#GH#KL#OP#ST#EF#IJ!Q-DM!V+@N\"$\"#\"8&3\"*;=\"7':\",9A\"%1B\"<24\"C.6\"5/0\">)?",
  mk 2 0 0 3 12 3 "!!'*?#EF#KL#QR!,-GJ\"I(M!O:;U\"#PS\"T$H\"N%V\"&+@\"\"34\"A)B\"9CD\"7/2\">08\"<15\".6=",
  mk 2 0 0 3 14 0 "\"!GH!@?EV!JLPQ!KMOR\"$NS\"#FI\"\"TU\"9%5\"8+.\"6*-\"=&A\",7C\"/(1\"4>D\"'0<\"B2:\";)3",
  mk 2 0 0 4 0 19 "!!(+=#EF#IJ#MN#QR#ST#OP#KL#GH#UV#5:#-B#%&#.A!>$23#69#\")!<*,1#4;!C#'D#/@#0?#78",
  mk 2 0 0 4 2 16 "!!#MR#EF#IJ#ST#OP#KL#GH#UV!,*NQ#%&#$'#\")#1>#/@#-B\"?(A#+D#2=\"C.6!70:<!5389#4;",
  mk 2 0 0 4 4 13 "!!(/B#EF#IJ#MN#QR#ST#OP#KL#GH#UV#4;#1>#69#+D!&#,=\"7<@\"-$*\"5%:!?\"08!.)3A\"'2C",
  mk 2 0 0 4 6 10 "!!4?A#EF#IJ#MN#QR#ST#OP#KL#GH#UV##(!1,/<\"+5D!$'39!B68C\"\"0@\"7&;\"2)*\"%-=\">.:",
  mk 2 0 0 4 8 7 "!!9@D#EF#KL#QR#GH#MN#ST#IJ!$'OV!,2PU!6%+1\"*7A\"C&>\"<.8\"(0=\"-3?\"#/B\"5\"4\":);",
  mk 2 0 0 4 10 4 "!!$OV#IJ#EF#GH#KL!\"'NU!R-CT!S6:Q\")MP\"%1B\"+&/\"5#3\"29>\"7<@\"A*8\"D(=\"4.0\",;?",
  mk 2 0 0 4 12 1 "!!#GL#IJ!O.=E!T*BN!R$)V\"%FM\"\"PQ\"(HU\"K&S\"+8A\",6D\"13C\"@-4\"':;\"7/2\"5<>\"?09",
  mk 2 0 0 5 0 17 "!!,-7#EF#GH#IJ#KL#MN#OP#QR#ST#UV#\")#+D#69#.A!</BC!8&(5!%#1@#$'#0?!3*:>#2=#4;",
  mk 2 0 0 5 2 14 "!!+14#EF#IJ#MN#QR#ST#OP#KL#GH#UV#$'#.A#78#5:\"3>C#0?!,\"#2!*()-!%9=B\"6@D!<&/;",
  mk 2 0 0 5 4 11 "!!'GT#MN#EF#IJ#QR#UV#KL#OP!ADHS#1>#5:#78#4;!<*+2!)$.=\"@\"?\"-9B\"0%,\"(#&!6/3C",
  mk 2 0 0 5 6 8 "!!&LS#IJ#QR#GH#OP#EF#MN#UV!.2KT#5:!-+89!304>!#)7;\"*%/\"A,6\"(1<\"D\"C\"@$=\"?'B",
  mk 2 0 0 5 8 5 "!!\"MP#EF#GH#UV#IJ#KL!79OT!>=RS!86NQ!413?\":);\"5AB\"(2D\"C$@\"-'0\"/%+\"*&.\"#,<",
  mk 2 0 0 5 10 2 "!!(.C#EF#IJ!K$&M!V0AH!35OT!;:PQ\"%GR\"L\"N\"S)U\">+4\"#2?\"19=\"B'<\"8,-\"@*7\"D/6",
  mk 2 0 0 6 0 15 "!!9@D#EF#KL#QR#GH#MN#ST#IJ#OP#UV#5:#0?#%&!#)+>#,C!8/;=#*<!4\"'6#.A!7$-1!B(23",
  mk 2 0 0 6 2 12 "!!3?B#EF#KL#QR#GH#MN#ST#IJ#OP#UV#$'#*<#69\"D-8!/+0C!&#2@!,)4>!\"(1A!7.;=\"5%:",
  mk 2 0 0 6 4 9 "!!$57#EF#KL#QR#GH#MN#ST#IJ#OP#UV!9'./!,%)2!31;?\"*4D!0@AB\"6(8!&:<C\">\"=\"-#+",
  mk 2 0 0 6 6 6 "!!(/B#EF#IJ#MN#QR#ST#OP!H*>L!U67G!+0KV!<',4!D$1:\"\"#)\"5-2\"%8;\"?&C\"=.9\"3@A",
  mk 2 0 0 6 8 3 "!!)-C#EF#GH#IJ!=?KP!8:QV!0/NO!S&(M!<@LU\"R\"T\"B*9\"#35\"%,>\"26A\"D14\"+'.\"$7;",
  mk 2 0 0 6 10 0 "\"!0?!>DER!QHKM!%$NO!73IT!F.@V!+/GP\"L)J\"U\"S\"#,<\"(58\"14B\"A29\"6&:\"*'-\";=C",
  mk 2 0 0 7 0 13 "!!(-D#EF#IJ#MN#QR#ST#OP#KL#GH#UV#2=#5:#%&#.A!+#9>!603B!C7;@!1$4?!*\"',!<)/8",
  mk 2 0 0 7 2 10 "!!'ER#KL#GH#IJ#MN#OP#ST#UV!-0FQ#69#*<!31:@!?$.8\"7BC#%&!#)45!,+2>\"D(=!/\";A",
  mk 2 0 0 7 4 7 "!!&FM#GH#IJ#KL#OP#QR#ST#UV!,0EN!3$%5!-#;>!C(.8!@1<B!'7?D\"9+/\"26A\"\"*=\")4:",
  mk 2 0 0 7 6 4 "!!#QV#GH#KL#OP#ST!-+FI!N*CJ!M9:E!B@RU!'015!?\",3\"6=>\"(2D\".)/\"$7;\"<%A\"4&8",
  mk 2 0 0 7 8 1 "!!)NO#EF!+,GJ!DCRS!M56U!4;HK!1-IT!V#%P\"$LQ\"(/>\"2:=\"?'B\"9*0\"8\"7\"A&<\"@.3",
  mk 2 0 0 8 0 11 "!!$2C#EF#KL#QR#GH#MN#ST#IJ#OP#UV#/@#4;!%8?A!'015!D#&=!\"*-:!9,7<!)3>B!6(+.",
  mk 2 0 0 8 2 8 "!!6CD#EF#GH#IJ#KL#MN#OP#QR!()SV!#\"TU#-B!%./7!$*,4!:03=!8+5>!A&'?\"2;<\"@19",
  mk 2 0 0 8 4 5 "!!*24#EF#GH#IJ#KL#MN!Q0@O!T6:V!&%RS\"$PU!,/1D!\")+=\"7(9\"3?B!-<AC!'#8;\".5>",
  mk 2 0 0 8 6 2 "!!#OT#EF#IJ!()KN!01SV!G*BM!39LQ!R-=H!/,PU!526<\"@'C\"%\"$\"&47\"D+:\"8>?\".;A",
  mk 2 0 0 9 0 9 "!!#EJ#MN#QR#UV#GH#KL#OP#ST!$\"FI#%&#+D!0,1B!<*@A!=/>?!(-.3!;25C!)'7:!6489",
  mk 2 0 0 9 2 6 "!!*15#EF#IJ#MN#QR#ST#OP!G/>K!V89H!0+LU!7.;=!\")-D\"<'?!#$,B!&%34\"6AC!@(2:",
  mk 2 0 0 9 4 3 "!!&,>#EF#MN#OP!79HU!Q.DK!TJLS!5:GR!*0IV!-\"'/!(%1A!;$=@\"3?B\"8#6\")+C\"<24",
  mk 2 0 0 9 6 0 "\"!UV!E35S!D@GR!J$(L!M\"'Q!=<NO!H48T!.+FK!2,IP!/*9;\"A#?\"6&:\"C-7\"B%>\"0)1",
  mk 2 0 0 10 0 7 "!!\"68#EF#GH#IJ#KL#MN#OP#QR!U.BS!V3;T!#$/?!5*4=!,'9D!(%+>!-02C!1&:@!7)<A",
  mk 2 0 0 10 2 4 "!!'2@#EF#KL#QR#GH!MJSU!P.CT!V9;N!I()O!0\"8<!1$5>!:#BD!,+/A\"%-=\"&47!6*3?",
  mk 2 0 0 10 4 1 "!!)NO#EF!1,GP!>?QT!J$&H!.2LU!KMSV!48IR!:(@A\"9+/!B*CD!0#7<\"%-=\"3'6\"\"5;",
  mk 2 0 0 11 0 5 "!!(7:#EF#IJ#MN#QR#ST!G*AO!H\"'V!K46U!P58L!=#&?!1)9>!0,/D!-.2<!@$%B!;+3C",
  mk 2 0 0 11 2 2 "!!;@B#EF#IJ!M#&Q!T79V!,-OR!48GP!S0CK!H*>L!)%NU!+(:A!'123\".6=!D\"/5\"?$<",
  mk 2 0 0 12 0 3 "!!%HQ#IJ#ST#KL!V39P!E,?M!:6GR!0+FO!B>NU!2#'*!/)5@!&4AD!$(1C!<\"-8!7.;=",
  mk 2 0 0 12 2 0 "!!5?@!$#EV!R0<L!OHIM!&%TU!J/>F!G67K!+2NQ!*1PS!;-9D!'\".=\"C,8!4)AB\"(3:",
  mk 2 0 0 13 0 1 "!!;>D#EF!=AIR!65JK!(&NQ!S*BG!C@PU!H7:L!M/?O!V#'T!9)+0!8\"%3!,.1<!$-24"
]


def w_2_0_1 : List Witness := [
  mk 2 0 1 15 0 0 "!!\"/?!'#NU!)$GP!;%01!Z&(\\!7*6=!M+AS!J,@V!-.IL!C2<D!83FO!59KT!4:XY!>BHQ!WER["
]


def w_2_1_0 : List Witness := [
  mk 2 1 0 18 0 0 "!g$W_!XHS\\!Y-?[!!Z^e!UIcf!h1Ad!<B`a!39]b!EGKN!R+@J!2,OV!P%(T!84FM!&#LQ!\")6;!0':>!.*/D!C57="
]


def w_3_0_0 : List Witness := [
  mk 3 0 0 1 2 22 "!!#*=#EF#KL#QR#GH#MN#ST#IJ#OP#UV#$'#7;#&(\"3+,#1A#-B\"<\">#%)#.D#/C#0?#2@#45#69#8:",
  mk 3 0 0 1 4 19 "!!)9:#EF#GH#IJ#KL#MN#OP#QR#ST#UV#$'#&(#*<#+>#,=#7;\"16@\"8%4#.D\"\"2A#/C\"#35#-B#0?",
  mk 3 0 0 1 6 16 "!!,28#EF#GH#IJ#KL#MN#OP#QR#ST#UV#\"##%)\"13C\"4$:#+>\"-5@\"?'B\"07A#&(#*<\"=/;#.D#69",
  mk 3 0 0 1 8 13 "!!)NU#GH#IJ#KL\"O\"M#QR#EF#ST\"V'P\"6$3#+>#-B#2@#8:\"#.C\",%1#*<\"(/A#45#7;\"?09\"=&D",
  mk 3 0 0 1 10 10 "!!&KV#EF#IJ\"(GL#MN#OP\"H)R#ST\"Q\"U\"3@D#69\"#0A#*<\"?.5#+>\"%1B\"=-:\"$48\"2',#/C#7;",
  mk 3 0 0 1 12 7 "!!&3:#EF#GH#IJ#KL#MN#OP#QR\"S#U\"T\"V\"4'7\"C+9\"<06\"=/;\"(.?\">$D\"@,8\"*%2\"-)1\"5AB",
  mk 3 0 0 1 14 4 "\"!\"##EF#GH#IJ#KL\"M(Q\"P%R!T.BV\"$NS\"O'U\"<27\"D14\"9*0\":&8\"6>@\"/5?\"C,;\")-A\"+3=",
  mk 3 0 0 1 16 1 "!!&IN#EF\"G)O\"S%K\"'MT\"L(H\"J$P\"Q\"U\"R#V\"D*;\"?+8\"<06\"=-:\",3>\"B/7\"5.1\"24C\"9@A",
  mk 3 0 0 2 0 23 "!!*,4#EF#GH#IJ#KL#MN#OP#QR#ST#UV#\"##+>!<35=#$'#%)#&(#-B#.D#/C#0?#1A#2@#69#7;#8:",
  mk 3 0 0 2 2 20 "!!$EL#QR#GH#OP#IJ#UV#MN#ST!A>FK#\"#\"<*3#7;#&(#0?\"1'+#%)#,=#-B#.D#/C#2@#45#69#8:",
  mk 3 0 0 2 4 17 "!!':;#EF#KL#QR#GH#MN#ST#IJ#OP#UV#+>#.D#1A#45\"$/=#-B!3678\"*9?\",&0\"C(<#\"##%)#2@",
  mk 3 0 0 2 6 14 "!!)2D#EF#MN#UV#GH#OP#QR#IJ#KL#ST#7;#*<!C%/4\"&56#\"##1A\"?09#$'\"+3=\"8,-\".:B\">(@",
  mk 3 0 0 2 8 11 "!!*18#EF#OP#ST#GH#KL#UV#IJ#MN#QR#&(#/C!'\"4:\";#9\"0$-\"+7B\"?.5\"3=>\"A,6\"%2D\"<)@",
  mk 3 0 0 2 10 8 "!!-24#EF#GH#IJ#KL#MN#OP#QR!U$(S\"V#T\"A/3#7;\"=%B\"*\",\"1:<\"+'.\"D&?\"5)6\"9>C\"08@",
  mk 3 0 0 2 12 5 "!!)FM#UV#GH#KL#IJ#ST!$(OR\"Q'E\"N\"P\"=*4\".7<\";-/\"6%5\"3AC\"9,1\"?#@\"+&2\"8BD\"0:>",
  mk 3 0 0 2 14 2 "!!.23#EF#MN!4:PU\"G%Q\"I)K\"S&O\"L(H\"V$J\"R\"T\"#1@\"C'=\"7+-\">/9\"8BD\"5*,\";?A\"<06",
  mk 3 0 0 3 0 21 "!!$OV#IJ#EF#GH#KL#QR#MN#ST!<BPU#0?#69!3'*-#\"##%)#&(#+>#,=#.D#/C#1A#2@#45#7;#8:",
  mk 3 0 0 3 2 18 "!!(*A#EF#OP#ST#GH#KL#UV#IJ#MN#QR#8:#/C!;&>@!+\"3<#$'\"17?\"2#0#%)#,=#-B#.D#45#69",
  mk 3 0 0 3 4 15 "!!)46#EF#MN#UV#GH#OP#QR#IJ#KL#ST#/C#0?#+>#8:\"%\"$#*<!5,7D\"-9B#&(\"'2=!A#1;\".3@",
  mk 3 0 0 3 6 12 "!!)JK#ST#EF#OP#GH#QR#MN#UV!?CIL#+>#8:#45#69!$&/D#-B\"7%3\"'.A\"(0=\"*\",\"2;<\"#1@",
  mk 3 0 0 3 8 9 "!!%KT#IJ#EF#GH#MN#UV#OP#QR!*2LS#7;#.D!$)49\"\"1?\"<06\"=+3\"#/B\":&8\"',C\">(@\"A-5",
  mk 3 0 0 3 10 6 "!!$IP#UV#EF#MN#GH#ST#KL!*/JQ!>?OR\"\"+<\"7':\"@(B\")59\"D-8\"3.2\"#0A\",%1\";=C\"6&4",
  mk 3 0 0 3 12 3 "!!(PS#EF#GH#IJ!9:KN!V*=R\"T)L\"Q&M\"O'U\"\"+<\"5$;\"8,-\"6>@\".#/\"4?C\"701\"B%A\"23D",
  mk 3 0 0 3 14 0 "!!/04!SEIN!DALQ\"U(G\"M#O\")KT\"F\"H\"R&J\"V'P\"<18\"9>C\"B+;\"6%5\"-$*\"7=?\",:@\"3.2",
  mk 3 0 0 4 0 19 "!!9>@#EF#KL#QR#GH#MN#ST#IJ#OP#UV#&(#-B#45#7;!')+<!?%26#/C#1A!3$*0#\"##,=#.D#8:",
  mk 3 0 0 4 2 16 "!!(FO#ST#GH#MN#IJ#QR#KL#UV!*/EP#8:#1A!5\"&;\"C#D!7.3<#$'#,=#-B#2@#69\">+4#%)#0?",
  mk 3 0 0 4 4 13 "!!\"-D#EF#GH#IJ#KL#MN#OP#QR#ST#UV#/C#7;#69#8:!2+.?!3#<=\"),B\"1(*\"A$>\"'%&!504@",
  mk 3 0 0 4 6 10 "!!.05#EF#GH#IJ#KL#MN#OP#QR#ST#UV#&(!'3=D!1-/>!%*2;\"$48\"<)@\"+:?\"6#7\"C\"B\",9A",
  mk 3 0 0 4 8 7 "!!$,C#EF#KL#QR#GH#MN#ST#IJ!P:;V!U-<O!@'/8\">+4\"%37\"#2?\"B\"D\".(0\"&*A\"5)6\"19=",
  mk 3 0 0 4 10 4 "!!)0C#EF#MN#UV#GH!D<OR!L1=J!S8;Q\"K%I\"P&T\"A#?\"'5:\"*4>\"-(2\"B/7\",\"+\"@.3\"9$6",
  mk 3 0 0 4 12 1 "!!)2D#EF!C@HM!34SV!G7:I\"O'U\"Q$K\"J(R\"L%T\"P#N\"\"+<\"6*-\"B.8\"1;>\",9A\"?&=\"5/0",
  mk 3 0 0 5 0 17 "!!#FG#IJ#KL#ST#MN#OP#QR#UV!=>EH#45#*<!:\"$6!9'+,!(&38#%)#-B#.D#/C#0?#1A#2@#7;",
  mk 3 0 0 5 2 14 "!!5?C#EF#GH#IJ#KL#MN#OP#QR#ST#UV#%)#+>#69#8:!/&7D!0#(*#2@!B',4\"1$.\"=\"<!;-3A",
  mk 3 0 0 5 4 11 "!!'/=#EF#KL#QR#GH#MN#ST#IJ#OP#UV#2@#45!+.78!(9AD\"%#&!3$*0\",)-!C6:B\"<\">\"?1;",
  mk 3 0 0 5 6 8 "!!)PQ#GH#EF#IJ#KL#ST#MN#UV!*.OR#7;!2$4@!+-/A!(3=B\"C#D\"9,1\":&8\"\"%'\"5<>\"06?",
  mk 3 0 0 5 8 5 "!!#79#EF#GH#IJ#KL#MN!B>OT!R6;V!%\"PU!S1?Q\"*).\"C&A\"<+5\"23D\"8(:\"0$-\",4=\"'/@",
  mk 3 0 0 5 10 2 "!!4<>#EF#GH!%'IN!M$(K!P2=J!S.BQ\")OR\"L&V\"\"TU\"3-0\"5?D\"C/8\"@*7\"A,6\";+1\"9#:",
  mk 3 0 0 6 0 15 "!!&/A#EF#OP#ST#GH#KL#UV#IJ#MN#QR#8:#*<!(+-6!3,7B!;19@!4.5C#0?#\"##$'#%)!D2=>",
  mk 3 0 0 6 2 12 "!!)PQ#GH#EF#IJ#KL#ST#MN#UV!$(OR#+>#,=#*<#8:#7;!%9?@!.'5D!-&6C!304A\"2\"1\"#/B",
  mk 3 0 0 6 4 9 "!!'IV#OP#EF#ST#GH#MN#KL#QR!2,JU#45#/C!6789!$%0A!+&)*!#3<>\"\"1?\".;D\"@(B\"=-:",
  mk 3 0 0 6 6 6 "!!'ER#KL#GH#UV#IJ#OP#MN!Q*>S!F.?T\"7);\"3@D!(%48!2/0B\":<C\",\"+!-159\"&#$\"6=A",
  mk 3 0 0 6 8 3 "!!5@B#EF#GH#IJ!O6;K!M3:Q!T/DV!R$&P!N.CL\"S#U\"*9?\"-%,\"4'7\"0)+\"(2>\"=\"<\"18A",
  mk 3 0 0 6 10 0 "!!8>D!EFMU!S,AK!P*@R!0+IL!47GN\"O)Q\"J'V\"T$H\"/(1\"3&:\"#2?\"6%5\";=C\"\".B\"<-9",
  mk 3 0 0 7 0 13 "!!+/9#EF#KL#QR#GH#MN#ST#IJ#OP#UV#%)#0?#45#8:!C,>B!-.6;!2$7=!A#(D!<&13!\"'*@",
  mk 3 0 0 7 2 10 "!!),A#EF#MN#UV#GH#OP#QR#IJ#KL#ST#-B!>$14!D38?\"7\"6!%#/<!+'(0\"5&9!2*.@!=:;C",
  mk 3 0 0 7 4 7 "!!+08#EF#MN#UV#GH#KL#IJ#QR!*/OT!3:PS\";&6!4.7A!925>!)'-D\"=\"<\",%1!@$(?\"B#C",
  mk 3 0 0 7 6 4 "!!$FQ#KL#GH#UV#IJ!D?PS!:4MT!N.=R!O+@E!-#5A!(*,;\"<06\"/'2\"C)>\"%1B\"\"79\"&38",
  mk 3 0 0 7 8 1 "!!3?B#EF!IKOR\"H$N!V.CT!0+GP!(%LQ!M\")S!ADJU\"29>\"=16\"/#-\"5*,\"7<@\":&8\"'4;",
  mk 3 0 0 8 0 11 "!!#TU#QR#EF#KL#GH#IJ#MN#OP!./SV#-B#69#8:#7;!)\"*C!'3=D!,+1?!&5>@!$%0A!2(4<",
  mk 3 0 0 8 2 8 "!!\"-D#EF#GH#IJ#KL#MN#OP#QR!,+TU!;9SV#/C!(8=@!?)25!'&1B\"*:A!.%3<!>#06\"7$4",
  mk 3 0 0 8 4 5 "!!#+<#EF#GH#IJ#KL#MN!O/AS!V,>R!T*CP!U&'Q!6\"(:!)-0;!5.4B\"3$9\"17?\"%2D\"8=@",
  mk 3 0 0 8 6 2 "!!5<=#EF#GH!I\"&U!T,BL!98PQ!N2>J!V6:R!M/DK!O-@S\"'4;\"3AC\"7*.\"%+?\"0#1\"$()",
  mk 3 0 0 9 0 9 "!!,16#EF#KL#QR#GH#MN#ST#IJ#OP#UV!%8@C!$*-3!\"4=>!52:D!.&9A!+);B!/#'0!(7<?",
  mk 3 0 0 9 2 6 "!!)NU#EF#GH#IJ#KL#ST#OP!M5;Q!V-CR!#$*D!,%8A!.+36\"27@!0&'1\"9<B!>\"(?!4/:=",
  mk 3 0 0 9 4 3 "!!/25#EF#GH#IJ!#\"KP!=<LM!Q.BU!N,@T!S0DO!R*>V\"C13!'+-8!A$)?\"%9:\"(67\"4&;",
  mk 3 0 0 9 6 0 "!!\"2?!EFGI!<=KN!M0AO!L#%R!T$(V!96PU!*.JS!,-HQ\"/:C\"3@D\"4)8\"7&5\"'1>\"B+;",
  mk 3 0 0 10 0 7 "!!6<B#EF#KL#QR#GH#MN#ST#IJ!O#(U!V,CP!).19!&8=>!$024!5*;?!D37@!-%'/!+\":A",
  mk 3 0 0 10 2 4 "!!:<A#EF#OP#ST#GH!0*KR!73NU!+/IL!#$MV!>@JQ!&.28!;)?B!(\",C!'%56\"4-1\"9=D",
  mk 3 0 0 10 4 1 "!!#QV#ST!E+=G!36IP!N.?J\"\"LM!;4HU!,/KR!)$FO!>*AB!0&9C!D(28\"'5:\"1%-\"7<@",
  mk 3 0 0 11 0 5 "!!'/=#EF#KL#QR#GH#MN!U6:S!J\"(T!I.AO!P*?V!,#4>!%$79!);@D!+&5B!0-2C!318<",
  mk 3 0 0 11 2 2 "!!5<=#EF#GH!K+?I\"U%M!J,@P!Q6;S!L\"&R!.-NO!T79V\"'*B!2$(1!#:>A!4/3D!C)08",
  mk 3 0 0 12 0 3 "!!'HM#ST#EF#OP!#%IN!K+DQ!75LU!>CGR!V*?J!$/16!8.3=!0(:@!-)4B!,&9<!A\"2;",
  mk 3 0 0 12 2 0 "!!#RS!M+CU!21KP!F49T!N0=J!3;HO!(%LQ!G&)E!A>IV!7-8D!6$?B\",5<\"/\".!@'*:",
  mk 3 0 0 13 0 1 "!!'+A#EF!KGNQ!T6;R!OHIM!75LU!\"&JS!P-<V!,#%2!/):>!@.?B!1$(0!4*8D!C39="
]


def w_3_0_1 : List Witness := [
  mk 3 0 1 15 0 0 "!!\"GJ!F#$P!'%NQ!=(-3!9).0!*+2?!K,AI!T/BR!M1@O!E46U!V5;L!Y78[!&:<C!D>WZ!XHS\\"
]


def w_3_1_0 : List Witness := [
  mk 3 1 0 18 0 0 "!'$W\\!dXYf!&#Z[!c-<g!0*eh!!4AB!aFQ]!`,@b!VJ^_!M\"%I!+(8=!)./5!R1?T!CDKN!:23>!G9;U!LEHP!O67S"
]


def profiles (m : Nat) : List Profile :=
  (List.range (m/4+1)).flatMap fun e =>
    (List.range ((m-4*e)/3+1)).filterMap fun a =>
      if e>=1 && a%2==0 && e+a>=2 then some (e,a,(m-4*e-3*a)/2) else none

def expectedR0 (g b : Nat) : List Profile :=
  (profiles (12+18*g+6*b)).filter fun (e,a,p) =>
      !(g>=1 && (p>=9 || (a>=6 && e+a>=8))) &&
      !(3*g+b>=4 && e>=7 && e+a>=8)

theorem good_3_2_0 : checkCover (let r := region 0 1 0; {r with atoms := r.atoms.drop 12}) (3,2,0) (parse "!!#(+!1'*-\",%0\"$)2!&\"./") = true := by decide
#print axioms good_3_2_0
theorem good_4_0_1 : checkCover (let r := region 0 1 0; {r with atoms := r.atoms.drop 12}) (4,0,1) (parse "#!\"!+#&'!/$%-!*(.1!2),0") = true := by decide
#print axioms good_4_0_1
theorem generic_e6 : checkCover (let r := region 0 0 4; {r with atoms := r.atoms.drop 12}) (6,0,0) (parse "!')!$!,(*+!-/#&!2.01!35%\"!8467") = true := by decide
#print axioms generic_e6
theorem covers_0_0_0_0 : ((w_0_0_0.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_0_0_0_0
theorem domain_0_0_0 : (w_0_0_0.map Witness.profile) = expectedR0 0 0 := by decide
#print axioms domain_0_0_0
theorem covers_0_0_1_0 : ((w_0_0_1.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_0_0_1_0
theorem covers_0_0_1_4 : ((w_0_0_1.drop 4).take 4).all checkWitness = true := by decide
#print axioms covers_0_0_1_4
theorem domain_0_0_1 : (w_0_0_1.map Witness.profile) = expectedR0 0 1 := by decide
#print axioms domain_0_0_1
theorem covers_0_0_2_0 : ((w_0_0_2.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_0_0_2_0
theorem covers_0_0_2_4 : ((w_0_0_2.drop 4).take 4).all checkWitness = true := by decide
#print axioms covers_0_0_2_4
theorem covers_0_0_2_8 : ((w_0_0_2.drop 8).take 4).all checkWitness = true := by decide
#print axioms covers_0_0_2_8
theorem covers_0_0_2_12 : ((w_0_0_2.drop 12).take 4).all checkWitness = true := by decide
#print axioms covers_0_0_2_12
theorem domain_0_0_2 : (w_0_0_2.map Witness.profile) = expectedR0 0 2 := by decide
#print axioms domain_0_0_2
theorem covers_0_1_0_0 : ((w_0_1_0.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_0_0
theorem covers_0_1_0_4 : ((w_0_1_0.drop 4).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_0_4
theorem covers_0_1_0_8 : ((w_0_1_0.drop 8).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_0_8
theorem covers_0_1_0_12 : ((w_0_1_0.drop 12).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_0_12
theorem domain_0_1_0 : (w_0_1_0.map Witness.profile) = expectedR0 1 0 := by decide
#print axioms domain_0_1_0
theorem covers_0_1_1_0 : ((w_0_1_1.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_1_0
theorem covers_0_1_1_4 : ((w_0_1_1.drop 4).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_1_4
theorem covers_0_1_1_8 : ((w_0_1_1.drop 8).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_1_8
theorem domain_0_1_1 : (w_0_1_1.map Witness.profile) = expectedR0 1 1 := by decide
#print axioms domain_0_1_1
theorem covers_0_1_2_0 : ((w_0_1_2.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_2_0
theorem covers_0_1_2_4 : ((w_0_1_2.drop 4).take 4).all checkWitness = true := by decide
#print axioms covers_0_1_2_4
theorem domain_0_1_2 : (w_0_1_2.map Witness.profile) = expectedR0 1 2 := by decide
#print axioms domain_0_1_2
theorem covers_0_2_0_0 : ((w_0_2_0.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_0_2_0_0
theorem domain_0_2_0 : (w_0_2_0.map Witness.profile) = expectedR0 2 0 := by decide
#print axioms domain_0_2_0
theorem covers_2_0_0_0 : ((w_2_0_0.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_0
theorem covers_2_0_0_4 : ((w_2_0_0.drop 4).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_4
theorem covers_2_0_0_8 : ((w_2_0_0.drop 8).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_8
theorem covers_2_0_0_12 : ((w_2_0_0.drop 12).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_12
theorem covers_2_0_0_16 : ((w_2_0_0.drop 16).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_16
theorem covers_2_0_0_20 : ((w_2_0_0.drop 20).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_20
theorem covers_2_0_0_24 : ((w_2_0_0.drop 24).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_24
theorem covers_2_0_0_28 : ((w_2_0_0.drop 28).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_28
theorem covers_2_0_0_32 : ((w_2_0_0.drop 32).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_32
theorem covers_2_0_0_36 : ((w_2_0_0.drop 36).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_36
theorem covers_2_0_0_40 : ((w_2_0_0.drop 40).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_40
theorem covers_2_0_0_44 : ((w_2_0_0.drop 44).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_44
theorem covers_2_0_0_48 : ((w_2_0_0.drop 48).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_48
theorem covers_2_0_0_52 : ((w_2_0_0.drop 52).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_52
theorem covers_2_0_0_56 : ((w_2_0_0.drop 56).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_56
theorem covers_2_0_0_60 : ((w_2_0_0.drop 60).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_0_60
theorem domain_2_0_0 : (w_2_0_0.map Witness.profile) = profiles 54 := by decide
#print axioms domain_2_0_0
theorem covers_2_0_1_0 : ((w_2_0_1.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_2_0_1_0
theorem domain_2_0_1 : (w_2_0_1.map Witness.profile) = [(15,0,0)] := by decide
#print axioms domain_2_0_1
theorem covers_2_1_0_0 : ((w_2_1_0.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_2_1_0_0
theorem domain_2_1_0 : (w_2_1_0.map Witness.profile) = [(18,0,0)] := by decide
#print axioms domain_2_1_0
theorem covers_3_0_0_0 : ((w_3_0_0.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_0
theorem covers_3_0_0_4 : ((w_3_0_0.drop 4).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_4
theorem covers_3_0_0_8 : ((w_3_0_0.drop 8).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_8
theorem covers_3_0_0_12 : ((w_3_0_0.drop 12).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_12
theorem covers_3_0_0_16 : ((w_3_0_0.drop 16).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_16
theorem covers_3_0_0_20 : ((w_3_0_0.drop 20).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_20
theorem covers_3_0_0_24 : ((w_3_0_0.drop 24).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_24
theorem covers_3_0_0_28 : ((w_3_0_0.drop 28).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_28
theorem covers_3_0_0_32 : ((w_3_0_0.drop 32).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_32
theorem covers_3_0_0_36 : ((w_3_0_0.drop 36).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_36
theorem covers_3_0_0_40 : ((w_3_0_0.drop 40).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_40
theorem covers_3_0_0_44 : ((w_3_0_0.drop 44).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_44
theorem covers_3_0_0_48 : ((w_3_0_0.drop 48).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_48
theorem covers_3_0_0_52 : ((w_3_0_0.drop 52).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_52
theorem covers_3_0_0_56 : ((w_3_0_0.drop 56).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_56
theorem covers_3_0_0_60 : ((w_3_0_0.drop 60).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_0_60
theorem domain_3_0_0 : (w_3_0_0.map Witness.profile) = profiles 54 := by decide
#print axioms domain_3_0_0
theorem covers_3_0_1_0 : ((w_3_0_1.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_3_0_1_0
theorem domain_3_0_1 : (w_3_0_1.map Witness.profile) = [(15,0,0)] := by decide
#print axioms domain_3_0_1
theorem covers_3_1_0_0 : ((w_3_1_0.drop 0).take 4).all checkWitness = true := by decide
#print axioms covers_3_1_0_0
theorem domain_3_1_0 : (w_3_1_0.map Witness.profile) = [(18,0,0)] := by decide
#print axioms domain_3_1_0
end MixedUnique26
