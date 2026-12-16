#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;using B=uint64_t;
int p(U x){return __builtin_popcount(x);}int q(B x){return __builtin_popcountll(x);}int low(B x){return __builtin_ctzll(x);}B bit(int i){return B(1)<<i;}
vector<U>M;int N=11;const U FULL=15;
bool poss(U a,U b){return p(a&b)>=2;}
bool force(U a,U b){return (a|b)!=FULL;}
bool validcross(U a,U b){return poss(a,b)||!force(a,b);}
// Graph common-neighbor forest test for the known graph, only nonadjacent pairs certified by the upper graph.
bool forest(B ids,const vector<B>&g){while(ids){B seen=ids&-ids,front=seen;int ec=0;while(front){int i=low(front);front&=front-1;B nn=g[i]&ids;ec+=q(nn);B add=nn&~seen;seen|=add;front|=add;}if(ec!=2*(q(seen)-1))return false;ids&=~seen;}return true;}
struct Support{U bits,universal;vector<int> types;array<int,11> count{};};
Support make(U s){Support a{s,FULL};for(int i=0;i<N;++i)if(s>>i&1){a.types.push_back(i);a.universal&=M[i];a.count[i]=1;}return a;}
// Check whether hypothetical distinct B witnesses b,b' would force a common-neighbor cycle using the selected A vertices.
bool witnessPair(const vector<U>&a,U b,U c){U common=b&c; // incidence bipartite graph on C and selected A vertices.
 int parent[8];for(int i=0;i<8;++i)parent[i]=i;auto root=[&](int i){while(i!=parent[i])i=parent[i];return i;};
 for(int i=0;i<(int)a.size();++i)for(int j=0;j<4;++j)if((a[i]&common)>>j&1){int x=root(4+i),y=root(j);if(x==y)return false;parent[x]=y;}return true;}
bool triple(const vector<U>&a,const Support&b,U require=0,bool mixed=false){U c=FULL;for(U x:a)c&=x;if(mixed&&p(c)>=2)return true;vector<U> good;
 for(int j:b.types){U y=M[j];if((y&require)!=require)continue;bool ok=true;for(U x:a)if(!poss(x,y)){ok=false;break;}if(!ok)continue;if(mixed&&(c&~y))return true;good.push_back(y);}
 for(U y:good)for(U z:good)if(witnessPair(a,y,z))return true;return false;}
// Exact support-only necessary tests with forced multiplicities up to two.
bool multiplicities(Support&a,Support&b){bool changed=true;while(changed){changed=false;
 for(auto [x,y]:{pair<Support*,Support*>(&a,&b),pair<Support*,Support*>(&b,&a)}){
  for(int i:x->types){U m=M[i];if(p(m)==2){int j=N-1;if(!y->count[j])return false;if(y->count[j]<2){y->count[j]=2;changed=true;}}
   for(int c=0;c<4;++c)if(m>>c&1){int n=0,last=-1;for(int j:y->types)if((M[j]>>c&1)&&poss(m,M[j])){++n;last=j;}if(!n)return false;if(n==1&&y->count[last]<2){y->count[last]=2;changed=true;}}}
  for(int c=0;c<4;++c){int n=0,last=-1;for(int j:x->types)if(M[j]>>c&1){++n;last=j;}if(!n)return false;if(n==1&&x->count[last]<2){x->count[last]=2;changed=true;}}
 }}return true;}
bool triples(const Support&a,const Support&b){vector<U> list;for(int i:a.types)for(int k=0;k<a.count[i];++k)list.push_back(M[i]);for(int i=0;i<(int)list.size();++i)for(int j=i+1;j<(int)list.size();++j){U mi=FULL&~(list[i]|list[j]);for(int c=0;c<4;++c)if(mi>>c&1)if(!triple({list[i],list[j]},b,1u<<c,false))return false;for(int k=j+1;k<(int)list.size();++k)if(!triple({list[i],list[j],list[k]},b,0,true))return false;}return true;}
bool mandatory(const Support&a,const Support&b){vector<U> masks;vector<int>side;for(auto [x,s]:{pair<const Support*,int>(&a,0),pair<const Support*,int>(&b,1)})for(int i:x->types)for(int k=0;k<x->count[i];++k){masks.push_back(M[i]);side.push_back(s);}int n=4+masks.size();vector<B>g(n),upper(n);
 for(int i=4;i<n;++i){U m=masks[i-4];g[i]=upper[i]=m;for(int c=0;c<4;++c)if(m>>c&1){g[c]|=bit(i);upper[c]|=bit(i);}for(int j=4;j<i;++j)if(side[i-4]!=side[j-4]){U t=masks[j-4];if(force(m,t)){g[i]|=bit(j);g[j]|=bit(i);}if(poss(m,t)){upper[i]|=bit(j);upper[j]|=bit(i);}}}
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(!(upper[i]&bit(j))&&!forest(g[i]&g[j],g))return false;return true;}
int classify(const Support&a,const Support&b){
 // Family 1: a complete cross-color pair.
 if(a.types.size()==1&&M[a.types[0]]==FULL)return 1;
 if(b.types.size()==1&&M[b.types[0]]==FULL)return 1;
 // Family 3: both sides have all four triple masks and no size-two mask.
 bool alltriples=true;for(const Support*x:{&a,&b})for(U m:M){int i=find(M.begin(),M.end(),m)-M.begin();if((p(m)==3&&!x->count[i])||(p(m)==2&&x->count[i]))alltriples=false;}
 if(alltriples)return 3;
 // Family 2: one exact pair P and the two triples containing its complement Q;
 // the other side has both triples containing P, the full mask, and possibly extra triple types.
 for(auto [x,y]:{pair<const Support*,const Support*>(&a,&b),pair<const Support*,const Support*>(&b,&a)})if(x->types.size()==3){
  for(int i:x->types)if(p(M[i])==2){U P=M[i],Q=FULL^P;bool good=true;
   for(int j:x->types)if(j!=i&&!(p(M[j])==3&&(M[j]&Q)==Q))good=false;
   for(int j:y->types)if(p(M[j])==2)good=false;
   for(U m:M)if(m==FULL||(p(m)==3&&(m&P)==P)){int j=find(M.begin(),M.end(),m)-M.begin();if(!y->count[j])good=false;}
   if(good)return 2;
  }
 }
 return 0;
}
void print(const Support&a){for(int i:a.types)cout<<M[i]<<':'<<a.count[i]<<',';}
int main(){for(U m=0;m<16;++m)if(p(m)>=2)M.push_back(m);N=M.size();uint64_t count=0,steps[8]{},families[4]{};
 vector<Support>S;for(U s=1;s<(1u<<N);++s){Support x=make(s);U unionm=0;for(int i:x.types)unionm|=M[i];if(unionm==FULL)S.push_back(x);}
 for(const Support&aa:S)for(const Support&bb:S){if(aa.bits>bb.bits)continue;++steps[0];bool ok=true;for(int i:aa.types)for(int j:bb.types)if(!validcross(M[i],M[j]))ok=false;if(!ok)continue;++steps[1];
  if(aa.universal&&bb.universal&&(p(aa.universal|bb.universal)>1))continue;++steps[2];Support a=aa,b=bb;if(!multiplicities(a,b))continue;++steps[3];if(!triples(a,b)||!triples(b,a))continue;++steps[4];if(!mandatory(a,b))continue;++steps[5];
  ++count;int family=classify(a,b);if(!family){cerr<<"UNCLASSIFIED\n";return 1;}++families[family];print(a);cout<<' ';print(b);cout<<'\n';}
 cerr<<"counts";for(int i=0;i<6;++i)cerr<<' '<<steps[i];cerr<<" survivors="<<count<<" families="<<families[1]<<','<<families[2]<<','<<families[3]<<'\n';}
