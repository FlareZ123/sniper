// Exhaustive normalized full-projection 2+2 checks for arbitrary kernels.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std; using U=uint32_t;
int pop(U x){return __builtin_popcount(x);} int low(U x){return __builtin_ctz(x);}
struct Group {
 string name; vector<int> mod,div; int n=1,q=1,h; vector<vector<int>> ad; vector<int> pi,inv;vector<U> fib;
 Group(string nm,vector<int> mm,vector<int> dd):name(nm),mod(mm),div(dd){for(int x:mod)n*=x;for(int x:div)q*=x;h=n/q;assert(n<=16&&h>=4);ad.assign(n,vector<int>(n));pi.resize(n);inv.resize(n);fib.assign(q,0);for(int x=0;x<n;x++){int t=x,lab=0,m=1;for(size_t i=0;i<mod.size();i++){lab+=(t%mod[i]%div[i])*m;m*=div[i];t/=mod[i];}pi[x]=lab;fib[lab]|=U(1)<<x;for(int y=0;y<n;y++){int a=x,b=y,z=0,mul=1;for(int d:mod){z+=((a%d+b%d)%d)*mul;mul*=d;a/=d;b/=d;}ad[x][y]=z;if(z==0)inv[x]=y;}}}
 void run(){U N=U(1)<<n;vector<vector<U>> tr(n,vector<U>(N));for(int x=0;x<n;x++)for(U s=1;s<N;s++)tr[x][s]=tr[x][s&(s-1)]|(U(1)<<ad[x][low(s)]);
  vector<U> proj(N),dirs(N);vector<int> p(N),c2(N),c4(N),d(N),aper_min(N),per(N),maxfib(N);vector<U> full;
  U invol=0;for(int x=1;x<n;x++)if(pi[x]==0&&ad[x][x]==0)invol|=U(1)<<x;
  for(U s=1;s<N;s++)proj[s]=proj[s&(s-1)]|(U(1)<<pi[low(s)]);
  for(U s=1;s<N;s++){
   p[s]=pop(proj[s]);if((s&1)&&p[s]==q)full.push_back(s);
   d[s]=h;for(U f:fib){U z=s&f;int k=pop(z);d[s]=min(d[s],k);maxfib[s]=max(maxfib[s],k);c2[s]+=min(k,2);c4[s]+=min(k,4);if(k==2){int x=low(z),y=low(z&(z-1));int v=ad[x][inv[y]];dirs[s]|=U(1)<<min(v,inv[v]);}}
   for(int x=1;x<n;x++)if(tr[x][s]==s){per[s]=1;break;}
   if(p[s]!=q||d[s]<2||d[s]>3)continue;
   for(U f:fib){U I=s&f;if(pop(I)!=d[s])continue;bool ap=true;for(int x=1;x<n;x++)if(pi[x]==0&&tr[x][I]==I){ap=false;break;}aper_min[s]|=ap;}
  }
  struct Sub{U L;int k;vector<U> sat;};vector<Sub> subs;
  for(U L=3;L<N;L+=2){if(p[L]!=pop(L))continue;bool ok=true;for(U t=L;t;t&=t-1)if(tr[low(t)][L]!=L){ok=false;break;}if(!ok)continue;Sub z{L,p[L],vector<U>(N)};for(U t=1;t<N;t++)z.sat[t]=z.sat[t&(t-1)]|tr[low(t)][L];subs.push_back(move(z));}
  uint64_t pairs=0,ap=0,strict=0,d2ap=0,d3ap=0,singleinv=0,witness=0,periodic_min2=0,periodic_min3=0,d3mixed=0;vector<U> D(N/2);
  for(U A:full){D[0]=A;for(U k=0;k<N/2;k++){
    U B=(k<<1)|1;if(k){int x=low(k)+1;D[k]=D[k&(k-1)]|tr[x][A];}if(p[B]!=q)continue;U C=D[k];++pairs;ap+=!per[C];
    int s=c2[A]+c2[B]-c4[C];if(s<2)continue;++strict;
    if(!per[C]){cerr<<"SCALAR FAIL "<<name<<" A="<<A<<" B="<<B<<" D="<<C<<" s="<<s<<"\n";exit(1);}
    if(d[C]==2&&!aper_min[C])++periodic_min2;
    if(d[C]==3&&!aper_min[C])++periodic_min3;
    if(!aper_min[C])continue;
    if(maxfib[A]>2||maxfib[B]>2){cerr<<"CAP RIGIDITY FAIL "<<name<<" "<<A<<" "<<B<<"\n";exit(1);}
    U v=dirs[A]|dirs[B];
    if(d[C]==2)++d2ap;
    if(d[C]==3){++d3ap;if(v&&!(v&~invol)&&pop(v)==1){++singleinv;continue;}if(v&&!(v&~invol)&&pop(v)>1)++d3mixed;}
    if(!v)continue; // both transversals: separate cap-one argument
    ++witness;bool ok=false;
    for(const auto &z:subs)if(z.k>=s&&z.sat[C]==C&&pop(z.sat[A])-pop(A)+pop(z.sat[B])-pop(B)<=z.k-s){ok=true;break;}
    if(!ok){cerr<<"WITNESS FAIL "<<name<<" A="<<A<<" B="<<B<<" D="<<C<<" s="<<s<<" d="<<d[C]<<"\n";exit(1);}
  }}
  cout<<name<<" full_pairs="<<pairs<<" aperiodic="<<ap<<" strict="<<strict<<" min2_ap="<<d2ap<<" min3_ap="<<d3ap<<" min2_periodic="<<periodic_min2<<" min3_periodic="<<periodic_min3<<" single_inv="<<singleinv<<" mixed_inv="<<d3mixed<<" witness="<<witness<<" PASS\n"<<flush;
 }
};
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):0;
 if(!k||k==1)Group("C12 / C6",{12},{2}).run();
 if(!k||k==2)Group("C12 / C4",{12},{3}).run();
 if(!k||k==3)Group("C16 / C8",{16},{2}).run();
 if(!k||k==4)Group("C8xC2 / C8",{8,2},{1,2}).run();
 if(!k||k==5)Group("C8xC2 / C4xC2",{8,2},{2,1}).run();
 if(!k||k==6)Group("C4xC4 / C4xC2",{4,4},{1,2}).run();
 if(!k||k==7)Group("C6xC2 / C6",{6,2},{1,2}).run();
 if(!k||k==8)Group("C4xC2^2 / C2^3",{4,2,2},{2,1,1}).run();
 if(!k||k==9)Group("C2^4 / C2^3",{2,2,2,2},{1,1,1,2}).run();
 if(!k||k==10)Group("C2^4 / C2^2",{2,2,2,2},{1,1,2,2}).run();
 if(!k||k==11)Group("C4xC4 / C4",{4,4},{1,4}).run();
 if(!k||k==12)Group("C4xC2^2 / C2^2",{4,2,2},{4,1,1}).run();
 if(!k||k==13)Group("C4xC2^2 / C2^2 nonsplit",{4,2,2},{2,1,2}).run();
}
