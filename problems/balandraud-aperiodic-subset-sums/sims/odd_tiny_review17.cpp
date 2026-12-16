// Independent tiny-order check, no automorphism normalization.
// Each antipodal pair is assigned multiplicity 0,1,2. Generic translation
// table for all direct product groups; precomputed translations of 8-bit chunks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using U=uint64_t;
int F(int m){return 1+(m+1)*(m+1)/4;}
struct G{
 int a,b,M;std::vector<int> reps,periods;
 U tab[52][7][256]={};
 G(int aa,int bb):a(aa),b(bb),M(a*b){
  for(int x=1;x<M;++x){int neg=((a-x%a)%a)+a*((b-x/a)%b);if(x<neg)reps.push_back(x);int o=std::lcm(a/std::gcd(a,x%a),b/std::gcd(b,x/a));bool prime=o>1;for(int p=2;p*p<=o;++p)if(o%p==0)prime=false;if(prime)periods.push_back(x);}
  for(int x=0;x<M;++x)for(int j=0;j<(M+7)/8;++j)for(int v=1;v<256;++v){int bit=__builtin_ctz(v),y=j*8+bit;tab[x][j][v]=tab[x][j][v^(1<<bit)];if(y<M)tab[x][j][v]|=U(1)<<add(x,y);}
 }
 int add(int x,int y){return (x%a+y%a)%a+a*((x/a+y/a)%b);}
 U shift(U v,int x){U z=0;int j=0;while(v){z|=tab[x][j++][v&255];v>>=8;}return z;}
 bool aper(U v){for(int x:periods)if(shift(v,x)==v)return false;return true;}
};
struct E{
 G &g;int m;U nodes=0,kn=0,per=0,nonmin=0,bad=0;
 E(G&gg,int mm):g(gg),m(mm){}
 void walk(int i,int n,U v){++nodes;int z=__builtin_popcountll(v),r=m-n;
  if(n&&r&&z+F(r)-1>=F(m)){++kn;return;}
  if(!g.aper(v)){++per;return;}
  if(!r){if(z<F(m)){++bad;std::printf("BAD %d,%d m%d support%d\n",g.a,g.b,m,z);}return;}
  if(z<F(n)){++nonmin;return;}
  for(int j=i;j<int(g.reps.size())&&2*(int(g.reps.size())-j)>=r;++j){int x=g.reps[j];U w=v|g.shift(v,x);walk(j+1,n+1,w);if(r>=2)walk(j+1,n+2,w|g.shift(w,x));}
 }
 void run(){walk(0,0,1);std::printf("type%d x %d m%d nodes%llu kn%llu per%llu nonmin%llu bad%llu\n",g.a,g.b,m,(unsigned long long)nodes,(unsigned long long)kn,(unsigned long long)per,(unsigned long long)nonmin,(unsigned long long)bad);std::fflush(stdout);assert(bad==0);}
};
int main(int argc,char**argv){for(int M:{15,21,33,39,45,51}){if(argc>1&&M!=std::atoi(argv[1]))continue;for(int a:{1,3})if(a==1||M==45){G g(a,M/a);for(int m=1;m*m<=4*M-5;++m)if(2*F(m)>M+1)E(g,m).run();}}}
