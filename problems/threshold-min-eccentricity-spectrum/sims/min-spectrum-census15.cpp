// Exact injectivity certificate through N. Equal polynomials must have equal
// evaluations; if there are no duplicate pairs, no cospectrality is possible.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using u64=uint64_t;
constexpr u64 p=1000000007, x1=314159265, x2=271828183;
struct State {u64 d,q;};
State add(State s,int w,u64 x){
    // d=det(xI-M), q=1^T adj(xI-M)1, new cross edge weight w.
    return {(x*s.d+p-w*w*s.q%p)%p,(s.d+(x+2*w)*s.q)%p};
}
u64 fin(State s,int t,u64 x,u64 mult){
    return (((x+p+1-t)%p*s.d+p-t*s.q%p)%p)*mult%p;
}
vector<u64> v;
u64 a[40],b[40];int N;
void dfs(int s,State S1,State S2){
    // s vertices of a prefix of connected H, first bit arbitrary, last
    // dominating bit not yet appended. Complement H and add t universals.
    int t=N-s-1;
    assert(t>=1);
    State T1=add(S1,2,x1),T2=add(S2,2,x2);
    v.push_back((fin(T1,t,x1,a[t-1])<<32)|fin(T2,t,x2,b[t-1]));
    if(s>=N-2)return;
    for(int e=0;e<=1;e++)dfs(s+1,add(S1,2*e,x1),add(S2,2*e,x2));
}
int main(int argc,char**argv){
    int maxN=argc>1?atoi(argv[1]):29,minN=argc>2?atoi(argv[2]):2;
    assert(2<=minN&&minN<=maxN&&maxN<=29);
    a[0]=b[0]=1;
    for(int i=1;i<40;i++){a[i]=a[i-1]*(x1+1)%p;b[i]=b[i-1]*(x2+1)%p;}
    for(N=minN;N<=maxN;N++){
        v.clear();v.reserve(1ULL<<(N-2));
        // Complete K_N included, ordinary adjacency because ecc=1.
        v.push_back((((x1+p+1-N)%p*a[N-1]%p)<<32)|((x2+p+1-N)%p*b[N-1]%p));
        if(N>=3)dfs(1,{x1,1},{x2,1});
        assert(v.size()==(1ULL<<(N-2)));
        sort(v.begin(),v.end());
        size_t hits=0;
        for(size_t i=1;i<v.size();i++)hits+=v[i]==v[i-1];
        cout<<N<<" "<<v.size()<<" duplicate evaluation pairs="<<hits<<endl;
        if(hits)return 1;
    }
}
