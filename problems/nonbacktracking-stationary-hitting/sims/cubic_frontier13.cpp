// Exact symmetry-reduced census of cubic simple graphs, including disconnected.
// Duplicates up to isomorphism are retained. For n <= 24.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Group {Mask mask; int count;};
int n,p,lambda,invp[256];
Mask pre[32];
uint64_t hist[32]={};
int bits(Mask x){return __builtin_popcount(x);}
int rankmod(){
 int a[32][32]={};
 for(int i=0;i<n;++i){a[i][i]=lambda;Mask z=pre[i];while(z){int j=__builtin_ctz(z);z&=z-1;a[i][j]=a[j][i]=p-1;}}
 int r=0;
 for(int j=0;j<n;++j){int k=r;while(k<n&&!a[k][j])++k;if(k==n)continue;for(int l=j;l<n;++l)swap(a[k][l],a[r][l]);int v=invp[a[r][j]];
 for(int i=r+1;i<n;++i)if(a[i][j]){int c=a[i][j]*v%p;for(int l=j+1;l<n;++l)a[i][l]=(a[i][l]+p*p-c*a[r][l])%p;a[i][j]=0;}
 ++r;
 }return r;
}
void rec(int k,vector<Group> const&groups);
void distribute(int k,vector<Group> const&g,int j,int rem,vector<Group>&h){
 if(rem==0){int old=h.size();for(int i=j;i<(int)g.size();++i)h.push_back(g[i]);int unfilled=n-k-1;bool ok=true;for(auto a:h)if(3-bits(a.mask)>=unfilled){ok=false;break;}if(ok)rec(k+1,h);h.resize(old);return;}
 if(j==(int)g.size())return;
 int available=0;for(int i=j;i<(int)g.size();++i)if(bits(g[i].mask)<3)available+=g[i].count;if(available<rem)return;
 auto a=g[j];int mx=bits(a.mask)<3?min(rem,a.count):0;
 for(int c=0;c<=mx;++c){int old=h.size();if(a.count>c)h.push_back({a.mask,a.count-c});if(c)h.push_back({a.mask|(1u<<k),c});distribute(k,g,j+1,rem-c,h);h.resize(old);}
}
void rec(int k,vector<Group> const&groups){
 if(k==n){int null=n-rankmod();++hist[null];if(null>=4 && hist[null]==1){printf("example null %d:",null);for(int i=0;i<n;++i)printf(" %u",pre[i]);printf("\n");fflush(stdout);}return;}
 int i=0;for(int j=1;j<(int)groups.size();++j){auto a=groups[i].mask,b=groups[j].mask;if(bits(a)<bits(b)||(bits(a)==bits(b)&&a<b))i=j;}
 Mask z=groups[i].mask;pre[k]=z;auto g=groups;if(--g[i].count==0)g.erase(g.begin()+i);
 vector<Group> h;h.reserve(g.size()*2);distribute(k,g,0,3-bits(z),h);
}
int main(int argc,char**argv){if(argc!=4)return 1;n=atoi(argv[1]);p=atoi(argv[2]);lambda=atoi(argv[3]);if(n<4||n>24||p<3||p>=256||lambda<0||lambda>=p)return 1;for(int i=1;i<p;++i){for(int j=1;j<p;++j)if(i*j%p==1){invp[i]=j;break;}if(!invp[i])return 1;}rec(0,{{0,n}});uint64_t total=0;for(int j=0;j<=n;++j)if(hist[j]){printf("nullity %d: %llu\n",j,(unsigned long long)hist[j]);total+=hist[j];}printf("total %llu\n",(unsigned long long)total);}
