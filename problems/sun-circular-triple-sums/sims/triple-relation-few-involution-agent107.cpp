// Exact symmetry-reduced relation-lattice proof for circular triple sums.
// Derived from the lattice method of Agent 1 and IR method of Agent 69.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_set>
#include <unordered_map>
#include <vector>
using namespace std;
#ifndef NN
#define NN 9
#endif
constexpr int N=NN,D=N-1,S=1<<N;
constexpr int choose(int n,int k){int a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
constexpr int NR=3*choose(N,4)+10*choose(N,6), NW=(NR+63)/64;
using I=int64_t;using V=array<I,D>;using B=array<uint64_t,NW>;
struct Hash { size_t operator()(B const& b)const{size_t h=0;for(auto x:b)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
I maxabs=0;
I ck(__int128 x){if(x<-((__int128)1<<50)||x>((__int128)1<<50)){cerr<<"overflow\n";abort();}I y=x;maxabs=max(maxabs,y<0?-y:y);return y;}
int lead(V const&v){for(int i=0;i<D;i++)if(v[i])return i;return D;}
void sub(V&a,V const&b,I q,int p=0){for(int i=p;i<D;i++)a[i]=ck((__int128)a[i]-(__int128)q*b[i]);}
void neg(V&a){for(auto&x:a)x=-x;}
I floorq(I a,I b){assert(b>0);return a/b-(a%b<0);}
struct L{array<V,D> a{};array<int,D> pv{};int r=0;
 void normalize(){for(int j=0;j<r;j++){int p=lead(a[j]);pv[j]=p;assert(p<D);if(a[j][p]<0)neg(a[j]);for(int i=0;i<j;i++){I q=floorq(a[i][p],a[j][p]);if(q)sub(a[i],a[j],q,p);}}}
 void add(V v){int j=0;while(j<r){int p=lead(v),q=pv[j];if(p==D){normalize();return;}if(p<q)break;if(p>q){j++;continue;}while(v[p]){I m=a[j][p]/v[p];sub(a[j],v,m,p);swap(a[j],v);}if(a[j][p]<0)neg(a[j]);j++;}if(lead(v)<D){assert(r<D);for(int k=r;k>j;k--)a[k]=a[k-1];a[j]=v;r++;}normalize();}
 V reduce(V v)const{for(int j=0;j<r;j++){int p=pv[j];I q=floorq(v[p],a[j][p]);if(q)sub(v,a[j],q,p);}return v;}
 void sat2(){while(true){array<unsigned,D> bas{},tag{};unsigned dep=0;for(int j=0;j<r;j++){unsigned x=0,t=1u<<j;for(int i=0;i<D;i++)if(a[j][i]&1)x|=1u<<i;while(x){int i=__builtin_ctz(x);if(!bas[i]){bas[i]=x;tag[i]=t;break;}x^=bas[i];t^=tag[i];}if(!x){dep=t;break;}}if(!dep)return;V v{};for(int j=0;j<r;j++)if(dep>>j&1)sub(v,a[j],-1);for(auto&x:v){assert(x%2==0);x/=2;}assert(lead(reduce(v))<D);add(v);}}
 bool distinct()const{if(r==D){I prod=1;for(int j=0;j<r&&prod<N;j++)prod*=a[j][pv[j]];if(prod<N)return false;}array<V,N> s{};for(int i=1;i<N;i++){s[i][i-1]=1;s[i]=reduce(s[i]);}sort(s.begin(),s.end());for(int i=1;i<N;i++)if(s[i]==s[i-1])return false;return true;}
};
struct Rel{int u,v;V vec;};vector<Rel> rel;array<array<int,S>,S> rid;vector<int> masks[4];array<V,S> sumvec{};
using Cycle=vector<int>;vector<Cycle> cycles;
void init(){for(int m=0;m<S;m++){int k=__builtin_popcount((unsigned)m);if(k==2||k==3)masks[k].push_back(m);for(int i=1;i<N;i++)sumvec[m][i-1]=(m>>i)&1;rid[m].fill(-1);}for(int k:{2,3})for(int a:masks[k])for(int b:masks[k])if(a<b&&!(a&b)){V v=sumvec[a];sub(v,sumvec[b],1);int i=rel.size();rel.push_back({a,b,v});rid[a][b]=rid[b][a]=i;}assert((int)rel.size()==NR);
 array<int,N> p; iota(p.begin(),p.end(),0);do{if(p[1]>p.back())continue;array<int,N> t;for(int i=0;i<N;i++)t[i]=(1<<p[i])|(1<<p[(i+1)%N])|(1<<p[(i+2)%N]);Cycle c;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){int a=t[i]&~t[j],b=t[j]&~t[i];if(__builtin_popcount((unsigned)a)<2)continue;int q=rid[a][b];assert(q>=0);c.push_back(q);}sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());cycles.push_back(move(c));}while(next_permutation(p.begin()+1,p.end()));sort(cycles.begin(),cycles.end());cycles.erase(unique(cycles.begin(),cycles.end()),cycles.end());mt19937 gen(20261214);shuffle(cycles.begin(),cycles.end(),gen);cerr<<"N="<<N<<" rels="<<rel.size()<<" cycles="<<cycles.size()<<"\n";
}
vector<int> forced(L const& l){vector<int> f;vector<pair<V,int>> vv;for(int k:{2,3}){vv.clear();for(int m:masks[k])vv.push_back({l.reduce(sumvec[m]),m});sort(vv.begin(),vv.end());for(size_t i=0,j;i<vv.size();i=j){for(j=i+1;j<vv.size()&&vv[j].first==vv[i].first;j++);for(size_t x=i;x<j;x++)for(size_t y=x+1;y<j;y++){int r=rid[vv[x].second][vv[y].second];if(r>=0)f.push_back(r);}}}return f;}
int mapmask(int a,array<int,N>const&col){int m=0;while(a){int i=__builtin_ctz((unsigned)a);a&=a-1;m|=1<<col[i];}return m;}
struct Canon{vector<int> const&f;int same[N][N]{},opp[N][N]{};array<int,N> twin;B best;array<bool,NR> pres{};using C=array<int,N>;
 Canon(vector<int>const&ff):f(ff){best.fill(UINT64_MAX);for(int id:f){pres[id]=1;auto[a,b,v]=rel[id];for(int i=0;i<N;i++)if(((a|b)>>i)&1)for(int j=i+1;j<N;j++)if(((a|b)>>j)&1){if(((a>>i)&1)==((a>>j)&1)){same[i][j]++;same[j][i]++;}else{opp[i][j]++;opp[j][i]++;}}}
 iota(twin.begin(),twin.end(),0);auto root=[&](int i){while(i!=twin[i])i=twin[i];return i;};for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(root(i)!=root(j)){bool ok=true;for(int v=0;v<N;v++)if(v!=i&&v!=j&&(same[i][v]!=same[j][v]||opp[i][v]!=opp[j][v])){ok=false;break;}if(ok){int m=(1<<i)|(1<<j);auto sw=[&](int x){return ((x>>i)^(x>>j))&1?x^m:x;};for(int id:f){auto&r=rel[id];if(!pres[rid[sw(r.u)][sw(r.v)]]){ok=false;break;}}}if(ok)twin[root(j)]=root(i);}for(int i=0;i<N;i++)twin[i]=root(i);
 }
 int refine(C&col,int num){while(true){array<array<uint64_t,N>,N> sig{};C order; iota(order.begin(),order.end(),0);for(int i=0;i<N;i++){sig[i][0]=col[i];int z=1;for(int j=0;j<N;j++)if(j!=i)sig[i][z++]=(uint64_t(col[j])<<32)|(uint64_t(same[i][j])<<16)|opp[i][j];sort(sig[i].begin()+1,sig[i].end());}sort(order.begin(),order.end(),[&](int i,int j){return sig[i]<sig[j];});int nc=0;for(int z=0;z<N;z++){if(!z||sig[order[z]]!=sig[order[z-1]])nc++;col[order[z]]=nc-1;}if(nc==num)return num;num=nc;}}
 void go(C col,int num){num=refine(col,num);if(num==N){B b{};for(int id:f){auto&r=rel[id];int j=rid[mapmask(r.u,col)][mapmask(r.v,col)];assert(j>=0);b[j>>6]|=1ULL<<(j&63);}if(b<best)best=b;return;}C sz{};for(int i=0;i<N;i++)sz[col[i]]++;int t=-1;for(int j=0;j<num;j++)if(sz[j]>1&&(t<0||sz[j]<sz[t]))t=j;assert(t>=0);array<bool,N> seen{};for(int v=0;v<N;v++)if(col[v]==t&&!seen[twin[v]]){seen[twin[v]]=1;C c=col;for(int j=0;j<N;j++)if(c[j]>t||(c[j]==t&&j!=v))c[j]++;go(c,num+1);}}
 B run(){C c{};go(c,1);return best;}
};
unordered_set<B,Hash> memo;uint64_t nodes=0,leaves=0,hits=0,infeas=0,forbid=0,branches=0;int maxdepth=0, budget=64;bool noPair=false;uint64_t lim=0;
bool cyclic_feasible(L const&l){
 int r=l.r;if(!r)return true;I mod=1;for(int j=0;j<r;j++)mod=ck((__int128)mod*l.a[j][l.pv[j]]);
#ifdef UNIQUE_INV
 mod=mod&(-mod); // only the 2-primary character is constrained
#endif
 if(mod==1)return true;
 vector<V> tor;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){V v{};if(i)v[i-1]=1;v[j-1]=-1;V d=v;for(int k=0;k<r;k++){int p=l.pv[k];I a=v[p],b=l.a[k][p];if(!a)continue;I g=gcd(a,b);a/=g;b/=g;for(int t=p;t<D;t++)v[t]=ck((__int128)b*v[t]-(__int128)a*l.a[k][t]);I z=0;for(I w:v)z=gcd(z,w);if(z>1)for(I&w:v)w/=z;}if(lead(v)==D){
#ifdef UNIQUE_INV
 V z=d;for(I& w:z)w=ck((__int128)w*mod);if(lead(l.reduce(z))<D)continue;
#endif
 tor.push_back(d); }}
 if(tor.empty())return true;array<I,D> x{};auto rem=[&](__int128 z){I a=z%mod;return a<0?a+mod:a;};auto go=[&](auto&&self,int j)->bool{if(j<0){for(auto&d:tor){__int128 z=0;for(int t=0;t<r;t++)z+=(__int128)d[l.pv[t]]*x[t];if(!rem(z))return false;}return true;}__int128 z=0;for(int t=j+1;t<r;t++)z+=(__int128)l.a[j][l.pv[t]]*x[t];I rhs=rem(-z),a=l.a[j][l.pv[j]];I g=gcd(mod,a);if(rhs%g)return false;I step=mod/g, base=0;
 // Solve the reduced congruence by extended Euclid. Moduli in these
 // exact runs are small; bounded 128-bit intermediates preserve arithmetic.
 if(step>1){I aa=a/g,bb=step,x0=1,x1=0;while(bb){I q=aa/bb,t=aa%bb;aa=bb;bb=t;I z=ck((__int128)x0-(__int128)q*x1);x0=x1;x1=z;}assert(aa==1);base=I(((__int128)x0*(rhs/g))%step);if(base<0)base+=step;}
 for(I v=base;v<mod;v+=step){x[j]=v;if(self(self,j-1))return true;}return false;};return go(go,r-1);
}
bool pairfreeL(L const& l){array<V,choose(N,2)> x{};int i=0;for(int m:masks[2])x[i++]=l.reduce(sumvec[m]);sort(x.begin(),x.end());return adjacent_find(x.begin(),x.end())==x.end();}
bool valid(L const&l){if(!l.distinct())return false;if(noPair&&!pairfreeL(l))return false;
#ifdef FEW_INV_DIFFS
 assert(noPair);int invol=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){V z{};if(i)z[i-1]=2;z[j-1]=-2;if(lead(l.reduce(z))==D&&++invol>1)return false;}
#endif
#if defined(CYCLIC) || defined(UNIQUE_INV)
 return cyclic_feasible(l);
#else
 return true;
#endif
}
L child(L const&l,int id){L c=l;c.add(rel[id].vec);
#if !defined(CYCLIC) && !defined(UNIQUE_INV) && !defined(FEW_INV_DIFFS) && !defined(ANY_GROUP)
 c.sat2();
#endif
 return c;}
bool pairfree(vector<int>const&f){for(int id:f)if(__builtin_popcount((unsigned)rel[id].u)==2)return false;return true;}
bool prove(L const&l,int depth){nodes++;maxdepth=max(maxdepth,depth);if(nodes%100000==0)cerr<<"progress "<<nodes<<" leaves="<<leaves<<" hits="<<hits<<" infeas="<<infeas<<" memo="<<memo.size()<<" depth="<<maxdepth<<"\n";if(lim&&nodes>=lim)exit(2);
 vector<int> f=forced(l);if(noPair&&!pairfree(f)){forbid++;return true;}B key=Canon(f).run();if(memo.count(key)){hits++;return true;}
 array<int,NR> st;st.fill(-2);for(int i:f)st[i]=-1;int best=1000,samples=0;vector<int> opts;
 struct VH{size_t operator()(V const&v)const{size_t h=0;for(I a:v)h^=uint64_t(a)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
 // A relation's class up to sign identifies its quotient extension. Cache
 // equal classes and also equal resulting HNFs, avoiding repeated children.
 unordered_map<V,int,VH> quotient;vector<L> kids;unordered_map<string,int> hk;
 auto eval=[&](int id){if(st[id]!=-2)return st[id];if(noPair&&__builtin_popcount((unsigned)rel[id].u)==2)return st[id]=-3;V a=l.reduce(rel[id].vec),b=rel[id].vec;neg(b);b=l.reduce(b);if(b<a)a=b;auto it=quotient.find(a);if(it!=quotient.end())return st[id]=it->second;
  L cc=child(l,id);int k=-3;if(!valid(cc))infeas++;else{string ky;ky.reserve(cc.r*D*sizeof(I));for(int j=0;j<cc.r;j++)ky.append(reinterpret_cast<char const*>(cc.a[j].data()),D*sizeof(I));auto q=hk.find(ky);if(q!=hk.end())k=q->second;else{k=kids.size();hk.emplace(move(ky),k);kids.push_back(move(cc));}}quotient.emplace(a,k);return st[id]=k;};
 for(auto&c:cycles){bool ok=true;for(int id:c)if(st[id]==-1){ok=false;break;}if(!ok)continue;vector<int> o;for(int id:c){int v=eval(id);if(v>=0&&find(o.begin(),o.end(),v)==o.end())o.push_back(v);if((int)o.size()>=best)break;}if((int)o.size()<best){best=o.size();opts=move(o);}if(best<=1||++samples>=budget)break;}
 if(best==1000){cerr<<"OBSTRUCTION\n";for(int j=0;j<l.r;j++){for(I v:l.a[j])cerr<<v<<' ';cerr<<'\n';}return false;}if(!best){leaves++;memo.insert(key);return true;}
 for(int id:opts){branches++;if(!prove(kids[id],depth+1))return false;}memo.insert(key);return true;
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;budget=argc>2?atoi(argv[2]):64;lim=argc>3?strtoull(argv[3],nullptr,10):0;init();for(int k:{2,3}){if(mode&&mode!=k)continue;noPair=k==3;memo.clear();int u=(1<<k)-1,v=u<<k;L l=child(L{},rid[u][v]);assert(valid(l));auto start=chrono::steady_clock::now();if(!prove(l,1)){cerr<<"FAIL root="<<k<<"\n";return 1;}cerr<<"PASS root="<<k<<" nodes="<<nodes<<" leaves="<<leaves<<" hits="<<hits<<" infeas="<<infeas<<" forbidden="<<forbid<<" memo="<<memo.size()<<" branches="<<branches<<" maxdepth="<<maxdepth<<" maxabs="<<maxabs<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";} }
