#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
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
  uint64_t groups=0,spaces=0,plane_visits=0,orientation_total=0,core_pair_exclusions=0,one_sided_pairs=0,full_pair_exclusions=0,word_visits=0,posting_writes=0,positive=0;
  void print()const{cout<<"groups="<<groups<<" spaces="<<spaces<<" planes="<<plane_visits<<" pair_total="<<orientation_total<<" core_reject="<<core_pair_exclusions<<" both_one_sided="<<one_sided_pairs<<" full_reject="<<full_pair_exclusions<<" word_visits="<<word_visits<<" posting_writes="<<posting_writes<<" positives="<<positive<<"\n";}
};
struct Space {int th,k;uint8_t bad;vector<uint16_t> ids;};
int main(int argc,char**argv){
  int shard=argc>1?atoi(argv[1]):0,parts=argc>2?atoi(argv[2]):1,limit=argc>3?atoi(argv[3]):0,start=argc>4?atoi(argv[4]):0;
  assert(parts>0&&shard>=0&&shard<parts&&start>=0);
  Field f; OrbitData od(f); Geometry geo(f);const int O=od.representative.size(),H=N/31;
  vector<int> reps,lens;array<int,10> lensHist{};vector<uint8_t> done(H);
  for(int r=0;r<H;r++)if(r%E_STEP && !done[r]){
    int x=r,l=0;do{assert(x%E_STEP&&!done[x]);done[x]=1;l++;x=(x*5)%H;}while(x!=r);
    assert(l==1||l==3||l==9);reps.push_back(r);lens.push_back(l);lensHist[l]++;
  }
  assert(lensHist[1]+3*lensHist[3]+9*lensHist[9]==63000);
  cout<<"core classes=63000 Frobenius cycles="<<reps.size()<<" lengths="<<lensHist[1]<<","<<lensHist[3]<<","<<lensHist[9]<<"\n";
  auto orbitDiff=[&](int a,int b){int d=a-b;if(d<0)d+=N;return od.orbit[d];};
  Counts c;auto begin=chrono::steady_clock::now();
  vector<uint64_t> post;
  vector<int> words;
  for(int ri=shard+start*parts;ri<(int)reps.size();ri+=parts){
    const int r=reps[ri],l=lens[ri],half=(l-1)/2;
    int th0=f.exp[r];
    // All four-spaces in this core-scalar class: 31 theta phases, 125 offsets.
    // Their core ratio-orbit sets agree by scalar equivalence.
    array<int,Q> s{},ls{},lo{};
    auto fillcore=[&](int th){for(int x=1;x<Q;x++){s[x]=f.add(geo.efrob[x],f.mul(th,geo.ev[x]));assert(s[x]);ls[x]=f.lg[s[x]];}};
    fillcore(th0);vector<uint16_t> coreIds;
    for(auto p:geo.corePlanes){int id=orbitDiff(ls[p[0]],ls[p[1]]);assert(id>=0);coreIds.push_back(id);}
    sort(coreIds.begin(),coreIds.end());coreIds.erase(unique(coreIds.begin(),coreIds.end()),coreIds.end());
    // Independent projective-point enumeration on one space per shard.
    if(ri==shard+start*parts){
      int outer=f.mul(th0,th0);vector<int> pts;vector<int> literal,planes(coreIds.begin(),coreIds.end());
      for(int d:geo.pt)pts.push_back(ls[d]);
      for(int u=0;u<Q;u++)pts.push_back(f.lg[f.add(outer,s[u])]);
      assert(pts.size()==156);
      for(int i=0;i<156;i++)for(int j=0;j<i;j++)literal.push_back(orbitDiff(pts[i],pts[j]));
      for(auto p:geo.mixedPlanes)planes.push_back(orbitDiff(f.lg[f.add(outer,s[p[1]])],ls[p[0]]));
      auto dedup=[](vector<int>& v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());};
      dedup(literal);dedup(planes);assert(literal==planes && literal.front()>=0);
      cout<<"direct_projective_pair_check=12090 plane_check=806 spectrum="<<literal.size()<<"\n";
    }
    vector<uint8_t> forbidden(O,0); // bit 2(i-1) forbids A; bit 2(i-1)+1 forbids base B
    int skip=0,active=0;
    for(int i=1;i<=half;i++){
      uint8_t A_bit=1<<(2*(i-1)), B_bit=A_bit<<1;
      bool clash=false;
      for(int id:coreIds)if(binary_search(coreIds.begin(),coreIds.end(),od.frob[id][i])){clash=true;break;}
      c.orientation_total+=uint64_t(3875)*3875;
      if(clash){c.core_pair_exclusions+=uint64_t(3875)*3875;skip|=A_bit|B_bit;continue;}
      active|=A_bit|B_bit;
      for(int id:coreIds){forbidden[od.frob[id][i]]|=A_bit;forbidden[od.frob[id][9-i]]|=B_bit;}
    }
    c.groups++;c.spaces+=3875;
    if(active){
      vector<Space> spaces;spaces.reserve(3875);
      for(int j=0;j<31;j++){
        int th=f.exp[r+j*H],th2=f.mul(th,th);fillcore(th);
        if(j){vector<uint16_t> t;for(auto p:geo.corePlanes)t.push_back(orbitDiff(ls[p[0]],ls[p[1]]));sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());assert(t==coreIds);}
        for(int k:geo.ev){
          int outer=f.add(th2,k);for(int u=0;u<Q;u++){int v=f.add(outer,s[u]);assert(v);lo[u]=f.lg[v];}
          uint8_t bad=skip;vector<uint16_t> ids;ids.reserve(775);
          for(auto p:geo.mixedPlanes){int id=orbitDiff(lo[p[1]],ls[p[0]]);assert(id>=0);ids.push_back(id);bad|=forbidden[id];c.plane_visits++;if((bad&active)==active)break;}
          if((bad&active)==active)continue;
          assert(ids.size()==775);
          // Dedup; order remains deterministic if sorted, but use unsorted to avoid sort cost
          // since repeated bits do not affect the certificate.  Core ids handled separately.
          spaces.push_back({th,k,bad,move(ids)});
        }
      }
      for(int i=1;i<=half;i++)if(!(skip&(1<<(2*(i-1))))){
        int abit=1<<(2*(i-1)),bbit=abit<<1;
        vector<int> A,B;A.reserve(spaces.size());B.reserve(spaces.size());
        for(int j=0;j<(int)spaces.size();j++){
          if(!(spaces[j].bad&abit))A.push_back(j);
          if(!(spaces[j].bad&bbit))B.push_back(j);
        }
        uint64_t pairs=uint64_t(A.size())*B.size();c.one_sided_pairs+=pairs;
        if(!pairs)continue;
        int W=(A.size()+63)/64;post.assign(size_t(O)*W,0);
        for(int j=0;j<(int)A.size();j++){
          int w=j/64;uint64_t b=uint64_t(1)<<(j%64);
          for(int id:spaces[A[j]].ids){post[size_t(id)*W+w]|=b;c.posting_writes++;}
        }
        vector<uint64_t> live(W);
        words.resize(W);
        for(int bi:B){
          fill(live.begin(),live.end(),~uint64_t(0));if(A.size()%64)live.back()=(uint64_t(1)<<(A.size()%64))-1;
          iota(words.begin(),words.end(),0);int num=W;
          for(int id:spaces[bi].ids){
            int shifted=od.frob[id][i];const uint64_t* row=&post[size_t(shifted)*W];
            for(int j=0;j<num;){int w=words[j];c.word_visits++;live[w]&=~row[w];if(!live[w])words[j]=words[--num];else j++;}
            if(!num)break;
          }
          if(num){
            for(int j=0;j<num;j++){int w=words[j];uint64_t bits=live[w];while(bits){int p=__builtin_ctzll(bits);bits&=bits-1;const auto& a=spaces[A[64*w+p]];const auto& b=spaces[bi];c.positive++;cout<<"CANDIDATE thetaA="<<a.th<<" kA="<<a.k<<" thetaB0="<<b.th<<" kB0="<<b.k<<" frob="<<i<<"\n";}}
          }
        }
      }
    }
    if(c.groups%10==0){c.full_pair_exclusions=c.one_sided_pairs-c.positive;c.print();cout<<"elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<" last_group_index="<<ri<<"\n"<<flush;}
    if(limit&&c.groups>=(uint64_t)limit)break;
  }
  c.full_pair_exclusions=c.one_sided_pairs-c.positive;c.print();cout<<"DONE shard="<<shard<<" parts="<<parts<<" start="<<start<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
