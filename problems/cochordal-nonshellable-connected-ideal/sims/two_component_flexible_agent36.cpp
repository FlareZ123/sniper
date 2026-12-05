// Exact diagnostic for the two-branch flexible deletion lemmas, Agent36, 2026-12-05.
// This finite test is independent of, and not a premise of, the analytic proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int MAXN=23;
struct Branch {
    int n;
    array<Mask,MAXN> g{};
    array<Mask,MAXN> attach{};
    bool path;
};
struct Graph {
    int n;
    array<Mask,MAXN> a{};
    void edge(int x,int y){a[x]|=Mask(1)<<y;a[y]|=Mask(1)<<x;}
    bool conn(Mask live) const {
        if(!live)return false;
        Mask seen=live&-live, todo=seen;
        while(todo){int x=__builtin_ctz(todo);todo&=todo-1;Mask b=a[x]&live&~seen;seen|=b;todo|=b;}
        return seen==live;
    }
};
int pop(Mask x){return __builtin_popcount(x);}
Mask bits(int n){return (Mask(1)<<n)-1;}
void add_branch(Graph& L, const Branch& b,int m,int off){
    for(int x=0;x<b.n;x++){
        L.a[off+x]|=b.g[x]<<off;
        for(int s=0;s<m;s++)if((b.attach[x]>>s)&1)L.edge(s,off+x);
    }
}
bool is_path(const Branch& b){
    int twice=0;
    for(int x=0;x<b.n;x++){int d=pop(b.g[x]);if(d>2)return false;twice+=d;}
    return twice==2*(b.n-1);
}
vector<Branch> branches(int m){
    vector<Branch> out;
    for(int n=1;n<=3;n++){
        vector<pair<int,int>> pairs;
        for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)pairs.emplace_back(x,y);
        for(Mask code=0;code<(Mask(1)<<pairs.size());code++){
            Graph g{n,{}};
            for(int i=0;i<(int)pairs.size();i++)if((code>>i)&1)g.edge(pairs[i].first,pairs[i].second);
            if(!g.conn(bits(n)))continue;
            Branch b{n,g.a,{},false};b.path=is_path(b);
            for(Mask ac=1;ac<(Mask(1)<<(m*n));ac++){
                for(int x=0;x<n;x++)b.attach[x]=(ac>>(m*x))&bits(m);
                out.push_back(b);
            }
        }
    }
    return out;
}
bool flexible(const Branch& b,int m){
    if(!b.path)return true;
    for(int x=0;x<b.n;x++)if(pop(b.g[x])==2&&b.attach[x])return true;
    for(int s=0;s<m;s++){int k=0;for(int x=0;x<b.n;x++)k+=((b.attach[x]>>s)&1);if(k>=2)return true;}
    return false;
}
struct Counts {
    uint64_t pairs=0,connected=0,nonpath=0,flex=0,single=0,pairgraph=0,safe=0,rigid=0;
};
void verify(int m,const Branch& A,const Branch& B,Counts& c,bool all_roots=true,mt19937_64* rng=nullptr){
    c.pairs++;
    Graph L{m+A.n+B.n,{}};add_branch(L,A,m,m);add_branch(L,B,m,m+A.n);
    Mask full=bits(L.n), H=full^bits(m),HA=bits(A.n)<<m, HB=bits(B.n)<<(m+A.n);
    if(!L.conn(full))return;
    c.connected++;
    // Independently check the exact two-terminal rigidity criterion on each crossing branch.
    if(m==2){
        for(Mask J:{HA,HB}){
            Mask sub=J|3u;
            if(!L.conn(sub))continue;
            Mask W=0;
            for(Mask todo=J;todo;todo&=todo-1){Mask u=todo&-todo;if(L.conn(sub^u))W|=u;}
            c.safe++;
            bool rigid=true;
            for(int v=0;v<L.n;v++)if((sub>>v)&1){int d=pop(L.a[v]&sub);if(d!=(v<2?1:2))rigid=false;}
            assert((W==0)==rigid);
            if(rigid)c.rigid++;
        }
    }
    if(!(A.path&&B.path))c.nonpath++;
    if(!(flexible(A,m)||flexible(B,m)))return;
    c.flex++;
    Mask U=0;
    for(Mask todo=H;todo;todo&=todo-1){Mask u=todo&-todo;if(L.conn(full^u))U|=u;}
    // At most t singleton root requirements can remove good singles. Nonsingleton
    // requirements cannot remove one. The exact lower bounds below prove that
    // every m+t<=3 case has >=1 and every m+t<=2 case has >=2 permitted singles.
    assert(pop(U)>=4-m);c.single++;
    if(m>2)return;
    // Pair graph restricted to permitted singles, plus the fact that every
    // horizontal pair has a permitted-single endpoint.
    array<Mask,MAXN> P{};
    vector<pair<int,int>> good;
    for(int x=m;x<L.n;x++)for(int y=x+1;y<L.n;y++)if(L.conn(full^(Mask(1)<<x)^(Mask(1)<<y))){
        P[x]|=Mask(1)<<y;P[y]|=Mask(1)<<x;good.emplace_back(x,y);
    }
    auto test=[&](Mask R){
        Mask UR=U;if(pop(R)==1)UR&=~R;
        Graph D{L.n,P};
        if(pop(R)==2){int x=__builtin_ctz(R),y=__builtin_ctz(R&(R-1));D.a[x]&=~(Mask(1)<<y);D.a[y]&=~(Mask(1)<<x);}
        assert(pop(UR)>=2);assert(D.conn(UR));c.pairgraph++;
        for(auto [x,y]:good){Mask e=(Mask(1)<<x)|(Mask(1)<<y);if(R&&(R&~e)==0)continue;assert(e&UR);}
    };
    test(0);
    if(m==1){
        if(all_roots){for(Mask R=H;R;R=(R-1)&H)test(R);}
        else{
            // Every root-set size >2 has the same pair predicate as no root.
            // Test every singleton and pair, plus a random larger set.
            for(int x=m;x<L.n;x++){test(Mask(1)<<x);for(int y=x+1;y<L.n;y++)test((Mask(1)<<x)|(Mask(1)<<y));}
            Mask R=(*rng)()&H;if(R)test(R);
        }
    }
}
Branch rand_branch(int m,mt19937_64& rng){
    Branch b{};b.n=1+rng()%8;
    for(int x=1;x<b.n;x++){int y=rng()%x;b.g[x]|=Mask(1)<<y;b.g[y]|=Mask(1)<<x;}
    for(int x=0;x<b.n;x++)for(int y=x+1;y<b.n;y++)if(rng()%7==0){b.g[x]|=Mask(1)<<y;b.g[y]|=Mask(1)<<x;}
    Mask total=0;for(int x=0;x<b.n;x++){for(int s=0;s<m;s++)if(rng()%4==0)b.attach[x]|=Mask(1)<<s;total|=b.attach[x];}
    if(!total)b.attach[rng()%b.n]=Mask(1)<<(rng()%m);
    b.path=is_path(b);return b;
}
void report(const char* type,int m,const Counts& c){
    cout<<type<<" m="<<m<<" tested="<<c.pairs<<" connected="<<c.connected<<" nonpath="<<c.nonpath<<" flexible="<<c.flex<<" single="<<c.single<<" pairgraph="<<c.pairgraph<<" crossing_branch="<<c.safe<<" rigid="<<c.rigid<<"\n";
}
int main(){
    mt19937_64 rng(36021205);
    for(int m=1;m<=3;m++){
        auto bs=branches(m);Counts c;
        // Unordered branch pairs. Branch vertices remain fully labelled.
        for(size_t i=0;i<bs.size();i++)for(size_t j=i;j<bs.size();j++){
            if(m==3&&!(flexible(bs[i],m)||flexible(bs[j],m)))continue;
            verify(m,bs[i],bs[j],c);
        }
        report("exhaustive <=3",m,c);
        Counts r;
        for(int t=0;t<100000;t++){auto a=rand_branch(m,rng),b=rand_branch(m,rng);verify(m,a,b,r,false,&rng);}
        report("random <=8",m,r);
    }
    cout<<"PASS\n";
}
