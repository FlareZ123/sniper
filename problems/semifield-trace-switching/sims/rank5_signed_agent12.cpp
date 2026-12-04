// Exact signed reciprocal-annihilator row bound, binary degree 11, rank five.
// g++ -O3 -march=native -fopenmp -std=c++17 rank5_signed_agent12.cpp -o rank5_signed
// ./rank5_signed generate orbits.txt; OMP_NUM_THREADS=4 ./rank5_signed check orbits.txt LO HI
#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std;
constexpr int Q=2048,N=Q-1,D=10,K=5,R=6,M=32,H=64,THRESH=1069;
int P[N],Log[Q],Tr[Q],Sq[Q],Inv[Q],TraceMask[Q];
int base[1<<D],countMask[1<<D],freeBits[1<<D][K];
uint64_t Walsh[H];
int mul(int a,int b){return a&&b?P[(Log[a]+Log[b])%N]:0;}
void init(){P[0]=1;for(int i=1;i<N;i++){int x=P[i-1]<<1;P[i]=x^(x&Q?0x805:0);}fill(Log,Log+Q,-1);for(int i=0;i<N;i++){assert(P[i]>0&&P[i]<Q&&Log[P[i]]==-1);Log[P[i]]=i;}int x=P[N-1]<<1;assert((x^(x&Q?0x805:0))==1);
 for(int x=1;x<Q;x++){Sq[x]=mul(x,x);Inv[x]=P[(N-Log[x])%N];int s=x,y=x;for(int j=1;j<11;j++){y=mul(y,y);s^=y;}assert(s==0||s==1);Tr[x]=s;}
 for(int x=0;x<Q;x++)for(int j=0;j<11;j++)TraceMask[x]|=Tr[mul(x,1<<j)]<<j;
 for(int h=0;h<H;h++)for(int t=0;t<H;t++)if(__builtin_parity(h&t))Walsh[h]|=1ull<<t;
 int total=0;for(int mask=0;mask<(1<<D);mask++)if(__builtin_popcount(mask)==K){base[mask]=total;int n=0,j=0;for(int p=0;p<D;p++)if(mask>>p&1){int f=((1<<p)-1)&~mask;freeBits[mask][j++]=f;n+=__builtin_popcount(f);}countMask[mask]=1<<n;total+=1<<n;}assert(total==109221651);
}
using Basis=array<int,R>;
Basis decode(int mask,int code){Basis b{};b[0]=1;int j=0;for(int p=0;p<D;p++)if(mask>>p&1){int f=freeBits[mask][j],k=__builtin_popcount(f);int row=(1<<p)|_pdep_u32(code&((1<<k)-1),f);b[++j]=row<<1;code>>=k;}assert(j==K&&code==0);return b;}
int encode(const Basis& b){int row[D]={},mask=0;for(int x:b){x>>=1;while(x){int p=31-__builtin_clz(x);if(row[p])x^=row[p];else{row[p]=x;mask|=1<<p;break;}}}assert(__builtin_popcount(mask)==K);for(int p=0;p<D;p++)if(row[p])for(int j=p+1;j<D;j++)if(row[j]>>p&1)row[j]^=row[p];int c=0,shift=0,j=0;for(int p=0;p<D;p++)if(row[p]){int f=freeBits[mask][j++];c|=_pext_u32(row[p],f)<<shift;shift+=__builtin_popcount(f);}assert(c>=0&&c<countMask[mask]);return base[mask]+c;}
array<int,H> span(const Basis& b){array<int,H>S{};for(int j=0;j<R;j++)for(int i=0;i<(1<<j);i++)S[i+(1<<j)]=S[i]^b[j];return S;}
void generate(const string& filename){vector<uint8_t> seen(109221651,0);ofstream out(filename);assert(out);int n=0,visited=0,minorbit=1000,maxorbit=0;for(int mask=0;mask<(1<<D);mask++)if(countMask[mask])for(int c=0;c<countMask[mask];c++){int id=base[mask]+c;if(seen[id])continue;Basis b=decode(mask,c);assert(encode(b)==id);out<<id;for(int x:b)out<<' '<<x;out<<'\n';n++;int fresh=0;for(int j=0;j<11;j++){auto S=span(b);for(int u:S)if(u){Basis v{};for(int i=0;i<R;i++)v[i]=mul(b[i],Inv[u]);int h=encode(v);if(!seen[h])seen[h]=1,fresh++;}for(int& x:b)x=Sq[x];}assert(seen[id]);visited+=fresh;minorbit=min(minorbit,fresh);maxorbit=max(maxorbit,fresh);if(n%10000==0)cerr<<"orbits="<<n<<" visited="<<visited<<"\n";}
 assert(visited==109221651&&accumulate(seen.begin(),seen.end(),uint64_t(0))==109221651);cerr<<"GEN COMPLETE orbits="<<n<<" visited="<<visited<<" minorbit="<<minorbit<<" maxorbit="<<maxorbit<<"\n";assert(n==157607&&minorbit==693&&maxorbit==693);}
// Correlation bound for one coset. Each sign pattern is the restriction of
// a character to U; translations only add an overall sign, irrelevant here.
void coset(const array<int,H>& S,int v,int best[H]){
 alignas(64) uint64_t cw[Q];uint64_t basis[11]={};for(int t=0;t<H;t++){int y=S[t]^v;if(!y)continue;int m=TraceMask[Inv[y]];while(m){int j=__builtin_ctz(m);m&=m-1;basis[j]|=1ull<<t;}}
 cw[0]=0;for(int j=0;j<11;j++)for(int a=0;a<(1<<j);a++)cw[a+(1<<j)]=cw[a]^basis[j];cw[0]=cw[1]; // exclude a=0, duplicate a nonzero row
 int len=H-(v==0);uint64_t mask=v==0?~1ull:~0ull;
 for(int h=0;h<H;h++){__m512i p=_mm512_set1_epi64(Walsh[h]&mask),lo=_mm512_set1_epi64(64),hi=_mm512_setzero_si512();for(int a=0;a<Q;a+=8){__m512i d=_mm512_popcnt_epi64(_mm512_xor_si512(_mm512_load_si512(cw+a),p));lo=_mm512_min_epu64(lo,d);hi=_mm512_max_epu64(hi,d);}alignas(64) uint64_t aa[8],bb[8];_mm512_store_si512(aa,lo);_mm512_store_si512(bb,hi);int mi=*min_element(aa,aa+8),ma=*max_element(bb,bb+8);best[h]=max(len-2*mi,2*ma-len);assert(best[h]>=0&&best[h]<=len);}
}
int bound(const Basis& b){auto S=span(b);bool seen[Q]={};int total[H]={},extra=0,n=0;for(int v=0;v<Q;v++)if(!seen[v]){for(int t:S){assert(!seen[v^t]);seen[v^t]=true;}n++;int z[H];coset(S,v,z);for(int h=0;h<H;h++)total[h]+=z[h];extra=max(extra,H-(v==0)-z[0]);}assert(n==M);total[0]+=extra;return *max_element(total,total+H);}
void check(const string& filename,int lo,int hi){ifstream in(filename);assert(in);vector<Basis> list;vector<int> ids;int id;while(in>>id){Basis b{};for(int&x:b)in>>x;assert(encode(b)==id);list.push_back(b);ids.push_back(id);}assert(list.size()==157607);hi=min(hi,(int)list.size());assert(0<=lo&&lo<hi);int mx=0,bad=0,mi=Q,imax=-1;uint64_t sum=0;
 #pragma omp parallel for reduction(max:mx) reduction(min:mi) reduction(+:bad,sum) schedule(dynamic,32)
 for(int i=lo;i<hi;i++){int z=bound(list[i]);mx=max(mx,z);mi=min(mi,z);sum+=z;if(z>=THRESH){bad++;
 #pragma omp critical
 {cerr<<"BAD index="<<i<<" bound="<<z<<" basis=";for(int x:list[i])cerr<<x<<",";cerr<<"\n";}}}
 cout<<"CHECK "<<lo<<" "<<hi<<" count="<<hi-lo<<" min="<<mi<<" max="<<mx<<" sum="<<sum<<" bad="<<bad<<"\n";
}
int main(int argc,char**argv){init();assert(argc>=3);string cmd=argv[1];if(cmd=="generate")generate(argv[2]);else{assert(cmd=="check"&&argc==5);check(argv[2],atoi(argv[3]),atoi(argv[4]));}}
