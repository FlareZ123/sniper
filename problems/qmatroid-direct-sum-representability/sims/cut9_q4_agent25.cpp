#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int M=18, N=1<<M, P=N-1, K=P/3, Q=4, WORDS=22;
vector<int> ex(2*P),lg(N,-1),classid(N,-1), reps;
vector<array<int,5>> slopes;
array<int,4> F;
int mul(int x,int y){return x&&y?ex[lg[x]+lg[y]]:0;}
int inv(int x){assert(x);return ex[P-lg[x]];}
int divi(int x,int y){assert(y);return x?ex[lg[x]+P-lg[y]]:0;}
int pow4(int x){return x?ex[4LL*lg[x]%P]:0;}
int primitive(){for(int p=1;p<N;p+=2){int x=1,i=0;fill(lg.begin(),lg.end(),-1);for(;i<P&&lg[x]<0&&x;i++){ex[i]=x;lg[x]=i;x<<=1;if(x&N)x^=N|p;}if(i==P&&x==1){for(i=0;i<P;i++)ex[P+i]=ex[i];return p;}}abort();}
void classes(){F={0,1,ex[K],ex[2*K]};assert((F[2]^F[3])==1);for(int x:F)classid[x]=-2;for(int a=2;a<N;a++)if(classid[a]==-1){int idx=reps.size();reps.push_back(a);array<int,5> s;s[0]=a;for(int i=0;i<4;i++)s[i+1]=inv(a^F[i]);slopes.push_back(s);int count=0;for(int x:s)for(int c=1;c<4;c++)for(int d:F){int z=mul(x,F[c])^d;if(classid[z]==-1){classid[z]=idx;count++;}else assert(classid[z]==idx);}assert(count==60);}}
struct Bits {array<uint64_t,WORDS> v{};bool bad=false;};
bool disj(const Bits&a,const Bits&b){if(a.bad||b.bad)return false;for(int i=0;i<WORDS;i++)if(a.v[i]&b.v[i])return false;return true;}
struct Cut {
 array<int,M> piv{};array<int,M> packed{};vector<int> quotient;vector<int> pointlogs;
 int rank=0;
 int reduce(int x){for(int i=M-1;i>=0;i--)if((x>>i&1)&&piv[i])x^=piv[i];return x;}
 void add(int x){x=reduce(x);assert(x);int i=31-__builtin_clz((unsigned)x);piv[i]=x;rank++;}
 Cut(int a,int b):quotient(N){for(int x:{1,a,b}){add(x);add(mul(x,F[2]));}assert(rank==6);
  int t=0;for(int i=0;i<M;i++)if(!piv[i])packed[i]=1<<t++;assert(t==12);
  vector<int> pmap(N);for(int i=0;i<M;i++){int x=reduce(1<<i),v=0;for(int j=0;j<M;j++)if(x>>j&1)v^=packed[j];pmap[1<<i]=v;}
  for(int x=1;x<N;x++){int y=x&-x;if(x!=y)pmap[x]=pmap[y]^pmap[x^y];}
  array<int,4096> canon;canon.fill(-2);int cnt=0;
  for(int x=0;x<N;x++){int t0=pmap[x],t1=pmap[mul(x,F[2])],t2=pmap[mul(x,F[3])];int v=min({t0,t1,t2});if(!v){assert(!t0&&!t1&&!t2);quotient[x]=-1;continue;}if(canon[v]==-2)canon[v]=cnt++;quotient[x]=canon[v];}
  assert(cnt==1365);for(int x:F)for(int y:F)for(int z:F){int w=x^mul(a,y)^mul(b,z);if(w&&lg[w]<K)pointlogs.push_back(lg[w]);}
  assert(pointlogs.size()==21);
 }
 Bits bits(int id){Bits out;for(int s:slopes[id]){int l=lg[s];for(int w:pointlogs){int p=quotient[ex[l+w]];if(p<0){out.bad=true;return out;}out.v[p/64]|=1ULL<<(p%64);}}return out;}
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):1000000000;int p=primitive();classes();assert(reps.size()==4369);int A=classid[ex[P/63]];assert(A>=0);int a=reps[A];assert(pow4(pow4(pow4(a)))==a);vector<int> Bs;for(int b=0;b<(int)reps.size();b++)if(b!=A){int z=reps[b],minid=b;for(int i=0;i<9;i++){z=pow4(z);minid=min(minid,classid[z]);}if(minid==b)Bs.push_back(b);}cout<<"modulus "<<p<<" classes "<<reps.size()<<" A "<<A<<" a "<<a<<" B orbits "<<Bs.size()<<endl;assert(0<=lo&&lo<=hi);hi=min(hi,(int)Bs.size());uint64_t total=0,after1=0,after2=0,remaining=0,cutcount=0,badtriple=0;for(int bi=lo;bi<hi;bi++){int b=Bs[bi];vector<int> ids;for(int c=b+1;c<(int)reps.size();c++)if(c!=A)ids.push_back(c);total+=(uint64_t)ids.size()*(ids.size()-1)/2;vector<pair<int,int>> survivors;{
 // A, B are distinct scalar classes, so 1,a,b independent.
 Cut cut(a,reps[b]);cutcount++;vector<Bits> masks;for(int c:ids)masks.push_back(cut.bits(c));for(int i=0;i<(int)ids.size();i++){if(masks[i].bad){badtriple++;continue;}for(int j=i+1;j<(int)ids.size();j++)if(disj(masks[i],masks[j]))survivors.emplace_back(ids[i],ids[j]);}}
 after1+=survivors.size();int initial=survivors.size();for(int ia=0;ia<5&&!survivors.empty();ia++)for(int ib=0;ib<5&&!survivors.empty();ib++){if(ia==0&&ib==0)continue;Cut cut(slopes[A][ia],slopes[b][ib]);cutcount++;vector<Bits> masks(reps.size());vector<uint8_t> seen(reps.size());size_t k=0;for(auto [c,d]:survivors){if(!seen[c]){masks[c]=cut.bits(c);seen[c]=1;}if(!seen[d]){masks[d]=cut.bits(d);seen[d]=1;}if(disj(masks[c],masks[d]))survivors[k++]={c,d};}survivors.resize(k);if(ia==0&&ib==1)after2+=k;}
 // If the initial pair's 25 cuts leave a survivor, test other aligned pairs.
 for(int which=0;which<5&&!survivors.empty();which++){size_t k=0;for(auto [c,d]:survivors){array<int,4> v={A,b,c,d};int i=0,j=2;if(which==1){i=0;j=3;}if(which==2){i=1;j=2;}if(which==3){i=1;j=3;}if(which==4){i=2;j=3;}vector<int> oth;for(int t=0;t<4;t++)if(t!=i&&t!=j)oth.push_back(v[t]);bool good=true;for(int x:slopes[v[i]]){if(!good)break;for(int y:slopes[v[j]]){Cut cut(x,y);cutcount++;if(!disj(cut.bits(oth[0]),cut.bits(oth[1]))){good=false;break;}}}if(good)survivors[k++]={c,d};}survivors.resize(k);}
 remaining+=survivors.size();if(!survivors.empty()){cout<<"SURVIVORS B "<<b<<" count "<<survivors.size()<<endl;for(auto[c,d]:survivors)cout<<A<<" "<<b<<" "<<c<<" "<<d<<" ratios "<<a<<" "<<reps[b]<<" "<<reps[c]<<" "<<reps[d]<<endl;}
 if((bi-lo+1)%10==0||bi==hi-1)cout<<"range "<<lo<<":"<<bi+1<<" pairs "<<total<<" after1 "<<after1<<" after2 "<<after2<<" remaining "<<remaining<<" cuts "<<cutcount<<" invalid rows "<<badtriple<<" last initial "<<initial<<endl;
 }cout<<(remaining?"UNRESOLVED":"PASS")<<" "<<lo<<":"<<hi<<" pairs "<<total<<" after1 "<<after1<<" after2 "<<after2<<" remaining "<<remaining<<" cuts "<<cutcount<<endl;return remaining?2:0;}
