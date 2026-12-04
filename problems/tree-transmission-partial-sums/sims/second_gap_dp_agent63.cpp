#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using ll=long long;
static constexpr ll NEG=-(1LL<<50);

struct Layer {
    int s, h, stride;
    vector<ll> a;
    Layer(int s_,int h_):s(s_),h(h_),stride(min(s_,h_)+1),a(stride*stride,NEG) {}
    ll get(int p,int m) const {
        return p<0 || m<0 || p>=stride || m>=stride || p+m>s ? NEG : a[p*stride+m];
    }
    ll& at(int p,int m) {return a[p*stride+m];}
};

static ll add(ll a,ll b) {return a==NEG||b==NEG?NEG:a+b;}

static int target(int n,int k) {
    int r=k/2;
    int c=n%2==0?r*(r+1):k%2==0?r*r:r*(r+2);
    return k==2?c:min(c,n-6);
}

// A branch has one incoming edge, its virtual parent being outside the branch.
// P is a rooted path; N is a branch containing a vertex with >=2 children.
// A forest category is exactly two path branches (G2), or globally bad (GB):
// >=3 branches or at least one N branch. GC=max(G2,GB) is the class that
// becomes an N branch if attached as the child forest of one new root.
static bool check(int n) {
    int h=n/2;
    vector<Layer> P,N,F,G2,GB,GC;
    for(int s=0;s<n;++s) {
        P.emplace_back(s,h);N.emplace_back(s,h);F.emplace_back(s,h);
        G2.emplace_back(s,h);GB.emplace_back(s,h);GC.emplace_back(s,h);
    }
    for(int s=1;s<n;++s) {
        if(s<=h) {
            vector<ll> low(s+1),high(s+1);
            auto u=[&](int j)->ll{return (ll)j*(n-2*s-1+j);};
            for(int j=1;j<=s;++j){low[j]=low[j-1]+u(j);high[j]=high[j-1]+u(s-j+1);}
            for(int p=0;p<=s;++p)for(int m=0;p+m<=s;++m) {
                P[s].at(p,m)=high[p]-low[m];
                ll v=max({GC[s-1].get(p-1,m),GC[s-1].get(p,m-1),GC[s-1].get(p,m)});
                if(v!=NEG)N[s].at(p,m)=v+(ll)(n-2*s)*(p-m);
                F[s].at(p,m)=max(P[s].get(p,m),N[s].get(p,m));
                GB[s].at(p,m)=N[s].get(p,m);
            }
        }
        for(int a=1;a<=min(h,s-1);++a) {
            int b=s-a;
            const bool pair=b<=h;
            for(int p=0;p<=a;++p)for(int m=0;p+m<=a;++m) {
                const ll fp=P[a].get(p,m),fn=N[a].get(p,m),fa=F[a].get(p,m);
                for(int q=0;q<=min(b,h-p);++q) {
                    const int rmax=min(b-q,h-m);
                    for(int r=0;r<=rmax;++r) {
                        if(pair) {
                            ll v=P[b].get(q,r);
                            if(v!=NEG) {
                                ll &x=G2[s].at(p+q,m+r);x=max(x,fp+v);
                                ll &y=GB[s].at(p+q,m+r);y=max(y,add(fn,v));
                            }
                        }
                        ll v=GC[b].get(q,r);
                        if(v!=NEG) {ll &y=GB[s].at(p+q,m+r);y=max(y,fa+v);}
                    }
                }
            }
        }
        for(int p=0;p<=min(s,h);++p)for(int m=0;m<=min(s-p,h);++m)
            GC[s].at(p,m)=max(G2[s].get(p,m),GB[s].get(p,m));
    }
    vector<ll> t(n);
    for(int i=0;i<n;++i)t[i]=(ll)i*(i+1)/2+(ll)(n-1-i)*(n-i)/2;
    sort(t.begin(),t.end());
    ll path=0;
    for(int k=1;k<=h;++k) {
        path+=t[n-k]-t[k-1];
        if(k==1)continue;
        ll best=max({GB[n-1].get(k,k-1),GB[n-1].get(k-1,k),GB[n-1].get(k,k)});
        if(best==NEG || path-best!=target(n,k)) {
            cerr<<"FAIL n="<<n<<" k="<<k<<" path="<<path<<" nonpath="<<best<<" gap="<<path-best<<" target="<<target(n,k)\n";
            return false;
        }
    }
    return true;
}
int main(int argc,char**argv) {
    int lo=argc>1?atoi(argv[1]):4,hi=argc>2?atoi(argv[2]):60;
    if(lo<4 || hi<lo || hi>200) return 2;
    long long cases=0;
    for(int n=lo;n<=hi;++n) {
        auto start=chrono::steady_clock::now();
        if(!check(n))return 1;
        cases+=n/2-1;
        double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
        cout<<n<<" PASS ("<<n/2-1<<" cases, "<<sec<<"s)\n"<<flush;
    }
    cout<<"PASS n="<<lo<<".."<<hi<<", "<<cases<<" exact nonpath gap cases\n";
}
