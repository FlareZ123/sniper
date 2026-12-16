#!/usr/bin/env python3
"""Exact lower certificates for K7, K8, K10 via one partial merge."""
from fractions import Fraction as Q
from coarsening_certificate114 import iv,plus,sub,prod,log_iv,xlog,phi,logmean
D=10**6
PROFILES=[
(4,1,446615,[15931,52438,931631],[[325243,604061,70696],[345390,550085,104525],[354670,524870,120460],[361481,506591,131928]],[[184117,296521,374358,145004],[232521,325936,295152,146391],[248185,329033,271700,151082],[258363,327571,258722,155344]],[[227394,164788],[140163,103651],[111021,84483],[94165,74335]],33987),
(5,2,477641,[31429,35038,933533],[[110167,528532,341390,19911],[160444,453270,343623,42663],[182505,421476,339898,56121],[197745,399818,336188,66249]],[[160221,245064,261512,256723,76480],[136073,281117,296170,207749,78891],[132777,287960,302155,194164,82944],[132905,290008,303609,186892,86586]],[[206977,195604],[123828,117643],[98161,93555],[83991,80241]],37793),
(7,3,473338,[32768,33198,934034],[[8733,197668,513984,259457,19639,519],[22790,235270,420335,276974,42347,2284],[32768,244528,386194,277651,54351,4508],[40710,248810,364571,276807,62266,6836]],[[48536,193808,231363,233902,213195,69545,9651],[51309,159271,265587,268424,174016,69693,11700],[54757,150217,271952,274771,163293,71176,13834],[57843,145674,273885,276667,157789,72312,15830]],[[201255,199175],[121709,120420],[96730,95730],[82913,82068]],39278),
]

def epoch(rows,e,d,j=None,transfer=None):
    q=len(rows[0]);K=len(rows);d=list(d);ans=iv(0)
    assert len(d)==q+2 and all(sum(row)==D and min(row)>0 for row in rows)
    for k,row in enumerate(rows):
        x=[e*Q(v,D*K) for v in row]
        inc=[sum(x[max(0,i-2):min(i+1,q)]) for i in range(q+2)]
        if transfer is not None:
            v,w=transfer[k];inc[j]+=v;inc[j+1]+=w
            ans=plus(ans,plus(phi(x[j],v),phi(x[j-1],w)))
        for h,z in enumerate(x):ans=plus(ans,sub(prod(iv(z),logmean(d[h+1],inc[h+1])),xlog(z)))
        ans=plus(ans,xlog(sum(x)));d=[p+v for p,v in zip(d,inc)]
    return ans,d

for q,j,eps,alloc,coarse,fine,transfer,lower in PROFILES:
    assert 0<eps<D and sum(alloc)==D and sum(map(sum,transfer))==D
    e=Q(eps,D);A,uc=epoch(coarse,e,[Q(0)]*(q+1))
    a,b,c=[uc[j]*Q(v,D) for v in alloc]
    d=uc[:j]+[a,b]+uc[j+1:]
    tr=[[c*Q(v,D) for v in row] for row in transfer]
    B,u=epoch(fine,1-e,d,j,tr);assert sum(u)==3
    L=plus(iv(1),plus(A,B));assert L[0]>log_iv(iv(Q(lower,10000)))[1]
    assert L[1]<log_iv(iv(Q(lower+1,10000)))[0]
    print(f'K_{q+3}(t)/t^2 > {Q(lower,10000)}; selected growth below {Q(lower+1,10000)}')
