// Exhaustive all-cap witness check: normalized A,B containing zero.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;
static int pop(U s){return __builtin_popcount(s);}
static int low(U s){return __builtin_ctz(s);}
struct Group {
  string name;
  vector<int> mod, div;
  int n=1,q=1,h;
  vector<vector<int>> add;
  vector<int> pi;
  vector<U> fib;
  Group(string nm, vector<int> mm, vector<int> dd):name(nm),mod(mm),div(dd){
    for(int x:mod)n*=x;
    for(int x:div)q*=x;
    h=n/q; assert(n<=16);
    add.assign(n,vector<int>(n));pi.resize(n);fib.assign(q,0);
    for(int x=0;x<n;x++){
      int t=x,lab=0,m=1;
      for(size_t i=0;i<mod.size();i++){lab+=(t%mod[i]%div[i])*m;m*=div[i];t/=mod[i];}
      pi[x]=lab;fib[lab]|=U(1)<<x;
      for(int y=0;y<n;y++){
        int a=x,b=y,z=0,mul=1;
        for(int d:mod){z+=((a%d+b%d)%d)*mul;mul*=d;a/=d;b/=d;}
        add[x][y]=z;
      }
    }
  }
  void run(){
    const U N=U(1)<<n;
    vector<vector<U>> tr(n,vector<U>(N));
    for(int x=0;x<n;x++)for(U s=1;s<N;s++)tr[x][s]=tr[x][s&(s-1)]|(U(1)<<add[x][low(s)]);
    vector<U> proj(N);vector<int> m(N),c(N),f(N);vector<vector<int>> u(h+1,vector<int>(N));
    for(U s=1;s<N;s++)proj[s]=proj[s&(s-1)]|(U(1)<<pi[low(s)]);
    for(U s=0;s<N;s++){
      m[s]=pop(proj[s]);c[s]=h;
      for(U t:fib)c[s]=min(c[s],pop(s&t));
      for(U t:fib){int k=pop(s&t);f[s]+=k>c[s];for(int z=0;z<=h;z++)u[z][s]+=z-min(z,k);}
    }
    struct Sub {U L;int j,n;vector<U> sat;};
    vector<Sub> subs;
    for(U L=1;L<N;L+=2){bool ok=true;for(U t=L;t;t&=t-1)if(tr[low(t)][L]!=L){ok=false;break;}if(!ok||m[L]<2)continue;
      Sub z{L,m[L],pop(L),vector<U>(N)};
      for(U k=1;k<N;k++)z.sat[k]=z.sat[k&(k-1)]|tr[low(k)][L];
      subs.push_back(move(z));
    }
    uint64_t pairs=0,strict=0,extra=0,proper=0;vector<U> D(N/2);
    for(U A=1;A<N;A+=2){
      D[0]=A;
      for(U k=0;k<N/2;k++){
        U B=(k<<1)|1;
        if(k){int x=low(k)+1;D[k]=D[k&(k-1)]|tr[x][A];}
        U d=D[k];++pairs;
        int delta=q+u[0][A]-u[1][d];
        for(int z=1;z<h;z++)delta=min(delta,q+u[z][A]-u[z+1][d]);
        delta=min(delta,pop(d)-pop(A)); // cap >= |H|
        if(delta>=m[B]-1)continue;
        ++strict;extra+=f[d]+u[c[d]][A]>=m[B]-1;proper+=d!=N-1;
        bool pass=false;int s=m[B]-delta;
        for(const auto &z:subs){
          if(z.j<s||z.sat[d]!=d)continue;
          int r=pop(z.sat[B])/z.n;
          int gA=pop(z.sat[A])-pop(A),gB=r*z.j-m[B];
          // Exact B-coset equivalence iff no two occupied L-cosets project
          // onto the same P-coset.
          if(r*z.j!=m[z.sat[B]])continue;
          if(gA+gB<=z.j-s){pass=true;break;}
        }
        if(!pass){cerr<<"FAIL "<<name<<" A="<<A<<" B="<<B<<" D="<<d<<" delta="<<delta<<" m="<<m[B]<<"\n";exit(1);}
      }
    }
    cout<<name<<" pairs="<<pairs<<" strict="<<strict<<" extra="<<extra<<" proper="<<proper<<" PASS\n";
  }
};
int main(int argc,char**argv){
  int k=argc>1?stoi(argv[1]):0;
  if(k==0||k==1)Group("C4xC3 / C4",{4,3},{1,3}).run();
  if(k==0||k==2)Group("C2^2xC3 / C2^2",{2,2,3},{1,1,3}).run();
  if(k==0||k==3)Group("C2^4 / C2^2",{2,2,2,2},{1,1,2,2}).run();
  if(k==0||k==4)Group("C4^2 / 2C4^2",{4,4},{2,2}).run();
  if(k==0||k==5)Group("C4xC2^2 / C2^3",{4,2,2},{2,1,1}).run();
}
