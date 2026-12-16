// Exact maximum for the residue-zero (5,8) problem.
// g++ -O3 -std=c++17 pair58-sharp.cpp -o pair58-sharp && ./pair58-sharp
#include <algorithm>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using P=pair<string,string>;
struct Block{string w,p,q;};
void require(bool b,const char* msg){if(!b)throw runtime_error(msg);}
bool sf(const string&s){int n=s.size();for(int d=1;2*d<=n;++d)for(int i=0;i+2*d<=n;++i)if(s[i]==s[i+d]&&memcmp(s.data()+i,s.data()+i+d,d)==0)return false;return true;}
string dec(const string&s,int p){string t;for(int i=0;i<int(s.size());i+=p)t+=s[i];return t;}
bool append(string&s,const string&t){for(char c:t){s+=c;int n=s.size();for(int d=1;2*d<=n;++d)if(s[n-1]==s[n-1-d]&&memcmp(s.data()+n-2*d,s.data()+n-d,d)==0)return false;}return true;}
vector<Block> blocks;
void gen(string&s){if(s.size()==40){blocks.push_back({s,dec(s,5),dec(s,8)});return;}for(char c='0';c<='2';++c){s+=c;if(sf(s)&&sf(dec(s,5))&&sf(dec(s,8)))gen(s);s.pop_back();}}
vector<vector<int>> edges,backedges,members,reach;
vector<P> pats;
vector<int> which,path;
vector<vector<int>> longest;
string pstr,qstr,w,revword;
int maximum=0,maxrem=-1;
uint64_t nodes=0,revnodes=0;
// A state is a projection path and the exact set of possible last blocks
// under adjacent-block compatibility. Longer full-word squares are ignored.
void search(const vector<int>&last){
    ++nodes;int d=path.size();require(d<89,"89-block projection exists");
    if(d>maximum){maximum=d;longest.clear();}
    if(d==maximum)longest.push_back(path);
    map<int,vector<int>> next;
    for(int u:last)for(int v:edges[u])next[which[v]].push_back(v);
    for(auto&[j,vs]:next){size_t a=pstr.size(),b=qstr.size();
        if(append(pstr,pats[j].first)&&append(qstr,pats[j].second)){
            sort(vs.begin(),vs.end());vs.erase(unique(vs.begin(),vs.end()),vs.end());
            path.push_back(j);search(vs);path.pop_back();
        }
        pstr.resize(a);qstr.resize(b);
    }
}
void reachable(const vector<int>&t){
    reach.clear();reach.push_back(members[t[0]]);
    for(size_t i=1;i<t.size();++i){vector<int>a;for(int u:reach.back())for(int v:edges[u])if(which[v]==t[i])a.push_back(v);sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());reach.push_back(a);}
}
struct Candidate{vector<int> t;int last;string tail;};
vector<Candidate> candidates;
// Tail must extend BOTH full projection streams and the last full block.
// This is an upper-bound relaxation of the full-word condition.
void tail_search(const vector<int>&t,int last,int k){
    if(k>maxrem){maxrem=k;candidates.clear();}
    if(k==maxrem)candidates.push_back({t,last,w.substr(40)});
    if(k==39)return;
    for(char c='0';c<='2';++c){size_t a=w.size(),b=pstr.size(),d=qstr.size();string ch(1,c);
        if(append(w,ch)&&(k%5||append(pstr,ch))&&(k%8||append(qstr,ch)))tail_search(t,last,k+1);
        w.resize(a);pstr.resize(b);qstr.resize(d);
    }
}
// Lift the upper-bound candidate backwards, enforcing the full-word condition.
bool lift(int pos,int next){
    ++revnodes;if(pos<0){w=revword;reverse(w.begin(),w.end());return true;}
    for(int u:backedges[next])if(binary_search(reach[pos].begin(),reach[pos].end(),u)){
        size_t a=revword.size();string s=blocks[u].w;reverse(s.begin(),s.end());
        if(append(revword,s)&&lift(pos-1,u))return true;
        revword.resize(a);
    }
    return false;
}
int main(){
    string s;gen(s);int n=blocks.size();edges.resize(n);backedges.resize(n);int ne=0;
    for(int i=0;i<n;++i)for(int j=0;j<n;++j){auto&a=blocks[i];auto&b=blocks[j];if(sf(a.q+b.q)&&sf(a.p+b.p)&&sf(a.w+b.w)){edges[i].push_back(j);backedges[j].push_back(i);++ne;}}
    require(n==2352&&ne==21378,"graph census mismatch");
    map<P,int> ids;for(int u=0;u<n;++u){P t={blocks[u].p,blocks[u].q};auto[it,fresh]=ids.emplace(t,pats.size());if(fresh){pats.push_back(t);members.emplace_back();}which.push_back(it->second);members[it->second].push_back(u);}
    // Any valid word of length >=40 has two distinct first step-5 letters.
    // Normalize these to 01 by the unique alphabet permutation.
    for(int j=0;j<int(pats.size());++j)if(pats[j].first.substr(0,2)=="01"){
        pstr=pats[j].first;qstr=pats[j].second;path={j};search(members[j]);
    }
    cout<<"patterns "<<pats.size()<<" normalized paths "<<nodes<<" max blocks "<<maximum<<" longest paths "<<longest.size()<<'\n';
    require(pats.size()==138&&nodes==246871&&maximum==88&&longest.size()==18,"path census mismatch");
    for(auto&t:longest){reachable(t);pstr.clear();qstr.clear();for(int j:t){pstr+=pats[j].first;qstr+=pats[j].second;}for(int v:reach.back()){w=blocks[v].w;tail_search(t,v,0);}}
    int goal=40*maximum+maxrem;
    cout<<"max tail "<<maxrem<<" bound "<<goal<<" candidate tails "<<candidates.size()<<'\n';
    require(maxrem==16&&candidates.size()==6,"tail census mismatch");
    for(auto&c:candidates){reachable(c.t);revword=blocks[c.last].w+c.tail;reverse(revword.begin(),revword.end());if(lift(int(c.t.size())-2,c.last)){
        require(int(w.size())==goal&&sf(w)&&sf(dec(w,5))&&sf(dec(w,8)),"bad witness");
        ofstream o("pair58-sharp-witness.txt");o<<w<<'\n';cout<<"EXACT "<<goal<<" reverse lift nodes "<<revnodes<<'\n';return 0;
    }}
    throw runtime_error("upper bound not attained");
}
