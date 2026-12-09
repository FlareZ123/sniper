// Agent38, 2026-12-03. Exhaustive induced-longest-path certificate.
// g++ -O3 -std=c++17 longest_path_rotation_agent38.cpp -o rotation
// ./rotation          # all certified pairs; asserts exact counts and zero survivors
// ./rotation m d      # one pair (new pairs exploratory, not asserted)
// All arithmetic and path searches exact; no graph-order cutoff on the host graph.
#include <iostream>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <cassert>
#include <cstdlib>
using namespace std;
using U=uint32_t;
using L=uint64_t;
int m,d;
U adj[32],allowed[32],full,forced;
int deg[32];
L pairs=0,states=0,bad=0,sealed=0;
int pop(U x){return __builtin_popcount(x);}
int low(U x){assert(x);return __builtin_ctz(x);}
void edge(int i,int j){
    if(adj[i]&(1u<<j))return;
    adj[i]|=1u<<j; adj[j]|=1u<<i; deg[i]++; deg[j]++;
}
void forbid(int i,int j){allowed[i]&=~(1u<<j);allowed[j]&=~(1u<<i);}
// A spanning path starting at v. Among not-yet-used vertices, at most
// one can have residual degree one (the eventual other endpoint).
bool dfs(int v,U used){
    if(used==full)return true;
    U left=full^used;int leaves=0;
    for(U t=left;t;t&=t-1){
        int w=low(t);int nd=pop(adj[w]&(left|(1u<<v)));
        if(nd==0)return false;
        if(nd==1&&++leaves>1)return false;
    }
    for(U t=adj[v]&left;t;t&=t-1){
        int w=low(t);if(dfs(w,used|(1u<<w)))return true;
    }
    return false;
}
void check(){
    U deficit=0;
    for(int i=1;i<m-1;i++)if(deg[i]<d)deficit|=1u<<i;
    if(!deficit)return;
    states++;assert(!(deficit&forced));
    for(U t=deficit;t;t&=t-1){
        int v=low(t);if(dfs(v,1u<<v))return;
    }
    bad++;
    // A full-degree traceable terminal segment with a one-vertex
    // external boundary is forbidden by the sealed-branch lemma.
    for(int side=0;side<2;side++)for(int k=1;k<=m-2;k++){
        U mask=side?(full^((1u<<(m-k))-1)):((1u<<k)-1), outside=0;
        if(mask&deficit)continue;
        for(U t=mask;t;t&=t-1)outside|=adj[low(t)]&~mask;
        if(pop(outside)==1){sealed++;return;}
    }
    if(bad-sealed<=5){
        cerr<<"survivor m="<<m<<" d="<<d<<" degs ";
        for(int i=0;i<m;i++)cerr<<deg[i]<<",";
        cerr<<" edges ";
        for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)
            if(adj[i]&(1u<<j))cerr<<i<<"-"<<j<<",";
        cerr<<"\n";
    }
}
void rec(U todo);
void pick(U todo,int v,U candidates,int rem,bool must){
    if(!rem||!candidates){if(!must||!rem)rec(todo);return;}
    if(must&&pop(candidates)<rem)return;
    int j=low(candidates);candidates&=candidates-1;
    pick(todo,v,candidates,rem,must);
    edge(v,j);pick(todo,v,candidates,rem-1,must);
    adj[v]^=1u<<j;adj[j]^=1u<<v;deg[v]--;deg[j]--;
}
// Every remaining unordered edge is considered at the first processing
// of one of its endpoints. Forced vertices must reach exactly d.
void rec(U todo){
    if(!todo){check();return;}
    U active=0;
    for(U t=todo;t;t&=t-1)if(deg[low(t)]<d)active|=t&-t;
    int best=-1,bscore=100;U cand=0;
    for(U t=todo;t;t&=t-1){
        int i=low(t);int rem=d-deg[i];
        U c=allowed[i]&active&~adj[i];
        int n=pop(c);bool must=(forced>>i)&1;
        if(must&&n<rem)return;
        int score=must?n-rem:n+1;
        if(score<bscore){best=i;bscore=score;cand=c;}
    }
    assert(best>=0);
    pick(todo&~(1u<<best),best,cand,d-deg[best],(forced>>best)&1);
}
void pair_AB(U A,U B){
    pairs++;forced=A|(B<<1);
    for(int i=0;i<m;i++){adj[i]=0;deg[i]=0;allowed[i]=full^(1u<<i);}
    for(int i=0;i<m-1;i++)edge(i,i+1);
    for(U t=A;t;t&=t-1)edge(0,low(t)+1);
    for(U t=B;t;t&=t-1)edge(m-1,low(t));
    // Endpoint neighbor sets fixed; exclude every unspecified edge.
    for(int i=1;i<m;i++)if(!(adj[0]&(1u<<i)))forbid(0,i);
    for(int i=0;i<m-1;i++)if(!(adj[m-1]&(1u<<i)))forbid(m-1,i);
    // Each one-step rotation is a spanning path in H; prohibit edges
    // that, together with the fixed endpoint's known neighbors, close it.
    for(U t=A;t;t&=t-1){
        int i=low(t);vector<int>q;
        for(int j=i;j>=0;j--)q.push_back(j);
        for(int j=i+1;j<m;j++)q.push_back(j);
        for(int j=0;j<m-1;j++)if(B&(1u<<q[j]))forbid(i,q[j+1]);
    }
    for(U t=B;t;t&=t-1){
        int i=low(t);vector<int>q;
        for(int j=0;j<=i;j++)q.push_back(j);
        for(int j=m-1;j>i;j--)q.push_back(j);
        for(int j=0;j<m-1;j++){
            assert(q[j+1]>0);
            if(A&(1u<<(q[j+1]-1)))forbid(i+1,q[j]);
        }
    }
    for(int i=0;i<m;i++)if(deg[i]>d||(adj[i]&~allowed[i]))return;
    rec(full);
}
void run(int mm,int dd){
    m=mm;d=dd;
    assert(m<=31&&m>=2*d+1&&d>=1);
    full=(1u<<m)-1;
    pairs=states=bad=sealed=0;
    U idx=(1u<<(m-1))-1,last=1u<<(m-2),internal=idx^last^1;
    for(U a=internal;;a=(a-1)&internal){
        if(pop(a)==d-1){
            U rest=internal^a;
            for(U b=rest;;b=(b-1)&rest){
                if(pop(b)==d-1)pair_AB(a|1,b|last);
                if(!b)break;
            }
        }
        if(!a)break;
    }
    cout<<"m="<<m<<" d="<<d<<" endpoint pairs="<<pairs
        <<" states="<<states<<" bad="<<bad<<" sealed="<<sealed
        <<" surviving="<<bad-sealed<<"\n";
}
struct Case{int m,d;L pairs,states,bad;};
int main(int argc,char**argv){
    if(argc==3){run(atoi(argv[1]),atoi(argv[2]));return 0;}
    assert(argc==1);
    const Case cases[]={
        {7,3,6,0,0},{8,3,30,0,0},{9,3,90,0,0},
        {10,3,210,4,0},{11,3,420,285,4},{12,3,756,1057,4},
        {13,3,1260,14288,68},{14,3,1980,59145,84},
        {15,3,2970,531893,1013},{16,3,4290,2410906,1441},
        {9,4,20,0,0},{10,4,140,0,0},{11,4,560,0,0},
        {12,4,1680,2174,9},{13,4,4200,253287,150},
        {14,4,9240,18590139,1909},
        {11,5,70,0,0},{12,5,630,0,0},{13,5,3150,2000,16},
        {14,5,11550,859619,136},
        {13,6,252,0,0},{14,6,2772,0,0},{15,6,16632,32328,25},
        {15,7,924,0,0},{16,7,12012,0,0}
    };
    for(auto c:cases){
        run(c.m,c.d);
        assert(pairs==c.pairs&&states==c.states&&bad==c.bad&&sealed==bad);
    }
    cout<<"PASS: all required short-path cases and extra boundary cases.\n";
}
