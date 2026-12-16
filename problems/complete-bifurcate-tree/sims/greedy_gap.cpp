// Exact alphabet-independent gap obstruction test for equality-only patterns.
// g++ -O3 -std=c++17 greedy_gap.cpp -o greedy_gap
// ./greedy_gap P Q [additional equality-pattern words]
// Exit 0 iff no admissible marked word blocks Q distinct letters.
// A pattern requires equality of repeated symbols, never inequality of different ones.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Edge = pair<int,int>;
struct Pattern { string word; vector<Edge> equal; };
struct Witness { int l,r,partner; vector<Edge> equal; };
struct Occurrence { int l,r; vector<Edge> equal; };
struct Partition {
    array<int,64> parent;
    Partition(){ iota(parent.begin(),parent.end(),0); }
    int root(int i) const { while(parent[i]!=i) i=parent[i]; return i; }
    void join(int i,int j){ i=root(i); j=root(j); if(i!=j) parent[j]=i; }
};
struct Search {
    int p,q,m=0,n;
    vector<Pattern> patterns;
    vector<Witness> witnesses;
    vector<Occurrence> forbidden; // all possible forbidden occurrences
    vector<int> partners;
    vector<uint64_t> visits;
    uint64_t solutions=0;
    int discarded=0;
    Search(int p_,int q_):p(p_),q(q_),visits(q_+1,0) {
        if(p<1||p>16||q<1||q>64) throw invalid_argument("Require 1<=P<=16 and 1<=Q<=64");
        for(int k=1;k<=p;k++) { string a; for(int j=0;j<k;j++) a+=char('a'+j); add(a+a); }
    }
    void add(string a){
        if(a.size()<2||a.size()>33) throw invalid_argument("Pattern length outside 2..33");
        Pattern t{a,{}}; map<char,int> first;
        for(int i=0;i<int(a.size());i++) { auto [it,new_]=first.emplace(a[i],i); if(!new_) t.equal.emplace_back(it->second,i); }
        if(t.equal.empty()) throw invalid_argument("An equality pattern must require at least one equality");
        m=max(m,int(a.size())-1); patterns.push_back(t);
    }
    int pos(int i) const { assert(i!=0 && -m<=i && i<=m); return i<0?i+m:i+m-1; }
    bool forcesForbidden(const Partition& d,int l,int r) const {
        for(auto& f:forbidden){if(f.l<l||f.r>r)continue;bool yes=true; for(auto [i,j]:f.equal) if(d.root(i)!=d.root(j)){yes=false;break;} if(yes)return true;}
        return false;
    }
    void show(const Partition& d,int l,int r) const {
        map<int,int> names; string out;
        for(int i=l;i<=r;i++){if(i==m)out+='|'; auto [it,unused]=names.emplace(d.root(i),int(names.size()));out+=char('a'+it->second);}
        if(r==m-1)out+='|';
        cout<<"example "<<out<<" classes="<<names.size()<<"\n";
    }
    bool initialize(){
        n=2*m; if(n>64)throw invalid_argument("Window exceeds 64 positions");
        for(auto& t:patterns) for(int s=0;s+int(t.word.size())<=n;s++){
            vector<Edge> e;for(auto [i,j]:t.equal)e.emplace_back(s+i,s+j);forbidden.push_back({s,s+int(t.word.size())-1,move(e)});
        }
        // Delete the inserted position of every possible forbidden factor.
        for(auto& t:patterns) for(int z=0;z<int(t.word.size());z++){
            int end=int(t.word.size())-1-z;
            Witness w{z==0?m:pos(-z),end==0?m-1:pos(end),-1,{}};
            map<char,int> first;
            for(int j=0;j<int(t.word.size());j++) if(j!=z){
                int a=pos(j-z);char c=t.word[j]; if(c==t.word[z]) w.partner=a;
                auto [it,new_]=first.emplace(c,a);if(!new_)w.equal.emplace_back(it->second,a);
            }
            Partition d;for(auto [i,j]:w.equal)d.join(i,j);
            if(forcesForbidden(d,w.l,w.r)){discarded++;continue;}
            if(w.partner<0){cout<<"unconstrained blocked letter: "<<t.word<<" deletion "<<z<<"\n";show(d,w.l,w.r);return false;}
            witnesses.push_back(move(w));
        }
        reverse(witnesses.begin(),witnesses.end());return true;
    }
    void dfs(int first,const Partition& d,int l,int r){
        int depth=int(partners.size());++visits[depth];
        if(depth==q){if(++solutions<=6)show(d,l,r);return;}
        for(int j=first;j+q-depth<=int(witnesses.size());j++){
            auto& w=witnesses[j];Partition next=d;
            for(auto [i,k]:w.equal)next.join(i,k);
            uint64_t seen=0;bool distinct=true;
            for(int a:partners){uint64_t bit=uint64_t(1)<<next.root(a);if(seen&bit){distinct=false;break;}seen|=bit;}
            if(!distinct||(seen&(uint64_t(1)<<next.root(w.partner))))continue;
            int nl=min(l,w.l),nr=max(r,w.r);
            if(forcesForbidden(next,nl,nr))continue;
            partners.push_back(w.partner);dfs(j+1,next,nl,nr);partners.pop_back();
        }
    }
    int run(){
        if(!initialize())return 2;
        dfs(0,Partition{},n,-1);
        cout<<"p="<<p<<" q="<<q<<" witnesses="<<witnesses.size()<<" discarded="<<discarded<<" solutions="<<solutions<<" visited";
        for(uint64_t a:visits)cout<<' '<<a;
        cout<<'\n';return solutions?1:0;
    }
};
int main(int argc,char** argv){
    if(argc<3){cerr<<"usage: greedy_gap P Q [additional equality patterns]\n";return 3;}
    try{Search s(stoi(argv[1]),stoi(argv[2]));for(int i=3;i<argc;i++)s.add(argv[i]);return s.run();}
    catch(const exception& e){cerr<<e.what()<<'\n';return 3;}
}
