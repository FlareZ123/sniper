// Enumerate every unlabeled simple graph of order 8 by exact degree-class canonicalization.
// Output one graph code and ascending chromatic coefficients per distinct polynomial.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int M=8;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
array<int,M> decode(U g,int n){array<int,M> a{};for(int j=1;j<n;j++)for(int i=0;i<j;i++)if((g>>bit(i,j))&1){a[i]|=1<<j;a[j]|=1<<i;}return a;}
U canon(U g,int n){
    auto a=decode(g,n);vector<int> d(n),p(n);
    for(int i=0;i<n;i++){d[i]=__builtin_popcount((unsigned)a[i]);p[i]=i;}
    sort(p.begin(),p.end(),[&](int i,int j){return d[i]!=d[j]?d[i]<d[j]:i<j;});
    vector<pair<int,int>> groups;
    for(int l=0,r;l<n;l=r){r=l+1;while(r<n&&d[p[l]]==d[p[r]])r++;groups.push_back({l,r});}
    U best=~U(0);
    auto visit=[&](auto&&self,int k)->void{
        if(k==(int)groups.size()){
            U h=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(a[p[j]]&(1<<p[i]))h|=U(1)<<bit(i,j);
            best=min(best,h);return;
        }
        auto [l,r]=groups[k];do{self(self,k+1);}while(next_permutation(p.begin()+l,p.begin()+r));
    };
    visit(visit,0);return best;
}
array<long long,M+1> polynomial(U g,int n){
    auto a=decode(g,n);const int m=1<<n;
    bool ind[1<<M]={true};for(int s=1;s<m;s++){int v=__builtin_ctz((unsigned)s),t=s^(1<<v);ind[s]=ind[t]&&!(a[v]&t);}
    long long dp[1<<M][M+1]={};dp[0][0]=1;
    for(int s=1;s<m;s++){
        int l=s&-s,t=s^l;
        for(int u=t;;u=(u-1)&t){int c=u|l;if(ind[c])for(int j=0;j<n;j++)dp[s][j+1]+=dp[s^c][j];if(u==0)break;}
    }
    array<long long,M+1> p{},fall{};fall[0]=1;
    for(int k=0;k<=n;k++){
        for(int j=0;j<=k;j++)p[j]+=dp[m-1][k]*fall[j];
        if(k<n)for(int j=k+1;j>=0;j--)fall[j]=(j?fall[j-1]:0)-k*fall[j];
    }
    assert(p[n]==1);return p;
}
int main(){
    set<U> gs={0};int known[]={1,1,2,4,11,34,156,1044,12346};
    for(int n=1;n<=M;n++){
        if(n>1){set<U> hs;for(U g:gs)for(U s=0;s<(U(1)<<(n-1));s++)hs.insert(canon(g|(s<<bit(0,n-1)),n));gs.swap(hs);}
        assert(gs.size()==(size_t)known[n]);cerr<<n<<" graphs "<<gs.size()<<"\n";
    }
    map<array<long long,M+1>,U> ps;for(U g:gs)ps.emplace(polynomial(g,M),g);
    assert(ps.size()==1954);cerr<<"distinct polynomials "<<ps.size()<<"\n";
    for(auto &[p,g]:ps){cout<<g;for(auto a:p)cout<<' '<<a;cout<<'\n';}
}
