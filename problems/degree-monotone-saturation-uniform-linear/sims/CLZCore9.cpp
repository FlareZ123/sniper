#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using W=uint64_t;
int pc(U x){return __builtin_popcount(x);}int lo(U x){return __builtin_ctz(x);}U bit(int x){return U(1)<<x;}
struct Edge{int u,v;};
struct HPath{U mask;array<uint8_t,20> pos;int x,y;};
struct Census{
 int n,m;vector<U>a;unordered_set<string> seen;W labeled=0,cores=0;array<W,5> total{};
 Census(int n):n(n),m(3*n/2),a(n){}
 string key(const vector<int>& order){array<int,20> inv{};for(int i=0;i<n;++i)inv[order[i]]=i;string s;for(int v:order){U x=0;for(U r=a[v];r;r&=r-1)x|=bit(inv[lo(r)]);for(int i=0;i<(n+7)/8;++i)s.push_back(char(x>>(8*i)));}return s;}
 void orbit_rec(vector<int>&o,U used,int i){if(i==n){seen.insert(key(o));return;}U r=a[o[i]]&~used;vector<int> add;for(U q=r;q;q&=q-1)add.push_back(lo(q));do{o.insert(o.end(),add.begin(),add.end());orbit_rec(o,used|r,i+1);o.resize(o.size()-add.size());}while(next_permutation(add.begin(),add.end()));}
 void orbit(){for(int root=0;root<n;++root){vector<int>o{root};orbit_rec(o,bit(root),0);}}
 void edge(int i,int j){a[i]^=bit(j);a[j]^=bit(i);}
 void gen(int i,int k){if(i==n){assert(k==n);++labeled;vector<int>o(n);iota(o.begin(),o.end(),0);if(seen.count(key(o)))return;++cores;orbit();auto c=check();for(int j=0;j<5;++j)total[j]+=c[j];if(c[4]){cerr<<"SURVIVOR n="<<n<<" core="<<cores<<"\n";for(int u=0;u<n;++u)for(U r=a[u]&~((bit(u+1))-1);r;r&=r-1)cerr<<u<<","<<lo(r)<<" ";cerr<<"\n";}if(cores%20==0)cerr<<"progress "<<n<<" "<<cores<<" marked="<<total[0]<<" candidate="<<total[2]<<" surgery survivors="<<total[3]<<"\n";return;}if(i>=k)return;int d=3-pc(a[i]);vector<int>v;for(int j=i+1;j<k;++j)if(pc(a[j])<3&&!(a[i]&bit(j))&&!(a[i]&a[j]))v.push_back(j);function<void(int,int,vector<int>&)> choose=[&](int from,int left,vector<int>&J){if(!left){int add=d-int(J.size());if(add<0||k+add>n)return;for(int j:J)edge(i,j);for(int j=k;j<k+add;++j)edge(i,j);gen(i+1,k+add);for(int j:J)edge(i,j);for(int j=k;j<k+add;++j)edge(i,j);return;}for(int t=from;t+left<=int(v.size());++t){bool ok=true;for(int j:J)if(a[j]&bit(v[t]))ok=false;if(ok){J.push_back(v[t]);choose(t+1,left-1,J);J.pop_back();}}};vector<int>J;for(int r=max(0,d-(n-k));r<=min(d,int(v.size()));++r)choose(0,r,J);}
 array<W,5> check(){
  vector<Edge>E;int id[20][20];for(auto& row:id)fill(begin(row),end(row),-1);for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)if(a[u]&bit(v)){id[u][v]=id[v][u]=E.size();E.push_back({u,v});}assert(int(E.size())==m);
  vector<pair<int,U>> cycles;vector<int>p;
  function<void(int,U,U)> cyc=[&](int s,U used,U em){int v=p.back();if(p.size()>=4&&(a[v]&bit(s))&&p[1]<v)cycles.push_back({7-int(p.size()),em|bit(id[v][s])});if(p.size()==6)return;for(U r=a[v]&~used&~(bit(s+1)-1);r;r&=r-1){int w=lo(r);p.push_back(w);cyc(s,used|bit(w),em|bit(id[v][w]));p.pop_back();}};
  for(int s=0;s<n;++s){p={s};cyc(s,bit(s),0);}
  vector<U> basecompat(m);vector<vector<vector<U>>> bad2(m,vector<vector<U>>(m));
  for(int i=0;i<m;++i)for(int j=i+1;j<m;++j){auto e=E[i],f=E[j];U X=bit(e.u)|bit(e.v),Y=bit(f.u)|bit(f.v);if(X&Y||(a[e.u]|a[e.v])&Y)continue;basecompat[i]|=bit(j);basecompat[j]|=bit(i);for(int x:{e.u,e.v})for(int y:{f.u,f.v})for(U r=a[x]&a[y];r;r&=r-1){int z=lo(r);U M=bit(id[x][z])|bit(id[y][z]);bad2[i][j].push_back(M);bad2[j][i].push_back(M);}}
  // Generate exactly the masks of eight marked edges satisfying the weighted short-cycle inequalities.
  unordered_set<U> visited,markset;U all=bit(m)-1;
  function<void(U,int,function<void(U)>)> comb=[&](U R,int k,function<void(U)> emit){if(!k){emit(0);return;}while(pc(R)>=k){U b=R&-R;R^=b;comb(R,k-1,[&](U S){emit(S|b);});}};
  function<void(U)> mark=[&](U M){if(!visited.insert(M).second)return;int k=pc(M);if(k>8)return;int need=0,best=10000;U avail=0;for(auto [d,S]:cycles){int t=d-pc(M&S);if(t<=0)continue;if(k+t>8)return;U R=S&~M;int z=pc(R),c=1;for(int j=1;j<=t;++j)c=c*(z-j+1)/j;if(c<best){best=c;need=t;avail=R;}}if(!need)comb(all^M,8-k,[&](U S){markset.insert(M|S);});else comb(avail,need,[&](U S){mark(M|S);});};mark(0);
  array<W,5> count{};count[0]=markset.size();if(markset.empty())return count;
  vector<HPath> hp;array<uint8_t,20> pos{};
  function<void(int,int,U,U,int)> path=[&](int s,int v,U used,U em,int depth){pos[v]=depth;if(depth==n-1){if(s<v)hp.push_back({em,pos,s,v});return;}for(U r=a[v]&~used;r;r&=r-1){int w=lo(r);path(s,w,used|bit(w),em|bit(id[v][w]),depth+1);}};for(int s=0;s<n;++s)path(s,s,bit(s),0,0);
  vector<array<int,4>> cross(m*m); // unused; retained for clear pair indexing
  for(U M:markset){
   vector<U> compat(m),omit(m);vector<vector<const HPath*>> witness(m*m);vector<int> ms;for(U r=M;r;r&=r-1)ms.push_back(lo(r));
   for(int i:ms)for(U r=basecompat[i]&M;r;r&=r-1){int j=lo(r);bool ok=true;for(U Q:bad2[i][j])if(!(Q&M)){ok=false;break;}if(ok)compat[i]|=bit(j);}
   for(const HPath&H:hp){U miss=M&~H.mask;if(pc(miss)!=2)continue;int i=lo(miss),j=lo(miss&(miss-1));auto e=E[i],f=E[j];auto has=[](Edge e,int x){return e.u==x||e.v==x;};if(!((has(e,H.x)&&has(f,H.y))||(has(e,H.y)&&has(f,H.x))))continue;omit[i]|=bit(j);omit[j]|=bit(i);witness[i*m+j].push_back(&H);witness[j*m+i].push_back(&H);}
   vector<pair<int,int>> groups;
   function<void(U)> parts=[&](U R){if(R){int i=lo(R);R^=bit(i);for(U q=R&basecompat[i];q;q&=q-1){int j=lo(q);bool ok=true;for(auto [u,v]:groups)if(!((omit[i]|omit[j])&(bit(u)|bit(v)))){ok=false;break;}if(ok){groups.push_back({i,j});parts(R^bit(j));groups.pop_back();}}return;}++count[1];for(auto [i,j]:groups)if(!(compat[i]&bit(j)))return;++count[2];
    // Any one favorable switch is sufficient to construct a forbidden through pairing.
    for(int i=0;i<4;++i)for(int j=i+1;j<4;++j){vector<int> rest;for(int k=0;k<4;++k)if(k!=i&&k!=j)rest.push_back(k);auto [a0,a1]=groups[i];auto[b0,b1]=groups[j];auto[c0,c1]=groups[rest[0]];auto[d0,d1]=groups[rest[1]];
     for(int aa:{a0,a1})for(int bb:{b0,b1})for(const HPath*H:witness[aa*m+bb])for(int cc:{c0,c1})for(int dd:{d0,d1}){Edge e=E[cc],f=E[dd];auto orient=[&](Edge &e){if(H->pos[e.u]>H->pos[e.v])swap(e.u,e.v);};orient(e);orient(f);if(H->pos[e.u]>H->pos[f.u])swap(e,f);for(int x:{e.u,e.v})for(int y:{f.u,f.v})if(!(x==e.v&&y==f.u)&&id[x][y]>=0&&!((M|H->mask)&bit(id[x][y])))return;}}
    ++count[3];
    // A direct projected two-path forest search for residuals. Every omitted mark
    // is used as a half-edge to a port, and every retained mark is a full edge.
    // A forest with n-2 edges, max degree 2, no cycle, and degree deficits
    // assigned to the four omitted marks gives a literal through pairing.
    for(int a0:{groups[0].first,groups[0].second})for(int a1:{groups[1].first,groups[1].second})for(int a2:{groups[2].first,groups[2].second})for(int a3:{groups[3].first,groups[3].second}){
     array<int,4> O{a0,a1,a2,a3};U om=bit(a0)|bit(a1)|bit(a2)|bit(a3),need=M^om;bool found=false;comb(all&~M,n-6,[&](U extra){if(found)return;U F=need|extra;array<int,20> deg{},parent{};iota(parent.begin(),parent.end(),0);auto root=[&](int v){while(parent[v]!=v)v=parent[v];return v;};for(U r=F;r;r&=r-1){auto e=E[lo(r)];if(++deg[e.u]>2||++deg[e.v]>2)return;int x=root(e.u),y=root(e.v);if(x==y)return;parent[x]=y;}function<bool(int)> assign=[&](int t){if(t==4)return true;auto e=E[O[t]];for(int v:{e.u,e.v})if(deg[v]<2){++deg[v];if(assign(t+1))return true;--deg[v];}return false;};if(assign(0))found=true;});if(found)return;}
    ++count[4];cerr<<"residual core "<<n<<" mark "<<M<<" groups";for(auto [i,j]:groups)cerr<<" "<<i<<","<<j;cerr<<"\n";
   };parts(M);
  }
  return count;
 }
 void run(){gen(0,1);cout<<"n="<<n<<" bfs="<<labeled<<" cores="<<cores<<" orbit="<<seen.size()<<" counts";for(W x:total)cout<<" "<<x;cout<<"\n";assert(labeled==seen.size());}
};
int main(int argc,char**argv){for(int i=1;i<argc;++i){int n=stoi(argv[i]);assert(n>=8&&n<=20&&n%2==0);Census(n).run();}}
