#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;
constexpr int K=8,N=16,D=1430;
using I=int64_t;using Row=array<I,D>;using Sparse=vector<pair<int,I>>;
int ix[1<<N],ad[N],edges[K][2];
Sparse basis[D];int rankr,units,leaves;I maxabs=1;long long ops=0;
void setbasis(int i,Row &v){
    if(v[i]<0)for(int j=i;j<D;j++)v[j]=-v[j];
    auto&b=basis[i];if(b.empty())++rankr;else if(b[0].second==1)--units;
    b.clear();for(int j=i;j<D;j++)if(v[j]){b.emplace_back(j,v[j]);maxabs=max(maxabs,abs(v[j]));}
    if(v[i]==1)++units;
}
void submul(Row&v,const Sparse&b,I q){
    if(!q)return;
    ops+=b.size();
    for(auto [j,x]:b){
        __int128 z=(__int128)v[j]-(__int128)q*x;
        if(z>1000000000000000LL||z< -1000000000000000LL)throw runtime_error("coefficient cap");
        v[j]=(I)z;maxabs=max(maxabs,abs(v[j]));
    }
}
void insert(Row &v){
    for(int i=0;i<D;++i)if(v[i]){
        auto&b=basis[i];if(b.empty()){setbasis(i,v);return;}
        I p=b[0].second;submul(v,b,v[i]/p);
        while(v[i]){
            Sparse old=move(b); b.clear(); if(old[0].second==1)throw runtime_error("unit remainder");--rankr;
            setbasis(i,v);v.fill(0);for(auto [j,x]:old)v[j]=x;
            submul(v,b,v[i]/b[0].second);
        }
    }
}
void coeff(Row &v,int depth,int mask,int sign){
    if(depth==K){int i=ix[mask];if(i>=0)v[i]+=sign;return;}
    coeff(v,depth+1,mask|(1<<edges[depth][0]),sign);coeff(v,depth+1,mask|(1<<edges[depth][1]),-sign);
}
void dfs(int rem,int d){
    if(units==D)return;
    if(!rem){++leaves;Row r{};coeff(r,0,0,1);insert(r);return;}
    int a=__builtin_ctz(rem);int rr=rem^(1<<a),nbr=rr&ad[a];
    while(nbr&&units<D){int b=__builtin_ctz(nbr);nbr&=nbr-1;edges[d][0]=a;edges[d][1]=b;dfs(rr^(1<<b),d+1);}
}
int main(int argc,char**argv){
    fill(ix,ix+(1<<N),-1);int c=0;
    for(int m=0;m<(1<<N);++m)if(__builtin_popcount(m)==K){int bal=0;bool ok=true;for(int i=0;i<N;++i){bal+=(m>>i&1)?1:-1;if(bal<0){ok=false;break;}}if(ok)ix[m]=c++;}
    if(c!=D){cerr<<"coordinate mismatch "<<c<<"\n";return 1;}
    ifstream f(argv[1]);unsigned code;int cases=0,passed=0,maxLeaves=0;long long totalLeaves=0;I globalMax=0;auto t0=chrono::steady_clock::now();
    int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):10000;
    for(int caseidx=0;f>>code;++caseidx){if(caseidx<start)continue;if(caseidx>=end)break;int sig[K][K]{};int bit=0;for(int i=1;i<K;++i)for(int j=i+1;j<K;++j){sig[i][j]=sig[j][i]=code>>bit&1;++bit;}
        fill(ad,ad+N,0);for(int a=0;a<N;++a)for(int b=a+1;b<N;++b)if(a/2==b/2||((a+b)&1)==sig[a/2][b/2]){ad[a]|=1<<b;ad[b]|=1<<a;}
        for(auto&b:basis)b.clear();rankr=units=leaves=0;maxabs=1;ops=0;
        try{dfs((1<<N)-1,0);}catch(exception&e){cout<<"FAIL code="<<code<<" index="<<caseidx<<" "<<e.what()<<" rank="<<rankr<<" units="<<units<<" leaves="<<leaves<<" maxabs="<<maxabs<<"\n"<<flush;return 3;}
        ++cases;totalLeaves+=leaves;maxLeaves=max(maxLeaves,leaves);globalMax=max(globalMax,maxabs);
        cout<<"case "<<caseidx<<" code="<<code<<" rank="<<rankr<<" units="<<units<<" leaves="<<leaves<<" maxabs="<<maxabs<<" ops="<<ops<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n"<<flush;
        if(units!=D)return 2;++passed;
    }
    cout<<"PASS "<<passed<<"/"<<cases<<" integral full, total leaves "<<totalLeaves<<", max "<<maxLeaves<<", maxabs "<<globalMax<<", elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
}
