#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <immintrin.h>
using namespace std;
constexpr int M=18,N=1<<M,P=N-1,K=P/3,Q=4,NLINES=1365,NC=4369;
vector<int> ex(2*P),lg(N,-1),classid(N,-1),reps;
vector<array<int,5>> slopes,slogs;
array<int,4> F;
int mul(int x,int y){return x&&y?ex[lg[x]+lg[y]]:0;}
int inv(int x){assert(x);return ex[P-lg[x]];}
int powq(int x){return x?ex[4LL*lg[x]%P]:0;}
int primitive(){for(int p=1;p<N;p+=2){int x=1,i=0;fill(lg.begin(),lg.end(),-1);for(;i<P&&lg[x]<0&&x;i++){ex[i]=x;lg[x]=i;x<<=1;if(x&N)x^=N|p;}if(i==P&&x==1){for(i=0;i<P;i++)ex[P+i]=ex[i];return p;}}abort();}
void classes(){F={0,1,ex[K],ex[2*K]};assert((F[2]^F[3])==1);for(int x:F)classid[x]=-2;for(int a=2;a<N;a++)if(classid[a]==-1){int idx=reps.size();reps.push_back(a);array<int,5> s;s[0]=a;for(int i=0;i<4;i++)s[i+1]=inv(a^F[i]);slopes.push_back(s);array<int,5> l;for(int i=0;i<5;i++)l[i]=lg[s[i]];slogs.push_back(l);int count=0;for(int x:s)for(int c=1;c<4;c++)for(int d:F){int z=mul(x,F[c])^d;if(classid[z]==-1){classid[z]=idx;count++;}else assert(classid[z]==idx);}assert(count==60);}}
struct Bits {array<uint64_t,22> v{};};
bool disj(const Bits&a,const Bits&b){for(int i=0;i<22;i++)if(a.v[i]&b.v[i])return false;return true;}
struct Labels {array<uint16_t,105> v;uint16_t count=0;};
struct Cut {
 array<int,M> piv{},packed{};array<array<uint16_t,64>,3> chunk{};array<int16_t,4096> canon{};array<int,21> pointlogs{};
 int rank=0;
 int reduce(int x)const{for(int i=M-1;i>=0;i--)if((x>>i&1)&&piv[i])x^=piv[i];return x;}
 void ins(int x){x=reduce(x);assert(x);int i=31-__builtin_clz((unsigned)x);piv[i]=x;rank++;}
 int project_raw(int x)const{return chunk[0][x&63]^chunk[1][x>>6&63]^chunk[2][x>>12];}
 int project(int x)const{return canon[project_raw(x)];}
 Cut(int a,int b){for(int x:{1,a,b}){ins(x);ins(mul(x,F[2]));}assert(rank==6);
  int t=0;array<int,12> freebits{};for(int i=0;i<M;i++)if(!piv[i]){freebits[t]=i;packed[i]=1<<t++;}assert(t==12);
  for(int c=0;c<3;c++){for(int i=0;i<6;i++){int x=reduce(1<<(6*c+i)),v=0;for(int j=0;j<M;j++)if(x>>j&1)v^=packed[j];chunk[c][1<<i]=v;}for(int x=1;x<64;x++){int y=x&-x;if(x!=y)chunk[c][x]=chunk[c][y]^chunk[c][x^y];}}
  array<uint16_t,4096> om{};for(int i=0;i<12;i++)om[1<<i]=project_raw(mul(1<<freebits[i],F[2]));for(int x=1;x<4096;x++){int y=x&-x;if(x!=y)om[x]=om[y]^om[x^y];}
  canon.fill(-2);canon[0]=-1;int cnt=0;for(int x=1;x<4096;x++)if(canon[x]==-2){int y=om[x],z=x^y;assert(x<y&&x<z&&y!=z&&canon[y]==-2&&canon[z]==-2);canon[x]=canon[y]=canon[z]=cnt++;}assert(cnt==NLINES);
  int n=0;for(int x:F)for(int y:F)for(int z:F){int w=x^mul(a,y)^mul(b,z);if(w&&lg[w]<K)pointlogs[n++]=lg[w];}assert(n==21);
 }
 bool labels(int id,Labels&out,array<uint16_t,NLINES>&seen,uint16_t stamp)const{out.count=0;for(int l:slogs[id])for(int w:pointlogs){int p=project(ex[l+w]);if(p<0)return false;if(seen[p]!=stamp){seen[p]=stamp;out.v[out.count++]=p;}}return true;}
 bool bits(int id,Bits&out)const{out.v.fill(0);for(int l:slogs[id])for(int w:pointlogs){int p=project(ex[l+w]);if(p<0)return false;out.v[p/64]|=1ULL<<(p%64);}return true;}
};
struct alignas(64) Block {array<uint64_t,8> v{};};
// Exact inverted postings. Each block contains 512 candidate classes, each
// quotient line has one bit per candidate that realizes it. Intersect the
// complements of all postings in a candidate's own mask.
void initial_pairs(const Cut&cut,const vector<int>&ids,vector<pair<int,int>>&survivors,uint64_t &badtriple){
 vector<int> good;vector<Labels> labs;good.reserve(ids.size());labs.reserve(ids.size());array<uint16_t,NLINES> seen{};uint16_t stamp=0;
 for(int c:ids){Labels l;if(cut.labels(c,l,seen,++stamp)){good.push_back(c);labs.push_back(l);}else badtriple++;}
 int n=good.size(),blocks=(n+511)/512;vector<Block> post((size_t)blocks*NLINES);
 for(int i=0;i<n;i++)for(int z=0;z<labs[i].count;z++){int label=labs[i].v[z];post[(i/512)*NLINES+label].v[(i%512)/64]|=1ULL<<(i%64);}
 for(int b=0;b<blocks;b++){
  const Block* p=post.data()+(size_t)b*NLINES;int end=min(n,(b+1)*512);Block tail;
  for(int j=b*512;j<end;j++)tail.v[(j%512)/64]|=1ULL<<(j%64);
  for(int i=0;i<end-1;i++){
   Block mask=tail;if(i>=b*512){int pos=i%512;for(int w=0;w<pos/64;w++)mask.v[w]=0;mask.v[pos/64]&=pos%64==63?0:~((1ULL<<(pos%64+1))-1);}
   auto &l=labs[i];
#if defined(__AVX512F__)
   __m512i x=_mm512_load_si512((const void*)mask.v.data());int j=0;for(;j+7<l.count;j+=8){
    __m512i p0=_mm512_or_si512(_mm512_load_si512((const void*)p[l.v[j]].v.data()),_mm512_load_si512((const void*)p[l.v[j+1]].v.data()));
    __m512i p1=_mm512_or_si512(_mm512_load_si512((const void*)p[l.v[j+2]].v.data()),_mm512_load_si512((const void*)p[l.v[j+3]].v.data()));
    __m512i p2=_mm512_or_si512(_mm512_load_si512((const void*)p[l.v[j+4]].v.data()),_mm512_load_si512((const void*)p[l.v[j+5]].v.data()));
    __m512i p3=_mm512_or_si512(_mm512_load_si512((const void*)p[l.v[j+6]].v.data()),_mm512_load_si512((const void*)p[l.v[j+7]].v.data()));
    x=_mm512_andnot_si512(_mm512_or_si512(_mm512_or_si512(p0,p1),_mm512_or_si512(p2,p3)),x);if(!_mm512_test_epi64_mask(x,x))break;
   }if(!_mm512_test_epi64_mask(x,x))continue;for(;j<l.count;j++)x=_mm512_andnot_si512(_mm512_load_si512((const void*)p[l.v[j]].v.data()),x);_mm512_store_si512((void*)mask.v.data(),x);
#else
   for(int j=0;j<l.count;j++){bool any=false;for(int k=0;k<8;k++){mask.v[k]&=~p[l.v[j]].v[k];any|=mask.v[k]!=0;}if(!any)break;}
#endif
   for(int k=0;k<8;k++){uint64_t w=mask.v[k];while(w){int j=b*512+k*64+__builtin_ctzll(w);assert(i<j&&j<n);survivors.emplace_back(good[i],good[j]);w&=w-1;}}
  }
 }
}
struct Stats{uint64_t pairs=0,after1=0,after2=0,remaining=0,cuts=0,bad=0,ab=0;};
void test(int A,int b,const vector<int>&ids,Stats &st){st.ab++;st.pairs+=(uint64_t)ids.size()*(ids.size()-1)/2;vector<pair<int,int>> survivors;{Cut cut(reps[A],reps[b]);st.cuts++;initial_pairs(cut,ids,survivors,st.bad);}st.after1+=survivors.size();
 for(int ia=0;ia<5&&!survivors.empty();ia++)for(int ib=0;ib<5&&!survivors.empty();ib++){if(ia==0&&ib==0)continue;Cut cut(slopes[A][ia],slopes[b][ib]);st.cuts++;vector<Bits> masks(reps.size());vector<int8_t> seen(reps.size());size_t k=0;for(auto [c,d]:survivors){if(!seen[c])seen[c]=cut.bits(c,masks[c])?1:-1;if(seen[c]<0)continue;if(!seen[d])seen[d]=cut.bits(d,masks[d])?1:-1;if(seen[d]>0&&disj(masks[c],masks[d]))survivors[k++]={c,d};}survivors.resize(k);if(ia==0&&ib==1)st.after2+=k;}
 for(int which=0;which<5&&!survivors.empty();which++){size_t k=0;for(auto [c,d]:survivors){array<int,4> v={A,b,c,d};int i=0,j=2;if(which==1){i=0;j=3;}if(which==2){i=1;j=2;}if(which==3){i=1;j=3;}if(which==4){i=2;j=3;}vector<int> oth;for(int t=0;t<4;t++)if(t!=i&&t!=j)oth.push_back(v[t]);bool good=true;for(int x:slopes[v[i]]){if(!good)break;for(int y:slopes[v[j]]){Cut cut(x,y);st.cuts++;Bits m,n;if(!cut.bits(oth[0],m)||!cut.bits(oth[1],n)||!disj(m,n)){good=false;break;}}}if(good)survivors[k++]={c,d};}survivors.resize(k);}
 st.remaining+=survivors.size();for(auto[c,d]:survivors)cout<<"SURVIVOR "<<A<<" "<<b<<" "<<c<<" "<<d<<" ratios "<<reps[A]<<" "<<reps[b]<<" "<<reps[c]<<" "<<reps[d]<<endl;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):1000000000;int p=primitive();classes();assert(reps.size()==NC);int sub=classid[ex[P/63]];assert(sub>=0&&powq(powq(powq(reps[sub])))==reps[sub]);vector<int> minid(NC),As;for(int a=0;a<NC;a++){int z=reps[a],v=a;for(int i=0;i<9;i++){z=powq(z);v=min(v,classid[z]);}minid[a]=v;if(v==a&&a!=sub)As.push_back(a);}cout<<"modulus "<<p<<" classes "<<reps.size()<<" sub "<<sub<<" A orbits "<<As.size()<<endl;assert(0<=lo&&lo<=hi);hi=min(hi,(int)As.size());Stats st;auto start=chrono::steady_clock::now();uint64_t maxAB=argc>3?strtoull(argv[3],nullptr,10):UINT64_MAX;
 for(int ai=lo;ai<hi;ai++){int a=As[ai];vector<int> eligible;for(int j=a+1;j<NC;j++)if(j!=sub&&minid[j]>=a)eligible.push_back(j);for(size_t bi=0;bi+2<eligible.size();bi++){int b=eligible[bi];vector<int> ids(eligible.begin()+bi+1,eligible.end());test(a,b,ids,st);if(st.ab>=maxAB){cout<<"BENCH ab "<<st.ab<<" pairs "<<st.pairs<<" after1 "<<st.after1<<" after2 "<<st.after2<<" remaining "<<st.remaining<<" cuts "<<st.cuts<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}}
 cout<<"range "<<lo<<":"<<ai+1<<" ab "<<st.ab<<" pairs "<<st.pairs<<" after1 "<<st.after1<<" after2 "<<st.after2<<" remaining "<<st.remaining<<" cuts "<<st.cuts<<" invalid rows "<<st.bad<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
 cout<<(st.remaining?"UNRESOLVED":"PASS")<<" "<<lo<<":"<<hi<<" ab "<<st.ab<<" pairs "<<st.pairs<<" after1 "<<st.after1<<" after2 "<<st.after2<<" remaining "<<st.remaining<<" cuts "<<st.cuts<<endl;return st.remaining?2:0;
}
