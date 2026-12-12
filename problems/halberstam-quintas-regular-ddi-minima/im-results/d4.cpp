#include <array>
#include <cstdint>
#include <cstdio>
#include <chrono>
#include <cstdlib>
using U=uint32_t;
constexpr int N=18;
constexpr U ALL=(1u<<N)-1;
U adj[N]; int rem[N];
uint64_t nodes=0, leaves=0,diam4=0,ddi=0;
U expand(U x){U r=0;while(x){int i=__builtin_ctz(x);x&=x-1;r|=adj[i];}return r;}
void add(int a,int b){adj[a]|=1u<<b;adj[b]|=1u<<a;rem[a]--;rem[b]--;}
void del(int a,int b){adj[a]^=1u<<b;adj[b]^=1u<<a;rem[a]++;rem[b]++;}
void test(){leaves++; bool seen[7][13]={};bool dd=true;for(int i=0;i<N;i++){U x=1u<<i,y=x|adj[i];U z=y|expand(adj[i]);int a=__builtin_popcount(z)-4;U w=z|expand(z&~y);int b=__builtin_popcount(w)-4-a;if((w|expand(w&~z))!=ALL)return;if(seen[a][b])dd=false;seen[a][b]=true;}diam4++;if(dd){ddi++;printf("DDI witness\n");for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(adj[i]>>j&1)printf("%d %d\n",i,j);fflush(stdout);}}
void rec(int i,int lower,int used){nodes++;while(i<N && rem[i]==0){i++;lower=i+1;}if(i==N){test();return;}
 if(i>=used)return; // disconnected remainder; every earlier processed vertex saturated
 U s=(1u<<i)|adj[i]; s|=expand(adj[i]); s|=expand(s); // within distance <=3
 for(int j=lower;j<N && j<=used;j++){if(!rem[j] || (s>>j&1))continue;int u=used+(j==used);add(i,j);rec(i,j+1,u);del(i,j);}
}
int main(){for(int&i:rem)i=3;add(0,1);add(1,2);add(2,0);add(1,3);add(3,4);add(4,0);add(5,6);add(6,7);add(7,5);add(8,9);add(9,10);add(10,11);add(11,8);rec(0,1,12);printf("nodes=%llu leaves=%llu diameter<=4=%llu DDI=%llu\n",(unsigned long long)nodes,(unsigned long long)leaves,(unsigned long long)diam4,(unsigned long long)ddi);}
