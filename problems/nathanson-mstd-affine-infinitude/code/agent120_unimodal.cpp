#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=__uint128_t;
int N;
uint64_t hist[64][64]{};
uint64_t total=0;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
void dfs(uint64_t a,uint64_t rev,U s,uint64_t d,int k,int m,int g){
 if(k>=8&&g==1&&pc(s)>2*__builtin_popcountll(d)+1)hist[m][k]++;
 if(k+(N-m)<8)return;
 for(int x=m+1;x<=N;x++){
  uint64_t bit=1ull<<x;
  dfs(a|bit,rev|(1ull<<(63-x)),s|(U(a)<<x)|(U(1)<<(2*x)),d|(rev>>(63-x)),k+1,x,gcd(g,x));
 }
}
int main(int argc,char**argv){N=atoi(argv[1]);if(N>62)return 1;dfs(1,1ull<<63,1,0,1,0,0);
 uint64_t h[64]{};for(int n=0;n<=N;n++){for(int k=0;k<=N+1;k++){if(hist[n][k]%2){cerr<<"ODD "<<n<<" "<<k<<"\n";return 2;}h[k]+=hist[n][k]/2;}
 bool down=false,bad=false;for(int k=1;k<=n+1;k++){if(h[k]<h[k-1])down=true;if(down&&h[k]>h[k-1])bad=true;}cout<<n<< (bad?" NONUNIMODAL":" unimodal");for(int k=8;k<=n+1;k++)cout<<' '<<h[k];cout<<'\n';}
}
