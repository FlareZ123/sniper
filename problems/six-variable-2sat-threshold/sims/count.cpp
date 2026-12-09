#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using U=uint64_t;
U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
int main(){std::vector<U> v={~0ull},w,clauses;int t=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int ab=1;ab<4;ab++){U mask=~0ull;for(int a=0;a<64;a++)if(((a>>i)&1)*2+((a>>j)&1)==ab)mask&=~(1ull<<a);clauses.push_back(mask);w=v;for(U u:v)w.push_back(u&mask);std::sort(w.begin(),w.end());w.erase(std::unique(w.begin(),w.end()),w.end());v.swap(w);fprintf(stderr,"state build %d %zu\n",++t,v.size());}w.clear();w.shrink_to_fit();assert(v.back()==~0ull);const size_t N=v.size();size_t H=1;while(H<2*N)H<<=1;std::vector<uint32_t> h(H,0);for(uint32_t i=0;i<N;i++){size_t j=hash(v[i])&(H-1);while(h[j])j=(j+1)&(H-1);h[j]=i+1;}auto find=[&](U x){size_t j=hash(x)&(H-1);while(h[j]&&v[h[j]-1]!=x)j=(j+1)&(H-1);assert(h[j]);return h[j]-1;};
std::vector<std::array<U,46>> c(N);std::vector<unsigned char> lo(N,46),hi(N,0);c[N-1][0]=1;lo[N-1]=hi[N-1]=0;int q=0;
for(U mask:clauses){size_t active=0;for(uint32_t i=0;i<N;i++)if(lo[i]<=hi[i]){active++;uint32_t j=find(v[i]&mask);assert(j<=i);int a=lo[i],b=hi[i];for(int k=b;k>=a;k--)c[j][k+1]+=c[i][k];lo[j]=std::min<int>(lo[j],a+1);hi[j]=std::max<int>(hi[j],b+1);}fprintf(stderr,"coefficient DP %d active %zu\n",++q,active);}
U hist[46][65]={};for(size_t i=0;i<N;i++){int pop=__builtin_popcountll(v[i]);assert(pop>=1);for(int k=lo[i];k<=hi[i];k++)hist[k][pop]+=c[i][k];}for(int k=0;k<46;k++){printf("%d",k);for(int j=1;j<=64;j++)printf(" %llu",(unsigned long long)hist[k][j]);puts("");}
}
