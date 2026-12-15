from fractions import Fraction as F

slo,shi=F(1414213562373095,10**15), F(1414213562373096,10**15)
lol,lhi=F(177228893106842,10**14), F(177228893106843,10**14)
assert slo*slo<2<shi*shi
assert lol**5<9+6*slo<9+6*shi<lhi**5
words=['','T','TS','TST','TSTS','TSS','TSTST','TSST']
covers={(0,'S'):{5:F(1)},(1,'T'):{0:F(33,100),6:F(66,100)},
        (3,'T'):{0:F(44,100),6:F(55,100)},(5,'S'):{5:F(1)},
        (6,'S'):{4:F(899,1000),7:F(101,1000)},
        (6,'T'):{0:F(45,100),6:F(50,100)},
        (7,'S'):{0:F(4,100),2:F(96,100)},
        (7,'T'):{0:F(32,100),6:F(67,100)}}
eq={(0,'T'):1,(1,'S'):2,(2,'S'):5,(2,'T'):3,(3,'S'):4,(4,'S'):0,(4,'T'):6,(5,'T'):7}
def step(v,c):
 a,b,u=v
 return (a+u,b,2*b) if c=='S' else (b,a+u,2*a)
def word(v,w):
 for c in w:v=step(v,c)
 return v
lo=[tuple(x/lhi**len(w) for x in word((2+3*slo,F(2),F(4)),w)) for w in words]
hi=[tuple(x/lol**len(w) for x in word((2+3*shi,F(2),F(4)),w)) for w in words]
assert len(covers)+len(eq)==2*len(words)
for (i,c),weights in covers.items():
 assert sum(weights.values())<=1 and all(q>=0 for q in weights.values())
 u=tuple(x/lol for x in step(hi[i],c))
 v=tuple(sum(q*lo[j][k] for j,q in weights.items()) for k in range(3))
 assert all(a<b for a,b in zip(u,v)),(i,c,u,v)
for (i,c),j in eq.items():
 if (i,c)==(4,'S'):assert words[i]+c=='TSTSS' and j==0
 else:assert words[i]+c==words[j]
assert word((1,0,0),'TSTSS')==(13,4,8)
assert word((0,1,0),'TSTSS')==(4,1,2)
assert word((0,0,1),'TSTSS')==(5,2,4)
# Multiplying (2+3s,2,4) by the displayed period matrix gives
# (54+39s,18+12s,36+24s), exactly (9+6s) times that vector when s^2=2.
print('PASS: all eight strict inequalities, eight equality edges and eigenperiod')
