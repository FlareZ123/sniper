#define main oldmain
#include "tuple_transport_agent138.cpp"
#undef main
#include <omp.h>
int main(int argc,char**argv){r=9;n=28;full=(1u<<n)-1;for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=min(i,r);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}int V=C[n][r],q=1<<25;vector<char>cut(V);ifstream in(argc>1?argv[1]:"cut9.txt");assert(in);char c;M m;L cs=0,ci=0;while(in>>c>>m){assert(!cut[idx(m)]);cut[idx(m)]=1;if(c=='S')cs++;else ci+=fibre(m)-1;}cerr<<"star "<<cs<<" image "<<ci<<"\n";vector<uint32_t>a(q),b(q);M tail=(1u<<25)-1;for(M x=(1u<<8)-1;x<=tail;x=nxt(x)){a[x]=!cut[idx((x<<2)|1u)];b[x]=!cut[idx((x<<2)|2u)];}for(int h=1;h<q;h*=2){
 #pragma omp parallel for schedule(static)
 for(int j=0;j<q;j+=2*h)for(int k=j+h;k<j+2*h;k++){a[k]+=a[k-h];b[k]+=b[k-h];}}
 #pragma omp parallel for schedule(static)
 for(int j=0;j<q;j++)a[j]*=b[j];
 for(int h=1;h<q;h*=2){
 #pragma omp parallel for schedule(static)
 for(int j=0;j<q;j+=2*h)for(int k=j+h;k<j+2*h;k++)a[k]-=a[k-h];}
 L candidates=0,blocked=0,zeros=0;vector<int>hist(12900);for(M e=(1u<<r)-1;e<=full;e=nxt(e)){if((e&3)||!allowed(e)||fibre(e))continue;M f=early(e,false),g=early(e,true),l=pred(e);if(g&&(g&3)==3){int p=2;while(g>>p&1)p++;g=(g&~2u)|(1u<<p);}if(g&&__builtin_popcount(g&3)!=1)g=0;if(!cut[idx(f)]||(g&&!cut[idx(g)])||(l&&!cut[idx(l)]))continue;candidates++;M co=full&~(e|3u);co^=1u<<(31-__builtin_clz(co));assert(__builtin_popcount(co)==16);uint32_t count=a[co>>2];assert(count<=12870);hist[count]++;if(!count)blocked++;else zeros++;}cout<<"one-node candidate "<<candidates<<" matched zero price "<<zeros<<" blocked "<<blocked<<" full binary quotient gain "<<blocked-cs-ci<<"\n";for(int i=0;i<=12870;i++)if(hist[i])cout<<i<<" "<<hist[i]<<"\n";return 0;}
