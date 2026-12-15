// Agent118: selected oldest hidden-age membership plus affine anonymous leading run.
// For each visible state retain the leading-run membership of the first Q hidden ages,
// and two endpoint values interpolated in the number of anonymous leading-run occupants.
// Exact whole-row minimization before conservative affine compression.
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
constexpr int CAP=32760, SENT=32767, J=19, MASK=16;
int n,t,L,G,K0,B,K1,sgn,A,D,H,Q; vector<int> board,young; int divi,offset; uint64_t magic;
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
int selected(int h){return min(h,Q);}
int all(int h){return (1<<selected(h))-1;}
int first(int h,int M){return h==G?h:pc(M);}
int span(int h){return h==G?0:h-selected(h);}
int denom(int h){return max(1,span(h));}
int types(int h){return h==G?1:1<<selected(h);}
int maskof(int h,int i){return h==G?all(h):i;}
int typeindex(int h,int M){return h==G?0:M;}
int width(int h){return types(h)*(1+(span(h)>0));}
int rawwidth(int h){return types(h)*(span(h)+1);}
bool valid(int h,int M){return h!=G||M==all(h);}
void prepare(){mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]*size_t(width(p-pc(S))));}}
// Integer rational arithmetic, with all line numerators sharing the row denominator.
int floorDiv(I x,I d){assert(d>0);return int(x/d-(x<0&&x%d));}
void setdiv(int d){assert(d>0);divi=d;}
inline V down(I x,I den){int v=floorDiv(x,den*divi);assert(-CAP<=v&&v<=CAP);return V(v);}
struct Line {I a=0,b=0; I at(int r)const{return a+b*r;}};
Line lin(const V* v,int h,int M,int mul){
 if(!valid(h,M))return {};
 int d=span(h),i=typeindex(h,M)*(1+(d>0));
 if(!d)return {I(v[i])*mul,0};
 I slope=I(v[i+1])-v[i];return {(I(d)*v[i]-first(h,M)*slope)*mul,slope*mul};
}
Line sub(Line a,Line b){return {a.a-b.a,a.b-b.b};}
void add(Line &a,Line b,int w){a.a+=w*b.a;a.b+=w*b.b;}
// Lexicographically greatest integral affine minorant whose endpoints are at least
// the constant minimum. Local indices are anonymous run counts 0,...,d.
void compress(const V* f,V* out,int h){
 int d=span(h),w=1+(d>0);
 for(int m=0;m<types(h);m++,f+=d+1,out+=w){
  int mn=*min_element(f,f+d+1),a=f[0],b=f[d];assert(mn>=-CAP&&mn<=CAP);
  if(!d){out[0]=a;continue;}
  for(int x=1;x<d;x++)a=min(a,floorDiv(I(d)*f[x]-I(x)*mn,d-x));
  for(int x=1;x<d;x++)b=min(b,floorDiv(I(d)*f[x]-I(d-x)*a,x));
  assert(mn<=a&&a<=CAP&&mn<=b&&b<=CAP);
  for(int x=0;x<=d;x++)assert(I(d-x)*a+I(x)*b<=I(d)*f[x]);
  out[0]=a;out[1]=b;
 }
}
I quadmin(I a,I b,int l,int u){
 assert(1<=l&&l<=u);
 auto f=[&](I x){return x*(a+b*x);};
 I z=min(f(l),f(u));
 if(b>0){
  // If vertex lies in range, check the two adjacent integers.
  I k=-a/(2*b);k=max<I>(l,min<I>(u,k));
  z=min(z,f(k));if(k<u)z=min(z,f(k+1));if(k>l)z=min(z,f(k-1));
 }
 return z;
}
I ordinary(const Line* B,const Line* Z,const Line* F,int h,int M,int r){
 I val=B[M].at(r)+I(r)*Z[M].at(r);
 if(h==G)return val;
 int U=all(h)^M,v=h-selected(h)-r+pc(M),newbit=h<Q?1<<h:0;
 assert(v>=0);I far=F[M].at(r),best=INT64_MAX;
 for(int S=U;;S=(S-1)&U){
  if(G-h>1||S==U){
   Line f=F[M|S|newbit];int l=1+pc(S),u=l+v;
   if(G-h==1)l=u=h-r+1;
   best=min(best,quadmin(f.at(r)-far,f.b,l,u));
  }
  if(!S)break;
 }
 return val+I(G-r)*far+best;
}
// Predecessor has H=h+1 hidden cars, the oldest hidden car is deleted.
// Its membership bit is explicit if Q>0. If the selection is full, expose
// the additional survivor rank using both possible memberships.
I oldtail(const Line* B,const Line* Z,const Line* F,int H,int M,int r){
 int h=H-1,old=M&1,c=selected(h),c0=selected(H);
 int known=M>>1,extra=c>c0-1?1<<(c-1):0;I best=INT64_MAX;
 for(int addbit=0;addbit<=1;addbit++){
  if(addbit&&!extra)continue;
  int Lm=known|(addbit?extra:0),lead=r-old,anon=lead-pc(Lm);
  if(anon<0||anon>h-c)continue;
  if(old){
   // Oldest is in the leading run. Every success leaves the same surviving
   // leading prefix, chosen from the selected and anonymous frozen lead.
   for(int P=Lm;;P=(P-1)&Lm){
    auto f=[&](int i){return B[P].at(i)+I(r)*Z[P].at(i)+I(G-r)*F[P].at(i);};
    best=min(best,min(f(pc(P)),f(pc(P)+anon)));
    if(!P)break;
   }
  }else{
   assert(H<G);
   int U=all(h)^Lm,v=h-c-anon,d=H-r,newbit=h<Q?1<<h:0;
   I far=F[Lm].at(r),base=B[Lm].at(r)+I(r)*Z[Lm].at(r)+I(G-r)*far;
   for(int S=U;;S=(S-1)&U){
    int l=pc(S)+1,u=l+v;Line f=F[Lm|S|newbit];I a=f.at(r)-far,b=f.b;
    I z=I(d+1)*min(a+b*l,a+b*u);
    if(G-H>1)z=min(z,quadmin(a,b,l,u));
    best=min(best,base+z);
    if(!S)break;
   }
  }
 }
 assert(best!=INT64_MAX);return best;
}
struct Scratch{vector<V> f,raw;};
void job(int p,int S,Scratch &scratch){
 int b=pc(S),h=p-b,d=span(h),w=width(h),rw=rawwidth(h),wt=h<G?width(h+1):0;
 int dw=denom(h),dt=h<G?denom(h+1):1,den=dw*dt;
 auto&cur=layers[p][S];auto&far=layers[p+1][S];const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr,*ol=nullptr;
 if(full){
  if(h<G){scratch.f.resize(far.size());of=scratch.f.data();}
  if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.raw.resize(old.size()/w*size_t(rw));fill(scratch.raw.begin(),scratch.raw.end(),SENT);ol=scratch.raw.data();}
 }
 for(const auto&r:rows[b]){
  int k=r.nh;const V*in[J];V*out[J];
  for(int j=0;j<k;j++){int off=rows[b+1][r.target[j]].off;in[j]=low+size_t(off)*w;if(full)out[j]=ol+size_t(off)*rw;}
  for(int a=0;a<r.P;a++){
   size_t idx=r.off+a;
   Line F[MASK]{},B[MASK]{},Z[MASK]{},W[J][MASK]{};
   if(h<G)for(int m=0;m<types(h+1);m++){int M=maskof(h+1,m);F[M]=lin(&far[idx*wt],h+1,M,dw);}
   for(int m=0;m<types(h);m++){int M=maskof(h,m);for(int j=0;j<k;j++){W[j+1][M]=lin(in[j]+size_t(r.mp[j][a].newest)*w,h,M,dt);add(B[M],W[j+1][M],r.gaps[j]);}Z[M]=W[k][M];}
   I raw[MASK*J];V vals[MASK*J];
   for(int m=0;m<types(h);m++){int M=maskof(h,m),lo=first(h,M);for(int x=0;x<=d;x++){
    int i=m*(d+1)+x;raw[i]=ordinary(B,Z,F,h,M,lo+x);vals[i]=down(raw[i],den);
   }}
   compress(vals,&cur[idx*w],h);
   if(full){
    if(of){int H=h+1,dd=span(H);for(int m=0;m<types(H);m++){int M=maskof(H,m),lo=first(H,M);for(int x=0;x<=dd;x++)vals[m*(dd+1)+x]=down(oldtail(B,Z,F,H,M,lo+x),den);}compress(vals,of+idx*wt,H);}
    for(int j=0;j<k;j++){
     V* ptr=out[j]+size_t(r.mp[j][a].oldest)*rw;
     for(int m=0;m<types(h);m++){int M=maskof(h,m),lo=first(h,M);Line delta=sub(W[j][M],W[j+1][M]);for(int x=0;x<=d;x++){int r0=lo+x,i=m*(d+1)+x;
      I val=raw[i]+I(r.gaps[j]+(j+1==k?r0:0))*delta.at(r0);ptr[i]=min(ptr[i],down(val,den));
     }}
    }
   }
  }
 }
 if(full){
  if(of)copy(scratch.f.begin(),scratch.f.end(),far.begin());
  if(b<L){auto&old=layers[t][S|(1u<<p)];for(size_t i=0;i<old.size()/w;i++){auto *f=ol+i*rw;for(int j=0;j<rw;j++)assert(f[j]!=SENT);compress(f,old.data()+i*w,h);}}
 }
}
void step(){for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;
#pragma omp for schedule(dynamic,1)
 for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch);}
 }
 // Each full input age mask was consumed exactly once, then overwritten by
 // its corresponding predecessor. Rotate the ownership, not the contents.
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++){unsigned dest=((S<<1)&((1u<<t)-1))|(S>>(t-1));rotated[dest].swap(layers[t][S]);}layers[t].swap(rotated);
}
void init(){
 int scale=max({1,A,abs(A-D*t)});size_t total=0,full=0,states=0;
 for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++){
  int b=pc(S),h=p-b;auto&v=layers[p][S];if(v.empty())continue;total+=v.size();if(p==t)full+=v.size();states+=v.size()/width(h);
  for(auto&r:rows[b]){
   for(int i=0;i<r.P;i++){
    V* ptr=v.data()+size_t(r.off+i)*width(h);
    for(int m=0;m<types(h);m++){
     int lo=first(h,maskof(h,m)),d=span(h);
     auto f=[&](int r0){return V(floorDiv(I(CAP)*sgn*(A-D*(r.R==L?L+r0:r.R)),scale));};
     *ptr++=f(lo);if(d)*ptr++=f(lo+d);
    }
   }
  }
 }
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d board=",n,t,L,K0,B,K1);for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);printf(" age_affine=%d sign=%d A=%d D=%d cap=%d fullcodes=%zu totalcodes=%zu states=%zu\n",Q,sgn,A,D,CAP,full,total,states);fflush(stdout);
}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto x:layers[p][S])printf("%d ",x);puts("");}
#endif
int main(int argc,char**argv){assert(argc==14);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&& (board.empty()||x<=board.back()));board.push_back(x);}stringstream ys(argv[8]);while(getline(ys,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(young.empty()||x<=young.back()));young.push_back(x);}sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);Q=atoi(argv[13]);G=n-L;assert(Q>=1&&Q<=4&&n<=1000&&t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty()&&!young.empty());prepare();init();
#ifdef ORACLE
 dump();uint64_t rng=17;auto next=[&](){rng=rng*48271%2147483647;return int16_t(int(rng%(2*CAP+1))-CAP);};for(int p=0;p<=t;p++)for(int S=0;S<(1<<p);S++)for(auto &x:layers[p][S])x=next();dump();setdiv(n);step();dump();return 0;
#endif
 for(int h=0;h<=H;h++){int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,int(x));mx=max(mx,int(x));}
 assert(mn>=-CAP&&mx<=CAP);printf("%d %d %d %d %d\n",h,mn,mx,int(layers[0][0][0]),h?divi:0);fflush(stdout);if(h==H||mn>0||(mx<0&&h>=23))break;setdiv(max(1,(n*max(abs(mn),abs(mx))+CAP-1)/CAP));step();}
}
