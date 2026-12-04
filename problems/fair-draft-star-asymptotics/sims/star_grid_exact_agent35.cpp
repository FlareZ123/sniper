// Standalone exact certificate. g++ -O3 -std=c++17 star_grid_exact_agent35.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
struct Pattern {int l; vector<int> lo,hi,L,C;};
// Compute critical picks directly from the suffix maximum of the walk.
vector<int> critical(const vector<int>&w,int i,int j){
    int last=-1;for(int t=0;t<(int)w.size();++t)if(w[t]==j)last=t;
    int m=w.size();vector<int> H(m+1),J;
    for(int t=0;t<m;++t)H[t+1]=H[t]+(w[t]==j&&t!=last)-(w[t]==i);
    J=H;for(int t=m-1;t>=0;--t)J[t]=max(J[t],J[t+1]);
    vector<int> r;for(int t=0;t<m;++t){int d=J[t]-J[t+1];assert(0<=d&&d<=1);if(w[t]==i)r.push_back(d);else assert(d==0);}
    return r;
}
vector<Pattern> patterns(int k){
    vector<Pattern> out;
    for(int l=k-1;l<=k+1;++l){vector<int>w(k,0);w.insert(w.end(),l,1);
        do {Pattern p;p.l=l;p.L=critical(w,1,0);p.C=critical(w,0,1);int c=0;
            for(int x:w)if(x==0)++c;else{p.lo.push_back(c-1);p.hi.push_back(c);}
            out.push_back(p);
        } while(next_permutation(w.begin(),w.end()));
    }
    return out;
}
struct Check {
    int k,B;vector<vector<int>> W;vector<Pattern>P;vector<int> c;
    unordered_set<Mask> Q;
    long long configs=0,vectors=0,empty=0,absent=0,hard=0;
    Check(int k_,int B_,vector<vector<int>> W_):k(k_),B(B_),W(W_),P(patterns(k)),c(k){
        assert(B<=16&&k+1<=15);
        for(const auto&w:W){assert((int)w.size()==B&&accumulate(w.begin(),w.end(),0)==0);int a=0,m=0;for(int x:w){a+=abs(x);m=max(m,abs(x));}assert(a<=714&&m<=99);}
    }
    void leaves(const Pattern&p,int r,int prev,int cap,Mask mask){
        if(r==p.l){Q.insert(mask);return;}
        int a=max(prev,p.lo[r]<0?0:c[p.lo[r]]),b=p.hi[r]==k?B-1:c[p.hi[r]];
        if(p.L[r])b=min(b,cap);
        for(int x=a;x<=b;++x)leaves(p,r+1,x,cap-p.L[r]*x,mask+(Mask(1)<<(4*x)));
    }
    int dot(const vector<int>&w,Mask q)const{int s=0;for(int x=0;x<B;++x)s+=w[x]*int((q>>(4*x))&15);return s;}
    void centers(int r,int prev){
        if(r<k){for(int x=prev;x<B;++x){c[r]=x;centers(r+1,x);}return;}
        ++configs;Q.clear();
        for(const auto&p:P){int cost=0;for(int x=0;x<k;++x)cost+=p.C[x]*c[x];
            if(cost<=B*(k-p.l+1))leaves(p,0,0,B*(p.l-k+1),0);
        }
        vectors+=Q.size();if(Q.empty()){++empty;return;}
        Mask support=0;for(Mask q:Q)support|=q;
        for(int b=0;b<B;++b)if(((support>>(4*b))&15)==0){++absent;return;}
        ++hard;bool ok=false;
        for(const auto&w:W){bool good=true;for(Mask q:Q)if(dot(w,q)<=0){good=false;break;}if(good){ok=true;break;}}
        if(!ok){cerr<<"FAILED k="<<k<<" c=";for(int x:c)cerr<<x<<' ';cerr<<'\n';exit(1);}
    }
    void run(){centers(0,0);cout<<"PASS k="<<k<<" B="<<B<<" patterns="<<P.size()<<" configs="<<configs<<" vectors="<<vectors<<" empty="<<empty<<" absent="<<absent<<" separated="<<hard<<'\n';}
};
int main(){
    Check(4,16,{
        {24,24,24,24,24,24,2,-2,-5,-9,-13,-16,-20,-24,-27,-30},
        {1,1,1,1,1,9,9,9,2,0,-1,-3,-5,-7,-9,-9},
        {45,45,45,45,45,45,45,29,13,-3,-19,-35,-51,-67,-83,-99},
        {6,6,6,6,6,6,6,6,7,3,-1,-4,-8,-12,-16,-17},
        {11,11,11,11,11,11,11,14,9,3,-3,-9,-15,-20,-26,-30}
    }).run();
    Check(5,10,{{3,3,3,3,0,-1,-2,-3,-4,-2},{2,2,2,2,2,1,-1,-2,-3,-5},{1,1,1,1,1,1,0,-1,-2,-3}}).run();
    Check(6,6,{{1,1,1,0,-1,-2},{1,1,1,1,-1,-3}}).run();
    Check(7,6,{{1,1,1,0,-1,-2},{1,1,1,1,-1,-3}}).run();
}
