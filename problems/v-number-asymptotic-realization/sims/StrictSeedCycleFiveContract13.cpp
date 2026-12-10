#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint32_t;using B=uint64_t;using I=boost::multiprecision::cpp_int;
constexpr int MAXN=64,PRIME=1000003;int D=5,K=6,LIM=57,depthLimit=40;U FULL=31;uint64_t nodeLimit=1000000,nodes=0,ranks=0,leaves=0;int maxDepth=0;bool rankExact=true,verbose=false,contracted=false;U P=5;
int p(B x){return __builtin_popcountll(x);}int low(B x){return __builtin_ctzll(x);}B bit(int i){return B(1)<<i;}U bt(int i){return 1u<<i;}
struct State{vector<U> m;array<B,MAXN> extra{};};
struct Graph{int n=0,N=0;array<B,MAXN>g{},upper{};};
array<bool,1<<12> hasEdge{},hasIndPair{};vector<U> masks;
void init(){FULL=(1u<<D)-1;K=D+1;LIM=63-K;for(U s=0;s<=FULL;++s){for(int i=0;i<D;++i)if(s>>i&1)for(int j=0;j<i;++j)if(s>>j&1){if(i-j==1||i-j==D-1)hasEdge[s]=true;else hasIndPair[s]=true;}if(s!=FULL&&(!contracted||p(s&P)!=1))masks.push_back(s);}}
void build(const State&s,Graph&t){t=Graph{};t.n=s.m.size();t.N=K+t.n;for(int i=0;i<D;++i){t.g[i]=t.upper[i]=bit((i+D-1)%D)|bit((i+1)%D)|bit(D);}t.g[D]=t.upper[D]=FULL;
 for(int i=0;i<t.n;++i){int u=K+i;U x=s.m[i];t.g[u]=t.upper[u]=x;for(U z=x;z;z&=z-1){int c=low(z);t.g[c]|=bit(u);t.upper[c]|=bit(u);}for(int j=0;j<i;++j){int v=K+j;U c=x&s.m[j];bool forbidden=hasEdge[c]||(x==s.m[j]&&p(x)==2&&hasIndPair[x])||(contracted&&!(x&P)&&!(s.m[j]&P));if(!forbidden){t.upper[u]|=bit(v);t.upper[v]|=bit(u);}if(!hasIndPair[c]||(s.extra[i]&bit(j))){t.g[u]|=bit(v);t.g[v]|=bit(u);}}}
}
bool forest(B ids,const array<B,MAXN>&g){while(ids){B seen=ids&-ids,front=seen;int ec=0;while(front){int i=low(front);front&=front-1;B nn=g[i]&ids;ec+=p(nn);B add=nn&~seen;seen|=add;front|=add;}if(ec!=2*(p(seen)-1))return false;ids&=~seen;}return true;}
bool quick(const Graph&t){for(int i=0;i<t.N;++i){if(t.g[i]&~t.upper[i])return false;for(int j=0;j<i;++j){B z=t.g[i]&t.g[j];if(t.g[i]&bit(j)){for(B w=z;w;w&=w-1)if(t.g[low(w)]&z)return false;}else if(p(z)>=3&&!forest(z,t.g))return false;}}return true;}
int modpow(int a,int e){long long r=1,b=a;while(e){if(e&1)r=r*b%PRIME;b=b*b%PRIME;e>>=1;}return r;}
bool independentQ(const vector<vector<int>>&rows,int ne){if(rows.empty())return true;vector<vector<int>>basis(ne);bool dep=false;for(auto v:rows){for(int&x:v)if(x<0)x+=PRIME;int j=0;for(;j<ne;++j)if(v[j]){if(basis[j].empty()){int inv=modpow(v[j],PRIME-2);for(int k=j;k<ne;++k)v[k]=int((long long)v[k]*inv%PRIME);basis[j]=move(v);break;}int a=v[j];for(int k=j;k<ne;++k){long long x=v[k]-(long long)a*basis[j][k]%PRIME;if(x<0)x+=PRIME;v[k]=int(x);}}if(j==ne){dep=true;break;}}
 if(!dep)return true;vector<vector<I>>qbase(ne);for(const auto&r:rows){vector<I>v(r.begin(),r.end());int j=0;for(;j<ne;++j)if(v[j]!=0){if(qbase[j].empty()){qbase[j]=move(v);break;}I a=v[j],b=qbase[j][j];for(int k=j;k<ne;++k)v[k]=b*v[k]-a*qbase[j][k];I gcd=0;for(int k=j+1;k<ne;++k){I x=v[k];if(x<0)x=-x;while(x!=0){I y=gcd%x;gcd=x;x=y;}if(gcd==1)break;}if(gcd>1)for(int k=j+1;k<ne;++k)v[k]/=gcd;}if(j==ne)return false;}return true;}
bool homology(const Graph&t){int ne=0,nt=0;for(int i=0;i<t.N;++i)for(B z=t.g[i]& (bit(i)-1);z;z&=z-1){int j=low(z);++ne;nt+=p(t.g[i]&t.g[j]&(bit(j)-1));}if(nt==0)return true;B seen=0;array<int,MAXN>par;par.fill(-1);int cc=0;for(int i=0;i<t.N;++i)if(!(seen&bit(i))){++cc;B fr=bit(i);seen|=fr;while(fr){int j=low(fr);fr&=fr-1;for(B z=t.g[j]&~seen;z;z&=z-1){int k=low(z);seen|=bit(k);fr|=bit(k);par[k]=j;}}}int dim=ne-t.N+cc;if(nt>dim)return false;if(!rankExact)return true;++ranks;array<array<int,MAXN>,MAXN>ei;for(auto &a:ei)a.fill(-1);int m=0;for(int i=0;i<t.N;++i)for(B z=t.g[i]&(bit(i)-1);z;z&=z-1){int j=low(z);if(par[i]!=j&&par[j]!=i)ei[i][j]=ei[j][i]=m++;}if(m!=dim)exit(3);vector<vector<int>>rows;for(int i=0;i<t.N;++i)for(B z=t.g[i]&(bit(i)-1);z;z&=z-1){int j=low(z);for(B w=t.g[i]&t.g[j]&(bit(j)-1);w;w&=w-1){int k=low(w);vector<int>r(m);if(ei[k][j]>=0)r[ei[k][j]]=1;if(ei[j][i]>=0)r[ei[j][i]]=1;if(ei[k][i]>=0)r[ei[k][i]]=-1;rows.push_back(move(r));}}return independentQ(rows,m);}
bool valid(const State&s,Graph*result=nullptr){if((int)s.m.size()>LIM)return true;Graph t;build(s,t);if(!quick(t)||!homology(t))return false;if(result)*result=move(t);return true;}
State add(const State&s,int j,const vector<int>&links,int mask=-1){State t=s;if(mask>=0)t.m.push_back(mask);for(int x:links){int u=max(j,x),v=min(j,x);if(u==v||u>=MAXN){cerr<<"INTERNAL invalid add\n";exit(3);}t.extra[u]|=bit(v);}return t;}
bool canedge(const State&s,const Graph&t,int u,int v){if(t.g[u]&bit(v))return true;if(!(t.upper[u]&bit(v)))return false;return valid(add(s,u-K,{v-K}));}
struct Obl{vector<int>tar;U need=0;B known=0;vector<U>fresh;vector<pair<int,int>>edges;int score=0;};
bool comp(int u,const State&s){return contracted&&u>=K&&s.m[u-K]==P;}
bool universal(int u,const State&s){if(u<D)return (P>>u)&1;if(u==D)return false;return !(s.m[u-K]&P);}
bool pairKnown(B ids,const Graph&t,const State&s,const vector<int>&targets){bool allUniversal=contracted;for(int u:targets)if(!universal(u,s))allUniversal=false;for(B z=ids;z;z&=z-1){int i=low(z);if(comp(i,s)&&allUniversal)return true;if((z&(z-1))&~t.g[i])return true;for(B w=z&(z-1);w;w&=w-1){int j=low(w);if((comp(i,s)&&!universal(j,s))||(comp(j,s)&&!universal(i,s)))return true;}}return false;}
void print(const State&s){cerr<<"OPEN state masks=";for(U x:s.m)cerr<<x<<',';cerr<<" edges=";for(int i=0;i<(int)s.m.size();++i)for(B z=s.extra[i];z;z&=z-1)cerr<<i<<'-'<<low(z)<<',';cerr<<'\n';}
bool prove(const State&s,int depth=0){++nodes;maxDepth=max(maxDepth,depth);if(nodes%10000==0)cerr<<"nodes="<<nodes<<" ranks="<<ranks<<" leaves="<<leaves<<" depth="<<maxDepth<<'\n';if(depth>=depthLimit||nodes>=nodeLimit||(int)s.m.size()>LIM){if(verbose)print(s);return false;}Graph t;if(!valid(s,&t)){++leaves;return true;}
 vector<State>best;bool have=false;auto consider=[&](vector<State>&&child){if(child.empty()){++leaves;return false;}if(!have||child.size()<best.size()){best=move(child);have=true;}return true;};
 array<B,MAXN>possible=t.upper;for(int u=K;u<t.N;++u)for(B w=t.upper[u]&~t.g[u]&~(bit(u+1)-1);w;w&=w-1){int v=low(w);if(!canedge(s,t,u,v)){possible[u]&=~bit(v);possible[v]&=~bit(u);}}
 vector<Obl>obs;auto makeOb=[&](const vector<int>&targets,B known,const vector<pair<int,int>>&edges={}){Obl o;o.known=known;o.edges=edges;bool central=false;for(int x:targets){if(x<D)o.need|=bt(x);else if(x==D)central=true;else o.tar.push_back(x-K);}if(!central)for(U m:masks){if((m&o.need)!=o.need)continue;bool ok=true;for(int u:o.tar)if(hasEdge[m&s.m[u]]){ok=false;break;}if(ok)o.fresh.push_back(m);}o.score=p(known)+o.fresh.size()+edges.size();obs.push_back(move(o));};
 // every edge needs at least two common neighbors
 for(int u=0;u<t.N;++u)for(B z=t.g[u]&(bit(u)-1);z;z&=z-1){int v=low(z);B g=t.g[u]&t.g[v];if(p(g)>=2)continue;B cand=possible[u]&possible[v]&~g&~(bit(K)-1);makeOb({u,v},cand);}
 // independent triples: if not yet certified, also allow adding one optional edge.
 for(int u=0;u<t.N;++u)for(B z=(bit(u)-1)&~t.g[u];z;z&=z-1){int v=low(z);for(B w=(bit(v)-1)&~t.g[u]&~t.g[v];w;w&=w-1){int x=low(w);if(u==D||v==D||x==D)continue;B g=t.g[u]&t.g[v]&t.g[x];if(pairKnown(g,t,s,{u,v,x}))continue;vector<pair<int,int>>edges;if(possible[u]&bit(v))edges.push_back({u-K,v-K});if(possible[u]&bit(x))edges.push_back({u-K,x-K});if(possible[v]&bit(x))edges.push_back({v-K,x-K});B cand=possible[u]&possible[v]&possible[x]&~g&~(bit(K)-1);makeOb({u,v,x},cand,edges);}}
 // prior lower bound delta>=5, a degree below it requires another neighbor
 if(!contracted)for(int u=K;u<t.N;++u)if(p(t.g[u])<5)makeOb({u},possible[u]&~t.g[u]&~(bit(K)-1));
 sort(obs.begin(),obs.end(),[](const Obl&a,const Obl&b){return a.score<b.score;});
 for(const Obl&o:obs){if(o.score==0){++leaves;return true;}vector<State>ch;for(auto [u,v]:o.edges){State q=add(s,u,{v});if(valid(q))ch.push_back(move(q));}if(have&&ch.size()>=best.size())continue;for(B z=o.known;z;z&=z-1){int j=low(z)-K;State q=add(s,j,o.tar);if(valid(q))ch.push_back(move(q));if(have&&ch.size()>=best.size())break;}if(have&&ch.size()>=best.size())continue;for(U m:o.fresh){State q=add(s,s.m.size(),o.tar,m);if(valid(q))ch.push_back(move(q));if(have&&ch.size()>=best.size())break;}if(have&&ch.size()>=best.size())continue;if(!consider(move(ch)))return true;if(best.size()==1)break;}
 if(!have){if(verbose)print(s);return false;}for(const auto&q:best)if(!prove(q,depth+1))return false;return true;}
int main(int argc,char**argv){D=argc>1?atoi(argv[1]):5;depthLimit=argc>2?atoi(argv[2]):40;nodeLimit=argc>3?strtoull(argv[3],nullptr,10):1000000;verbose=argc>4;contracted=argc>5&&string(argv[5])=="contract";init();State s;for(int i=6;i<argc;++i)s.m.push_back(atoi(argv[i]));bool ok=prove(s);cerr<<(ok?"CLOSED":"OPEN")<<" D="<<D<<" contract="<<contracted<<" nodes="<<nodes<<" ranks="<<ranks<<" leaves="<<leaves<<" maxDepth="<<maxDepth<<'\n';return ok?0:1;}
