// Exact finite remainder for generating differences in cyclic C_(2m), mixed m.
// A nonzero integer incidence difference modulo MOD proves nonconstancy.
// g++ -O3 -std=c++17 primitive_mixed_complete83.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
constexpr int MOD=1000000007, MAXN=12740;
long long fac[MAXN+1],invfac[MAXN+1];
int norm(long long x){x%=MOD;return x<0?x+MOD:x;}
long long power(long long a,int b){long long z=1;for(;b;b>>=1,a=a*a%MOD)if(b&1)z=z*a%MOD;return z;}
int C(int n,int j){return j<0||j>n?0:fac[n]*invfac[j]%MOD*invfac[n-j]%MOD;}
vector<int> factors(int n){vector<int> fs;for(int p=2;p*p<=n;++p)while(n%p==0){fs.push_back(p);n/=p;}if(n>1)fs.push_back(n);return fs;}
vector<int> divisors(int n){vector<int> ds;for(int d=1;d*d<=n;++d)if(n%d==0){ds.push_back(d);if(d*d!=n)ds.push_back(n/d);}sort(ds.begin(),ds.end());return ds;}
int mu(int n){auto fs=factors(n);for(int i=1;i<(int)fs.size();++i)if(fs[i]==fs[i-1])return 0;return fs.size()%2?-1:1;}
int raw(int f,int k,int x,int y){int c=0;for(int r=1;r<=k;++r){int a=(x-(long long)r*y%f+f)%f;if(a<=k-r)c+=(k-r-a)/f+1;}return c;}
vector<int> contrast(int f,int k,int y,int w){
    vector<int> diff(f+1,0),ret(f,0);
    auto add=[&](int a,int h,int sign){if(!h)return;if(a+h<=f){diff[a]+=sign;diff[a+h]-=sign;}else{diff[a]+=sign;diff[f]-=sign;diff[0]+=sign;diff[a+h-f]-=sign;}};
    for(int r=1;r<=k;++r){int h=(k-r+1)%f;add((long long)r*y%f,h,1);add((long long)r*w%f,h,-1);}
    int z=0;for(int x=0;x<f;++x){z+=diff[x];ret[x]=z;}return ret;
}
struct Term{int f,j,c;};
vector<Term> terms(int n,int k,const vector<int>& ds){
    map<pair<int,int>,int> t;t[{n,k}]=n;
    for(int D:ds)if(D>1&&D<k)for(int h=1;k-h*D>=1;++h){
        int v=C(n/D,h);if(h%2)v=-v;
        for(int f:ds)if(f>1&&D%f==0){int u=mu(D/f);if(u){auto a=make_pair(f,k-h*D);t[a]=norm(t[a]+(long long)f*u*v);}}
    }
    vector<Term> z;for(auto [a,c]:t)if(c)z.push_back({a.first,a.second,c});return z;
}
long long diagnostic=0;
void sieve(int n,int k,int y,int w,const vector<Term>& ts,vector<int>& alive){
    map<int,vector<int>> vals;
    for(auto t:ts){auto v=contrast(t.f,t.j,y,w);int x=(k+y+w+t.j)%t.f;
        assert(v[x]==raw(t.f,t.j,x,y%t.f)-raw(t.f,t.j,x,w%t.f));++diagnostic;
        auto& a=vals[t.f];if(a.empty())a.resize(t.f,0);
        for(int x=0;x<t.f;++x)a[x]=norm(a[x]+(long long)t.c*v[x]);
    }
    alive.erase(remove_if(alive.begin(),alive.end(),[&](int x){long long z=0;for(auto& [f,a]:vals)z+=a[x%f];return z%MOD!=0;}),alive.end());
}
int main(){
    assert(factors(MOD).size()==1);
    fac[0]=1;for(int i=1;i<=MAXN;++i)fac[i]=fac[i-1]*i%MOD;invfac[MAXN]=power(fac[MAXN],MOD-2);for(int i=MAXN;i;--i)invfac[i-1]=invfac[i]*i%MOD;
    long long orders=0,sizes=0,support=0,tested=0,targets=0,first=0,second=0,comparisons=0,survivors=0;
    for(int m=27;m<=6370;m+=2){auto fs=factors(m);if(fs.size()<3||fs.front()==fs.back())continue;
        int p=fs[0],g=m/p,n=2*m;if(p>=17)continue;if(p<=7&&m>3598)continue;
        auto ds=divisors(n);int maxk=g<81?m-3:min(4*p,m-3);bool used=false;
        for(int k=max(4,p+1);k<=maxk;k+=2){used=true;++sizes;
            if(g>=81){long long T4=k*(k-1);for(int r=1;r<=k;++r)T4+=4*gcd(r,m);
                if(T4<2*m && 3*k*T4<4LL*(m-k)*(k-2)){++support;continue;}
            }
            ++tested;targets+=n;vector<int> alive(n);iota(alive.begin(),alive.end(),0);auto ts=terms(n,k,ds);
            vector<int> ys{m+1,2,3,m+2,m+3,(m+1)/2,(m+1)/2+m,4,5,m+4,m+5};
            for(int y=2;y<n;++y)ys.push_back(y);
            vector<bool> seen(n,false);seen[m]=true;int i=0;
            for(int y:ys){if(y<2||y>=n||seen[y])continue;seen[y]=true;++i;++comparisons;
                sieve(n,k,y,m,ts,alive);if(i==1)first+=alive.size();if(i==2)second+=alive.size();if(alive.empty())break;
            }
            if(!alive.empty()){survivors+=alive.size();for(int x:alive)cerr<<"SURVIVOR "<<m<<' '<<k<<' '<<x<<'\n';}
        }
        if(used)++orders;
    }
    cout<<"orders "<<orders<<" sizes "<<sizes<<" support "<<support<<" tested "<<tested<<" targets "<<targets<<" first "<<first<<" second "<<second<<" comparisons "<<comparisons<<" diagnostics "<<diagnostic<<" survivors "<<survivors<<'\n';
    assert(survivors==0);
}
