// Exhaustive finite boundary-incidence lemma for D<=3.
// See fixed-color-exact-complete-agent2.md, section 5. No graph atlas needed.
// Build: g++ -O3 -std=c++17 FixedColorBoundaryA2.cpp -o boundary
// Run: ./boundary (all four modes).
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using ll=long long;
struct Check {
    int d, mode;
    int adj[6]{}, cap[6]{};
    vector<int> maxis, icaps, possible, chosen, ind, rest;
    ll nodes=0, leaves=0;
    int graphs=0;
    static int pc(int m) {return __builtin_popcount((unsigned)m);}
    bool independent(int m) const {
        for(int i=0;i<d;i++) if((m>>i&1)&&(adj[i]&m)) return false;
        return true;
    }
    int closed(int m) const {
        int r=m;
        for(int i=0;i<d;i++) if(m>>i&1) r|=adj[i];
        return r;
    }
    bool witness() const {
        for(size_t si=0;si<ind.size();si++) {
            int s=ind[si], r=rest[si];
            int save=0, affected=0, attach=0;
            for(int m:chosen) {
                if(m&r) {++affected;attach|=m&r;}
                else if(m&s) ++save;
            }
            // r is independent. Affected components may be augmented by r;
            // all other touched saving components lose >=1 from their number.
            int extras=pc(attach), pen;
            if(mode==3) { // d=4: stable components of total order <=6 allowed
                if(affected==0 && pc(r)<=2) pen=(r?1:0);
                else continue;
            } else if(mode==1) { // d=5: all saving, possible J11
                if(affected==0) pen=0;
                else if(affected==1 && extras<=3) pen=1;
                else continue;
            } else if(mode==2) { // d=5: cheap saving components plus stable J3
                if(!r) pen=0;
                else if(affected<=1 && pc(r)<=3) pen=1;
                else continue;
            } else { // d=6: cheap saving components only
                if(affected==0) pen=0;
                else if(affected==1 && extras<=2) pen=0;
                else if(affected<=2 && extras<=4) pen=1;
                else continue;
            }
            if(save>=pc(s)+pen) return true;
        }
        return false;
    }
    void dfs(int start,int remaining) {
        ++nodes;
        if(!remaining) {
            ++leaves;
            if(!witness()) {
                cerr<<"FAIL d="<<d<<" mode="<<mode<<" adj=";
                for(int i=0;i<d;i++) cerr<<adj[i]<<',';
                cerr<<" masks=";
                for(int m:chosen) cerr<<m<<',';
                cerr<<'\n';
                throw runtime_error("unresolved incidence multiset");
            }
            return;
        }
        int tot=0;
        for(int v:cap) tot+=v;
        if(tot<remaining) return; // each additional mask uses >=1 degree slot
        for(int j=start;j<(int)possible.size();j++) {
            int m=possible[j]; bool ok=true;
            for(int i=0;i<d;i++) if((m>>i&1)&&cap[i]<=0) {ok=false;break;}
            if(!ok) continue;
            for(int i=0;i<(int)maxis.size();i++)
                if((m&maxis[i])&&icaps[i]<=0) {ok=false;break;}
            if(!ok) continue;
            for(int i=0;i<d;i++) if(m>>i&1) --cap[i];
            for(int i=0;i<(int)maxis.size();i++) if(m&maxis[i]) --icaps[i];
            chosen.push_back(m);
            dfs(j,remaining-1); // nondecreasing masks: all multisets, with repetitions
            chosen.pop_back();
            for(int i=0;i<d;i++) if(m>>i&1) ++cap[i];
            for(int i=0;i<(int)maxis.size();i++) if(m&maxis[i]) ++icaps[i];
        }
    }
    static int pairidx(int x,int y) {
        if(x>y) swap(x,y);
        return y*(y-1)/2+x;
    }
    void graph(int mask) {
        for(int i=0;i<6;i++) adj[i]=cap[i]=0;
        for(int y=1;y<d;y++) for(int x=0;x<y;x++)
            if(mask>>pairidx(x,y)&1) {adj[x]|=1<<y;adj[y]|=1<<x;}
        for(int i=0;i<d;i++) cap[i]=d-1-pc(adj[i]);
        maxis.clear();icaps.clear();possible.clear();ind.clear();rest.clear();
        int full=(1<<d)-1;
        for(int s=1;s<=full;s++) if(independent(s)) {
            int r=full^closed(s);
            if(!r) {maxis.push_back(s);icaps.push_back(pc(s)-1);}
            if(independent(r)) {ind.push_back(s);rest.push_back(r);}
        }
        for(int m=1;m<=full;m++) {
            bool ok=true;
            for(int i=0;i<d;i++) if((m>>i&1)&&cap[i]<=0) ok=false;
            for(int j=0;j<(int)maxis.size();j++) if((m&maxis[j])&&icaps[j]==0) ok=false;
            if(ok) possible.push_back(m);
        }
        if(possible.empty()) return;
        for(int c=d;c<=d*d/4;c++) dfs(0,c);
    }
    void run() {
        int num=1<<(d*(d-1)/2);
        vector<bool> seen(num);
        // Scan every labeled edge mask. The permutations mark exactly its orbit.
        for(int m=0;m<num;m++) if(!seen[m]) {
            ++graphs;
            array<int,6> p={0,1,2,3,4,5};
            do {
                int q=0;
                for(int y=1;y<d;y++) for(int x=0;x<y;x++)
                    if(m>>pairidx(x,y)&1) q|=1<<pairidx(p[x],p[y]);
                seen[q]=true;
            } while(next_permutation(p.begin(),p.begin()+d));
            graph(m);
        }
        ll expectedLeaves=(d==4?1:d==5?50:3889);
        int expectedGraphs=(d==4?11:d==5?34:156);
        if(leaves!=expectedLeaves||graphs!=expectedGraphs)
            throw runtime_error("unexpected coverage count");
        cout<<"d="<<d<<" mode="<<mode<<" graphs="<<graphs
            <<" nodes="<<nodes<<" leaves="<<leaves<<" PASS\n";
    }
};
int main() {
    for(auto dm: {pair<int,int>{4,3},{5,1},{5,2},{6,0}}) {
        Check c; c.d=dm.first;c.mode=dm.second;c.run();
    }
}
