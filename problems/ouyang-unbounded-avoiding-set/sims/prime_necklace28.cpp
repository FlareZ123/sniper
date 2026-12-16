// Exact four-target nonexistence decision for odd prime cyclic order p.
// Compile: g++ -O3 -march=native -std=c++17 prime_necklace28.cpp -o census
// Run: ./census 29; ./census 31
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint64_t;
int p; U full; std::vector<std::array<int,4>> targets; std::vector<int> best; std::vector<U> arg; int a[64]; U count=0;
int mod(int x){x%=p;return x<0?x+p:x;}
int inv(int x){for(int y=1;y<p;++y)if(mod(x*y)==1)return y;std::abort();}
bool representative(std::array<int,4> F){
 U differences=0;for(int f:F)for(int g:F)if(f!=g){U b=1ULL<<mod(f-g);if(differences&b)return false;differences|=b;}
 for(int f:F)for(int g:F)if(f!=g){std::array<int,4> T;int q=inv(mod(g-f));for(int i=0;i<4;i++)T[i]=mod((F[i]-f)*q);std::sort(T.begin(),T.end());if(T<F)return false;}
 return true;
}
inline U rot(U x,int d){return d?((x<<d)|(x>>(p-d)))&full:x;}
inline int pc(U x){return __builtin_popcountll(x);}
// x = occupied A; V=-B. Hit masks for z are X(z+f), i.e. rot(X,p-f).
void eval(U x){++count;int nx=pc(x);if(nx==0||nx>(p+1)/2)return;
 for(size_t i=0;i<targets.size();++i){auto f=targets[i];U a0=x,a1=rot(x,p-f[1]),a2=rot(x,p-f[2]),a3=rot(x,p-f[3]);U z=full^(a0|a1|a2|a3);U P=(a0&~(a1|a2|a3))|rot(a1&~(a0|a2|a3),f[1])|rot(a2&~(a0|a1|a3),f[2])|rot(a3&~(a0|a1|a2),f[3]);int s=nx+pc(z)+pc(P);if(s>best[i]){best[i]=s;arg[i]=x;printf("improve p=%d S=%d,%d score=%d A=%llx\n",p,f[2],f[3],s,(unsigned long long)x);fflush(stdout);}}}
// Standard binary necklace recursion: length-j prefix is a prenecklace;
// extend by the next periodic symbol or a strictly larger symbol, resetting period.
void gen(int t,int j,U x){if(t>p){if(p%j==0)eval(x);return;}a[t]=a[t-j];gen(t+1,j,x|((U)a[t]<<(t-1)));if(a[t-j]==0){a[t]=1;gen(t+1,t,x|((U)1<<(t-1)));}}
int main(int argc,char**argv){assert(argc==2);p=atoi(argv[1]);assert(p>=5&&p<63);for(int d=2;d*d<=p;d++)assert(p%d);full=(1ULL<<p)-1;
 for(int x=2;x<p;x++)for(int y=x+1;y<p;y++){std::array<int,4> F={0,1,x,y};if(representative(F))targets.push_back(F);}
 best.assign(targets.size(),p);arg.assign(targets.size(),0);gen(1,1,0);assert(count==((1ULL<<p)-2)/p+2);
 printf("FINAL p=%d necklaces=%llu orbits=%zu\n",p,(unsigned long long)count,targets.size());for(size_t i=0;i<targets.size();++i)printf("%d %d %d %llx\n",targets[i][2],targets[i][3],best[i],(unsigned long long)arg[i]);}
