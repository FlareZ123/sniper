// Independent exact certificate verifier for A48/A71 equal-mass residual separation.
// g++ -O3 -std=c++17 verify_desai_residuals_agent50.cpp -o verify_residuals
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=__uint128_t;
constexpr U scale=U(1)<<80;
uint64_t choose_[64][64];
using V=vector<int>;

// Addition saturates at the threshold; no overflow even for huge subset counts.
void charge(U &s,U term,uint64_t count,U cap){
    if(s>=cap||term==0||count==0)return;
    if(term>(cap-s)/count)s=cap;else s+=term*count;
}
vector<U> product(int n,int l){
    int last=n-2*l,k=(n+1)/2-l;
    vector<U> r(last+1);U p=scale;
    for(int d=1;d<=last;++d){
        if(d<=k){U num=p*(l+d),den=n+2-l-d;p=(num+den-1)/den;}
        if(d>=2)r[d]=p*(d-1);
    }
    return r;
}
// Alternate exact incomplete-beta computation: descending binomial tails.
vector<cpp_int> tails(int n){
    vector<cpp_int> a(n+2);cpp_int c=1;
    for(int k=n;k>=0;--k){a[k]=a[k+1]+c;if(k)c=c*k/(n-k+1);}
    return a;
}
U narrow(cpp_int x){
    assert(x>=0 && x<(cpp_int(1)<<128));
    cpp_int mask=(cpp_int(1)<<64)-1;
    return (U((x>>64).convert_to<uint64_t>())<<64)|(x&mask).convert_to<uint64_t>();
}
vector<U> exact(int n,int l){
    auto t=tails(n+1),s=tails(n+3);vector<cpp_int> f(n+4,1);
    for(int j=1;j<=n+3;++j)f[j]=f[j-1]*j;
    auto a=[&](int h)->cpp_int{return t[h+1]*f[h]*f[n-h]*(n+2)*(n+3);};
    auto b=[&](int h)->cpp_int{return s[h+2]*f[h+1]*f[n+1-h];};
    auto a0=a(l),a1=a(l+1),b0=b(l),b1=b(l+1);cpp_int den=a0*b1-b0*a1;assert(den>0);
    vector<U> r(n-2*l+1);
    for(int h=l+2;h<=n-l;++h){cpp_int num=b(h)*a1-a(h)*b1;assert(num>0);r[h-l]=narrow(((num<<80)+den-1)/den);}
    return r;
}
// For each possible subset cardinality, optimize over unknown exponents of its
// nonminimal parts by the parity-restricted suffix maximum.
struct MaxTail{
    vector<U> p;
    explicit MaxTail(vector<U> a):p(move(a)){p.resize(p.size()+2);for(int j=int(p.size())-3;j>=2;--j)p[j]=max(p[j],p[j+2]);}
    U get(int d,int parity)const{d=max(d,2);if((d&1)!=parity)++d;return d<int(p.size())?p[d]:0;}
};
bool universal(int n,int l,const vector<U>& r){
    int R=n/l,K=n/(l+1);assert(R<=63);MaxTail p(r);
    for(int m=1;m<=R;++m){
        U cap=U(m)*scale,z=0;
        for(int q=1;q<=K;++q)charge(z,p.get(q*(l+1)-l,q&1),choose_[K][q],cap);
        int K2=(n-m*l)/(l+1);
        for(int q=1;q<=m+K2&&z<cap;++q){
            for(int a=max(0,q-K2);a<=min(m,q)&&z<cap;++a){
                int b=q-a,d=(q-1)*l+b;U bound=0;
                if(b==0){if(d>=2&&d<int(r.size())&&((d+q-1)&1)==0)bound=r[d];}
                else bound=p.get(d,(q-1)&1);
                charge(z,bound,choose_[m][a]*choose_[K2][b],cap);
            }
        }
        if(z>=cap)return false;
    }
    return true;
}
void generate(int n,int lo,V& work,vector<V>& out){
    if(n==0){out.push_back(work);return;}
    if(n<lo)return;
    work.push_back(n);out.push_back(work);work.pop_back();
    for(int a=lo;a<=n/2;++a){work.push_back(a);generate(n-a,a,work,out);work.pop_back();}
}
bool disjoint(const V&a,const V&b){for(int x:a)if(binary_search(b.begin(),b.end(),x))return false;return true;}
U positive(const V&a,int l,const vector<U>&r,bool first){
    assert(a.size()<63);U sum=0;uint64_t all=(uint64_t(1)<<a.size())-1;
    for(uint64_t mask=1;mask<all;++mask){int q=0,h=0;for(size_t i=0;i<a.size();++i)if(mask&(uint64_t(1)<<i)){++q;h+=a[i];}
        int d=h-l;if(d>=2&&((d+q-1)&1)==(first?0:1)){assert(d<int(r.size()));sum+=r[d];}}
    return sum;
}
uint64_t pairs(int n,int l,const vector<U>&r){
    assert(n<=20);V w{l};vector<V>a,b;generate(n-l,l,w,a);w.clear();generate(n,l+1,w,b);
    uint64_t count=0;
    for(auto&x:a)for(auto&y:b){if((x.size()&1)!=(y.size()&1)||!disjoint(x,y)||max(x.size(),y.size())<4)continue;
        int m=count_if(x.begin(),x.end(),[&](int h){return h==l;});
        assert(positive(x,l,r,true)+positive(y,l,r,false)<U(m)*scale);++count;}
    return count;
}
uint64_t triples(int n,int l,const vector<U>&r){
    struct T{V a;U z;int m;};vector<T>a,b;
    for(int j=l;j<=(n-l)/2;++j){V x{l,j,n-l-j};a.push_back({x,positive(x,l,r,true),int(count(x.begin(),x.end(),l))});}
    for(int i=l+1;i<=n/3;++i)for(int j=i;j<=(n-i)/2;++j){V y{i,j,n-i-j};b.push_back({y,positive(y,l,r,false),0});}
    uint64_t c=0;
    for(auto&x:a)for(auto&y:b){if(!disjoint(x.a,y.a))continue;assert(x.z+y.z<U(x.m)*scale);++c;}
    return c;
}
int main(){
    choose_[0][0]=1;for(int n=1;n<64;++n){choose_[n][0]=choose_[n][n]=1;for(int k=1;k<n;++k)choose_[n][k]=choose_[n-1][k-1]+choose_[n-1][k];}
    uint64_t param=0,fall=0,pfall=0,pcount=0;
    for(int l=2;l<32;++l)for(int n=4*l;n<64*l;++n){++param;auto r=product(n,l);if(universal(n,l,r))continue;
        ++fall;r=exact(n,l);if(universal(n,l,r))continue;++pfall;pcount+=pairs(n,l,r);}
    cout<<"PASS general: "<<param<<" parameters, "<<fall<<" exact beta fallback, "<<pfall<<" explicit pair fallback, "<<pcount<<" pairs\n"<<flush;
    uint64_t tcount=0;for(int l=2;l<50;++l)for(int n=3*l+4;n<6*l+10;++n)tcount+=triples(n,l,exact(n,l));
    cout<<"PASS triples: "<<tcount<<" pairs\n";
    assert(param==29700&&fall==77&&pfall==17&&pcount==1011&&tcount==65209052);
}
