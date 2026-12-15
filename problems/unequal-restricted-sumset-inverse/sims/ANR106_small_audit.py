"""Independent b=3,4 and small-gap elimination checks."""
import ANR106 as c
from ANR106_audit import expr, modulus, unit_test, supports, primes, pivots, low, W,U,Z
from sympy import QQ, cancel, resultant, symbols, rem
from sympy.polys.fields import field

def same(x,y): assert cancel(expr(x)-expr(y))==0,(x,y)

def check_small():
    K,a,u,z=field('w,u,z',QQ);c.K,c.w,c.u,c.z=K,a,u,z
    for b in (3,4):
        E=a*a-(2*b+2)*a+b*b+4*b-1;F=6*b+(a-b)**2+3*(a-b)-16
        eq,fq=expr(E),expr(F);w=a-b;pmin=11 if b==3 else 13
        allowed=[a+i for i in range(-b-2,b+1)]+[E,F] if b==4 else [a+i for i in range(-5,4)]+[E]
        for v in (0,1):
            s=c.System(a,K(b),v/(b*w),b);low(s,A2=u)
            unk=[0,2] if b==3 else [0,1,2];rows=s.rows(4);s.step(4,unk,rows[:len(unk)]);pivots(s,allowed,[W],pmin)
            if b==3:
                P=54*w*w*u-a*(a*a-1)*v*v;Q=54*(a-1)*w*w*u-a*(5*a**3-29*a*a+47*a+81)*v*v
            else:
                P=96*w*w*u-a*(a*a-1)*v*v;Q=96*w**3*F*u-a*(5*a**5-69*a**4+351*a**3-599*a*a-356*a+668)*v*v
            unit_test(s.row(4,rows[-1])/(P*Q),allowed,[W],pmin)
            if v:
                q=-(Q.subs(u,0))/(Q.subs(u,1)-Q.subs(u,0));s=c.System(a,K(b),v/(b*w),b);low(s,A2=q)
                s.step(4,unk,rows[:len(unk)]);assert not s.row(4,rows[-1]);rs=s.rows(5);s.step(5,[0,2],rs[:2]);pivots(s,allowed,[W],pmin)
                if b==3:unit_test(s.row(5,rs[2]),allowed,[W],pmin)
                else:
                    L=a**3-18*a*a+57*a-8;M=a**4-17*a**3+74*a*a-56*a-106
                    unit_test(s.row(5,rs[2])/L,allowed,[W],pmin);unit_test(s.row(5,rs[3])/M,allowed,[W],pmin)
                    assert supports(expr(L),expr(M),W)=={2,3,7,31}
                    assert [x for x in range(7,27) if int(expr(L).subs(W,x))%31==int(expr(M).subs(W,x))%31==0]==[26]
                    assert int(fq.subs(W,26))%31==0
            s=c.System(a,K(b),v/(b*w),b);low(s,B2=s.B2+u);assert modulus(s.A[2]-s.A2,eq)==0
            s.step(4,unk,rows[:len(unk)]);rs=s.rows(5);s.step(5,[0,2],rs[:2]);r4=modulus(s.row(4,rows[-1]),eq);r5=[modulus(s.row(5,i),eq) for i in rs[2:]]
            if b==3:
                P=1605*W-10575;Q=-192*W-1120;R=5805*W-417450;S=-44288*W+128320
                same(r4,-U*(P*U+Q*v*v)/675);same(r5[0],-v*U*(R*U+S*v*v)/14175)
                assert supports(eq,P,W)|supports(eq,P*S-Q*R,W)=={2,3,5,13,29,53}
                assert [(p,x) for p in (13,29,53) for x in range(6,p-3) if int(eq.subs(W,x))%p==0]==[(13,7),(29,9),(53,11)]
            else:
                P=19747*W-141267;Q=-3765*W-4185;R=1963577*W-7862344;S=-227175*W+999750;T=1464218*W+1544823;V=342402*W-1080474
                same(r4,-11*U*(P*U+Q*v*v)/106330);same(r5[0],11*v*U*(R*U+S*v*v)/4465860);same(r5[1],11*v*U*(T*U+V*v*v)/2084068)
                assert supports(eq,P,W)|(supports(eq,P*S-Q*R,W)&supports(eq,P*V-Q*T,W))=={2,3,5,7,29,31}
                assert [(p,x) for p in (29,31) for x in range(7,p-4) if int(eq.subs(W,x))%p==0]==[(29,14),(31,10)]
                s=c.System(a,K(b),v/(b*w),b);low(s,A2=s.A2+u,A3=z);same(modulus(s.row(3,2),fq),v*U*(101*W-84)/124)
                if v:
                    s=c.System(a,K(b),v/(b*w),b);low(s,A2=s.A2,A3=z);s.step(4,unk,rows[:len(unk)]);same(modulus(s.row(4,rows[-1]),fq),-3*Z*(W-9)/7)
                else:
                    s.step(4,unk,rows[:len(unk)]);same(modulus(s.row(4,rows[-1]),fq),2*U**2*(16049*W-48684)/20181)
                    s=c.System(a,K(b),0,b);low(s,A2=K.zero,A3=z);s.step(4,unk,rows[:len(unk)]);assert not any(modulus(s.row(4,i),fq) for i in rows)
                    rs=s.rows(5);s.step(5,[0,2],rs[:2]);assert not any(modulus(s.row(5,i),fq) for i in rs)
                    rs=s.rows(6);s.step(6,[0,2],rs[:2]);same(modulus(s.row(6,rs[2]),fq),3*Z**2*(23*W-57)/26)
                assert (supports(fq,101*W-84,W)|supports(fq,W-9,W)|supports(fq,16049*W-48684,W)|supports(fq,23*W-57,W)|supports(eq,fq,W))-{2,3,5,7}=={13,31}
                assert [(p,x) for p in (13,31) for x in range(7,p-4) if int(fq.subs(W,x))%p==0]==[(13,7),(31,10),(31,26)]
        print('PASS b=',b,'all rational branches and finite exceptional characteristic set',flush=True)
    for a,b in [(4,3),(5,3)]:
        s=c.System(K(a),K(b),z/(b*(a-b)),b);low(s,A2=u);s.step(4,[0,2],[1,2])
        if a==4:
            assert s.A[3]==0 and s.B[2]==u-z*z and s.B[3]==-z*(u-z*z)
            assert s.A[4]==z*z*(z*z-u) and not s.row(4,3)
        else:assert s.row(4,3)==-7*(-9*u+5*z*z)*(-4*u+5*z*z)/125
    print('PASS small gaps a=4,5 b=3',flush=True)
if __name__=='__main__':check_small()
