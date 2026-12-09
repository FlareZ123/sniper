// Exact certificate for the connected double-lift comparison theorem.
// g++ -std=c++20 -O3 trilobite_double_lift_agent14.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using E=pair<int,int>;
struct DSU {
    int p[26];
    DSU(){iota(p,p+26,0);}
    int f(int x){return p[x]==x?x:p[x]=f(p[x]);}
    bool u(int a,int b){a=f(a);b=f(b);if(a==b)return false;p[a]=b;return true;}
};
struct Tile { vector<E> es; array<int,14> a{}; array<int,12>b{}; };
// Base bipartition: A = p0,p1,p2,r0,r1,r2,middle hub;
// B = q0,q1,q2,near hub,far hub0,far hub1.
// Lift vertex 2*i+j denotes sheet j above base vertex i.
vector<E> base(){
    vector<E> e;
    for(int i=0;i<3;i++){
        e.push_back({i,i});e.push_back({i,3});e.push_back({3+i,i});
        e.push_back({3+i,4});e.push_back({3+i,5});e.push_back({6,i});
    }
    return e;
}
Tile build(int s){
    DSU d;int j=0;Tile t;
    for(auto [a,b]:base()){
        int x=d.u(a,7+b)?0:(s>>j++&1);
        for(int k=0;k<2;k++){
            int u=2*a+k,v=2*b+(k^x);
            t.es.push_back({u,v});t.a[u]|=1<<v;t.b[v]|=1<<u;
        }
    }
    assert(j==6 && t.es.size()==36);
    for(int i=0;i<14;i++)assert(popcount((unsigned)t.a[i])==(i<6?2:3));
    for(int i=0;i<12;i++)assert(popcount((unsigned)t.b[i])==3);
    DSU c;for(auto[u,v]:t.es)c.u(u,v+14);
    for(int i=0;i<26;i++)assert(c.f(i)==c.f(0));
    return t;
}
// All subsets with <=3 internal crossing edges are unions of components
// after deleting those crossing edges. The dummy indices -1,m,m+1 allow
// deletion of 0,1,2 or 3 actual edges. All tiles are bridgeless.
// A cyclic subset S with cut(S)+ports(S)<=3 remains separated by <=3
// edges under every assembly, so such tiles cannot occur in a cyclic4 graph.
struct CutResult { bool eligible=true; bool round4=true; unsigned bad=0; };
CutResult cuts(Tile &t){
    int m=t.es.size();CutResult result;
    for(int x=-1;x<m;x++)for(int y=x+1;y<=m;y++)for(int z=y+1;z<=m+1;z++){
        DSU d;
        for(int i=0;i<m;i++)if(i!=x&&i!=y&&i!=z){auto[u,v]=t.es[i];d.u(u,v+14);}
        array<unsigned,26> comps{};
        for(int i=0;i<26;i++)comps[d.f(i)]|=1u<<i;
        vector<unsigned> masks;for(unsigned r:comps)if(r)masks.push_back(r);
        if(masks.size()==1)continue;
        for(unsigned j=1;j+1<(1u<<masks.size());j++){
            unsigned S=0;for(unsigned i=0;i<masks.size();i++)if(j>>i&1)S|=masks[i];
            int ports=popcount(S&63u),bound=0;DSU e;bool cyc=false;
            for(auto[u,v]:t.es){bool a=S>>u&1,b=S>>(v+14)&1;
                if(a&&b)cyc|=!e.u(u,v+14);else if(a!=b)bound++;
            }
            if(bound>3)continue;
            assert(bound>=2);
            if(bound<min(ports,6-ports))result.round4=false;
            if(cyc&&bound+ports<=3){result.eligible=false;result.bad=S;}
        }
    }
    return result;
}
struct Result {
    array<array<int,64>,64>C{},D{};
    Result(){for(auto&r:C)r.fill(-1000);for(auto&r:D)r.fill(1000);}
};
// Enumerate every A-side mask. In a cycle selection a B-side vertex
// may be selected iff it has exactly two selected A-neighbours.
// In a dominating selection each B-side vertex must have >=1, and
// may be selected iff it has >=2. Enumerate all permitted B-submasks.
// Remaining A-side constraints determine required/forbidden exterior bits.
Result table(Tile&t){
    Result R;
    for(int a=0;a<1<<14;a++){
        int p=a&63,pa=popcount((unsigned)a),cb=0,db=0;bool dgood=true;
        for(int v=0;v<12;v++){
            int k=popcount((unsigned)(t.b[v]&a));
            if(k==2)cb|=1<<v;if(k>=2)db|=1<<v;if(k==0)dgood=false;
        }
        for(int b=cb;;b=(b-1)&cb){
            int w=pa+popcount((unsigned)b),req=0,forb=0;bool good=true;
            for(int x=a;x;x&=x-1){
                int v=countr_zero((unsigned)x),k=popcount((unsigned)(t.a[v]&b));
                if(v>=6){if(k!=2){good=false;break;}}
                else if(k==1)req|=1<<v;
                else if(k==2)forb|=1<<v;
                else{good=false;break;}
            }
            if(good){int free=63^(req|forb);
                for(int e=free;;e=(e-1)&free){R.C[p][e|req]=max(R.C[p][e|req],w);if(!e)break;}
            }
            if(!b)break;
        }
        if(dgood)for(int b=db;;b=(b-1)&db){
            int w=pa+popcount((unsigned)b),req=0;bool good=true;
            for(int v=0;v<14;v++){
                int k=popcount((unsigned)(t.a[v]&b)),x=a>>v&1,need=1+x-k;
                if(need<=0)continue;
                if(v>=6||need>1){good=false;break;}
                req|=1<<v;
            }
            if(good){int free=63^req;
                for(int e=free;;e=(e-1)&free){R.D[p][e|req]=min(R.D[p][e|req],w);if(!e)break;}
            }
            if(!b)break;
        }
    }
    return R;
}
int cycleSum(const Result&R){
    int sum=0,n=0;
    for(int q=0;q<64;q++)if(popcount((unsigned)q)==4){
        int g=-1000;
        for(int p=0;p<64;p++)if((p&q)==q)g=max(g,R.C[p][q]);
        assert(R.C[q][q]>-1000&&g>-1000);
        sum+=R.C[q][q]+g;n++;
    }
    assert(n==15);return sum; // divide by 30
}
int domWorst(const Result&R){
    int worst=-1000;
    array<int,3>perm={0,1,2};int n=0;
    // perm maps matching-color positions in sheet 0 to sheet 1.
    do{
        int sum=0;array<int,3>x={0,1,2};int m=0;
        do{
            array<int,3>y={perm[x[0]],perm[x[1]],perm[x[2]]};
            // x,y list ports carrying labels 11, mixed, 00 respectively.
            // Exactly one of the two mixed local ports is selected.
            for(int a=0;a<2;a++){
                int b=1-a;
                int p=(1<<(2*x[0]))|(1<<(2*y[0]+1)),e=p;
                if(a)p|=1<<(2*x[1]);else e|=1<<(2*x[1]);
                if(b)p|=1<<(2*y[1]+1);else e|=1<<(2*y[1]+1);
                assert(popcount((unsigned)p)==3&&popcount((unsigned)e)==3);
                assert(R.D[p][e]<1000);
                sum+=R.D[p][e];m++;
            }
        }while(next_permutation(x.begin(),x.end()));
        assert(m==12);worst=max(worst,sum);n++;
    }while(next_permutation(perm.begin(),perm.end()));
    assert(n==6);return worst; // divide by 12
}
int main(){
    int eligible=0,round4=0,ineligible=0,minGap=100000;
    vector<int> weak,bad;
    for(int s=1;s<64;s++){
        Tile t=build(s);auto cut=cuts(t);
        if(!cut.eligible){
            assert(cut.bad);bad.push_back(s);ineligible++;
            cout<<s<<" impossible cyclic4: internal cyclic shore mask "<<cut.bad<<'\n';continue;
        }
        eligible++;round4+=cut.round4;if(!cut.round4)weak.push_back(s);
        auto r=table(t);int C=cycleSum(r),D=domWorst(r);
        int margin=2*C-5*D; // 60*(C/30 - D/12)
        assert(margin>=12);minGap=min(minGap,margin);
        cout<<s<<" cycle sum="<<C<<" worst dom sum="<<D<<" margin*60="<<margin<<'\n';
    }
    assert(eligible==48&&round4==42&&ineligible==15&&minGap==12);
    assert((weak==vector<int>{1,2,8,9,16,18}));
    assert((bad==vector<int>{3,4,7,24,27,28,31,32,35,36,39,56,59,60,63}));
    cout<<"PASS: all 63 connected switching classes, 48 eligible, margin >= 1/5.\n";
}
