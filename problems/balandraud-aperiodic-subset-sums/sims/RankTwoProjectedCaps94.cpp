#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using I=int64_t;
I F(I m){return 1+(m+1)*(m+1)/4;}
I ceildiv(I x,I y){assert(y>0);return x<=0?0:(x+y-1)/y;}
I fmax(I y){if(y<1)return -1;I l=0,r=y;while(l<r){I a=(l+r+1)/2;if(F(a)<=y)l=a;else r=a-1;}return l;}
I trank(I h,I q){return max(h%2==0?2L:1L, q%4==0?1L:q%2==0?2L:4L);}
struct H {I h,q,p,a,L;};
struct Cap{I p,c,n,e;I value(I k)const{if(k==0)return 0;return min(c*k,max(n*k,e+(p/2)*(k-1)));}};
vector<Cap> primes(I M){vector<Cap> cs;for(I p=3;p*p<=M;p+=2)if(M%p==0){cs.push_back({p,p,p,p});while(M%p==0)M/=p;}while(M%2==0)M/=2;if(M>1)cs.push_back({M,M,M,M});return cs;}
vector<H> sub(I m,I M,const vector<Cap>& cs){vector<H> v;for(I h=2;h<M;++h)if(M%h==0){I q=M/h,p=trank(h,q);if(h%p)continue;I L=h/p;for(auto C:cs)if(h%C.p==0)L=min(L,C.value(h/(p*C.p)));I a=min({h/p-1,L,fmax(min(h-1,(F(m)-1)/q))});assert(a>=0&&L>=1);v.push_back({h,q,p,a,L});}return v;}
I Z(I c,I L){I k=c/L,r=c%L;return 1+(L-r)*(F(k)-1)+r*(F(k+1)-1);}
bool forbidden(I m,I b,const vector<H>& Hs,I initial=2){for(auto [h,q,p,A,L]:Hs)if(h%initial==0){for(I a=0;a<=A;++a){I z=Z(max(0L,m-b-a),L);if(z>=q)continue;I B=max(F(a),h-h/p);if(h*z+(q-z)*B<F(m))return false;}}return true;}
I budget(I m,const vector<H>& hs){I a=0;for(auto H:hs)a=max(a,H.a);I l=0,r=m-1-a;while(l<r){I b=(l+r+1)/2;if(forbidden(m,b,hs))l=b;else r=b-1;}return l;}
I cost(I n,I p){for(I k=1;2*k<=n;++k)if(k*(n-k)>=p-1)return 2*k;return INT64_MAX/2;}
vector<H> refine(I m,I M,I& b,vector<Cap>& cs){auto hs=sub(m,M,cs);b=budget(m,hs);if(b<4)return hs;bool change=true;while(change){change=false;for(auto &C:cs){I p=C.p, n0=2*p/3+1, in=max(n0,(p+5)/2);I c=C.c,n=C.n,e=C.e;
 for(I N=in;N<=c;++N){I k=cost(N,p);if(k<m&&forbidden(m,k,hs,p)){c=N-1;break;}}
 I k=cost(n0,p);if(k<m&&forbidden(m,k,hs,p)){n=min(n,n0-1);e=min(e,c);if(m>e+(M/(4*p)-1)*(p/2))e=n;}
 e=min(e,c);n=min(n,c);if(e<n)e=n;
 if(c!=C.c||n!=C.n||e!=C.e){C.c=c;C.n=n;C.e=e;change=true;}
 }if(change){hs=sub(m,M,cs);b=budget(m,hs);}}
 return hs;}
I growth2(I m,I x,I u,I env,const vector<H>& hs,I M){I g=env;I E=min(u,M%8==4?0L:M%16==8?1L:3L);for(auto [h,q,p,a,L]:hs){I outside=max(x-a,env-a-min(u,a));I z=h*max(1L,ceildiv(x-a,L));if(h%2==0){z=max(z,h*max(1L,ceildiv(p*(outside-E),h)));}else if(q==4){z=max(z,env);}else{I ap=min(h-1,fmax(min(4*h-1,(F(m)-1)/(q/4))));I Dp=min(h-1,ap+min(u,ap));I outp=max(x-ap,env-Dp);I zz=INT64_MAX;for(I t=0;t<=3;++t){I k=max({1L,2-t,ceildiv(outp,2*h),ceildiv(outside-t*h,2*h)});zz=min(zz,h*(2*k+t));}z=max(z,zz);}g=min(g,z);}return g;}
I layer(I t,I g,I env){if(t<=env)return t;I k=(t-env)/g,r=(t-env)%g;return env+g*k*(k+3)/2+r*(k+2);}
I step(I x,I z,I g,I env,I M){I val=max(min((z+2)/2,(env+5)/4),ceildiv(z*(x-z+1),x));for(I t=min(env,M-1);t<M;t+=g){if(t>=z)val=max(val,ceildiv(z*(t-z+1),layer(t,g,env)));if(t>3*z+g+env)break;}for(I t:{min(M-1,2*z-1),min(M-1,2*z),M-1})if(t>=z)val=max(val,ceildiv(z*(t-z+1),layer(t,g,env)));return z+val;}
I weak(I n){return n<2?n+1:3+n*(n-1)/2;}
bool greedy(I m,I M,I b,const vector<H>& hs){
 I z=1;
 for(I i=0;i<b && 4*z<=M;++i){
  I x=m-i,g=x;
  for(auto [h,q,p,a,L]:hs){I v=h*max(1L,ceildiv(x-a,L));if(h%2)v=max(v,q==4?x:3*h);g=min(g,v);}
  z=max(F(i+1),step(x,z,g,x,M));
 }
 return 4*z>M;
}
bool signed_greedy(I m,I M,I u,I b,const vector<H>& hs){
 for(I ell=min((m-u)/2,b);ell>=0;--ell){
  I z=max(F(ell),weak(ell));
  for(I i=ell;i<b&&4*z<=M;++i){I j=i-ell,del=min(u+ell,j),env=m+u-2*del-2*((j-del)/2),x=m-i;I g=growth2(m,x,u,env,hs,M);z=max(F(i+1),step(x,z,g,env,M));}
  if(4*z>M)return true;
 }
 return false;
}
int main(){I rows=0,coarse=0,base=0,refined=0,maxm=0,maxM=0,maxu=0,inc=0,caps=0;
 for(I m=11;m<=121;++m)for(I M=4*ceildiv(max(F(m-1)+1,4*(m+1)),4);M<=4*(F(m)-1)/3;M+=4){
  ++rows;auto cs=primes(M);auto hs0=sub(m,M,cs);I b0=budget(m,hs0);if(greedy(m,M,b0,hs0))continue;++coarse;assert(b0>=3);
  I b;auto hs=refine(m,M,b,cs);assert(b>=b0);inc+=b>b0;for(auto C:cs)caps+=C.c<C.p||C.n<C.p;
  for(I u=m%2;u<=m;u+=2){if(m+u-(M%8==4?0:M%16==8?1:3)>M/4-1)continue;
   if(signed_greedy(m,M,u,b0,hs0))continue;++base;
   if(signed_greedy(m,M,u,b,hs))continue;++refined;maxm=max(maxm,m);maxM=max(maxM,M);maxu=max(maxu,u);cout<<m<<" "<<M<<" "<<u<<" "<<b<<"\n";
  }
 }
 cerr<<"rows "<<rows<<" coarse "<<coarse<<" base "<<base<<" refined "<<refined<<" maxm "<<maxm<<" maxM "<<maxM<<" maxu "<<maxu<<" increased budgets "<<inc<<" cap rows "<<caps<<"\n";
 assert(coarse==1759&&base==8919&&refined==8487&&maxm==84&&maxM==2408&&maxu==29&&inc==0&&caps==2710);
}
