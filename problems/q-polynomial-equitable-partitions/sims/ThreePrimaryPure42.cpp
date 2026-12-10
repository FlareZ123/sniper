// Exact finite necessary-condition certificate for pure primitive W2, d=4,5.
// g++ -O3 -std=c++17 ThreePrimaryPure42.cpp -o pure42
// Usage: pure42 d exceptional terminal_unit_mask [p_rank_begin p_rank_end]
// d=4: exceptional=-1, masks 0..6. d=5: exceptional=0 or 2,
// masks 0 or 1<<exceptional. Intervals are half-open; default is all.
// No first witness outside the retained rank set is assumed absent.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Vec=array<int,3>;
struct State { int a,b,t; array<int,4> cost; };
// t=0 pure sheet 0, t=1 pure sheet 1, t=2 mixed earliest line,
// t=3 scalar (a=b). Costs: projection 0,1; pure containment 0,1.
struct Partition { array<int,6> c{}; int classes=0; };
struct Rank { int P,g,z,x,y; }; // max, terminal, coatom extra, two cross ranks
struct Choice {
    array<Partition,3> p;
    array<array<Mask,36>,3> signature{};
    bool refine[3][3]{};
};
int D;
vector<State> states;
vector<Partition> partitions;
vector<Choice> choices;
Mask all, le[4][8], ge[4][8], trace_compat[36];
int first(Mask m) { assert(m); return __builtin_ctzll(m); }
template<class Pred> Mask select(Mask m,Pred pred) {
    Mask r=0; while(m){ int i=first(m); m&=m-1; if(pred(states[i])) r|=1ULL<<i; }
    return r;
}
vector<Rank> ranks(bool unit_g,bool free_z) {
    vector<Rank> out;
    for(int P=1;P<=5;P++) for(int g=(D==5);g<=P;g++) if((g==P)==unit_g)
    for(int z=0;z<=(free_z?P-1:0);z++) {
        int bound=D==5?g:P;
        for(int x=0;x<bound;x++) for(int y=0;y<bound;y++) {
            int used=1|(1<<P)|(1<<g)|(1<<z)|(1<<x)|(1<<y);
            if(used==((2<<P)-1)) out.push_back({P,g,z,x,y});
        }
    }
    return out;
}
void init_states() {
    for(int a=1;a<=D;a++) for(int b=a;b<=D;b++) {
        if(a==b) states.push_back({a,b,3,{a,a,a,a}});
        else {
            states.push_back({a,b,0,{a,b,a,b}});
            states.push_back({a,b,1,{b,a,b,a}});
            if(b<=a+2) states.push_back({a,b,2,{a,a,b,b}});
        }
    }
    assert(states.size()<64); all=(1ULL<<states.size())-1;
    for(int f=0;f<4;f++) for(int h=0;h<=7;h++) for(size_t i=0;i<states.size();i++) {
        if(states[i].cost[f]<=h) le[f][h]|=1ULL<<i;
        if(states[i].cost[f]>=h) ge[f][h]|=1ULL<<i;
    }
    for(size_t i=0;i<states.size();i++) for(size_t j=0;j<states.size();j++) {
        auto a=states[i],b=states[j];
        // Equal actual trace is impossible for different grade pairs sharing a label.
        if((a.a==b.a && a.b==b.b) || (a.a!=b.a && a.a!=b.b && a.b!=b.a && a.b!=b.b))
            trace_compat[i]|=1ULL<<j;
    }
}
void gen_partitions(int i,Partition p) {
    if(i>D) { partitions.push_back(p); return; }
    for(int c=0;c<=p.classes;c++) { Partition q=p; q.c[i]=c; q.classes=max(q.classes,c+1); gen_partitions(i+1,q); }
}
bool refines(const Partition&a,const Partition&b) {
    for(int i=1;i<=D;i++) for(int j=1;j<i;j++) if(a.c[i]==a.c[j] && b.c[i]!=b.c[j]) return false;
    return true;
}
void init_choices(int e) {
    vector<Partition> pool[3];
    for(int k=0;k<3;k++) for(auto p:partitions) {
        if(p.classes<2) continue;
        if(k==2 && p.c[1]!=p.c[2]) continue; // pure first coatom missing r
        if(D==5 && (p.c[4]!=p.c[5] || ((p.c[3]!=p.c[4])!=(k==e)))) continue;
        pool[k].push_back(p);
    }
    for(auto p:pool[0]) for(auto q:pool[1]) for(auto r:pool[2]) {
        Choice c; c.p={p,q,r}; bool greatest=false;
        for(int i=0;i<3;i++) for(int j=0;j<3;j++) c.refine[i][j]=refines(c.p[i],c.p[j]);
        for(int i=0;i<3;i++) if(c.refine[0][i]&&c.refine[1][i]&&c.refine[2][i]) greatest=true;
        if(greatest) continue;
        if(D==4 && p.c[3]==p.c[4] && q.c[3]==q.c[4] && r.c[3]==r.c[4]) continue;
        for(int k=0;k<3;k++) for(size_t i=0;i<states.size();i++) {
            auto s=states[i]; int a=c.p[k].c[s.a],b=c.p[k].c[s.b];
            if(s.t==1) swap(a,b);
            Mask sig=1ULL<<(6*a+b);
            if(s.t==2) sig|=1ULL<<(6*b+a);
            c.signature[k][i]=sig;
        }
        choices.push_back(c);
    }
}
struct Spec { Vec P,g,A; array<Vec,3> C; int e,unitmask; };
struct Witness { Vec x; int sheet; bool pure; };
struct Grid {
    Spec s; int n;
    vector<Vec> cells;
    vector<Witness> w;
    vector<array<int,4>> upper;
    vector<int> lower1;
    vector<Mask> dom;
    vector<vector<vector<int>>> edges;
    vector<vector<int>> fibers[3];
    vector<pair<int,int>> trace_pairs[3][3];
    int id(Vec x) const { return (x[0]*(s.P[1]+1)+x[1])*(s.P[2]+1)+x[2]; }
    int units(Vec x) const { return (x[0]==s.P[0])+(x[1]==s.P[1])+(x[2]==s.P[2]); }
    int nonzero(Vec x) const { return (x[0]>0)+(x[1]>0)+(x[2]>0); }
    vector<int> sums(Vec x,Vec y) const {
        Vec l,h; for(int k=0;k<3;k++){ h[k]=max(x[k],y[k]); l[k]=x[k]==y[k]?0:h[k]; }
        vector<int> out;
        for(int i=l[0];i<=h[0];i++) for(int j=l[1];j<=h[1];j++) for(int k=l[2];k<=h[2];k++) out.push_back(id({i,j,k}));
        return out;
    }
    Grid(Spec spec):s(spec) {
        n=(s.P[0]+1)*(s.P[1]+1)*(s.P[2]+1);
        if(D==4) w.push_back({s.A,0,true});
        for(auto c:s.C) w.push_back({c,1,false});
        for(int i=0;i<=s.P[0];i++) for(int j=0;j<=s.P[1];j++) for(int k=0;k<=s.P[2];k++) cells.push_back({i,j,k});
        upper.resize(n); lower1.assign(n,1); dom.assign(n,all);
        edges.resize(n);
        for(int i=0;i<n;i++) for(auto a:w) edges[i].push_back(sums(cells[i],a.x));
        for(int i=0;i<n;i++) for(int p=0;p<3;p++) if(cells[i][p]==0) {
            vector<int> f; Vec x=cells[i];
            for(int k=0;k<=s.P[p];k++) { x[p]=k; int v=id(x); if(v) f.push_back(v); }
            if(f.size()>1) fibers[p].push_back(f); // principal block omitted
        }
        for(int i=1;i<n;i++) for(int p=0;p<3;p++) if(cells[i][p]==s.P[p])
            for(int q=0;q<3;q++) if(q!=p && cells[i][q]==0) {
                Vec x=cells[i]; for(int k=1;k<=s.P[q];k++) { x[q]=k; trace_pairs[p][q].push_back({i,id(x)}); }
            }
    }
    void bounds() {
        for(int i=0;i<n;i++) {
            Vec x=cells[i]; int u=units(x),nz=nonzero(x);
            upper[i]={4,min(D,6-u),4,min(D,6-u)};
            if(nz<=2) upper[i][1]=upper[i][3]=4; // coordinate-zero planes
            if(nz==1) upper[i]={2,2,3,3}; // primary axes
            if(u>=2) {upper[i][0]=upper[i][2]=3; upper[i][1]=upper[i][3]=min(upper[i][1],4);}
            if(u==3) upper[i]={2,3,2,3};
            if(D==5 && u>0 && !(s.unitmask==(1<<s.e) && u==1 && x[s.e]==s.P[s.e])) upper[i][1]=upper[i][3]=4;
        }
        upper[0]={0,0,2,2};
        for(auto a:w) {int f=a.sheet,v=id(a.x); upper[v][f]=1; upper[v][f+2]=min(upper[v][f+2],a.pure?1:2);}
        bool changed=true;
        while(changed) {
            changed=false;
            for(int i=0;i<n;i++) for(size_t j=0;j<w.size();j++) {
                int f=w[j].sheet;
                for(int v:edges[i][j]) {
                    for(int h:{f,f+2}) if(upper[v][h]>upper[i][h]+1) {upper[v][h]=upper[i][h]+1;changed=true;}
                    if(w[j].pure && upper[v][f+2]>upper[i][f]+1) {upper[v][f+2]=upper[i][f]+1;changed=true;}
                }
            }
            for(int i=1;i<n;i++) for(int f=0;f<2;f++) {
                auto&u=upper[i]; int b=min({u[f+2],u[f]+2,max(u[f],u[3-f])});
                if(b<u[f+2]) {u[f+2]=b; changed=true;}
            }
        }
        if(D==5) {
            int t=id(s.g); lower1[t]=5; queue<int> q; q.push(t);
            while(!q.empty()) {int i=q.front();q.pop();if(lower1[i]<=1)continue;
                for(size_t j=0;j<w.size();j++) for(int v:edges[i][j])
                    if(lower1[v]<lower1[i]-1) {lower1[v]=lower1[i]-1;q.push(v);}
            }
        }
        for(int i=1;i<n;i++) {
            int u=units(cells[i]); Mask m=all;
            for(int f=0;f<4;f++) m&=le[f][upper[i][f]];
            m&=ge[1][lower1[i]];
            dom[i]=select(m,[&](const State&a){
                if(u && a.a==1 && a.t==2 && a.b!=2) return false;
                if(u==2 && a.a==1 && a.t!=0) return false;
                if(u==3) return a.a==2 && a.b==3 && a.t==0;
                return true;
            });
        }
        for(auto a:w) {
            int v=id(a.x); dom[v]&=le[a.sheet][1];
            if(a.pure) dom[v]=select(dom[v],[](const State&t){return t.a==1&&t.t==0;});
        }
        if(D==4) dom[id(s.g)]=select(dom[id(s.g)],[](const State&t){return t.b==4;});
        else {
            dom[id(s.g)]&=ge[1][5];
            auto diagonal1=[&](Vec x,int b){int v=id(x);dom[v]&=le[1][b]&ge[1][b];dom[v]=select(dom[v],[](const State&t){return t.t!=2;});};
            if(s.unitmask==0) {
                for(int m=1;m<7;m++) {Vec x=s.g;int j=0;for(int k=0;k<3;k++)if((m>>k)&1){x[k]=s.P[k];j++;}
                    int b=j==1?4:(((m>>s.e)&1)?4:3); diagonal1(x,b);}
            } else {
                Vec x=s.g; x[s.e]=0; diagonal1(x,4);
                for(int k=0;k<3;k++) if(k!=s.e) {x=s.g;x[k]=s.P[k];diagonal1(x,4);}
            }
        }
    }
};
Mask union_signature(Mask m,const array<Mask,36>& sig) {
    Mask r=0; while(m){int i=first(m);m&=m-1;r|=sig[i];}return r;
}
bool propagate(const Grid&g,const Choice&c,vector<Mask>&dom,bool strong) {
    for(int i=1;i<g.n;i++) if(!dom[i]) return false;
    bool changed=true;
    while(changed) {
        changed=false;
        for(int p=0;p<3;p++) for(auto&f:g.fibers[p]) {
            Mask common=~0ULL; for(int v:f) common&=union_signature(dom[v],c.signature[p]);
            if(!common) return false;
            for(int v:f) {Mask m=dom[v],keep=0;while(m){int i=first(m);m&=m-1;if(c.signature[p][i]&common)keep|=1ULL<<i;}
                if(keep!=dom[v]){dom[v]=keep;changed=true;}}
        }
        for(int p=0;p<3;p++) for(int q=0;q<3;q++) if(p!=q && c.refine[q][p])
            for(auto [a,b]:g.trace_pairs[p][q]) {
                Mask keep=0,other=0,m=dom[a]; while(m){int i=first(m);m&=m-1;Mask z=trace_compat[i]&dom[b];if(z){keep|=1ULL<<i;other|=z;}}
                if(!keep) return false;
                if(dom[a]!=keep||dom[b]!=other){dom[a]=keep;dom[b]=other;changed=true;}
            }
        if(strong) for(int v=1;v<g.n;v++) for(size_t j=0;j<g.w.size();j++) {
            int f=g.w[j].sheet; Mask d=dom[v]; int lp=7,hp=0,lu=7,hu=0;
            while(d){int i=first(d);d&=d-1;int p=states[i].cost[f],u=states[i].cost[f+2];lp=min(lp,p);hp=max(hp,p);lu=min(lu,u);hu=max(hu,u);}
            Mask m=le[f][min(D,hp+1)]&ge[f][max(1,lp-1)]&le[f+2][min(D,hu+1)]&ge[f+2][max(1,lu-1)];
            for(int k:g.edges[v][j]) if(k) {Mask t=dom[k]&m;if(!t)return false;if(t!=dom[k]){dom[k]=t;changed=true;}}
        }
    }
    return true;
}
uint64_t specs=0,initial=0,tests=0,weak=0,survivors=0;
void check(Spec s) {
    specs++; Grid g(s);g.bounds();for(int i=1;i<g.n;i++)if(!g.dom[i])return;initial++;
    for(const auto&c:choices){tests++;auto dom=g.dom;if(!propagate(g,c,dom,false))continue;weak++;if(propagate(g,c,dom,true))survivors++;}
}
int main(int argc,char**argv) {
    if(argc!=4&&argc!=6){cerr<<"Usage: pure42 d exceptional terminal_unit_mask [p_begin p_end]\n";return 2;}
    D=atoi(argv[1]);int e=atoi(argv[2]),m=atoi(argv[3]);
    if(!((D==4&&e==-1&&m>=0&&m<7)||(D==5&&(e==0||e==2)&&(m==0||m==(1<<e)))))return 2;
    init_states();gen_partitions(1,Partition{});init_choices(e);
    array<vector<Rank>,3> rr;for(int k=0;k<3;k++)rr[k]=ranks((m>>k)&1,D==4&&k==2);
    int lo=argc==6?atoi(argv[4]):0,hi=argc==6?atoi(argv[5]):(int)rr[0].size();
    if(lo<0||hi<lo||hi>(int)rr[0].size())return 2;
    for(int ip=lo;ip<hi;ip++)for(auto q:rr[1])for(auto r:rr[2]) {
        auto p=rr[0][ip]; Spec s; s.P={p.P,q.P,r.P};s.g={p.g,q.g,r.g};s.A={p.P,q.P,r.z};
        s.C={Vec{p.P,q.x,r.x},Vec{p.x,q.P,r.y},Vec{p.y,q.y,r.P}};s.e=e;s.unitmask=m;
        if((s.g[0]>0)+(s.g[1]>0)+(s.g[2]>0)>=2)check(s);
    }
    cout<<"d="<<D<<" e="<<e<<" mask="<<m<<" chunk="<<lo<<","<<hi<<" choices="<<choices.size()<<" specs="<<specs<<" initial="<<initial<<" tests="<<tests<<" weak="<<weak<<" survivors="<<survivors<<"\n";
    return survivors?1:0;
}
