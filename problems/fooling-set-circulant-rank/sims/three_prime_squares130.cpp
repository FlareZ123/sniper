// Exact, exhaustive conductor-cover and gap-polynomial certificate.
// C++17; no dependencies, floating point, or sampled prime ranges.
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int N=27, D=7;
constexpr Mask FULL=(Mask(1)<<N)-1;
using Poly=array<int64_t,D*D*D>;
int idx(int x,int y,int z){return (x*D+y)*D+z;}
Poly unit(int64_t c=1){Poly a{};a[0]=c;return a;}
Poly sum(Poly a,const Poly& b,int sign=1){for(size_t i=0;i<a.size();++i)a[i]+=sign*b[i];return a;}
// All input products have total degree <=6. Reject any truncation.
Poly linear(const Poly& a,int c,array<int,3> m){
    Poly b{};
    for(int x=0;x<D;++x)for(int y=0;y<D;++y)for(int z=0;z<D;++z){
        int64_t v=a[idx(x,y,z)];if(!v)continue;
        b[idx(x,y,z)]+=c*v;
        int u[3]={x,y,z};
        for(int i=0;i<3;++i)if(m[i]){++u[i];if(u[i]>=D)abort();b[idx(u[0],u[1],u[2])]+=m[i]*v;--u[i];}
    }return b;
}
void require(bool b){if(!b){cerr<<"CERTIFICATE FAILURE\n";exit(1);}}
struct Cert {
    bool even;
    array<int,3> base;
    array<array<int,3>,3> vars;
    int v[N][3],active[N],len=0;
    Mask paircov[N][N]{}, future[N+1]{};
    Poly w[N], threshold{}, ordinary{};
    uint64_t nodes=0,minima=0,checked=0;
    vector<Mask> exceptions;
    Cert(bool e):even(e){
        if(e){base={2,3,5};vars={{{0,0,0},{1,0,0},{1,1,0}}};}
        else{base={3,5,7};vars={{{1,0,0},{1,1,0},{1,1,1}}};}
        for(int i=0;i<N;++i){
            v[i][0]=i/9;v[i][1]=i/3%3;v[i][2]=i%3;
            w[i]=unit();
            for(int j=0;j<3;++j)if(v[i][j]){
                w[i]=linear(w[i],base[j]-1,vars[j]);
                if(v[i][j]==2)w[i]=linear(w[i],base[j],vars[j]);
            }
        }
        // p^2 q^2 + r^2 - 1; for odd p add gap (p-2)(r-2)-2.
        Poly pq=unit(),r=unit();
        for(int j=0;j<2;++j)for(int h=0;h<2;++h)pq=linear(pq,base[j],vars[j]);
        for(int h=0;h<2;++h)r=linear(r,base[2],vars[2]);
        ordinary=sum(sum(pq,r),unit(-1));threshold=ordinary;
        if(!even){Poly gap=linear(linear(unit(),base[0]-2,vars[0]),base[2]-2,vars[2]);gap[0]-=2;threshold=sum(threshold,gap);}
        for(int i=0;i<N;++i)for(int j=0;j<N;++j)for(int k=0;k<N;++k){
            bool ok=true;
            for(int z=0;z<3;++z){int a=v[i][z],b=v[j][z],c=v[k][z],m=a>b?a:b;
                if(c>m||(a!=b&&c!=m)||(even&&z==0&&a==b&&a>0&&c==a))ok=false;
            }
            if(ok)paircov[i][j]|=Mask(1)<<k;
        }
        for(int i=N-1;i>=0;--i){future[i]=future[i+1];for(int j=i;j<N;++j)future[i]|=paircov[i][j];}
    }
    Mask cover(Mask s){Mask a=s,cv=0;while(a){int i=__builtin_ctz(a);a&=a-1;Mask b=a|(Mask(1)<<i);while(b){int j=__builtin_ctz(b);b&=b-1;cv|=paircov[i][j];}if(cv==FULL)break;}return cv;}
    void check(Mask s){
        // Inclusion-minimality: monotone cover, so checking every single deletion suffices.
        for(Mask a=s;a;a&=a-1)if(cover(s^(a&-a))==FULL)return;
        ++minima;Poly p{};
        for(Mask a=s;a;a&=a-1)p=sum(p,w[__builtin_ctz(a)]);
        Poly diff=sum(p,threshold,-1);bool positive=true;for(auto c:diff)if(c<0)positive=false;
        if(positive){++checked;return;}
        // All exceptional weights are exactly T-1, not just numerical samples.
        Poly expected=ordinary;--expected[0];require(p==expected);
        if(!even)require(s==19173966u);
        else require(s==19176010u||s==19173966u||s==19176521u||s==19174477u);
        exceptions.push_back(s);
    }
    void dfs(int i,Mask s,Mask cv){
        ++nodes;
        if(cv==FULL){check(s);return;} // a strict superset cannot be inclusion-minimal
        if(i==N)return;
        Mask possible=cv|future[i];
        for(int j=0;j<len;++j)for(int k=i;k<N;++k)possible|=paircov[active[j]][k];
        if(possible!=FULL)return; // even selecting every remaining vector cannot cover
        dfs(i+1,s,cv);
        Mask next=cv|paircov[i][i];for(int j=0;j<len;++j)next|=paircov[i][active[j]];
        active[len++]=i;dfs(i+1,s|(Mask(1)<<i),next);--len;
    }
    void run(){
        dfs(0,0,0);
        require(minima==(even?20802u:2564u));require(checked==(even?20798u:2563u));
        require(exceptions.size()==(even?4u:1u));
        cout<<(even?"even":"odd")<<" nodes="<<nodes<<" minimal="<<minima<<" nonnegative="<<checked<<" exceptions=";
        for(auto s:exceptions){cout<<s<<",";}cout<<"\n";
    }
};
int main(){Cert(false).run();Cert(true).run();cout<<"PASS all three-prime squares, symbolic polynomial certificates\n";}
