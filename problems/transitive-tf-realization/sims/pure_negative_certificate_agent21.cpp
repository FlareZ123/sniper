// Exact verifier for 917 fixed witness indices. Compile without -DNDEBUG.
#include <bits/stdc++.h>
using namespace std;
int refine(int N,const vector<vector<int>>&adj){
    vector<int> c(2*N),d(2*N); fill(c.begin()+1,c.begin()+N,1);c[0]=2;int nc=3;
    while(nc<2*N){int nd=0;
        map<pair<int,vector<int>>,int> dict;
        for(int x=0;x<2*N;x++){
            vector<int> a;for(int y:adj[x])a.push_back(c[y]);sort(a.begin(),a.end());
            auto [it,neww]=dict.emplace(make_pair(c[x],move(a)),nd);nd+=neww;d[x]=it->second;
        }
        if(nd<=nc)return nc;swap(c,d);nc=nd;
    }return nc;
}
vector<int> readv(){int n;cin>>n;vector<int> a(n);for(int&x:a)cin>>x;return a;}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int id,count_cases=0;
while(cin>>id){
assert(id==count_cases);count_cases++;
auto B=readv(),P=readv(),Q=readv(),beta=readv();int v,c,chosen;cin>>v>>c>>chosen;int b=1,p=1,q=1;for(int x:B)b*=x;for(int x:P)p*=x;for(int x:Q)q*=x;int a=b*p*q,N=2*a;
vector<int> ds=B;ds.insert(ds.end(),P.begin(),P.end());ds.insert(ds.end(),Q.begin(),Q.end());vector<vector<int>> pts(a,vector<int>(ds.size()));for(int x=0;x<a;x++){int y=x;for(int j=ds.size()-1;j>=0;j--){pts[x][j]=y%ds[j];y/=ds[j];}}
auto encode=[&](const vector<int>&x){int r=0;for(int i=0;i<(int)ds.size();i++)r=r*ds[i]+x[i];return r;};
vector<int> neg(a),al(a);vector<vector<int>> add(a,vector<int>(a));for(int x=0;x<a;x++){auto z=pts[x];for(int j=0;j<(int)ds.size();j++)z[j]=(ds[j]-z[j])%ds[j];neg[x]=encode(z);auto w=pts[x];int bb=beta[x/(p*q)];for(int j=B.size()-1;j>=0;j--){w[j]=bb%B[j];bb/=B[j];}for(int j=B.size()+P.size();j<(int)ds.size();j++)w[j]=z[j];al[x]=encode(w);for(int y=0;y<a;y++){for(int j=0;j<(int)ds.size();j++)z[j]=(pts[x][j]+pts[y][j])%ds[j];add[x][y]=encode(z);}}
v*=p*q;c*=p*q;
auto mul=[&](int x,int y){int i=x/a,j=y/a;int z=add[x%a][i?neg[y%a]:y%a];if(i&&j)z=add[z][c];return z+a*(i^j);};
auto inv=[&](int x){return x<a?neg[x]:a+add[x%a][c];};auto sig=[&](int x){return x<a?al[x]:a+add[al[x%a]][v];};
vector<int> forb(N);for(int x=0;x<N;x++)forb[mul(sig(x),inv(x))]=1;vector<vector<int>> orbit;for(int x=0;x<N;x++){int y=inv(sig(x));if(!forb[x]&&x<=y){assert(!forb[y]);orbit.push_back({x});if(y!=x)orbit.back().push_back(y);}}
vector<vector<int>> diff(N,vector<int>(N));for(int x=0;x<N;x++)for(int y=0;y<N;y++)diff[x][y]=mul(y,inv(x));
mt19937_64 rng(9234314ULL+id*173);vector<char>T(N);int no=orbit.size();
for(int trial=0;trial<=chosen;trial++){
    fill(T.begin(),T.end(),0);int pr[]={120000,200000,300000,400000,500000,600000,700000,800000,900000};int prr=pr[rng()%9];for(int k=0;k<no;k++)if(no<=17?((trial>>k)&1):((rng()%1000000)<prr))for(int x:orbit[k])T[x]=1;
}
for(int x=0;x<N;x++){assert(inv(sig(inv(sig(x))))==x);if(T[x]){assert(!forb[x]);assert(T[inv(sig(x))]);}}
vector<vector<int>> adj(2*N);for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(T[diff[x][y]]){adj[x].push_back(N+y);adj[N+y].push_back(x);}
assert(refine(N,adj)==2*N);cout<<id<<" verified "<<N<<" "<<count(T.begin(),T.end(),1)<<"\n";
}
assert(count_cases==(argc==2?stoi(argv[1]):917));
}
