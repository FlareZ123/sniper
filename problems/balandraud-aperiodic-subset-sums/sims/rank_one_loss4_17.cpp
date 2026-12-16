// Exact scalar certificate for a four-copy extraction from an H-coset
// in a symmetric collision-free lexicographic minimum counterexample.
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <algorithm>
#include <vector>
using I=int64_t;
I F(I a){return 1+(a+1)*(a+1)/4;}
I Q(I c,I b){I t=c/b,r=c%b;return (b-r)*F(t)+r*F(t+1)-b+1;}
int main(){
 I rows=0,tail=0;
 for(I M=100;M<10000;M+=2){
  std::vector<I> ds;for(I N=15;N<M;N++)if(M%N==0)ds.push_back(N);
  for(I m=28;m*m<=4*M-5;m+=2){if(2*F(m)<=M)continue;
   for(I N:ds){I q=M/N;
    for(I a=0;a<=std::min(m-2,N-1);a+=2){
     if(F(a)>=N||q*F(a)>=F(m))continue;
     // For even lift, every binary orbit has at most one term.
     I z=Q(std::max(I(0),m-a-4),N%2?N:N/2);++rows;
     assert(z>=q||N*z+(q-z)*F(a)>=F(m));
    }
   }
  }
 }
 for(I N=15;N<45;++N)for(I a=0;a<N;a+=2){
  if(F(a)>=N)continue;
  I slope=2*(N-a-5),D=slope*140+a*a+8*a-2*N*a-4*N+12;
  assert(slope>=0&&D>=0);++tail;
 }
 assert(rows==15237180);
 std::printf("small rows %lld; tail rows %lld; all passed\n",(long long)rows,(long long)tail);
}
