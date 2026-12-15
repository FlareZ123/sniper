// Exact finite replay of the arbitrary-shift primitive-product classification.
// Input: none. Exit success only after every q>7 through the analytic cutoff
// is discharged, either arithmetically or by an explicit construction.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
using ll=long long;
using I=__int128_t;
constexpr int LIMIT=18888871;
vector<int> factors(int n) {
    vector<int> r;
    for(int p=2;p*p<=n;p++) if(n%p==0) {
        r.push_back(p); while(n%p==0)n/=p;
    }
    if(n>1)r.push_back(n);
    return r;
}
struct Field {
    int q,p,e;
    vector<int> mod,ex,log;
    explicit Field(int q):q(q) {
        p=factors(q)[0];int z=q;e=0;
        while(z%p==0){z/=p;e++;}
        assert(z==1);
        int n=q-1;auto f=factors(n);
        if(e==1) {
            for(int g=2;g<q;g++) {
                bool ok=true;for(int l:f)if(power(g,n/l)==1)ok=false;
                if(ok && build(g))return;
            }
        } else {
            // Search monic polynomials x^e + mod. A full nonzero power orbit
            // that returns to 1 proves every nonzero element is a unit.
            for(int m=1;m<q;m++) {
                if(m%p==0)continue;
                mod.clear();int u=m;
                for(int i=0;i<e;i++){mod.push_back(u%p);u/=p;}
                if(build(p))return;
            }
        }
        throw runtime_error("field not found");
    }
    int add(int a,int b) const {
        if(e==1)return (a+b)%p;
        int r=0,w=1;
        for(int i=0;i<e;i++){r+=((a%p+b%p)%p)*w;a/=p;b/=p;w*=p;}
        return r;
    }
    int mul(int a,int b) const {
        if(e==1)return ll(a)*b%p;
        vector<int>A(e),B(e),C(2*e-1);
        for(int i=0;i<e;i++){A[i]=a%p;a/=p;B[i]=b%p;b/=p;}
        for(int i=0;i<e;i++)for(int j=0;j<e;j++)C[i+j]=(C[i+j]+A[i]*B[j])%p;
        for(int i=2*e-2;i>=e;i--)for(int j=0;j<e;j++)
            C[i-e+j]=(C[i-e+j]+p-C[i]*mod[j]%p)%p;
        int r=0;for(int i=e-1;i>=0;i--)r=r*p+C[i];return r;
    }
    int power(int a,int b) const {
        int r=1;while(b){if(b%2)r=mul(r,a);a=mul(a,a);b/=2;}return r;
    }
    bool build(int g) {
        ex.assign(q-1,0);log.assign(q,-1);int x=1;
        for(int i=0;i<q-1;i++){
            if(!x||log[x]!=-1)return false;
            ex[i]=x;log[x]=i;x=mul(x,g);
        }
        return x==1;
    }
};
const map<pair<int,int>,vector<int>> cycles={
    {{9,3}, {0,1,7,2,4,5,3,6}},
    {{9,4}, {2,4,3,1,6,0,7,5}},
    {{9,6}, {1,3,2,0,5,7,6,4}},
    {{9,8}, {0,2,1,7,4,6,5,3}},
    {{11,3}, {1,4,0,2,3,5,9,6,8,7}},
    {{11,4}, {1,0,6,2,4,8,3,9,7,5}},
    {{11,8}, {2,3,1,5,9,7,8,6,0,4}},
    {{13,1}, {0,5,4,6,11,1,8,9,3,2,7,10}},
    {{13,3}, {1,2,0,3,11,4,10,6,8,7,9,5}},
    {{13,5}, {0,5,7,6,11,1,4,8,9,3,2,10}},
    {{13,6}, {0,8,4,5,7,1,11,10,2,6,3,9}},
    {{13,7}, {1,2,4,10,8,7,11,3,0,6,9,5}},
    {{13,8}, {2,9,7,4,0,11,8,3,1,10,6,5}},
    {{13,10}, {0,10,11,9,1,7,2,6,3,5,4,8}},
    {{13,12}, {2,9,6,0,3,1,5,10,8,7,11,4}},
    {{16,0}, {1,7,0,4,13,10,3,8,6,11,2,9,5,14,12}},
    {{25,1}, {1,0,2,3,7,18,8,13,20,5,21,4,16,17,9,12,22,23,6,14,11,10,15,19}},
    {{25,2}, {1,2,5,6,9,7,4,3,8,0,10,22,13,18,17,14,21,11,23,16,19,12,20,15}},
    {{25,3}, {2,1,13,14,6,9,10,18,5,17,21,22,0,19,3,20,23,4,11,16,7,8,15,12}},
    {{25,4}, {4,5,8,9,12,1,13,20,17,0,16,21,11,2,6,7,10,3,14,19,22,15,23,18}},
    {{31,3}, {1,11,21,13,16,28,6,23,3,26,8,18,4,0,14,12,22,10,2,20,24,5,9,17,15,29,27,7,19,25}},
    {{43,5}, {3,13,37,4,31,10,16,25,22,19,1,7,28,34,40,8,18,29,33,2,39,23,17,24,12,38,9,11,30,32,15,20,6,35,0,26,14,36,41,21,27,5}},
};
bool analytic(int q,int phi,int W) {
    int n=q-1;
    // L is an integer upper bound for theta*(1+(W-1)*sqrt(q)).
    ll lo=0,hi=1;while(hi*hi<q)hi*=2;while(hi-lo>1){ll mid=(lo+hi)/2;if(mid*mid>=q)hi=mid;else lo=mid;}ll root=hi;
    ll d=phi-1,L=(ll(phi)*(1+ll(W-1)*root)+n-1)/n;
    ll A=(n*(L+1))/(d+L), k=A-1;
    if(d<=L || d<=k)return false;
    return I(d-k)*(n-d)*(I(d)*d-I(L)*L)>I(L)*L*n*k;
}
void check_cycle(const vector<int>&cycle,const vector<char>&ok) {
    int n=ok.size();assert((int)cycle.size()==n);
    vector<char>seen(n);
    for(int i=0;i<n;i++){
        int x=cycle[i],y=cycle[(i+1)%n];
        assert(0<=x&&x<n&&0<=y&&y<n&&!seen[x]&&ok[(x+y)%n]);
        seen[x]=1;
    }
}
int main() {
    // At and above LIMIT, T=W*sqrt(q) <= 2phi/5 analytically.
    // These are the two exact scalar comparisons in its proof.
    const I m=LIMIT-1, P8=9699690, f8=1658880, P9=223092870, f9=36495360;
    assert(25*I(256)*256*(m+1)*P8*P8 <= 4*f8*f8*m*m);
    assert(50*I(512)*512*P9 <= 4*f9*f9);
    // Smallest-prime-factor sieve; exact prime-power classification.
    vector<int> spf(LIMIT+1);
    for(int p=2;p<=LIMIT;p++)if(!spf[p])
        for(int j=p;j<=LIMIT;j+=p)if(!spf[j])spf[j]=p;
    int residual=0,maxq=0,exceptions=0,explicit_used=0;
    ll shifts=0,adjacent=0,broader=0,fields=0;
    for(int q=8;q<=LIMIT;q++) {
        int p=spf[q],z=q;while(z%p==0)z/=p;
        if(z!=1)continue;
        fields++;int n=q-1;z=n;int phi=n,W=1;
        while(z>1){p=spf[z];phi=phi/p*(p-1);W*=2;while(z%p==0)z/=p;}
        if(analytic(q,phi,W))continue;
        residual++;maxq=q;shifts+=q;
        Field F(q);
        vector<char>prim(q),ok(n);
        for(int i=0;i<n;i++)if(gcd(i,n)==1)prim[F.ex[i]]=1;
        assert(count(prim.begin(),prim.end(),1)==phi);
        vector<int>D;
        for(int a=0;a<q;a++) {
            auto allowed=[&](int i){return prim[F.add(a,F.ex[i])];};
            bool yes=false;
            if(n%2==0){
                for(int i=1;i<n;i+=2)
                    if(allowed(i)&&allowed((i+2)%n)){yes=true;break;}
            } else {
                for(int i=0;i<n;i++)
                    if(allowed(i)&&allowed((i+1)%n)&&allowed((i+2)%n)){yes=true;break;}
            }
            if(yes){adjacent++;continue;}
            D.clear();
            for(int i=0;i<n;i++){ok[i]=allowed(i);if(ok[i])D.push_back(i);}
            if(n%2==0) {
                for(int s:D) {
                    if(s%2==1) {
                        for(int t:D)if(t%2==1&&gcd(abs(s-t),n)==2){yes=true;break;}
                    } else if(ok[(s+n/2)%n]) {
                        for(int t:D)if(gcd(abs(s-t),n)==1){yes=true;break;}
                    }
                    if(yes)break;
                }
            } else {
                for(int s:D) {
                    for(int t:D)if(gcd(abs(s-t),n)==1&&ok[(2*t-s+n)%n]){yes=true;break;}
                    if(yes)break;
                }
            }
            if(yes){broader++;continue;}
            if(q==11&&a==2) {
                // In the actual field, distinct vertices 2 and 9 have exactly
                // the same two legal neighbours 3 and 8.
                for(int x:{2,9}) {
                    vector<int>near;
                    for(int y=1;y<q;y++)if(x!=y&&prim[F.add(a,F.mul(x,y))])near.push_back(y);
                    assert((near==vector<int>{3,8}));
                }
                exceptions++;continue;
            }
            auto it=cycles.find({q,a});
            if(it==cycles.end()) {
                cerr<<"Unresolved "<<q<<" shift "<<a<<"\n";return 1;
            }
            check_cycle(it->second,ok);explicit_used++;
        }
    }
    assert(residual==141 && maxq==78541 && shifts==630915);
    assert(adjacent==630812 && broader==80 && explicit_used==22 && exceptions==1);
    assert(cycles.size()==size_t(explicit_used));
    cout<<"prime-power fields="<<fields<<" arithmetic residual="<<residual
        <<" largest residual="<<maxq<<" shifts="<<shifts<<"\n";
    cout<<"two-reflection adjacent="<<adjacent<<" general="<<broader
        <<" explicit cycles="<<explicit_used<<" unique exception=(11,2)\n";
}