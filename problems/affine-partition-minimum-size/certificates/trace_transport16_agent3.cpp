// Exhaustive search of F_2-linear endpoint bijections W^2 -> W^2 over F16.
// This is ONLY the two parallel Cartesian complement, F2-linear transport template.
// Build: g++ -O3 -std=c++17 trace_transport16.cpp -o search
// Run: ./search 1 255   (inclusive encoded first basis images; candidates must lie in W^2)
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=16, DIM=6, ECOUNT=64;
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int trace(int a){int r=0;for(int i=0;i<4;i++){r^=a;a=mul(a,a);}return r;}
int D[DIM]={1,16,2,32,4,64};
vector<int> E;
uint8_t ev[17][256],scale[16][256],V[DIM][16][64];
uint16_t expansion[65536][16];
uint8_t spans[DIM+1][16][64];
uint16_t masks[DIM+1][16][17];
uint64_t nodes[DIM+1],rejected[DIM+1],sol;int chosen[DIM];
int first_min,first_max;
void rec(int j){++nodes[j];if(j==DIM){++sol;if(sol<=100){cout<<"solution";for(int x:chosen)cout<<" "<<x;cout<<"\n";}return;}int n=1<<j;
for(int ci=1;ci<ECOUNT;ci++){if(!j&&(E[ci]<first_min||E[ci]>first_max))continue;bool ok=true;
 for(int t=1;t<Q;t++){int p=V[j][t][ci];auto old=spans[j][t];for(int z=0;z<n;z++)if(old[z]==p){ok=false;break;}if(!ok)break;if(t==1)continue;
  uint16_t *m0=masks[j][t],*m1=masks[j+1][t];bool any=false;for(int d=0;d<=Q;d++){m1[d]=expansion[m0[d]][ev[d][p]];any|=m1[d]!=0;}if(!any){ok=false;break;}}
 if(!ok){++rejected[j];continue;}
 for(int t=1;t<Q;t++){int p=V[j][t][ci];auto old=spans[j][t],dst=spans[j+1][t];for(int z=0;z<n;z++){dst[z]=old[z];dst[z+n]=old[z]^p;}}
 chosen[j]=E[ci];rec(j+1);
}}
int main(int argc,char**argv){first_min=argc>1?atoi(argv[1]):1;first_max=argc>2?atoi(argv[2]):255;vector<int> W;for(int x=0;x<Q;x++)if(trace(x)==0)W.push_back(x);for(int x:W)for(int y:W)E.push_back(x+Q*y);if(E.size()!=ECOUNT)abort();
 // Each D_i belongs to W^2, and their binary subset sums are all of W^2.
 bool seen[256]={};for(int m=0;m<64;m++){int p=0;for(int j=0;j<DIM;j++)if(m>>j&1)p^=D[j];if(seen[p]||trace(p&15)||trace(p>>4))abort();seen[p]=true;}
 for(int t=0;t<Q;t++)for(int p=0;p<256;p++)scale[t][p]=mul(t,p&15)+16*mul(t,p>>4);
 for(int d=0;d<=Q;d++)for(int p=0;p<256;p++)ev[d][p]=d==Q?p&15:(p>>4)^mul(d,p&15);
 for(int j=0;j<DIM;j++)for(int t=0;t<Q;t++)for(int c=0;c<ECOUNT;c++)V[j][t][c]=scale[t^1][D[j]]^scale[t][E[c]];
 for(int m=1;m<65536;m+=2){int n=__builtin_popcount((unsigned)m);if(n!=1&&n!=2&&n!=4)continue;for(int l=0;l<Q;l++){if(m&(1<<l))expansion[m][l]=m;else if(n<4){int z=m;for(int i=0;i<Q;i++)if(m&(1<<i))z|=1<<(i^l);expansion[m][l]=z;}}}
 for(int t=1;t<Q;t++)for(int d=0;d<=Q;d++)masks[0][t][d]=1;
 auto start=chrono::steady_clock::now();rec(0);
 cout<<"range "<<first_min<<" "<<first_max<<"\nnodes";for(auto n:nodes)cout<<" "<<n;cout<<"\nrejected";for(auto n:rejected)cout<<" "<<n;cout<<"\nsolutions "<<sol<<"\nseconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
