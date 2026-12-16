// Independent exact rooted-tree DP. Checks the explicit formula and tie ranges.
// g++ -O3 -std=c++17 sigma_tree_dp.cpp -o dp && ./dp 17
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
const ll NEG=-(1LL<<55);
struct V {ll w=NEG; int hlo=0,hhi=0,ilo=0,ihi=0;};
V add(V a,V b,ll w=0){
    if(a.w==NEG || b.w==NEG)return {};
    return {a.w+b.w+w,a.hlo+b.hlo,a.hhi+b.hhi,a.ilo+b.ilo,a.ihi+b.ihi};
}
void upd(V& a,V b){
    if(b.w==NEG)return;
    if(b.w>a.w)a=b;
    else if(b.w==a.w){a.hlo=min(a.hlo,b.hlo);a.hhi=max(a.hhi,b.hhi);
        a.ilo=min(a.ilo,b.ilo);a.ihi=max(a.ihi,b.ihi);}
}
V formula(int D,int n){
    ll A=D-2,q=(n-1)/D,j=(n-1)%D,L=A*((A+1)*(A+1)+2*A),M=q*L+4*D-6;
    V v={M-2*A*(q==1 && j>0),int(q),int(q),0,0};
    if(j)for(ll d=3;d<=min<ll>(D-1,q+j);d++){
        ll a=d-2,b=max(0LL,d-j),t=min(q,d);
        upd(v,{M+a*((a+1)*(a+1)+2*A*(1-b))-2*(A-a)*(d-t),int(q),int(q),1,1});
    }
    if(j>=D-q)upd(v,{M+L-2*(D-j)*A*A,int(q+1),int(q+1),0,0});
    return v;
}
int main(int argc,char**argv){
    int maxD=argc>1?atoi(argv[1]):17,minD=argc>2?atoi(argv[2]):6;
    int total=0;
    for(int D=minD;D<=maxD;D++){
        int N=D*(D-1);vector<vector<V>> f(D+1,vector<V>(N+1)),b=f;
        vector<vector<vector<V>>> g(D+1,vector<vector<V>>(D+1,vector<V>(N+1)));
        for(int d=1;d<=D;d++)g[d][0][0]={0,0,0,0,0};
        for(int s=1;s<=N;s++){
            for(int d=1;d<=D;d++){
                auto a=g[d][d-1][s-1];
                if(a.w!=NEG){a.hlo+=d==D;a.hhi+=d==D;
                    a.ilo+=d>2&&d<D;a.ihi+=d>2&&d<D;}
                f[d][s]=a;
            }
            for(int d=1;d<=D;d++)for(int e=1;e<=D;e++)
                upd(b[d][s],add(f[e][s],{0,0,0,0,0},(d-e)*(d-e)));
            for(int d=2;d<=D;d++)for(int k=1;k<=d && k<=s;k++)
                for(int z=1;z<=s-k+1;z++)upd(g[d][k][s],add(g[d][k-1][s-z],b[d][z]));
            if(s>=D+1){
                auto x=g[D][D][s-1];x.hlo++;x.hhi++;
                auto y=formula(D,s);
                assert(x.w==y.w && x.hlo==y.hlo && x.hhi==y.hhi && x.ilo==y.ilo && x.ihi==y.ihi);
                total++;
            }
        }
        cout<<"D="<<D<<": "<<N-D<<" exact values and all-tie hub/intermediate ranges agree\n";
    }
    cout<<total<<" parameter pairs checked\n";
}
