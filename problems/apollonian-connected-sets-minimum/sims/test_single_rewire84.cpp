#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Count=long long;
using Poly=vector<Count>;

Poly connected(const vector<Mask>& adj) {
  int n=adj.size(); Poly out(n+1); Mask lim=Mask(1)<<n;
  for(Mask S=1;S<lim;++S) {
    Mask reached=S&-S, frontier=reached;
    while(frontier) {
      Mask next=0;
      for(Mask b=frontier;b;b&=b-1) next|=adj[countr_zero(b)];
      frontier=next&S&~reached; reached|=frontier;
    }
    if(reached==S) ++out[popcount(S)];
  }
  return out;
}
vector<Mask> path(int n,int k) {
  vector<Mask> a(n);
  for(int v=0;v<n;++v) for(int x=max(0,v-k);x<v;++x) {
    a[v]|=Mask(1)<<x; a[x]|=Mask(1)<<v;
  }
  return a;
}
void rewire(vector<Mask>& a,int v,int x,int y) {
  a[v]^=(Mask(1)<<x)|(Mask(1)<<y);
  a[x]^=Mask(1)<<v; a[y]^=Mask(1)<<v;
}
bool nonclique_parents(const vector<Mask>& a) {
  for(int v=0;v<(int)a.size();++v) {
    Mask p=a[v]&((Mask(1)<<v)-1);
    for(Mask b=p;b;b&=b-1) { int x=countr_zero(b); if(p&~(Mask(1)<<x)&~a[x]) return true; }
  }
  return false;
}
Poly arm(int m,int k) {
  vector<Poly> dp(m+1,Poly(m+1)); dp[0][0]=1;
  for(int i=1;i<=m;++i) for(int j=max(0,i-k);j<i;++j)
    for(int t=0;t<m;++t) dp[i][t+1]+=dp[j][t];
  Poly a(m+1); for(const auto& row:dp) for(int t=0;t<=m;++t) a[t]+=row[t];
  return a;
}
Poly conv(const Poly& a,const Poly& b) {
  Poly c(a.size()+b.size()-1);
  for(size_t i=0;i<a.size();++i) for(size_t j=0;j<b.size();++j) c[i+j]+=a[i]*b[j];
  return c;
}
Poly with_first_range(int m,int k,int lo,int hi) {
  Poly c(m+1); c[0]=1;
  for(int g=max(1,lo);g<=min(m,hi);++g) {
    auto t=arm(m-g,k);
    for(size_t j=0;j<t.size();++j) c[j+1]+=t[j];
  }
  return c;
}
void require(bool b,const char* msg,int n,int k,int v,int x,int y,int j=0) {
  if(!b) { cerr<<msg<<" n,k,v,x,y,j="<<n<<","<<k<<","<<v+1<<","<<x+1<<","<<y+1<<","<<j<<"\n"; exit(1); }
}
int main(int argc,char** argv) {
  int maxn=argc>1?atoi(argv[1]):13, randomn=argc>2?atoi(argv[2]):12, trials=argc>3?atoi(argv[3]):700;
  if(max(maxn,randomn)>22) return 2;
  long long all=0,non=0,direct=0,immediate=0,further=0,sharp=0,formulas=0,randomchecks=0;
  for(int n=5;n<=maxn;++n) for(int k=2;k<=n-3;++k) {
    auto p=path(n,k); auto baseline=connected(p); auto target=arm(n-k-3,k);
    for(int v=k+1;v<n;++v) for(int x=v-k;x<v;++x) for(int y=0;y<v-k;++y) {
      ++all; auto g=p; rewire(g,v,x,y);
      int b=x==v-1?v-2:v-1;
      bool direct_defect=b-y>k, next_defect=x>v-k&&v+1<n;
      bool defect=nonclique_parents(g);
      require(defect==(direct_defect||next_defect),"defect classification",n,k,v,x,y);
      if(!defect)continue;
      ++non; if(direct_defect)++direct; else if(y==v-k-1)++immediate; else ++further;
      auto c=connected(g); bool equal=true;
      for(int j=0;j<=n;++j) {
        Count req=(j>=3&&j-3<(int)target.size())?target[j-3]:0;
        require(c[j]-baseline[j]>=req,"gap lower bound",n,k,v,x,y,j);
        if(c[j]-baseline[j]!=req)equal=false;
      }
      if(equal)++sharp;
      // Independent exact formula for the adjacent outside vertex case.
      if(y==v-k-1) {
        int l=y,r=n-v-1,d=x-y;
        auto gain=conv(arm(l,k),arm(r,k));
        auto loss=conv(with_first_range(l,k,1,k-d),with_first_range(r,k,d,k));
        gain.resize(n+1);loss.resize(n+1);
        for(int j=0;j<=n;++j) require(c[j]-baseline[j]==(j>=2?gain[j-2]-loss[j-2]:0),"exact local formula",n,k,v,x,y,j);
        ++formulas;
      }
      // Uniform exact extremizer: one-based v=k+2, x=3, y=1.
      if(v==k+1&&x==2&&y==0) require(equal,"sharp construction",n,k,v,x,y);
    }
  }
  mt19937 rng(84);
  for(int n=5;n<=randomn;++n) for(int k=2;k<=min(6,n-3);++k) {
    auto p=path(n,k);auto pc=connected(p);auto gap=arm(n-k-3,k);
    for(int t=0;t<trials;++t) {
      auto g=p;int moves=t<trials/4?1:1+rng()%min(8,n-k-1);
      for(int r=0;r<moves;++r) {
        int v=k+1+rng()%(n-k-1);Mask q=g[v]&((Mask(1)<<v)-1);vector<int>a,b;
        for(int x=0;x<v;++x)((q>>x&1)?a:b).push_back(x);
        rewire(g,v,a[rng()%a.size()],b[rng()%b.size()]);
      }
      if(!nonclique_parents(g))continue;
      ++randomchecks;auto c=connected(g);
      for(int j=0;j<=n;++j) {
        Count req=(j>=3&&j-3<(int)gap.size())?gap[j-3]:0;
        require(c[j]-pc[j]>=req,"multi-rewire conjecture counterexample",n,k,-1,-1,-1,j);
      }
    }
  }
  cout<<"single_rewires="<<all<<" non_ktree="<<non<<" direct="<<direct<<" immediate="<<immediate<<" further="<<further<<" sharp="<<sharp<<" exact_formula="<<formulas<<" random_non_ktree="<<randomchecks<<"\n";
}
