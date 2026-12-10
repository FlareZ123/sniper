// Exact finite remainder after analytic high-quotient, sparse and comparable bounds.
// g++ -O3 -std=c++17 primitive_even_semiprime83.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int mod(int x,int n){x%=n;return x<0?x+n:x;}
bool prime(int x){if(x<2)return false;for(int a=2;a*a<=x;++a)if(x%a==0)return false;return true;}
// Unit-in-odd-modulus marginal for all targets, using interval additions after scaling by 1/2.
vector<int> counts(int d,int e,int k,int delta,int eps,int u){
    vector<int> diff(d+1,0),ret(d); int uniform=0,inv2=(d+1)/2;
    for(int r=1;r<=k;++r){
        if(r%d==0||r%e==0)continue;
        int a=mod(delta-r*eps,2),L=k-r;
        if(a>L)continue;
        int h=(L-a)/2+1;
        uniform+=h/d; h%=d;
        int b=mod(mod(r*u+a,d)*inv2,d);
        if(!h)continue;
        if(b+h<=d){++diff[b];--diff[b+h];}
        else{++diff[b];--diff[d];++diff[0];--diff[b+h-d];}
    }
    int z=uniform;for(int t=0;t<d;++t){z+=diff[t];ret[(2*t)%d]=z;}
    return ret;
}
int literal_count(int d,int e,int k,int delta,int eps,int u,int T){
    int z=0; for(int r=1;r<=k;++r)if(r%d&&r%e){
        int i=mod(T-r*u,d);if((i&1)!=mod(delta-r*eps,2))i+=d;
        if(i<=k-r)z+=(k-r-i)/(2*d)+1;
    }return z;
}
vector<int> targets(int d,int e,int k,int delta,long long &checks){
    vector<int> good(d);iota(good.begin(),good.end(),0);
    for(int eps=0;eps<2 && !good.empty();++eps){
        int ref=1-eps;auto a=counts(d,e,k,delta,eps,ref);
        vector<int> order{2,d-1,3,d-2,4,d-3};for(int u=0;u<d;++u)order.push_back(u);
        vector<bool> seen(d,false);seen[eps]=seen[ref]=true;
        for(int u:order){if(u<0||u>=d||seen[u])continue;seen[u]=true;
            auto b=counts(d,e,k,delta,eps,u);
            // An independent deterministic literal count checks one rotating target in each comparison.
            int T=(k+delta+eps+u)%d;
            assert(b[T]==literal_count(d,e,k,delta,eps,u,T));++checks;
            good.erase(remove_if(good.begin(),good.end(),[&](int t){return mod(b[t]-a[t],e)!=0;}),good.end());
            if(good.empty())break;
        }
    }
    return good;
}
int main(){
    long long orders=0,sizes=0,parities=0,first=0,pairs=0,checks=0;
    vector<int> ps;for(int a=3;a<=214;++a)if(prime(a))ps.push_back(a);
    for(int d:ps)for(int e:ps)if(d<e){
        bool used=false;int maxk=d*e-3;
        if(e>=71)maxk=min(maxk,4*d);
        for(int k=max(4,d+1);k<=maxk;k+=2){
            if(e>=71){
                if(k<e){if(d>=11||e>8*d)continue;}
                else if(k>=216)continue;
            }
            used=true;++sizes;
            for(int delta=0;delta<2;++delta){
                ++parities;
                auto A=targets(d,e,k,delta,checks);if(A.empty())continue;
                first+=A.size();
                auto B=targets(e,d,k,delta,checks);if(B.empty())continue;
                pairs+=(long long)A.size()*B.size();
            }
        }
        if(used)++orders;
    }
    cout<<"orders "<<orders<<" sizes "<<sizes<<" parity profiles "<<parities<<" first marginal targets "<<first<<" combined targets "<<pairs<<" direct checks "<<checks<<'\n';
    assert(pairs==0);
}
