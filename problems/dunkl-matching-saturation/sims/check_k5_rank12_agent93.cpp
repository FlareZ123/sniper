#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using U=uint16_t;using V=uint64_t;using W=__uint128_t;
inline int pc(U x){return __builtin_popcount((unsigned)x);}inline int low(U x){return __builtin_ctz((unsigned)x);}
using A=array<U,12>;constexpr U ALL=4095;constexpr int N=297,C=462;
int ix[12][12],col[4096],piv[N];
using R=array<int32_t,C>;
struct M{W mask;array<int8_t,C>row;array<int8_t,N>c;};vector<M> ms;
int64_t maxcoef=0,rows=0;
void init(){int k=0;for(int a=0;a<12;a++)for(int b=a+1;b<12;b++)ix[a][b]=ix[b][a]=k++;k=0;for(int s=0;s<2048;s++)if(pc(s)==5)col[s]=k++;assert(k==C);vector<pair<int,int>> pairs;ms.reserve(62370);
 auto rec=[&](auto&&self,U left)->void{if(!left){M m{};for(auto [a,b]:pairs)m.mask|=W(1)<<ix[a][b];for(int c=0;c<32;c++){int s=0;for(int j=0;j<5;j++)s|=1u<<((c>>j&1)?pairs[j].second:pairs[j].first);if(s&2048)continue;m.row[col[s]]=pc(c)&1?-1:1;}ms.push_back(m);return;}int a=low(left);left^=1u<<a;for(U s=left;s;s&=s-1){int b=low(s);pairs.push_back({a,b});self(self,left^(1u<<b));pairs.pop_back();}};
 for(int a=0;a<12;a++)for(int b=a+1;b<12;b++)rec(rec,ALL^(1u<<a)^(1u<<b));assert(ms.size()==62370);
 array<R,C> basis{};int rank=0;for(auto&m:ms){R x{};for(int j=0;j<C;j++)x[j]=m.row[j];for(int i=0;i<C;i++)if(x[i]){if(!basis[i][i]){if(x[i]<0)for(int j=i;j<C;j++)x[j]=-x[j];assert(x[i]==1);basis[i]=x;rank++;break;}auto q=x[i];for(int j=i;j<C;j++){int64_t z=(int64_t)x[j]-(int64_t)q*basis[i][j];assert(z>-(1ll<<30)&&z<(1ll<<30));x[j]=z;}}}assert(rank==N);k=0;for(int i=0;i<C;i++)if(basis[i][i])piv[k++]=i;for(auto&m:ms)for(int j=0;j<N;j++)m.c[j]=m.row[piv[j]];
}
pair<int,int> rankZ(W complement){array<array<int32_t,N>,N>b{};int r=0,units=0;for(auto&m:ms)if(!(m.mask&complement)){rows++;array<int32_t,N>x{};for(int j=0;j<N;j++)x[j]=m.c[j];for(int i=0;i<N;i++)if(x[i]){if(!b[i][i]){if(x[i]<0)for(int j=i;j<N;j++)x[j]=-x[j];b[i]=x;r++;units+=x[i]==1;break;}auto&p=b[i];while(x[i]){int32_t q=x[i]/p[i];for(int j=i;j<N;j++){int64_t z=(int64_t)x[j]-(int64_t)q*p[j];if(z<=-(1ll<<30)||z>=(1ll<<30)){cerr<<"overflow\n";exit(4);}x[j]=z;maxcoef=max(maxcoef,(int64_t)llabs(z));}if(x[i]){units-=p[i]==1;if(x[i]<0)for(int j=i;j<N;j++)x[j]=-x[j];swap(x,p);units+=p[i]==1;}}}if(r==N&&units==N)break;}return {r,units};}
A decode(W x){A a{};int k=0;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++,k++)if(x>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
// The 3-by-4 rook graph has graph degree five, with every row of size four and column of size three.
// A direct invariant test: its complement's independent sets of size four are exactly its three rows;
// each of the four columns is a triangle crossing the rows, and no other crossing edges exist.
bool rook(W x){A a=decode(x);vector<U> cliques;for(U s=0;s<4096;s++)if(pc(s)==4){bool ok=true;for(U t=s;t;t&=t-1)if(a[low(t)]&s){ok=false;break;}if(ok)cliques.push_back(s);}if(cliques.size()!=3)return false;U un=0;for(U s:cliques){if(un&s)return false;un|=s;}if(un!=ALL)return false;for(int i=0;i<12;i++){U own=0;for(U s:cliques)if(s>>i&1)own=s;U cross=(ALL^own)&~a[i];if(pc(cross)!=2)return false;int j=low(cross),k=low(cross&(cross-1));if(a[j]>>k&1)return false;for(U s:cliques)if(s!=own&&pc(s&cross)!=1)return false;}return true;}
int main(int argc,char**argv){init();ifstream in("crit12_all.bin",ios::binary);if(!in)return 1;long long start=argc>1?stoll(argv[1]):0,end=argc>2?stoll(argv[2]):1735;in.seekg(start*16);long long types=0,bad=0,nonunit=0,rookBad=0,otherBad=0;map<int,long long>hist;for(W x;types<end-start&&in.read(reinterpret_cast<char*>(&x),16);){auto[r,u]=rankZ(x);types++;hist[r]++;if(u!=r)nonunit++;if(r<N){bad++;bool rk=rook(x);rookBad+=rk;otherBad+=!rk;cout<<"BAD hi="<<V(x>>64)<<" lo="<<V(x)<<" rank="<<r<<" units="<<u<<" rook="<<rk<<endl;}if(types%100==0)cerr<<"at "<<start+types<<" rows="<<rows<<endl;}assert(types==end-start);cout<<"range="<<start<<":"<<end<<" types="<<types<<" bad="<<bad<<" rookBad="<<rookBad<<" otherBad="<<otherBad<<" nonunit="<<nonunit<<" rows="<<rows<<" maxcoef="<<maxcoef<<endl;for(auto[r,c]:hist)cout<<"rank "<<r<<" count "<<c<<endl;}
