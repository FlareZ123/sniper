#include <cmath>
#include <cstdint>
#include <iostream>
using namespace std;

static bool is_prime(int n) {
    if (n < 2) return false;
    for (int d=2; 1LL*d*d<=n; d+=(d==2?1:2))
        if (n%d==0) return false;
    return true;
}

int main() {
    const int p=100003;
    if (!is_prime(p)) return 2;
    cout << "p " << p;
    for (double x : {0.5,0.75,1.0,1.25,1.5,2.0,3.0,4.0}) {
        const int t=(int)(x*sqrt((double)p));
        int empty=0;
        for (int r=0;r<p;++r) {
            long long c=(1LL*r*r-r-1)%p;
            if (c<0) c+=p;
            bool hit=false;
            for (int i=0;i<=t;++i) {
                long long j=(c-1LL*i*r)%p;
                if (j<0) j+=p;
                if (j<=i) { hit=true; break; }
            }
            if (!hit) ++empty;
        }
        cout << " " << x << ":" << (double)empty/p;
    }
    cout << "\n";
}
