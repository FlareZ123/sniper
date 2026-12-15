// Agent118: exact correlated two-arrival transfer on a Ferrers-visible age quotient.
// Uses A68 hidden geometry polynomial and A43/A118 nested visible boards.
// Two departures share one physical completion; the frozen survivors are p=t-2.
// Full layers overwritten in disjoint two-age fibres and rotated by two.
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
#include <vector>
#include <omp.h>
using namespace std;
using V=int16_t; using C=uint64_t; using I=int64_t;
constexpr int CAP=32760, SENT=32767, J=19;
int n,t,L,G,K0,B,K1,sgn,A,D,H; vector<int> board,young; int divi,offset; uint64_t magic;
int pc(unsigned m){return __builtin_popcount(m);} int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,board[min(j,(int)board.size()-1)]);}
int upper(int b,int j){return b-min(b,young[min(j,(int)young.size()-1)]);}
unsigned hidden(int b,int k,int j,unsigned U){int a=threshold(b,k,j),z=upper(b,j);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
int detail(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
struct PList{vector<C> c;bool ready=false;}; PList pats[J][J];
const vector<C>& patterns(int b,int k){auto &p=pats[b][k];if(p.ready)return p.c;p.ready=true;
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){p.c.push_back(c);return;}unsigned Q=hidden(b,k,j,U);for(unsigned V=U^Q;V;V&=V-1){int a=__builtin_ctz(V);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=largest(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};
 rec(0,(1u<<b)-1,0);sort(p.c.begin(),p.c.end());assert(adjacent_find(p.c.begin(),p.c.end())==p.c.end());return p.c;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int T=threshold(b,k,j),Z=upper(b,j),a=q[j];if(T<=a&&a<Z){unsigned Q=hidden(b,k,j,U);assert(Q);a=largest(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair {uint32_t newest,oldest;}; using Maps=map<tuple<int,int,int>,vector<Pair>>;
Maps maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l<=k+1&&(l<=k||h<l));auto [it,fresh]=maps[b].try_emplace({k,l,h});auto&v=it->second;if(fresh){auto &p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct Row{int m,k,off,P,nh,R;int gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]);}}
int floorDiv(I x,I d){assert(d>0);return int(x/d-(x<0&&x%d));}
void setdiv(int d){assert(d>0);divi=d;}
inline V down(I x){int v=floorDiv(x,divi);assert(-CAP<=v&&v<=CAP);return V(v);}
struct Line {I a=0,b=0;};
Line sub(Line a,Line b){return {a.a-b.a,a.b-b.b};}
void add(Line &a,Line b,int w){a.a+=w*b.a;a.b+=w*b.b;}
struct Poly {I a=0,b=0,c=0;I at(I x)const{return a+x*(b+c*x);}};
I qmin(Poly f,int l,int u){
 assert(l<=u);I z=min(f.at(l),f.at(u));
 if(f.c>0){I k=-f.b/(2*f.c);k=max<I>(l,min<I>(u,k));z=min(z,f.at(k));if(k<u)z=min(z,f.at(k+1));if(k>l)z=min(z,f.at(k-1));}
 return z;
}
struct Coeff {I c0,c1,c2,c3,beta;};
Coeff coeff(Line B,Line Z,Line F){return {B.a+I(G)*F.a,Z.a-F.a,B.b+I(G)*F.b,Z.b-F.b,F.b};}
I eval(Coeff c,int H,bool rel){
 assert(H>=0&&H<=G);int d=G-H;
 Poly diag{c.c0,c.c1+c.c2,c.c3};
 if(!rel){
  if(!d)return diag.at(G);
  if(d==1||c.beta<0){I k=H+1;diag.a+=c.beta*k*k;diag.b-=2*c.beta*k;diag.c+=c.beta;}
  else diag.a+=c.beta;
  return qmin(diag,0,H);
 }
 assert(H>0);
 if(!d){I base=c.c0+c.c1*G;return base+min<I>(0,(c.c2+c.c3*G)*(G-1));}
 I best=min(qmin({c.c0,c.c1,0},1,H),qmin({c.c0-c.c2,c.c1+c.c2-c.c3,c.c3},1,H));
 if(c.beta<0){I k=H;diag.a+=c.beta*k*(k+1);diag.b-=c.beta*(2*k+1);diag.c+=c.beta;}
 else if(d==1){diag.a+=c.beta*(H+1);diag.b-=c.beta;}
 else diag.a+=c.beta;
 return min(best,qmin(diag,0,H-1));
}
// Frozen visible hole z (z==k means hidden). Return all possible two newest
// terminal addresses, then analogous two oldest addresses (insert y before x).
struct Link {size_t idx=0;int bits=0;bool valid=false;};
Link link(const Row&r,int a,int b,int z,int w,bool oldest){
 int k=r.nh;if(z==w&&z<k)return {};
 int bits=(z<k)+2*(w<k);
 if(z==k&&w==k)return {size_t(r.off+a),bits,true};
 auto rank=[&](const Pair&x){return oldest?x.oldest:x.newest;};
 if(z==k||w==k){int j=z<k?z:w;return {size_t(rows[b+1][r.target[j]].off)+rank(r.mp[j][a]),bits,true};}
 auto &q=rows[b+1][r.target[z]];int j=w-(w>z);return {size_t(rows[b+2][q.target[j]].off)+rank(q.mp[j][rank(r.mp[z][a])]),bits,true};
}
// Calculate second-row linear coefficients for each first arrival z.
// Inserting the second oldest visible car y removes its hole and redirects
// exactly its interval to the previous remaining visible hole or failure.
struct Second {Line base{};Line remove[J]{};};
Second second(const Row&r,int z,const V f[J][J]){
 int k=r.nh;Second s;int prev=-1,last=-1,ids[J],gaps[J],q=0;
 for(int j=0;j<k;j++)if(j!=z){ids[q++]=j;last=j;}
 s.base={I(G)*f[z][k],-f[z][k]};
 for(int i=0;i<q;i++){
  int j=ids[i],next=i+1<q?ids[i+1]:k,g=0;
  for(int l=j;l<next;l++)g+=r.gaps[l];
  gaps[i]=g;s.base.a+=I(g)*f[z][j];
  int pred=i?ids[i-1]:-1;I delta=(pred<0?0:f[z][pred])-f[z][j];
  s.remove[j]={I(g)*delta,j==last?delta:0};
 }
 if(last>=0)s.base.b+=f[z][last];return s;
}
struct Scratch{vector<V> out[4];};
void job(int p,int S,Scratch &scratch){
 int b=pc(S),h=p-b;bool full=p==t-2;
 auto&cur=layers[p][S];const V* ins[4]{};V* outs[4]{};V* partial[2]{};
 for(int v=0;v<4;v++){int age=S|(v<<p);auto &x=layers[p+2][age];ins[v]=x.data();if(full){scratch.out[v].resize(x.size());fill(scratch.out[v].begin(),scratch.out[v].end(),SENT);outs[v]=scratch.out[v].data();}}
 if(full)for(int yvis=0;yvis<=1;yvis++){auto&x=layers[p+1][(S<<1)|yvis];fill(x.begin(),x.end(),SENT);partial[yvis]=x.data();}
 for(const auto&r:rows[b]){
  int k=r.nh;
  for(int a=0;a<r.P;a++){
   V f[J][J]{};
   for(int z=0;z<=k;z++)for(int w=0;w<=k;w++){
    if(h+(z==k)+(w==k)>G||z==w&&z<k)continue;
    auto q=link(r,a,b,z,w,false);assert(q.valid&&ins[q.bits]);f[z][w]=ins[q.bits][q.idx];
   }
   Second sec[J];for(int z=0;z<=k;z++)sec[z]=second(r,z,f);
   // y is the old car released after the second park; absent when no release.
   // x is the old car released after the first park; absent in partial states.
   for(int y=0;y<=k+1;y++){
    if(!full&&y!=k+1)continue;if(h+(y==k)>G)continue;
    Line row[J]{},sum{};int ids[J],gaps[J],q=0;
    for(int z=0;z<=k;z++)if(y>=k||z!=y){
     row[z]=sec[z].base;
     if(y<k)add(row[z],sec[z].remove[y],1);
     if(z<k)ids[q++]=z;
    }
    for(int i=0;i<q;i++){int j=ids[i],next=i+1<q?ids[i+1]:k,g=0;for(int l=j;l<next;l++)g+=r.gaps[l];gaps[i]=g;add(sum,row[j],g);}
    Line last=q?row[ids[q-1]]:Line{},far=row[k];
    Coeff c=coeff(sum,last,far);
    // No first departure.
    V v=down(eval(c,h+(y==k),false));
    if(y==k+1){cur[r.off+a]=v;continue;}
    size_t i=y<k?size_t(rows[b+1][r.target[y]].off)+r.mp[y][a].oldest:r.off+a;
    V&v0=partial[y<k][i];v0=min(v0,v);
    // Full predecessor with first old hidden (if possible), or first old
    // visible at another vacancy. Inserting x redirects its whole first gap.
    if(h+(y==k)+1<=G){
     auto z=link(r,a,b,y,k,true);int bits=(y<k)*2;
     assert(z.valid);V&v1=outs[bits][z.idx];v1=min(v1,down(eval(c,h+(y==k)+1,true)));
    }
    for(int u=0;u<q;u++){
     int x=ids[u];Line before=u?row[ids[u-1]]:Line{},delta=sub(before,row[x]),ss=sum,ll=last;
     add(ss,delta,gaps[u]);if(u+1==q)ll=before;
     auto z=link(r,a,b,y,x,true);int bits=1+2*(y<k);
     assert(z.valid);V&v1=outs[bits][z.idx];v1=min(v1,down(eval(coeff(ss,ll,far),h+(y==k),false)));
    }
   }
  }
 }
 if(full){
  for(int v=0;v<4;v++){auto&x=layers[t][S|(v<<p)];for(V u:scratch.out[v])assert(u!=SENT);copy(scratch.out[v].begin(),scratch.out[v].end(),x.begin());}
  for(int yvis=0;yvis<=1;yvis++)for(V u:layers[t-1][(S<<1)|yvis])assert(u!=SENT);
 }
}
void step(){
 for(int p=0;p<=t-2;p++){
#pragma omp parallel
 {Scratch scratch;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch);}
 }
 vector<vector<V>> rotated(1u<<t);
 for(unsigned S=0;S<(1<<t);S++){unsigned dest=((S<<2)&((1u<<t)-1))|(S>>(t-2));rotated[dest].swap(layers[t][S]);}
 layers[t].swap(rotated);
}
I odd_empty(){
 I z=0;if(G)z+=I(G)*layers[1][0][0];
 for(auto v:layers[1][1])z+=v;return z;
}
void init(){
 int scale=max({1,A,abs(A-D*t)});size_t total=0,full=0;
 for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){
  int b=pc(S),h=p-b;auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();
  for(auto&r:rows[b]){
   int R=r.R;if(R==L)R+=h==G?h:sgn>0?h:0;
   int x=floorDiv(I(CAP)*sgn*(A-D*R),scale);
   assert(abs(x)<=CAP);fill(v.begin()+r.off,v.begin()+r.off+r.P,V(x));
  }
 }
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);printf(" block=2 sign=%d A=%d D=%d cap=%d full=%zu total=%zu\n",sgn,A,D,CAP,full,total);fflush(stdout);
}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto x:layers[p][S])printf("%d ",x);puts("");}
#endif
int main(int argc,char**argv){assert(argc==13);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&& (board.empty()||x<=board.back()));board.push_back(x);}stringstream ys(argv[8]);while(getline(ys,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(young.empty()||x<=young.back()));young.push_back(x);}sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);G=n-L;assert(n<=1000&&t>=2&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty()&&!young.empty());prepare();init();
#ifdef ORACLE
 dump();uint64_t rng=17;auto next=[&](){rng=rng*48271%2147483647;return int16_t(int(rng%(2*CAP+1))-CAP);};for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto &x:layers[p][S])x=next();dump();setdiv(n*n);step();dump();return 0;
#endif
 for(int h=0;h<=H;h+=2){int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,int(x));mx=max(mx,int(x));}
 assert(mn>=-CAP&&mx<=CAP);printf("%d %d %d %d %lld %d\n",h,mn,mx,int(layers[0][0][0]),(long long)odd_empty(),h?divi:0);fflush(stdout);if(h==H||mn>0||(mx<0&&h>=23))break;setdiv(max(1,int((I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP)));step();}
}
