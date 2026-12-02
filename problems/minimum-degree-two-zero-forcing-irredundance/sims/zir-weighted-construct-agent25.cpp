// Exact small-instance checker for the weighted leaky-ZIr lower-bound proof.
// Input: n followed by n adjacency bitmasks, then disabled-vertex mask A.
// n<=20; the minimum edge subgraph search is exponential, for checking only.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return popcount(x);} int low(U x){return countr_zero(x);}
struct DSU{vector<int> p; DSU(int n):p(n){iota(p.begin(),p.end(),0);} int get(int x){return p[x]==x?x:p[x]=get(p[x]);} void join(int x,int y){p[get(x)]=get(y);}};
struct Path{int u,v;vector<int> l;};
struct Structure{
 int n;U A,P;vector<Path> paths;vector<vector<int>> cycles;vector<int> comp;
 vector<int> s,h,p,q,r,d,cluster;vector<U> verts;
 vector<array<int,3>> edges;vector<vector<int>> deficient;vector<bool> good,bad;
 Structure(const vector<U>& f,U a):n(f.size()),A(a),P(a),comp(n,-1){
  U used=0;for(int v=0;v<n;v++)if(!(A>>v&1)&&pc(f[v])>=3)P|=1u<<v;
  for(int v=0;v<n;v++)if(P>>v&1){for(U it=f[v];it;it&=it-1){int w=low(it);assert(!(P>>w&1));if(used>>w&1)continue;Path z{v,-1,{}};int last=v,cur=w;while(!(P>>cur&1)){assert(pc(f[cur])==2&&!(used>>cur&1));z.l.push_back(cur);used|=1u<<cur;int next=low(f[cur]&~(1u<<last));last=cur;cur=next;}z.v=cur;paths.push_back(z);}}
  U all=(1u<<n)-1;for(U it=all&~(P|used);it;it=all&~(P|used)){int v=low(it),cur=v,last=-1;vector<int> cyc;do{assert(!(P>>cur&1)&&pc(f[cur])==2&&!(used>>cur&1));cyc.push_back(cur);used|=1u<<cur;U next=f[cur];if(last>=0)next&=~(1u<<last);last=cur;cur=low(next);}while(cur!=v);cycles.push_back(cyc);}
  DSU u(n);for(auto& z:paths)if(z.l.size()==1)u.join(z.u,z.v);
  vector<int> idx(n,-1);int k=0;for(int v=0;v<n;v++)if(P>>v&1){int root=u.get(v);if(idx[root]<0)idx[root]=k++;comp[v]=idx[root];}
  s.assign(k,0);h=s;p=s;q=s;r=s;d=s;verts.assign(k,0);good.assign(k,false);bad=good;
  for(int v=0;v<n;v++)if(P>>v&1){int j=comp[v];s[j]++;h[j]+=!(A>>v&1);verts[j]|=1u<<v;}
  DSU K(k);for(auto& z:paths){int x=comp[z.u],y=comp[z.v],len=z.l.size();if(len==1){assert(x==y);p[x]++;}else if(len==2||len==4){if(x==y){if(len==2)q[x]++;else r[x]++;}else{K.join(x,y);edges.push_back({x,y,len/2});}}}
  for(int j=0;j<k;j++){d[j]=2*s[j]-h[j]-2*p[j]-q[j]-2*r[j];good[j]=p[j]==s[j]-1&&h[j]<=1&&!q[j]&&!r[j];bad[j]=p[j]==s[j]-1&&!h[j]&&q[j]==1&&!r[j];assert((d[j]>0)==(good[j]||bad[j]));}
  vector<vector<int>> comps(k);vector<int> weights(k);for(int j=0;j<k;j++)comps[K.get(j)].push_back(j);for(auto e:edges)weights[K.get(e[0])]+=e[2];
  cluster.assign(k,-1);for(int j=0;j<k;j++)if(!comps[j].empty()&&weights[j]==(int)comps[j].size()-1&&all_of(comps[j].begin(),comps[j].end(),[&](int c){return bad[c];})){int c=deficient.size();for(int x:comps[j])cluster[x]=c;deficient.push_back(comps[j]);}
 }
 pair<int,int> potential()const{int sz=0;for(auto& c:deficient)for(int j:c)sz+=s[j];return {(int)deficient.size(),sz};}
 U construct()const{
  int k=s.size();U gm=0;vector<U> adj(k,0);for(int j=0;j<k;j++)if(good[j])gm|=1u<<j;for(auto e:edges){adj[e[0]]|=1u<<e[1];adj[e[1]]|=1u<<e[0];}U best=0;for(U t=gm;;t=(t-1)&gm){if(pc(t)>pc(best)){bool ok=true;for(U it=t;it;it&=it-1)if(adj[low(it)]&t){ok=false;break;}if(ok)best=t;}if(!t)break;}
  U roots=0;for(auto& c:deficient)roots|=1u<<c.front();U active=best|roots,S=0;
  for(U it=best;it;it&=it-1)S|=verts[low(it)];
  for(auto& z:paths){int len=z.l.size(),u=comp[z.u],v=comp[z.v];if(len==1){if(!(best>>u&1))S|=1u<<z.l[0];}else if(len==2||len==4){if(len==2&&u==v&&(roots>>u&1)){S|=(1u<<z.l[0])|(1u<<z.l[1]);continue;}assert(!((active>>u&1)&&(active>>v&1)));bool reverse=(active>>u&1);for(int i=0;i<len;i+=2)S|=1u<<z.l[reverse?len-1-i:i];}else for(int i=1;i<len-1;i+=2)S|=1u<<z.l[i];}
  for(auto& c:cycles){for(int i=0;i<(int)c.size()/2;i++)S|=1u<<c[2*i];}
  return S;
 }
};
struct Solver{
 vector<U> H,F,best;U A;int n;pair<int,int> opt={1000,1000};long long nodes=0;
 Solver(vector<U> h,U a):H(h),F(h.size()),A(a),n(h.size()){}
 void add(int v,int w){F[v]|=1u<<w;F[w]|=1u<<v;}void del(int v,int w){F[v]&=~(1u<<w);F[w]&=~(1u<<v);}
 void dfs(int m,int ab){nodes++;int v=-1,choices=10000,need=0;for(int u=0;u<n;u++)if(!(A>>u&1)&&pc(F[u])<2){int d=2-pc(F[u]),r=pc(H[u]&~F[u]),c=d==1?r:r*(r-1)/2;need+=d;if(c<choices){choices=c;v=u;}}
  if(v<0){if(pair{m,ab}<opt){opt={m,ab};best=F;}return;}
  if(m+(need+1)/2>opt.first||m>opt.first||(m==opt.first&&ab>=opt.second))return;
  int d=2-pc(F[v]);U cand=H[v]&~F[v];if(d==1){for(U it=cand;it;it&=it-1){int w=low(it);add(v,w);dfs(m+1,ab+((A>>w)&1));del(v,w);}}else for(U it=cand;it;it&=it-1){int w=low(it);for(U jt=it&(it-1);jt;jt&=jt-1){int x=low(jt);add(v,w);add(v,x);dfs(m+2,ab+((A>>w)&1)+((A>>x)&1));del(v,w);del(v,x);}}
 }
 pair<U,int> solve(){dfs(0,0);assert(opt.first<1000);F=best;int exchanges=0;while(true){Structure st(F,A);auto p=st.potential();bool change=false;for(int v=0;v<n&&!change;v++)if(!(A>>v&1)&&pc(F[v])==2){for(U it=F[v]&A;it&&!change;it&=it-1){int w=low(it);for(U jt=H[v]&A&~F[v];jt;jt&=jt-1){int x=low(jt);del(v,w);add(v,x);Structure other(F,A);if(other.potential()<p){change=true;exchanges++;break;}del(v,x);add(v,w);}}}if(!change)break;}
  Structure st(F,A);for(auto& z:st.paths){int x=st.comp[z.u],y=st.comp[z.v];if(z.l.size()==1&&st.cluster[x]>=0)assert(H[z.l[0]]==F[z.l[0]]);if(z.l.size()==2&&x==y&&st.cluster[x]>=0){for(int v:z.l){assert((H[v]&~A)==(F[v]&~A));assert(!(H[v]&A&~st.verts[x]));}}}
  U S=st.construct();assert(3*pc(S)>=n+pc(A));for(U it=S;it;it&=it-1){U x=it&-it,C=S^x;while(true){U D=C;for(U jt=C&~A;jt;jt&=jt-1){U W=H[low(jt)]&~C;if(pc(W)==1)D|=W;}if(D==C)break;C=D;}assert(!(C&x));}return {S,exchanges};
 }
};
int main(){int n;long long cases=0,steps=0,nodes=0,clusters=0;while(cin>>n){vector<U> H(n);for(auto& x:H)cin>>x;U A;cin>>A;for(int v=0;v<n;v++)assert((A>>v&1)||pc(H[v])>=2);Solver sol(H,A);auto [S,e]=sol.solve();steps+=e;nodes+=sol.nodes;clusters+=Structure(sol.F,A).deficient.size();++cases;if(cases%10000==0)cerr<<"progress "<<cases<<endl;}
 cout<<"PASS cases="<<cases<<" exchanges="<<steps<<" deficient_clusters="<<clusters<<" exact_search_nodes="<<nodes<<endl;
}
