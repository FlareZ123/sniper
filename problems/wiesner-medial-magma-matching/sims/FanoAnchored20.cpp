#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <cstdint>
#include <chrono>
#include <cassert>
#include <functional>
#include <map>
#include <set>
#include <unordered_map>
#include <numeric>
#include <cstring>
using namespace std;
using H=array<int,7>;
const int G[7][7]={{8,2,2,0,0,0,0},{0,8,0,2,0,2,0},{0,0,8,2,0,0,2},{2,0,0,8,2,0,0},{0,2,0,0,8,0,2},{0,0,2,0,2,8,0},{2,0,0,0,0,2,8}};
int ov(const H&a,const H&b){int s=0;for(int z=0;z<7;z++)s+=min(a[z],b[z]);return s;}
int C2(int x){return x*(x-1)/2;}
struct R{H h;int sup=0,am=0,maskbits=0;array<int,7> mm{},minm{},maxm{},need{};array<uint8_t,128> maxU{};array<int,16> marks{},dem{};array<int,6>cost{};};
struct Sig{H m;int mask;array<int,7> mm;array<uint8_t,128> ms;};
vector<R>D[4];vector<Sig>sig;int allow[4]{};vector<array<int,32>>patterns;int sup[7],gsub[7][128];vector<int>subs[7];
void gen(int s,int z,int left,H&h){if(z<7){int cap=s>=2?9-s:15;for(int v=max(0,left-(6-z)*cap);v<=min(cap,left);v++){h[z]=v;gen(s,z+1,left-v,h);}return;}if(left)return;for(int b=0;b<7;b++){int v=s;for(int z=1;z<7;z++)v+=min(h[z],G[b][z]);if(v>9)return;}
 R r;r.h=h;r.cost.fill(9999);r.minm.fill(3);for(int z=0;z<7;z++)if(h[z])r.sup|=1<<z;bool any=false;
 for(const auto&m:sig){if(!(allow[s]>>m.mask&1))continue;bool ok=true;int W=0,ma=0,sm=0,t=0,am=0;for(int z=0;z<7;z++){int a=h[z]-m.m[z];if(a<0){ok=false;break;}W+=C2(a);ma=max(ma,a);sm+=m.m[z]>0;t+=m.m[z]==3;if(a)am|=1<<z;}if(!ok)continue;any=true;r.maskbits|=1<<m.mask;r.am|=am;for(int z=0;z<7;z++){r.mm[z]|=m.mm[z];r.minm[z]=min(r.minm[z],m.m[z]);r.maxm[z]=max(r.maxm[z],m.m[z]);}for(int U=1;U<128;U++)r.maxU[U]=max(r.maxU[U],m.ms[U]);int wd=W-ma+1;int vals[6]={W,wd,W+6*sm-t,wd+6*sm-t,W+5*sm-3*t,wd+5*sm-3*t};for(int c=0;c<6;c++)r.cost[c]=min(r.cost[c],vals[c]);}
 if(!any)return;for(int z=0;z<7;z++){r.need[z]=h[z]-r.maxm[z];for(int t=1;t<=h[z];t++){r.marks[t]|=1<<z;r.dem[t]+=h[z];}}D[s].push_back(r);}
bool adjacent(const R&a,const R&b){return (a.am&b.am)&&ov(a.h,b.h)<=9;}
using U=uint64_t;using Bits=vector<U>;
int pop(const Bits&x){int n=0;for(U v:x)n+=__builtin_popcountll(v);return n;}
int first(const Bits&x){for(int i=0;i<(int)x.size();i++)if(x[i])return 64*i+__builtin_ctzll(x[i]);return -1;}
void clear(Bits&x,int i){x[i/64]&=~(1ull<<(i%64));}
Bits inter(Bits x,const Bits&y){for(int i=0;i<(int)x.size();i++)x[i]&=y[i];return x;}
vector<const R*>a;int p,q,r=3;uint64_t rejs[12]{},totalNodes=0,leaf10=0,leaf12=0;

map<vector<int>,bool> cache;
bool graphical(vector<int> d){sort(d.rbegin(),d.rend());while(!d.empty()&&!d.back())d.pop_back();if(d.empty())return true;auto it=cache.find(d);if(it!=cache.end())return it->second;int k=d.size(),v=d[0];for(int l=0;l<=1;l++)if(v>=l)for(int mask=0;mask<(1<<(k-1));mask++)if(__builtin_popcount((unsigned)mask)==v-l){vector<int>e(d.begin()+1,d.end());bool ok=true;for(int j=0;j<k-1;j++)if(mask>>j&1){if(!e[j])ok=false;else e[j]--;}if(ok&&graphical(e))return cache[d]=true;}return cache[d]=false;}
void starMasks(){vector<int>U,V;for(int mask=0;mask<(1<<p);mask++){int n=__builtin_popcount((unsigned)mask);if(n==8)U.push_back(mask);if(n==2)V.push_back(mask);}set<array<int,32>>ps;for(int x:U)for(int y:V)for(int z:V){vector<int>d;array<int,32>cnt{};bool ok=true;int masks[12];for(int i=0;i<p;i++){int s=1+(i<q)+(i<r);int m=((x>>i)&1)+2*((y>>i)&1)+4*((z>>i)&1);int v=s-__builtin_popcount((unsigned)m);if(v<0){ok=false;break;}d.push_back(v);cnt[8*s+m]++;masks[i]=m;}if(!ok||!graphical(d))continue;cnt[0]=12-p;ps.insert(cnt);for(int i=0;i<p;i++)allow[1+(i<q)+(i<r)]|=1<<masks[i];}allow[0]=1;patterns.assign(ps.begin(),ps.end());cerr<<"mask patterns "<<patterns.size()<<" allow";for(int v:allow)cerr<<' '<<v;cerr<<'\n';}
bool maskmatch(){// Hall for each star layer; fixed pattern capacities count interchangeable masks.
 int req[4][256]{};for(auto u:a)req[u->h[0]][u->maskbits]++;
 // subset zeta transform: number of selected rows whose entire mask set lies in U.
 for(int s=0;s<4;s++)for(int b=0;b<8;b++)for(int U=0;U<256;U++)if(U>>b&1)req[s][U]+=req[s][U^(1<<b)];
 for(auto&c:patterns){bool ok=true;for(int s=0;s<4&&ok;s++){for(int U=allow[s];U;U=(U-1)&allow[s])if(req[s][U]){int cap=0;for(int b=0;b<8;b++)if(U>>b&1)cap+=c[8*s+b];if(req[s][U]>cap){ok=false;break;}}}if(ok)return true;}return false;
}
const int caps[7][16]={{12,12,5,3,0,0,0,0,0,0,0,0,0,0,0,0},{12,12,12,12,12,12,6,5,3,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,3,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,3,2,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,2,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,2,1,1,1,1,1,1,1},{12,12,12,12,12,12,6,5,3,2,1,1,1,1,1,1}};
const int off[6]={212,278,-112,-46,-42,24};
bool basic(){int d=a.size(),rem=12-d;int cnt[7][16]{},ac[7]{},mmlo[7]{},mmhi[7]{},cc[6]{},I=0;for(int i=0;i<d;i++){auto&v=*a[i];for(int j=0;j<i;j++)I+=ov(v.h,a[j]->h);for(int z=0;z<7;z++){ac[z]+=(v.am>>z&1);mmlo[z]+=v.minm[z];mmhi[z]+=v.maxm[z];for(int t=1;t<=v.h[z];t++)cnt[z][t]++;}for(int c=0;c<6;c++)cc[c]+=v.cost[c];}
 int upper=I+9*(66-C2(d));int floor=p==8?479:p==9?483:489;if(upper<floor){rejs[0]++;return false;}for(int c=0;c<6;c++)if(upper<off[c]+cc[c]){rejs[1]++;return false;}
 for(int z=0;z<7;z++){if(cnt[z][1]+rem<8||mmlo[z]>12||mmhi[z]+3*rem<12){rejs[2]++;return false;}for(int t=1;t<16;t++)if(cnt[z][t]>caps[z][t]){rejs[2]++;return false;}for(auto v:a)if(v->need[z]>ac[z]+rem){rejs[2]++;return false;}}
 for(int b=0;b<7;b++)for(int s:subs[b]){int k=rem;for(auto v:a)k+=bool(v->mm[b]&s);if(k<gsub[b][s]){rejs[3]++;return false;}}
 // Row-specific support Hall: each AA partner can supply only one color in a set U.
 for(auto u:a)for(int mask=u->sup;mask;mask=(mask-1)&u->sup){int dem=0,cap=((u->am&mask)?rem:0)+u->maxU[mask];for(int z=0;z<7;z++)if(mask>>z&1)dem+=u->h[z];for(auto v:a)cap+=bool(u->am&v->am&mask);if(dem>cap){rejs[4]++;return false;}}
 // Uniform threshold marks, with residual and literal mixed potentials.
 for(int t=5;t<=15;t++){int demand=0,cap=0;for(auto v:a){demand+=v->dem[t];cap+=(v->marks[t]&v->am)?1+rem:0;}if(!demand)continue;for(int i=0;i<d;i++)for(int j=0;j<i;j++){auto u=a[i],v=a[j];int s=u->am&v->am;cap+=(u->marks[t]&v->marks[t]&s)?2:bool((u->marks[t]|v->marks[t])&s);}
  int cheap=0,rm=0;for(int z=0;z<7;z++)cheap+=min(8,cnt[z][t])+2*min(2,cnt[z][t]);for(auto v:a)rm+=v->maxU[v->marks[t]];cheap=min(cheap,rm);if(demand>cap+cheap){rejs[5]++;return false;}if(demand>cap+cheap-3){int mix=0;for(int b=0;b<7;b++){int best=12;for(int s=sup[b];;s=(s-1)&sup[b]){int k=gsub[b][sup[b]^s];for(auto v:a)k+=bool(v->marks[t]&v->mm[b]&s);best=min(best,k);if(!s)break;}mix+=best;}if(demand>cap+mix){rejs[5]++;return false;}}}
 if(d>=q+2 && !maskmatch()){rejs[6]++;return false;}return true;}
// Greedy coloring bounds only; every target clique enumerated unless a proven basic cut fails.
struct Graph{vector<const R*> rows;vector<Bits>adj;Bits all;int n,W;Graph(vector<const R*>rs):rows(rs){n=rows.size();W=(n+63)/64;adj.assign(n,Bits(W));all.assign(W,0);for(int i=0;i<n;i++){all[i/64]|=1ull<<(i%64);for(int j=0;j<i;j++)if(adjacent(*rows[i],*rows[j])){adj[i][j/64]|=1ull<<(j%64);adj[j][i/64]|=1ull<<(i%64);}}}
 uint64_t nodes=0,cliques=0;
 void dfs(Bits P,int need,function<void()>f){nodes++;totalNodes++;if(!basic())return;if(need==0){cliques++;f();return;}if(pop(P)<need)return;vector<int>ord,col;Bits Q=P;for(int k=1;first(Q)>=0;k++){Bits R=Q;for(int v=first(R);v>=0;v=first(R)){ord.push_back(v);col.push_back(k);clear(Q,v);clear(R,v);for(int w=0;w<W;w++)R[w]&=~adj[v][w];}}for(int k=(int)ord.size()-1;k>=0;k--){if(col[k]<need)return;int v=ord[k];clear(P,v);a.push_back(rows[v]);dfs(inter(P,adj[v]),need-1,f);a.pop_back();}}};
int main(int argc,char**argv){p=argc>1?atoi(argv[1]):10;q=argc>2?atoi(argv[2]):4;r=argc>3?atoi(argv[3]):3;assert(8<=p&&p<=10&&0<=r&&r<=3&&r<=q&&q<=5&&p+q+r>=12);starMasks();if(patterns.empty()){cerr<<"infeasible star profile\n";return 0;}for(int b=0;b<7;b++){for(int z=0;z<7;z++)if(G[b][z])sup[b]|=1<<z;for(int m=sup[b];m;m=(m-1)&sup[b]){subs[b].push_back(m);for(int z=0;z<7;z++)if(m>>z&1)gsub[b][m]+=G[b][z];}}
 map<pair<int,H>,array<int,7>>sm;H h{};array<int,7>m{};auto genm=[&](auto&&self,int b)->void{if(b==7){int mask=(m[0]==0)+2*(m[3]==0)+4*(m[6]==0);auto&v=sm[{mask,h}];for(int j=0;j<7;j++)v[j]|=1<<m[j];return;}for(int z=0;z<7;z++)if(G[b][z]){h[z]++;m[b]=z;self(self,b+1);h[z]--;}};genm(genm,0);for(auto&[key,mm]:sm){auto [mask,m]=key;Sig s{};s.m=m;s.mask=mask;s.mm=mm;for(int U=1;U<128;U++)s.ms[U]=s.ms[U&(U-1)]+m[__builtin_ctz((unsigned)U)];sig.push_back(s);}for(int s=0;s<4;s++){H h{};h[0]=s;gen(s,1,19-s,h);cerr<<"D"<<s<<' '<<D[s].size()<<'\n';}assert(D[0].size()==16321);uint64_t anchor=0;auto compat=[&](const R&h){for(auto x:a)if(!adjacent(h,*x))return false;return true;};auto start=chrono::steady_clock::now();auto run=[&](){anchor++;if(!basic())return;vector<const R*> c,d;for(auto&v:D[1])if(compat(v))c.push_back(&v);for(auto&v:D[0])if(compat(v))d.push_back(&v);Graph C(c);C.dfs(C.all,p-q,[&](){leaf10++;vector<const R*>v;for(auto j:d)if(compat(*j))v.push_back(j);Graph E(v);E.dfs(E.all,12-p,[&](){leaf12++;for(auto h:a){for(int z:h->h)cout<<z<<' ';cout<<'\n';}cout<<'\n';});});if(anchor%100==0||C.cliques||anchor<10)cerr<<"anchor "<<anchor<<" cand "<<c.size()<<' '<<d.size()<<" selected "<<C.cliques<<" total nodes "<<totalNodes<<" leaves "<<leaf10<<' '<<leaf12<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';};vector<const R*>v3;for(auto&v:D[3])v3.push_back(&v);Graph A3(v3);A3.dfs(A3.all,r,[&](){vector<const R*>v2;for(auto&v:D[2])if(compat(v))v2.push_back(&v);Graph A2(v2);A2.dfs(A2.all,q-r,run);});cerr<<"FINAL "<<p<<' '<<q<<' '<<r<<" anchors "<<anchor<<" nodes "<<totalNodes<<" leaves "<<leaf10<<' '<<leaf12<<" rejections";for(auto n:rejs)cerr<<' '<<n;cerr<<'\n';}
