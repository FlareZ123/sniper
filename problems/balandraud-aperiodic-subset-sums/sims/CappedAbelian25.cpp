#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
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
    const U N=U(1)<<n,all=N-1;
    vector<vector<U>> tr(n,vector<U>(N));
    for(int x=0;x<n;x++)for(U s=1;s<N;s++)tr[x][s]=tr[x][s&(s-1)]|(U(1)<<add[x][low(s)]);
    vector<U> proj(N);vector<int> m(N),c(N),f(N);vector<vector<int>> u(h+1,vector<int>(N));
    for(U s=1;s<N;s++)proj[s]=proj[s&(s-1)]|(U(1)<<pi[low(s)]);
    for(U s=0;s<N;s++){
      m[s]=pop(proj[s]);c[s]=h;
      for(U t:fib)c[s]=min(c[s],pop(s&t));
      for(U t:fib){int k=pop(s&t);f[s]+=k>c[s];for(int z=0;z<=h;z++)u[z][s]+=z-min(z,k);}
    }
    vector<U> subs;
    for(U L=1;L<N;L+=2){bool ok=true;for(U t=L;t;t&=t-1)if(tr[low(t)][L]!=L){ok=false;break;}if(ok&&m[L]>1)subs.push_back(L);}
    // B's vertical differences, precomputed by exact group arithmetic.
    vector<int> inv(n);for(int x=0;x<n;x++)for(int y=0;y<n;y++)if(add[x][y]==0)inv[x]=y;
    vector<U> vd(N);
    for(U B=1;B<N;B+=2){for(U a=B;a;a&=a-1)for(U b=B;b;b&=b-1){int x=low(a),y=low(b);if(pi[x]==pi[y])vd[B]|=U(1)<<add[x][inv[y]];}}
    uint64_t pairs=0,strict=0,nontrans=0,partial=0,proper=0,equality=0; vector<U> D(N/2);
    for(U A=1;A<N;A+=2){
      D[0]=A;
      for(U k=0;k<N/2;k++){
        U B=(k<<1)|1;
        if(k){int x=low(k)+1;D[k]=D[k&(k-1)]|tr[x][A];}
        U d=D[k];int delta=f[d]+u[c[d]][A];++pairs;
        if(delta<m[B]){
          ++equality;
          // Every minimum fibre has all vertical differences of B as periods.
          for(U t: fib)if(pop(d&t)==c[d])for(U v=vd[B];v;v&=v-1)assert(tr[low(v)][d&t]==(d&t));
        }
        if(delta>=m[B]-1)continue;
        ++strict;nontrans+=pop(B)>m[B];partial+=m[A]<q;proper+=d!=all;
        bool pass=false;
        // Full group handles D=G; otherwise search exact period subgroups.
        for(U L:subs){int j=m[L];if(j<m[B]-delta)continue;
          U AL=0,BL=0;bool per=true;
          for(U t=L;t;t&=t-1){int x=low(t);if(tr[x][d]!=d){per=false;break;}AL|=tr[x][A];BL|=tr[x][B];}
          if(!per)continue;
          int r=pop(BL)/pop(L);int gA=pop(AL)-pop(A),gB=r*j-m[B];
          assert(gB>=0);
          if(gA+gB<=j-(m[B]-delta)){pass=true;break;}
        }
        if(!pass){cerr<<"FAIL "<<name<<" A="<<A<<" B="<<B<<" D="<<d<<" delta="<<delta<<"\n";abort();}
      }
    }
    cout<<name<<" pairs="<<pairs<<" strict="<<strict<<" nontrans="<<nontrans<<" partial="<<partial<<" proper="<<proper<<" structural="<<equality<<"\n";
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
