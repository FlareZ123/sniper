// Exhaustive normalized Sidon missing-set search in small prime cyclic groups.
// Independent of the new cubic bound: only the classical Sidon obstruction.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int main(){
 for(int p: {2,3,5,7,11,13,17,19}){
  U full=(1u<<p)-1; int best=1; U aw=1,sw=1,bw=full; long long checked=0; int sidon=0;
  for(U S=3;S<=full;S+=4){ // normalized S contains 0 and 1
   int k=pc(S); if(k*(k-1)>p-1)continue;
   U diffs=0;bool ok=true;
   for(int s=0;s<p;s++)if((S>>s)&1)for(int t=0;t<p;t++)if(t!=s&&((S>>t)&1)){
    U bit=1u<<((s-t+p)%p);if(diffs&bit)ok=false;diffs|=bit;
   }
   if(!ok)continue;sidon++;
   std::vector<U> translates;for(int b=0;b<p;b++)translates.push_back(((S>>b)|(S<<(p-b)))&full);
   for(U A=1;A<=full;A+=2){
    int a=pc(A);if(a<k)continue;checked++;
    int zero=0;U priv=0, B=0;
    for(int b=0;b<p;b++){
     U hit=A&translates[b];if(!hit){zero++;B|=1u<<b;}
     else if((hit&(hit-1))==0 && !(priv&hit)){priv|=hit;B|=1u<<b;}
    }
    if(a+zero+pc(priv)>p){
     assert(pc(B)==zero+pc(priv));
     if(k*k*(k-1)+6*k-4>4*p){std::printf("COUNTEREXAMPLE p=%d k=%d\n",p,k);return 1;}
     if(k>best){best=k;aw=A;sw=S;bw=B;}
    }
   }
  }
  std::printf("p=%d best=%d normalized_sidon=%d A_cases=%lld witness A=%u B=%u S=%u\n",p,best,sidon,checked,aw,bw,sw);std::fflush(stdout);
 }
}
