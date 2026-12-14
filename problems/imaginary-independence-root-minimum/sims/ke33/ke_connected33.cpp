#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using u64=uint64_t;
long long choose2(int k){return k*(k-1LL)/2;}
long long colex(int k,int e){
    if(k==0){assert(e==0);return 1;}
    int l=1;
    while(l<k && choose2(l+1)<=e)++l;
    return (1LL<<l)+(1LL<<(e-choose2(l)))-1+k-l;
}
long long upper(int r,int m,int D){
    long long t=0;
    for(int k=0;k<=m;k++){
        int B=(m-k)*r+choose2(m)+k;
        int L=2*m-k+(r==m && k<m);
        if(L<=D && D<=B)t=max(t,colex(k,min<long long>(choose2(k),B-D)));
    }
    return t;
}
long long lower(int r,int m,int D){
    int e=D-m;
    if(r>m)return 1LL<<max(0,m-e);
    if(!e)return 1LL<<m;
    if(e==1)return 3LL<<(m-2);
    return 1LL<<max(0,m-e+1);
}
// fixed matching edges e_i--k_i; K independent; all other edges arbitrary
long long upper_connected(int r,int m,int D){
    long long t=0;
    for(int k=0;k<=m;k++){
        int B=(m-k)*r+choose2(m)+k;
        if(D>B)continue;
        if(r>m && k<m && D>=r+m-1)
            t=max(t,colex(k,min<long long>(choose2(k),B-D)));
        if(r==m){
            if(k==m && D>=2*m-1)t=max(t,colex(k,B-D));
            if(k>0 && k<m && D>=2*m)t=max(t,colex(k,min<long long>(choose2(k),B-D)));
            if(k==0 && D>=2*m+1)t=max(t,1LL);
        }
    }
    return t;
}
long long lower_connected(int r,int m,int D){
    if(r>m)return 1;
    if(D==2*m-1)return m+1;
    if(D==2*m)return 2;
    return 1;
}
void run(int r,int m){
    vector<pair<int,int>> es;
    // encoding each full choice by m-bit mask. Store forbidden assignments per edge.
    vector<u64> forbid;
    u64 all=(u64(1)<<(1<<m))-1;
    for(int i=0;i<m;i++)for(int j=0;j<r;j++)if(i!=j){
        u64 b=0;for(int z=0;z<(1<<m);z++)if((z>>i&1)&&(j>=m||!(z>>j&1)))b|=u64(1)<<z;
        es.push_back({i,r+j});forbid.push_back(b);
    }
    for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){
        u64 b=0;for(int z=0;z<(1<<m);z++)if((z>>i&1)&&(z>>j&1))b|=u64(1)<<z;
        es.push_back({i,j});forbid.push_back(b);
    }
    int M=es.size();vector<int> lo(M+1,1<<m),hi(M+1,0);
    uint64_t count=0,conCount=0;
    vector<int> clo(M+1,1<<m),chi(M+1,0);
    vector<unsigned> A(r);
    auto dfs=[&](auto&&self,int i,int e,u64 ok)->void{
        if(i==M){int t=__builtin_popcountll(ok);assert(t>0);lo[e]=min(lo[e],t);hi[e]=max(hi[e],t);count++;
            unsigned seen=1,old=0;
            while(seen!=old){old=seen;for(int j=0;j<r;j++)if(seen>>j&1)seen|=A[j];}
            if(seen==((1u<<r)-1)){clo[e]=min(clo[e],t);chi[e]=max(chi[e],t);conCount++;}
            return;}
        self(self,i+1,e,ok);
        int u=es[i].first,v=es[i].second;
        if(v>=r)v-=r;
        unsigned au=A[u],av=A[v];A[u]|=1u<<v;A[v]|=1u<<u;
        self(self,i+1,e+1,ok&~forbid[i]);A[u]=au;A[v]=av;
    };
    dfs(dfs,0,0,all);
    for(int e=0;e<=M;e++){
        if(lo[e]!=lower(r,m,m+e)||hi[e]!=upper(r,m,m+e)){
            cerr<<"FAIL "<<r<<' '<<m<<' '<<m+e<<' '<<lo[e]<<' '<<lower(r,m,m+e)<<' '<<hi[e]<<' '<<upper(r,m,m+e)<<'\n';exit(1);
        }
    }
    for(int e=0;e<=M;e++)if(chi[e] && m>0){
        if(clo[e]!=lower_connected(r,m,m+e)||chi[e]!=upper_connected(r,m,m+e)){
            cerr<<"CONNECTED FAIL "<<r<<' '<<m<<' '<<m+e<<' '<<clo[e]<<' '<<lower_connected(r,m,m+e)<<' '<<chi[e]<<' '<<upper_connected(r,m,m+e)<<'\n';exit(1);
        }
    }
    cout<<"PASS "<<r<<' '<<m<<' '<<count<<" connected "<<conCount<<'\n';
}
int main(){for(int r=1;r<=5;r++)for(int m=0;m<=min(r,4);m++)run(r,m);}
