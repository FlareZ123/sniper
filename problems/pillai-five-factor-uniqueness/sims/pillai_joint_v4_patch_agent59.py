from pathlib import Path
s=Path('joint3.cpp').read_text()
# Small moduli in next-prime CRT permit ordinary 64-bit Euclid.
needle='V smod(U a,V q){return a<=UINT64_MAX?V(a)%q:V(a%q);}'
new=needle+'''
V inv64(V a,V b){
 assert(b>1&&b<=(V(1)<<33)); a%=b; V m=b,n=a; int64_t s=0,t=1;
 while(n){V q=m/n,r=m%n;int64_t w=s-int64_t(q)*t;s=t;t=w;m=n;n=r;}
 assert(m==1);return s<0?V(s+int64_t(b)):V(s);
}
'''
assert needle in s;s=s.replace(needle,new,1)
# A supplied Q base already determines the entire terminal product lattice.
s=s.replace('void terminal(U A,U B,U c,V low,V high,U qlo,U qhi){','void terminal(U A,U B,U c,V low,V high,U qlo,U qhi,U qbase=0){',1)
needle=' // Product congruence and the independently parameterized half-sum congruence.'
new=''' if(qbase){
  U qm=pmod(A,B),q0=first(qbase%qm,qm,ql);
  if(q0>qh)return;
  U qcount=(qh-q0)/qm+1,xcount=ib-ia;
  if(xcount<=qcount){for(size_t i=ia;i<ib;i++){U x=P[i];st.xtries++;U z=D*x-2*B,n=2*B*x-B-1;if(n%z)continue;U y=n/z;if(y<=x||x*y>qh||x*y<ql)continue;found(A,B,c,x,y);}return;}
  st.qprog++;for(U q=q0;q<=qh;q+=qm){st.qtries++;pair_product(A,B,c,q,low,high);}return;
 }
'''+needle
assert needle in s;s=s.replace(needle,new,1)
needle='U a=mm((q-z.Q0%q)%q,inv(qm,q),q),b=mm((t-z.T0%t)%t,inv(tm,t),t);'
new='V a=((q-smod(z.Q0,q))%q)*inv64(smod(qm,q),q)%q,b=((t-smod(z.T0,t))%t)*inv64(smod(tm,t),t)%t;'
assert needle in s;s=s.replace(needle,new,1)
needle='  jt=first(jt,step,jl);\n  for(U j=jt;j<z.count;j+=step){'
new='''  jt=first(jt,step,jl);
  if(r==3){
   if(jt>=z.count)continue;
   U jlast=jt+((z.count-1-jt)/step)*step;
   U Q=z.Q0+qm*jt,Qlast=z.Q0+qm*jlast;
   assert(Q%q==0&&Qlast%q==0);
   U A1=A*q,B1=B*t;if(c*A1>=4*B1)continue;
   U D=4*B1-c*A1,d=D/2,H=(B1+1)/2;
   if((H+d)%2)continue;
   U l=max<U>(q+1,2*B1/D+1),h=min<U>(root(Qlast/q,2),(4*B1-1)/D);
   if(l>h)continue;assert(h<=cap);
   st.jointj++;ps.push_back(q);
   terminal(A1,B1,c,V(l),V(h),Q/q,Qlast/q,Q/q);
   ps.pop_back();continue;
  }
  for(U j=jt;j<z.count;j+=step){'''
assert needle in s;s=s.replace(needle,new,1)
needle='if(npr<=1024 && count>=8*npr && count/denom<=16)byq=true;'
new='if(r==3 && U(npr)<=16*count)byq=true;\n   else if(npr<=1024 && count>=8*npr && count/denom<=16)byq=true;'
assert needle in s;s=s.replace(needle,new,1)
# Durable fine task boundaries for partial runs (no ambiguity from dynamic workers).
needle='done++;if(done%1000==0)cerr<<'
new='cout<<"TASK DONE k="<<K<<" p="<<ps[0]<<" p2="<<ps[1]<<" p3="<<ps[2]<<" c="<<str(t.L)<<":"<<str(t.H)<<" hits="<<st.hits<<endl;done++;if(done%1000==0)cerr<<'
assert needle in s;s=s.replace(needle,new,1)
Path('joint4.cpp').write_text(s)
