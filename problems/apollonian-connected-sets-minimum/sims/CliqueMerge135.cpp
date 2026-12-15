// Exact all-length rooted-signature certificate. No floating-point arithmetic.
// A certificate consists of an output rank orientation for each region and
// nonnegative mixed D/A-basis upper sums, checked by exact integral max flow.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <string>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int L=40;
struct Poly {
  array<I,L> c{}; int deg=0;
  Poly(I v=0){c[0]=v;}
  void trim(){while(deg&&!c[deg])--deg;}
};
Poly operator+(const Poly&a,const Poly&b){Poly r;r.deg=max(a.deg,b.deg);for(int i=0;i<=r.deg;i++)r.c[i]=a.c[i]+b.c[i];r.trim();return r;}
Poly operator-(const Poly&a,const Poly&b){Poly r;r.deg=max(a.deg,b.deg);for(int i=0;i<=r.deg;i++)r.c[i]=a.c[i]-b.c[i];r.trim();return r;}
Poly operator*(const Poly&a,const Poly&b){Poly r;assert(a.deg+b.deg<L);r.deg=a.deg+b.deg;for(int i=0;i<=a.deg;i++)if(a.c[i])for(int j=0;j<=b.deg;j++)r.c[i+j]+=a.c[i]*b.c[j];r.trim();return r;}
Poly X(const Poly&a){Poly r;assert(a.deg+1<L);r.deg=a.deg+1;for(int i=0;i<=a.deg;i++)r.c[i+1]=a.c[i];r.trim();return r;}
struct Flow {
  struct Edge{int v,rev;I cap;};
  vector<vector<Edge>> g;vector<int> level,cur;int sink;
  explicit Flow(int n):g(n),level(n),cur(n),sink(n-1){}
  void add(int u,int v,I c){g[u].push_back({v,(int)g[v].size(),c});g[v].push_back({u,(int)g[u].size()-1,0});}
  bool bfs(){fill(level.begin(),level.end(),-1);queue<int>q;q.push(0);level[0]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap&&level[e.v]<0)level[e.v]=level[u]+1,q.push(e.v);}return level[sink]>=0;}
  I dfs(int u,I f){if(u==sink)return f;for(int&i=cur[u];i<(int)g[u].size();i++){auto&e=g[u][i];if(e.cap&&level[e.v]==level[u]+1){I d=dfs(e.v,min(f,e.cap));if(d){e.cap-=d;g[e.v][e.rev].cap+=d;return d;}}}return 0;}
  I run(I need){I ans=0;while(ans<need&&bfs()){fill(cur.begin(),cur.end(),0);while(I d=dfs(0,need-ans)){ans+=d;if(ans==need)return ans;}}return ans;}
};
// Hall/closure criterion: negative mask s can draw positive mass only from
// supersets t. Saturation is equivalent to all upward-closed sums >=0.
bool upper(const vector<I>&v){I demand=0,supply=0;vector<int> neg,pos;for(int s=1;s<(int)v.size();s++){if(v[s]<0)demand-=v[s],neg.push_back(s);if(v[s]>0)supply+=v[s],pos.push_back(s);}if(!demand)return true;if(supply<demand)return false;
  Flow f((int)v.size()+1);int sink=v.size();for(int s:neg){I cap=0;for(int t:pos)if((s&t)==s){cap+=v[t];f.add(s,t,demand);}if(cap<-v[s])return false;f.add(0,s,-v[s]);}for(int t:pos)f.add(t,sink,v[t]);return f.run(demand)==demand;
}
using V=vector<Poly>;
struct Check {
  int k,M,N,P;vector<vector<int>> perms,rk,ret;vector<int> pc;
  vector<V> a;map<pair<int,vector<int>>,V> cache;
  explicit Check(int K):k(K),M(1<<k),N(2*M),pc(N),a(2*k+8,V(k+1)){
    vector<int> p(k);iota(p.begin(),p.end(),1);do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));P=perms.size();
    rk.assign(P,vector<int>(M));for(int q=0;q<P;q++)for(int s=0;s<M;s++)for(int i=0;i<k;i++)if(s>>i&1)rk[q][s]=max(rk[q][s],perms[q][i]);
    ret.assign(k+1,vector<int>(N));for(int d=0;d<=k;d++)for(int s=0;s<N;s++){int j=0;for(int i=0;i<=k;i++)if(i!=d)ret[d][s]|=((s>>i)&1)<<j++;}
    for(int s=0;s<N;s++)pc[s]=__builtin_popcount((unsigned)s);
    for(int j=0;j<=k;j++)a[0][j]=Poly(1);
    for(int n=1;n<(int)a.size();n++){a[n][0]=Poly(1);auto x=X(a[n-1][k]);for(int j=1;j<=k;j++)a[n][j]=a[n-1][j-1]+x;}
  }
  // Operator 0..k: value at start, then consecutive first differences.
  // Operator k+1..2k+1: k values, then the affine recurrence residual.
  V target(int n,vector<int> ops){sort(ops.begin(),ops.end());auto key=make_pair(n,ops);auto it=cache.find(key);if(it!=cache.end())return it->second;V v;
    if(ops.empty()){assert(n>=0&&n<(int)a.size());v=a[n];}
    else{int o=ops.back();ops.pop_back();if(o<=k){v=target(n+o,ops);if(o){auto b=target(n+o-1,ops);for(int i=0;i<=k;i++)v[i]=v[i]-b[i];}}
      else if(o<2*k+1)v=target(n+o-k-1,ops);
      else{v=target(n+k,ops);for(int j=0;j<k;j++){auto b=target(n+j,ops);for(int i=0;i<=k;i++)v[i]=v[i]-X(b[i]);}}}
    cache.emplace(key,v);return v;
  }
  bool dominates(const V&lhs,const V&rhs,int missing,int p){int size=lhs.size(),maxd=0;vector<int> r(size);for(int s=1;s<size;s++){r[s]=rk[p][missing<0?s:ret[missing][s]];maxd=max(maxd,max(lhs[s].deg,rhs[r[s]].deg)+pc[s]);}
    for(int t=1;t<=maxd;t++){vector<I> v(size);for(int s=1;s<size;s++)if(t>=pc[s])v[s]=lhs[s].c[t-pc[s]]-rhs[r[s]].c[t-pc[s]];if(!upper(v))return false;}return true;
  }
  I eval(const Poly&p){return accumulate(p.c.begin(),p.c.begin()+p.deg+1,I(0));}
  bool strict(const V&lhs,const V&rhs,int missing,int p,int mode){I total=0;vector<I> v(lhs.size());for(int s=1;s<(int)lhs.size();s++){v[s]=eval(lhs[s])-eval(rhs[rk[p][missing<0?s:ret[missing][s]]]);total+=v[s];}if(mode==0)return total>0;if(mode==1){for(int w=2;w<=k;w++)if(total-v[1<<w]<=0)return false;}return true;}
  // Modes: 0 parallel on k-clique, 1 distinct-face merge on (k+1)-clique,
  // 2 one-child simplex (the sole child omits parent vertex 0; center bit k).
  // r,t are positive fixed lengths or negative starts of unbounded regions.
  bool rectangle(int mode,int p,int q,int r,int t,int bits){vector<pair<int,int>> cand;for(int d=0;d<(mode==1?2:1);d++)for(int j=0;j<P;j++)cand.push_back({mode==1?d:-1,j});
    for(int i=0;i<(r<0?k+1:1);i++)for(int j=0;j<(t<0?k+1:1);j++){
      int op1=i+(bits&1?k+1:0),op2=j+(bits&2?k+1:0);vector<int> ops;if(r<0)ops.push_back(op1);if(t<0)ops.push_back(op2);
      auto b=target(abs(r),r<0?vector<int>{op1}:vector<int>{});auto c=target(abs(t),t<0?vector<int>{op2}:vector<int>{});auto z=target(abs(r)+abs(t)+(mode==2),ops);
      V lhs(mode==1?N:M);for(int s=1;s<(int)lhs.size();s++){
        if(mode==0)lhs[s]=b[rk[p][s]]*c[rk[q][s]];
        if(mode==1)lhs[s]=b[rk[p][ret[0][s]]]*c[rk[q][ret[1][s]]];
        if(mode==2)lhs[s]=b[rk[p][ret[0][s]]]+X(b[rk[p][ret[0][s|(1<<k)]]]);
      }
      bool value=(r>=0||((bits&1)?i<k:i==0))&&(t>=0||((bits&2)?j<k:j==0));
      vector<pair<int,int>> next;for(auto [d,h]:cand)if(dominates(lhs,z,d,h)&&(!value||mode==2||strict(lhs,z,d,h,mode)))next.push_back({d,h});cand=move(next);if(cand.empty())return false;
    }return true;
  }
  bool choose(int mode,int p,int q,int r,int t){for(int bits=0;bits<4;bits++){if((r>=0&&(bits&1))||(t>=0&&(bits&2)))continue;if(rectangle(mode,p,q,r,t,bits))return true;}return false;}
  int prove(int mode,int p,int q){int t=mode==2?0:-1;if(choose(mode,p,q,-1,t))return 1;
    if(mode==2)return choose(mode,p,q,1,0)&&choose(mode,p,q,-2,0)?2:0;
    for(int threshold=2;threshold<=3;threshold++){bool ok=true;for(int r=1;r<=threshold&&ok;r++)for(int s=1;s<=threshold;s++)if(!choose(mode,p,q,r==threshold?-r:r,s==threshold?-s:s)){ok=false;break;}if(ok)return threshold;}
    return 0;
  }
  // Canonical first orientation: special coordinate (0 for distinct-face,
  // k-1 for one-child) has rank rank; all other ranks increase.
  int canon(int special,int rank){vector<int> p(k);p[special]=rank;int j=1;for(int i=0;i<k;i++)if(i!=special){if(j==rank)j++;p[i]=j++;}auto it=lower_bound(perms.begin(),perms.end(),p);assert(it!=perms.end()&&*it==p);return it-perms.begin();}
  bool run(bool full){for(int mode=0;mode<3;mode++){int unsplit=0,split=0,split3=0,processed=0;vector<int> first;if(full){for(int p=0;p<P;p++)first.push_back(p);}else if(mode==0)first.push_back(0);else for(int r=1;r<=k;r++)first.push_back(canon(mode==1?0:k-1,r));
      for(int p:first)for(int q=0;q<(mode==2?1:P);q++){int z=prove(mode,p,q);if(!z){cout<<"FAIL k="<<k<<" mode="<<mode<<" p="<<p<<" q="<<q<<endl;return false;}processed++;unsplit+=(z==1);split+=(z==2);split3+=(z==3);}
      int expected=(full?P:mode==0?1:k)*(mode==2?1:P);assert(processed==expected);cout<<"PASS k="<<k<<" mode="<<mode<<" cases="<<processed<<" unsplit="<<unsplit<<" split2="<<split<<" split3="<<split3<<endl;
    }return true;}
};
int main(int argc,char**argv){int k=argc>1?stoi(argv[1]):4;bool full=argc>2&&string(argv[2])=="full";assert(k>=2&&k<=6);Check c(k);return c.run(full)?0:1;}
