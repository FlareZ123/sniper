#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;using B=uint64_t;
const U FULL=31;int K=5,N;vector<U>M;array<int,32>id{};
int p(U x){return __builtin_popcount(x);}int q(B x){return __builtin_popcountll(x);}int low(U x){return __builtin_ctz(x);}int low64(B x){return __builtin_ctzll(x);}B bit(int i){return B(1)<<i;}U bt(int i){return U(1)<<i;}
vector<U> compatible;vector<array<U,5>> edgeWitness;vector<array<U,32>> colorPairWitness;
struct Req{U ant;vector<U> alternatives;};
vector<Req> req;vector<vector<int>> perType;vector<array<U,26>> forbiddenPair;
bool poss(U a,U b){return p(a&b)>=2;}bool force(U a,U b){return (a|b)!=FULL;}
bool forest(B ids,const vector<B>&g){while(ids){B seen=ids&-ids,front=seen;int ec=0;while(front){int i=low64(front);front&=front-1;B nn=g[i]&ids;ec+=q(nn);B add=nn&~seen;seen|=add;front|=add;}if(ec!=2*(q(seen)-1))return false;ids&=~seen;}return true;}
int rankCycle(B ids,const vector<B>&g){int ret=0;while(ids){B seen=ids&-ids,front=seen;int ec=0;while(front){int i=low64(front);front&=front-1;B nn=g[i]&ids;ec+=q(nn);B add=nn&~seen;seen|=add;front|=add;}ret+=ec/2-q(seen)+1;ids&=~seen;}return ret;}
bool forestInc(const vector<U>&a,U b,U c){U common=b&c;int parent[8];for(int i=0;i<8;++i)parent[i]=i;auto root=[&](int i){while(i!=parent[i])i=parent[i];return i;};for(int i=0;i<(int)a.size();++i)for(int j=0;j<K;++j)if((a[i]&common)>>j&1){int x=root(K+i),y=root(j);if(x==y)return false;parent[x]=y;}return true;}
vector<U> witness(const vector<U>&a,U require=0,bool mixed=false){U c=FULL;for(U x:a)c&=x;if(mixed&&p(c)>=2)return {0};vector<int>good;vector<U>out;
 for(int j=0;j<N;++j){U y=M[j];if((y&require)!=require)continue;bool ok=true;for(U x:a)if(!poss(x,y)){ok=false;break;}if(!ok)continue;if(mixed&&(c&~y))out.push_back(bt(j));good.push_back(j);}
 for(int y:good)for(int z:good)if(y<=z&&forestInc(a,M[y],M[z]))out.push_back(bt(y)|bt(z));
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());U singles=0;for(U u:out)if(p(u)==1)singles|=u;out.erase(remove_if(out.begin(),out.end(),[&](U u){return p(u)==2&&(u&singles);}),out.end());return out;
}
void addReq(U ant,vector<U>alts){if(alts.size()==1&&alts[0]==0)return;int i=req.size();req.push_back({ant,move(alts)});for(U z=ant;z;z&=z-1)perType[low(z)].push_back(i);}
bool sat(const Req&r,U b){for(U a:r.alternatives)if((a&b)==a)return true;return false;}
U maskUnion(U s){U x=0;for(U z=s;z;z&=z-1)x|=M[low(z)];return x;}
U maskInter(U s){U x=FULL;for(U z=s;z;z&=z-1)x&=M[low(z)];return x;}
// Graph on one or two named copies of each present type. Mandatory edges only.
struct Support{U bits;array<int,26>count{};};
Support make(U s){Support a{s};for(U z=s;z;z&=z-1)a.count[low(z)]=1;return a;}
bool multiplicities(Support&a,Support&b){bool changed=true;while(changed){changed=false;
 for(auto [x,y]:{pair<Support*,Support*>(&a,&b),pair<Support*,Support*>(&b,&a)}){
  for(U z=x->bits;z;z&=z-1){int i=low(z);U m=M[i];
   for(int c=0;c<K;++c)if(m>>c&1){U a=edgeWitness[i][c]&y->bits;if(!a)return false;if(p(a)==1&&y->count[low(a)]<2){y->count[low(a)]=2;changed=true;}}
   U missing=FULL^m;for(U z1=missing;z1;z1&=z1-1)for(U z2=z1&(z1-1);z2;z2&=z2-1){U R=bt(low(z1))|bt(low(z2));U a=colorPairWitness[i][R]&y->bits;if(!a)return false;if(p(a)==1&&y->count[low(a)]<2){y->count[low(a)]=2;changed=true;}}
  }
  for(int c=0;c<K;++c){U a=0;for(U z=x->bits;z;z&=z-1)if(M[low(z)]>>c&1)a|=bt(low(z));if(!a)return false;if(p(a)==1&&x->count[low(a)]<2){x->count[low(a)]=2;changed=true;}}
 }}return true;}
bool triple(const vector<U>&a,U b,U require=0,bool mixed=false){auto w=witness(a,require,mixed);for(U t:w)if((t&b)==t)return true;return false;}
bool triples(const Support&a,const Support&b){vector<U> list;for(U z=a.bits;z;z&=z-1){int i=low(z);for(int k=0;k<a.count[i];++k)list.push_back(M[i]);}for(int i=0;i<(int)list.size();++i)for(int j=i+1;j<(int)list.size();++j){U mi=FULL&~(list[i]|list[j]);for(int c=0;c<K;++c)if(mi>>c&1)if(!triple({list[i],list[j]},b.bits,1u<<c,false))return false;for(int k=j+1;k<(int)list.size();++k)if(!triple({list[i],list[j],list[k]},b.bits,0,true))return false;}return true;}
bool mandatory(const Support&a,const Support&b,bool homology=true){vector<U> masks;vector<int>side;for(auto [x,s]:{pair<const Support*,int>(&a,0),pair<const Support*,int>(&b,1)})for(U z=x->bits;z;z&=z-1){int i=low(z);for(int k=0;k<x->count[i];++k){masks.push_back(M[i]);side.push_back(s);}}
 int n=K+masks.size();if(n>=64)return true;vector<B>g(n),upper(n);for(int i=K;i<n;++i){U m=masks[i-K];g[i]=upper[i]=m;for(int c=0;c<K;++c)if(m>>c&1){g[c]|=bit(i);upper[c]|=bit(i);}for(int j=K;j<i;++j)if(side[i-K]!=side[j-K]){U t=masks[j-K];if(force(m,t)){g[i]|=bit(j);g[j]|=bit(i);}if(poss(m,t)){upper[i]|=bit(j);upper[j]|=bit(i);}}}
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(!(upper[i]&bit(j))&&!forest(g[i]&g[j],g))return false;
 if(homology){int sum=0;for(int c=0;c<K;++c)sum+=rankCycle(g[c],g);B all=((bit(n)-1)&~B(FULL));if(sum>rankCycle(all,g))return false;}
 return true;
}
// Each support pair (distinct masks first) is retained only if every required
// witness can have a type in the opposite support. Repeated masks are handled
// by the conservative multiplicity test at leaves.
vector<int> activeReq;vector<vector<int>> reqEnding;
uint64_t visited=0,leaves=0,pass=0,passMulti=0,passTrip=0,passForest=0,broots=0;
U Bsupport,Aanchor,Abase;vector<U> Acompat;vector<char> reqOK;vector<int> activeBreq;
int caseN=0;bool printAll=false;int shard=0,shards=1;
bool satisfiesB(U a){for(int i:activeBreq)if(!sat(req[i],a))return false;return true;}
bool possibleB(U a){return satisfiesB(a);}
void printSupport(U a){for(U z=a;z;z&=z-1)cout<<M[low(z)]<<',';}
void candidate(U a){++leaves;if((maskUnion(a)!=FULL)||!satisfiesB(a))return;U ia=maskInter(a),ib=maskInter(Bsupport);if(ia&&ib&&p(ia|ib)>1)return;
 // A complete cross-color pair cannot occur; require at least one missed color on each side.
 if(a==bt(id[FULL])||Bsupport==bt(id[FULL]))return;
 ++pass;Support x=make(a),y=make(Bsupport);if(!multiplicities(x,y))return;++passMulti;if(!triples(x,y)||!triples(y,x))return;++passTrip;if(!mandatory(x,y))return;++passForest;
 if(printAll||passForest<=100){printSupport(a);cout<<' ';printSupport(Bsupport);cout<<'\n';cout.flush();}
}
// Partial A supports: the mask universe is exact, with pairwise and higher
// witness constraints checked at the instant their last type is added.
void dfs(U a,U pool){++visited;if(!possibleB(a|pool))return;if(a&Aanchor)candidate(a);
 for(U z=pool;z;z&=z-1){int i=low(z);U b=a|bt(i);bool ok=true;for(int r:perType[i])if(!reqOK[r]&&(req[r].ant&b)==req[r].ant){ok=false;break;}if(!ok)continue;
  U rest=(z&(z-1))&Acompat[i];if(!mandatory(make(b),make(Bsupport)))continue;dfs(b,rest);
 }
}
void runB(U b,U aUniverse){Bsupport=b;++broots;if(maskUnion(b)!=FULL)return;U pool=aUniverse;for(U z=b;z;z&=z-1)pool&=compatible[low(z)];if(!(pool&Aanchor))return;
 // Necessary witness feasibility on B even with all A types available.
 activeBreq.clear();for(int i=0;i<(int)req.size();++i)if((req[i].ant&b)==req[i].ant){if(!sat(req[i],pool))return;activeBreq.push_back(i);}
 reqOK.resize(req.size());for(int i=0;i<(int)req.size();++i)reqOK[i]=sat(req[i],b);
 // Eliminate A types whose singleton obligations cannot be met.
 for(U z=pool;z;z&=z-1){int i=low(z);for(int r:perType[i])if(req[r].ant==bt(i)&&!reqOK[r]){pool&=~bt(i);break;}}
 if(!(pool&Aanchor)||!possibleB(pool))return;
 Acompat.assign(N,0);Support sb=make(b);
 for(U z=pool;z;z&=z-1){int i=low(z);if(!mandatory(make(bt(i)),sb)){pool&=~bt(i);}}
 if(!(pool&Aanchor)||!possibleB(pool))return;
 // Pairwise compatibility; all tests are hereditary in present representatives.
 for(U z=pool;z;z&=z-1){int i=low(z);for(U zz=z&(z-1);zz;zz&=zz-1){int j=low(zz);U pair=bt(i)|bt(j);bool ok=true;for(int r:perType[i])if(!reqOK[r]&&(req[r].ant&pair)==req[r].ant){ok=false;break;}if(ok&&mandatory(make(pair),sb)){Acompat[i]|=bt(j);Acompat[j]|=bt(i);}}}
 int i=low(Aanchor);U rest=(pool&~Aanchor)&Acompat[i];if(!mandatory(make(Aanchor),sb))return;dfs(Aanchor,rest);
}
int main(int argc,char**argv){for(U m=0;m<=FULL;++m)if(p(m)>=2){id[m]=M.size();M.push_back(m);}N=M.size();U all=(bt(N)-1);compatible.assign(N,0);edgeWitness.resize(N);colorPairWitness.resize(N);perType.resize(N);
 for(int i=0;i<N;++i)for(int j=0;j<N;++j){if(poss(M[i],M[j])||!force(M[i],M[j]))compatible[i]|=bt(j);if(poss(M[i],M[j])){for(int c=0;c<K;++c)if(M[j]>>c&1)edgeWitness[i][c]|=bt(j);for(U R=1;R<=FULL;++R)if((M[j]&R)==R)colorPairWitness[i][R]|=bt(j);}}
 for(int i=0;i<N;++i){U m=M[i];for(int c=0;c<K;++c)if(m>>c&1){vector<U>alt;for(U z=edgeWitness[i][c];z;z&=z-1)alt.push_back(z&-z);addReq(bt(i),move(alt));}
  U miss=FULL^m;for(U z=miss;z;z&=z-1)for(U zz=z&(z-1);zz;zz&=zz-1){U R=bt(low(z))|bt(low(zz));vector<U>alt;for(U w=colorPairWitness[i][R];w;w&=w-1)alt.push_back(w&-w);addReq(bt(i),move(alt));}
  for(int j=i+1;j<N;++j){U t=M[j],commonmiss=FULL&~(m|t);for(int c=0;c<K;++c)if(commonmiss>>c&1)addReq(bt(i)|bt(j),witness({m,t},bt(c),false));for(int k=j+1;k<N;++k)addReq(bt(i)|bt(j)|bt(k),witness({m,t,M[k]},0,true));}
 }
 caseN=argc>1?atoi(argv[1]):0;shard=argc>2?atoi(argv[2]):0;shards=argc>3?atoi(argv[3]):1;printAll=argc>4;
 U bu,au;
 if(caseN==0){Aanchor=bt(id[3]);au=all;bu=compatible[id[3]];}
 else {Aanchor=bt(id[7]);au=0;for(int i=0;i<N;++i)if(p(M[i])>=3)au|=bt(i);bu=au;}
 uint64_t zidx=0;cerr<<"CASE "<<caseN<<" N="<<N<<" req="<<req.size()<<" Bpool="<<p(bu)<<" shard "<<shard<<'/'<<shards<<'\n';
 for(U b=bu;b;b=(b-1)&bu){if(zidx++%shards!=uint64_t(shard))continue;runB(b,au);if(broots%1000==0)cerr<<"B "<<broots<<" visits "<<visited<<" leaves "<<leaves<<" pass "<<pass<<" mult "<<passMulti<<" triples "<<passTrip<<" forest "<<passForest<<'\n';}
 cerr<<"DONE B "<<broots<<" visits "<<visited<<" leaves "<<leaves<<" pass "<<pass<<" mult "<<passMulti<<" triples "<<passTrip<<" forest "<<passForest<<'\n';
}
