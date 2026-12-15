// Agent118: multi-capacity grouped visible Ferrers age quotient.
// A101 exact group geometry + A43/A118 insertion-closed selected visible ranks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <tuple>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std;
using V=int16_t;using C=uint64_t;
constexpr int CAP=32760,SENT=32767,J=20;
int n,t,m,G,K0,B,K1,Aold,Y,sgn,A,D,H;int cap[J];C stride[J];int divi,offset;uint64_t magic;
int pc(unsigned m){return __builtin_popcount(m);}int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int detail(int b,int lo){return min(b,max(K0,lo+K1));}
unsigned hidden(int b,int k,int j,unsigned U){int a=j<k?b:min(b,Aold),z=b-min(b,Y);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
C append_group(C z,unsigned ages,int j){for(;ages;ages&=ages-1)z|=C(__builtin_ctz(ages))<<(4*j++);return z;}
unsigned take_largest(unsigned U,int c){unsigned q=0;while(c--){unsigned b=1u<<largest(U);q|=b;U^=b;}return q;}
int next_end(int cuts,int j){return __builtin_ctz(unsigned(cuts)>>j)+j+1;}
struct PList{vector<C> c;bool ready=false;};map<tuple<int,int,int>,PList> pats;
const vector<C>& patterns(int b,int k,int cuts){
 auto &p=pats[{b,k,cuts}];if(p.ready)return p.c;p.ready=true;
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C code){
  if(j==b){assert(!U);p.c.push_back(code);return;}
  int e=next_end(cuts,j),c=e-j;unsigned Q=hidden(b,k,j,U),E=U^Q;
  for(unsigned S=E;;S=(S-1)&E){int v=c-pc(S);if(v>=0&&v<=pc(Q)){unsigned W=S|take_largest(Q,v);rec(e,U^W,append_group(code,W,j));}if(!S)break;}
 };
 rec(0,(1u<<b)-1,0);sort(p.c.begin(),p.c.end());assert(adjacent_find(p.c.begin(),p.c.end())==p.c.end());return p.c;
}
C canon(int b,int k,int cuts,const int*q){
 unsigned U=(1u<<b)-1;C code=0;
 for(int j=0;j<b;){int e=next_end(cuts,j);unsigned Q=hidden(b,k,j,U),S=0;int v=0;
  for(int z=j;z<e;z++){int a=q[z],T=j<k?b:min(b,Aold),Z=b-min(b,Y);if(T<=a&&a<Z)v++;else S|=1u<<a;}
  assert((S&U)==S&&v<=pc(Q));unsigned W=S|take_largest(Q,v);assert(pc(W)==e-j);code=append_group(code,W,j);U^=W;j=e;
 }
 assert(!U);return code;
}
int rankcode(int b,int k,int cuts,const int*q){C c=canon(b,k,cuts,q);auto&v=patterns(b,k,cuts);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair{uint32_t newest,oldest;};
map<tuple<int,int,int,int,int,int>,vector<Pair>> maps;
const Pair* getmap(int b,int k,int cuts,int l,int cuts2,int j){
 auto [it,fresh]=maps.try_emplace({b,k,cuts,l,cuts2,j});auto&v=it->second;
 if(fresh){auto &p=patterns(b,k,cuts);v.resize(p.size());
  for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int i=0;i<b;i++)q[i]=(p[a]>>(4*i))&15;
   for(int i=0;i<=b;i++)qq[i]=i==j?b:q[i-(i>j)];v[a].newest=rankcode(b+1,l,cuts2,qq);
   for(int i=0;i<=b;i++)qq[i]=i==j?0:q[i-(i>j)]+1;v[a].oldest=rankcode(b+1,l,cuts2,qq);
  }
 }return v.data();
}
struct Row{C code;int k,cuts,P;size_t off;int c[J],start[J],target[J];const Pair* mp[J];};
vector<Row> rows[J];size_t nc[J];vector<vector<V>> layers[J];unordered_map<C,int> rankocc;
void prepare(){
 Row tmp{};
 function<void(int,int,int,int,C)> rec=[&](int g,int b,int lo,int cuts,C code){
  if(g==m){Row z=tmp;z.code=code;z.k=detail(b,lo);z.cuts=cuts;z.P=patterns(b,z.k,cuts).size();rows[b].push_back(z);return;}
  tmp.start[g]=b;for(int c=0;c<=cap[g]&&b+c<=t;c++){tmp.c[g]=c;rec(g+1,b+c,lo+(g<B?c:0),cuts|(c?(1<<(b+c-1)):0),code+stride[g]*c);}
 };
 rec(0,0,0,0,0);
 for(int b=0;b<=t;b++){auto&v=rows[b];sort(v.begin(),v.end(),[](auto&a,auto&b){return a.code<b.code;});for(size_t j=0;j<v.size();j++){auto&r=v[j];r.off=nc[b];nc[b]+=r.P;rankocc[r.code]=j;}}
 for(int b=0;b<t;b++)for(auto&r:rows[b])for(int g=0;g<m;g++)if(r.c[g]<cap[g]){auto it=rankocc.find(r.code+stride[g]);assert(it!=rankocc.end());r.target[g]=it->second;auto&z=rows[b+1][r.target[g]];r.mp[g]=getmap(b,r.k,r.cuts,z.k,z.cuts,r.start[g]);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}
}
inline V down(int z){int v=z+offset;assert(v>=0);uint32_t q=(uint64_t(v)*magic)>>32;int r=int(q)-CAP;assert(-CAP<=r&&r<=CAP);return r;}
void setdiv(int d){divi=d;offset=CAP*d;magic=((UINT64_C(1)<<32)+d-1)/d;assert(2ull*CAP*d*d<(1ull<<32));}
struct Scratch{vector<V> f,l;};
void job(int p,int S,Scratch &scratch){
 int b=pc(S),h=p-b;auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=layers[p+1][S|(1u<<p)].data();bool full=p==t-1;
 V *of=nullptr,*ol=nullptr;
 if(full){if(h<G){scratch.f.resize(far.size());of=scratch.f.data();fill(scratch.f.begin(),scratch.f.end(),SENT);}auto&old=layers[t][S|(1u<<p)];scratch.l.resize(old.size());fill(scratch.l.begin(),scratch.l.end(),SENT);ol=scratch.l.data();}
 for(const auto&r:rows[b]){
  // Each nonfull group has the capacity of itself and all following full
  // groups until the next nonfull group; a full prefix fails.
  int ids[J],gaps[J],counts[J],k=0;const V* in[J];V*out[J];const Pair* mp[J];
  for(int g=0;g<=m;g++){int c=g<m?r.c[g]:h,C0=g<m?cap[g]:G;
   if(c==C0){if(k)gaps[k-1]+=C0;continue;}
   ids[k]=g;gaps[k]=C0;counts[k]=c;
   if(g<m){auto off=rows[b+1][r.target[g]].off;in[k]=low+off;if(full)out[k]=ol+off;mp[k]=r.mp[g];}
   else{in[k]=far.data()+r.off;if(full)out[k]=of+r.off;mp[k]=nullptr;}
   k++;
  }
  assert(k>0);
  for(int a=0;a<r.P;a++){
   int w[J+1]{},base=0;
   for(int j=0;j<k;j++){w[j+1]=in[j][mp[j]?mp[j][a].newest:a];base+=gaps[j]*w[j+1]+counts[j]*min(0,w[j]-w[j+1]);}
   cur[r.off+a]=down(base);
   if(full)for(int j=0;j<k;j++){
    int u=w[j],v=w[j+1],C0=ids[j]<m?cap[ids[j]]:G,c=counts[j],d=min(0,u-v),val=base+d;
    if(c+1==C0){val=base+gaps[j]*(u-v)-c*d;if(j+1<k){int f=w[j+2];val+=counts[j+1]*(min(0,u-f)-min(0,v-f));}}
    V&q=out[j][mp[j]?mp[j][a].oldest:a];q=min(q,down(val));
   }
  }
 }
 if(full){
  if(of){for(V x:scratch.f)assert(x!=SENT);copy(scratch.f.begin(),scratch.f.end(),far.begin());}
  auto&v=layers[t][S|(1u<<p)];for(V x:scratch.l)assert(x!=SENT);copy(scratch.l.begin(),scratch.l.end(),v.begin());
 }
}
void step(){
 for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<p);S++)if(nc[pc(S)]&&p-pc(S)<=G)job(p,S,scratch);}
 }
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++){unsigned dest=((S<<1)&((1u<<t)-1))|(S>>(t-1));rotated[dest].swap(layers[t][S]);}layers[t].swap(rotated);
}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
void init(){
 int scale=max({1,A,abs(A-D*t)});size_t total=0,full=0;
 for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){
  int b=pc(S),h=p-b;auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();
  for(auto&r:rows[b]){
   int R=0;for(int g=0;g<=m;g++){int c=g<m?r.c[g]:h,C0=g<m?cap[g]:G;if(c==C0){R+=C0;continue;}if(sgn>0)R+=c;break;}
   int f=floorDiv(int64_t(CAP)*sgn*(A-D*R),scale);assert(abs(f)<=CAP);fill(v.begin()+r.off,v.begin()+r.off+r.P,V(f));
  }
 }
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=%d, young=%d, grouped=",n,t,n-G,K0,B,K1,Aold,Y);for(int g=0;g<m;g++)printf("%d,",cap[g]);printf(" tail=%d sign=%d A=%d D=%d cap=%d full=%zu total=%zu\n",G,sgn,A,D,CAP,full,total);fflush(stdout);
}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto x:layers[p][S])printf("%d ",x);puts("");}
#endif
int main(int argc,char**argv){
 assert(argc==13);n=atoi(argv[1]);t=atoi(argv[2]);K0=atoi(argv[3]);B=atoi(argv[4]);K1=atoi(argv[5]);Aold=atoi(argv[6]);Y=atoi(argv[7]);stringstream ss(argv[8]);string part;int L=0;C q=1;while(getline(ss,part,',')){int x=stoi(part);assert(x>0&&m<J-1&&q<=UINT64_MAX/(x+1));cap[m]=x;stride[m++]=q;q*=x+1;L+=x;}G=n-L;
 sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);
 assert(t>=1&&t<=12&&m>=1&&G>=0&&n<=1000&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=m&&K1>=0&&K1<=t&&Aold>=0&&Aold<=t&&Y>=0&&Y<=t&&abs(sgn)==1&&A>=0&&D>0);
 prepare();init();
#ifdef ORACLE
 dump();uint64_t rng=17;for(int p=0;p<=t;p++)for(auto &v:layers[p])for(auto &x:v){rng=rng*48271%2147483647;x=int(rng%(2*CAP+1))-CAP;}dump();setdiv(n);step();dump();return 0;
#endif
 for(int h=0;h<=H;h++){int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
  for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,int(x));mx=max(mx,int(x));}
  assert(mn>=-CAP&&mx<=CAP);printf("%d %d %d %d %d\n",h,mn,mx,layers[0][0][0],h?divi:0);fflush(stdout);if(h==H||mn>0||(mx<0&&h>=23))break;setdiv(max(1,(n*max(abs(mn),abs(mx))+CAP-1)/CAP));step();
 }
}
