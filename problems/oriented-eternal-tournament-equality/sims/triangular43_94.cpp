#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using U=uint64_t;
constexpr int g=7,n=43;
constexpr U V=(1ULL<<n)-1;
U choose[n+1][g+1],in[n],out[n];
U rot(U x,int i){return i?((x>>i)|(x<<(n-i)))&V:x;}
U canon(U x){U z=x;for(U y=x;y;y&=y-1)z=std::min(z,rot(x,__builtin_ctzll(y)));return z;}
U rank(U x){U r=0;int j=1;for(;x;x&=x-1)r+=choose[__builtin_ctzll(x)][j++];return r;}
U next(U x){U c=x&-x;U r=x+c;return (((r^x)>>2)/c)|r;}
void setOrbit(std::vector<uint8_t>&a,U x,uint8_t val){for(int i=0;i<n;++i)a[rank(rot(x,i))]=val;}
bool dom(U x){for(U a=V^x;a;a&=a-1)if(!(x&in[__builtin_ctzll(a)]))return false;return true;}
bool win(U x,std::vector<uint8_t> const& a){for(U z=V^x;z;z&=z-1){int v=__builtin_ctzll(z);U y=x&in[v];bool ok=false;for(;y;y&=y-1){U t=(x^(y&-y))|(1ULL<<v);if(a[rank(t)]){ok=true;break;}}if(!ok)return false;}return true;}
int main(){for(int i=0;i<=n;++i){choose[i][0]=1;for(int j=1;j<=g&&j<=i;++j)choose[i][j]=(i?choose[i-1][j]+choose[i-1][j-1]:0);}
for(int i=0;i<n;++i)for(int a=0;a<g-1;++a)for(int b=1;b<g-a;++b){int j=(i+a*g+b)%n;out[i]|=1ULL<<j;in[j]|=1ULL<<i;}
std::vector<uint8_t> alive(choose[n][g]);std::vector<U> reps;size_t total=0;
for(U x=(1ULL<<(g-1))-1;x<(1ULL<<(n-1));x=next(x)){U s=x*2+1;if(s!=canon(s))continue;++total;if(dom(s)){reps.push_back(s);setOrbit(alive,s,1);}}
assert(total*n==choose[n][g]);printf("orbits=%zu all=%llu initial=%zu\n",total,(unsigned long long)choose[n][g],reps.size());fflush(stdout);
for(int it=1;;++it){std::vector<U> keep,lose;for(U s:reps)(win(s,alive)?keep:lose).push_back(s);printf("round=%d keep=%zu lose=%zu\n",it,keep.size(),lose.size());fflush(stdout);if(lose.empty())break;for(U s:lose)setOrbit(alive,s,0);reps.swap(keep);if(reps.empty())break;}
printf("final=%zu states=%zu\n",reps.size(),n*reps.size());if(!reps.empty())printf("witness=%llx\n",(unsigned long long)reps[0]);}
