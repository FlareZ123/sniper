// Exact bounded core-capacity replay. No external libraries or solvers.
// Words: leading sentinel 1, a=0, b=1. All concatenations <=17 symbols.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int H=8, N=11, MAXW=1<<(N+3);
using W=uint32_t;
int len(W w){return 31-__builtin_clz((unsigned)w);}
W join(W u,W v){int l=len(v);return (u<<l)|(v^(1<<l));}
W trim(W w){
    int l=len(w);
    while(l&&((w>>(l-1))&1)){w^=1<<l;--l;w|=1<<l;}
    while(w&1&&w>1)w>>=1;
    return w;
}
int bcount(W w){return __builtin_popcount((unsigned)w)-1;}
W rem(W u,W v){
    int a=len(u),b=len(v);
    if(a<b){swap(u,v);swap(a,b);}
    int d=a-b;
    if((u>>d)!=v)return 0;
    return (u&((1<<d)-1))|(1<<d);
}
W power(int a,int b){return (1<<a)|(b?((1<<a)-1):0);}
vector<W> all[N+1], opts[MAXW], head[N+1], base{3};
// Sardinas-Patterson: all reachable nonempty residual suffixes, epsilon rejects.
bool sp(const vector<W>& C){
    array<unsigned char,MAXW> seen{}; vector<W> q;
    for(size_t i=0;i<C.size();i++)for(size_t j=0;j<i;j++){
        W r=rem(C[i],C[j]); if(r==1)return false;
        if(r&&!seen[r])seen[r]=1,q.push_back(r);
    }
    for(size_t i=0;i<q.size();i++)for(W w:C){
        W r=rem(q[i],w); if(r==1)return false;
        if(r&&!seen[r])seen[r]=1,q.push_back(r);
    }
    return true;
}
// All two/three-factor realizations with <=2 internal b's.
bool multi(int s,set<W>&seen){
    auto put=[&](W w){return seen.insert(trim(w)).second;};
    for(int i=1;i<s;i++)for(W u:head[i])for(W v:head[s-i]){
        int k=2-bcount(trim(join(u,v)));
        for(int g=0;g<=k;g++)if(!put(join(join(u,power(g,1)),v)))return false;
    }
    for(int i=1;i<s-1;i++)for(int j=1;j<s-i;j++)
      for(W u:head[i])if(((u>>(len(u)-2))&3)==3)
       for(W v:head[j])for(W w:head[s-i-j])if((w&3)==3)
        if(!put(join(join(u,v),w)))return false;
    return true;
}
long long nodes[H+2]={}, tried=0, checked30=0;
int minmulti=999,maxind=-1,maxext=-1;
map<int,long long> hist,indhist;
int compatible(int s){
    int cnt=0;
    for(W c:all[s]){
        bool ok=false;
        for(W w:opts[c]){
            base.push_back(w);ok=sp(base);base.pop_back();if(ok)break;
        }
        cnt+=ok;
    }
    return cnt;
}
vector<W> candidates(int s){
    vector<W> a;
    for(W c:all[s])for(W w:opts[c]){
        base.push_back(w);if(sp(base))a.push_back(w);base.pop_back();
    }
    return a;
}
bool chooseall(const vector<vector<W>>& groups,size_t i){
    if(i==groups.size())return true;
    for(W w:groups[i]){
        base.push_back(w);
        bool ok=sp(base)&&chooseall(groups,i+1);
        base.pop_back();if(ok)return true;
    }
    return false;
}
void exact_try(int u){
    assert(u<=30); if(u!=30)return;
    ++checked30;
    vector<vector<W>> groups;
    for(W c:all[11]){
        vector<W> g;
        for(W w:opts[c]){base.push_back(w);if(sp(base))g.push_back(w);base.pop_back();}
        if(!g.empty())groups.push_back(g);
    }
    assert(groups.size()==30);
    stable_sort(groups.begin(),groups.end(),[](auto&a,auto&b){return a.size()<b.size();});
    assert(!chooseall(groups,0));
}
void extend(int ind){
    if(ind<30)return;
    auto ws9=candidates(9),ws10=candidates(10);
    for(W w:ws9){
        base.push_back(w);
        if(compatible(11)<30){base.pop_back();continue;}
        for(size_t i=0;i<ws10.size();i++){
            base.push_back(ws10[i]);
            if(sp(base))for(size_t j=0;j<i;j++){
                if(trim(ws10[j])==trim(ws10[i]))continue;
                base.push_back(ws10[j]);
                if(sp(base)){
                    ++tried;int u=compatible(11);maxext=max(maxext,u);exact_try(u);
                }
                base.pop_back();
            }
            base.pop_back();
        }
        base.pop_back();
    }
}
void dfs(int s);
void assign(int s,const vector<W>& missing,size_t i){
    if(i==missing.size()){if(sp(base))dfs(s+1);return;}
    for(W w:opts[missing[i]]){
        base.push_back(w);head[s].push_back(w);
        assign(s,missing,i+1);
        head[s].pop_back();base.pop_back();
    }
}
void dfs(int s){
    ++nodes[s];
    if(s==H+1){
        set<W> occ;assert(multi(N,occ));hist[occ.size()]++;
        minmulti=min(minmulti,(int)occ.size());
        int ind=0;
        for(W c:all[N])if(!occ.count(c)){
            bool ok=false;
            for(W w:opts[c]){
                base.push_back(w);ok=sp(base);base.pop_back();if(ok)break;
            }
            ind+=ok;
        }
        indhist[ind]++;maxind=max(maxind,ind);extend(ind);return;
    }
    set<W> occ;assert(multi(s,occ));vector<W> missing;
    for(W c:all[s])if(!occ.count(c))missing.push_back(c);
    if(missing.size()!=size_t(s))return;
    assign(s,missing,0);
}
int main(){
    for(int s=1;s<=N;s++){
        set<W> cs;
        for(int i=0;i<=s;i++)for(int j=0;j<=s-i;j++){
            W w=join(join(join(join(power(i,0),3),power(j,0)),3),power(s-i-j,0));
            W c=trim(w);opts[c].push_back(w);cs.insert(c);
        }
        all[s]=vector<W>(cs.begin(),cs.end());
        assert(all[s].size()==size_t(s*(s+1)/2));
    }
    dfs(1);
    const long long expect[]={0,1,3,18,46,102,222,422,846,1610};
    for(int s=1;s<=H+1;s++)assert(nodes[s]==expect[s]);
    assert(minmulti==27 && maxind==33 && maxext==30 && tried==40968 && checked30>0);
    // Construct the canonical lower-bound witness v_11=27.
    vector<W> lower{3};
    auto terminal=[&](int i,int s){return join(join(join(power(i,0),3),power(s-i,0)),3);};
    for(int s=1;s<=8;s++)for(int i=1;i<=s;i++)lower.push_back(terminal(i,s));
    lower.push_back(terminal(1,9));
    // To place words at degree 10, extend any unused rank-two root by a.
    // Instead build the exact prefix code greedily at total depths 11..13.
    auto greedy=[&](int s,int want){
        int done=0;
        for(W c:all[s])for(W w:opts[c]){
            bool incomparable=true;
            for(W u:lower)if(rem(u,w)){incomparable=false;break;}
            if(incomparable&&done<want){lower.push_back(w);++done;}
        }
        assert(done==want);
    };
    greedy(10,2);greedy(11,27);assert(sp(lower));
    cout<<"PASS: 1610 full UD heads; min multi 27; v11<=33; "
        <<tried<<" extensions; "<<checked30<<" exact 30-core attempts rejected; "
        <<"v11<=29 (lower bound 27).\n";
}
