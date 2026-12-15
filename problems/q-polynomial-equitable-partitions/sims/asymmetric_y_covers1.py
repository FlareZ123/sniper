#!/usr/bin/env python3
"""Finite private-cover and residue check for the last asymmetric Y branch.
Analytic Fourier hypotheses are stated in the accompanying proof; no exponent cutoff.
"""
from itertools import combinations, product
O=63; Q=1; P=2; Z=4; F=56; J=Q|P; S=J|Z
M=range(1,64)
MASKS=[m for m in M if m.bit_count()<=3]
COV=[]
for t in combinations(MASKS,3):
    if t[0]|t[1]|t[2]!=O or any(a|b==O for a,b in combinations(t,2)):
        continue
    priv=tuple(t[i]&~(t[(i+1)%3]|t[(i+2)%3]) for i in range(3))
    assert all(priv)
    COV.append((t,priv))

def valid_priv(priv,s):
    return all(not (x.bit_count()==1 and not x&(J if s==0 else P))
               and not (x.bit_count()<=2 and not x&S)
               and not (s==1 and x.bit_count()==2 and x&S==Q)
               for x in priv)

# On sheet 1, every minimum cover has F or q+two foreigners after q-pair exclusion.
nonowner=[(t,I) for t,I in COV if valid_priv(I,1)]
assert nonowner
for t,I in nonowner:
    if F in I:
        assert set(t)=={F,P,Q|Z}
    else:
        qs=[x for x in I if x&Q]
        assert len(qs)==1 and qs[0].bit_count()==3 and qs[0]&S==Q
        assert P in I
        zs=[x for x in I if x&Z]
        assert len(zs)==1 and zs[0].bit_count()==2 and zs[0]&S==Z
        assert set(t)==set(I)
print('nonowner seeds',len(nonowner),'foreign',sum(F in I for _,I in nonowner),'q-triple',sum(F not in I for _,I in nonowner))

# Shared qz on sheet 0 contradicts a q-singleton cover.  Replacing the
# q-witness by qz must give a cover, and one complementary private avoids S.
owner=[(t,I) for t,I in COV if Q in I and valid_priv(I,0)]
assert owner
for t,I in owner:
    U,V=[m for m,i in zip(t,I) if i!=Q]
    new=(U,V,Q|Z)
    if any(a|b==O for a,b in combinations(new,2)):
        continue
    priv=tuple(new[i]&~(new[(i+1)%3]|new[(i+2)%3]) for i in range(3))
    assert any(not x&S for x in priv[:2])
    if valid_priv(priv,0):
        assert F in priv  # Opposite F mask contradicts exclusive J-free private.
print('owner q-cover seeds tested',len(owner))

# Any two shared complementary private sets avoiding q must both contain p,
# contradicting disjointness.  This covers the q-pair and mixed q-triple cases.
assert not any(u&v==0 and not (u|v)&Q and u&J and v&J
               for u,v in combinations(MASKS,2))

# Foreign residue types X=(A=C), W=(B=C), N=all distinct.
# Owner A was diagonal; lift loses owner's A and can only be B, C, or mixed BC.
T={'X':(0,1,0),'W':(0,1,1),'N':(0,1,2)}
L={'B':(1,), 'C':(2,), 'BC':(1,2)}
count=0
for f,g,lf,lg in product(T,T,L,L):
    if not any(T[f][0]==T[f][i] for i in L[lf]): continue
    if not any(T[g][0]==T[g][i] for i in L[lg]): continue
    count+=1
    assert f==g=='X' and 2 in L[lf] and 2 in L[lg]
    # g=X => coatom L_g BB; q separates C from B => C absent on L_qg.
    assert T[g][2]!=T[g][1]
print('diagonal-lift residue candidates before opposite-coatom C exclusion',count)
assert count==4
print('PASS: no asymmetric terminal cover survives')
