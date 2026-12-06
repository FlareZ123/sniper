// Exact finite search, not a random diagnostic. Build: g++ -std=c++17 -O3 mixed_core_exhaust_agent4.cpp -o mixed_core_exhaust
// Run: mixed_core_exhaust S [p q]. Omit p,q for no-marker triangle bound.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
struct Word {string w,core;int a,b,weight;};
vector<Word> W; vector<string> R;
vector<vector<int>> P,T,Vgroups,Tgroups;
int cap,S,p,q; bool marker;
struct State {vector<int> C,rs; vector<uint8_t> in;};
uint64_t nodesV=0,nodesT=0,extensions=0,leaves=0,prunedV=0,prunedT=0;
int maxscore=0;
string mk(int i,int s,int j){return string(i,'b')+'a'+string(s,'b')+'a'+string(j,'b');}
string mk(int i,int s,int t,int j){return string(i,'b')+'a'+string(s,'b')+'a'+string(t,'b')+'a'+string(j,'b');}
string trim(string w){
    auto i=w.find('a'),j=w.rfind('a');
    return i!=string::npos?w.substr(i,j-i+1):w;
}
void add(string w,int a,int b){W.push_back({w,trim(w),a,b,a==2?S-b+1:a==3?1:0});}
// -2 equality, -1 incomparable, otherwise the nonempty suffix ID.
int trans(const string &x,const string &y,const map<string,int>&ri){
    if(x==y)return -2;
    if(x.size()<y.size()&&y.compare(0,x.size(),x)==0)return ri.at(y.substr(x.size()));
    if(y.size()<x.size()&&x.compare(0,y.size(),y)==0)return ri.at(x.substr(y.size()));
    return -1;
}
// Incremental exact Sardinas-Patterson closure. Every nonempty residual is a
// proper suffix of some universe word. A pure-b residual is fatal since b is selected.
bool extend(const State &st,int v,State &out){
    ++extensions; out=st; out.C.push_back(v);
    auto push=[&](int r)->bool{
        if(r==-2)return false;
        if(r<0)return true;
        if(R[r].find('a')==string::npos)return false;
        if(!out.in[r]){out.in[r]=1;out.rs.push_back(r);}
        return true;
    };
    for(int u:st.C)if(!push(P[u][v]))return false;
    for(int r:st.rs)if(!push(T[v][r]))return false;
    for(size_t k=st.rs.size();k<out.rs.size();++k)
        for(int u:out.C)if(!push(T[u][out.rs[k]]))return false;
    return true;
}
using Groups=vector<vector<int>>;
Groups filter(const State &st,const Groups&g){
    Groups out; State s;
    for(auto &a:g){
        vector<int> v;
        for(int x:a)if(extend(st,x,s))v.push_back(x);
        if(!v.empty())out.push_back(move(v));
    }
    return out;
}
[[noreturn]] void witness(const State& st,int score){
    cout<<"COUNTEREXAMPLE "<<score<<" cap "<<cap<<" code:";
    for(int i:st.C)cout<<" "<<W[i].w;
    cout<<endl; exit(1);
}
// All options in groups have been checked individually against the current state.
// At most one codeword per trimmed core. Branch exhaustively on each option or none.
void searchT(const State&st,const Groups &g,int score){
    ++nodesT; maxscore=max(maxscore,score);
    if(score>cap)witness(st,score);
    if(score+(int)g.size()<=cap){++prunedT;return;}
    int k=min_element(g.begin(),g.end(),[](auto&a,auto&b){return a.size()<b.size();})-g.begin();
    Groups rest=g; rest.erase(rest.begin()+k);
    State s;
    for(int x:g[k])if(extend(st,x,s)){auto gg=filter(s,rest);searchT(s,gg,score+1);}
    searchT(st,rest,score);
}
void searchV(const State&st,const Groups&vg,const Groups&tg,int score){
    ++nodesV;
    int ub=score+tg.size();
    for(auto&g:vg){int v=0;for(int x:g)v=max(v,W[x].weight);ub+=v;}
    if(ub<=cap){++prunedV;return;}
    if(vg.empty()){++leaves;searchT(st,tg,score);return;}
    int k=min_element(vg.begin(),vg.end(),[](auto&a,auto&b){return a.size()<b.size();})-vg.begin();
    auto options=vg[k];
    sort(options.begin(),options.end(),[](int a,int b){return W[a].weight>W[b].weight;});
    Groups rest=vg;rest.erase(rest.begin()+k);
    State s;
    for(int x:options)if(extend(st,x,s)){
        auto vv=filter(s,rest);auto tt=filter(s,tg);
        searchV(s,vv,tt,score+W[x].weight);
    }
    searchV(st,rest,tg,score);
}
int main(int argc,char**argv){
    if(argc!=4&&argc!=2)return 2;
    S=stoi(argv[1]);marker=argc==4;p=marker?stoi(argv[2]):S+1;q=marker?stoi(argv[3]):0;
    if(S<0||S>12||p<0||q<0||p+q<=0||p+q>100)return 2;
    for(int s=0;s<p+q;++s)cap+=max(0,S-s+1);
    add("b",0,1);
    if(marker)add(string(p,'b')+'a'+string(q,'b'),1,p+q);
    for(int i=0;i<=S;++i)for(int s=0;s<=S-i;++s)for(int j=0;j<=S-i-s;++j)
        add(mk(i,s,j),2,i+s+j);
    // By the padding lemma, triple words may all have exactly S b's.
    for(int i=0;i<=S;++i)for(int x=0;x<=S-i;++x)for(int y=0;y<=S-i-x;++y){
        int j=S-i-x-y;add(mk(i,x,y,j),3,S);
    }
    map<string,int>ri;
    for(auto &w:W)for(size_t i=1;i<w.w.size();++i)ri.emplace(w.w.substr(i),0);
    for(auto&[r,j]:ri){j=R.size();R.push_back(r);}
    P.assign(W.size(),vector<int>(W.size()));T.assign(W.size(),vector<int>(R.size()));
    for(size_t i=0;i<W.size();++i){
        for(size_t j=0;j<W.size();++j)P[i][j]=trans(W[i].w,W[j].w,ri);
        for(size_t j=0;j<R.size();++j)T[i][j]=trans(W[i].w,R[j],ri);
    }
    State st{{0},{},vector<uint8_t>(R.size(),0)},base;
    if(marker){if(!extend(st,1,base))return 2;}else base=st;
    map<string,vector<int>>vg,tg;
    for(size_t i=marker?2:1;i<W.size();++i){
        if(W[i].a==2)vg[W[i].core].push_back(i);else tg[W[i].core].push_back(i);
    }
    for(auto&[s,g]:vg)Vgroups.push_back(g);
    for(auto&[s,g]:tg)Tgroups.push_back(g);
    auto vv=filter(base,Vgroups),tt=filter(base,Tgroups);
    cout<<"start "<<S<<" "<<p<<" "<<q<<" words "<<W.size()<<" residuals "<<R.size()<<" Vgroups "<<vv.size()<<" Tgroups "<<tt.size()<<" cap "<<cap<<endl;
    searchV(base,vv,tt,0);
    cout<<"PASS "<<S<<" "<<p<<" "<<q<<" Vnodes "<<nodesV<<" Tnodes "<<nodesT<<" leaves "<<leaves<<" extensions "<<extensions<<" prunedV "<<prunedV<<" prunedT "<<prunedT<<" maxTscore "<<maxscore<<endl;
}
