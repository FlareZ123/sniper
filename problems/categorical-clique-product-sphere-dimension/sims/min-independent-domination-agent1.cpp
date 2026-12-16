#include <array>
#include <vector>
#include <cstdio>
#include <cstdint>
#include <algorithm>
#include <cstdlib>
#include <cassert>
using namespace std;
// Exact independent dominating set exclusion in ternary^5 and binary x ternary^4.
struct Bits {
    uint64_t w[4]{};
    Bits operator&(Bits b) const {return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
    Bits operator-(Bits b) const {return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}
    int count() const {return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
    bool empty() const {return !(w[0]|w[1]|w[2]|w[3]);}
    void set(int x){w[x/64]|=1ull<<(x%64);}
    void reset(int x){w[x/64]&=~(1ull<<(x%64));}
    int take(){for(int i=0;i<4;i++)if(w[i]){int k=__builtin_ctzll(w[i]);w[i]&=w[i]-1;return 64*i+k;}return -1;}
};
struct Search {
    int n, cap, maxdegree;
    Bits E[243],D[243],all;
    int words[243][5]{}, sol[25]{};
    uint64_t nodes=0;
    Search(bool mixed):n(mixed?162:243),cap(mixed?14:12),maxdegree(mixed?17:33){
        for(int x=0;x<n;x++){all.set(x);int t=x;for(int i=4;i>=0;i--){words[x][i]=t%3;t/=3;}}
        for(int x=0;x<n;x++){
            for(int y=0;y<n;y++){
                bool adj=true;
                for(int i=0;i<5;i++)adj&=words[x][i]!=words[y][i];
                if(adj)E[x].set(y);
            }
            D[x]=E[x]; D[x].set(x); assert(D[x].count()==maxdegree);
        }
    }
    bool dfs(Bits cand,Bits uncovered,int depth){
        ++nodes;
        if(uncovered.empty()){
            printf("FOUND %d:",depth);
            for(int i=0;i<depth;i++)printf(" %d",sol[i]);
            puts(""); return true;
        }
        int rem=cap-depth,nleft=uncovered.count();
        if(rem<=0||nleft>maxdegree*rem)return false;
        int sums[34]{},mx=0;
        Bits C=cand;
        for(int y;(y=C.take())>=0;){
            int c=(D[y]&uncovered).count();
            if(!c)cand.reset(y);
            else {++sums[c];mx=max(mx,c);}
        }
        // Sum the rem largest available closed-neighborhood contributions.
        int possible=0,left=rem;
        for(int c=mx;c>0&&left>0;c--){int a=min(left,sums[c]);possible+=a*c;left-=a;}
        if(possible<nleft)return false;
        int least=244; Bits choices;
        Bits U=uncovered;
        for(int x;(x=U.take())>=0;){Bits t=cand&D[x];int c=t.count();if(c<least){least=c;choices=t;if(c<=1)break;}}
        if(!least)return false;
        if(rem==1){
            for(int y;(y=choices.take())>=0;)if((uncovered-D[y]).empty()){
                sol[depth]=y;
                return dfs(cand-D[y],Bits{},depth+1);
            }
            return false;
        }
        vector<pair<int,int>> branch;
        for(int y;(y=choices.take())>=0;)branch.emplace_back(-(D[y]&uncovered).count(),y);
        sort(branch.begin(),branch.end());
        for(auto [unused,y]:branch){
            // Later branches exclude all earlier choices, disjointly partitioning
            // completions by their first chosen cover of the selected point.
            cand.reset(y);sol[depth]=y;
            if(dfs(cand-E[y],uncovered-D[y],depth+1))return true;
        }
        return false;
    }
    bool run(int d,int b){
        // first word 00000, second differs in last d ternary coordinates;
        // b=1 additionally flips the binary coordinate in the mixed graph.
        int y=0;for(int i=0;i<d;i++)y=y*3+1;
        y+=81*b;assert(y>0&&y<n&&!(E[0].w[y/64]&(1ull<<(y%64))));
        sol[0]=0;sol[1]=y;nodes=0;
        bool found=dfs(all-D[0]-D[y],all-D[0]-D[y],2);
        printf("d=%d b=%d nodes=%llu found=%d\n",d,b,(unsigned long long)nodes,found);
        return found;
    }
};
int main(){
    Search ternary(false),mixed(true); bool found=false;
    puts("K3^5: exclude independent dominating sets <=12");
    for(int d=1;d<=4;d++)found|=ternary.run(d,0);
    puts("K2 x K3^4: exclude independent dominating sets <=14");
    for(int d=1;d<=4;d++)found|=mixed.run(d,0);
    for(int d=0;d<=3;d++)found|=mixed.run(d,1);
    assert(!found);puts("PASS");return found;
}
