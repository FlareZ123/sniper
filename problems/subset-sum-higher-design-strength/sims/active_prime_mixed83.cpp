// Exact one-sided modular sieve for nongenerating odd directions in cyclic C_(2m).
// g++ -O3 -std=c++17 active_prime_mixed83.cpp -o check && ./check
// ./check --inactive enumerates the complementary least-prime-inactive directions.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
constexpr int MOD=1000000007, MAXN=1106;
long long fac[MAXN+1],invfac[MAXN+1];
int norm(long long x){x%=MOD;return x<0?x+MOD:x;}
long long power(long long a,int b){long long z=1;for(;b;b>>=1,a=a*a%MOD)if(b&1)z=z*a%MOD;return z;}
int C(int n,int j){return j<0||j>n?0:fac[n]*invfac[j]%MOD*invfac[n-j]%MOD;}
vector<int> factors(int n){vector<int> fs;for(int p=2;p*p<=n;++p)while(n%p==0){fs.push_back(p);n/=p;}if(n>1)fs.push_back(n);return fs;}
vector<int> divisors(int n){vector<int> ds;for(int d=1;d*d<=n;++d)if(n%d==0){ds.push_back(d);if(d*d!=n)ds.push_back(n/d);}sort(ds.begin(),ds.end());return ds;}
int mu(int n){auto fs=factors(n);for(int i=1;i<(int)fs.size();++i)if(fs[i]==fs[i-1])return 0;return fs.size()%2?-1:1;}
int inverse(int a,int f){if(f==1)return 0;int t=0,u=1,r=f,s=a%f;while(s){int q=r/s;int t2=t-q*u;t=u;u=t2;int r2=r-q*s;r=s;s=r2;}assert(r==1);return (t%f+f)%f;}
int raw(int f,int j,int x,int y,int a){int d=gcd(a,f),L=f/d,t=inverse(a/d,L),z=0;for(int r=1;r<=j;++r){int b=(x-(long long)r*y%f+f)%f;if(b%d)continue;int i=(long long)(b/d)*t%L;if(i<=j-r)z+=(j-r-i)/L+1;}return z;}
// All x contrasts via coset-indexed cyclic intervals, retaining full periods.
vector<int> contrast(int f,int j,int y,int w,int a){
    int d=gcd(a,f),L=f/d,t=inverse(a/d,L);vector<int> diff(d*(L+1),0),ret(f,0);
    auto add=[&](int b,int h,int sign){int c=b%d,st=c*(L+1),u=(long long)(b/d)*t%L;int full=h/L;h%=L;diff[st]+=sign*full;diff[st+L]-=sign*full;
        if(!h)return;if(u+h<=L){diff[st+u]+=sign;diff[st+u+h]-=sign;}else{diff[st+u]+=sign;diff[st+L]-=sign;diff[st]+=sign;diff[st+u+h-L]-=sign;}};
    for(int r=1;r<=j;++r){add((long long)r*y%f,j-r+1,1);add((long long)r*w%f,j-r+1,-1);}
    for(int c=0;c<d;++c){int z=0;for(int u=0;u<L;++u){z+=diff[c*(L+1)+u];int x=c+d*((long long)u*(a/d)%L);ret[x]=z;}}
    return ret;
}
struct Term{int f,j,c;};
vector<Term> terms(int n,int k,const vector<int>& ds){map<pair<int,int>,int> t;t[{n,k}]=n;for(int D:ds)if(D>1&&D<k)for(int h=1;k-h*D>=1;++h){int v=C(n/D,h);if(h%2)v=-v;for(int f:ds)if(f>1&&D%f==0){int u=mu(D/f);if(u){auto a=make_pair(f,k-h*D);t[a]=norm(t[a]+(long long)f*u*v);}}}vector<Term> z;for(auto [a,c]:t)if(c)z.push_back({a.first,a.second,c});return z;}
long long diagnostic=0;
void sieve(int n,int k,int a,int y,int w,const vector<Term>& ts,vector<int>& alive){map<int,vector<int>> vals;for(auto t:ts){auto v=contrast(t.f,t.j,y,w,a);int x=(k+a+y+w+t.j)%t.f;assert(v[x]==raw(t.f,t.j,x,y%t.f,a)-raw(t.f,t.j,x,w%t.f,a));++diagnostic;auto& z=vals[t.f];if(z.empty())z.resize(t.f,0);for(int x=0;x<t.f;++x)z[x]=norm(z[x]+(long long)t.c*v[x]);}alive.erase(remove_if(alive.begin(),alive.end(),[&](int x){long long z=0;for(auto& [f,v]:vals)z+=v[x%f];return z%MOD!=0;}),alive.end());}
int main(int argc,char** argv){assert(argc==1||(argc==2&&string(argv[1])=="--inactive"));bool inactive=argc==2;assert(factors(MOD).size()==1);fac[0]=1;for(int i=1;i<=MAXN;++i)fac[i]=fac[i-1]*i%MOD;invfac[MAXN]=power(fac[MAXN],MOD-2);for(int i=MAXN;i;--i)invfac[i-1]=invfac[i]*i%MOD;
    long long orders=0,dirs=0,sizes=0,targets=0,first=0,second=0,comparisons=0,survivors=0;
    for(int m=27;m<=553;m+=2){auto fs=factors(m);if(fs.size()<3||fs.front()==fs.back())continue;int p=fs[0],g=m/p,n=2*m;if(g>=81)continue;auto ds=divisors(n);bool used=false;
        for(int a:divisors(m))if(a>1&&a<m&&((a%p==0)==inactive)){used=true;++dirs;
            for(int k=4;k<=m-3;k+=2){++sizes;targets+=n;vector<int> alive(n);iota(alive.begin(),alive.end(),0);auto ts=terms(n,k,ds);int w=m;assert(w!=a);vector<int> ys{m+a,1,2,3,m+1,m+2,m+3,a+1,a+2,a+3};for(int y=1;y<n;++y)ys.push_back(y);vector<bool> seen(n,false);seen[w]=seen[a]=seen[0]=true;int i=0;
                for(int y:ys){if(y<1||y>=n||seen[y])continue;seen[y]=true;++i;++comparisons;sieve(n,k,a,y,w,ts,alive);if(i==1)first+=alive.size();if(i==2)second+=alive.size();if(alive.empty())break;}
                if(!alive.empty()){survivors+=alive.size();for(int x:alive)cerr<<"SURVIVOR "<<m<<' '<<a<<' '<<k<<' '<<x<<'\n';}
            }
        }if(used)++orders;
    }
    cout<<"orders "<<orders<<" directions "<<dirs<<" sizes "<<sizes<<" targets "<<targets<<" first "<<first<<" second "<<second<<" comparisons "<<comparisons<<" diagnostics "<<diagnostic<<" survivors "<<survivors<<'\n';
    assert(survivors==0);
}
