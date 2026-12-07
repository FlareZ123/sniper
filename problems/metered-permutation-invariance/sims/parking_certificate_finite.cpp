// Exact finite street certificate for the metered hazard sandwich, t=2,3.
// g++ -O3 -std=c++17 parking_certificate_finite.cpp -o check && ./check
#include <cassert>
#include <array>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using I=boost::multiprecision::number<boost::multiprecision::cpp_int_backend<>,boost::multiprecision::et_off>;

struct State { vector<pair<int,int>> out; bool valid=false, full=false; int R=0; };
vector<State> build(int n,int t){
    int N=1;for(int j=0;j<t;j++)N*=n+1;
    int tailmod=N/(n+1);
    vector<State> S(N);
    for(int id=0;id<N;id++){
        int a=id; vector<int> q(t); bool ok=true; unsigned long long occ=0;
        for(int j=t-1;j>=0;j--){q[j]=a%(n+1);a/=n+1;}
        bool nonzero=false;
        for(int x:q){
            if(!x){if(nonzero)ok=false;continue;}
            nonzero=true;
            if(occ&(1ULL<<x))ok=false;
            occ|=1ULL<<x;
        }
        if(!ok)continue;
        S[id].valid=true; S[id].full=q[0]>0;
        int r=0;while(n-r>0 && (occ&(1ULL<<(n-r))))r++;
        S[id].R=r;
        int prev=0;
        for(int x=1;x<=n;x++)if(!(occ&(1ULL<<x))){
            int next=(id%tailmod)*(n+1)+x;
            S[id].out.emplace_back(next,x-prev);prev=x;
        }
    }
    for(auto &s:S)for(auto [next,w]:s.out)assert(S[next].valid && w>0);
    return S;
}
void run(int n,int t){
    auto S=build(n,t); int N=S.size();
    vector<I>A(N),B(N),a(N),b(N);
    for(int i=0;i<N;i++)if(S[i].valid){A[i]=1;B[i]=S[i].R;}
    auto good=[&](int i){I u=B[i],c=A[i],l=B[i];u*=n-t;c*=t;l*=n-t+1;return u<=c && l>=c;};
    int k=-1; int stop=0;
    // In the deterministic single-hole case, the hazards are n-periodic
    // after t arrivals; check exactly one whole period instead.
    if(n==t+1)stop=t+n-1;
    for(int h=0;h<=150;h++){
        if(h>=t)assert(good(0));
        if(n>t+1 && k<0){
            bool all=true;
            for(int i=0;i<N;i++)if(S[i].full && !good(i)){all=false;break;}
            if(all){k=h;stop=t+k-1;}
        }
        if((n==t+1 || k>=0) && h>=stop){
            cout<<"meter "<<t<<" n "<<n<<" horizon "<<k<<" checked_prefix_through "<<h<<'\n';
            return;
        }
        for(int i=0;i<N;i++){
            a[i]=0;b[i]=0;
            for(auto [j,w]:S[i].out){a[i]+=A[j]*w;b[i]+=B[j]*w;}
        }
        A.swap(a);B.swap(b);
    }
    assert(false && "no sign certificate");
}
int main(){
    for(int n=3;n<18;n++)run(n,2);
    for(int n=4;n<42;n++)run(n,3);
}
