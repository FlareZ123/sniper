#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <immintrin.h>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
constexpr int Q=125,K=1953125,N=K-1, E_STEP=N/(Q-1), P=15625;
struct Field {
  array<array<uint8_t,Q>,Q> add3{};
  vector<int> lg,exp;
  Field():lg(K,-1),exp(2*N){
    for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){
      int aa=a,bb=b,w=1,r=0;for(int i=0;i<3;i++){r+=((aa%5+bb%5)%5)*w;aa/=5;bb/=5;w*=5;}add3[a][b]=r;
    }
    int a=1;for(int i=0;i<N;i++){assert(a && lg[a]<0);lg[a]=i;exp[i]=a;const int h=a/390625; a=(a%390625)*5; a=add(a, ((5-3*h%5)%5)+5*((5-2*h%5)%5)+25*((5-h)%5));}assert(a==1);copy(exp.begin(),exp.begin()+N,exp.begin()+N);
  }
  inline int add(int a,int b)const{
    return add3[a%Q][b%Q]+Q*add3[a/Q%Q][b/Q%Q]+P*add3[a/P][b/P];
  }
  inline int mul(int a,int b)const{return a&&b?exp[lg[a]+lg[b]]:0;}
  inline int divi(int a,int b)const{assert(b);return a?exp[lg[a]+N-lg[b]]:0;}
  inline int pow5(int a)const{return a?exp[(5LL*lg[a])%N]:0;}
  inline int scale(int a,int c)const{return mul(a,c);}
};
struct OrbitData {
  vector<int> orbit,representative;
  vector<array<int,9>> frob;
  OrbitData(const Field& f):orbit(N,-1) {
    // Orbits of ratios modulo all PGL2(F5) transformations.  We enumerate
    // all a*r+b and a/(r-c)+b with a nonzero, b,c in F5.
    for(int r=5;r<K;r++)if(orbit[f.lg[r]]<0){
      int id=representative.size();representative.push_back(r);int n=0;
      auto mark=[&](int t){assert(t>=5);int& v=orbit[f.lg[t]];assert(v<0||v==id);if(v<0){v=id;n++;}};
      for(int a=1;a<5;a++)for(int b=0;b<5;b++)mark(f.add(f.mul(a,r),b));
      for(int c=0;c<5;c++)for(int a=1;a<5;a++)for(int b=0;b<5;b++)mark(f.add(f.divi(a,f.add(r,(5-c)%5)),b));
      assert(n==120);
    }
    assert(representative.size()==16276);
    for(int i=0;i<N;i++)assert((orbit[i]<0)==(f.exp[i]<5));
    const int O=representative.size();frob.resize(O);
    for(int i=0;i<O;i++){
      int j=i;for(int t=0;t<9;t++){frob[i][t]=j;j=orbit[f.lg[f.pow5(representative[j])]];}assert(j==i);
    }

  }
};
// E index with arbitrary F-basis e=(1,g,g^2), g a non-F cubic element.
struct Geometry {
  vector<int> ev,efrob,pt;
  vector<array<int,2>> corePlanes,mixedPlanes;
  Geometry(const Field& f):ev(Q),efrob(Q){
    int g=f.exp[E_STEP],g2=f.mul(g,g);array<int,3> basis{1,g,g2};
    vector<int> seen(K,0);for(int x=0;x<Q;x++){
      int n=x;for(int i=0;i<3;i++){ev[x]=f.add(ev[x],f.mul(n%5,basis[i]));n/=5;}
      assert(!seen[ev[x]]++);assert(ev[x]==0||f.lg[ev[x]]%E_STEP==0);efrob[x]=f.pow5(ev[x]);
      if(x){int a=x;while(a%5==0)a/=5;if(a%5==1)pt.push_back(x);}
    }assert(pt.size()==31);
    // For each normalized direction d, one representative of E/Fd has
    // zero at the first nonzero coordinate of d.
    for(int d:pt){int w=1;while((d/w)%5==0)w*=5;for(int u=0;u<Q;u++)if(u/w%5==0)mixedPlanes.push_back({d,u});}
    assert(mixedPlanes.size()==775);
    // Core planes as kernels of nonzero linear functionals, modulo F*.
    for(int n:pt){vector<int> pts;for(int d:pt){int a=n,b=d,dot=0;for(int i=0;i<3;i++){dot+=(a%5)*(b%5);a/=5;b/=5;}if(dot%5==0)pts.push_back(d);}assert(pts.size()==6);corePlanes.push_back({pts[0],pts[1]});}
    assert(corePlanes.size()==31);
    // Permuting test order does not change the exact covered set.
    mt19937 gen(111);shuffle(mixedPlanes.begin(),mixedPlanes.end(),gen);
  }
};
struct Counts {
  uint64_t groups=0,spaces=0,plane_visits=0,group_pairs=0,pairs=0,core_reject=0,one_sided=0,positives=0,word_visits=0,posting_writes=0;
  void print()const{cout<<"groups="<<groups<<" spaces="<<spaces<<" planes="<<plane_visits<<" group_pairs="<<group_pairs<<" pair_total="<<pairs<<" core_reject="<<core_reject<<" both_one_sided="<<one_sided<<" full_reject="<<one_sided-positives<<" word_visits="<<word_visits<<" posting_writes="<<posting_writes<<" positives="<<positives<<"\n";}
};
constexpr int NUM=3875,W=(NUM+63)/64, O=16276;
using Mask=array<uint64_t,W>;
struct Group {
  int residue;
  vector<uint16_t> core,mixed;
  vector<uint64_t> post;
  Group(int r,const Field& f,const OrbitData& od,const Geometry& geo,Counts& c):residue(r),mixed(size_t(NUM)*775),post(size_t(O)*W){
    const int H=N/31;
    array<int,Q> s{},ls{},lo{};
    auto diff=[&](int a,int b){int d=a-b;if(d<0)d+=N;return od.orbit[d];};
    for(int j=0;j<31;j++){
      int th=f.exp[r+j*H],th2=f.mul(th,th);
      for(int x=1;x<Q;x++){s[x]=f.add(geo.efrob[x],f.mul(th,geo.ev[x]));assert(s[x]);ls[x]=f.lg[s[x]];}
      vector<uint16_t> cc;
      for(auto p:geo.corePlanes){int id=diff(ls[p[0]],ls[p[1]]);assert(id>=0);cc.push_back(id);}
      sort(cc.begin(),cc.end());cc.erase(unique(cc.begin(),cc.end()),cc.end());
      if(!j)core=cc;else assert(core==cc);
      for(int ki=0;ki<Q;ki++){
        int a=j*Q+ki,outer=f.add(th2,geo.ev[ki]);
        for(int u=0;u<Q;u++){int v=f.add(outer,s[u]);assert(v);lo[u]=f.lg[v];}
        int mi=0;uint64_t bit=uint64_t(1)<<(a%64);int w=a/64;
        for(auto p:geo.mixedPlanes){int id=diff(lo[p[1]],ls[p[0]]);assert(id>=0);mixed[size_t(a)*775+mi++]=id;post[size_t(id)*W+w]|=bit;}
        assert(mi==775);
      }
    }
    c.spaces+=NUM;c.plane_visits+=uint64_t(NUM)*775;c.posting_writes+=uint64_t(NUM)*775;
  }
  Mask avoid(const vector<uint16_t>& ids,const OrbitData& od,int power)const{
    Mask m; m.fill(~uint64_t(0));m.back()=(uint64_t(1)<<(NUM%64))-1;
    for(int o:ids){const uint64_t* row=&post[size_t(od.frob[o][power])*W];for(int w=0;w<W;w++)m[w]&=~row[w];}
    return m;
  }
};
uint64_t count(const Mask& m){uint64_t r=0;for(auto x:m)r+=__builtin_popcountll(x);return r;}
void compare(const Group& A,const Group& B,int i,const OrbitData& od,Counts& c){
  c.group_pairs++;c.pairs+=uint64_t(NUM)*NUM;
  for(int id:B.core)if(binary_search(A.core.begin(),A.core.end(),od.frob[id][i])){c.core_reject+=uint64_t(NUM)*NUM;return;}
  Mask ma=A.avoid(B.core,od,i),mb=B.avoid(A.core,od,9-i);
  uint64_t ca=count(ma),cb=count(mb);c.one_sided+=ca*cb;if(!ca||!cb)return;
  // Compress every posting row to the first-side candidate coordinates.
  // PEXT preserves the order of the selected bits; concatenate the words.
  const int nw=(ca+63)/64;vector<uint64_t> compressed(size_t(O)*nw,0);
  struct Chunk {int w,off,shift,len;uint64_t mask;};vector<Chunk> chunks;
  int offset=0;for(int w=0;w<W;w++)if(ma[w]){int len=__builtin_popcountll(ma[w]);chunks.push_back({w,offset/64,offset%64,len,ma[w]});offset+=len;}assert(offset==int(ca));
  for(int id=0;id<O;id++){
    const uint64_t* src=&A.post[size_t(id)*W];uint64_t* dst=&compressed[size_t(id)*nw];
    for(auto chunk:chunks){uint64_t v=_pext_u64(src[chunk.w],chunk.mask);dst[chunk.off]|=v<<chunk.shift;if(chunk.shift+chunk.len>64)dst[chunk.off+1]|=v>>(64-chunk.shift);}
  }
  vector<int> amap;amap.reserve(ca);for(int w=0;w<W;w++){uint64_t v=ma[w];while(v){amap.push_back(64*w+__builtin_ctzll(v));v&=v-1;}}assert(amap.size()==ca);
  Mask initial;initial.fill(~uint64_t(0));if(ca%64)initial[nw-1]=(uint64_t(1)<<(ca%64))-1;
  array<int,W> ww,init; iota(init.begin(),init.end(),0);
  for(int bi=0;bi<W;bi++){
    uint64_t bbits=mb[bi];while(bbits){int b=64*bi+__builtin_ctzll(bbits);bbits&=bbits-1;assert(b<NUM);
      Mask live=initial;ww=init;int num=nw;const uint16_t* ids=&B.mixed[size_t(b)*775];
      for(int k=0;k<775;k++){
        const uint64_t* row=&compressed[size_t(od.frob[ids[k]][i])*nw];
        for(int j=0;j<num;){int w=ww[j];c.word_visits++;live[w]&=~row[w];if(!live[w])ww[j]=ww[--num];else j++;}
        if(!num)break;
      }
      if(num)for(int j=0;j<num;j++){int w=ww[j];uint64_t bits=live[w];while(bits){int a=amap[64*w+__builtin_ctzll(bits)];bits&=bits-1;assert(a<NUM);c.positives++;cout<<"CANDIDATE residueA="<<A.residue<<" a="<<a<<" residueB="<<B.residue<<" b="<<b<<" frob="<<i<<"\n";}}
    }
  }
}
int main(int argc,char**argv){
  int mode=argc>1?atoi(argv[1]):0,shard=argc>2?atoi(argv[2]):0,parts=argc>3?atoi(argv[3]):1,limit=argc>4?atoi(argv[4]):0,start=argc>5?atoi(argv[5]):0;
  assert((mode==0||mode==1)&&parts>0&&shard>=0&&shard<parts&&start>=0);
  Field f; OrbitData od(f); Geometry geo(f);assert(od.representative.size()==O);
  vector<int> reps,invReps; vector<int> which(E_STEP,-1);
  for(int r=1;r<E_STEP;r++)if(which[r]<0){int id=reps.size(),x=r,l=0;do{assert(which[x]<0);which[x]=id;l++;x=(x*5)%E_STEP;}while(x!=r);assert(l==9);reps.push_back(r);}
  assert(reps.size()==1750);
  for(int r:reps){int j=which[E_STEP-r];assert(reps[j]!=r);if(r<reps[j])invReps.push_back(r);}
  assert(invReps.size()==875);
  cout<<"line cycles=1750 inverse pairs=875 mode="<<mode<<"\n";
  const auto& rr=mode?invReps:reps; Counts c;auto begin=chrono::steady_clock::now();
  for(int ri=shard+start*parts;ri<(int)rr.size();ri+=parts){
    int r=rr[ri];vector<Group> A,B;A.reserve(4);B.reserve(4);
    for(int j=0;j<4;j++)A.emplace_back(r+j*E_STEP,f,od,geo,c);
    if(mode){
      // Inverse-line case: B has its unshifted parameter in line E/theta.
      // i=0 is the prior opposite-monomial result; no retread.
      for(int j=0;j<4;j++)B.emplace_back(E_STEP-r+j*E_STEP,f,od,geo,c);
      for(int i=1;i<=8;i++)for(const Group& a:A)for(const Group& b:B)compare(a,b,i,od,c);
    }else{
      // Same E-line Frobenius case.  Equal residue choices are already
      // excluded by frobenius_core111; i=0 is prior diagonal-core case.
      for(int i=1;i<=4;i++)for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(a!=b)compare(A[a],A[b],i,od,c);
    }
    c.groups++;
    if(c.groups%5==0){c.print();cout<<"elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<" last_group_index="<<ri<<"\n"<<flush;}
    if(limit&&c.groups>=(uint64_t)limit)break;
  }
  c.print();cout<<"DONE mode="<<mode<<" shard="<<shard<<" parts="<<parts<<" start="<<start<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
