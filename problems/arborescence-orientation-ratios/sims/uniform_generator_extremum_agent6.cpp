// Exact certificate for uniform-generator arborescence growth on fixed-step circulants.
// C++17 + Boost.Multiprecision headers. No floating-point arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using ll=long long; using ull=unsigned long long;
constexpr ll S=1000000000000LL;
struct V { int i,j,k; };
vector<V> rays(int N) {
    vector<V> x;
    for(int n=3;n<=N;n++) for(int i=0;i<n;i++) for(int j=0;j<=n-i;j++) {
        int k=n-i-j;
        if(k==0||i+j==0||gcd(gcd(i,j),k)!=1) continue;
        x.push_back({i,j,k});
    }
    return x;
}
struct ExactWeights {
    vector<cpp_int> f,p;
    explicit ExactWeights(int N):f(N+1,1),p(N+1,1) {
        for(int n=1;n<=N;n++) {f[n]=f[n-1]*n;p[n]=p[n-1]*3;}
    }
    ll term(int n,int i,int j) const {
        int k=n-i-j;
        assert(n>0&&i>=0&&j>=0&&k>=0);
        cpp_int den=f[i]*f[j]*f[k]*p[n];
        cpp_int num=f[n-1]*S;
        return ((num+den-1)/den).convert_to<ll>();
    }
};
using Table=vector<vector<vector<ll>>>;
Table weights(int N,const ExactWeights& e) {
    Table w(N+1);
    for(int n=1;n<=N;n++) {
        w[n].resize(n+1);
        for(int i=0;i<=n;i++) {
            w[n][i].resize(n-i+1);
            for(int j=0;j<=n-i;j++) w[n][i][j]=e.term(n,i,j);
        }
    }
    return w;
}
int inv(int a,int m) {
    if(m==1) return 0;
    int b=m,x=1,y=0;
    while(b) { int q=a/b,t=a-q*b;a=b;b=t;t=x-q*y;x=y;y=t; }
    assert(a==1);
    return (x%m+m)%m;
}
// All nonnegative solutions i+j+k=n of a*i+b*j=c*k.
// Since gcd(a,b,c)=1, gcd(a+c,b+c) must divide n.
template<class Term> ll score(int a,int b,int c,int N,Term w) {
    int A=a+c,B=b+c,g=gcd(A,B); A/=g; B/=g;
    int I=inv(A%B,B);
    ll ret=0;
    for(int n=g;n<=N;n+=g) {
        ll C=(ll)c*(n/g);
        int i0=(C%B)*I%B;
        for(int i=i0;i<=n&&(ll)A*i<=C;i+=B) {
            int j=(C-(ll)A*i)/B;
            if(i+j<=n) ret+=w(n,i,j);
        }
    }
    return ret;
}
// Unoptimized independent loop checks the modular enumerator for final survivors.
ll slow_score(int a,int b,int c,int N,const ExactWeights& e) {
    ll sum=0;
    for(int n=1;n<=N;n++) for(int i=0;i<=n;i++) {
        ll z=(ll)c*n-(ll)(a+c)*i;
        if(z<0) break;
        if(z%(b+c)) continue;
        int j=z/(b+c);
        if(i+j<=n) sum+=e.term(n,i,j);
    }
    return sum;
}
int main() {
    auto u=rays(16),v=rays(100);
    assert(u.size()==649&&v.size()==141823);
    vector<ull> cand;
    for(auto x:u) for(auto y:v) {
        int a=x.j*y.k-x.k*y.j,b=x.k*y.i-x.i*y.k,c=x.j*y.i-x.i*y.j;
        if(a<0) {a=-a;b=-b;c=-c;}
        if(a<=0||b<=0||c<=0||a==b||a==c||b==c) continue;
        if(a>b) swap(a,b);
        int g=gcd(gcd(a,b),c); a/=g;b/=g;c/=g;
        assert(a<2048&&b<2048&&c<2048);
        cand.push_back(((ull)a<<22)|((ull)b<<11)|c);
    }
    assert(cand.size()==34276462);
    sort(cand.begin(),cand.end());
    cand.erase(unique(cand.begin(),cand.end()),cand.end());
    assert(cand.size()==3560474);
    ExactWeights e(400);
    auto w=weights(100,e);
    auto tab=[&](int n,int i,int j){return w[n][i][j];};
    vector<array<int,3>> survive;
    ll maxout=0;
    for(ull x:cand) {
        int a=x>>22,b=(x>>11)&2047,c=x&2047;
        ll t=score(a,b,c,100,tab);
        if(t>S*15/100) survive.push_back({a,b,c});
        else maxout=max(maxout,t);
    }
    assert(maxout==141386118208LL);
    vector<array<int,3>> expected={{1,2,3},{1,2,4},{1,3,4},{1,4,5},{2,3,5}};
    assert(survive==expected);
    cout<<"649 x 141823 primitive rays; 34276462 signed pairs; 3560474 primitive triples\n";
    cout<<"maximum eliminated scaled upper sum at 100: "<<maxout<<"\n";
    for(auto x:survive) {
        int a=x[0],b=x[1],c=x[2];
        ll t=score(a,b,c,100,tab);
        assert(t==slow_score(a,b,c,100,e));
        cout<<a<<","<<b<<",-"<<c<<"  U100="<<t;
        if(x==array<int,3>{1,2,3}) {cout<<"  target\n";continue;}
        ll t4=score(a,b,c,400,[&](int n,int i,int j){return e.term(n,i,j);});
        assert(t4==slow_score(a,b,c,400,e));
        assert(t4<=S/5);
        cout<<"  U400="<<t4<<"  excluded\n";
    }
    // Rational upper bound on a single primitive ray's full return sum:
    // sum_{t=1}^{10}1/[3t(3t+1)] + 1/90 < 3/20.
    cpp_int num=1,den=90;
    for(int t=1;t<=10;t++) {int q=3*t*(3*t+1);num=num*q+den;den*=q;}
    assert(20*num<3*den);
    cout<<"PASS: all non-target primitive signed triples satisfy F <= 1/4\n";
}
