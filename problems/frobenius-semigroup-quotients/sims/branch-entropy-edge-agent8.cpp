// g++ -std=c++17 -O3 branch-entropy-edge-agent8.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using ll=long long;
vector<int> primes(int p){vector<int> ps;for(int d=2;1LL*d*d<=p;++d)if(p%d==0){ps.push_back(d);while(p%d==0)p/=d;}if(p>1)ps.push_back(p);return ps;}
void run(int p){
    const auto ps=primes(p);double h=1;for(int q:ps)if(q!=2)h*=double(q+1)/(2*q);
    vector<ll> branches;branches.reserve(p);ll max_product=0,max_rectangle=0;map<int,int> dyadic;
    for(int r=0;r<p;++r){
        int j=int((1LL*r*r-r-1+p)%p),i=0;
        while(j>i){++i;j-=r;if(j<0)j+=p;}
        assert(i<p&&j>=0&&j<=i&&(1LL*r*r-(i+1LL)*r-j-1)%p==0);
        ll rectangle=1LL*(j+1)*(i-j+1);assert(rectangle<=p);max_rectangle=max(max_rectangle,rectangle);
        ll edge_product=1LL*i*min(j,i-j);assert(edge_product<=2LL*p);max_product=max(max_product,edge_product);
        branches.push_back(1LL*i*p+j);
    }
    sort(branches.begin(),branches.end());branches.erase(unique(branches.begin(),branches.end()),branches.end());
    const int base=int(sqrt(p))+1;
    for(ll b:branches){int i=int(b/p),k=0;for(ll T=base;i>=T;T*=2)++k;dyadic[k]++;}
    cout<<p<<" omega="<<ps.size()<<" B="<<branches.size()<<" B*2^omega/p="<<ldexp(double(branches.size())/p,ps.size())<<" max-rectangle/p="<<double(max_rectangle)/p<<" max-edge/p="<<double(max_product)/p<<" max-band/(p*h)=";
    int mx=0;for(auto [k,v]:dyadic)mx=max(mx,v);cout<<mx/(p*h)<<"\n";
}
int main(){for(int p:{3,16,729,4096,10007,30030,65536,100003,510510})run(p);}
