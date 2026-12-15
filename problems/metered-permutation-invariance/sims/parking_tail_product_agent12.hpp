// Agent 12: exact two-factor support map for literal ordered hidden tails.
// Included after the A124 signed rate and projection definitions.
// All support coefficients are nonnegative magnitudes, rounded outwards.
// Floating point is not used in certificates or in the integer power search.
namespace tail12 {
using U=uint64_t;
constexpr int D=16384,WMAX=1<<27;
int seed=-1,iters=80;
bool extracting=false;
using Point=pair<int,int>; // (hidden-success coefficient, visible coefficient)
using Chain=vector<Point>;
vector<vector<Chain>> supports;
struct Bin{int key;array<int,J> a;};
// One collector per predecessor visibility mask. Hidden layout is independent
// of the literal visible age assignment at fixed chronological mask.
struct Collector {
 int h=0,lo=0,hi=-1;vector<int> index;vector<Bin> bins;
 void init(int h_){h=h_;lo=h==G?G:0;hi=h;index.assign(32*D+2,-1);}
 static int round(I x,I den){assert(x>=0&&den>0);I a=x*D;assert(a>=0);I v=(a+(sgn<0?den-1:0))/den;assert(v>=0&&v<INT_MAX);return int(v);}
 void add(I A,I Z,I F,I old){
  A*=sgn;Z*=sgn;F*=sgn;old*=sgn;
  assert(A>=0&&Z>=0&&F>=0&&old>0);
  if(h==G)F=0;
  int a=round(A,old),z=round(Z,old),f=round(F,old);assert(f>=0&&size_t(f)<index.size());
  int j=index[f];if(j<0){j=bins.size();index[f]=j;Bin b;b.key=f;b.a.fill(sgn>0?INT_MAX:INT_MIN);bins.push_back(b);}
  for(int r=lo;r<=hi;r++){
   assert(I(a)+I(r)*z<INT_MAX);int v=a+r*z;
   int &x=bins[j].a[r];x=sgn>0?min(x,v):max(x,v);
  }
 }
 void finish(int S){
  if(hi<lo)return;
  assert(t-pc(S)==h&&!bins.empty());
  sort(bins.begin(),bins.end(),[](const Bin&a,const Bin&b){return sgn>0?a.key<b.key:a.key>b.key;});
  for(int r=lo;r<=hi;r++){
   auto &v=supports[S][r];assert(v.empty());
   for(const auto &b:bins){
    Point p{sgn*b.key,sgn*b.a[r]};
    assert(b.a[r]>=0&&b.a[r]<INT_MAX);
    if(!v.empty()&&p.second>=v.back().second)continue;
    while(v.size()>=2){auto a=v[v.size()-2],c=v.back();
     __int128 cross=__int128(c.first-a.first)*(p.second-c.second)-__int128(c.second-a.second)*(p.first-c.first);
     if(cross>0)break;v.pop_back();}
    v.push_back(p);
   }
   assert(!v.empty());for(auto &p:v){p.first*=sgn;p.second*=sgn;}
  }
  vector<int>().swap(index);vector<Bin>().swap(bins);
 }
};
void start(){assert(G<=10&&G>=0);supports.assign(1u<<t,vector<Chain>(G+1));extracting=true;}
// Lehmer ranking of injective ordered hidden queues. No hash-table or
// literal cross-product of visible and hidden states is used.
uint32_t fall[J][J];
vector<U> words[J];
struct TR {uint32_t vis;uint32_t dst[J];uint8_t gap[J],r,len;};
vector<TR> trans[J][2];
uint32_t rankword(U w,int h){
 unsigned used=0;uint32_t a=0;
 for(int i=0;i<h;i++){unsigned x=(w>>(4*i))&15;assert(x<unsigned(G)&&!(used>>x&1));a+=(x-pc(used&((1u<<x)-1)))*fall[G-i-1][h-i-1];used|=1u<<x;}
 assert(a<fall[G][h]);return a;
}
void prep_tail(){
 for(int g=0;g<=G;g++){fall[g][0]=1;for(int h=1;h<=g;h++)fall[g][h]=fall[g][h-1]*(g-h+1);}
 for(int h=0;h<=min(G,t);h++){
  words[h].reserve(fall[G][h]);
  function<void(int,unsigned,U)> rec=[&](int i,unsigned used,U w){if(i==h){assert(rankword(w,h)==words[h].size());words[h].push_back(w);return;}for(int x=0;x<G;x++)if(!(used>>x&1))rec(i+1,used|(1u<<x),w|(U(x)<<(4*i)));};
  rec(0,0,0);assert(words[h].size()==fall[G][h]);
  for(int drop=0;drop<=1;drop++)if(!drop||h){
   auto &v=trans[h][drop];v.resize(words[h].size());
   for(size_t j=0;j<v.size();j++){
    U w=words[h][j],surv=w>>(4*drop);unsigned occ=0;for(int i=0;i<h;i++)occ|=1u<<((w>>(4*i))&15);
    TR &a=v[j];a.vis=drop?rankword(surv,h-1):uint32_t(j);a.r=G;a.len=0;
    for(int y=0;y<G;y++)if(!(occ>>y&1)){
     if(!a.len)a.r=y;int next=y+1;while(next<G&&(occ>>next&1))next++;
     // A hidden insertion into an initially vacant site happens BEFORE departure.
     int len=h-drop+1;assert(len<=G);a.dst[a.len]=rankword(surv|(U(y)<<(4*(len-1))),len);a.gap[a.len]=next-y;a.len++;
    }
    assert(a.len==G-h);
   }
  }
 }
}
inline U value(const Point&p,U A,U F){return U(p.second)*A+U(p.first)*F;}
inline U evaluate(const Chain&v,U A,U F){
 assert(!v.empty());size_t l=0,r=v.size()-1;
 // A convex lower chain after simultaneous sign transform has a unimodal
 // linear functional. Restore signs only for the actual integer evaluation.
 while(l<r){size_t m=(l+r)/2;U x=value(v[m],A,F),y=value(v[m+1],A,F);
  if(sgn>0?x<=y:x>=y)r=m;else l=m+1;}
 return value(v[l],A,F);
}
struct Bound{U a=0,b=1;bool have=false,smaller;explicit Bound(bool m=sgn>0):smaller(m){} void add(U x,U y){assert(y>0);if(!have||(smaller?__uint128_t(x)*b<__uint128_t(a)*y:__uint128_t(x)*b>__uint128_t(a)*y)){a=x;b=y;have=true;}}
 void merge(const Bound&z){if(z.have)add(z.a,z.b);}};
// Exact robust tail map for any positive mask-dependent ordered-tail weights.
// The unrounded support map is an extremum over the independent visible rows;
// directed support rounding makes the returned rate rigorously one-sided.
void optimize(){
 assert(seed>=0);extracting=false;
 // Release huge visible arrays before optimizing the factor, not their proof data.
 for(int p=0;p<=t;p++){vector<vector<V>>().swap(layers[p]);vector<Plan>().swap(plans[p]);}
 prep_tail();size_t count=0,hullcount=0;int N=1<<t;
 vector<vector<uint32_t>> w(N);vector<vector<U>> raw(N);
 for(int S=0;S<N;S++)if(feasible(t,S)){
  int h=t-pc(S);w[S].assign(fall[G][h],WMAX);raw[S].resize(w[S].size());count+=w[S].size();
  for(int r=h==G?G:0;r<=h;r++){assert(!supports[S][r].empty());hullcount+=supports[S][r].size();}
 }
 printf("# ordered-tail states %zu hull vertices %zu scale %d seed %d\n",count,hullcount,D,seed);fflush(stdout);
 Bound best,dualbest;uint32_t bestmin=0,bestmax=0;int bestiter=-1;
 for(int step=0;step<=iters;step++){
  Bound all,outer(sgn<0);U mxraw=0;uint32_t lo=WMAX,hi=0;
#pragma omp parallel reduction(max:mxraw,hi) reduction(min:lo)
  {
   Bound part,outpart(sgn<0);
#pragma omp for schedule(dynamic,1)
   for(int S=0;S<N;S++)if(!w[S].empty()){
    int h=t-pc(S),drop=!(S&1),SV=(S>>1)|(1<<(t-1)),SH=S>>1;
    auto &tr=trans[h][drop];assert(tr.size()==w[S].size());
    for(size_t j=0;j<tr.size();j++){
     const auto&a=tr[j];U A=w[SV].empty()?0:w[SV][a.vis],F=0;
     for(int k=0;k<a.len;k++)F+=U(a.gap[k])*w[SH][a.dst[k]];
     const auto &hull=supports[S][a.r];
     if(w[SV].empty())for(auto p:hull)assert(p.second==0);
     U z=evaluate(hull,A,F);assert(z>0);raw[S][j]=z;mxraw=max(mxraw,z);
     uint32_t v=w[S][j];lo=min(lo,v);hi=max(hi,v);part.add(z,U(D)*v);
     U correction=U(a.r+1)*A+F;U out=sgn>0?z+correction:(z>correction?z-correction:0);outpart.add(out,U(D)*v);
    }
   }
#pragma omp critical
   {all.merge(part);outer.merge(outpart);}
  }
  assert(outer.have);dualbest.add(outer.a,outer.b);
  assert(all.have&&lo>0&&hi>0&&mxraw>0);
  if(!best.have||(sgn>0?__uint128_t(all.a)*best.b>__uint128_t(best.a)*all.b:__uint128_t(all.a)*best.b<__uint128_t(best.a)*all.b)){
   best=all;bestmin=lo;bestmax=hi;bestiter=step;
   printf("# tail improvement iter=%d rate=%llu/%llu min=%u max=%u approx=%.12f\n",step,(unsigned long long)best.a,(unsigned long long)best.b,lo,hi,double(best.a)/best.b);fflush(stdout);
  }
  if(step==iters)break;
  U d=max<U>(1,(mxraw+WMAX-1)/WMAX);
#pragma omp parallel for schedule(dynamic,1)
  for(int S=0;S<N;S++)for(size_t j=0;j<w[S].size();j++){U x=raw[S][j]/d;assert(x>0&&x<=WMAX);w[S][j]=uint32_t(x);}
 }
 printf("# PRODUCT seed=%d rate=%llu/%llu min=%u max=%u iter=%d\n",seed,(unsigned long long)best.a,(unsigned long long)best.b,bestmin,bestmax,bestiter);fflush(stdout);
 printf("# PRODUCT_OUTER seed=%d rate=%llu/%llu approx=%.12f\n",seed,(unsigned long long)dualbest.a,(unsigned long long)dualbest.b,double(dualbest.a)/dualbest.b);fflush(stdout);
}
}
