#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using I=int64_t; using V=std::array<int,5>; using W=std::array<I,5>;
const I S=1000000000;
I up(I a,I b){return (I)(((__int128)a*b+S-1)/S);} I dn(I a,I b){return (I)((__int128)a*b/S);}
struct Cert {
 I p,r,A,B,pp,rr,pr; int N; std::vector<I> u; uint64_t boxes=0,leaves=0,pruned=0; int h;
 Cert(I p_,I A_,I B_):p(p_),r(S-p_),A(A_),B(B_),pp(dn(p,p)),rr(dn(r,r)),pr(dn(p,r)) {
   N=(2*S-A)/B; u.resize(N+2); I R=S; for(int i=0;i<=N+1;i++){u[i]=S-R;R=dn(R,r);}
 }
 I val(const V &e){
   W v,a; for(int i=0;i<5;i++) v[i]=u[e[i]+((i==0&&h>0)||(i==2&&h==2)?0:1)];
   I sum=0,q=0,tr=0,edge=5*S;
   for(int i=0;i<5;i++){a[i]=up(v[i],v[(i+1)%5]);sum+=a[i];tr+=up(v[i],std::min(v[(i+1)%5],v[(i+4)%5]));I x=S;for(int j=0;j<5;j++)if(i!=j)x=dn(x,v[j]);q=std::max(q,x);}
   for(int i=0;i<5;i++)edge=std::min(edge,a[i]+a[(i+2)%5]+a[(i+4)%5]);
   I z=std::min({(sum-q+1)/2,tr,edge});
   I out=h==0?z:(h==1?up(r,z)+up(p,v[1]+v[3]):up(rr,z)+up(pr,v[0]+v[1])+up(2*pr+pp,v[3])+pp);
   return std::min(2*S,out);
 }
 bool visit(V lo,V hi){
   boxes++;int s=0;for(int x:lo)s+=x;if(s>N){pruned++;return true;}
   int dim=-1,width=-1;
   for(int i=0;i<5;i++){hi[i]=std::min(hi[i],lo[i]+N-s);if(hi[i]-lo[i]>width){width=hi[i]-lo[i];dim=i;}}
   if(val(hi)<=A+B*s){pruned++;return true;}
   if(width==0){leaves++;std::cout<<"FAIL h="<<h<<" e=";for(int x:lo)std::cout<<x<<",";std::cout<<" gap="<<val(lo)-A-B*s<<"\n";return false;}
   int mid=(lo[dim]+hi[dim])/2; V a=hi,b=lo;a[dim]=mid;b[dim]=mid+1;
   return visit(lo,a)&&visit(b,hi);
 }
 bool run(){for(h=0;h<3;h++){boxes=leaves=pruned=0;bool ok=visit({0,0,0,0,0},{N,N,N,N,N});std::cout<<"p="<<p<<" A="<<A<<" B="<<B<<" h="<<h<<" N="<<N<<" boxes="<<boxes<<" terminal="<<pruned<<" uncovered="<<leaves<<" "<<(ok?"PASS":"FAIL")<<std::endl;if(!ok)return false;}return true;}
};
int main(){if(!Cert(100000000,38000000,21700000).run())return 1;if(!Cert(60000000,13968000,12220000).run())return 1;}
