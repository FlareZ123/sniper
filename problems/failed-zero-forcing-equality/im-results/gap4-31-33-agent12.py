#!/usr/bin/env python3
"""Independent standard-library replay of three graph6 complement certificates."""
from itertools import combinations
from math import comb
CERTS = [[31,"^G_G@aIGk?A[oAPA_?O?`XPCWWOGBGKHACW@DO?g_A_?OB@s_?FaOgQC@CKaO?w?CJO?HG_?OxE`C_?",19405],[32,"_r`HOm?OH@ABAG@C_POAJ_?D??h?AO_CKGCG@A@GC_D?K?J?WA??c@?_`?OOOGABC?_G__@?PI?@?PS??_Gk",12640],[33,"`??CW?TGAOC?O@@WQQaK@M_?hW?_oQoARb?G?OEaAP_ODc?OGCD_?@T_KoSc?eA?APWQ?oEC@EgSC?GGac__IQC?o",26448]]

def verify(n, s, count4):
    assert ord(s[0])-63 == n
    assert len(s)-1 == (comb(n, 2)+5)//6
    h = [0]*n
    k = 0
    for j in range(1,n):
        for i in range(j):
            if ((ord(s[1+k//6])-63)>>(5-k%6))&1:
                h[i] |= 1<<j
                h[j] |= 1<<i
            k += 1
    V = (1<<n)-1
    g = [V ^ (1<<i) ^ h[i] for i in range(n)]
    seen = 1
    while True:
        t = seen
        for i in range(n):
            if (seen>>i)&1:
                t |= g[i]
        if t==seen: break
        seen=t
    assert seen==V
    def peel(w):
        while w:
            hit = 0
            for i in range(n):
                if (w>>i)&1: continue
                m=g[i]&w
                if m and m&(m-1)==0: hit|=m
            if not hit: return False
            w &= ~hit
        return True
    counts=[sum(peel(sum(1<<i for i in s)) for s in combinations(range(n),k)) for k in range(1,6)]
    assert counts==[n,comb(n,2),comb(n,3),count4,0]
    assert 0<count4<comb(n,4)
    print(n, counts, "F=Z="+str(n-4))

if __name__=="__main__":
    for cert in CERTS: verify(*cert)
