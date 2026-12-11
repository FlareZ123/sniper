#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;
using V=vector<int>;
struct Result { V h; int P; bool dec; };
// Exact recurrence; stop only at a positive L-consecutive translation block.
Result hilbert(V g) {
    sort(g.begin(),g.end()); int m=g.front(), L=g.back(); V f{1}; int run=0;
    for(int n=1;n<100000;++n) {
        int s=0; for(int a:g) if(n>=a && f[n-a]>0) s=max(s,f[n-a]+1);
        f.push_back(s);
        run=(n>=m && f[n-m]>0 && s==f[n-m]+1) ? run+1 : 0;
        if(run!=L) continue;
        int P=n-m-L+1; assert(P>=0 && L>=m);
        for(int i=P;i<P+m;++i) assert(f[i]>0);
        for(int i=P;i<P+L;++i) assert(f[i+m]==f[i]+1);
        V h(1,0), tails;
        auto grow=[&](int j){ if(j>=int(h.size())) h.resize(j+1); };
        for(int i=0;i<P;++i) if(f[i]) { grow(f[i]-1); ++h[f[i]-1]; }
        for(int i=P;i<P+m;++i) { grow(f[i]-1); tails.push_back(f[i]-1); }
        grow(int(h.size()));
        for(int j:tails) for(int k=j;k<int(h.size());++k) ++h[k];
        assert(h.back()==m);
        while(h.size()>1 && h.back()==h[h.size()-2]) h.pop_back();
        bool dec=!is_sorted(h.begin(),h.end()); return {h,P,dec};
    }
    throw runtime_error("No certified tail within emergency bound");
}
void print(const V& g,const Result& r) {
    for(int a:g) cout<<a<<","; cout<<" P="<<r.P<<" H=";
    for(int h:r.h) cout<<h<<","; cout<<"\n";
}
struct Census {
    int e, bound, best; long long bases=0, extensions=0, bad=0, below=0;
    void check(const V& g) {
        int m=g.front(), gd=0; for(int a:g) gd=gcd(gd,a);
        if(gd!=1) return; ++bases;
        set<int> ps;
        for(int a:g) for(int b:g) if(gcd(a+b,3)==1 && min(a+b,3*m)<=bound) ps.insert(a+b);
        bool tested=false, monotone=false;
        for(int p:ps) {
            V t; t.push_back(p); for(int a:g) t.push_back(3*a);
            sort(t.begin(),t.end());
            Result r=hilbert(t); ++extensions; if(!r.dec) continue;
            if(!tested) { monotone=!hilbert(g).dec; tested=true; }
            if(!monotone) continue;
            ++bad; int mm=min(p,3*m); best=min(best,mm); below+=(mm<bound);
            cout<<"WITNESS e="<<e<<" p="<<p<<" m="<<mm<<" "; print(g,hilbert(g)); print(t,r);
        }
    }
    void rec(V& g,int m,int a) {
        if(int(g.size())==e) {check(g);return;}
        for(int i=a;i<2*m;++i){g.push_back(i);rec(g,m,i+1);g.pop_back();}
    }
    void run() {
        for(int m=e;m<=bound/2;++m){V g{m};rec(g,m,m+1);}
        cout<<"DONE e="<<e<<" bound="<<bound<<" bases="<<bases<<" extensions="<<extensions
            <<" witnesses="<<bad<<" below="<<below<<" best="<<(bad?best:-1)<<"\n";
    }
};
int main(int argc,char**argv) {
    V a{18,19,29,30,32,34},t{50,54,57,87,90,96,102};
    V a0{40,41,64,67,72,75},t0{113,120,123,192,201,216,225};
    Result A=hilbert(a),T=hilbert(t),A0=hilbert(a0),T0=hilbert(t0);
    assert(A.h==V({1,6,17,17,17,17,17,17,17,17,18}));
    assert(T.h==V({1,7,23,35,44,43,47,49,50}));
    V h0{1,6,18,30,36,38};h0.insert(h0.end(),17,39);h0.push_back(40);
    assert(A0.h==h0);assert(T0.h==V({1,7,24,50,76,94,101,104,103,106,109,112,113}));
    print(a,A);print(t,T);print(a0,A0);print(t0,T0);
    int first=argc>1?stoi(argv[1]):2,last=argc>2?stoi(argv[2]):8;
    for(int e=first;e<=last;++e){Census c{e,50,50};c.run();}
}
