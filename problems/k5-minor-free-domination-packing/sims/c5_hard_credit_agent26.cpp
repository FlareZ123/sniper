#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
#include <cstdlib>
using I=int64_t; using V=std::array<int,5>; using W=std::array<I,5>;
const I S=1000000000000LL;
I up(I a,I b){return (I)(((__int128)a*b+S-1)/S);} I dn(I a,I b){return (I)((__int128)a*b/S);}
int sum(const V &v){return std::accumulate(v.begin(),v.end(),0);}
struct Cert {
 I p,r,A,B,pp,rr,pr; int N; std::vector<I> Rlo,Rhi,u; uint64_t boxes=0,leaves=0,pruned=0,dboxes=0,dcorners=0,exactn=0; int h,extra;
 V failn,faild;
 Cert(I p_,I A_,I B_):p(p_),r(S-p_),A(A_),B(B_),pp(up(p,p)),rr(up(r,r)),pr(up(p,r)) {
   N=(2*S-A)/B; u.resize(N+6); Rlo.resize(N+6);Rhi.resize(N+6);Rlo[0]=Rhi[0]=S;for(int i=1;i<=N+5;i++){Rlo[i]=dn(Rlo[i-1],r);Rhi[i]=up(Rhi[i-1],r);}for(int i=0;i<=N+5;i++)u[i]=S-Rlo[i];
 }
 V counts(const V&e){V n=e;for(int i=0;i<5;i++)n[i]+=((i==0&&h>0)||(i==2&&h==2)?0:1);if(extra&1)n[2]--;if(extra&2)n[4]--;return n;}
 I hard(I z,const V&n){return std::min(2*S,h==0?z:(h==1?up(r,z)+up(p,u[n[1]]+u[n[3]]):up(rr,z)+up(pr,u[n[0]]+u[n[1]])+up(2*pr+pp,u[n[3]])+pp));}
 I coarse(const V &n){
   W v,a; for(int i=0;i<5;i++)v[i]=u[n[i]];
   I sum=0,q=0,tr=0,edge=5*S;
   for(int i=0;i<5;i++){a[i]=up(v[i],v[(i+1)%5]);sum+=a[i];tr+=up(v[i],std::min(v[(i+1)%5],v[(i+4)%5]));I x=S;for(int j=0;j<5;j++)if(i!=j)x=dn(x,v[j]);q=std::max(q,x);}
   for(int i=0;i<5;i++)edge=std::min(edge,a[i]+a[(i+2)%5]+a[(i+4)%5]);
   return hard(std::min({(sum-q+1)/2,tr,edge}),n);
 }
 I one(const V&n,const V&d,int i){
   int l=(i+1)%5,m=(i+2)%5,k=(i+3)%5;I out=u[n[l]]+u[n[k]];
   if(!(extra&(1<<(i/2)))){I both=std::max(I(0),S-Rhi[n[l]]-Rhi[n[k]]+Rlo[n[l]+n[k]-d[l]]);out-=dn(Rlo[n[m]],both);}
   return std::max(I(0),out);
 }
 I exact(const V&n,const V&d,I base,int ns){
   int ds=sum(d);I z=base;
   for(int i=0;i<5;i++){
     z-=Rlo[n[i]+n[(i+1)%5]+n[(i+2)%5]-d[i]];
     z+=Rhi[ns-n[i]-ds+d[i]+d[(i+3)%5]];
   }
   z=std::max(I(0),z-2*Rlo[ns-ds]);
   return std::min(2*S,h==0?z:(h==1?up(r,z)+up(p,one(n,d,0)):up(rr,z)+up(pr,one(n,d,0)+one(n,d,2))+up(pp,S+u[n[3]])));
 }
 bool visitd(const V&n,V lo,V hi,I target,I base,int ns){
   dboxes++;int dim=-1,width=-1;
   for(int i=0;i<5;i++){
     hi[i]=std::min({hi[i],n[i]-lo[(i+3)%5],n[(i+2)%5]-lo[(i+2)%5]});
     if(hi[i]<lo[i])return true;
     if(hi[i]-lo[i]>width){width=hi[i]-lo[i];dim=i;}
   }
   bool pass=true;V d=lo;
   for(int mask=0;mask<32;mask++){
     bool duplicate=false;for(int i=0;i<5;i++){if((mask>>i)&1){if(lo[i]==hi[i]){duplicate=true;break;}d[i]=hi[i];}else d[i]=lo[i];}
     if(duplicate)continue;dcorners++;
     if(exact(n,d,base,ns)>target){
       pass=false;bool feasible=true;for(int i=0;i<5;i++)if(d[i]+d[(i+3)%5]>n[i]){feasible=false;break;}
       if(feasible){failn=n;faild=d;return false;}
       break;
     }
   }
   if(pass)return true;
   if(width==0){failn=n;faild=lo;return false;}
   int mid=(lo[dim]+hi[dim])/2; V a=hi,b=lo;a[dim]=mid;b[dim]=mid+1;
   return visitd(n,lo,a,target,base,ns)&&visitd(n,b,hi,target,base,ns);
 }
 bool exact_n(const V&n,I target){
    exactn++;I base=2*S;for(int i=0;i<5;i++){base-=Rlo[n[i]];base+=Rhi[n[i]+n[(i+1)%5]];}
    V hi;for(int i=0;i<5;i++)hi[i]=std::min(n[i],n[(i+2)%5]);
    return visitd(n,{0,0,0,0,0},hi,target,base,sum(n));
 }
 bool visit(V lo,V hi){
   boxes++;int s=sum(lo);if(s>N){pruned++;return true;}
   int dim=-1,width=-1;
   for(int i=0;i<5;i++){hi[i]=std::min(hi[i],lo[i]+N-s);if(hi[i]-lo[i]>width){width=hi[i]-lo[i];dim=i;}}
   I target=A+B*s;
   if(coarse(counts(hi))<=target){pruned++;return true;}
   if(width==0){leaves++;if(exact_n(counts(lo),target))return true;std::cout<<"FAIL h="<<h<<" e=";for(int x:lo)std::cout<<x<<",";std::cout<<" n=";for(int x:failn)std::cout<<x<<",";std::cout<<" d=";for(int x:faild)std::cout<<x<<",";std::cout<<" target="<<target<<"\n";return false;}
   if(width<=1 && sum(hi)<=N){if(exact_n(counts(hi),target)){pruned++;return true;}}
   int mid=(lo[dim]+hi[dim])/2; V a=hi,b=lo;a[dim]=mid;b[dim]=mid+1;
   return visit(lo,a)&&visit(b,hi);
 }
 bool run(){for(h=0;h<3;h++)for(extra=0;extra<(1<<h);extra++){boxes=leaves=pruned=dboxes=dcorners=exactn=0;V lo={0,0,0,0,0};if(h==2&&(extra&1))lo[2]=1;bool ok=visit(lo,{N,N,N,N,N});std::cout<<"p="<<p<<" A="<<A<<" B="<<B<<" h="<<h<<" extra="<<extra<<" N="<<N<<" boxes="<<boxes<<" terminal="<<pruned<<" exact_n="<<exactn<<" leaves="<<leaves<<" dboxes="<<dboxes<<" dcorners="<<dcorners<<" "<<(ok?"PASS":"FAIL")<<std::endl;if(!ok)return false;}return true;}
};
int main(int argc,char**argv){
 if(argc==1)return !(Cert(90000000000LL,30278610000LL,16000000000LL).run()&&Cert(80000000000LL,24104960000LL,13500000000LL).run());
 if(argc!=4)return 2;
 return !Cert(std::atoll(argv[1]),std::atoll(argv[2]),std::atoll(argv[3])).run();
}
