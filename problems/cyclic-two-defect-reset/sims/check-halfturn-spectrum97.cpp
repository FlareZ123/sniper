// Exact independent diagnostics for the general staggered half-turn theorem.
// Compile g++ -std=c++17 -O3; modes 1 (census), 2 (random/witness).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <queue>
#include <random>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Edge=pair<int,int>;
int threshold(int n,const vector<Edge>& E){
    Mask full=(Mask(1)<<n)-1;
    int best=n*n+1;
    for(int s=0;s<n;s++){
        Mask S=Mask(1)<<s; int idle=0;
        for(int R=0;R<best;R++){
            Mask before=S,old;
            do{old=S;for(auto[p,q]:E)if((S>>q)&1) S|=Mask(1)<<p;}while(S!=old);
            if(S==full){best=R;break;}
            if(S==before){if(++idle>=n)break;}else idle=0;
            S=(S>>1)|((S&1)<<(n-1));
        }
    }
    return best>n*n?-1:best+n-1;
}
int main(){for(int k=4;k<=5;k++)for(int e=1;e<k;e++)if(gcd(k,e)==1){int n=2*k;Mask N=Mask(1)<<n;vector<int>M(k+e+1,-1);vector<Mask>Amax(k+e+1),Hmax(k+e+1);for(Mask A=1;A<N;A+=2)for(Mask H=1;H<N;H++){int m=__builtin_popcountll(A)+__builtin_popcountll(H);if(m<2||m>k+e)continue;vector<Edge>E;for(int p=0;p<n;p++){if(A>>p&1)E.push_back({p,(p+e)%n});if(H>>p&1)E.push_back({p,(p+k)%n});}int rt=threshold(n,E);if(rt>M[m]){M[m]=rt;Amax[m]=A;Hmax[m]=H;}}int D=(k-1)*(n-e)+k;for(int m=2;m<=k+e;m++){assert(M[m]==D+min(e-1,k+e-m));cout<<"k="<<k<<" e="<<e<<" m="<<m<<" max="<<M[m]<<" predicted="<<D+min(e-1,k+e-m)<<" A="<<Amax[m]<<" H="<<Hmax[m]<<endl;}}}
