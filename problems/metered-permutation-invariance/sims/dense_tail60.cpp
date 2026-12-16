// Exact signed whole-row Ferrers projection with capacity-correct leading tail types.
// A50/A43 visible projection; A60 dense (zero/one-hole) tail extension.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>
using namespace std;
using V=int16_t;using C=uint64_t;
constexpr int CAP=32760,SENT=32767,J=20;
int n,t,L,G,K0,B,K1,KT,sgn,A,D,H,divi,offset;uint64_t magic;
vector<int> board;
int pc(unsigned m){return __builtin_popcount(m);}int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,board[min(j,(int)board.size()-1)]);}
int detail(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
struct PList{vector<C> c;bool ready=false;};PList pats[J][J];
const vector<C>& patterns(int b,int k){auto&p=pats[b][k];if(p.ready)return p.c;p.ready=true;
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){p.c.push_back(c);return;}int T=threshold(b,k,j);for(int a=0;a<T;a++)if(U>>a&1)rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));int a=largest(U);if(a>=T)rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));};
 rec(0,(1u<<b)-1,0);sort(p.c.begin(),p.c.end());assert(adjacent_find(p.c.begin(),p.c.end())==p.c.end());return p.c;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int T=threshold(b,k,j),a=q[j]<T?q[j]:largest(U);assert(U>>a&1);if(q[j]>=T)assert(a>=T);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair{uint32_t newest,oldest;};using Maps=map<tuple<int,int,int>,vector<Pair>>;Maps maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l<=k+1&&(l<=k||h<l));auto[it,fresh]=maps[b].try_emplace({k,l,h});auto&v=it->second;if(fresh){auto&p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);}}return v.data();}
struct TRow{unsigned rep;int r,far=-1,oldfar=-1,oldlead=-1;vector<pair<int,int>> part,of;vector<int> sub;};
vector<TRow> types[J];vector<int> tid[J];
int typ(int h,unsigned m){assert(h<=G&&h<=t&&m<(1u<<h));int x=tid[h][m];assert(x>=0);return x;}
template<class F> void subsets(unsigned m,F f){for(unsigned s=m;;s=(s-1)&m){f(s);if(!s)break;}}
template<class T> void dedup(vector<T>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
void prepare_tail(){for(int h=0;h<=min(G,t);h++){unsigned full=(1u<<h)-1;int k=min(h,KT);unsigned low=(1u<<k)-1;map<pair<int,int>,int> keys;tid[h].assign(full+1,-1);
 for(unsigned m=0;m<=full;m++){if(h==G&&m!=full)continue;pair<int,int> key{int(m&low),pc(m&~low)};auto[it,fresh]=keys.try_emplace(key,types[h].size());if(fresh){TRow r{};r.rep=m;r.r=pc(m);types[h].push_back(r);}tid[h][m]=it->second;}}
 for(int h=0;h<t&&h<=G;h++){unsigned full=(1u<<h)-1;for(auto&r:types[h]){unsigned m=r.rep,rest=full^m;if(h==G)continue;
  if(h+1<G)r.far=typ(h+1,m);
  if(h+1==G)r.part.emplace_back(typ(h+1,(1u<<(h+1))-1),G-r.r);
  else subsets(rest,[&](unsigned s){r.part.emplace_back(typ(h+1,m|s|(1u<<h)),pc(s)+1);});
  if(h+1<G){r.oldfar=typ(h+1,m<<1);subsets(rest,[&](unsigned s){int to=typ(h+1,m|s|(1u<<h));if(h+2<G)r.of.emplace_back(to,pc(s)+1);r.of.emplace_back(to,h-r.r+2);});}
  if(h+1<G||m==full){r.oldlead=typ(h+1,(m<<1)|1);subsets(m,[&](unsigned s){r.sub.push_back(typ(h,s));});}
  dedup(r.part);dedup(r.of);dedup(r.sub);
 }} }
struct Row{int m,k,off,P,nh,R;int gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
void prepare(){prepare_tail();mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++){int b=pc(S),h=p-b;if(b<=L&&h<=G)layers[p][S].resize(nc[b]*types[h].size());}}}
inline V down(int z){int v=z+offset;assert(v>=0);uint32_t q=(uint64_t(v)*magic)>>32;int r=int(q)-CAP;assert(-CAP<=r&&r<=CAP);return r;}
void setdiv(int d){divi=d;offset=CAP*d;magic=((UINT64_C(1)<<32)+d-1)/d;assert(2ull*CAP*d*d<(1ull<<32));}
struct Scratch{vector<V> f,l;vector<int> P,z,v;};
void job(int p,int S,Scratch&sc){int b=pc(S),h=p-b,nt=types[h].size(),nn=h<G?types[h+1].size():0;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V*low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;V*of=nullptr,*ol=nullptr;
 if(full){if(h<G){sc.f.resize(far.size());fill(sc.f.begin(),sc.f.end(),SENT);of=sc.f.data();}if(b<L){auto&old=layers[t][S|(1u<<p)];sc.l.resize(old.size());fill(sc.l.begin(),sc.l.end(),SENT);ol=sc.l.data();}}
 sc.P.resize(nt);sc.z.resize(nt);sc.v.resize(nt);auto&P=sc.P;auto&z=sc.z;auto&v=sc.v;
 for(const auto&r:rows[b]){int k=r.nh;const V*in[J];V*out[J];for(int j=0;j<k;j++){size_t off=size_t(rows[b+1][r.target[j]].off)*nt;in[j]=low+off;if(full)out[j]=ol+off;}
  for(int a=0;a<r.P;a++){size_t idx=size_t(r.off+a);const V*u=h<G?far.data()+idx*nn:nullptr;V*fo=of?of+idx*nn:nullptr;
   for(int i=0;i<nt;i++){auto&tr=types[h][i];int w[J+1];w[0]=0;int q=0;for(int j=0;j<k;j++){w[j+1]=in[j][size_t(r.mp[j][a].newest)*nt+i];q+=r.gaps[j]*w[j+1];}P[i]=q;z[i]=w[k];v[i]=tr.far>=0?u[tr.far]:0;
    int tm=0;if(h<G){tm=INT32_MAX;for(auto[to,wt]:tr.part)tm=min(tm,wt*int(u[to])+(G-tr.r-wt)*v[i]);assert(tm<INT32_MAX);}
    int val=q+tr.r*z[i]+tm;cur[idx*nt+i]=down(val);
    if(full){for(int j=0;j<k;j++){int d=w[j]-w[j+1];V&dst=out[j][size_t(r.mp[j][a].oldest)*nt+i];dst=min(dst,down(val+(r.gaps[j]+(j+1==k?tr.r:0))*d));}}
   }
   if(fo)for(int i=0;i<nt;i++){auto&tr=types[h][i];if(tr.oldfar>=0){int q=INT32_MAX;for(auto[to,wt]:tr.of)q=min(q,wt*int(u[to])+(G-tr.r-wt)*v[i]);assert(q<INT32_MAX);V&dst=fo[tr.oldfar];dst=min(dst,down(P[i]+tr.r*z[i]+q));}
    if(tr.oldlead>=0){int q=INT32_MAX;for(int s:tr.sub)q=min(q,P[s]+(tr.r+1)*z[s]+(G-tr.r-1)*v[s]);assert(q<INT32_MAX);V&dst=fo[tr.oldlead];dst=min(dst,down(q));}}
  }
 }
 if(full){if(of){assert(find(sc.f.begin(),sc.f.end(),SENT)==sc.f.end());copy(sc.f.begin(),sc.f.end(),far.begin());}if(ol){assert(find(sc.l.begin(),sc.l.end(),SENT)==sc.l.end());copy(sc.l.begin(),sc.l.end(),layers[t][S|(1u<<p)].begin());}}
}
void step(){for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch sc;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,sc);}}
 vector<vector<V>>rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++){unsigned dst=((S<<1)&((1u<<t)-1))|(S>>(t-1));rotated[dst].swap(layers[t][S]);}layers[t].swap(rotated);}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
void init(){int scale=max({1,A,abs(A-D*t)});size_t total=0,full=0;for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){int b=pc(S),h=p-b;auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();size_t nt=types[h].size();for(auto&r:rows[b])for(size_t i=0;i<nt;i++){int R=r.R;if(R==L)R+=types[h][i].r;int f=floorDiv(int64_t(CAP)*sgn*(A-D*R),scale);assert(abs(f)<=CAP);for(size_t a=0;a<size_t(r.P);a++)v[(size_t(r.off)+a)*nt+i]=f;}}
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" KT=%d sign=%d A=%d D=%d cap=%d full=%zu total=%zu\n",KT,sgn,A,D,CAP,full,total);fflush(stdout);}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto x:layers[p][S])printf("%d ",x);puts("");}
#endif
int main(int argc,char**argv){assert(argc==13);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(board.empty()||x<=board.back()));board.push_back(x);}KT=atoi(argv[8]);sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);G=n-L;assert(t>=1&&t<=12&&L>=1&&L<=19&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&KT>=0&&KT<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty());prepare();init();
#ifdef ORACLE
 dump();uint64_t rng=17;for(int p=0;p<=t;p++)for(auto&v:layers[p])for(auto&x:v){rng=rng*48271%2147483647;x=int(rng%(2*CAP+1))-CAP;}dump();setdiv(n);step();dump();return 0;
#endif
 for(int h=0;h<=H;h++){int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,int(x));mx=max(mx,int(x));}
 assert(mn>=-CAP&&mx<=CAP);printf("%d %d %d %d %d\n",h,mn,mx,layers[0][0][0],h?divi:0);fflush(stdout);if(h==H||mn>0||(mx<0&&h>=23))break;setdiv(max(1,(n*max(abs(mn),abs(mx))+CAP-1)/CAP));step();}
}
