// Exact rational-weight discrete leaf-PA growth. Diagnostic, not proof premise.
// g++ -O3 -std=c++17 check_leaf_extrema66.cpp -o check_leaf_extrema66
// ./check_leaf_extrema66 N trials a_numerator a_denominator leaf_threshold degree_minus_one_threshold seed
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
struct Fenwick {
    vector<int64_t> t;
    explicit Fenwick(int n):t(n+1,0){}
    void add(int i,int64_t w){for(++i;i<(int)t.size();i+=i&-i)t[i]+=w;}
    int select(int64_t r)const {int i=0,b=1;while(b*2<(int)t.size())b*=2;for(;b;b/=2){int j=i+b;if(j<(int)t.size()&&t[j]<=r){r-=t[j];i=j;}}return i;}
};
int main(int argc,char**argv){
    if(argc!=8){cerr<<"N trials a_num a_den leaf_threshold degree_minus_one_threshold seed\n";return 2;}
    const int N=atoi(argv[1]), trials=atoi(argv[2]), A=atoi(argv[3]), D=atoi(argv[4]);
    const int kl=atoi(argv[5]), kb=atoi(argv[6]); const uint64_t seed=strtoull(argv[7],nullptr,10);
    if(N<3||trials<1||A<1||D<1||kl<1||kb<1)return 2;
    mt19937_64 rng(seed);
    long double sl=0,sl2=0,sb=0,sb2=0,slb=0,smaxl=0,smaxb=0;
    int zL=0,zB=0,zBoth=0; long long same=0;
    for(int rep=0;rep<trials;rep++){
        Fenwick f(N); vector<int> par(N,-1),l(N,0),deg(N,1);
        par[0]=par[2]=1; l[1]=2; deg[1]=2; int J=2;
        for(int i=0;i<3;i++)f.add(i,A+D*l[i]);
        for(int n=3;n<N;n++){
            int64_t total=int64_t(A)*n+int64_t(D)*J;
            int v=f.select(uniform_int_distribution<int64_t>(0,total-1)(rng));assert(v>=0&&v<n);
            if(deg[v]==1){int u=par[v];assert(u>=0&&l[u]>0);--l[u];f.add(u,-D);}
            else ++J;
            ++deg[v];++l[v];f.add(v,D);par[n]=v;f.add(n,A);
        }
        int nL=0,nB=0,maxl=-1,maxb=-1,leadl=-1,leadb=-1,sumL=0,countJ=0;
        for(int i=0;i<N;i++){
            sumL+=l[i];countJ+=deg[i]==1;assert(l[i]<=deg[i]);
            nL+=l[i]>=kl;nB+=deg[i]-1>=kb;
            if(l[i]>maxl){maxl=l[i];leadl=i;}
            if(deg[i]-1>maxb){maxb=deg[i]-1;leadb=i;}
        }
        assert(sumL==J&&countJ==J);
        sl+=nL;sl2+=int64_t(nL)*nL;sb+=nB;sb2+=int64_t(nB)*nB;slb+=int64_t(nL)*nB;
        zL+=nL==0;zB+=nB==0;zBoth+=(nL==0&&nB==0);smaxl+=maxl;smaxb+=maxb;same+=leadl==leadb;
    }
    auto f=[&](long double x){return double(x/trials);};
    cout<<"N="<<N<<" trials="<<trials<<" a="<<A<<"/"<<D<<" kL="<<kl<<" kB="<<kb<<" seed="<<seed<<"\n";
    cout<<"leaf mean="<<f(sl)<<" var="<<f(sl2)-f(sl)*f(sl)<<" P0="<<f(zL)<<" max_mean="<<f(smaxl)<<"\n";
    cout<<"degree-1 mean="<<f(sb)<<" var="<<f(sb2)-f(sb)*f(sb)<<" P0="<<f(zB)<<" max_mean="<<f(smaxb)<<"\n";
    cout<<"cov="<<f(slb)-f(sl)*f(sb)<<" P00="<<f(zBoth)<<" same_leader_fraction="<<f(same)<<"\n";
}
