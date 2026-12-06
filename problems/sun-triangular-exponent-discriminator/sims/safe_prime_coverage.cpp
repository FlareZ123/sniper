// Uniform finite verification of Sun (ii) via the analytic composite cutoff.
// This verifies the required prime intervals, not a prime-distribution conjecture.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int main(int argc,char**argv){
    const int P=argc>1?atoi(argv[1]):400100000;
    if(P<1000||P>2000000000){cerr<<"bound must be 1000..2000000000\n";return 2;}
    vector<bool> composite(size_t(P)/2+1,false); composite[0]=true;
    for(int p=3;int64_t(p)*p<=P;p+=2)if(!composite[p/2])
        for(int64_t j=int64_t(p)*p;j<=P;j+=2LL*p)composite[size_t(j)/2]=true;
    auto prime=[&](int p){return p==2||(p>2&&(p&1)&&p<=P&&!composite[p/2]);};
    int64_t covered=63,count=0,previous=0,maxGap=0,largestGapAt=0;
    for(int p=7;p<=P;p+=4)if(prime(p)&&prime((p-1)/2)){
        count++;
        if(previous && p-previous>maxGap){maxGap=p-previous;largestGapAt=previous;}
        previous=p;
        const int64_t lo=(int64_t(p)+10)/6,hi=(int64_t(p)+1)/4;
        if(hi<=covered)continue;
        if(lo>covered+1){cerr<<"uncovered n="<<covered+1<<" before safe prime "<<p<<'\n';return 1;}
        covered=hi;
    }
    cout<<"Sieve bound "<<P<<", safe primes "<<count<<", coverage n=64.."<<covered
        <<", largest gap "<<maxGap<<" after "<<largestGapAt<<'\n';
    int pairs=0;vector<int> seen(1001,0);int tag=0;
    for(int n=4;n<64;n++)for(int k=2;k<=n-2;k++){
        if(k%8==3||k%8==5)continue;
        for(int a:{k,-k}){
            int m=n;
            for(;m<=1000;m++){
                int aa=(a%m+m)%m,t=1%m,b=t;tag++;
                int i=0;for(;i<n;i++){
                    if(seen[t]==tag)break;
                    seen[t]=tag;b=int(int64_t(b)*aa%m);t=int(int64_t(t)*b%m);
                }
                if(i==n)break;
            }
            if(m>1000||!prime(m)){cerr<<"small exception "<<a<<' '<<n<<' '<<m<<'\n';return 1;}
            pairs++;
        }
    }
    cout<<"Exact small base/index pairs "<<pairs<<" (all prime)\n";
}
