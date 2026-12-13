// Full-projection binary two-cap and small minimum-shape witness checks.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std; using U=uint32_t;
int pop(U x){return __builtin_popcount(x);} int low(U x){return __builtin_ctz(x);}
struct Group{
 string name; vector<int> mod,div; int n=1,q=1,h; vector<vector<int>> ad; vector<int> pi,inv;vector<U> fib;
 Group(string nm,vector<int> mm,vector<int> dd):name(nm),mod(mm),div(dd){for(int x:mod)n*=x;for(int x:div)q*=x;h=n/q;assert(n<=16);ad.assign(n,vector<int>(n));pi.resize(n);inv.resize(n);fib.assign(q,0);for(int x=0;x<n;x++){int t=x,lab=0,m=1;for(size_t i=0;i<mod.size();i++){lab+=(t%mod[i]%div[i])*m;m*=div[i];t/=mod[i];}pi[x]=lab;fib[lab]|=U(1)<<x;for(int y=0;y<n;y++){int a=x,b=y,z=0,mul=1;for(int d:mod){z+=((a%d+b%d)%d)*mul;mul*=d;a/=d;b/=d;}ad[x][y]=z;if(z==0)inv[x]=y;}}}
 void run(){U N=U(1)<<n;vector<vector<U>> tr(n,vector<U>(N));for(int x=0;x<n;x++)for(U s=1;s<N;s++)tr[x][s]=tr[x][s&(s-1)]|(U(1)<<ad[x][low(s)]);
 vector<U> proj(N);vector<int> p(N),d(N),need(N,h+1),per(N);vector<vector<int>> cap(h+1,vector<int>(N));vector<U> full;
 for(U s=1;s<N;s++)proj[s]=proj[s&(s-1)]|(U(1)<<pi[low(s)]);
 for(U s=1;s<N;s++){
  p[s]=pop(proj[s]);if((s&1)&&p[s]==q)full.push_back(s);
  d[s]=h;for(U f:fib){int k=pop(s&f);d[s]=min(d[s],k);for(int t=1;t<=h;t++)cap[t][s]+=min(t,k);}
  for(int x=1;x<n;x++)if(tr[x][s]==s){per[s]=1;break;}
  if(p[s]!=q||d[s]<2||d[s]==h)continue;
  for(U f:fib){U I=s&f;if(pop(I)!=d[s])continue;I=tr[inv[low(I)]][I];bool ap=true;for(int x=1;x<n;x++)if(pi[x]==0&&tr[x][I]==I){ap=false;break;}if(!ap)continue;
    U span=1;for(U e=I;e;e&=e-1){int x=low(e);span|=tr[x][span];} // binary kernel
    need[s]=min(need[s],pop(span));
  }
 }
 struct Sub{U L;int k;vector<U> sat;};vector<Sub> subs;
 for(U L=3;L<N;L+=2){if(p[L]!=pop(L))continue;bool ok=true;for(U t=L;t;t&=t-1)if(tr[low(t)][L]!=L){ok=false;break;}if(!ok)continue;Sub z{L,p[L],vector<U>(N)};for(U t=1;t<N;t++)z.sat[t]=z.sat[t&(t-1)]|tr[low(t)][L];subs.push_back(move(z));}
 uint64_t pairs=0,ap=0,strict22=0,d2=0,d3=0,witness=0,eligible=0;vector<U> D(N/2);
 for(U A:full){D[0]=A;for(U k=0;k<N/2;k++){
  U B=(k<<1)|1;if(k){int x=low(k)+1;D[k]=D[k&(k-1)]|tr[x][A];}if(p[B]!=q)continue;U C=D[k];++pairs;ap+=!per[C];
  int s22=cap[2][A]+cap[2][B]-cap[4][C];if(s22>=2){++strict22;d2+=d[C]==2;d3+=d[C]==3;if(!per[C]){cerr<<"BINARY22 FAIL "<<name<<" "<<A<<" "<<B<<" "<<C<<"\n";exit(1);}}
  if(need[C]>h)continue;
  ++eligible;int s=0;for(int r=max(d[C]+1,need[C]);r<=h;r++)for(int a=1;a<r;a++)s=max(s,cap[a][A]+cap[r-a][B]-cap[r][C]);if(s<2)continue;++witness;bool ok=false;
  for(const auto &z:subs)if(z.k>=s&&z.sat[C]==C&&pop(z.sat[A])-pop(A)+pop(z.sat[B])-pop(B)<=z.k-s){ok=true;break;}
  if(!ok){cerr<<"SMALL MIN SHAPE WITNESS FAIL "<<name<<" "<<A<<" "<<B<<" "<<C<<" s="<<s<<" need="<<need[C]<<"\n";exit(1);}
 }}
 cout<<name<<" full_pairs="<<pairs<<" aperiodic="<<ap<<" strict22="<<strict22<<" d2="<<d2<<" d3="<<d3<<" eligible="<<eligible<<" witness="<<witness<<" PASS\n"<<flush;
 }
};
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):0;if(!k||k==1)Group("C2^3 / C2^2",{2,2,2},{1,1,2}).run();if(!k||k==2)Group("C2^4 / C2^2",{2,2,2,2},{1,1,2,2}).run();if(!k||k==3)Group("C2^4 / C2^3",{2,2,2,2},{1,1,1,2}).run();if(!k||k==4)Group("C4xC2^2 / C2^3",{4,2,2},{2,1,1}).run();}
