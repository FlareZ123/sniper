#include <array>
#include <vector>
#include <unordered_map>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <string>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
vector<vector<int>> spaces(int n,int d){vector<vector<int>> ret;vector<int> b; auto rec=[&](auto&&self,int start){if((int)b.size()==d){ret.push_back(b);return;}for(int p=start;p<n;p++){int avail=((1<<n)-1)^((1<<(p+1))-1); for(int tail=avail;;tail=(tail-1)&avail){int v=(1<<p)|tail;bool ok=true;for(int w:b)if(w&(1<<p)){ok=false;break;}if(ok){b.push_back(v);self(self,p+1);b.pop_back();}if(!tail)break;}}};rec(rec,0);return ret;}
vector<int> span(const vector<int>& b){vector<int>s={0};for(int v:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^v);}return s;}
struct Flat {u32 mask; u32 dir;};
vector<Flat> flats(int d){vector<Flat>out;for(auto&b:spaces(5,d)){auto s=span(b);u32 dm=0;for(int x:s)dm|=1u<<x;u32 seen=0;for(int a=0;a<32;a++)if(!(seen>>a&1)){u32 m=0;for(int x:s)m|=1u<<(x^a);seen|=m;out.push_back({m,dm});}}return out;}
int dimsum(u32 a,u32 b){return __builtin_ctz((unsigned)(__builtin_popcount(a)*__builtin_popcount(b)/__builtin_popcount(a&b)));}
u64 key(u32 f1,u32 f2){return (u64(f1)<<32)|f2;}
struct Kernel {array<array<array<u32,4>,2>,12> cell; array<int,8> pts; int u;int k;array<int,256> mp;};
struct Dec{u32 a,b,ma,mb;int type;};
// V0 has bits 0,1 and V1 bits 2,3 in the 4D vertical coordinate.
const unsigned V0=15,V1=(1u<<0)|(1u<<4)|(1u<<8)|(1u<<12);
unsigned pull(const Kernel&K,u32 d){unsigned b=0;for(int v=0;v<16;v++)if(d>>K.mp[v<<4]&1)b|=1u<<v;return b;}
u32 space_sum(u32 a,u32 b){u32 ret=0;for(int x=0;x<32;x++)if(a>>x&1)for(int y=0;y<32;y++)if(b>>y&1)ret|=1u<<(x^y);return ret;}
unsigned split_sum(unsigned a,unsigned b){unsigned ret=0;for(int x=0;x<16;x++)if(a>>x&1)for(int y=0;y<16;y++)if(b>>y&1)ret|=1u<<(x^y);return ret;}
bool split_ok(const Kernel&K,const Dec&d){
 assert(d.type==1);unsigned a=pull(K,d.a),b=pull(K,d.b),h=pull(K,space_sum(d.a,d.b));
 if(h==65535){auto f=[](unsigned x){return __builtin_popcount(x)==8 && ((x&V0)==V0 ||(x&V1)==V1);};return f(a)&&f(b);}
 assert(__builtin_popcount(h)==8);
 unsigned need=(h&V0)==V0?V0:(h&V1)==V1?V1:split_sum(h&V0,h&V1);
 assert(__builtin_popcount(need)==4);return a==need&&b==need;
}
int main(int argc,char**argv){auto a=flats(3),b=flats(2);assert(a.size()==620&&b.size()==1240);unordered_map<u64,vector<Dec>> holes;
for(auto p:a)for(auto q:a)if(p.mask<q.mask){int d=dimsum(p.dir,q.dir);if(d==4 && !(p.mask&q.mask))holes[key(p.mask|q.mask,0)].push_back({p.dir,q.dir,p.mask,q.mask,1}); if(d==5 && (p.mask&q.mask))holes[key(p.mask|q.mask,p.mask&q.mask)].push_back({p.dir,q.dir,p.mask,q.mask,2});}
for(auto p:a)for(auto q:b)if(dimsum(p.dir,q.dir)==4&&!(p.mask&q.mask))holes[key(p.mask|q.mask,q.mask)].push_back({p.dir,q.dir,p.mask,q.mask,4});
for(auto p:b)for(auto q:b)if(p.mask<q.mask&&dimsum(p.dir,q.dir)==4&&!(p.mask&q.mask))holes[key(p.mask|q.mask,p.mask|q.mask)].push_back({p.dir,q.dir,p.mask,q.mask,8});
vector<Kernel> ks;auto ss=spaces(8,3);assert(ss.size()==97155);for(auto &basis:ss){auto pts=span(basis);int u=0;unsigned hp=0;int k=0;bool ok=true;for(int v:pts){hp|=1u<<(v&7);if(v && (v&15)==0){int z=v>>4;if(z<4||((z&3)==0)){ok=false;break;}}if(v&&!(v&7))k=v;}if(!ok)continue;u=__builtin_ctz((unsigned)__builtin_popcount(hp));if(u<2 || (u==2&&(hp&2)))continue;Kernel K;copy(pts.begin(),pts.end(),K.pts.begin());K.u=u;K.k=k;
array<int,256> mp;mp.fill(-1);for(int v:pts)mp[v]=0;vector<int> extended=pts;int nextbit=1;for(int i=0;i<8;i++){int v=1<<i;if(mp[v]>=0)continue;int len=extended.size();for(int j=0;j<len;j++){int w=extended[j];assert(mp[w^v]<0);mp[w^v]=mp[w]|nextbit;extended.push_back(w^v);}nextbit<<=1;}assert(nextbit==32&&extended.size()==256);
for(int i=0;i<12;i++){int t=2+i/2,a=i%2;int c=t+8*a;for(int s=0;s<2;s++)for(int o=0;o<4;o++){u32 m=0;for(int j=0;j<4;j++){int z=s?(o|(j<<2)):(j|(o<<2));m|=1u<<mp[c+(z<<4)];}assert(__builtin_popcount(m)==4);K.cell[i][s][o]=m;}}K.mp=mp;ks.push_back(K);}assert(ks.size()==58368);

assert(argc>=2);
ifstream in(argv[1]);int mask;array<int,12> off;int nr=0;
long long total_words=0,total_large=0,total_old=0,total_new=0;
vector<int> sel8;for(int j=0;j<(1<<16);j++)if(__builtin_popcount((unsigned)j)==8)sel8.push_back(j);assert(sel8.size()==12870);
while(in>>mask){for(int&i:off)in>>i;nr++;int orb;in>>orb;if(argc>2&&nr!=stoi(argv[2]))continue;
 vector<int>C;for(int i=0;i<12;i++){int t=2+i/2,a=i%2;int c=t+8*a,s=(mask>>i)&1,o=off[i];for(int j=0;j<4;j++){int z=s?(o|(j<<2)):(j|(o<<2));C.push_back(c+(z<<4));}}assert(C.size()==48);
 array<u64,256> pairs{};array<array<int,256>,48> partner;for(auto&a:partner)a.fill(-1);
 for(int i=0;i<48;i++)for(int j=i+1;j<48;j++){int v=C[i]^C[j];pairs[v]|=(1ull<<i)|(1ull<<j);partner[i][v]=j;partner[j][v]=i;}
 struct Local{int kid;array<u64,16> pairs;array<int,16> pd;};vector<Local> loc;
 for(int ki=0;ki<(int)ks.size();ki++){auto &K=ks[ki];u32 once=0,twice=0;bool ok=true;for(int i=0;i<12;i++){u32 m=K.cell[i][mask>>i&1][off[i]];if(twice&m){ok=false;break;}twice|=once&m;once|=m;}if(!ok||once!=0xffffffffu)continue;auto it=holes.find(key(~twice,0));if(it==holes.end())continue;
 if(none_of(it->second.begin(),it->second.end(),[&](const Dec&d){return split_ok(K,d);}))continue;
 Local t;t.kid=ki;array<u64,32> bins{};for(int i=0;i<48;i++)bins[K.mp[C[i]]]|=1ull<<i;int n=0;for(int x=0;x<32;x++)if(__builtin_popcountll(bins[x])==2){u64 g=bins[x];t.pairs[n]=g;int c=__builtin_ctzll(g);t.pd[n]=C[c]^C[__builtin_ctzll(g&(g-1))];n++;}assert(n==16);loc.push_back(t);
 }
 cerr<<"rep "<<nr<<" mask "<<mask<<" orbit "<<orb<<" local kernels "<<loc.size()<<endl;
 assert(loc.size()<65536);vector<u64> rec;rec.reserve(loc.size()*1800ull);
 // Enumerate exactly eight of the sixteen double pairs, with zero point XOR.
 for(int ki=0;ki<(int)loc.size();ki++){auto&t=loc[ki];for(int g:sel8){int v=0;u64 pat=0;for(int q=g;q;q&=q-1){int j=__builtin_ctz((unsigned)q);v^=t.pd[j];pat|=t.pairs[j];}if(!v)rec.push_back((pat<<16)|ki);}}
 vector<u64> tmp(rec.size());vector<size_t> ct(65536);
 for(int sh=0;sh<64;sh+=16){fill(ct.begin(),ct.end(),0);for(u64 a:rec)ct[(a>>sh)&65535]++;size_t sum=0;for(auto&c:ct){size_t z=c;c=sum;sum+=z;}for(u64 a:rec)tmp[ct[(a>>sh)&65535]++]=a;swap(tmp,rec);}vector<u64>().swap(tmp);
 long long words=0,large=0,old=0,rankpass=0,pointpass=0,newc=0;
 for(size_t st=0;st<rec.size();){size_t en=st+1;u64 pat=rec[st]>>16;while(en<rec.size()&&(rec[en]>>16)==pat)en++;words++;if(en-st<6){st=en;continue;}large++;
 array<int,256>used{};vector<int> kk;for(size_t z=st;z<en;z++){int k=rec[z]&65535;kk.push_back(k);for(int v:ks[loc[k].kid].pts)if(v)used[v]++;}st=en;
 array<int,256>cap{},base{},extra{},oldcap{};int total=0,oldt=0;for(int v=1;v<256;v++)if(used[v]){if(pairs[v]){u64 q=pat&pairs[v];bool both=q&&q!=pairs[v];oldcap[v]=both?15:22; if(!(v&7)){cap[v]=base[v]=both?1:2;}else{cap[v]=both?15:22;base[v]=both?7:14;extra[v]=8;}}else if(v&7){oldcap[v]=36;cap[v]=23;base[v]=16;extra[v]=7;}else if(v&8){oldcap[v]=36;cap[v]=base[v]=4;}else{oldcap[v]=cap[v]=base[v]=80;}total+=cap[v];oldt+=oldcap[v];}
 if(oldt<840)continue;
 int oldsum=0;for(int k:kk){int m=1000;for(int v:ks[loc[k].kid].pts)if(v)m=min(m,oldcap[v]);oldsum+=m;}if(oldsum<120)continue;
 bool oldok=true;for(int i=0;i<48;i++)if(pat>>i&1){int s=0;for(int v=1;v<256;v++)if(partner[i][v]>=0&&used[v])s+=oldcap[v];if(s<120){oldok=false;break;}}if(!oldok)continue;
 old++;
 if(total<840)continue;int summax=0;for(int k:kk){int m=1000;for(int v:ks[loc[k].kid].pts)if(v)m=min(m,cap[v]);summax+=m;}if(summax<120)continue;rankpass++;
 // Fixed actual isolate M: shifted differences M+N+T have invertible
 // pairwise differences. At most one can have nullity four.
 int majsum=0;bool ok=true;for(int i=0;i<48;i++){int s=0,m=0;for(int v=1;v<256;v++)if(partner[i][v]>=0&&used[v]){assert(((pat>>i)^(pat>>partner[i][v]))%2==0);s+=base[v];m=max(m,extra[v]);}int maxc=min(120,s+m);if(pat>>i&1){if(maxc<120){ok=false;break;}}else majsum+=maxc;}if(!ok||majsum<1920)continue;pointpass++;
 newc++;
 }
 total_words+=words;total_large+=large;total_old+=old;total_new+=newc;
 cout<<nr<<" "<<mask<<" "<<orb<<" words="<<words<<" large="<<large<<" old="<<old<<" rank="<<rankpass<<" point="<<pointpass<<" new="<<newc<<"\n";cout.flush();
}
cerr<<"uniform totals "<<total_words<<" "<<total_large<<" "<<total_old<<" "<<total_new<<endl;
}
