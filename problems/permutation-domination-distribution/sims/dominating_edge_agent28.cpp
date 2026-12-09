#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Exact threshold algorithm: increase the top band when its leftmost
// position is not before all bottom-band positions; otherwise increase
// the bottom band when its rightmost position is not after all top-band positions.
bool threshold(const vector<int>& p){
    const int n=p.size(); if(n<2) return false;
    int lo=1, hi=n; int tmin=p[hi-1], tmax=tmin, bmin=p[lo-1],bmax=bmin;
    while(true){
        if(tmin<bmin&&tmax<bmax) return true;
        if(hi==lo+1) return false;
        if(tmin>bmin){--hi;tmin=min(tmin,p[hi-1]);tmax=max(tmax,p[hi-1]);}
        else{++lo;bmin=min(bmin,p[lo-1]);bmax=max(bmax,p[lo-1]);}
    }
}
int main(int argc,char**argv){
    int N=argc>1?stoi(argv[1]):10; uint64_t B=1,X=0,fact=1;
    for(int n=1;n<=N;++n){
        fact*=n;if(n>=3){auto b=B,x=X;B=(n-1)*b+x;X=b+(n-2)*x;}
        vector<int> p(n),pos(n),neigh(n);iota(p.begin(),p.end(),0);
        uint64_t noedge=0,no2=0,univ=0,checked=0,independent_pairs=0,adjacent_pairs=0;
        do{for(int i=0;i<n;++i){pos[p[i]]=i;neigh[i]=1<<i;}
            for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(pos[i]>pos[j]){neigh[i]|=1<<j;neigh[j]|=1<<i;}
            bool edge=false,pair=false,uni=false;int all=(1<<n)-1;
            for(int i=0;i<n;++i){uni|=neigh[i]==all;for(int j=i+1;j<n;++j)if((neigh[i]|neigh[j])==all){pair=true;edge|=pos[i]>pos[j];if(pos[i]>pos[j]) ++adjacent_pairs; else ++independent_pairs;}}
            assert(edge==threshold(pos)); noedge+=!edge;no2+=!pair&&!uni;univ+=uni;++checked;
        }while(next_permutation(p.begin(),p.end()));
        assert(checked==fact);if(n>=2)assert(noedge==B+X);
        cout<<n<<" permutations="<<checked<<" no_edge="<<noedge<<" gamma>2="<<no2<<" gamma=1="<<univ<<" B="<<B<<" X="<<X<<" indep_pairs="<<independent_pairs<<" adj_pairs="<<adjacent_pairs<<endl;
    }
}
