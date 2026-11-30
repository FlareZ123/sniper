#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
int pop(U x){return __builtin_popcount(x);}
U low(U x){return x&(-x);}
int bit(U x){return __builtin_ctz(x);}
int main(){
 for(int m=1;m<=5;m++) for(int n=m;n<=8;n++){
  int N=m*n,d=m+n-2;if(N>24)continue;
  U lim=U(1)<<N,all=lim-1;
  std::vector<U> adj(N);
  for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j&&(i/n==j/n||i%n==j%n))adj[i]|=U(1)<<j;
  std::vector<uint16_t> cut(lim),compwidth(lim),bad(lim,65535),minbad(lim,65535);
  for(U S=1;S<lim;S++){U b=low(S),T=S^b;cut[S]=cut[T]+d-2*pop(adj[bit(b)]&T);if(pop(S)<=N/2)minbad[S]=cut[S];}
  for(int i=0;i<N;i++)for(U S=0;S<lim;S++)if(!(S&(U(1)<<i)))minbad[S]=std::min(minbad[S],minbad[S|(U(1)<<i)]);
  bad[0]=0; int star=N;U best=all;int g=m>1?(m-1)*n:N-1;
  for(U S=1;S<lim;S++){
   U C=low(S),front=C;
   while(front){U v=low(front);front^=v;U next=adj[bit(v)]&S&~C;C|=next;front|=next;}
   U R=S^C;
   compwidth[S]=std::max({compwidth[R],cut[C],uint16_t(pop(C))});
   bad[S]=std::max(bad[R],minbad[C]);
   int w=std::max<int>(N-pop(S),compwidth[S]);if(w<star){star=w;best=all^S;}
  }
  int sn=N==1?1:0;
  if(m>=2){
   for(int r=d;r<=g;r++){
    int avoid=0;
    for(U S=1;S<lim;S++)if(bad[S]<r)avoid=std::max(avoid,pop(S));
    if(r+avoid<=N)sn=r;
   }
  }else if(N>1)sn=N-1;
  assert(star==sn);
  std::cout<<m<<"x"<<n<<" star="<<star<<" sn="<<sn<<" center_mask="<<best<<" subsets="<<lim<<std::endl;
 }
}
