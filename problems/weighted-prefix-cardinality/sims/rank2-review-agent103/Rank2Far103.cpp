// Independent literal verifier for rank2_far103.py, Agent103.
// Recomputes full Sardinas-Patterson reachability from scratch on each
// partial code. No incremental SP closure, no author's profile trie.
#include <algorithm>
#include <array>
#include <cassert>
#include <bitset>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
#include <cstdint>
using namespace std;
constexpr int NW=256, NR=1024;
using Mask=bitset<NW>;
vector<string> words,res;
vector<vector<int>> edge;
vector<int> full,chosen;
vector<Mask> grp,compat;
uint64_t nodes=0, tests=0;
int r,m,S;
int relation(const string&a,const string&b,const map<string,int>& id) {
    if(a.size()<=b.size() && b.compare(0,a.size(),a)==0)
        return id.at(b.substr(a.size()));
    if(b.size()<=a.size() && a.compare(0,b.size(),b)==0)
        return id.at(a.substr(b.size()));
    return -1;
}
bool ud() {
    bitset<NR> seen; array<int,NR> q{}; int n=0;
    auto visit=[&](int x){
        if(x<0) return true;
        if(!x) return false;
        if(!seen[x]) {seen[x]=true; q[n++]=x;}
        return true;
    };
    for(int i=0;i<(int)chosen.size();i++)
        for(int j=0;j<i;j++)
            if(!visit(edge[full[chosen[i]]][chosen[j]]))return false;
    for(int i=0;i<n;i++) for(int w:chosen)
        if(!visit(edge[q[i]][w]))return false;
    return true;
}
pair<string,int> row(const string&w){
    auto l=w.find('b'), h=w.rfind('b');
    if(l==string::npos)return {"",-1};
    return {w.substr(l,h-l+1),int(l%r)};
}
uint64_t ways(int n,int k){
    if(k>n)return 0;
    k=min(k,n-k); uint64_t z=1;
    for(int j=1;j<=k;j++){
        z=z*(n-j+1)/j; if(z>1000000000) return 1000000000;
    } return z;
}
bool search(vector<int>& need,Mask allowed);
bool pick(vector<int>& need,int g,int k,Mask pool,Mask allowed) {
    if(!k) return search(need,allowed);
    for(int w=0;w<(int)words.size();w++)if(pool[w]){
        if(pool.count()<(size_t)k) return false;
        pool.reset(w);
        Mask next=allowed&compat[w], rest=pool&next;
        if(rest.count()<(size_t)(k-1))continue;
        // Every unfinished required group must retain enough candidates.
        bool enough=true;
        for(int j=0;j<(int)need.size();j++)
            if(need[j]>(int)(next&grp[j]).count()){enough=false;break;}
        if(!enough)continue;
        ++tests; chosen.push_back(w);
        if(ud()&&pick(need,g,k-1,rest,next))return true;
        chosen.pop_back();
    }
    return false;
}
bool search(vector<int>& need,Mask allowed){
    ++nodes; int g=-1; uint64_t best=1000000001;
    for(int j=0;j<(int)need.size();j++)if(need[j]){
        auto b=ways((allowed&grp[j]).count(),need[j]);
        if(!b)return false;
        if(b<best){g=j;best=b;}
    }
    if(g<0)return true;
    int k=need[g]; need[g]=0;
    bool ok=pick(need,g,k,allowed&grp[g],allowed);
    need[g]=k;
    return ok;
}
int main(){
    ios::sync_with_stdio(false);cin.tie(nullptr);
    int N; if(!(cin>>r>>m>>S>>N)) return 2;
    assert(r==1||r==2);assert(S<=8);assert(m>=0&&m<=S);
    words={string(r,'a')}; if(m)words.push_back(string(m,'b'));
    int base=words.size();
    grp.resize(2*S);
    for(int s=1;s<=S;s++)for(int a=1;a<=2;a++){
        int n=s+a;
        for(int i=0;i<n;i++)for(int j=(a==1?n:i+1);j<=(a==1?n:n-1);j++){
            string w(n,'b');w[i]='a'; if(a==2)w[j]='a';
            assert(words.size()<NW);grp[2*(s-1)+a-1].set(words.size());
            words.push_back(w);
        }
    }
    set<string> suffixes={""};
    for(auto&w:words)for(size_t i=0;i<=w.size();i++)suffixes.insert(w.substr(i));
    res.assign(suffixes.begin(),suffixes.end()); assert(res[0]=="");assert(res.size()<=NR);
    map<string,int> id;for(int i=0;i<(int)res.size();i++)id[res[i]]=i;
    for(auto&w:words)full.push_back(id.at(w));
    edge.assign(res.size(),vector<int>(words.size()));
    for(int i=0;i<(int)res.size();i++)for(int j=0;j<(int)words.size();j++)
        edge[i][j]=relation(res[i],words[j],id);
    for(int i=0;i<base;i++)chosen.push_back(i);assert(ud());
    Mask allowed;
    compat.resize(words.size());
    for(int i=base;i<(int)words.size();i++){
        chosen.push_back(i);bool ok=ud();chosen.pop_back();
        auto [core,p]=row(words[i]);
        if(m&&p==0&&core.find('a')==string::npos&&core.size()%m==0)ok=false;
        if(ok)allowed.set(i);
    }
    for(int i=base;i<(int)words.size();i++)if(allowed[i]){
        for(int j=base;j<i;j++)if(allowed[j]&&row(words[i])!=row(words[j])){
            chosen.push_back(i);chosen.push_back(j);bool ok=ud();
            chosen.pop_back();chosen.pop_back();
            if(ok){compat[i].set(j);compat[j].set(i);}
        }
    }
    for(int t=0;t<N;t++){
        vector<int> need(2*S);for(auto& x:need){if(!(cin>>x))return 2;assert(x>=0);}
        if(search(need,allowed)){
            cout<<"REALIZED";for(auto w:chosen)cout<<" "<<words[w];cout<<"\n";return 1;
        }
    }
    cout<<"PASS r="<<r<<" m="<<m<<" S="<<S<<" profiles="<<N
        <<" group_nodes="<<nodes<<" full_sp_tests="<<tests<<"\n";
}
