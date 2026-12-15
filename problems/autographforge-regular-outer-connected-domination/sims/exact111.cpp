// Direct exhaustive finite counterexample check, independent of the layer proof.
#include <iostream>
#include <array>
#include <cassert>
#include <cstdint>
using namespace std;
using U=__uint128_t;
constexpr int v=35,n=111;
constexpr U one=1,full=(one<<n)-1;
array<U,n>A{},C{};
void edge(int x,int y){A[x]|=one<<y;A[y]|=one<<x;}
int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t z=(uint64_t)x;return z?__builtin_ctzll(z):64+__builtin_ctzll((uint64_t)(x>>64));}
bool connected(U alive){
    if(!alive)return false;
    U got=0,front=alive&-alive;
    while(front){int i=first(front);front^=one<<i;got|=one<<i;front|=A[i]&alive&~got;}
    return got==alive;
}
int main(){
    bool diff[35]={};
    for(int d:{1,2,5,7,8,9,11,12})diff[d]=diff[35-d]=true;
    for(int a=0;a<70;a++)for(int b=a+1;b<70;b++)
        if(!diff[(b%v+v-a%v)%v])edge(a,b);
    for(int a=0;a<v;a++){edge(a,70);edge(a+v,72);}
    edge(70,71);edge(70,72);edge(71,72);
    for(int a=73;a<n;a++){
        for(int b=a+1;b<n;b++)edge(a,b);
        edge(a,a==73?70:a==74?72:71);
    }
    for(int i=0;i<n;i++){assert(pop(A[i])==38);C[i]=A[i]|(one<<i);}
    long long dom=0,sets=0;
    for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)
    for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){
        sets++;
        if((C[a]|C[b]|C[c]|C[d])==full){
            dom++;
            U S=(one<<a)|(one<<b)|(one<<c)|(one<<d);
            assert(!connected(full^S));
        }
    }
    // Smaller OCD need not extend, so check sizes one through three separately.
    for(int a=0;a<n;a++){
        assert(C[a]!=full);
        for(int b=a+1;b<n;b++){
            assert((C[a]|C[b])!=full);
            for(int c=b+1;c<n;c++)
                if((C[a]|C[b]|C[c])==full)
                    assert(!connected(full^((one<<a)|(one<<b)|(one<<c))));
        }
    }
    assert(sets==5989005 && dom==3471);
    cout<<"four-sets "<<sets<<" dominating "<<dom<<" none outer-connected\n";
}
