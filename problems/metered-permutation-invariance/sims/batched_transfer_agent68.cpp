// Correlated whole-age-batch robust transfer for dense metered parking.
// Agent 68. C++17, x86 BMI2, OpenMP; all certificate arithmetic integral.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <numeric>
#include <string>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
using I=int64_t; using U=uint64_t; using W=__int128_t; using Mask=uint32_t;
#ifdef BYTE
using Code=uint8_t; constexpr I CAP=254;
#else
using Code=uint16_t; constexpr I CAP=65534;
#endif
static string s128(W x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s+=char('0'+x%10);x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
static I floorDiv(W x,I d){assert(d>0);return x>=0?I(x/d):-I((-x+d-1)/d);}
static U fact(int k){U f=1;for(int i=2;i<=k;i++)f*=i;return f;}
static U choose(int n,int k){if(k<0||k>n)return 0;U x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
static U perm(int n,int k){U x=1;for(int i=0;i<k;i++)x*=n-i;return x;}
static I ipow(I n,int k){I r=1;for(int i=0;i<k;i++){assert(r<=numeric_limits<I>::max()/n);r*=n;}return r;}
static int pop(Mask x){return __builtin_popcount(x);} static int low(Mask x){assert(x);return __builtin_ctz(x);} static Mask bit(int x){return Mask(1)<<x;}
static vector<Mask> subsets(int n,int k){vector<Mask> r;for(Mask m=0;m<bit(n);m++)if(pop(m)==k)r.push_back(m);return r;}
static int cr(Mask x){int i=1,z=0;while(x){int j=low(x);x&=x-1;z+=int(choose(j,i++));}return z;}
static uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
struct Ranker{
  vector<int>b;vector<U>stride;int t;U M;vector<int> rankMask;vector<Mask> parts;
  Ranker(vector<int> bs,bool enumerate=true):b(move(bs)),t(accumulate(b.begin(),b.end(),0)){
    int G=b.size();stride.resize(G);U s=1;int rem=0;for(int g=G-1;g>=0;--g){stride[g]=s;rem+=b[g];s*=choose(rem,b[g]);}M=s;assert(t<=12&&M<=numeric_limits<uint32_t>::max());rankMask.resize(bit(t));for(Mask x=0;x<bit(t);x++)rankMask[x]=cr(x);
    if(enumerate){parts.reserve(M*G);vector<Mask>cur(G);gen(0,bit(t)-1,cur);assert(parts.size()==M*G);}
  }
  void gen(int g,Mask rem,vector<Mask>&cur){if(g==(int)b.size()){assert(!rem);parts.insert(parts.end(),cur.begin(),cur.end());return;}int k=b[g];for(Mask cm:subsets(pop(rem),k)){Mask s=_pdep_u32(cm,rem);cur[g]=s;gen(g+1,rem^s,cur);}}
  U rank(const Mask* p)const{Mask rem=bit(t)-1;U r=0;for(int g=0;g<(int)b.size();g++){assert((p[g]&rem)==p[g]&&pop(p[g])==b[g]);r+=stride[g]*rankMask[_pext_u32(p[g],rem)];rem^=p[g];}assert(!rem&&r<M);return r;}
  const Mask* at(U p)const{return &parts[p*b.size()];}
};
struct Local {
  int B,b,d,L,S,F; vector<Mask>sets;vector<array<int,4>>tuples;vector<int>si,ori;vector<vector<int>> fibers;vector<vector<int>> hole;
  vector<array<int,4>> orders;
  Local(int n,int t,int k):B(n-t+k),b(k),d(n-t),L(int(perm(B,b))),S(int(choose(B,b))),F(int(fact(b))){assert(b>=1&&b<=4&&B<=21&&L<100000);sets=subsets(B,b);assert((int)sets.size()==S);array<int,4>a{};for(int i=0;i<b;i++)a[i]=i;do{orders.push_back(a);}while(next_permutation(a.begin(),a.begin()+b));assert((int)orders.size()==F);
    array<int,4>u{};gen(0,0,u);assert((int)tuples.size()==L);
    int keyN=int(ipow(B,b));vector<int>index(keyN,-1);auto key=[&](const array<int,4>&q){int x=0;for(int i=0;i<b;i++)x=x*B+q[i];return x;};
    si.resize(L);ori.resize(L);for(int j=0;j<L;j++){const auto&q=tuples[j];index[key(q)]=j;Mask m=0;for(int i=0;i<b;i++)m|=bit(q[i]);si[j]=cr(m);array<int,4>ord{};for(int i=0;i<b;i++)ord[i]=pop(m&(bit(q[i])-1));ori[j]=int(find(orders.begin(),orders.end(),ord)-orders.begin());assert(ori[j]<F);}
    fibers.resize(b);hole.resize(b);for(int p=0;p<b;p++){for(int j=0;j<L;j++){auto q=tuples[j];Mask other=0;for(int i=0;i<b;i++)if(i!=p)other|=bit(q[i]);Mask cand=(bit(B)-1)^other;if(q[p]!=low(cand))continue;while(cand){int x=low(cand);cand&=cand-1;q[p]=x;int id=index[key(q)];assert(id>=0);fibers[p].push_back(id);hole[p].push_back(x);}}assert((int)fibers[p].size()==L);}
  }
  void gen(int p,Mask used,array<int,4>&q){if(p==b){tuples.push_back(q);return;}for(int x=0;x<B;x++)if(!(used&bit(x))){q[p]=x;gen(p+1,used|bit(x),q);}}
  vector<vector<int>> weights(Mask C,int n)const{vector<int>phys;while(C){phys.push_back(low(C));C&=C-1;}assert((int)phys.size()==B);vector<vector<int>>w(b,vector<int>(L));for(int p=0;p<b;p++)for(int j=0;j<L;j++){int next=((j%(d+1))==d)?n:phys[hole[p][j+1]];w[p][j]=next-phys[hole[p][j]];assert(w[p][j]>0);}return w;}
  void step(vector<I>&v,int p,const vector<int>&w,I&mn,I&mx)const{
    const auto&f=fibers[p];for(int j=0;j<L;j+=d+1){I B0=0;for(int i=j;i<j+d+1;i++)B0+=w[i]*v[f[i]];I prev=0;for(int i=j;i<j+d+1;i++){I old=v[f[i]],val=B0+w[i]*(prev-old);prev=old;v[f[i]]=val;mn=min(mn,val);mx=max(mx,val);}}
  }
};
struct Prefix {
  int t,G;const Ranker&rk;vector<int>patterns,patIndex;vector<vector<uint8_t>> gap;
  Prefix(const Ranker&r,const vector<int>&p):t(r.t),G(r.b.size()),rk(r),patterns(p){patIndex.assign(bit(t-1),-1);gap.resize(patterns.size());for(int j=0;j<(int)patterns.size();j++){int pat=patterns[j];patIndex[pat]=j;auto&v=gap[j];v.resize(bit(t)*t);for(Mask X=0;X<bit(t);X++)for(int y=0;y<t;y++){int z=y;while(z+1<t&&(pat&bit(z))&&(X&bit(z+1)))z++;v[X*t+y]=uint8_t(z-y+1);}}}
  I group(const uint8_t*g,Mask X,Mask S)const{if(!S)return 1;if(pop(S)==1)return g[X*t+low(S)];I z=0;Mask R=S;while(R){int y=low(R);R&=R-1;z+=I(g[X*t+y])*group(g,X|bit(y),S^bit(y));}return z;}
  I weight(int pattern,const Mask*part,int active,int l,const array<int,4>&order)const{
    const auto*g=gap[pattern].data();int b=rk.b[active];Mask S=part[active];array<int,4>pos{};for(int i=0;i<b;i++){pos[i]=low(S);S&=S-1;}Mask X=0;I w=1;
    for(int i=b-l;i<b;i++){int y=pos[order[i]];w*=g[X*t+y];X|=bit(y);}
    for(int j=1;j<G;j++){int h=(active+j)%G;w*=group(g,X,part[h]);X|=part[h];}
    for(int i=0;i<b-l;i++){int y=pos[order[i]];w*=g[X*t+y];X|=bit(y);}
    assert(X==bit(t)-1);return w;
  }
};
struct DotTable {
  const Prefix&pref;const Ranker&rk;int active,b,F;U M;vector<vector<uint32_t>> val;
  DotTable(const Prefix&p,int g,const Local&loc,int dotMinL):pref(p),rk(p.rk),active(g),b(loc.b),F(loc.F),M(rk.M){
    val.resize(b);U count=U(pref.patterns.size())*M*F;U bytes=count*4*(b-dotMinL+1);if(bytes>U(1200)*1024*1024)return;
    for(int l=dotMinL;l<=b;l++)val[l-1].resize(count);
    #pragma omp parallel for schedule(dynamic,1)
    for(int pi=0;pi<(int)pref.patterns.size();pi++)for(U p=0;p<M;p++)for(int o=0;o<F;o++)for(int l=dotMinL;l<=b;l++){I w=pref.weight(pi,rk.at(p),active,l,loc.orders[o]);assert(w>=0&&U(w)<=numeric_limits<uint32_t>::max());val[l-1][(U(pi)*M+p)*F+o]=uint32_t(w);}
  }
  I get(int pi,U p,int l,int ori,const Local&loc)const{if(val[l-1].empty())return pref.weight(pi,rk.at(p),active,l,loc.orders[ori]);return val[l-1][(U(pi)*M+p)*F+ori];}
};
struct Geometry {vector<U>base;vector<int>ir,pat;vector<vector<int>>w;};
struct StepStat{I mn=numeric_limits<I>::max(),mx=numeric_limits<I>::min();W dot=0,mass=0;};
int main(int argc,char**argv){
  if(argc<8){cerr<<"usage: n sign a b maxH dotStart batch1 [batch2...]\n";return 2;}int n=atoi(argv[1]),sign=atoi(argv[2]),a=atoi(argv[3]),coef=atoi(argv[4]),maxH=atoi(argv[5]),dotStart=atoi(argv[6]);vector<int>b;for(int i=7;i<argc;i++)b.push_back(atoi(argv[i]));Ranker rk(b);int t=rk.t,G=b.size(),d=n-t;assert(n>t&&n<=21&&t<=12&&t>=1&&(sign==1||sign==-1||sign==0)&&a>=0&&coef>=0&&a<=100000&&coef<=100000&&maxH>=1);for(int k:b)assert(k>=1&&k<=4);
  U M=rk.M;vector<Mask> occ=subsets(n,t);U N=occ.size()*M;assert(N>0&&N<=U(numeric_limits<size_t>::max()/sizeof(Code)));vector<int>orank(bit(n),-1),opat(occ.size());vector<int>patterns;for(U i=0;i<occ.size();i++){orank[occ[i]]=int(i);Mask X=occ[i];int prev=-2,pat=0,j=0;while(X){int y=low(X);X&=X-1;if(y==prev+1)pat|=1<<(j-1);prev=y;j++;}opat[i]=pat;patterns.push_back(pat);}sort(patterns.begin(),patterns.end());patterns.erase(unique(patterns.begin(),patterns.end()),patterns.end());Prefix pref(rk,patterns);for(int&p:opat)p=pref.patIndex[p];
  cerr<<"n="<<n<<" t="<<t<<" states="<<N<<" partitions="<<M<<" patterns="<<patterns.size()<<" bytes="<<N*sizeof(Code)<<" groups=";for(int k:b)cerr<<k<<',';cerr<<"\n";
  vector<Code> scores(N);I off=0,mn=0,mx=0;if(sign){mn=min(I(sign)*a,I(sign)*(a-I(coef)*t));mx=max(I(sign)*a,I(sign)*(a-I(coef)*t));off=mn;assert(mx-mn<=CAP);
    #pragma omp parallel for schedule(static)
    for(U i=0;i<occ.size();i++){int R=low((bit(n)-1)^occ[i]);I v=I(sign)*(a-I(coef)*R);fill_n(scores.begin()+i*M,M,Code(v-off));}
  }else{off=-100;mn=-100;mx=100;for(U i=0;i<N;i++)scores[i]=Code(mix(i+U(a))%201);}
  W expectedMass=W(n+1-t)*ipow(n+1,t-1);int h=0,g=G-1;bool pass=false;bool uniform=all_of(b.begin(),b.end(),[&](int k){return k==b[0];});vector<vector<uint32_t>>rot(G);if(uniform){for(int g0=0;g0<G;g0++){rot[g0].resize(M);vector<Mask>p(G);for(U q=0;q<M;q++){for(int j=0;j<G;j++)p[j]=rk.at(q)[(g0+j)%G];rot[g0][q]=uint32_t(rk.rank(p.data()));}}}
  vector<vector<uint32_t>>ins(G);for(int g0=0;g0<G;g0++){int k=b[g0],ic=int(choose(t,k));U J=M/ic;assert(J*ic==M);vector<int>bs;for(int j=0;j<G;j++)if(j!=g0)bs.push_back(b[j]);Ranker outside(bs,false);assert(outside.M==J);ins[g0].assign(M,numeric_limits<uint32_t>::max());for(U p=0;p<M;p++){Mask I0=rk.at(p)[g0],rem=(bit(t)-1)^I0;U j=0;int ix=0;for(int v=0;v<G;v++)if(v!=g0){Mask s=rk.at(p)[v];j+=outside.stride[ix++]*rk.rankMask[_pext_u32(s,rem)];rem^=s;}assert(!rem&&j<J);U index=j*ic+rk.rankMask[I0];assert(ins[g0][index]==numeric_limits<uint32_t>::max());ins[g0][index]=uint32_t(p);}for(auto x:ins[g0])assert(x<M);}
  unique_ptr<DotTable> uniformDot;unique_ptr<Local> uniformLoc;if(uniform)uniformLoc=make_unique<Local>(n,t,b[0]);
  while(h<maxH&&!pass){auto tic=chrono::steady_clock::now();Local own(n,t,b[g]);const Local&loc=uniform?*uniformLoc:own;int k=loc.b,ic=int(choose(t,k));U J=M/ic;vector<Mask>Csets=subsets(n,loc.B);assert(U(Csets.size())*J*loc.S==N);int dotL=max(1,dotStart-h);bool doDot=dotL<=k;
    unique_ptr<DotTable> localDot;const DotTable*dt=nullptr;if(doDot){if(uniform){if(!uniformDot)uniformDot=make_unique<DotTable>(pref,0,loc,1);dt=uniformDot.get();}else{localDot=make_unique<DotTable>(pref,g,loc,dotL);dt=localDot.get();}}
    I massLo=ipow(d,k),massHi=ipow(n,k);I L=(mn<0?massHi:massLo)*mn,U0=(mx>0?massHi:massLo)*mx,D=max(I(1),U0-L),nextOff=floorDiv(W(CAP)*L,D);vector<StepStat>stats(k);I outMin=numeric_limits<I>::max(),outMax=numeric_limits<I>::min();U visited=0;
    #pragma omp parallel
    {
      vector<StepStat>st(k);I om=numeric_limits<I>::max(),oM=numeric_limits<I>::min();U vs=0;vector<I>v(loc.L),vset(loc.S),minset(loc.S);vector<U>ids(loc.S);vector<uint32_t>pr(loc.S);vector<int>pi(loc.S);
      #pragma omp for schedule(dynamic,1)
      for(U ci=0;ci<Csets.size();ci++){
        Mask C=Csets[ci],outside=(bit(n)-1)^C;Geometry ge;ge.base.resize(loc.S);ge.ir.resize(loc.S);ge.pat.resize(loc.S);ge.w=loc.weights(C,n);for(int s=0;s<loc.S;s++){Mask S=_pdep_u32(loc.sets[s],C),O=outside|S;int rr=orank[O];assert(rr>=0);ge.base[s]=U(rr)*M;ge.ir[s]=rk.rankMask[_pext_u32(S,O)];ge.pat[s]=opat[rr];}
        const auto&tab=ins[g];for(U j=0;j<J;j++){
          for(int s=0;s<loc.S;s++){uint32_t p=tab[j*ic+ge.ir[s]];ids[s]=ge.base[s]+p;assert(ids[s]<N);vset[s]=I(scores[ids[s]])+off;pr[s]=uniform?rot[g][p]:p;pi[s]=ge.pat[s];}
          for(int q=0;q<loc.L;q++)v[q]=vset[loc.si[q]];
          for(int l=1;l<=k;l++){auto&cur=st[l-1];int slot=k-l;loc.step(v,slot,ge.w[slot],cur.mn,cur.mx);
            if(doDot&&l>=dotL){assert(dt);for(int q=0;q<loc.L;q++){int s=loc.si[q];I w=dt->get(pi[s],pr[s],l,loc.ori[q],loc);cur.dot+=W(w)*v[q];cur.mass+=w;}}
          }
          fill(minset.begin(),minset.end(),numeric_limits<I>::max());for(int q=0;q<loc.L;q++)minset[loc.si[q]]=min(minset[loc.si[q]],v[q]);
          for(int s=0;s<loc.S;s++){I z=floorDiv(W(CAP)*minset[s],D);I code=z-nextOff;assert(code>=0&&code<=CAP);scores[ids[s]]=Code(code);om=min(om,z);oM=max(oM,z);}vs+=loc.S;
        }
      }
      #pragma omp critical
      {for(int l=0;l<k;l++){stats[l].mn=min(stats[l].mn,st[l].mn);stats[l].mx=max(stats[l].mx,st[l].mx);stats[l].dot+=st[l].dot;stats[l].mass+=st[l].mass;}outMin=min(outMin,om);outMax=max(outMax,oM);visited+=vs;}
    }
    assert(visited==N);for(int l=1;l<=k;l++){const auto&z=stats[l-1];if(doDot&&l>=dotL)assert(z.mass==expectedMass);cout<<"h="<<h+l<<" g="<<g<<" l="<<l<<" min="<<z.mn<<" max="<<z.mx<<" dot="<<s128(z.dot)<<" mass="<<s128(z.mass)<<"\n";if(z.mn>0&&sign)pass=true;}
    h+=k;mn=outMin;mx=outMax;off=nextOff;cout<<"block H="<<h<<" qmin="<<mn<<" qmax="<<mx<<" off="<<off<<" D="<<D<<" visited="<<visited<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-tic).count()<<"\n"<<flush;g=(g+G-1)%G;
  }
  cout<<(pass?"POSITIVE":"NO_CERTIFICATE")<<" H="<<h<<"\n";
}
