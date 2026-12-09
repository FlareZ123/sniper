// Exact high-triangle/two-high-pair embedding search with primal/dual coverage pruning.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=array<uint64_t,4>;using Basis=array<uint8_t,4>;using Domains=array<vector<int>,21>;using Transform=array<uint8_t,256>;
struct Hash{size_t operator()(const Mask&m)const{uint64_t h=0x9e3779b97f4a7c15ull;for(auto x:m){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;h^=x^(x>>31);h=(h<<17)|(h>>47);}return h;}};
struct Space{Basis b;Mask m,dual;};vector<Space>all;unordered_map<Mask,int,Hash> lookup;vector<Transform> group;
Mask space_mask(Basis b){Mask m{};for(int z=1;z<16;z++){int x=0;for(int j=0;j<4;j++)if(z>>j&1)x^=b[j];m[x>>6]|=1ull<<(x&63);}return m;}
Mask dual_mask(Basis b){unsigned p=0;for(int x:b)p|=1u<<countr_zero((unsigned)x);Basis d{};int k=0;for(int j=0;j<8;j++)if(!(p>>j&1)){int x=1<<j;for(int r:b)if(r>>j&1)x|=1<<countr_zero((unsigned)r);d[k++]=x;}assert(k==4);return space_mask(d);}
int id(Basis b){return lookup.at(space_mask(b));}
int count_inter(int a,int b){auto&x=all[a].m;auto&y=all[b].m;return popcount(x[0]&y[0])+popcount(x[1]&y[1])+popcount(x[2]&y[2])+popcount(x[3]&y[3]);}
uint16_t rel[21][21]{}; // bit position = intersection point count 0,1,3,7
bool compat(int i,int a,int j,int b){auto&x=all[a].m;auto&y=all[b].m;uint16_t r=rel[i][j];uint64_t c0=x[0]&y[0],c1=x[1]&y[1],c2=x[2]&y[2],c3=x[3]&y[3];if(r==1)return !(c0|c1|c2|c3);int n=popcount(c0)+popcount(c1)+popcount(c2)+popcount(c3);return r>>n&1;}
void init(){for(int p=0;p<256;p++)if(popcount((unsigned)p)==4){Basis b{};vector<pair<int,int>> slots;int i=0;for(int j=0;j<8;j++)if(p>>j&1){b[i]=1<<j;for(int k=j+1;k<8;k++)if(!(p>>k&1))slots.push_back({i,k});i++;}for(int t=0;t<(1<<slots.size());t++){Basis r=b;for(int j=0;j<(int)slots.size();j++)if(t>>j&1)r[slots[j].first]|=1<<slots[j].second;Mask m=space_mask(r);lookup.emplace(m,all.size());all.push_back({r,m,dual_mask(r)});}}assert(all.size()==200787&&lookup.size()==all.size());
}
void init_group_triangle(){
 // Stabilizer of ordered high triangle H+a+b,H+a+c,H+b+d and X0=span(b+c,a+d,z1,z2).
 for(int h1=1;h1<4;h1++)for(int h2=1;h2<4;h2++)if(h1!=h2)for(int sa=0;sa<4;sa++)for(int sb=0;sb<4;sb++)for(int z1=1;z1<4;z1++)for(int z2=1;z2<4;z2++)if(z1!=z2)for(int t1=0;t1<4;t1++)for(int t2=0;t2<4;t2++){
  array<int,8> c{h1,h2,4^sa,8^sb,16^sb,32^sa,(z1<<6)^((t1&1)?24:0)^((t1&2)?36:0),(z2<<6)^((t2&1)?24:0)^((t2&2)?36:0)};Transform g{};for(int x=1;x<256;x++){int b=countr_zero((unsigned)x);g[x]=g[x^(1<<b)]^c[b];}group.push_back(g);
 }assert(group.size()==9216);
}
void init_group_pair(bool vertical){
 // Stabilizer subgroup of U=S+x,V=S+y,X=span(x+y,Z),Y=L(0,P).
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(b!=a)for(int c=1;c<8;c++)if(c!=a&&c!=b&&c!=(a^b)){
  if(!vertical&&a!=1)continue;
  for(int t=0;t<8;t++){if(vertical&&t)continue;
   for(int z1:{1,3,5,7})for(int z2:{2,4,6})for(int z3:{2,4,6})if(z2!=z3)for(int l=0;l<8;l++){
    array<int,8> col{a,b,c,8^t,16^t,(z1<<5)^((l&1)?24:0),(z2<<5)^((l&2)?24:0),(z3<<5)^((l&4)?24:0)};
    Transform g{};for(int x=1;x<256;x++){int bit=countr_zero((unsigned)x);g[x]=g[x^(1<<bit)]^col[bit];}group.push_back(g);
   }
  }
 }
 assert(group.size()==(vertical?32256:36864));
}

int image(int s,int g){auto b=all[s].b;for(auto&x:b)x=group[g][x];return id(b);}
int assigned[21];int holeBudget=0;uint64_t nodes=0,branches=0,limit=0;bool cutoff=false;int rootFirst=0,rootLast=1000000;int fixedCount=0;bool verbose=false;
struct Tri{array<int,3> v;bool pair=false;uint32_t non;vector<vector<uint32_t>> parts;};vector<Tri> triangles;
struct Kernel{int tri;array<Mask,2> points;array<array<uint8_t,256>,2> labels;};
vector<Kernel> active;vector<bool> activated;
uint32_t graphnb[21];
void partitions(uint32_t s,int k,vector<uint32_t>&p,vector<vector<uint32_t>>&out){if(!s){out.push_back(p);return;}if(!k||popcount(s)>4*k)return;uint32_t v=s&-s,ne=graphnb[countr_zero(v)]&s;for(uint32_t t=ne;;t=(t-1)&ne){bool ok=true;for(uint32_t x=t;x;x&=x-1){int w=countr_zero(x);if((t^(1u<<w))&~graphnb[w]){ok=false;break;}}if(ok){p.push_back(v|t);partitions(s^(v|t),k-1,p,out);p.pop_back();}if(!t)break;}}
vector<int> points(const Mask&m){vector<int>out;for(int i=0;i<4;i++)for(uint64_t s=m[i];s;s&=s-1)out.push_back(64*i+countr_zero(s));return out;}
Mask meet(const Mask&a,const Mask&b){Mask r;for(int i=0;i<4;i++)r[i]=a[i]&b[i];return r;}
Mask diff(const Mask&a,const Mask&b){Mask r;for(int i=0;i<4;i++)r[i]=a[i]&~b[i];return r;}
Kernel make_triangle_kernel(int t){auto[u,v,w]=triangles[t].v;auto&C=all[assigned[u]].m;auto&A=all[assigned[v]].m;auto&B=all[assigned[w]].m;Mask H=meet(meet(C,A),B);auto hs=points(H);assert(hs.size()==3);hs.push_back(0);auto aa=points(diff(meet(C,A),H)),bb=points(diff(meet(C,B),H)),cc=points(diff(A,C)),dd=points(diff(B,C));assert(aa.size()==4&&bb.size()==4&&cc.size()==8&&dd.size()==8);int a=aa[0],b=bb[0],c=cc[0],d=dd[0];Kernel K{};K.tri=t;for(int side=0;side<2;side++){int base=side?a^d:b^c,extra=side?b:a;int j=0;for(int z:hs)for(int e:{0,extra}){int x=base^z^e;K.points[side][x>>6]|=1ull<<(x&63);K.labels[side][x]=1u<<j++;}assert(j==8);}return K;}
Kernel make_pair_kernel(int t){auto[u,v,w]=triangles[t].v;Kernel K{};K.tri=t;for(int side=0;side<2;side++){
 auto&U=side?all[assigned[u]].dual:all[assigned[u]].m;auto&V=side?all[assigned[v]].dual:all[assigned[v]].m;auto up=points(U),vp=points(V);up.push_back(0);vp.push_back(0);Mask sum{};for(int a:up)for(int b:vp){int x=a^b;if(x)sum[x>>6]|=1ull<<(x&63);}auto pp=points(diff(diff(sum,U),V));assert(pp.size()==8);int j=0;for(int x:pp){K.points[side][x>>6]|=1ull<<(x&63);K.labels[side][x]=1u<<j++;}
 }return K;}
Kernel make_kernel(int t){return triangles[t].pair?make_pair_kernel(t):make_triangle_kernel(t);}
int label(const Kernel&K,int side,int x){auto&m=triangles[K.tri].pair&&side?all[x].dual:all[x].m;auto&p=K.points[side];for(int i=0;i<4;i++){uint64_t z=m[i]&p[i];if(z)return K.labels[side][64*i+countr_zero(z)];}assert(false);return 0;}
bool hall(array<uint8_t,8>&ms,int n){array<uint8_t,256>un{};auto orig=ms;int full=(1<<n)-1;for(int s=1;s<=full;s++){int i=countr_zero((unsigned)s);un[s]=un[s^(1<<i)]|orig[i];int c=popcount(un[s]),b=popcount((unsigned)s);if(c<b)return false;if(c==b)for(int t=full^s;t;t&=t-1)ms[countr_zero((unsigned)t)]&=~un[s];}return true;}
bool kernel_filter(Domains&D,uint32_t todo,const Kernel&K,int side,bool&changed){auto&T=triangles[K.tri];array<uint8_t,21> masks{},support{};for(uint32_t s=T.non;s;s&=s-1){int i=countr_zero(s);if(assigned[i]>=0)masks[i]=label(K,side,assigned[i]);else for(int x:D[i])masks[i]|=label(K,side,x);if(!masks[i])return false;}
 bool found=false;for(auto&p:T.parts){array<uint8_t,8>ms{};bool ok=true;for(int j=0;j<(int)p.size();j++){ms[j]=255;for(uint32_t s=p[j];s;s&=s-1)ms[j]&=masks[countr_zero(s)];if(!ms[j]){ok=false;break;}}if(!ok||!hall(ms,p.size()))continue;found=true;for(int j=0;j<(int)p.size();j++)for(uint32_t s=p[j];s;s&=s-1)support[countr_zero(s)]|=ms[j];}if(!found)return false;
 for(uint32_t s=T.non&todo;s;s&=s-1){int i=countr_zero(s);if(masks[i]==support[i])continue;auto&v=D[i];auto end=remove_if(v.begin(),v.end(),[&](int x){return !(label(K,side,x)&support[i]);});if(end!=v.end()){v.erase(end,v.end());changed=true;if(v.empty())return false;}}return true;}
int pc(const Mask&m){return popcount(m[0])+popcount(m[1])+popcount(m[2])+popcount(m[3]);}
Mask joinmask(const Mask&a,const Mask&b){Mask r;for(int k=0;k<4;k++)r[k]=a[k]|b[k];return r;}
bool hole_filter(Domains&D,uint32_t todo,bool&changed){array<Mask,2>used{},seen{},multi{};array<array<Mask,2>,21>poss{};array<int,21>maxnew{};int upper=0;
 for(int i=0;i<21;i++)if(assigned[i]>=0){auto&x=all[assigned[i]];used[0]=joinmask(used[0],x.m);used[1]=joinmask(used[1],x.dual);}upper=pc(used[0])+pc(used[1]);
 for(uint32_t s=todo;s;s&=s-1){int i=countr_zero(s);for(int x:D[i]){auto&a=all[x];poss[i][0]=joinmask(poss[i][0],a.m);poss[i][1]=joinmask(poss[i][1],a.dual);maxnew[i]=max(maxnew[i],pc(diff(a.m,used[0]))+pc(diff(a.dual,used[1])));}upper+=maxnew[i];for(int k=0;k<2;k++){multi[k]=joinmask(multi[k],meet(seen[k],poss[i][k]));seen[k]=joinmask(seen[k],poss[i][k]);}}
 int missing=510-pc(joinmask(used[0],seen[0]))-pc(joinmask(used[1],seen[1]));int slack=holeBudget-missing,coverSlack=upper-(510-holeBudget);if(slack<0||coverSlack<0)return false;
 for(uint32_t s=todo;s;s&=s-1){int i=countr_zero(s);array<Mask,2>unique;for(int k=0;k<2;k++)unique[k]=diff(poss[i][k],joinmask(used[k],multi[k]));int un=pc(unique[0])+pc(unique[1]);if(un<=slack&&maxnew[i]<=coverSlack)continue;auto&v=D[i];auto end=remove_if(v.begin(),v.end(),[&](int x){auto&a=all[x];if(un-pc(meet(unique[0],a.m))-pc(meet(unique[1],a.dual))>slack)return true;int n=pc(diff(a.m,used[0]))+pc(diff(a.dual,used[1]));return maxnew[i]-n>coverSlack;});if(end!=v.end()){v.erase(end,v.end());changed=true;if(v.empty())return false;}}
 return true;}
// Exact, sound arc consistency plus two transversal clique partitions for every assigned high triangle.
bool propagate(Domains&D,uint32_t todo){bool changed=true;while(changed){changed=false;if(!hole_filter(D,todo,changed))return false;for(auto&K:active)for(int side=0;side<2;side++)if(!kernel_filter(D,todo,K,side,changed))return false;for(uint32_t s=todo;s;s&=s-1){int i=countr_zero(s);if(D[i].empty())return false;if(D[i].size()>12)continue;for(uint32_t t=todo^(1u<<i);t;t&=t-1){int j=countr_zero(t);if(D[j].size()>96)continue;auto&v=D[j];auto end=remove_if(v.begin(),v.end(),[&](int b){for(int a:D[i])if(compat(i,a,j,b))return false;return true;});if(end!=v.end()){v.erase(end,v.end());changed=true;if(v.empty())return false;}}}}return true;}
bool dfs(Domains&D,uint32_t todo,const vector<int>&sym,int depth){nodes++;if(limit&&nodes>limit){cutoff=true;return false;}if(!propagate(D,todo))return false;if(!todo)return true;int i=-1;for(uint32_t s=todo;s;s&=s-1){int j=countr_zero(s);if(i<0||D[j].size()<D[i].size())i=j;}assert(i>=0);uint32_t next=todo^(1u<<i);unordered_set<int>seen;int orbit=0;for(int a:D[i]){
  if(sym.size()>1&&seen.count(a))continue;vector<int>stab;if(sym.size()>1){for(int g:sym){int b=image(a,g);seen.insert(b);if(a==b)stab.push_back(g);}}else stab=sym;
  int no=orbit++;if(depth==0){if(verbose)cerr<<"root "<<no<<" variable "<<i<<" candidate "<<a<<" stabilizer "<<stab.size()<<"\n";if(no<rootFirst||no>=rootLast)continue;}
  branches++;Domains E;bool ok=true;for(uint32_t s=next;s;s&=s-1){int j=countr_zero(s);auto&w=E[j];w.reserve(D[j].size());for(int b:D[j])if(compat(i,a,j,b))w.push_back(b);if(w.empty()){ok=false;break;}}
  if(!ok)continue;assigned[i]=a;int old=active.size();for(int t=0;t<(int)triangles.size();t++)if(!activated[t]){auto v=triangles[t].v;if(assigned[v[0]]>=0&&assigned[v[1]]>=0&&(triangles[t].pair||assigned[v[2]]>=0)){active.push_back(make_kernel(t));activated[t]=true;}}if(dfs(E,next,stab,depth+1))return true;if(cutoff)return false;while((int)active.size()>old){activated[active.back().tri]=false;active.pop_back();}assigned[i]=-1;
 }if(depth==0)cerr<<"root orbits "<<orbit<<"\n";return false;
}
struct Case{int graphid;uint32_t h;int holes;array<pair<int,int>,17>es;array<int,17>rels;};
vector<Case> readcases(const char*file){ifstream f(file);vector<Case>cs;Case c;while(f>>c.graphid>>c.h>>c.holes){for(int i=0;i<17;i++)f>>c.es[i].first>>c.es[i].second>>c.rels[i];cs.push_back(c);}return cs;}
int main(int argc,char**argv){init();assert(argc>=3);auto cs=readcases(argv[1]);int ix=atoi(argv[2]);assert(ix>=0&&ix<(int)cs.size());if(argc>3)limit=strtoull(argv[3],nullptr,10);if(argc>4)rootFirst=atoi(argv[4]);if(argc>5)rootLast=atoi(argv[5]);verbose=argc>6;auto c=cs[ix];holeBudget=c.holes;bool adj[21][21]{};bool hi[21][21]{};for(int i=0;i<21;i++)for(int j=0;j<21;j++)rel[i][j]=1;for(int i=0;i<17;i++){auto[u,v]=c.es[i];adj[u][v]=adj[v][u]=true;hi[u][v]=hi[v][u]=(c.h>>i)&1;rel[u][v]=rel[v][u]=c.rels[i];}
 for(int i=0;i<17;i++)if(c.h>>i&1){auto[u,v]=c.es[i];for(int w=0;w<21;w++)if(w!=u&&w!=v){if(adj[u][w]&&!adj[v][w])rel[u][w]=rel[w][u]=1<<1;if(adj[v][w]&&!adj[u][w])rel[v][w]=rel[w][v]=1<<1;}}
 for(int i=0;i<21;i++)for(int j=0;j<21;j++)if(adj[i][j])graphnb[i]|=1u<<j;
 int a=-1,b=-1,d=-1,x=-1,y=-1,best=-1;for(int u=0;u<21;u++)for(int v=0;v<21;v++)if(hi[u][v])for(int w=v+1;w<21;w++)if(hi[u][w]&&adj[v][w]&&!hi[v][w])for(int p=0;p<21;p++)if(p!=u&&p!=v&&p!=w&&!adj[p][u]&&!adj[p][v]&&!adj[p][w])for(int q=0;q<21;q++)if(hi[p][q]&&q!=u&&q!=v&&q!=w&&!adj[q][u]&&!adj[q][v]&&!adj[q][w]){
  int sc=0;for(int t=0;t<21;t++)if(t!=u&&t!=v&&t!=w)sc+=adj[t][u]+adj[t][v]+adj[t][w];sc=10*sc+2*count(adj[p],adj[p]+21,true)+count(adj[q],adj[q]+21,true);if(sc>best){best=sc;a=u;b=v;d=w;x=p;y=q;}}
 bool pairmode=a<0;bool vertical=argc>7&&atoi(argv[7]);
 if(pairmode){a=b=x=y=-1;for(int u=0;u<21&&a<0;u++)for(int v=u+1;v<21&&a<0;v++)if(hi[u][v])for(int p=0;p<21&&a<0;p++)if(p!=u&&p!=v&&!adj[p][u]&&!adj[p][v])for(int q=p+1;q<21&&a<0;q++)if(hi[p][q]&&q!=u&&q!=v&&!adj[q][u]&&!adj[q][v]){a=u;b=v;x=p;y=q;}
 assert(a>=0);init_group_pair(vertical);
 }else init_group_triangle();
 if(pairmode){for(int u=0;u<21;u++)for(int v=u+1;v<21;v++)if(hi[u][v]){Tri T;T.v={u,v,-1};T.pair=true;T.non=((1u<<21)-1)&~((1u<<u)|(1u<<v)|graphnb[u]|graphnb[v]);vector<uint32_t>p;partitions(T.non,8,p,T.parts);if(T.parts.empty()){cout<<"UNSAT "<<ix<<" no kernel clique partition\n";return 0;}triangles.push_back(move(T));}}
 else {for(int u=0;u<21;u++)for(int v=0;v<21;v++)if(hi[u][v])for(int w=v+1;w<21;w++)if(hi[u][w]&&adj[v][w]&&!hi[v][w]){rel[v][w]=rel[w][v]=1<<3;Tri T;T.v={u,v,w};T.non=((1u<<21)-1)&~((1u<<u)|(1u<<v)|(1u<<w)|graphnb[u]|graphnb[v]|graphnb[w]);vector<uint32_t>p;partitions(T.non,8,p,T.parts);if(T.parts.empty()){cout<<"UNSAT "<<ix<<" no kernel clique partition\n";return 0;}triangles.push_back(move(T));}}
 activated.assign(triangles.size(),false);fill(assigned,assigned+21,-1);vector<int>fixed;
 if(pairmode){assigned[a]=id({1,2,4,8});assigned[b]=id({1,2,4,16});assigned[x]=id({24,32,64,128});assigned[y]=id({24,uint8_t(32^(vertical?16:1)),64,128});fixed={a,b,x,y};}
 else {assigned[a]=id({1,2,4,8});assigned[b]=id({1,2,4,16});assigned[d]=id({1,2,8,32});assigned[x]=id({24,36,64,128});rel[b][d]=rel[d][b]=1<<3;fixed={a,b,d,x};}
 uint32_t todo=(1u<<21)-1;for(int i=0;i<21;i++)if(assigned[i]>=0)todo^=1u<<i;
 Domains D;for(uint32_t s=todo;s;s&=s-1){int i=countr_zero(s);for(int j=0;j<(int)all.size();j++){bool ok=true;for(int k:fixed)if(!compat(i,j,k,assigned[k])){ok=false;break;}if(ok)D[i].push_back(j);}}
 for(int t=0;t<(int)triangles.size();t++){auto v=triangles[t].v;if(assigned[v[0]]>=0&&assigned[v[1]]>=0&&(triangles[t].pair||assigned[v[2]]>=0)){active.push_back(make_kernel(t));activated[t]=true;}}
 vector<int>sym(group.size());iota(sym.begin(),sym.end(),0);cerr<<"case "<<ix<<" graph "<<c.graphid<<" h "<<c.h<<" anchor "<<a<<","<<b<<","<<(pairmode?y:d)<<","<<x<<" pairmode "<<pairmode<<" vertical "<<vertical<<" domains";for(int i=0;i<21;i++)if(todo>>i&1)cerr<<" "<<i<<":"<<D[i].size();cerr<<"\n";
 bool sat=dfs(D,todo,sym,0);cout<<(sat?"SAT":cutoff?"UNKNOWN":"UNSAT")<<" "<<ix<<" nodes "<<nodes<<" branches "<<branches<<" root range "<<rootFirst<<","<<rootLast<<"\n";if(sat){for(int i=0;i<21;i++){assert(assigned[i]>=0);for(int j=0;j<i;j++)assert(compat(i,assigned[i],j,assigned[j]));for(int z:all[assigned[i]].b)cout<<z<<" ";cout<<"\n";}}return sat?1:cutoff?2:0;
}
