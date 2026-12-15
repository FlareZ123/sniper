// Independent, monotone reverse-unit-propagation verifier.
// A proof is accepted only if every addition is RUP from the original
// DIMACS and previous verified additions and a contradiction is obtained.
// Deletions are ignored (sound for monotone RUP). Unrestricted RAT is not used.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
#include <unordered_map>
using namespace std;
struct Checker {
    struct Hash { size_t operator()(const vector<int>& a) const { size_t h=0xcbf29ce484222325ULL; for(int x:a){h^=uint32_t(x);h*=0x100000001b3ULL;}return h; } };
    int n; vector<int8_t> val; vector<int> trail;
    size_t q=0; bool dead=false; vector<vector<int>> cls,watch; unordered_map<vector<int>,int,Hash> lookup;
    explicit Checker(int n):n(n),val(n+1),watch(2*n+2) {}
    int idx(int l){if(!l||abs(l)>n)throw runtime_error("invalid literal");return 2*abs(l)+(l<0);}
    int value(int l){idx(l);return l>0?val[l]:-val[-l];}
    bool push(int l){if(value(l))return value(l)>0;val[abs(l)]=l>0?1:-1;trail.push_back(l);return true;}
    bool propagate(){
        while(q<trail.size()){
            int l=-trail[q++];auto &wl=watch[idx(l)];
            size_t i=0;
            while(i<wl.size()){
                int ci=wl[i];auto &c=cls[ci];
                if(c[0]!=l)swap(c[0],c[1]);
                if(c[0]!=l)throw runtime_error("bad watch");
                if(value(c[1])>0){++i;continue;}
                size_t k=2;while(k<c.size()&&value(c[k])<0)++k;
                if(k<c.size()){
                    swap(c[0],c[k]);watch[idx(c[0])].push_back(ci);
                    wl[i]=wl.back();wl.pop_back();continue;
                }
                if(!push(c[1]))return false;
                ++i;
            }
        }return true;
    }
    void restore(size_t old){while(trail.size()>old){val[abs(trail.back())]=0;trail.pop_back();}q=old;}
    bool rup(vector<int> c){
        sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());
        if(lookup.count(c))return true;
        if(dead)return true;
        size_t old=trail.size();bool ok=true;
        for(int l:c)if(!push(-l)){ok=false;break;}
        if(ok)ok=propagate();restore(old);return !ok;
    }
    void add(vector<int> c){
        if(dead)return;
        // Normalize, drop tautologies. Retain all other literals, including
        // root-false literals; choose watches at the current root assignment.
        sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());
        for(int l:c){idx(l);if(value(l)>0||binary_search(c.begin(),c.end(),-l))return;}
        if(lookup.count(c))return;
        vector<int> key=c;
        stable_sort(c.begin(),c.end(),[&](int a,int b){return value(a)>value(b);});
        if(c.empty()||value(c[0])<0){dead=true;return;}
        if(c.size()==1||value(c[1])<0){if(!push(c[0])||!propagate())dead=true;return;}
        int ci=cls.size();lookup.emplace(move(key),ci);cls.push_back(move(c));watch[idx(cls.back()[0])].push_back(ci);watch[idx(cls.back()[1])].push_back(ci);
        if(!propagate())dead=true;
    }
};
int main(int argc,char**argv){try{
    if(argc!=3)throw runtime_error("usage: verifier input.cnf proof.drat");
    ifstream f(argv[1]);string line;int n=-1,nc=-1;
    while(getline(f,line)){if(line.empty()||line[0]=='c')continue;istringstream ss(line);string p,cnf;ss>>p>>cnf>>n>>nc;if(p!="p"||cnf!="cnf"||n<1||nc<0)throw runtime_error("bad header");break;}
    if(n<1)throw runtime_error("missing CNF");
    // Z3's redundant anchor is variable 1; the deterministic CNF's variable i
    // is variable i+1. The proof file may propose any additions under this
    // map, but the checker never trusts the solver's input-clause labels.
    Checker c(n+1);c.add({1});
    int x,read=0;vector<int> v;
    while(f>>x){if(x){if(abs(x)>n)throw runtime_error("bad CNF literal");v.push_back(x>0?x+1:x-1);}else{c.add(v);v.clear();++read;}}
    if(!v.empty()||read!=nc)throw runtime_error("bad CNF clause count");
    ifstream g(argv[2]);if(!g)throw runtime_error("missing proof");
    uint64_t checked=0,deleted=0,ln=0;
    while(!c.dead&&getline(g,line)){
        ++ln;if(line.empty()||line[0]=='c')continue;
        bool deletion=line[0]=='d';
        // 'i' is merely a suggested addition, never an axiom.
        istringstream ss((line[0]=='i'||deletion)?line.substr(1):line);v.clear();bool end=false;
        while(ss>>x){if(!x){end=true;break;}if(abs(x)>n+1)throw runtime_error("new variable in proof");v.push_back(x);}
        if(!end)throw runtime_error("bad proof clause");
        if(deletion){++deleted;continue;}
        if(!c.rup(v)){cerr<<"NOT RUP at line "<<ln<<": "<<line<<"\n";return 1;}
        c.add(v);++checked;
    }
    if(!c.dead)throw runtime_error("proof ended without contradiction");
    cout<<"VERIFIED RUP contradiction; additions="<<checked<<" deletions="<<deleted<<" lines="<<ln<<"\n";
    return 0;
}catch(exception&e){cerr<<e.what()<<"\n";return 2;}}
