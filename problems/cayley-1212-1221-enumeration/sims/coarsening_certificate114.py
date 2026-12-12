#!/usr/bin/env python3
"""Exact rational certificate for a six-to-five type coarsening template.
All inequalities use rational interval arithmetic, with explicit logarithm
series remainders from path6_certificate114.py. No floating-point optimizer
or comparison is used by the certificate.
"""
from fractions import Fraction as Q
from path6_certificate114 import iv,plus,neg,sub,prod,div,total,log_iv as raw_log_iv

def log_iv(x):
    a,b=raw_log_iv(x);m=10**36
    return Q(a.numerator*m//a.denominator,m), Q(-((-b.numerator*m)//b.denominator),m)
D=10**6
EPS = 286227
P = (437, 26102, 122231, 289405, 405660, 147930, 8192, 43)
ALLOC = (13, 179539, 820448)
COARSE = (
    (1005, 306159, 670967, 21815, 54),
    (2528, 311107, 653885, 32400, 80),
    (3710, 312796, 645596, 37794, 104),
    (5228, 313663, 639447, 41532, 130),
    (5989, 314405, 634777, 44677, 152),
    (6626, 315120, 630892, 47190, 172),
    (7488, 315425, 627336, 49554, 197),
    (8413, 315531, 624027, 51805, 224),
    (9272, 315705, 621146, 53628, 249),
    (9958, 315855, 618619, 55292, 276),
    (10495, 316130, 616361, 56712, 302),
    (10959, 316318, 614237, 58156, 330),
)
FINE = (
    (4825, 52473, 322434, 558703, 61178, 387),
    (4346, 73897, 368507, 489820, 62965, 465),
    (4269, 81636, 390731, 457725, 65089, 550),
    (4276, 87258, 403181, 437660, 66990, 635),
    (4332, 91893, 410550, 423738, 68768, 719),
    (4414, 95832, 415038, 413436, 70477, 803),
    (4515, 99316, 417778, 405424, 72079, 888),
    (4629, 102419, 419400, 399001, 73575, 976),
    (4765, 105198, 420217, 393684, 75071, 1065),
    (4915, 107756, 420535, 389194, 76442, 1158),
    (5062, 110025, 420519, 385332, 77811, 1251),
    (5234, 112211, 420065, 382043, 79098, 1349),
)
TRANSFER = (
    (60441, 95991),
    (55642, 53971),
    (53480, 40525),
    (51648, 33880),
    (50006, 29878),
    (48516, 27131),
    (47161, 25141),
    (45931, 23592),
    (44791, 22350),
    (43749, 21328),
    (42797, 20461),
    (41880, 19710),
)


def xlog(x): return iv(0) if x==0 else prod(iv(x),log_iv(iv(x)))

def phi(a,b): return sub(sub(xlog(a+b),xlog(a)),xlog(b))

def logmean(a,b):
    assert a>=0 and b>=0
    if b==0:return log_iv(iv(a))
    return div(sub(sub(xlog(a+b),xlog(a)),iv(b)),iv(b))


def epoch(rows,length,d0,transfer=None):
    q=len(rows[0]);K=len(rows);d=list(d0);ans=iv(0)
    assert len(d)==q+2 and all(sum(row)==D and min(row)>0 for row in rows)
    for k,row in enumerate(rows):
        a=[Q(v,D)*length/K for v in row]
        inc=[sum(a[max(0,i-2):min(i+1,q)]) for i in range(q+2)]
        # Merge roots 2 and 3 (zero-based private indices); transfer to
        # private 2 during fine type 3, and to private 3 during fine type 2.
        if transfer is not None:
            x,y=transfer[k];inc[2]+=x;inc[3]+=y
            ans=plus(ans,plus(phi(a[2],x),phi(a[1],y)))
        for h,v in enumerate(a):
            ans=plus(ans,sub(prod(iv(v),logmean(d[h+1],inc[h+1])),xlog(v)))
        ans=plus(ans,xlog(sum(a)))
        d=[x+y for x,y in zip(d,inc)]
    return ans,d


def certificate():
    eps=Q(EPS,D);p=[Q(v,D) for v in P]
    assert 0<eps<1 and sum(p)==1 and min(p)>0
    assert sum(ALLOC)==D and min(ALLOC)>0 and sum(sum(row) for row in TRANSFER)==D
    A,uc=epoch(COARSE,eps,[Q(0)]*7)
    a,b,c=[uc[2]*Q(v,D) for v in ALLOC]
    d0=uc[:2]+[a,b]+uc[3:]
    tr=[[c*Q(v,D) for v in row] for row in TRANSFER]
    assert sum(sum(row) for row in tr)==c
    B,u=epoch(FINE,1-eps,d0,tr)
    assert sum(u)==3 and min(u)>0
    H=neg(total(xlog(v) for v in p))
    kl=total(prod(iv(v),log_iv(iv(v/(3*w)))) for v,w in zip(u,p))
    logC=sub(plus(plus(iv(1),A),B),kl)
    logG=sub(logC,prod(iv(2),log_iv(H)))
    assert logG[0]>log_iv(iv(Q(14169,10000)))[1]
    assert logG[1]<log_iv(iv(Q(14170,10000)))[0]
    print('Exact certificate: 1.4169 < Gamma^2 < 1.4170')
    print('Width(log Gamma^2):',float(logG[1]-logG[0]))
    print('H(p):',float(H[0]),'log C:',float(logC[0]))

if __name__=='__main__':certificate()
