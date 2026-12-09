// Exact all-length certificate via finite residual search and the frozen tail lemma.
// g++ -O3 -std=c++17 factor_two_positive_agent23.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
using namespace std;
using Z=int64_t;
using U=uint64_t;
constexpr int K=16,P=4;
const int p[P]={1,2,3,4},q[P]={2,3,4,5};
Z W[P][K+1],L[P];
U visits[K+1],robust[K+1];
int prof[K+1],maxX=0;
Z powz(int x,int k){Z z=1;while(k--)z*=x;return z;}
void show(int a){for(int i=1;i<=a;i++)cerr<<prof[i]<<",";cerr<<"\n";}
bool dfs(int a,int M,int X,int T,int sd,array<Z,P> mass){
    visits[a]++;maxX=max(maxX,X);
    int k=a+1;
    // From here freezing X and splitting every future group works.
    if(k-X>=6 && 2*(k*(k-1)/2-(k-2)*X+sd)>=11*k){
        robust[a]++;return true;
    }
    if(a==K){cerr<<"UNCLOSED "<<a<<"\n";show(a);return false;}
    int d=a+1;T+=a-X;
    int cap=min(d-1,11*(d-1)/4-M);
    for(int i=0;i<P;i++)cap=min<Z>(cap,(L[i]-mass[i])/W[i][d]);
    // All bounds are nonnegative by prefix feasibility.
    if(cap<0){cerr<<"INVALID PREFIX\n";return false;}
    for(int n=cap;n>=0;n--){
        prof[d]=n;
        int MM=M+n,SS=min(M-X+n,T/2),XX=MM-SS;
        if(XX>d){cerr<<"FAIL "<<d<<"\n";show(d);return false;}
        auto next=mass;
        for(int i=0;i<P;i++)next[i]+=n*W[i][d];
        if(!dfs(d,MM,XX,T,sd+(XX-X)*d,next))return false;
    }
    return true;
}
int main(){
    for(int i=0;i<P;i++){
        // p_i/q_i bias. q_i-p_i=1, so the scaled cap is integral.
        L[i]=powz(q[i],K-1)*p[i]*p[i]/(q[i]-p[i]);
        for(int a=0;a<=K;a++)W[i][a]=powz(p[i],a)*powz(q[i],K-a);
    }
    bool ok=dfs(0,0,0,0,0,{});
    U total=0,closed=0;
    for(int a=0;a<=K;a++){
        total+=visits[a];closed+=robust[a];
        cout<<a<<" "<<visits[a]<<" "<<robust[a]<<"\n";
    }
    cout<<"ok="<<ok<<" nodes="<<total<<" robust="<<closed<<" maxX="<<maxX<<"\n";
    return !ok;
}
/* Expected per-depth visits / robust:
0 1 0
1 1 0
2 2 0
3 6 0
4 20 0
5 81 0
6 362 0
7 1743 0
8 8667 0
9 44398 0
10 238566 0
11 1372914 991140
12 2097693 29690
13 12617558 12246861
14 1774933 1705344
15 327573 327486
16 231 231
ok=1 nodes=18484749 robust=15300752 maxX=4
*/
