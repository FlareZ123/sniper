// Exact directed-cover relaxation, for 2 <= n <= 8.
// A NO result is a rigorous exclusion; YES only means the relaxation is feasible.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <tuple>
#include <utility>
#include <vector>
using namespace std;
using U = uint64_t;
constexpr int W = 12;
struct Bits {
    array<U,W> a{};
    void set(int i) { a[i/64] |= U(1) << (i%64); }
    void rem(int i) { a[i/64] &= ~(U(1) << (i%64)); }
    int count() const { int r=0; for(U x:a) r+=popcount(x); return r; }
    bool intersects(const Bits& b) const { for(int i=0;i<W;i++) if(a[i]&b.a[i]) return true; return false; }
    Bits operator&(const Bits& b) const { Bits r; for(int i=0;i<W;i++) r.a[i]=a[i]&b.a[i]; return r; }
    Bits operator|(const Bits& b) const { Bits r; for(int i=0;i<W;i++) r.a[i]=a[i]|b.a[i]; return r; }
    void minus(const Bits& b) { for(int i=0;i<W;i++) a[i]&=~b.a[i]; }
};
struct Seg { int i,j,d; U ends,mid; };
struct State { U lamps=0,mid=0,deg1=0,deg2=0; uint32_t d1=0,d2=0; Bits act; int m=0; };
struct Pattern { vector<int> edges; U mid; };
vector<Seg> E;
vector<pair<int,int>> directions={{0,1},{1,0}};
vector<Bits> conflict,bydir;
array<Bits,64> byend,bymid;
Bits interior;
int n,N,B,lookup[64][64],trans[8][64];
U ALL,BOUND;
uint64_t nodes=0,cap_prunes=0,lamp_prunes=0,yes_leaves=0;
int bit(U u) { return countr_zero(u); }
int direction(int dx,int dy) {
    pair<int,int> p{dx,dy}; auto it=find(directions.begin(),directions.end(),p);
    if(it!=directions.end()) return it-directions.begin();
    directions.push_back(p); return directions.size()-1;
}
void force(State& s,U mask) {
    mask&=~s.lamps;
    for(U q=mask;q;q&=q-1) s.act.minus(bymid[bit(q)]);
    s.lamps|=mask;
}
void select(State& s,int e) {
    auto z=E[e]; s.act.minus(conflict[e]);
    U new2=z.ends&s.deg1; s.deg2|=new2; s.deg1|=z.ends;
    for(U q=new2;q;q&=q-1) s.act.minus(byend[bit(q)]);
    if(s.d1>>z.d&1) { s.d2|=1u<<z.d; s.act.minus(bydir[z.d]); }
    else s.d1|=1u<<z.d;
    s.lamps|=z.ends; s.mid|=z.mid; ++s.m;
}
// All remaining interior points must be covered by active segments or be lamps.
bool dfs(State s) {
    ++nodes;
    if(s.lamps&s.mid) abort();
    if(s.m>B) return false;
    for(;;) {
        int left=B-popcount(s.lamps);
        if(left<0) { ++lamp_prunes; return false; }
        if(left<=1) {
            for(int j=0;j<W;j++) for(U q=s.act.a[j];q;q&=q-1) {
                int e=j*64+bit(q); if(popcount(E[e].ends&~s.lamps)>left) s.act.rem(e);
            }
        }
        U unknown=ALL&~(s.lamps|s.mid),forced=0;
        for(U q=unknown;q;q&=q-1) if(!s.act.intersects(bymid[bit(q)])) forced|=1ull<<bit(q);
        if(!forced) break;
        force(s,forced);
    }
    int left=B-popcount(s.lamps),need=N-B-popcount(s.mid);
    if(left<0) { ++lamp_prunes; return false; }
    if(need<=0) { ++yes_leaves; return true; } // all remaining points may be lamps
    if(s.m==B) return false;
    U unknown=ALL&~(s.lamps|s.mid);
    // Optimistic additional coverage: best one/two segments per unoriented slope,
    // then the best B-m of these. Overlap is deliberately ignored.
    int maxima[32][2]{};
    for(int j=0;j<W;j++) for(U q=s.act.a[j];q;q&=q-1) {
        auto z=E[j*64+bit(q)]; int v=popcount(z.mid&unknown);
        if(v>maxima[z.d][0]) { maxima[z.d][1]=maxima[z.d][0]; maxima[z.d][0]=v; }
        else if(v>maxima[z.d][1]) maxima[z.d][1]=v;
    }
    int hist[8]{};
    for(int d=0;d<(int)directions.size();d++) if(!(s.d2>>d&1)) {
        ++hist[maxima[d][0]]; if(!(s.d1>>d&1)) ++hist[maxima[d][1]];
    }
    int rem=B-s.m,cap=0;
    for(int v=n-2;v>0;v--) { int k=min(rem,hist[v]); cap+=k*v; rem-=k; }
    if(cap<need) { ++cap_prunes; return false; }
    // Branch on a point with fewest possible covering segments.
    int best=-1,bc=9999; Bits options;
    for(U q=unknown;q;q&=q-1) {
        int v=bit(q); Bits x=s.act&bymid[v]; int k=x.count();
        if(k<bc) { best=v;bc=k;options=x; if(k==1) break; }
    }
    if(best<0||bc<1) abort();
    vector<tuple<int,int,int>> cand;
    for(int j=0;j<W;j++) for(U q=options.a[j];q;q&=q-1) {
        int e=j*64+bit(q); cand.emplace_back(-popcount(E[e].mid&unknown),popcount(E[e].ends&~s.lamps),e);
    }
    sort(cand.begin(),cand.end());
    for(auto [coverage,new_lamps,e]:cand) {
        State t=s; select(t,e);
        if(dfs(t)) return true;
        s.act.rem(e); // later branches exclude earlier choices
    }
    if(left>0) { force(s,1ull<<best); if(dfs(s)) return true; }
    return false;
}
vector<Pattern> patterns(int d) {
    vector<int> es;
    for(int e=0;e<(int)E.size();e++) if(E[e].d==d&&(E[e].mid&BOUND)) es.push_back(e);
    vector<Pattern> p{{{},0}};
    for(int i=0;i<(int)es.size();i++) {
        int e=es[i]; p.push_back({{e},E[e].mid});
        for(int j=i+1;j<(int)es.size();j++) {
            int f=es[j];
            if((E[e].ends&E[f].mid)||(E[f].ends&E[e].mid)) continue;
            p.push_back({{e,f},E[e].mid|E[f].mid});
        }
    }
    return p;
}
bool canonical(vector<int> e) {
    sort(e.begin(),e.end());
    for(int k=1;k<8;k++) {
        vector<int> t;
        for(int i:e) {
            int a=trans[k][E[i].i],b=trans[k][E[i].j]; if(a>b) swap(a,b);
            t.push_back(lookup[a][b]);
        }
        sort(t.begin(),t.end()); if(t<e) return false;
    }
    return true;
}
int main(int argc,char** argv) {
    if(argc<3) return 2;
    n=atoi(argv[1]); B=atoi(argv[2]); bool all=argc>3&&string(argv[3])=="all";
    if(n<2||n>8||B<0||B>n*n) return 2;
    N=n*n; ALL=N==64?~0ull:(1ull<<N)-1;
    for(int i=0;i<N;i++) {
        int x=i/n,y=i%n; if(x==0||x==n-1||y==0||y==n-1) BOUND|=1ull<<i;
        for(int k=0;k<8;k++) {
            int a=x,b=y; if(k&1) swap(a,b); if(k&2) a=n-1-a; if(k&4) b=n-1-b;
            trans[k][i]=a*n+b;
        }
    }
    for(int i=0;i<N;i++) for(int j=i+1;j<N;j++) {
        int x=i/n,y=i%n,dx=j/n-x,dy=j%n-y,g=gcd(dx,dy); if(g<2) continue;
        int d=direction(dx/g,dy/g); U M=0;
        for(int k=1;k<g;k++) M|=1ull<<((x+k*dx/g)*n+y+k*dy/g);
        int e=E.size(); if(e>=64*W) abort();
        E.push_back({i,j,d,(1ull<<i)|(1ull<<j),M}); lookup[i][j]=e;
        byend[i].set(e); byend[j].set(e);
        for(U q=M;q;q&=q-1) bymid[bit(q)].set(e);
        if(!(M&BOUND)) interior.set(e);
    }
    if(directions.size()>32) abort();
    conflict.resize(E.size()); bydir.resize(directions.size());
    for(int e=0;e<(int)E.size();e++) {
        auto z=E[e]; bydir[z.d].set(e); conflict[e].set(e);
        for(U q=z.mid;q;q&=q-1) conflict[e]=conflict[e]|byend[bit(q)];
        for(U q=z.ends;q;q&=q-1) conflict[e]=conflict[e]|bymid[bit(q)];
    }
    auto H=patterns(0),V=patterns(1); uint64_t tried=0;
    auto start=chrono::steady_clock::now();
    for(const auto& h:H) for(const auto& v:V) {
        U M=h.mid|v.mid; if(popcount(BOUND&~M)>B) continue;
        vector<int> es=h.edges; es.insert(es.end(),v.edges.begin(),v.edges.end());
        if(!all&&!canonical(es)) continue;
        ++tried; State s; s.act=interior; s.lamps=BOUND&~M;
        for(int e:es) select(s,e);
        for(U q=s.lamps;q;q&=q-1) s.act.minus(bymid[bit(q)]);
        if(dfs(s)) {
            cout<<"YES_RELAXATION n="<<n<<" B="<<B<<" patterns="<<tried<<" nodes="<<nodes<<"\n";
            return 0;
        }
    }
    cout<<"NO n="<<n<<" B="<<B<<" long="<<E.size()<<" slopes="<<directions.size()
        <<" axis_patterns="<<H.size()<<","<<V.size()<<" patterns="<<tried<<" nodes="<<nodes
        <<" cap="<<cap_prunes<<" lamps="<<lamp_prunes<<" leaves="<<yes_leaves
        <<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
