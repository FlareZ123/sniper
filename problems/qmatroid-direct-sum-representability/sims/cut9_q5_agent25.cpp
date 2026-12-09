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
constexpr int Q=5,M=9,N=1953125,P=N-1,K=P/4,CH=125,NQ=15625,NLINES=3906,WORDS=64;
constexpr array<int,10> pw={1,5,25,125,625,3125,15625,78125,390625,1953125};
constexpr array<int,5> F={0,1,2,3,4};
constexpr array<int,5> invf={0,1,3,2,4};
array<array<uint8_t,CH>,CH> sum3;
vector<int> ex(2*P),lg(N,-1),classid(N,-1),reps;
vector<array<int,6>> slopes;
array<int16_t,NQ> canon;
int add3(int a,int b){return sum3[a][b];}
int add(int a,int b){return add3(a%CH,b%CH)+CH*add3(a/CH%CH,b/CH%CH)+CH*CH*add3(a/(CH*CH),b/(CH*CH));}
int add6(int a,int b){return add3(a%CH,b%CH)+CH*add3(a/CH,b/CH);}
int mul(int x,int y){return x&&y?ex[lg[x]+lg[y]]:0;}
int inv(int x){assert(x);return ex[P-lg[x]];}
int powq(int x){return x?ex[5LL*lg[x]%P]:0;}
int negraw(int x,int c){int v=0;for(int i=0;i<9;i++){v+=(5-(x%5)*c%5)%5*pw[i];x/=5;}return v;}
void precompute(){for(int a=0;a<CH;a++)for(int b=0;b<CH;b++){int v=0,x=a,y=b;for(int i=0;i<3;i++){v+=(x%5+y%5)%5*pw[i];x/=5;y/=5;}sum3[a][b]=v;}canon[0]=-1;int count=0;for(int x=1;x<NQ;x++){int y=x;while(y%5==0)y/=5;int c=invf[y%5];if(c==1)canon[x]=count++;else canon[x]=-2;}assert(count==NLINES);for(int x=1;x<NQ;x++)if(canon[x]==-2){int y=x;while(y%5==0)y/=5;int c=invf[y%5],z=0,w=x;for(int i=0;i<6;i++){z+=(w%5*c%5)*pw[i];w/=5;}assert(canon[z]>=0);canon[x]=canon[z];}}
int primitive(){for(int p=1;p<N;p++){if(p%5==0)continue;array<int,5> red;for(int c=0;c<5;c++)red[c]=negraw(p,c);int x=1,i=0;fill(lg.begin(),lg.end(),-1);for(;i<P&&lg[x]<0&&x;i++){ex[i]=x;lg[x]=i;int t=x/pw[8];x=(x%pw[8])*5;if(t)x=add(x,red[t]);}if(i==P&&x==1){for(i=0;i<P;i++)ex[P+i]=ex[i];return p;}}abort();}
void classes(){for(int x:F)classid[x]=-2;for(int a=5;a<N;a++)if(classid[a]==-1){int idx=reps.size();reps.push_back(a);array<int,6> s;s[0]=a;for(int i=0;i<5;i++)s[i+1]=inv(add(a,(5-i)%5));slopes.push_back(s);int count=0;for(int x:s)for(int c=1;c<5;c++)for(int d:F){int z=add(mul(x,c),d);if(classid[z]==-1){classid[z]=idx;count++;}else assert(classid[z]==idx);}assert(count==120);}}
struct alignas(64) Bits {array<uint64_t,WORDS> v{};};
inline bool disj(const Bits&a,const Bits&b){
#if defined(__AVX512F__)
 for(int i=0;i<WORDS;i+=8){auto x=_mm512_load_si512((const void*)(a.v.data()+i));auto y=_mm512_load_si512((const void*)(b.v.data()+i));if(_mm512_test_epi64_mask(x,y))return false;}return true;
#else
 for(int i=0;i<WORDS;i++)if(a.v[i]&b.v[i])return false;return true;
#endif
}
struct Cut {
 array<int,M> piv{},packed{}; array<array<int,CH>,3> chunk{};
 vector<int16_t> quotient;vector<int> pointlogs;
 int rank=0;
 int reduce(int x) const {for(int i=M-1;i>=0;i--)if(piv[i]){int c=x/pw[i]%5;if(c)x=add(x,mul(piv[i],5-c));}return x;}
 void ins(int x){x=reduce(x);assert(x);int i=M-1;while(x/pw[i]==0)i--;piv[i]=mul(x,invf[x/pw[i]%5]);rank++;}
 int project(int x)const{return canon[add6(add6(chunk[0][x%CH],chunk[1][x/CH%CH]),chunk[2][x/(CH*CH)])];}
 Cut(int a,int b,bool dense=false){for(int x:{1,a,b})ins(x);assert(rank==3);
  int t=0;for(int i=0;i<M;i++)if(!piv[i])packed[i]=pw[t++];assert(t==6);
  array<int,M> base{};for(int i=0;i<M;i++){int x=reduce(pw[i]),v=0;for(int j=0;j<M;j++)v+=(x/pw[j]%5)*packed[j];base[i]=v;}
  for(int c=0;c<3;c++)for(int x=0;x<CH;x++){int y=x,v=0;for(int i=0;i<3;i++){int a=y%5;y/=5;for(int k=0;k<a;k++)v=add6(v,base[3*c+i]);}chunk[c][x]=v;}
  if(dense){quotient.resize(N);int i=0;for(int z=0;z<CH;z++)for(int y=0;y<CH;y++){int u=add6(chunk[1][y],chunk[2][z]);for(int x=0;x<CH;x++)quotient[i++]=canon[add6(chunk[0][x],u)];}assert(i==N);}
  for(int x:F)for(int y:F)for(int z:F){int w=add(add(x,mul(a,y)),mul(b,z));if(w&&lg[w]<K)pointlogs.push_back(lg[w]);}
  assert(pointlogs.size()==31);
 }
 bool bits(int id,Bits&out)const{out.v.fill(0);for(int s:slopes[id]){int l=lg[s];for(int w:pointlogs){int x=ex[l+w];int p=quotient.empty()?project(x):quotient[x];if(p<0)return false;out.v[p/64]|=1ULL<<(p%64);}}return true;}
};
// First-block-transposed layout avoids fetching 512-byte rows when most pairs collide immediately.
struct FastMasks{
 vector<Bits> rows;vector<array<uint64_t,8>> first;
 FastMasks(int n):rows(n),first(n){}
 void copyfirst(int i){copy_n(rows[i].v.begin(),8,first[i].begin());}
 bool firstdisj(int i,int j)const{
#if defined(__AVX512F__)
 auto a=_mm512_loadu_si512((const void*)first[i].data());auto b=_mm512_loadu_si512((const void*)first[j].data());return !_mm512_test_epi64_mask(a,b);
#else
 for(int k=0;k<8;k++)if(first[i][k]&first[j][k])return false;return true;
#endif
 }
 bool restdisj(int i,int j)const{
#if defined(__AVX512F__)
 for(int k=8;k<WORDS;k+=8){auto a=_mm512_load_si512((const void*)(rows[i].v.data()+k));auto b=_mm512_load_si512((const void*)(rows[j].v.data()+k));if(_mm512_test_epi64_mask(a,b))return false;}return true;
#else
 for(int k=8;k<WORDS;k++)if(rows[i].v[k]&rows[j].v[k])return false;return true;
#endif
 }
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):1000000000;precompute();int p=primitive();classes();assert(reps.size()==16276);int A=classid[ex[P/124]];assert(A>=0);int a=reps[A];assert(powq(powq(powq(a)))==a);vector<int> Bs;for(int b=0;b<(int)reps.size();b++)if(b!=A){int z=reps[b],minid=b;for(int i=0;i<9;i++){z=powq(z);minid=min(minid,classid[z]);}if(minid==b)Bs.push_back(b);}cout<<"modulus "<<p<<" classes "<<reps.size()<<" A "<<A<<" a "<<a<<" B orbits "<<Bs.size()<<endl;assert(0<=lo&&lo<=hi);hi=min(hi,(int)Bs.size());uint64_t total=0,after1=0,after2=0,remaining=0,cutcount=0,badtriple=0;auto start=chrono::steady_clock::now();for(int bi=lo;bi<hi;bi++){int b=Bs[bi];vector<int> ids;for(int c=b+1;c<(int)reps.size();c++)if(c!=A)ids.push_back(c);total+=(uint64_t)ids.size()*(ids.size()-1)/2;vector<pair<int,int>> survivors;{
 Cut cut(a,reps[b],true);cutcount++;FastMasks masks(ids.size());vector<int> good;for(int i=0;i<(int)ids.size();i++){if(cut.bits(ids[i],masks.rows[i])){good.push_back(i);masks.copyfirst(i);}else badtriple++;}
 for(size_t ii=0;ii<good.size();ii++){int i=good[ii];for(size_t jj=ii+1;jj<good.size();jj++){int j=good[jj];if(masks.firstdisj(i,j)&&masks.restdisj(i,j))survivors.emplace_back(ids[i],ids[j]);}}
 }
 after1+=survivors.size();int initial=survivors.size();for(int ia=0;ia<6&&!survivors.empty();ia++)for(int ib=0;ib<6&&!survivors.empty();ib++){if(ia==0&&ib==0)continue;Cut cut(slopes[A][ia],slopes[b][ib],survivors.size()>1000);cutcount++;vector<Bits> masks(reps.size());vector<int8_t> seen(reps.size());size_t k=0;for(auto [c,d]:survivors){if(!seen[c])seen[c]=cut.bits(c,masks[c])?1:-1;if(seen[c]<0)continue;if(!seen[d])seen[d]=cut.bits(d,masks[d])?1:-1;if(seen[d]>0&&disj(masks[c],masks[d]))survivors[k++]={c,d};}survivors.resize(k);if(ia==0&&ib==1)after2+=k;}
 for(int which=0;which<5&&!survivors.empty();which++){size_t k=0;for(auto [c,d]:survivors){array<int,4> v={A,b,c,d};int i=0,j=2;if(which==1){i=0;j=3;}if(which==2){i=1;j=2;}if(which==3){i=1;j=3;}if(which==4){i=2;j=3;}vector<int> oth;for(int t=0;t<4;t++)if(t!=i&&t!=j)oth.push_back(v[t]);bool good=true;for(int x:slopes[v[i]]){if(!good)break;for(int y:slopes[v[j]]){Cut cut(x,y);cutcount++;Bits m,n;if(!cut.bits(oth[0],m)||!cut.bits(oth[1],n)||!disj(m,n)){good=false;break;}}}if(good)survivors[k++]={c,d};}survivors.resize(k);}
 remaining+=survivors.size();if(!survivors.empty()){cout<<"SURVIVORS B "<<b<<" count "<<survivors.size()<<endl;for(auto[c,d]:survivors)cout<<A<<" "<<b<<" "<<c<<" "<<d<<" ratios "<<a<<" "<<reps[b]<<" "<<reps[c]<<" "<<reps[d]<<endl;}
 if((bi-lo+1)%10==0||bi==hi-1)cout<<"range "<<lo<<":"<<bi+1<<" pairs "<<total<<" after1 "<<after1<<" after2 "<<after2<<" remaining "<<remaining<<" cuts "<<cutcount<<" invalid rows "<<badtriple<<" last initial "<<initial<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }cout<<(remaining?"UNRESOLVED":"PASS")<<" "<<lo<<":"<<hi<<" pairs "<<total<<" after1 "<<after1<<" after2 "<<after2<<" remaining "<<remaining<<" cuts "<<cutcount<<endl;return remaining?2:0;}
