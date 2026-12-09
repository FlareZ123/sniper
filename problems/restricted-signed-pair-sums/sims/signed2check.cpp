// Exact inversion-orbit census for signed restricted pair sums in Z/n.
// g++ -O3 -std=c++17 signed2check.cpp -o check && ./check 40
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=__uint128_t;
int n; U mask; vector<int> best,ds; uint64_t calls;
U rot(U s,int x){return ((s<<x)|(s>>(n-x)))&mask;}
int pc(U s){return __builtin_popcountll((uint64_t)s)+__builtin_popcountll((uint64_t)(s>>64));}
int formula(int m){
    if(m==1)return 0;
    if(m==2)return n%2?2:1;
    int z=n;
    for(int d:ds)z=min(z,d*(2*((m+d-1)/d)-1));
    for(int d:{2*m-2,2*m-1})if(n%d==0)z=min(z,d-1);
    return z;
}
// b is the symmetrization of the chosen elements, s their valid signed pair sums.
// Inversion of any one chosen element does not change the signed pair set;
// each nonself orbit therefore has precisely three cases (empty,single,full).
void go(int i,U b,U s,int k){
    ++calls;
    if(k>=1)best[k]=min(best[k],pc(s));
    if(s==mask||i>n/2)return; // adding elements cannot shrink s
    go(i+1,b,s,k);
    U bi=(U(1)<<i)|(U(1)<<((n-i)%n));
    U t=s|rot(b,i)|rot(b,(n-i)%n);
    go(i+1,b|bi,t,k+1);
    if(i!=0 && i*2!=n)go(i+1,b|bi,t|rot(bi,i)|rot(bi,n-i),k+2);
}
// Independent literal all-subsets test, without orbit symmetry or rotations.
void literal(){
    vector<int> v(n+1,n);
    for(uint64_t a=1;a<(UINT64_C(1)<<n);++a){
        U s=0;
        for(int i=0;i<n;++i)if(a>>i&1)
            for(int j=i+1;j<n;++j)if(a>>j&1)
                for(int p:{-1,1})for(int q:{-1,1})
                    s|=U(1)<<((p*i+q*j+2*n)%n);
        int k=__builtin_popcountll(a);v[k]=min(v[k],pc(s));
    }
    for(int m=1;m<=n;++m)assert(v[m]==best[m]);
}
int main(int argc,char**argv){
    int cap=argc>1?atoi(argv[1]):40;assert(cap>=1&&cap<=60);
    uint64_t total=0;int cases=0;
    for(n=1;n<=cap;++n){
        mask=(U(1)<<n)-1;ds.clear();
        for(int d=1;d<=n;++d)if(n%d==0)ds.push_back(d);
        calls=0;best.assign(n+1,n);go(0,0,0,0);
        for(int m=1;m<=n;++m){assert(best[m]==formula(m));++cases;}
        if(n<=16)literal();
        total+=calls;cout<<"n="<<n<<" calls="<<calls<<" PASS\n";
    }
    cout<<"PASS "<<cases<<" minima; "<<total<<" recursive states\n";
}
