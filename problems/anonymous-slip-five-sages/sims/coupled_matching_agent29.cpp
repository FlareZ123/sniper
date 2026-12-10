// Exact endpoint/interior matching obstruction for five ordered-neighbor sages.
// C++17; no external solver. Compile without -DNDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t; constexpr int V=24,E=60,P=40,W=243,B=4,H=216;
constexpr U ALLV=(1ull<<V)-1, ALLE=(1ull<<E)-1, ALLP=(1ull<<P)-1;
using Word=array<int,5>;using Triple=array<int,3>;using Pair=array<int,2>;
int pc(U x){return __builtin_popcountll(x);}int low(U x){assert(x);return __builtin_ctzll(x);}
int high(U x){assert(x);return 63-__builtin_clzll(x);}
struct Bits{
 array<U,B> a{};
 void add(int i){a[i/64]|=1ull<<(i%64);}void del(int i){a[i/64]&=~(1ull<<(i%64));}
 bool has(int i)const{return a[i/64]>>(i%64)&1;}
 bool any()const{return a[0]||a[1]||a[2]||a[3];}
 int count()const{return pc(a[0])+pc(a[1])+pc(a[2])+pc(a[3]);}
 int first()const{for(int j=0;j<B;j++)if(a[j])return j*64+low(a[j]);assert(false);return -1;}
 void intersect(const Bits&b){for(int j=0;j<B;j++)a[j]&=b.a[j];}
 void subtract(const Bits&b){for(int j=0;j<B;j++)a[j]&=~b.a[j];}
 bool operator==(const Bits&b)const{return a==b.a;}
};
using Dom=array<Bits,V>;
struct Mark{int t,k;};
Mark mark(const Word&w,int i){int p=w[(i+2)%5],a=w[(i+1)%5],b=w[(i+4)%5],r=w[(i+3)%5];
 if(p==a&&b==r&&a!=b)return{1,3-a-b};
 if(a==b&&p!=a&&p!=r&&a!=r)return{2,a};
 return{0,-1};}
int weight(int c){return c==0?1:c==1?6:36;} // base six, no digit overflow in full histograms
struct State{Word w;array<Mark,5> m;array<int,5> hist;};
array<State,W> states;Bits full,normalized;
array<array<Bits,3>,5> colorMask;array<array<array<array<Bits,3>,2>,3>,5> tokenMask;array<Bits,5> markedMask;
array<Word,V> cycles;array<array<int,5>,V> edgeid,L,R;array<array<array<int,5>,5>,V> views;
vector<Triple> triples;vector<Pair> pairs;array<array<pair<int,int>,2>,E> incidence;
array<vector<pair<int,int>>,V> adjacency;array<array<vector<pair<int,int>>,V>,V> conflicts;
array<array<U,6>,E> epPairs;vector<array<int,E>> actions;
struct Shared{int e=-1,i=-1,j=-1;};array<array<Shared,V>,V> shared;
void setup(){
 for(int s=0;s<W;s++){auto &x=states[s];int q=s;for(int i=4;i>=0;i--){x.w[i]=q%3;q/=3;}
  full.add(s);array<int,3> ren{-1,-1,-1};int next=0;bool norm=true;for(int c:x.w){if(ren[c]<0)ren[c]=next++;if(ren[c]!=c)norm=false;}if(norm)normalized.add(s);
  for(int i=0;i<5;i++){x.m[i]=mark(x.w,i);x.hist[i]=weight(x.w[i])+weight(x.w[(i+1)%5])+weight(x.w[(i+2)%5]);colorMask[i][x.w[i]].add(s);
   if(x.m[i].t){markedMask[i].add(s);tokenMask[i][x.w[i]][x.m[i].t-1][x.m[i].k].add(s);}}
 }
 Word p{0,1,2,3,4};map<Triple,int>T;map<Pair,int>D;do{T[{p[0],p[1],p[2]}]=0;D[{p[0],p[1]}]=0;}while(next_permutation(p.begin(),p.end()));
 int q=0;for(auto&[t,k]:T){k=q++;triples.push_back(t);}q=0;for(auto&[t,k]:D){k=q++;pairs.push_back(t);}
 array<int,E> n{};int v=0;do{if(p[0])continue;cycles[v]=p;for(int i=0;i<5;i++){
  int e=T[{p[i],p[(i+1)%5],p[(i+2)%5]}];edgeid[v][i]=e;assert(n[e]<2);incidence[e][n[e]++]={v,i};
  L[v][i]=D[{p[i],p[(i+1)%5]}];R[v][i]=20+D[{p[(i+3)%5],p[(i+4)%5]}];}
  for(int i=0;i<5;i++)views[v][i]={L[v][i],40+edgeid[v][i],40+edgeid[v][(i+1)%5],40+edgeid[v][(i+2)%5],R[v][i]};++v;
 }while(next_permutation(p.begin(),p.end()));assert(v==V);
 for(int e=0;e<E;e++){assert(n[e]==2);auto[u,i]=incidence[e][0];auto[v,j]=incidence[e][1];assert(shared[u][v].e==-1);shared[u][v]={e,i,j};shared[v][u]={e,j,i};adjacency[u].push_back({v,e});adjacency[v].push_back({u,e});int k=0;
  for(auto[a,b]:incidence[e])for(int j=0;j<3;j++){int s=(b+5-j)%5;epPairs[e][k++]=(1ull<<L[a][s])|(1ull<<R[a][s]);}assert(k==6);}
 int cnt=0;for(int u=0;u<V;u++)for(int v=u+1;v<V;v++)for(int i=0;i<5;i++)for(int j=0;j<5;j++){
  bool clash=false;for(int a:views[u][i])for(int b:views[v][j])clash|=a==b;if(clash){conflicts[u][v].push_back({i,j});conflicts[v][u].push_back({j,i});cnt++;}}
 assert(cnt+V*10==1260);for(int u=0;u<V;u++)for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){bool clash=false;for(int a:views[u][i])for(int b:views[u][j])clash|=a==b;assert(clash);}
 do{for(int rev=0;rev<2;rev++){array<int,E> a;for(int e=0;e<E;e++){auto t=triples[e];if(rev)swap(t[0],t[2]);for(int &x:t)x=p[x];a[e]=T.at(t);}actions.push_back(a);}}while(next_permutation(p.begin(),p.end()));assert(actions.size()==240);
}
vector<U> matchings;
void gen(U free,int k,U m){if(!k){matchings.push_back(m);return;}if(pc(free)<2*k)return;int v=low(free);free^=1ull<<v;if(pc(free)>=2*k)gen(free,k,m);for(auto[u,e]:adjacency[v])if(free>>u&1)gen(free^(1ull<<u),k-1,m|(1ull<<e));}
vector<U> representatives(int k){gen(ALLV,k,0);sort(matchings.begin(),matchings.end());assert(adjacent_find(matchings.begin(),matchings.end())==matchings.end());vector<bool>seen(matchings.size());vector<U>reps;
 for(size_t i=0;i<matchings.size();i++)if(!seen[i]){U m=matchings[i];reps.push_back(m);for(auto&a:actions){U z=0;for(U b=m;b;b&=b-1)z|=1ull<<a[low(b)];auto it=lower_bound(matchings.begin(),matchings.end(),z);assert(it!=matchings.end()&&*it==z);seen[it-matchings.begin()]=true;}}
 return reps;}
// All endpoint indicator solutions are obtained by GF(2) elimination (necessary),
// followed by exact integer sum checks (sufficient). No modular-only pruning of
// a real/integer solution, and no floating arithmetic.
struct Scalar{U m,constant;};
bool constantOn(U u,int e){int x=pc(u&epPairs[e][0]);for(U p:epPairs[e])if(pc(u&p)!=x)return false;return true;}
U constMask(U u){U m=0;for(int e=0;e<E;e++)if(constantOn(u,e))m|=1ull<<e;return m;}
vector<Scalar> indicators(U S,int &rank){array<U,P> b{};rank=0;for(U z=S;z;z&=z-1){int e=low(z);for(int j=1;j<6;j++){U r=epPairs[e][0]^epPairs[e][j];while(r){int i=high(r);if(!b[i]){b[i]=r;rank++;break;}r^=b[i];}}}
 vector<U> basis;for(int i=0;i<P;i++)if(!b[i]){U x=1ull<<i;for(int j=0;j<P;j++)if(b[j]&&(pc(x&b[j])&1))x|=1ull<<j;basis.push_back(x);}
 assert((int)basis.size()==P-rank);vector<Scalar>out;U u=0;const U n=1ull<<basis.size();for(U i=0;i<n;i++){
  if(i)u^=basis[low(i)];bool ok=true;for(U z=S;z;z&=z-1)if(!constantOn(u,low(z))){ok=false;break;}if(ok){U C=constMask(u);assert((C&S)==S);out.push_back({u,C});}}
 sort(out.begin(),out.end(),[](auto&a,auto&b){return a.m<b.m;});return out;}
// Binary CSP on the 24 cyclic words. For a selected matching edge, the words
// share its color and have complementary token types with the same key.
// With fixed endpoints, every literal conflicting rotation pair is checked.
U selected;array<int,V>port;array<int,P> endpoints;array<array<array<int,5>,W>,V> hist;
array<array<array<Bits,H>,5>,V> buckets;array<vector<int>,V> links;
uint64_t nodes=0,arcs=0;array<int,V> solution;
void prepare(U S){selected=S;port.fill(-1);for(U z=S;z;z&=z-1)for(auto[v,i]:incidence[low(z)]){assert(port[v]<0);port[v]=i;}}
Dom initial(bool ep){Dom d;for(int v=0;v<V;v++){d[v]=port[v]<0?full:markedMask[port[v]];links[v].clear();if(ep){for(auto&a:buckets[v])for(auto&b:a)b={};Bits keep;
  for(int j=0;j<B;j++)for(U bits=d[v].a[j];bits;bits&=bits-1){int s=64*j+low(bits);auto&h=hist[v][s];bool valid=true;
   for(int i=0;i<5;i++){h[i]=states[s].hist[i]+weight(endpoints[L[v][i]])+weight(endpoints[R[v][i]]);assert(h[i]>=0&&h[i]<H);for(int k=0;k<i;k++)if(h[i]==h[k])valid=false;}
   if(valid){keep.add(s);for(int i=0;i<5;i++)buckets[v][i][h[i]].add(s);}}
  d[v]=keep;
 }}
 for(int u=0;u<V;u++)for(int v=0;v<V;v++)if(u!=v&&(shared[u][v].e>=0||(ep&&!conflicts[u][v].empty())))links[u].push_back(v);
 if(!ep){int v=0;while(v<V&&port[v]<0)v++;if(v==V)v=0;d[v].intersect(normalized);}return d;}
Bits support(int u,int s,int v,const Bits&domain,bool ep){Bits r=domain;auto sh=shared[u][v];const auto&x=states[s];if(sh.e>=0){int c=x.w[sh.i];if(selected>>sh.e&1){auto m=x.m[sh.i];assert(m.t);r.intersect(tokenMask[sh.j][c][2-m.t][m.k]);}else r.intersect(colorMask[sh.j][c]);}
 if(ep)for(auto[i,j]:conflicts[u][v]){r.subtract(buckets[v][j][hist[u][s][i]]);if(!r.any())break;}return r;}
bool propagate(Dom&d,U pending,bool ep){while(pending){int v=low(pending);pending&=pending-1;if(!d[v].any())return false;for(int u:links[v]){Bits keep;for(int j=0;j<B;j++)for(U bits=d[u].a[j];bits;bits&=bits-1){int s=64*j+low(bits);if(support(u,s,v,d[v],ep).any())keep.add(s);}++arcs;if(!keep.any())return false;if(!(keep==d[u])){d[u]=keep;pending|=1ull<<u;}}}return true;}
bool dfs(Dom d,bool ep){++nodes;int v=-1,best=W+1;for(int i=0;i<V;i++){int n=d[i].count();if(!n)return false;if(n>1&&n<best){best=n;v=i;}}if(v<0){for(int i=0;i<V;i++)solution[i]=d[i].first();return true;}for(int j=0;j<B;j++)for(U bits=d[v].a[j];bits;bits&=bits-1){Dom next=d;next[v]={};next[v].add(j*64+low(bits));if(propagate(next,1ull<<v,ep)&&dfs(next,ep))return true;}return false;}
void literal(U S,bool ep){array<int,E> interior;interior.fill(-1);for(int v=0;v<V;v++)for(int i=0;i<5;i++){int e=edgeid[v][i],c=states[solution[v]].w[i];assert(interior[e]<0||interior[e]==c);interior[e]=c;}
 if(ep){cout<<"ENDPOINTS ";for(int c:endpoints)cout<<c;cout<<"\n";}cout<<"INTERIOR ";for(int c:interior)cout<<c;cout<<"\n";
 for(U z=S;z;z&=z-1){int e=low(z);int seen=0;for(auto[v,j]:incidence[e])for(int k=0;k<3;k++){int s=(j+5-k)%5;int h=0;for(int t=0;t<3;t++)if(edgeid[v][(s+t)%5]!=e)h+=weight(interior[edgeid[v][(s+t)%5]]);int code=-1,id=0;for(int a=0;a<3;a++)for(int b=a;b<3;b++){if(h==weight(a)+weight(b))code=id;++id;}assert(code>=0&&!(seen>>code&1));seen|=1<<code;}assert(seen==63);}
 if(ep){array<array<int,5>,V> Hh;for(int v=0;v<V;v++)for(int i=0;i<5;i++){int h=0;for(int x:views[v][i])h+=weight(x<P?endpoints[x]:interior[x-P]);Hh[v][i]=h;}
  for(int v=0;v<V;v++)for(int i=0;i<5;i++)for(int u=v;u<V;u++)for(int j=0;j<5;j++){if(u==v&&j<=i)continue;bool clash=false;for(int a:views[v][i])for(int b:views[u][j])clash|=a==b;assert(!clash||Hh[v][i]!=Hh[u][j]);}
  cout<<"FULL RULE VERIFIED\n";}
}
struct Tot{uint64_t reps=0,interiorFail=0,forcedFail=0,endpointFail=0,epReps=0,scalar=0,pairs=0,partitions=0,local=0,arc=0,dfs=0,sat=0;};
int main(int argc,char**argv){setup();int k=argc>1?atoi(argv[1]):12;assert(k>=1&&k<=12);auto reps=representatives(k);int start=argc>2?atoi(argv[2]):0,stop=argc>3?atoi(argv[3]):(int)reps.size();assert(start>=0&&start<=stop&&stop<=(int)reps.size());bool interiorFirst=argc>4?atoi(argv[4])!=0:true;cout<<"MATCHINGS "<<matchings.size()<<" REPS "<<reps.size()<<" RANGE "<<start<<" "<<stop<<" INTERIOR_FIRST "<<interiorFirst<<endl;Tot t;auto begin=chrono::steady_clock::now();
 for(int z=start;z<stop;z++){U S=reps[z];++t.reps;prepare(S);bool interiorChecked=false,interiorOK=true;auto interior=[&](){if(!interiorChecked){auto d=initial(false);interiorOK=propagate(d,ALLV,false)&&dfs(d,false);interiorChecked=true;}return interiorOK;};
  if(interiorFirst&&!interior()){++t.interiorFail;continue;}int rank;auto Uu=indicators(S,rank);t.scalar+=Uu.size();U forced=ALLE;for(auto&a:Uu)forced&=a.constant;if(forced!=S){++t.forcedFail;continue;}uint64_t pcount=0;bool found=false;for(size_t i=0;i<Uu.size();i++){auto a=Uu[i];for(size_t j=i;j<Uu.size();j++){auto b=Uu[j];if(a.m&b.m)continue;U c=ALLP^a.m^b.m;if(c<b.m)continue;++t.pairs;if((a.constant&b.constant)!=S)continue;++pcount;++t.partitions;
    if(!interior())continue;for(int i=0;i<P;i++)endpoints[i]=a.m>>i&1?0:b.m>>i&1?1:2;auto d=initial(true);bool nonempty=true;for(auto&x:d)nonempty&=x.any();if(!nonempty){++t.local;continue;}if(!propagate(d,ALLV,true)){++t.arc;continue;}++t.dfs;if(dfs(d,true)){++t.sat;cout<<"SAT REP "<<z<<" S "<<S<<" MASKS "<<a.m<<" "<<b.m<<" "<<c<<endl;literal(S,true);return 0;}}}
  if(!pcount)++t.endpointFail;else{++t.epReps;if(!interiorOK)++t.interiorFail;cout<<"REP "<<z<<" S "<<S<<" GF2_RANK "<<rank<<" SCALAR "<<Uu.size()<<" PARTITIONS "<<pcount<<" INTERIOR "<<interiorOK<<endl;}
  if((z+1)%100==0)cerr<<"progress "<<z+1<<" nodes "<<nodes<<" arcs "<<arcs<<" partitions "<<t.partitions<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
 }
 cout<<"UNSAT RANGE "<<start<<" "<<stop<<" reps "<<t.reps<<" interior_fail "<<t.interiorFail<<" forced_fail "<<t.forcedFail<<" endpoint_fail "<<t.endpointFail<<" endpoint_reps "<<t.epReps<<" scalar "<<t.scalar<<" pairs "<<t.pairs<<" partitions "<<t.partitions<<" local "<<t.local<<" arc "<<t.arc<<" dfs "<<t.dfs<<" sat "<<t.sat<<" nodes "<<nodes<<" arc_steps "<<arcs<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
}
