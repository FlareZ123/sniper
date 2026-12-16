#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
// Necessary singleton-implication condition in complement coordinates.
// By symmetry, fix one missing singleton {0} and an implication 0 -> 1.
// Family bit t corresponds to subset t. A=0..2^n-1 is a box corner,
// y_i=2/(n-2) if i in A, otherwise 0. All D values scaled by (n-2)^(n-1).
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):5; assert(n==4||n==5);
 int N=1<<n,b=n-2;
 uint32_t forb[5][5]{};
 for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(i!=j)for(int t=0;t<N;++t)
   if((t&(1<<i))&&!(t&(1<<j)))forb[i][j]|=uint32_t(1)<<t;
 vector<int> optional;
 for(int t=1;t<N;++t)if(!(forb[0][1]&(uint32_t(1)<<t)))optional.push_back(t);
 int scale=1;for(int z=0;z<n-1;z++)scale*=b;
 struct Change{int idx,delta;}; vector<vector<Change>> upd(optional.size());
 array<int,5*32> vals{};
 for(int i=0;i<n;++i)for(int A=0;A<N;++A)vals[i*N+A]=-scale;
 for(size_t p=0;p<optional.size();++p){int t=optional[p];for(int i=0;i<n;i++){
   int s=t&~(1<<i),c=__builtin_popcount((unsigned)s),w=1;for(int z=0;z<n-1;z++)w*=z<c?2:b;
   if(!(t&(1<<i)))w=-w;
   for(int A=0;A<N;++A)if((s&~A)==0)upd[p].push_back({i*N+A,w});
 }}
 uint32_t family=1;uint64_t total=uint64_t(1)<<optional.size(),valid=0,direct=0,subset=0,fail=0;
 for(uint64_t u=0;u<total;++u){if(u){int p=__builtin_ctzll(u),t=optional[p];family^=uint32_t(1)<<t;int sign=(family&(uint32_t(1)<<t))?1:-1;for(auto c:upd[p])vals[c.idx]+=sign*c.delta;}
   bool ok=true;for(int i=0;i<n&&ok;++i)if(!(family&(uint32_t(1)<<(1<<i)))){bool witness=false;for(int j=0;j<n;++j)if(i!=j&&!(family&forb[i][j]))witness=true;if(!witness)ok=false;}if(!ok)continue;
   ++valid;bool cert=false;
   for(int i=0;i<n&&!cert;++i){bool good=true;for(int A=0;A<N;++A)if(vals[i*N+A]>0){good=false;break;}if(good)cert=true;}
   if(cert){++direct;continue;}
   for(int W=1;W<N&&!cert;++W){bool good=true;for(int A=0;A<N;++A){int sum=0;for(int i=0;i<n;++i)if((W&A)&(1<<i))sum+=vals[i*N+A];if(sum>0){good=false;break;}}if(good)cert=true;}
   if(cert){++subset;continue;}++fail;if(fail<=30)cout<<"unresolved family bitmask "<<family<<'\n';
 }
 cout<<"n="<<n<<" forced 0->1 candidates="<<total<<" necessary-condition="<<valid<<" direct="<<direct<<" subset="<<subset<<" unresolved="<<fail<<'\n';
 return fail?1:0;
}
