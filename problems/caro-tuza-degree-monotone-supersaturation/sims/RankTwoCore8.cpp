// Exact bounded-core enumeration for the rank-two, excess-two frontier.
// g++ -O3 -std=c++17 RankTwoCore8.cpp -o ranktwo; ./ranktwo n
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <vector>
using U=uint32_t; using L=unsigned long long; using G=std::array<U,20>;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);}
// Exact canonical key for a graph: sort the canonical component codes.
// A component in an internal graph with <=6 edges has <=7 vertices.
std::vector<L> key(const G&g,int n){
  std::vector<L> result; U rem=(1U<<n)-1;
  while(rem){U c=1U<<ct(rem),todo=c;while(todo){int v=ct(todo);todo&=todo-1;U add=g[v]&~c;c|=add;todo|=add;}rem&=~c;
    std::vector<int> p;while(c){p.push_back(ct(c));c&=c-1;}int s=p.size();assert(s<=7);L best=~0ULL;
    do{L x=0;int h=0;for(int i=0;i<s;++i)for(int j=i+1;j<s;++j,++h)if(g[p[i]]&(1U<<p[j]))x|=1ULL<<h;best=std::min(best,x);}while(std::next_permutation(p.begin(),p.end()));
    result.push_back((L(s)<<32)|best);
  }std::sort(result.begin(),result.end());return result;
}
std::vector<std::vector<G>> internal(int n,int bound){
  std::vector<std::vector<G>> levels(bound+1);levels[0].push_back(G{});
  for(int t=1;t<=bound;++t){std::map<std::vector<L>,G> next;
    for(auto g:levels[t-1])for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(!(g[i]&(1U<<j))){g[i]^=1U<<j;g[j]^=1U<<i;next.emplace(key(g,n),g);g[i]^=1U<<j;g[j]^=1U<<i;}
    for(const auto& item:next)levels[t].push_back(item.second);
  }return levels;
}
int maxdeg(const G&g,int n){int d=0;for(int i=0;i<n;++i)d=std::max(d,pc(g[i]));return d;}
int triangles(const G&g,int n){int z=0;for(int i=0;i<n;++i){U q=g[i];while(q){int j=ct(q);q&=q-1;if(i<j)z+=pc(g[i]&g[j]);}}assert(z%3==0);return z/3;}
struct Search{
  int n,a,b,tA,tB,m,Upp; G g{},inside{};std::array<int,20> d{},di{};
  int best=1000000,best0=1000000;L visited=0,small=0,ties=0,ties0=0,nonstar=0;
  std::vector<std::array<int,2>> cross;
  void eval(){++visited;int P=0,R=0;
    for(int i=0;i<n;++i){U q=g[i];int l=0,h=0,e=0;while(q){int j=ct(q);q&=q-1;l+=d[j]<d[i];h+=d[j]>d[i];e+=d[j]==d[i];}P+=l*h+e*(l+h)+e*(e-1)/2;R+=e;if(P>Upp)return;}
    ++small; assert(R%2==0);R/=2;
    if(P<best){best=P;ties=0;nonstar=0;}if(P==best){++ties;bool star=(tA==2&&tB==0&&m==0&&a==n/2-(n%2==0)&&maxdeg(inside,a)==2);if(!star)++nonstar;}
    if(!R){if(P<best0){best0=P;ties0=0;}if(P==best0)++ties0;}
  }
  // Every chosen deleted edge has increasing row-major index; max-cut
  // necessary condition (individual vertex flip) is d_cross >= d_inside.
  void del(int start,int left){if(!left){eval();return;}for(int i=start;i<=int(cross.size())-left;++i){int u=cross[i][0],v=cross[i][1];if(d[u]-1<2*di[u]||d[v]-1<2*di[v])continue;g[u]^=1U<<v;g[v]^=1U<<u;--d[u];--d[v];del(i+1,left-1);++d[u];++d[v];g[u]^=1U<<v;g[v]^=1U<<u;}}
  void pair(const G&A,const G&B){
    int da=maxdeg(A,a),db=maxdeg(B,b);if(da>b||db>a)return;
    // Each missing cross edge destroys at most d_A(u)+d_B(v)
    // triangles; internal triangles persist.
    if(tA*b+tB*a+triangles(A,a)+triangles(B,b)-m*(da+db)>Upp)return;
    g={};inside={};di={};d={};U aa=(1U<<a)-1,bb=((1U<<b)-1)<<a;
    for(int i=0;i<a;++i){inside[i]=A[i];g[i]=A[i]|bb;di[i]=pc(A[i]);d[i]=di[i]+b;}
    for(int j=0;j<b;++j){inside[a+j]=B[j]<<a;g[a+j]=(B[j]<<a)|aa;di[a+j]=pc(B[j]);d[a+j]=di[a+j]+a;}
    del(0,m);
  }
};
int main(int argc,char**argv){assert(argc==2);int n=atoi(argv[1]);assert(n>=9&&n<=16);int M=n/2,e=M*(n-M)-(n%2==0)+2,Upp=2*(M+1);int T=(n*n*e-4*e*e+6*n*Upp)/(n*n);assert(T<=6);printf("n=%d e=%d U=%d tmax=%d\n",n,e,Upp,T);Search total{};total.best=total.best0=1000000;
  for(int a=1;a<=M;++a){int b=n-a;if(e-a*b>T)continue;auto A=internal(a,T),B=internal(b,T);printf("a=%d b=%d internal counts:",a,b);for(int i=0;i<=T;++i)printf(" %zu/%zu",A[i].size(),B[i].size());puts("");
    for(int t=std::max(0,e-a*b);t<=T;++t){int m=t-(e-a*b);if(m<0||m>a*b)continue;
      for(int ta=0;ta<=t;++ta){Search s{};s.n=n;s.a=a;s.b=b;s.tA=ta;s.tB=t-ta;s.m=m;s.Upp=Upp;s.best=s.best0=1000000;for(int i=0;i<a;++i)for(int j=a;j<n;++j)s.cross.push_back({i,j});
        for(const auto& aa:A[ta])for(const auto& bb:B[t-ta])s.pair(aa,bb);
        total.visited+=s.visited;total.small+=s.small;if(s.best<total.best){total.best=s.best;total.ties=total.nonstar=0;}if(s.best==total.best){total.ties+=s.ties;total.nonstar+=s.nonstar;}if(s.best0<total.best0){total.best0=s.best0;total.ties0=0;}if(s.best0==total.best0)total.ties0+=s.ties0;
        if(s.small)printf("  t=%d m=%d tA=%d visits=%llu small=%llu min=%d ties=%llu R0min=%d R0ties=%llu nonstar=%llu\n",t,m,ta,(L)s.visited,(L)s.small,s.best,(L)s.ties,s.best0,(L)s.ties0,(L)s.nonstar);
      }
    }
  }
  printf("TOTAL n=%d visited=%llu at_most_U=%llu min=%d ties=%llu minR0=%d tiesR0=%llu nonstar=%llu\n",n,(L)total.visited,(L)total.small,total.best,(L)total.ties,total.best0,(L)total.ties0,(L)total.nonstar);assert(total.best<=Upp&&total.best0<=Upp);
}
