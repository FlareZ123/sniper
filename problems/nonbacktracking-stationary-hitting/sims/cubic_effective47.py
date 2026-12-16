"""Exact scalar and strengthened finite margins for an explicit cubic threshold."""
from fractions import Fraction as F
from cubic_replacement47 import A,U,charge,tree_losses,four_branch,delta

B=30000;N=500_000_000

def check():
    margins=[]
    def accept(s,k,upper,loss):
        x=A(s,k)-upper-loss-charge(s,k)
        assert x>=F(s,1050) and x>=F(1,100),(s,k,x)
        margins.append((x/s,x,s,k))
    for s,k,j in [(7,1,F(300611,124124)),(9,1,F(2853437,871332)),(6,2,F(4817,2190))]:accept(s,k,j,F(0))
    for s,k in [(11,1),(13,1),(15,1),(8,2),(10,2),(12,2)]:accept(s,k,U(s,k),F(0))
    count=0
    for k in range(3,34):
        L0,L1=tree_losses(k);v=F(k-1,3*k)
        net0=max(F(0),L0-v);net1=max(F(0),L1-v)
        accept(k,k,F(2*(k*k-1),3*(k+2)),net0)
        accept(k+2,k,U(k+2,k),net0)
        if k<=11:
            j,c,_=four_branch(k);count+=c
            accept(k+4,k,j,L1)
        else:accept(k+4,k,U(k+4,k),L1)
        for s in (k+6,k+8,k+10):accept(s,k,U(s,k),net1)
    tail=F(34,3)-F(1478,1512)-F(41,4)-2*delta
    assert 34**8<2**41 and tail>=F(34,1050) and tail>=F(1,100)
    assert F(1,3)-F(1,1050)>F(4,34) # ln(2)>1/2
    assert F(101,1512)>F(1,1050)
    assert delta>F(4,1050) and 3*delta>F(1,100)
    assert 96*(B+2)<2**22 and F(B,500)>52
    assert N<2**29 and 4*B*B<=8*N and N-B-8>=F(3,4)*N
    budget=F(8,3)*B+2*((1+F(13,3))*(5*29+23)+F(7,3)*(B+13))+5*(1+F(2,3))+F(40,3)
    assert budget==F(665623,3) and 2100*budget<N
    print('kernel vectors',count,'finite margins',len(margins),'min ratio',min(margins),flush=True)
    print('tail margin',tail,'B',B,'N',N,'scaled error budget',budget,'PASS',flush=True)

if __name__=='__main__':check()
