// Exact finite fringe and distance-avoidance counts for HAMP Conjecture 4.3.
// C++17; unsigned 128-bit counts, 64-bit masks; all used orders <=63.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using U = uint64_t;
using C = unsigned __int128;
using I = __int128;
int pc(U x) { return __builtin_popcountll(x); }
int low(U x) { assert(x); return __builtin_ctzll(x); }
U full(int n) { assert(0 <= n && n < 64); return (U(1)<<n)-1; }
std::string dec(C x) { if (!x) return "0"; std::string s; while (x) {s=char('0'+x%10)+s;x/=10;}return s; }

// Number of independent sets of the induced graph on available vertices.
// Edges have one or two specified positive distances; distance 0 means no edge.
struct IS {
  int n,d,e; std::vector<U> adj; std::unordered_map<U,C> memo;
  C fib[70],p3[70];
  IS(int N,int D,int E):n(N),d(D),e(E),adj(n,0) {
    assert(n<64 && 0<=d && d<n && 0<=e && e<n);
    fib[0]=0;fib[1]=1;p3[0]=1;
    for(int i=1;i<70;i++){p3[i]=p3[i-1]*3;if(i>=2)fib[i]=fib[i-1]+fib[i-2];}
    for(int i=0;i<n;i++)for(int x:{d,e})if(x&&i+x<n){adj[i]|=U(1)<<(i+x);adj[i+x]|=U(1)<<i;}
  }
  C count(U a) {
    if(!a)return 1;
    if(!d&&!e)return C(1)<<pc(a);
    // One-distance graph: matching or disjoint runs of a residue-class path.
    if(!e&&2*d>=n){int ed=pc(a&(a>>d));return p3[ed]<<(pc(a)-2*ed);}
    if(!e){C prod=1;U start=a&~(a<<d);while(start){int i=low(start);start&=start-1;int len=1;for(int j=i+d;j<n&&(a>>j&1);j+=d)len++;prod*=fib[len+2];}return prod;}
    auto it=memo.find(a);if(it!=memo.end())return it->second;
    U rem=a;C prod=1;
    while(rem){
      U v=rem&-rem,cc=v,front=v;
      while(front){int i=low(front);front&=front-1;U add=adj[i]&rem&~cc;cc|=add;front|=add;}
      rem^=cc;
      if(cc!=a){prod*=count(cc);continue;}
      int deg=-1,vmax=-1,ones=0;
      for(U q=cc;q;q&=q-1){int i=low(q),z=pc(adj[i]&cc);ones+=z==1;if(z>deg){deg=z;vmax=i;}}
      C ans;int size=pc(cc);
      if(deg==0)ans=2;
      else if(deg<=2)ans=ones?fib[size+2]:fib[size-1]+fib[size+1];
      else {U b=cc&~(U(1)<<vmax);ans=count(b)+count(b&~adj[vmax]);}
      if(memo.size()<2000000)memo.emplace(cc,ans);
      return ans;
    }
    if(memo.size()<2000000)memo.emplace(a,prod);
    return prod;
  }
};

// T_m = number of absent sums 0,...,m-1 of the two m-site fringes.
// Count exactly T_m=j (0<=j<=k), among independent sets of the distance graph.
struct Fringe {
  IS g;int n,m,k;U mask;std::array<C,4> counts{};
  Fringe(int N,int M,int K,int d,int e):g(N,d,e),n(N),m(M),k(K),mask(full(M)){assert(2*m<=n&&0<=k&&k<=3);}
  void rec(int t,int miss,U A,U B,U cov,U avail) {
    if(miss>k)return;
    U future=mask&(~U(0)<<t);
    // Past sums cannot be changed by later bits. If every future sum is
    // already represented, all remaining independent completions have this T.
    if(t==m||(cov&future)==future){counts[miss]+=g.count(avail);return;}
    U l=U(1)<<t,r=U(1)<<(n-1-t);bool al=avail&l,ar=avail&r;
    U av=avail&~(l|r);
    auto missing=[t](U cv){return int((cv>>t&1)==0);};
    rec(t+1,miss+missing(cov),A,B,cov,av);
    if(al){U cv=cov|(B<<t);rec(t+1,miss+missing(cv),A|l,B,cv,av&~g.adj[t]);}
    if(ar){U cv=cov|(A<<t);rec(t+1,miss+missing(cv),A,B|l,cv,av&~g.adj[n-1-t]);}
    if(al&&ar&&!(g.adj[t]&r)){
      U cv=cov|((A|l)<<t)|(B<<t);
      rec(t+1,miss+missing(cv),A|l,B|l,cv,av&~(g.adj[t]|g.adj[n-1-t]));
    }
  }
  void run(){rec(0,0,0,0,0,full(n));}
};

// Independent, direct small-instance check, with no pruning and literal
// difference tests. Validates all graph counts and filtered counts in range.
void selftest(){
  uint64_t tests=0;
  for(int n=2;n<=12;n++)for(int d=0;d<n;d++)for(int e=0;e<n;e++){
    if(e && (!d||e<=d))continue;
    IS g(n,d,e);C total=0;
    std::vector<std::array<C,4>> hist(n/2+1);
    for(U s=0;s<=full(n);s++){
      if((d&&(s&(s>>d)))||(e&&(s&(s>>e))))continue;
      total++;
      int t=0;for(int m=1;m<=n/2;m++){t+=((s&(s>>(n-m)))==0);if(t<=3)hist[m][t]++;}
    }
    assert(g.count(full(n))==total);
    for(int m=1;m<=n/2;m++){Fringe f(n,m,3,d,e);f.run();assert(f.counts==hist[m]);tests++;}
  }
  std::cout<<"selftest "<<tests<<"\n";
}
void print_counts(const std::array<C,4>& a){for(C x:a)std::cout<<" "<<dec(x);}

// Exact weighted count for Bernoulli(1/3) independent fringes.
// Each present bit has integer weight 1, each absent bit weight 2.
struct Weighted {
  int q;U mask;C p3[64];std::array<C,4> counts{};
  Weighted(int Q):q(Q),mask(full(Q)){assert(q<=15);p3[0]=1;for(int i=1;i<64;i++)p3[i]=3*p3[i-1];}
  void rec(int t,int miss,U A,U B,U cov,C w){
    if(miss>2)return;
    U future=mask&(~U(0)<<t);
    if(t==q||(cov&future)==future){counts[miss]+=w*p3[2*(q-t)];return;}
    U l=U(1)<<t;
    auto add=[&](U a,U b,U cv,C mult){rec(t+1,miss+int((cv>>t&1)==0),a,b,cv,w*mult);};
    add(A,B,cov,4);add(A|l,B,cov|(B<<t),2);add(A,B|l,cov|(A<<t),2);add(A|l,B|l,cov|((A|l)<<t)|(B<<t),1);
  }
  void run(){rec(0,0,0,0,0,1);}
};
int main(int argc,char**argv){
  if(argc==2&&std::string(argv[1])=="selftest"){selftest();return 0;}
  assert(argc>=3);std::string mode=argv[1];int n=std::atoi(argv[2]);
  if(mode=="base"){assert(n==18);Fringe f(2*n,n,3,0,0);f.run();std::cout<<"base "<<n;print_counts(f.counts);std::cout<<"\n";return 0;}
  if(mode=="weight"){Weighted w(n);w.run();std::cout<<"weight "<<n;print_counts(w.counts);std::cout<<"\n";return 0;}
  assert(argc==5);int m=std::atoi(argv[3]),q=std::atoi(argv[4]);
  assert(0<q&&q<=m&&2*m<=n&&n<=63);
  if(mode=="single"){
    std::array<C,4> sum{};C all=0;
    for(int d=1;d<n-m;d++){Fringe f(n,q,2,d,0);f.run();for(int j=0;j<=2;j++)sum[j]+=f.counts[j];all+=f.g.count(full(n));}
    std::cout<<"single "<<n<<" "<<m<<" "<<q;print_counts(sum);std::cout<<" "<<dec(all)<<"\n";return 0;
  }
  if(mode=="pair"){
    C sum=0;
    for(int d=1;d<n-m;d++)for(int e=d+1;e<n-m;e++){
      Fringe f(n,q,1,d,e);f.run();sum+=f.counts[1]+(q<m?f.counts[0]:0);
    }
    // When q=m this counts T_m=1 exactly; otherwise T_q<=1 is a superset.
    std::cout<<"pair "<<n<<" "<<m<<" "<<q<<" "<<dec(sum)<<"\n";return 0;
  }
  return 2;
}
