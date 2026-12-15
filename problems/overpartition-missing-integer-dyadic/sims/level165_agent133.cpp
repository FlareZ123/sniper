// Exact finite-field class-number census for X_0(15), X_0(33), X_0(55), X_0(165).
// Every norm row and primitive reduced form is enumerated without floating point.
#include <cassert>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
static vector<int> spf;
static unordered_map<int,int> memo;
void init(int limit) {
    spf.resize(limit+1); iota(spf.begin(),spf.end(),0);
    for(int p=2;p<=limit/p;++p) if(spf[p]==p)
        for(int j=p*p;j<=limit;j+=p) if(spf[j]==j) spf[j]=p;
}
vector<pair<int,int>> factor(int n) {
    vector<pair<int,int>> f;
    while(n>1) { int p=spf[n],a=0; do{n/=p;++a;}while(n%p==0); f.emplace_back(p,a); }
    return f;
}
vector<int> divisors(const vector<pair<int,int>>& f,bool squarepart=false) {
    vector<int>d{1};
    for(auto [p,a]:f) { if(squarepart)a/=2; size_t sz=d.size(); int pe=1;
        for(int e=1;e<=a;++e){pe*=p;for(size_t i=0;i<sz;++i)d.push_back(d[i]*pe);}}
    return d;
}
int h(int m) {
    auto it=memo.find(m); if(it!=memo.end())return it->second;
    assert(m%8==7); int ans=0;
    for(int b=1;3LL*b*b<=m;b+=2) {
        int N=(b*b+m)/4;
        for(int a:divisors(factor(N))) if(a>=b&&a<=N/a) {
            int c=N/a;
            if(gcd(gcd(a,b),c)==1)ans+=(a==b||a==c)?1:2;
        }
    }
    return memo[m]=ans;
}
int leg(int a,int p) {
    a=(a%p+p)%p;if(a==0)return 0;
    for(int x=1;x<p;++x)if(x*x%p==a)return 1;
    return -1;
}
int lines(int m,int v,int p){return v%p==0?p+1:1+leg(-m,p);}
int main(int argc,char**argv) {
    int maxn=argc>1?stoi(argv[1]):21;assert(maxn>=1&&maxn<=21);init(1<<(maxn+2));
    cout<<"n,ordinary_j,ord15,ord33,ord55,ord165,trace15,trace33,trace55,trace165,rankzero_mask\n";
    for(int n=1;n<=maxn;++n) {
        int q=1<<n,base=0,mask=0; long long a15=0,a33=0,a55=0,a165=0;
        unordered_set<int> seen;
        for(int u=1;1LL*u*u<4LL*q;u+=2) {
            int d=4*q-u*u;
            for(int v:divisors(factor(d),true)) {
                int m=d/(v*v),H=h(m);assert(seen.insert(m).second);
                assert((H%2==1)==(factor(m).size()==1));base+=H;
                int l3=lines(m,v,3),l5=lines(m,v,5),l11=lines(m,v,11);
                a15+=H*l3*l5;a33+=H*l3*l11;a55+=H*l5*l11;a165+=H*l3*l5*l11;
                if(n%2) {
                    assert(v%3&&v%5&&v%11&&leg(-m,3)&&leg(-m,5)&&leg(-m,11));
                    if(factor(m).size()==1) {
                        int i=4*(leg(-m,3)==-1)+2*(leg(-m,5)==-1)+(leg(-m,11)==-1);
                        mask^=1<<i;
                    }
                }
            }
        }
        assert(base==q-1);const bool odd=n%2;
        cout<<n<<","<<base<<","<<a15<<","<<a33<<","<<a55<<","<<a165<<","<<q+1-4-a15-(odd?0:2)
            <<","<<q+1-4-a33-(odd?2:4)<<","<<q+1-4-a55-(odd?0:6)<<","<<q+1-8-a165-(odd?0:24)
            <<","<<mask<<"\n";
    }
    cerr<<"class numbers computed "<<memo.size()<<"\n";
}
