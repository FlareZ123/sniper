#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint32_t;using B=uint64_t;using I=boost::multiprecision::cpp_int;
constexpr int K=5,MAXN=64,LIM=58,PRIME=1000003;constexpr U FULL=31;
int p(B x){return __builtin_popcountll(x);}int low(B x){return __builtin_ctzll(x);}B bit(int i){return B(1)<<i;}
bool poss(U a,U b){return p(a&b)>=2;}bool force(U a,U b){return (a|b)!=FULL;}
struct V{U m;int side;};struct State{vector<V>v;array<B,MAXN> extra{};};
struct Graph{int n=0,N=0;array<B,MAXN>g{},upper{};B by[4]{};};
vector<U> types[2];int cap[2][32];bool hasFull=false,contracted=false;uint64_t nodes=0,allnodes=0,closed=0,open=0,ranktests=0;int maxDepth=0,depthLimit=50;uint64_t nodeLimit=100000;bool exactRank=true;
bool forest(B ids,const array<B,MAXN>&g){while(ids){B seen=ids&-ids,front=seen;int ec=0;while(front){int i=low(front);front&=front-1;B nn=g[i]&ids;ec+=p(nn);B add=nn&~seen;seen|=add;front|=add;}if(ec!=2*(p(seen)-1))return false;ids&=~seen;}return true;}
int rankCycle(B ids,const array<B,MAXN>&g){int ret=0;while(ids){B seen=ids&-ids,front=seen;int ec=0;while(front){int i=low(front);front&=front-1;B nn=g[i]&ids;ec+=p(nn);B add=nn&~seen;seen|=add;front|=add;}ret+=ec/2-p(seen)+1;ids&=~seen;}return ret;}
void build(const State&s,Graph&t){t=Graph{};t.n=s.v.size();t.N=K+t.n;t.by[3]=FULL;
 for(int i=0;i<t.n;++i){int u=K+i;const auto&x=s.v[i];t.by[x.side]|=bit(u);t.g[u]=t.upper[u]=x.m;
  for(int c=0;c<K;++c)if(x.m>>c&1){t.g[c]|=bit(u);t.upper[c]|=bit(u);}
  for(int j=0;j<i;++j)if(x.side!=s.v[j].side){int v=K+j;U y=s.v[j].m;if(poss(x.m,y)){t.upper[u]|=bit(v);t.upper[v]|=bit(u);}if((x.side<2&&s.v[j].side<2&&force(x.m,y))||(s.extra[i]&bit(j))){t.g[u]|=bit(v);t.g[v]|=bit(u);}}
 }
}
// Common-neighbor forest for C pairs survives contraction. For same-side
// nonfull pairs ignore component vertices: adjacency to a component need not
// identify the same original full vertex.
bool quick(const Graph&t){for(int side:{0,1,3})for(B x=t.by[side];x;x&=x-1){int u=low(x);for(B y=x&(x-1);y;y&=y-1){int v=low(y);B ids=t.g[u]&t.g[v];if(side<2)ids&=~t.by[2];if(!forest(ids,t.g))return false;}}return true;}
vector<vector<int>> cycles(const Graph&t,int&ne){array<array<int,MAXN>,MAXN>ei{};ne=0;B f=t.by[0]|t.by[1]|t.by[2];for(B x=f;x;x&=x-1){int u=low(x);for(B y=t.g[u]&f&(x&(x-1));y;y&=y-1){int v=low(y);ei[u][v]=ei[v][u]=ne++;}}
 vector<vector<int>>rows;for(int c=0;c<K;++c){B ids=t.g[c],seen=0;array<int,MAXN>par{},dep{};par.fill(-1);for(B z=ids;z;z&=z-1){int u=low(z);if(seen&bit(u))continue;B fr=bit(u);seen|=fr;while(fr){int a=low(fr);fr&=fr-1;for(B w=t.g[a]&ids&~seen;w;w&=w-1){int b=low(w);par[b]=a;dep[b]=dep[a]+1;seen|=bit(b);fr|=bit(b);}}}
  auto ins=[&](vector<int>&r,int u,int v){r[ei[u][v]]+=(u<v)?1:-1;};
  for(B z=ids;z;z&=z-1){int u=low(z);for(B w=t.g[u]&ids&(z&(z-1));w;w&=w-1){int v=low(w);if(par[u]==v||par[v]==u)continue;vector<int>r(ne);ins(r,u,v);int a=u,b=v;while(a!=b){if(dep[a]>=dep[b]){ins(r,par[a],a);a=par[a];}else{ins(r,b,par[b]);b=par[b];}}rows.push_back(move(r));}}
 }return rows;
}
int modpow(int a,int e){long long r=1,b=a;while(e){if(e&1)r=r*b%PRIME;b=b*b%PRIME;e>>=1;}return r;}
bool independentQ(const vector<vector<int>>&rows,int ne){if(rows.empty())return true;vector<vector<int>>basis(ne);bool dep=false;for(auto v:rows){for(int&x:v)if(x<0)x+=PRIME;int j=0;for(;j<ne;++j)if(v[j]){if(basis[j].empty()){int inv=modpow(v[j],PRIME-2);for(int k=j;k<ne;++k)v[k]=int((long long)v[k]*inv%PRIME);basis[j]=move(v);break;}int a=v[j];for(int k=j;k<ne;++k){long long x=v[k]-(long long)a*basis[j][k]%PRIME;if(x<0)x+=PRIME;v[k]=int(x);}}if(j==ne){dep=true;break;}}
 if(!dep)return true;vector<vector<I>>qbase(ne);for(const auto&r:rows){vector<I>v(r.begin(),r.end());int j=0;for(;j<ne;++j)if(v[j]!=0){if(qbase[j].empty()){qbase[j]=move(v);break;}I a=v[j],b=qbase[j][j];for(int k=j;k<ne;++k)v[k]=b*v[k]-a*qbase[j][k];I gcd=0;for(int k=j+1;k<ne;++k){I x=v[k];if(x<0)x=-x;while(x!=0){I y=gcd%x;gcd=x;x=y;}if(gcd==1)break;}if(gcd>1)for(int k=j+1;k<ne;++k)v[k]/=gcd;}if(j==ne)return false;}return true;}
bool homology(const Graph&t){int sum=0;for(int c=0;c<K;++c)sum+=rankCycle(t.g[c],t.g);if(sum<=1)return true;if(sum>rankCycle(t.by[0]|t.by[1]|t.by[2],t.g))return false;if(!exactRank)return true;++ranktests;int ne;auto rows=cycles(t,ne);if((int)rows.size()!=sum){cerr<<"INTERNAL cycle count mismatch\n";exit(3);}return independentQ(rows,ne);}
bool valid(const State&s,Graph*result=nullptr){if((int)s.v.size()>LIM)return true;int count[2][32]{};for(auto x:s.v)if(x.side<2&&++count[x.side][x.m]>cap[x.side][x.m])return false;Graph t;build(s,t);for(int i=0;i<t.N;++i)if(t.g[i]&~t.upper[i])return false;if(!quick(t)||!homology(t))return false;if(result)*result=move(t);return true;}
State add(const State&s,int j,const vector<int>&links,int side=-1,U mask=0){State t=s;if(side>=0)t.v.push_back({mask,side});for(int x:links){int u=max(j,x),v=min(j,x);if(u==v||u>=MAXN){cerr<<"INTERNAL invalid add\n";exit(3);}t.extra[u]|=bit(v);}return t;}
bool canedge(const State&s,const Graph&t,int u,int v){if(t.g[u]&bit(v))return true;if(!(t.upper[u]&bit(v)))return false;return valid(add(s,u-K,{v-K}));}
bool optimisticPair(B ids,const Graph&t){for(B z=ids;z;z&=z-1){int i=low(z);B rest=z&(z-1);if(rest&~t.g[i])return true;if(i>=K&&((t.by[2]&bit(i))?(rest&~B(FULL)):(rest&t.by[2])))return true;}return false;}
struct Obl{vector<int> targets;U need=0;int side=-1;B known=0;vector<pair<int,U>>fresh;int score=0;};
bool incidenceForest(const vector<U>&a,U b,U c){int par[8];for(int i=0;i<8;++i)par[i]=i;auto root=[&](int i){while(i!=par[i])i=par[i];return i;};for(int i=0;i<(int)a.size();++i)for(U z=a[i]&b&c;z;z&=z-1){int x=root(K+i),y=root(low(z));if(x==y)return false;par[x]=y;}return true;}
bool maskWitness(int side,const vector<U>&a,U require,bool mixed){U common=FULL;for(U x:a)common&=x;if(mixed&&p(common)>=2)return true;vector<U>good;for(U y:types[1-side]){if((y&require)!=require)continue;bool ok=true;for(U x:a)if(!poss(x,y)){ok=false;break;}if(!ok)continue;if(mixed&&(common&~y))return true;good.push_back(y);}for(U b:good)for(U c:good)if(incidenceForest(a,b,c))return true;return false;}
void staticCaps(){for(int si=0;si<2;++si){for(int m=0;m<32;++m)cap[si][m]=0;for(U m:types[si]){cap[si][m]=MAXN;bool ok=true;for(U z=FULL^m;z;z&=z-1)if(!maskWitness(si,{m,m},1u<<low(z),false)){ok=false;break;}if(ok)for(U t:types[si])if(t!=m&&!maskWitness(si,{m,m,t},0,true)){ok=false;break;}if(!ok)cap[si][m]=1;}}}
State rootState(){State s;int cnt[2][32]{};hasFull=false;for(int si=0;si<2;++si)for(U m:types[si]){cnt[si][m]=1;if(m==FULL)hasFull=true;}
 for(int side=0;side<2;++side){int o=1-side;for(U m:types[side]){for(int c=0;c<K;++c)if(m>>c&1){U last=0;int n=0;for(U t:types[o])if((t>>c&1)&&poss(m,t)){last=t;++n;}if(n==1)cnt[o][last]=2;}
 U miss=FULL^m;for(U z=miss;z;z&=z-1)for(U w=z&(z-1);w;w&=w-1){U R=(1u<<low(z))|(1u<<low(w));U last=0;int n=0;for(U t:types[o])if((t&R)==R&&poss(m,t)){last=t;++n;}if(n==1)cnt[o][last]=2;}}
 for(int c=0;c<K;++c){U last=0;int n=0;for(U m:types[side])if(m>>c&1){last=m;++n;}if(n==1)cnt[side][last]=2;}}
 for(int side=0;side<2;++side)for(U m:types[side])if(!contracted||m!=FULL)for(int j=0;j<cnt[side][m];++j)s.v.push_back({m,side});if(contracted&&hasFull)s.v.push_back({FULL,2});return s;}
bool prove(const State&s,int depth=0){++nodes;++allnodes;maxDepth=max(maxDepth,depth);if(depth>=depthLimit||nodes>=nodeLimit||(int)s.v.size()>LIM)return false;Graph t;if(!valid(s,&t))return true;
 vector<State>best;bool have=false;auto consider=[&](vector<State>&&child){if(child.empty())return false;if(!have||child.size()<best.size()){best=move(child);have=true;}return true;};
 array<B,MAXN>possible=t.upper;for(int u=K;u<t.N;++u)for(B w=t.upper[u]&~t.g[u]&~((bit(u+1))-1)&~B(FULL);w;w&=w-1){int v=low(w);if(!canedge(s,t,u,v)){possible[u]&=~bit(v);possible[v]&=~bit(u);}}
 for(int side=0;side<2;++side)for(B z=t.by[side];z;z&=z-1){int u=low(z);for(B w=z&(z-1);w;w&=w-1){int v=low(w);U m=s.v[u-K].m&s.v[v-K].m;for(B a=t.by[1-side]&~(t.g[u]|t.g[v]);a;a&=a-1){int x=low(a);if(p(m&s.v[x-K].m)>=2)continue;vector<State>ch;if(possible[u]&bit(x))ch.push_back(add(s,x-K,{u-K}));if(possible[v]&bit(x))ch.push_back(add(s,x-K,{v-K}));if(!consider(move(ch)))return true;}}}
 if(have&&best.size()==1)return prove(best[0],depth+1);
 vector<Obl>obs;auto makeOb=[&](int side,U need,const vector<int>&tar,B known,bool comp){Obl o;o.side=side;o.need=need;o.targets=tar;o.known=known;
  for(int si=0;si<2;++si)if(side<0||side==si)for(U m:types[si]){if((contracted&&m==FULL)||(m&need)!=need)continue;bool ok=true;for(int u:tar)if(s.v[u].side==si||!poss(s.v[u].m,m)){ok=false;break;}if(ok)o.fresh.push_back({si,m});}
  if(contracted&&comp&&hasFull)o.fresh.push_back({2,FULL});o.score=p(known)+o.fresh.size();obs.push_back(move(o));};
 // The contracted tree has at least two distinct external attachments in
 // each color link; no other component is its neighbor.
 for(int u=K;u<t.N;++u){auto x=s.v[u-K];for(int c=0;c<K;++c)if(x.m>>c&1){B g=t.g[u]&t.g[c];if(p(g)>=2)continue;int si=x.side==2?-1:1-x.side;B cand=possible[u]&t.g[c]&~g;makeOb(si,1u<<c,{u-K},cand,x.side<2);}}
 // Only actual nonfull vertices and C are used as independent-triple targets.
 B all=t.by[0]|t.by[1]|B(FULL);for(B z=all;z;z&=z-1){int u=low(z);for(B zz=(z&(z-1))&~possible[u];zz;zz&=zz-1){int v=low(zz);for(B ww=(zz&(zz-1))&~possible[u]&~possible[v];ww;ww&=ww-1){int w=low(ww);vector<int>tar;U need=0;int side=-1;bool mixed=false;for(int x:{u,v,w})if(x<K)need|=1u<<x;else{int si=s.v[x-K].side;if(side<0)side=1-si;else if(side==si)mixed=true;tar.push_back(x-K);}
  if(contracted&&tar.empty()&&hasFull)continue; // optimistic: a full component may supply two witnesses
  B g=t.g[u]&t.g[v]&t.g[w];if(mixed)g&=FULL;if(optimisticPair(g,t))continue;if(mixed)return true;
  B cand=possible[u]&possible[v]&possible[w]&~g&~B(FULL);makeOb(side,need,tar,cand,true);
 }}}
 if(!contracted)for(int si=0;si<2;++si)if(p(t.by[si])<5)makeOb(si,0,{},0,false);
 sort(obs.begin(),obs.end(),[](const Obl&a,const Obl&b){return a.score<b.score;});
 for(const Obl&o:obs){if(o.score==0)return true;vector<State>ch;for(B z=o.known;z;z&=z-1){int j=low(z)-K;State q=add(s,j,o.targets);if(valid(q))ch.push_back(move(q));if(have&&ch.size()>=best.size())break;}
  if(have&&ch.size()>=best.size())continue;for(auto [si,m]:o.fresh){State q=add(s,s.v.size(),o.targets,si,m);if(valid(q))ch.push_back(move(q));if(have&&ch.size()>=best.size())break;}
  if(have&&ch.size()>=best.size())continue;if(!consider(move(ch)))return true;if(best.size()==1)break;
 }
 if(!have)return false;for(const auto&q:best)if(!prove(q,depth+1))return false;return true;
}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);if(!in){cerr<<"missing roots file\n";return 2;}int shard=argc>2?atoi(argv[2]):0,shards=argc>3?atoi(argv[3]):1;depthLimit=argc>4?atoi(argv[4]):50;nodeLimit=argc>5?strtoull(argv[5],nullptr,10):100000;contracted=argc>6&&string(argv[6])=="contract";if(shards<1||shard<0||shard>=shards||depthLimit<1||nodeLimit<1)return 2;string a,b;uint64_t idx=0;while(in>>a>>b){uint64_t j=idx++;if(j%shards!=uint64_t(shard))continue;for(int si=0;si<2;++si){string t=si?b:a;replace(t.begin(),t.end(),',',' ');istringstream ss(t);types[si].clear();U m;while(ss>>m)types[si].push_back(m);}nodes=0;maxDepth=0;staticCaps();State s=rootState();bool ok=prove(s);if(ok)++closed;else {++open;cout<<j<<' '<<nodes<<' '<<maxDepth<<' '<<a<<' '<<b<<'\n';cout.flush();}if((closed+open)%100==0)cerr<<"root="<<j<<" closed="<<closed<<" open="<<open<<" nodes="<<allnodes<<" ranks="<<ranktests<<'\n';}
 cerr<<"DONE total="<<idx<<" shard="<<shard<<'/'<<shards<<" closed="<<closed<<" open="<<open<<" nodes="<<allnodes<<" ranks="<<ranktests<<'\n';return !idx?2:(open?1:0);}
